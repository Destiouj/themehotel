package FGKit.Physics
{
   import Box2D.Collision.Shapes.b2CircleDef;
   import Box2D.Collision.Shapes.b2PolygonDef;
   import Box2D.Common.Math.b2Vec2;
   import Box2D.Dynamics.b2Body;
   import FGKit.Utils;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class PhysicalBodyBox2D extends PhysicalBody
   {
      
      private static var s_polygonDef:b2PolygonDef;
      
      private static var s_circleDef:b2CircleDef;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      if(!(_loc2_ && _loc1_))
      {
         s_polygonDef = new b2PolygonDef();
         if(_loc1_ || Boolean(PhysicalBodyBox2D))
         {
            s_circleDef = new b2CircleDef();
         }
      }
      
      private var m_body:b2Body;
      
      public function PhysicalBodyBox2D(param1:b2Body)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_ || Boolean(this))
            {
               super();
               if(!_loc3_)
               {
                  break;
               }
            }
            this.m_body = param1;
            break;
         }
      }
      
      override public function GetPosition() : Point
      {
         return Box2DUtils.VecToPointScaled(this.m_body.GetPosition());
      }
      
      override public function GetRotation() : Number
      {
         return this.m_body.GetAngle();
      }
      
      override public function GetSpin() : Number
      {
         return this.m_body.GetAngularVelocity();
      }
      
      override public function GetVelocity() : Point
      {
         return Box2DUtils.VecToPointScaled(this.m_body.GetLinearVelocity());
      }
      
      override public function Dispose() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(!_loc2_)
            {
               this.m_body.GetWorld().DestroyBody(this.m_body);
               if(_loc2_ && _loc1_)
               {
                  break;
               }
            }
            this.m_body = null;
            break;
         }
      }
      
      override public function CreatePolygonShape(param1:Array, param2:Number, param3:Number, param4:Number) : PhysicalShape
      {
         var _temp_1:* = true;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = _temp_1;
         if(!_loc6_)
         {
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  loop3:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(s_polygonDef);
                        if(!(_loc6_ && Boolean(param2)))
                        {
                           §§push(param2);
                           if(_loc6_ && Boolean(param3))
                           {
                              break loop3;
                           }
                           §§pop().density = §§pop();
                           if(_loc6_)
                           {
                              break;
                           }
                           §§push(s_polygonDef);
                           if(!_loc7_)
                           {
                              break loop1;
                           }
                           §§push(param3);
                           if(_loc6_)
                           {
                              break loop3;
                           }
                           §§pop().friction = §§pop();
                           if(!_loc7_)
                           {
                              break loop2;
                           }
                           §§push(s_polygonDef);
                           if(_loc6_)
                           {
                              break loop1;
                           }
                        }
                        §§push(param4);
                        break loop3;
                     }
                     §§push(s_polygonDef);
                     break loop1;
                  }
                  §§pop().restitution = §§pop();
                  if(!_loc6_)
                  {
                     break loop4;
                  }
                  break;
               }
            }
            §§pop().vertexCount = param1.length;
         }
         break loop2;
      }
      
      override public function CreateCircleShape(param1:Number, param2:Number, param3:Number, param4:Number) : PhysicalShape
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  while(true)
                  {
                     if(!_loc5_)
                     {
                        §§push(s_circleDef);
                        if(_loc5_ && Boolean(param3))
                        {
                           break;
                        }
                        §§push(param2);
                        if(!(_loc6_ || Boolean(param2)))
                        {
                           break loop1;
                        }
                        §§pop().density = §§pop();
                        if(!(_loc6_ || Boolean(this)))
                        {
                           break loop0;
                        }
                        §§push(s_circleDef);
                        if(_loc5_ && Boolean(this))
                        {
                           break loop2;
                        }
                        §§push(param3);
                        if(_loc5_)
                        {
                           break loop1;
                        }
                        §§pop().friction = §§pop();
                        if(_loc5_)
                        {
                           break loop0;
                        }
                     }
                     §§push(s_circleDef);
                     if(!_loc5_)
                     {
                        break;
                     }
                     break loop2;
                  }
                  §§push(param4);
                  if(_loc6_ || Boolean(param1))
                  {
                     §§pop().restitution = §§pop();
                     if(_loc6_)
                     {
                        §§push(s_circleDef);
                        break;
                     }
                     break loop0;
                  }
                  break loop1;
               }
               §§push(param1);
               if(_loc6_ || Boolean(param3))
               {
                  §§push(§§pop() * Utils.PhysicsScale);
               }
               break;
            }
            §§pop().radius = §§pop();
            break;
         }
         return new PhysicalShapeBox2D(this.m_body.CreateShape(s_circleDef));
      }
      
      override public function CreateRectangleShape(param1:Rectangle, param2:Number, param3:Number, param4:Number, param5:Number) : PhysicalShape
      {
         §§push(false);
         var _loc8_:Boolean = true;
         var _loc9_:* = §§pop();
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  if(!(_loc9_ && Boolean(this)))
                  {
                     §§push(s_polygonDef);
                     if(!(_loc8_ || Boolean(param3)))
                     {
                        break;
                     }
                     §§push(param3);
                     if(_loc9_)
                     {
                        break loop1;
                     }
                     §§pop().density = §§pop();
                     if(!_loc8_)
                     {
                        break loop0;
                     }
                  }
                  §§push(s_polygonDef);
                  if(!_loc9_)
                  {
                     break;
                  }
                  §§goto(addr0071);
               }
               §§push(param4);
               if(_loc9_ && Boolean(param3))
               {
                  break;
               }
               §§pop().friction = §§pop();
               if(!(_loc9_ && Boolean(param2)))
               {
                  break loop0;
               }
               §§goto(addr0076);
            }
            §§pop().restitution = §§pop();
            addr0076:
            while(true)
            {
               §§push(param1.width * 0.5);
               if(!_loc9_)
               {
                  §§push(§§pop() * Utils.PhysicsScale);
                  if(_loc9_ && Boolean(param2))
                  {
                     break;
                  }
               }
               §§push(Number(§§pop()));
               break;
            }
            var _loc6_:* = §§pop();
            while(true)
            {
               §§push(param1.height * 0.5);
               if(!(_loc9_ && Boolean(this)))
               {
                  §§push(§§pop() * Utils.PhysicsScale);
                  if(_loc9_ && Boolean(param1))
                  {
                     break;
                  }
               }
               §§push(Number(§§pop()));
               break;
            }
            var _loc7_:* = §§pop();
            if(_loc8_)
            {
               while(true)
               {
                  §§push(s_polygonDef);
                  §§push(_loc6_);
                  §§push(_loc7_);
                  §§push(§§findproperty(b2Vec2));
                  §§push(param1.x * Utils.PhysicsScale);
                  if(!_loc9_)
                  {
                     §§push(_loc6_);
                     if(!_loc8_)
                     {
                        break;
                     }
                     §§push(§§pop() + §§pop());
                  }
                  §§push(param1.y * Utils.PhysicsScale);
                  if(_loc8_ || Boolean(param3))
                  {
                     break;
                  }
                  addr011f:
                  §§pop().SetAsOrientedBox(§§pop(),§§pop(),new §§pop().b2Vec2(§§pop(),§§pop()),param2);
               }
               §§goto(addr011f);
            }
            return new PhysicalShapeBox2D(this.m_body.CreateShape(s_polygonDef));
         }
         addr0071:
         §§push(s_polygonDef);
         §§push(param5);
         break loop1;
      }
      
      public function GetRawBody() : b2Body
      {
         return this.m_body;
      }
      
      override public function Initialize() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_ || _loc1_)
         {
            this.m_body.SetMassFromShapes();
         }
      }
      
      override public function ApplyForce(param1:Point, param2:Point) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         if(_loc3_)
         {
            this.m_body.ApplyForce(new b2Vec2(param1.x,param1.y),Box2DUtils.PointToVecScaled(param2));
         }
      }
      
      override public function ApplyImpulse(param1:Point, param2:Point) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         if(!(_loc4_ && Boolean(param1)))
         {
            this.m_body.ApplyImpulse(new b2Vec2(param1.x,param1.y),Box2DUtils.PointToVecScaled(param2));
         }
      }
      
      override public function ApplyTorque(param1:Number) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(param1))
         {
            this.m_body.ApplyTorque(param1);
         }
      }
      
      override public function IsDynamic() : Boolean
      {
         return this.m_body.IsDynamic();
      }
   }
}

