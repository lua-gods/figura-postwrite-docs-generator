---@diagnostic disable: missing-return
---@class EventListener
---@operator add(unknown): ...
local EventListener = {}

---@overload fun(state: unknown, args: ...): ...
function EventListener.invoke(state, args)
end
---@overload fun(state: unknown, args: ...): ...
function EventListener.invokeCanceling(state, args)
end
---@overload fun(state: unknown, args: ...): ...
function EventListener.invokeToList(state, args)
end
---@overload fun(state: unknown, args: ...): ...
function EventListener.invokeChained(state, args)
end
---@overload fun(state: unknown, args: ...): ...
function EventListener.queue(state, args)
end
---@overload fun(): ...
function EventListener.poll()
end
---@overload fun(): nil
function EventListener.handleAll()
end
---@class AnimationInstance
local AnimationInstance = {}

---@overload fun(instance: AnimationInstance): number
---@overload fun(instance: AnimationInstance, time: number): nil
function AnimationInstance.time(instance, time)
end
---@overload fun(instance: AnimationInstance): number
---@overload fun(instance: AnimationInstance, strength: number): nil
function AnimationInstance.strength(instance, strength)
end
---@class CallbackType
local CallbackType = {}

---@overload fun(elemType: CallbackType?): CallbackType?
function CallbackType.List(elemType)
end
---@overload fun(keyType: CallbackType?, valueType: CallbackType?): CallbackType?
function CallbackType.Map(keyType, valueType)
end
---@overload fun(inputType: CallbackType?, outputType: CallbackType?): CallbackType?
function CallbackType.Func(inputType, outputType)
end
---@overload fun(innerType: CallbackType?): CallbackType?
function CallbackType.Optional(innerType)
end
---@class CallbackView
---@operator add(unknown): ...
local CallbackView = {}

---@overload fun(self: StringView): nil
function CallbackView.revoke(self)
end
---@overload fun(self: StringView): boolean
function CallbackView.isRevoked(self)
end
---@overload fun(self: StringView): integer
function CallbackView.length(self)
end
---@class ListView
local ListView = {}

---@overload fun(self: ListView?): nil
function ListView.revoke(self)
end
---@overload fun(self: ListView?): boolean
function ListView.isRevoked(self)
end
---@overload fun(self: ListView?): integer
function ListView.length(self)
end
---@overload fun(self: ListView?): any
function ListView.copy(self)
end
---@class MapView
local MapView = {}

---@overload fun(): nil
function MapView.revoke()
end
---@overload fun(): boolean
function MapView.isRevoked()
end
---@overload fun(): integer
function MapView.size()
end
---@overload fun(): any
function MapView.copy()
end
---@class StringView
local StringView = {}

---@overload fun(self: StringView): nil
function StringView.revoke(self)
end
---@overload fun(self: StringView): boolean
function StringView.isRevoked(self)
end
---@overload fun(self: StringView): integer
function StringView.length(self)
end
---@overload fun(self: StringView): any
function StringView.copy(self)
end
---@class Vector2d
---@operator add(any): Vector2d
---@operator add(any): Vector2d
---@operator add(any): Vector2d
---@operator add(any): Vector2d
---@operator add(any): Vector2d
---@operator add(any): boolean
---@operator add(any): boolean
---@operator add(any): boolean
---@operator add(Vector2d): Vector2d
---@operator add(Vector2d): number
---@operator add(Vector2d): any
---@operator add(Vector2d): nil
local Vector2d = {}

---@overload fun(self: Vector2d): nil
---@overload fun(self: Vector2d, other: Vector2d): nil
---@overload fun(self: Vector2d, x: number, y: number): nil
function Vector2d.set(self, x, y)
end
---@overload fun(self: Vector2d, x: number): nil
function Vector2d.setX(self, x)
end
---@overload fun(self: Vector2d, y: number): nil
function Vector2d.setY(self, y)
end
---@overload fun(self: Vector2d, v: number): nil
function Vector2d.setAll(self, v)
end
---@overload fun(self: Vector2d, other: Vector2d): nil
---@overload fun(self: Vector2d, x: number, y: number): nil
function Vector2d.add(self, x, y)
end
---@overload fun(self: Vector2d, x: number): nil
function Vector2d.addX(self, x)
end
---@overload fun(self: Vector2d, y: number): nil
function Vector2d.addY(self, y)
end
---@overload fun(self: Vector2d, v: number): nil
function Vector2d.addAll(self, v)
end
---@overload fun(self: Vector2d, other: Vector2d): nil
---@overload fun(self: Vector2d, x: number, y: number): nil
function Vector2d.sub(self, x, y)
end
---@overload fun(self: Vector2d, x: number): nil
function Vector2d.subX(self, x)
end
---@overload fun(self: Vector2d, y: number): nil
function Vector2d.subY(self, y)
end
---@overload fun(self: Vector2d, v: number): nil
function Vector2d.subAll(self, v)
end
---@overload fun(self: Vector2d, other: Vector2d): nil
---@overload fun(self: Vector2d, x: number, y: number): nil
function Vector2d.mul(self, x, y)
end
---@overload fun(self: Vector2d, x: number): nil
function Vector2d.mulX(self, x)
end
---@overload fun(self: Vector2d, y: number): nil
function Vector2d.mulY(self, y)
end
---@overload fun(self: Vector2d, v: number): nil
function Vector2d.mulAll(self, v)
end
---@overload fun(self: Vector2d, other: Vector2d): nil
---@overload fun(self: Vector2d, x: number, y: number): nil
function Vector2d.div(self, x, y)
end
---@overload fun(self: Vector2d, x: number): nil
function Vector2d.divX(self, x)
end
---@overload fun(self: Vector2d, y: number): nil
function Vector2d.divY(self, y)
end
---@overload fun(self: Vector2d, v: number): nil
function Vector2d.divAll(self, v)
end
---@overload fun(self: Vector2d, other: Vector2d): nil
---@overload fun(self: Vector2d, x: number, y: number): nil
function Vector2d.mod(self, x, y)
end
---@overload fun(self: Vector2d, x: number): nil
function Vector2d.modX(self, x)
end
---@overload fun(self: Vector2d, y: number): nil
function Vector2d.modY(self, y)
end
---@overload fun(self: Vector2d, v: number): nil
function Vector2d.modAll(self, v)
end
---@overload fun(self: Vector2d, other: Vector2d): nil
---@overload fun(self: Vector2d, x: number, y: number): nil
function Vector2d.max(self, x, y)
end
---@overload fun(self: Vector2d, x: number): nil
function Vector2d.maxX(self, x)
end
---@overload fun(self: Vector2d, y: number): nil
function Vector2d.maxY(self, y)
end
---@overload fun(self: Vector2d, v: number): nil
function Vector2d.maxAll(self, v)
end
---@overload fun(self: Vector2d, other: Vector2d): nil
---@overload fun(self: Vector2d, x: number, y: number): nil
function Vector2d.min(self, x, y)
end
---@overload fun(self: Vector2d, x: number): nil
function Vector2d.minX(self, x)
end
---@overload fun(self: Vector2d, y: number): nil
function Vector2d.minY(self, y)
end
---@overload fun(self: Vector2d, v: number): nil
function Vector2d.minAll(self, v)
end
---@overload fun(self: Vector2d, min: Vector2d, max: Vector2d): nil
---@overload fun(self: Vector2d, x1: number, y1: number, x2: number, y2: number): nil
function Vector2d.clamp(self, x1, y1, x2, y2)
end
---@overload fun(self: Vector2d, x1: number, x2: number): nil
function Vector2d.clampX(self, x1, x2)
end
---@overload fun(self: Vector2d, y1: number, y2: number): nil
function Vector2d.clampY(self, y1, y2)
end
---@overload fun(self: Vector2d, v1: number, v2: number): nil
function Vector2d.clampAll(self, v1, v2)
end
---@overload fun(self: Vector2d): nil
function Vector2d.neg(self)
end
---@overload fun(self: Vector2d): nil
function Vector2d.negX(self)
end
---@overload fun(self: Vector2d): nil
function Vector2d.negY(self)
end
---@overload fun(self: Vector2d): nil
function Vector2d.abs(self)
end
---@overload fun(self: Vector2d): nil
function Vector2d.absX(self)
end
---@overload fun(self: Vector2d): nil
function Vector2d.absY(self)
end
---@overload fun(self: Vector2d): nil
function Vector2d.deg(self)
end
---@overload fun(self: Vector2d): nil
function Vector2d.rad(self)
end
---@overload fun(self: Vector2d): nil
function Vector2d.normalize(self)
end
---@overload fun(self: Vector2d, min: number): nil
---@overload fun(self: Vector2d, min: number, max: number): nil
function Vector2d.clampLength(self, min, max)
end
---@overload fun(self: Vector2d): nil
function Vector2d.floor(self)
end
---@overload fun(self: Vector2d): nil
function Vector2d.ceil(self)
end
---@overload fun(self: Vector2d): nil
function Vector2d.round(self)
end
---@overload fun(self: Vector2d, other: Vector2d, amount: number): nil
function Vector2d.lerp(self, other, amount)
end
---@overload fun(self: Vector2d, other: Vector2d): number
---@overload fun(self: Vector2d, x: number, y: number): number
function Vector2d.dot(self, x, y)
end
---@overload fun(self: Vector2d): Vector2d
function Vector2d.copy(self)
end
---@overload fun(self: Vector2d): number
function Vector2d.len(self)
end
---@overload fun(self: Vector2d): number
function Vector2d.len2(self)
end
---@overload fun(self: Vector2d): ...
function Vector2d.unpack(self)
end
---@overload fun(self: Vector2d): number
function Vector2d.maxElem(self)
end
---@overload fun(self: Vector2d): number
function Vector2d.minElem(self)
end
---@class Vector3d
---@operator add(any): Vector3d
---@operator add(any): Vector3d
---@operator add(any): Vector3d
---@operator add(any): Vector3d
---@operator add(any): Vector3d
---@operator add(any): boolean
---@operator add(any): boolean
---@operator add(any): boolean
---@operator add(Vector3d): Vector3d
---@operator add(Vector3d): number
---@operator add(Vector3d): any
---@operator add(Vector3d): nil
local Vector3d = {}

---@overload fun(self: Vector3d): nil
---@overload fun(self: Vector3d, other: Vector3d): nil
---@overload fun(self: Vector3d, x: number, y: number, z: number): nil
function Vector3d.set(self, x, y, z)
end
---@overload fun(self: Vector3d, x: number): nil
function Vector3d.setX(self, x)
end
---@overload fun(self: Vector3d, y: number): nil
function Vector3d.setY(self, y)
end
---@overload fun(self: Vector3d, z: number): nil
function Vector3d.setZ(self, z)
end
---@overload fun(self: Vector3d, v: number): nil
function Vector3d.setAll(self, v)
end
---@overload fun(self: Vector3d, other: Vector3d): nil
---@overload fun(self: Vector3d, x: number, y: number, z: number): nil
function Vector3d.add(self, x, y, z)
end
---@overload fun(self: Vector3d, x: number): nil
function Vector3d.addX(self, x)
end
---@overload fun(self: Vector3d, y: number): nil
function Vector3d.addY(self, y)
end
---@overload fun(self: Vector3d, z: number): nil
function Vector3d.addZ(self, z)
end
---@overload fun(self: Vector3d, v: number): nil
function Vector3d.addAll(self, v)
end
---@overload fun(self: Vector3d, other: Vector3d): nil
---@overload fun(self: Vector3d, x: number, y: number, z: number): nil
function Vector3d.sub(self, x, y, z)
end
---@overload fun(self: Vector3d, x: number): nil
function Vector3d.subX(self, x)
end
---@overload fun(self: Vector3d, y: number): nil
function Vector3d.subY(self, y)
end
---@overload fun(self: Vector3d, z: number): nil
function Vector3d.subZ(self, z)
end
---@overload fun(self: Vector3d, v: number): nil
function Vector3d.subAll(self, v)
end
---@overload fun(self: Vector3d, other: Vector3d): nil
---@overload fun(self: Vector3d, x: number, y: number, z: number): nil
function Vector3d.mul(self, x, y, z)
end
---@overload fun(self: Vector3d, x: number): nil
function Vector3d.mulX(self, x)
end
---@overload fun(self: Vector3d, y: number): nil
function Vector3d.mulY(self, y)
end
---@overload fun(self: Vector3d, z: number): nil
function Vector3d.mulZ(self, z)
end
---@overload fun(self: Vector3d, v: number): nil
function Vector3d.mulAll(self, v)
end
---@overload fun(self: Vector3d, other: Vector3d): nil
---@overload fun(self: Vector3d, x: number, y: number, z: number): nil
function Vector3d.div(self, x, y, z)
end
---@overload fun(self: Vector3d, x: number): nil
function Vector3d.divX(self, x)
end
---@overload fun(self: Vector3d, y: number): nil
function Vector3d.divY(self, y)
end
---@overload fun(self: Vector3d, z: number): nil
function Vector3d.divZ(self, z)
end
---@overload fun(self: Vector3d, v: number): nil
function Vector3d.divAll(self, v)
end
---@overload fun(self: Vector3d, other: Vector3d): nil
---@overload fun(self: Vector3d, x: number, y: number, z: number): nil
function Vector3d.mod(self, x, y, z)
end
---@overload fun(self: Vector3d, x: number): nil
function Vector3d.modX(self, x)
end
---@overload fun(self: Vector3d, y: number): nil
function Vector3d.modY(self, y)
end
---@overload fun(self: Vector3d, z: number): nil
function Vector3d.modZ(self, z)
end
---@overload fun(self: Vector3d, v: number): nil
function Vector3d.modAll(self, v)
end
---@overload fun(self: Vector3d, other: Vector3d): nil
---@overload fun(self: Vector3d, x: number, y: number, z: number): nil
function Vector3d.max(self, x, y, z)
end
---@overload fun(self: Vector3d, x: number): nil
function Vector3d.maxX(self, x)
end
---@overload fun(self: Vector3d, y: number): nil
function Vector3d.maxY(self, y)
end
---@overload fun(self: Vector3d, z: number): nil
function Vector3d.maxZ(self, z)
end
---@overload fun(self: Vector3d, v: number): nil
function Vector3d.maxAll(self, v)
end
---@overload fun(self: Vector3d, other: Vector3d): nil
---@overload fun(self: Vector3d, x: number, y: number, z: number): nil
function Vector3d.min(self, x, y, z)
end
---@overload fun(self: Vector3d, x: number): nil
function Vector3d.minX(self, x)
end
---@overload fun(self: Vector3d, y: number): nil
function Vector3d.minY(self, y)
end
---@overload fun(self: Vector3d, z: number): nil
function Vector3d.minZ(self, z)
end
---@overload fun(self: Vector3d, v: number): nil
function Vector3d.minAll(self, v)
end
---@overload fun(self: Vector3d, min: Vector3d, max: Vector3d): nil
---@overload fun(self: Vector3d, x1: number, y1: number, z1: number, x2: number, y2: number, z2: number): nil
function Vector3d.clamp(self, x1, y1, z1, x2, y2, z2)
end
---@overload fun(self: Vector3d, x1: number, x2: number): nil
function Vector3d.clampX(self, x1, x2)
end
---@overload fun(self: Vector3d, y1: number, y2: number): nil
function Vector3d.clampY(self, y1, y2)
end
---@overload fun(self: Vector3d, z1: number, z2: number): nil
function Vector3d.clampZ(self, z1, z2)
end
---@overload fun(self: Vector3d, v1: number, v2: number): nil
function Vector3d.clampAll(self, v1, v2)
end
---@overload fun(self: Vector3d): nil
function Vector3d.neg(self)
end
---@overload fun(self: Vector3d): nil
function Vector3d.negX(self)
end
---@overload fun(self: Vector3d): nil
function Vector3d.negY(self)
end
---@overload fun(self: Vector3d): nil
function Vector3d.negZ(self)
end
---@overload fun(self: Vector3d): nil
function Vector3d.abs(self)
end
---@overload fun(self: Vector3d): nil
function Vector3d.absX(self)
end
---@overload fun(self: Vector3d): nil
function Vector3d.absY(self)
end
---@overload fun(self: Vector3d): nil
function Vector3d.absZ(self)
end
---@overload fun(self: Vector3d): nil
function Vector3d.deg(self)
end
---@overload fun(self: Vector3d): nil
function Vector3d.rad(self)
end
---@overload fun(self: Vector3d): nil
function Vector3d.normalize(self)
end
---@overload fun(self: Vector3d, min: number): nil
---@overload fun(self: Vector3d, min: number, max: number): nil
function Vector3d.clampLength(self, min, max)
end
---@overload fun(self: Vector3d): nil
function Vector3d.floor(self)
end
---@overload fun(self: Vector3d): nil
function Vector3d.ceil(self)
end
---@overload fun(self: Vector3d): nil
function Vector3d.round(self)
end
---@overload fun(self: Vector3d, other: Vector3d, amount: number): nil
function Vector3d.lerp(self, other, amount)
end
---@overload fun(self: Vector3d, other: Vector3d): number
---@overload fun(self: Vector3d, x: number, y: number, z: number): number
function Vector3d.dot(self, x, y, z)
end
---@overload fun(self: Vector3d): Vector3d
function Vector3d.copy(self)
end
---@overload fun(self: Vector3d): number
function Vector3d.len(self)
end
---@overload fun(self: Vector3d): number
function Vector3d.len2(self)
end
---@overload fun(self: Vector3d): ...
function Vector3d.unpack(self)
end
---@overload fun(self: Vector3d): number
function Vector3d.maxElem(self)
end
---@overload fun(self: Vector3d): number
function Vector3d.minElem(self)
end
---@overload fun(self: Vector3d, other: Vector3d): nil
---@overload fun(self: Vector3d, x: number, y: number, z: number): nil
function Vector3d.cross(self, x, y, z)
end
---@class Vector4d
---@operator add(any): Vector4d
---@operator add(any): Vector4d
---@operator add(any): Vector4d
---@operator add(any): Vector4d
---@operator add(any): Vector4d
---@operator add(any): boolean
---@operator add(any): boolean
---@operator add(any): boolean
---@operator add(Vector4d): Vector4d
---@operator add(Vector4d): number
---@operator add(Vector4d): any
---@operator add(Vector4d): nil
local Vector4d = {}

---@overload fun(self: Vector4d): nil
---@overload fun(self: Vector4d, other: Vector4d): nil
---@overload fun(self: Vector4d, x: number, y: number, z: number, w: number): nil
function Vector4d.set(self, x, y, z, w)
end
---@overload fun(self: Vector4d, x: number): nil
function Vector4d.setX(self, x)
end
---@overload fun(self: Vector4d, y: number): nil
function Vector4d.setY(self, y)
end
---@overload fun(self: Vector4d, z: number): nil
function Vector4d.setZ(self, z)
end
---@overload fun(self: Vector4d, w: number): nil
function Vector4d.setW(self, w)
end
---@overload fun(self: Vector4d, v: number): nil
function Vector4d.setAll(self, v)
end
---@overload fun(self: Vector4d, other: Vector4d): nil
---@overload fun(self: Vector4d, x: number, y: number, z: number, w: number): nil
function Vector4d.add(self, x, y, z, w)
end
---@overload fun(self: Vector4d, x: number): nil
function Vector4d.addX(self, x)
end
---@overload fun(self: Vector4d, y: number): nil
function Vector4d.addY(self, y)
end
---@overload fun(self: Vector4d, z: number): nil
function Vector4d.addZ(self, z)
end
---@overload fun(self: Vector4d, w: number): nil
function Vector4d.addW(self, w)
end
---@overload fun(self: Vector4d, v: number): nil
function Vector4d.addAll(self, v)
end
---@overload fun(self: Vector4d, other: Vector4d): nil
---@overload fun(self: Vector4d, x: number, y: number, z: number, w: number): nil
function Vector4d.sub(self, x, y, z, w)
end
---@overload fun(self: Vector4d, x: number): nil
function Vector4d.subX(self, x)
end
---@overload fun(self: Vector4d, y: number): nil
function Vector4d.subY(self, y)
end
---@overload fun(self: Vector4d, z: number): nil
function Vector4d.subZ(self, z)
end
---@overload fun(self: Vector4d, w: number): nil
function Vector4d.subW(self, w)
end
---@overload fun(self: Vector4d, v: number): nil
function Vector4d.subAll(self, v)
end
---@overload fun(self: Vector4d, other: Vector4d): nil
---@overload fun(self: Vector4d, x: number, y: number, z: number, w: number): nil
function Vector4d.mul(self, x, y, z, w)
end
---@overload fun(self: Vector4d, x: number): nil
function Vector4d.mulX(self, x)
end
---@overload fun(self: Vector4d, y: number): nil
function Vector4d.mulY(self, y)
end
---@overload fun(self: Vector4d, z: number): nil
function Vector4d.mulZ(self, z)
end
---@overload fun(self: Vector4d, w: number): nil
function Vector4d.mulW(self, w)
end
---@overload fun(self: Vector4d, v: number): nil
function Vector4d.mulAll(self, v)
end
---@overload fun(self: Vector4d, other: Vector4d): nil
---@overload fun(self: Vector4d, x: number, y: number, z: number, w: number): nil
function Vector4d.div(self, x, y, z, w)
end
---@overload fun(self: Vector4d, x: number): nil
function Vector4d.divX(self, x)
end
---@overload fun(self: Vector4d, y: number): nil
function Vector4d.divY(self, y)
end
---@overload fun(self: Vector4d, z: number): nil
function Vector4d.divZ(self, z)
end
---@overload fun(self: Vector4d, w: number): nil
function Vector4d.divW(self, w)
end
---@overload fun(self: Vector4d, v: number): nil
function Vector4d.divAll(self, v)
end
---@overload fun(self: Vector4d, other: Vector4d): nil
---@overload fun(self: Vector4d, x: number, y: number, z: number, w: number): nil
function Vector4d.mod(self, x, y, z, w)
end
---@overload fun(self: Vector4d, x: number): nil
function Vector4d.modX(self, x)
end
---@overload fun(self: Vector4d, y: number): nil
function Vector4d.modY(self, y)
end
---@overload fun(self: Vector4d, z: number): nil
function Vector4d.modZ(self, z)
end
---@overload fun(self: Vector4d, w: number): nil
function Vector4d.modW(self, w)
end
---@overload fun(self: Vector4d, v: number): nil
function Vector4d.modAll(self, v)
end
---@overload fun(self: Vector4d, other: Vector4d): nil
---@overload fun(self: Vector4d, x: number, y: number, z: number, w: number): nil
function Vector4d.max(self, x, y, z, w)
end
---@overload fun(self: Vector4d, x: number): nil
function Vector4d.maxX(self, x)
end
---@overload fun(self: Vector4d, y: number): nil
function Vector4d.maxY(self, y)
end
---@overload fun(self: Vector4d, z: number): nil
function Vector4d.maxZ(self, z)
end
---@overload fun(self: Vector4d, w: number): nil
function Vector4d.maxW(self, w)
end
---@overload fun(self: Vector4d, v: number): nil
function Vector4d.maxAll(self, v)
end
---@overload fun(self: Vector4d, other: Vector4d): nil
---@overload fun(self: Vector4d, x: number, y: number, z: number, w: number): nil
function Vector4d.min(self, x, y, z, w)
end
---@overload fun(self: Vector4d, x: number): nil
function Vector4d.minX(self, x)
end
---@overload fun(self: Vector4d, y: number): nil
function Vector4d.minY(self, y)
end
---@overload fun(self: Vector4d, z: number): nil
function Vector4d.minZ(self, z)
end
---@overload fun(self: Vector4d, w: number): nil
function Vector4d.minW(self, w)
end
---@overload fun(self: Vector4d, v: number): nil
function Vector4d.minAll(self, v)
end
---@overload fun(self: Vector4d, min: Vector4d, max: Vector4d): nil
---@overload fun(self: Vector4d, x1: number, y1: number, z1: number, w1: number, x2: number, y2: number, z2: number, w2: number): nil
function Vector4d.clamp(self, x1, y1, z1, w1, x2, y2, z2, w2)
end
---@overload fun(self: Vector4d, x1: number, x2: number): nil
function Vector4d.clampX(self, x1, x2)
end
---@overload fun(self: Vector4d, y1: number, y2: number): nil
function Vector4d.clampY(self, y1, y2)
end
---@overload fun(self: Vector4d, z1: number, z2: number): nil
function Vector4d.clampZ(self, z1, z2)
end
---@overload fun(self: Vector4d, w1: number, w2: number): nil
function Vector4d.clampW(self, w1, w2)
end
---@overload fun(self: Vector4d, v1: number, v2: number): nil
function Vector4d.clampAll(self, v1, v2)
end
---@overload fun(self: Vector4d): nil
function Vector4d.neg(self)
end
---@overload fun(self: Vector4d): nil
function Vector4d.negX(self)
end
---@overload fun(self: Vector4d): nil
function Vector4d.negY(self)
end
---@overload fun(self: Vector4d): nil
function Vector4d.negZ(self)
end
---@overload fun(self: Vector4d): nil
function Vector4d.negW(self)
end
---@overload fun(self: Vector4d): nil
function Vector4d.abs(self)
end
---@overload fun(self: Vector4d): nil
function Vector4d.absX(self)
end
---@overload fun(self: Vector4d): nil
function Vector4d.absY(self)
end
---@overload fun(self: Vector4d): nil
function Vector4d.absZ(self)
end
---@overload fun(self: Vector4d): nil
function Vector4d.absW(self)
end
---@overload fun(self: Vector4d): nil
function Vector4d.deg(self)
end
---@overload fun(self: Vector4d): nil
function Vector4d.rad(self)
end
---@overload fun(self: Vector4d): nil
function Vector4d.normalize(self)
end
---@overload fun(self: Vector4d, min: number): nil
---@overload fun(self: Vector4d, min: number, max: number): nil
function Vector4d.clampLength(self, min, max)
end
---@overload fun(self: Vector4d): nil
function Vector4d.floor(self)
end
---@overload fun(self: Vector4d): nil
function Vector4d.ceil(self)
end
---@overload fun(self: Vector4d): nil
function Vector4d.round(self)
end
---@overload fun(self: Vector4d, other: Vector4d, amount: number): nil
function Vector4d.lerp(self, other, amount)
end
---@overload fun(self: Vector4d, other: Vector4d): number
---@overload fun(self: Vector4d, x: number, y: number, z: number, w: number): number
function Vector4d.dot(self, x, y, z, w)
end
---@overload fun(self: Vector4d): Vector4d
function Vector4d.copy(self)
end
---@overload fun(self: Vector4d): number
function Vector4d.len(self)
end
---@overload fun(self: Vector4d): number
function Vector4d.len2(self)
end
---@overload fun(self: Vector4d): ...
function Vector4d.unpack(self)
end
---@overload fun(self: Vector4d): number
function Vector4d.maxElem(self)
end
---@overload fun(self: Vector4d): number
function Vector4d.minElem(self)
end
---@class FigmodelModelPart
local FigmodelModelPart = {}

---@class FiguraModelPart
---@operator add(FiguraModelPart): FiguraModelPart
---@operator add(FiguraModelPart): any
local FiguraModelPart = {}

---@overload fun(self: FiguraModelPart): FiguraRenderType
---@overload fun(self: FiguraModelPart, material: FiguraRenderType, priority: integer): nil
---@overload fun(self: FiguraModelPart, material: FiguraRenderType): nil
function FiguraModelPart.material(self, material, priority)
end
---@overload fun(self: FiguraModelPart): nil
function FiguraModelPart.rebuild(self)
end
---@overload fun(self: FiguraModelPart, newChild: FiguraModelPart): nil
function FiguraModelPart.addChild(self, newChild)
end
---@overload fun(self: FiguraModelPart, childToRemove: FiguraModelPart): nil
function FiguraModelPart.removeChild(self, childToRemove)
end
---@overload fun(self: FiguraModelPart): table
function FiguraModelPart.children(self)
end
---@class Transformable
local Transformable = {}

---@overload fun(self: Transformable): Vector3d
---@overload fun(self: Transformable, origin: Vector3d): nil
---@overload fun(self: Transformable, x: number, y: number, z: number): nil
function Transformable.origin(self, x, y, z)
end
---@overload fun(self: Transformable): Vector3d
function Transformable.totalOrigin(self)
end
---@overload fun(self: Transformable): Vector3d
---@overload fun(self: Transformable, degrees: Vector3d): nil
---@overload fun(self: Transformable, x: number, y: number, z: number): nil
function Transformable.rot(self, x, y, z)
end
---@overload fun(self: Transformable): Vector3d
function Transformable.totalRot(self)
end
---@overload fun(self: Transformable): Vector3d
---@overload fun(self: Transformable, radians: Vector3d): nil
---@overload fun(self: Transformable, x: number, y: number, z: number): nil
function Transformable.rad(self, x, y, z)
end
---@overload fun(self: Transformable): Vector3d
function Transformable.totalRad(self)
end
---@overload fun(self: Transformable): Vector3d
---@overload fun(self: Transformable, scale: Vector3d): nil
---@overload fun(self: Transformable, x: number, y: number, z: number): nil
function Transformable.scale(self, x, y, z)
end
---@overload fun(self: Transformable): Vector3d
function Transformable.totalScale(self)
end
---@overload fun(self: Transformable): Vector3d
---@overload fun(self: Transformable, pos: Vector3d): nil
---@overload fun(self: Transformable, x: number, y: number, z: number): nil
function Transformable.pos(self, x, y, z)
end
---@overload fun(self: Transformable): Vector3d
function Transformable.totalPos(self)
end
---@overload fun(self: Transformable): Vector4d
---@overload fun(self: Transformable, color: Vector4d): nil
---@overload fun(self: Transformable, r: number, g: number, b: number): nil
---@overload fun(self: Transformable, r: number, g: number, b: number, a: number): nil
function Transformable.color(self, r, g, b, a)
end
---@overload fun(self: Transformable): boolean
---@overload fun(self: Transformable, visible: boolean): nil
function Transformable.vis(self, visible)
end
---@class FiguraRenderType
local FiguraRenderType = {}

---@overload fun(renderType: FiguraRenderType, vec: Vector4d): nil
---@overload fun(renderType: FiguraRenderType, pos: Vector2d, size: Vector2d): nil
---@overload fun(renderType: FiguraRenderType, x: integer, y: integer, w: integer, h: integer): nil
function FiguraRenderType.enableScissors(renderType, x, y, w, h)
end
---@overload fun(renderType: FiguraRenderType): nil
function FiguraRenderType.disableScissors(renderType)
end
---@class AvatarTexture
local AvatarTexture = {}

---@class WorldView
---@field entities table
---@field players table
---@field dimension string
---@field height integer
---@field time number
---@field dayTime number
---@field day number
---@field isThundering boolean
local WorldView = {}

---@overload fun(self: WorldView?, x: integer, y: integer, z: integer): BlockStateView?
---@overload fun(self: WorldView?, pos: Vector3d): BlockStateView?
function WorldView.blockAt(self, x, y, z)
end
---@overload fun(self: WorldView?, x: integer, y: integer, z: integer): number
---@overload fun(self: WorldView?, pos: Vector3d): number
function WorldView.redstoneAt(self, x, y, z)
end
---@overload fun(self: WorldView?, x: integer, y: integer, z: integer): number
---@overload fun(self: WorldView?, pos: Vector3d): number
function WorldView.strongRedstoneAt(self, x, y, z)
end
---@overload fun(self: WorldView?, x: integer, y: integer, z: integer): number
---@overload fun(self: WorldView?, pos: Vector3d): number
function WorldView.lightAt(self, x, y, z)
end
---@overload fun(self: WorldView?, x: integer, y: integer, z: integer): number
---@overload fun(self: WorldView?, pos: Vector3d): number
function WorldView.skyLightAt(self, x, y, z)
end
---@overload fun(self: WorldView?, x: integer, y: integer, z: integer): number
---@overload fun(self: WorldView?, pos: Vector3d): number
function WorldView.blockLightAt(self, x, y, z)
end
---@overload fun(self: WorldView?, tickDelta: number): number
---@overload fun(self: WorldView?): number
function WorldView.rainGradient(self, tickDelta)
end
---@overload fun(self: WorldView?, x: integer, y: integer, z: integer): boolean
---@overload fun(self: WorldView?, pos: Vector3d): boolean
function WorldView.isOpenSkyAt(self, x, y, z)
end
---@class BlockStateView
---@field id string
---@field pos Vector3d
---@field collisionShape table
---@field outlineShape table
---@field hasCollision boolean
---@field fullCube boolean
---@field properties table
---@field tags table
---@field fluidTags table
---@field hasBlockEntity boolean
---@field stateString string
---@field conductsRedstone boolean
---@field friction number
---@field speedModifier number
---@field jumpModifier number
---@field hardness number
---@field blastResistance number
---@field opaque boolean
---@field lightBlocked number
---@field emissive boolean
local BlockStateView = {}

---@overload fun(self: BlockStateView?, x: integer, y: integer, z: integer): BlockStateView?
---@overload fun(self: BlockStateView?, pos: Vector3d): BlockStateView?
function BlockStateView.withPos(self, x, y, z)
end
---@class EntityView
---@field world WorldView?
---@field name string
---@field uuid string
---@field type string
---@field isPlayer boolean
---@field isLivingEntity boolean
---@field hasInventory boolean
---@field pos Vector3d
---@field rot Vector2d
---@field dir Vector3d
---@field vel Vector3d
---@field eyeHeight number
---@field boundingBox table
---@field freezeProgress number
---@field freezeTime number
---@field freezeDuration number
---@field airLevel number
---@field air number
---@field maxAir number
---@field healthLevel number
---@field health number
---@field maxHealth number
---@field armor number
---@field absorption number
---@field dyingProgress number
---@field dyingTime number
---@field dyingDuration number
---@field glowing boolean
---@field invisible boolean
---@field silent boolean
---@field onFire boolean
---@field arrowCount integer
---@field stingerCount integer
---@field pose EntityPose
---@field sneaking boolean
---@field sprinting boolean
---@field moving boolean
---@field movingHorizontally boolean
---@field isOnGround boolean
---@field falling boolean
---@field climbing boolean
---@field gliding boolean
---@field blocking boolean
---@field swimming boolean
---@field crawling boolean
---@field riptideSpinning boolean
---@field leftHanded boolean
---@field swinging boolean
---@field swingTime number
---@field swingDuration number
---@field swingingOffHand boolean
---@field slim boolean
---@field inWater boolean
---@field underwater boolean
---@field inLava boolean
---@field inRain boolean
---@field vehicle EntityView?
---@field controlledVehicle EntityView?
---@field passengers table
---@field controllingPassenger EntityView?
---@field mainItem ItemStackView?
---@field offHandItem ItemStackView?
---@field helmet ItemStackView?
---@field chestplate ItemStackView?
---@field leggings ItemStackView?
---@field boots ItemStackView?
---@field activeItem ItemStackView?
---@field itemUseTicks integer
---@field fishing boolean
local EntityView = {}

---@overload fun(self: EntityView?, tickDelta: number): Vector3d
function EntityView.getPos(self, tickDelta)
end
---@overload fun(self: EntityView?, tickDelta: number): Vector2d
function EntityView.getRot(self, tickDelta)
end
---@overload fun(self: EntityView?, tickDelta: number): Vector3d
function EntityView.getDir(self, tickDelta)
end
---@overload fun(self: EntityView?, slot: EquipmentSlot): ItemStackView?
function EntityView.getItem(self, slot)
end
---@class ItemStackView
---@field id string
---@field tags table
---@field name string
---@field stackString string
---@field useAction ItemUseAction
---@field rarity ItemRarity
---@field slot EquipmentSlot
---@field count integer
---@field durability integer
---@field maxDurability integer
---@field popTime integer
---@field repairCost integer
---@field useDuration integer
---@field hasGlint boolean
---@field isBlockItem boolean
---@field isFood boolean
---@field isEnchantable boolean
---@field isDamageable boolean
---@field isStackable boolean
---@field isArmor boolean
---@field isTool boolean
local ItemStackView = {}

---@alias EntityPose
---| "STANDING"
---| "FALL_FLYING"
---| "SLEEPING"
---| "SWIMMING"
---| "SPIN_ATTACK"
---| "CROUCHING"
---| "LONG_JUMPING"
---| "DYING"
---| "CROAKING"
---| "USING_TONGUE"
---| "SITTING"
---| "ROARING"
---| "SNIFFING"
---| "EMERGING"
---| "DIGGING"
---| "SLIDING"
---| "SHOOTING"
---| "INHALING"

---@alias EquipmentSlot
---| "MAINHAND"
---| "OFFHAND"
---| "FEET"
---| "LEGS"
---| "CHEST"
---| "HEAD"
---| "BODY"
---| "SADDLE"

---@alias ItemRarity
---| "COMMON"
---| "UNCOMMON"
---| "RARE"
---| "EPIC"

---@alias ItemUseAction
---| "NONE"
---| "EAT"
---| "DRINK"
---| "BLOCK"
---| "BOW"
---| "TRIDENT"
---| "CROSSBOW"
---| "SPYGLASS"
---| "TOOT_HORN"
---| "BRUSH"
---| "BUNDLE"
---| "SPEAR"

