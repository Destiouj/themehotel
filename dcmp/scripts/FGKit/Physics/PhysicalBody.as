package FGKit.Physics
{
   import Box2D.Collision.Shapes.b2CircleShape;
   import Box2D.Collision.Shapes.b2PolygonShape;
   import Box2D.Collision.Shapes.b2Shape;
   import FGKit.Utils;
   import flash.errors.IllegalOperationError;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class PhysicalBody
   {
      
      private static var s_tempPoint:Point;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      if(!(_loc2_ && Boolean(PhysicalBody)))
      {
         s_tempPoint = new Point();
      }
      
      public function PhysicalBody()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_)
         {
            super();
         }
      }
      
      public function GetPosition() : Point
      {
         throw new IllegalOperationError();
      }
      
      public function SetPosition(param1:Point) : void
      {
      }
      
      public function SetRotation(param1:Number) : void
      {
      }
      
      public function GetRotation() : Number
      {
         throw new IllegalOperationError();
      }
      
      public function GetSpin() : Number
      {
         throw new IllegalOperationError();
      }
      
      public function GetVelocity() : Point
      {
         throw new IllegalOperationError();
      }
      
      public function SetVelocity(param1:Point) : void
      {
      }
      
      public function SetSpin(param1:Number) : void
      {
      }
      
      public function Dispose() : void
      {
         throw new IllegalOperationError();
      }
      
      public function CreatePolygonShape(param1:Array, param2:Number, param3:Number, param4:Number) : PhysicalShape
      {
         throw new IllegalOperationError();
      }
      
      public function CreateCircleShape(param1:Number, param2:Number, param3:Number, param4:Number) : PhysicalShape
      {
         throw new IllegalOperationError();
      }
      
      public function CreateRectangleShape(param1:Rectangle, param2:Number, param3:Number, param4:Number, param5:Number) : PhysicalShape
      {
         throw new IllegalOperationError();
      }
      
      public function CreateShapeFromB2Shape(param1:b2Shape, param2:Matrix, param3:Number, param4:Number, param5:Number) : PhysicalShape
      {
         §§push(false);
         var _loc11_:Boolean = true;
         var _loc12_:* = §§pop();
         var _loc6_:b2PolygonShape = null;
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         var _loc9_:Point = null;
         var _loc10_:b2CircleShape = null;
         if(_loc11_)
         {
            if(!(param1 is b2PolygonShape))
            {
               if(param1 is b2CircleShape)
               {
                  _loc10_ = param1 as b2CircleShape;
                  if(!(_loc12_ && Boolean(param2)))
                  {
                     return this.CreateCircleShape(_loc10_.m_radius,param3,param4,param5);
                  }
               }
               throw new IllegalOperationError();
            }
         }
         _loc6_ = param1 as b2PolygonShape;
         _loc7_ = [];
         if(_loc11_)
         {
            _loc8_ = 0;
         }
         loop0:
         while(_loc8_ < _loc6_.m_vertexCount)
         {
            s_tempPoint.x = _loc6_.m_vertices[_loc8_].x;
            if(_loc11_)
            {
               s_tempPoint.y = _loc6_.m_vertices[_loc8_].y;
            }
            _loc9_ = new Point(_loc6_.m_vertices[_loc8_].x,_loc6_.m_vertices[_loc8_].y);
            loop1:
            while(true)
            {
               while(true)
               {
                  if(!_loc12_)
                  {
                     if(param2 == null)
                     {
                        break;
                     }
                     if(_loc12_)
                     {
                        break loop1;
                     }
                  }
                  _loc9_ = param2.transformPoint(_loc9_);
                  break;
               }
               _loc7_.push(_loc9_);
               if(!_loc12_)
               {
                  break;
               }
               continue loop0;
            }
            _loc8_++;
         }
         return this.CreatePolygonShape(_loc7_,param3,param4,param5);
      }
      
      public function GetTransform() : Matrix
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         var _loc1_:Matrix = new Matrix();
         if(!(_loc3_ && _loc2_))
         {
            Utils.BuildTransformMatrix(this.GetPosition(),this.GetRotation(),new Point(1,1),_loc1_);
         }
         return _loc1_;
      }
      
      public function ApplyForce(param1:Point, param2:Point) : void
      {
      }
      
      public function ApplyImpulse(param1:Point, param2:Point) : void
      {
      }
      
      public function ApplyTorque(param1:Number) : void
      {
      }
      
      public function IsDynamic() : Boolean
      {
         throw new IllegalOperationError();
      }
      
      public function SetLinearDamping(param1:Number) : void
      {
      }
      
      public function SetAngularDamping(param1:Number) : void
      {
      }
      
      public function GetMass() : Number
      {
         throw new IllegalOperationError();
      }
      
      public function Initialize() : void
      {
      }
      
      public function SetCollisionGroup(param1:int, param2:int) : void
      {
      }
      
      public function SetCollisionCategory(param1:int, param2:int) : void
      {
      }
      
      public function IsInWorld() : Boolean
      {
         throw new IllegalOperationError();
      }
   }
}

