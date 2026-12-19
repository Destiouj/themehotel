package FGKit.Physics
{
   import Box2D.Collision.b2AABB;
   import Box2D.Dynamics.Joints.b2RevoluteJoint;
   import Box2D.Dynamics.Joints.b2RevoluteJointDef;
   import Box2D.Dynamics.b2BodyDef;
   import Box2D.Dynamics.b2World;
   import FGKit.Utils;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class PhysicalWorldBox2D extends PhysicalWorld
   {
      
      private static var s_bodyDef:b2BodyDef;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      if(_loc2_)
      {
         s_bodyDef = new b2BodyDef();
      }
      
      private var m_world:b2World;
      
      private var m_groundBody:PhysicalBody;
      
      public function PhysicalWorldBox2D(param1:Rectangle, param2:Point)
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc3_:b2AABB = null;
         if(!(_loc4_ && Boolean(param1)))
         {
            super();
         }
         _loc3_ = new b2AABB();
         while(true)
         {
            if(_loc5_ || Boolean(param2))
            {
               _loc3_.lowerBound = Box2DUtils.PointToVecScaled(param1.topLeft);
               if(!(_loc5_ || Boolean(param1)))
               {
                  break;
               }
               _loc3_.upperBound = Box2DUtils.PointToVecScaled(param1.bottomRight);
               if(_loc4_)
               {
                  break;
               }
            }
            this.m_world = new b2World(_loc3_,Box2DUtils.PointToVecScaled(param2),true);
            if(_loc5_)
            {
               break;
            }
            §§goto(addr00b9);
         }
         this.m_groundBody = new PhysicalBodyBox2D(this.m_world.GetGroundBody());
         addr00b9:
      }
      
      public function GetRawWorld() : b2World
      {
         return this.m_world;
      }
      
      override public function CreateBody(param1:Point, param2:Number, param3:Number, param4:Number) : PhysicalBody
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         if(!_loc5_)
         {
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
                        §§push(s_bodyDef);
                        if(_loc6_ || Boolean(param1))
                        {
                           §§push(§§pop().position);
                           if(!_loc6_)
                           {
                              break;
                           }
                           §§push(param1.x * Utils.PhysicsScale);
                           if(_loc5_)
                           {
                              break loop2;
                           }
                           §§pop().x = §§pop();
                           if(!(_loc6_ || Boolean(param1)))
                           {
                              break loop1;
                           }
                           §§push(s_bodyDef);
                           if(_loc5_)
                           {
                              break loop0;
                           }
                        }
                        §§push(§§pop().position);
                        break;
                     }
                     §§push(param1.y * Utils.PhysicsScale);
                     break;
                  }
                  §§pop().y = §§pop();
                  while(true)
                  {
                     if(_loc6_ || Boolean(param1))
                     {
                        §§push(s_bodyDef);
                        if(_loc6_ || Boolean(this))
                        {
                           §§push(param2);
                           if(_loc5_)
                           {
                              break;
                           }
                           §§pop().angle = §§pop();
                           if(_loc5_)
                           {
                              break loop1;
                           }
                           §§push(s_bodyDef);
                           if(!(_loc5_ && Boolean(param2)))
                           {
                              break loop0;
                           }
                        }
                        §§goto(addr00dd);
                     }
                     §§goto(addr00da);
                  }
                  §§goto(addr00df);
               }
            }
            §§push(param3);
            if(!(_loc5_ && Boolean(param3)))
            {
               §§pop().linearDamping = §§pop();
               if(_loc5_)
               {
                  break loop1;
               }
               addr00dd:
               addr00da:
               §§push(s_bodyDef);
               §§push(param4);
            }
            addr00df:
            §§pop().angularDamping = §§pop();
         }
         break loop1;
      }
      
      override public function Update(param1:Number, param2:Number) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(!_loc3_)
         {
            this.m_world.Step(param1,param2);
         }
      }
      
      override public function GetGroundBody() : PhysicalBody
      {
         return this.m_groundBody;
      }
      
      override public function CreateRevoluteJoint(param1:PhysicalBody, param2:PhysicalBody, param3:Point, param4:Number = NaN, param5:Number = NaN) : PhysicalRevoluteJoint
      {
         §§push(false);
         var _loc7_:Boolean = true;
         var _loc8_:* = §§pop();
         var _loc6_:b2RevoluteJointDef = new b2RevoluteJointDef();
         _loc6_.Initialize((param1 as PhysicalBodyBox2D).GetRawBody(),(param2 as PhysicalBodyBox2D).GetRawBody(),Box2DUtils.PointToVecScaled(param3));
         if(!_loc8_)
         {
            loop0:
            while(true)
            {
               §§push(!isNaN(param4));
               if(!(_loc8_ && Boolean(param2)))
               {
                  var _temp_3:* = §§pop();
                  §§push(_temp_3);
                  if(_temp_3)
                  {
                     if(!_loc8_)
                     {
                        §§pop();
                        if(_loc8_)
                        {
                           break;
                        }
                        §§push(!isNaN(param5));
                     }
                  }
               }
               if(§§pop())
               {
                  while(true)
                  {
                     if(!_loc8_)
                     {
                        break loop0;
                     }
                     _loc6_.upperAngle = param5;
                     addr00a4:
                     break;
                  }
               }
            }
            _loc6_.enableLimit = true;
            while(true)
            {
               if(_loc7_)
               {
                  _loc6_.lowerAngle = param4;
                  if(!_loc7_)
                  {
                     break;
                  }
               }
               §§goto(addr00a4);
            }
         }
         return new PhysicalRevoluteJointBox2D(this.m_world.CreateJoint(_loc6_) as b2RevoluteJoint);
      }
   }
}

