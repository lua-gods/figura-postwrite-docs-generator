const fs = require('node:fs');
const path = require('node:path');

const FIGURA_CORE_PATH = "../figura-core/";
let FIGURA_LUA_PATH = "src/main/java/org/figuramc/figura_core/script_languages/lua/";
let FIGURA_MINECRAFT_INTEROP_PATH = "src/main/java/org/figuramc/figura_core/minecraft_interop";

FIGURA_LUA_PATH = path.join(FIGURA_CORE_PATH, FIGURA_LUA_PATH);
FIGURA_MINECRAFT_INTEROP_PATH = path.join(FIGURA_CORE_PATH, FIGURA_MINECRAFT_INTEROP_PATH);

function checkFilePath(path) {
   if (!fs.existsSync(path)) {
      console.error('"' + path + '" not found');
      return true;
   }
}

if (checkFilePath(FIGURA_CORE_PATH) || checkFilePath(FIGURA_CORE_PATH) || checkFilePath(FIGURA_MINECRAFT_INTEROP_PATH)) {
   return;
}

const classRe = /@LuaTypeAPI\([^)\n]*wrappedClass[ \t]*=[ \t]*(\w+)\.class[^)\n]*\)/;
const fieldRe = /((((@\w+)|public|static)[ \t]+)*)((\w+)(<[^>]*?>)?)[ \t]+(\w+)\(([^)]*)\)/g;
const unknownTypeRe = /<[^>]*?>$/;
const splitArgNameTypeRe = /(\w+(<[^>]*?>)?)[ \t]+(\w+)/;
const enumNameRe = /public[\t ]+class[\t ]+(\w+)[\t ]+extends[\t ]+EnumLike[\t ]+{/;

const luaDocs = [];
luaDocs.push("---@diagnostic disable: missing-return\n");

const luaTypesMap = {
   float: "number",
   double: "number",
   long: "number",
   int: "integer",
   LuaTable: "table",
   String: "string",
   void: "nil",
   LuaValue: "any",
   Varargs: "...",
};

function parseLuaType(str) {
   let isOptional = false;
   if (unknownTypeRe.test(str)) {
      isOptional = true;
      str = str.replace(unknownTypeRe, "");
   }

   if (luaTypesMap[str]) {
      str = luaTypesMap[str];
   }

   if (isOptional) {
      str += "?";
   }
   return str;
}

function generateClass(myPath) {
   const str = fs.readFileSync(myPath, 'utf-8');
   const classReResult = classRe.exec(str);
   if (classReResult === null) {
      return;
   }
   const myClass = classReResult[1];
   const myClassFields = [];
   const myLuaDocs = [];
   const myFuncs = {};
   const funcsNamesList = [];

   fieldRe.lastIndex = 0;
   let match;
   while ((match = fieldRe.exec(str)) != null) {
      if (match.index === fieldRe.lastIndex) {
         regex.lastIndex++;
      }

      if (match[1] == null) continue;
      if (match[5] == null) continue;
      if (match[8] == null) continue;

      let isLua = false;
      let isField = false;
      for (const p of match[1].split(/[\t ]+/)) {
         if (p == "@LuaExpose") {
            isLua = true;
         } else if (p == "@LuaDynamicField") {
            isField = true;
         }
      }

      if (!isLua) continue;
      const varName = match[8];
      const returnType = parseLuaType(match[5]);

      if (isField) {
         myClassFields.push(`---@field ${varName} ${returnType}\n`);
         continue;
      }

      if (match[9] == null) continue;
      const args = [];

      for (const s of match[9].split(/,[ \t]+/)) {
         const v = splitArgNameTypeRe.exec(s);
         if (v != null && v[1] != null && v[3] != null && v[1] != "LuaRuntime") {
            args.push([ parseLuaType(v[1]), v[3] ]);
         }
      }

      if (varName.startsWith("__")) {
         myClassFields.push(`---@operator add(`)
         for (let i = 0; i < Math.min(args.length, 1); i++) {
            const v = args[i];
            myClassFields.push(`${v[0]}`);
         }
         myClassFields.push(`): ${returnType}\n`);
         continue;
      }

      if (myFuncs[varName] == null) {
         funcsNamesList.push(varName);
         myFuncs[varName] = [
            varName,
            [],
            -1,
            ""
         ];
      }
      const myFunc = myFuncs[varName];
      const overloads = myFunc[1];
      overloads.push("---@overload fun(")

      for (let i = 0; i < args.length; i++) {
         const v = args[i];
         overloads.push(`${v[1]}: ${v[0]}`);
         if (i != args.length - 1) {
            overloads.push(', ');
         }
      }
      overloads.push(`): ${returnType}\n`)

      if (args.length > myFunc[2]) {
         myFunc[2] = args.length;
         const myFuncStr = [];
         myFuncStr.push(`function ${myClass}.${varName}(`);
         for (let i = 0; i < args.length; i++) {
            myFuncStr.push(args[i][1]);
            if (i != args.length - 1) {
               myFuncStr.push(', ');
            }
         }
         myFuncStr.push(")\n");
         myFuncStr.push("end\n");
         myFunc[3] = myFuncStr.join("");
      }
   }

   luaDocs.push(`---@class ${myClass}\n`);
   luaDocs.push(myClassFields.join(""));
   luaDocs.push(`local ${myClass} = {}\n`);
   luaDocs.push(`\n`);
   luaDocs.push(myLuaDocs.join(""));
   for (const i of funcsNamesList) {
      const myFunc = myFuncs[i];
      luaDocs.push(myFunc[1].join(""));
      luaDocs.push(myFunc[3]);
   }
}

function generateEnums(myPath) {
   const str = fs.readFileSync(myPath, 'utf-8');
   const enumReResult = enumNameRe.exec(str);
   if (enumReResult === null) {
      return;
   }
   const enumName = enumReResult[1];

   luaDocs.push(`---@enum ${enumName}\n`);
   luaDocs.push(`local ${enumName} = {\n`);

   const regex = new RegExp(`new[ \\t]+${enumName}\\("([^"]+)"\\)`, "g");
   let match;
   while ((match = regex.exec(str)) != null) {
      if (match.index === regex.lastIndex) {
         regex.lastIndex++;
      }
      if (match[1] == null) continue;
      luaDocs.push(`  "${match[1]}",\n`);
   }
   luaDocs.push(`}\n`);
}

function loopThroughFiles(myPath, depth, ext, callback) {
   depth -= 1;
   if (depth < 0) {
      return;
   }

   const lstat = fs.lstatSync(myPath);
   if (lstat.isFile()) {
      if (path.extname(myPath) == ext) {
         callback(myPath);
      }
   }

   if (!lstat.isDirectory()) {
      return;
   }

   fs.readdirSync(myPath).forEach((file) => {
      const newPath = path.join(myPath, file);
      loopThroughFiles(newPath, depth, ext, callback);
   })
}

loopThroughFiles(FIGURA_LUA_PATH, 10, ".java", generateClass);
loopThroughFiles(FIGURA_MINECRAFT_INTEROP_PATH, 10, ".java", generateEnums);
// generateDocs('test.txt');

// console.log(luaDocs.join(""));

console.log('docs generated to "docs.lua"');
fs.writeFileSync("docs.lua", luaDocs.join(""));