package Box2D.Dynamics.Joints
{
   import Box2D.Common.Math.b2Vec2;
   import Box2D.Dynamics.b2Body;
   import Box2D.Dynamics.b2TimeStep;
   
   public class b2Joint
   {
      
      public static const e_revoluteJoint:int = 1;
      
      public static const e_distanceJoint:int = 3;
      
      public static const e_pulleyJoint:int = 4;
      
      public static const e_mouseJoint:int = 5;
      
      public static const e_gearJoint:int = 6;
      
      public static const e_inactiveLimit:int = 0;
      
      public static const e_atLowerLimit:int = 1;
      
      public static const e_atUpperLimit:int = 2;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      
      public static const e_unknownJoint:int = 0;
      
      if(!(_loc1_ && _loc1_))
      {
         e_revoluteJoint = 1;
      }
      
      public static const e_prismaticJoint:int = 2;
      
      while(true)
      {
         if(!(_loc1_ && _loc1_))
         {
            e_distanceJoint = 3;
            e_pulleyJoint = 4;
            e_mouseJoint = 5;
            e_gearJoint = 6;
            e_inactiveLimit = 0;
            if(_loc1_ && _loc2_)
            {
               break;
            }
         }
         e_atLowerLimit = 1;
         if(_loc2_ || _loc1_)
         {
            e_atUpperLimit = 2;
         }
         break;
      }
      
      public static const e_equalLimits:int = 3;
      
      public var m_type:int;
      
      public var m_prev:b2Joint;
      
      public var m_next:b2Joint;
      
      public var m_node1:b2JointEdge;
      
      public var m_node2:b2JointEdge;
      
      public var m_body1:b2Body;
      
      public var m_body2:b2Body;
      
      public var m_inv_dt:Number;
      
      public var m_islandFlag:Boolean;
      
      public var m_collideConnected:Boolean;
      
      public var m_userData:*;
      
      public function b2Joint(param1:b2JointDef)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_)
         {
            this.m_node1 = new b2JointEdge();
            this.m_node2 = new b2JointEdge();
            super();
            this.m_type = param1.type;
         }
         this.m_prev = null;
         this.m_next = null;
         if(!_loc2_)
         {
            this.m_body1 = param1.body1;
            this.m_body2 = param1.body2;
            this.m_collideConnected = param1.collideConnected;
            this.m_islandFlag = false;
            this.m_userData = param1.userData;
         }
      }
      
      public static function Create(param1:b2JointDef, param2:*) : b2Joint
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         var _loc3_:b2Joint = null;
         §§push(param1.type);
         if(_loc5_ || Boolean(_loc3_))
         {
            var _loc4_:* = §§pop();
            loop0:
            while(true)
            {
               loop1:
               while(true)
               {
                  §§push(e_distanceJoint);
                  §§push(_loc4_);
                  if(!(_loc6_ && Boolean(b2Joint)))
                  {
                     if(§§pop() !== §§pop())
                     {
                        loop2:
                        while(true)
                        {
                           loop3:
                           while(true)
                           {
                              §§push(e_mouseJoint);
                              §§push(_loc4_);
                              if(!_loc6_)
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    addr00f1:
                                    §§push(1);
                                    break loop0;
                                 }
                                 while(true)
                                 {
                                    §§push(e_prismaticJoint);
                                    if(!_loc6_)
                                    {
                                       §§push(_loc4_);
                                       if(!_loc5_)
                                       {
                                          break;
                                       }
                                       if(§§pop() === §§pop())
                                       {
                                          §§push(2);
                                          break loop0;
                                       }
                                       §§push(e_revoluteJoint);
                                       if(_loc6_)
                                       {
                                          break loop3;
                                       }
                                       §§push(_loc4_);
                                       if(!_loc5_)
                                       {
                                          break;
                                       }
                                       if(§§pop() === §§pop())
                                       {
                                          if(_loc6_ && Boolean(param1))
                                          {
                                             break loop1;
                                          }
                                          §§push(3);
                                          if(_loc5_)
                                          {
                                             break loop0;
                                          }
                                       }
                                       else
                                       {
                                          §§push(e_pulleyJoint);
                                       }
                                    }
                                    §§push(_loc4_);
                                    if(_loc5_ || Boolean(b2Joint))
                                    {
                                       break;
                                    }
                                    break loop2;
                                 }
                              }
                              if(§§pop() === §§pop())
                              {
                                 if(!_loc6_)
                                 {
                                    §§push(4);
                                    if(_loc5_)
                                    {
                                       break;
                                    }
                                    break loop0;
                                 }
                                 break loop1;
                              }
                              §§push(e_gearJoint);
                              §§push(_loc4_);
                              break loop2;
                           }
                           break loop0;
                        }
                        if(§§pop() === §§pop())
                        {
                           break;
                        }
                        §§push(6);
                        break loop0;
                     }
                     if(_loc5_)
                     {
                        §§push(0);
                        break loop0;
                     }
                     §§goto(addr00f1);
                  }
                  break loop2;
               }
               §§push(5);
               break;
            }
         }
         switch(§§pop())
         {
            case 0:
               _loc3_ = new b2DistanceJoint(param1 as b2DistanceJointDef);
               break;
            case 1:
               _loc3_ = new b2MouseJoint(param1 as b2MouseJointDef);
               break;
            case 2:
               _loc3_ = new b2PrismaticJoint(param1 as b2PrismaticJointDef);
               break;
            case 3:
               _loc3_ = new b2RevoluteJoint(param1 as b2RevoluteJointDef);
               break;
            case 4:
               _loc3_ = new b2PulleyJoint(param1 as b2PulleyJointDef);
               break;
            case 5:
               _loc3_ = new b2GearJoint(param1 as b2GearJointDef);
         }
         return _loc3_;
      }
      
      public static function Destroy(param1:b2Joint, param2:*) : void
      {
      }
      
      public function GetType() : int
      {
         return this.m_type;
      }
      
      public function GetAnchor1() : b2Vec2
      {
         return null;
      }
      
      public function GetAnchor2() : b2Vec2
      {
         return null;
      }
      
      public function GetReactionForce() : b2Vec2
      {
         return null;
      }
      
      public function GetReactionTorque() : Number
      {
         return 0;
      }
      
      public function GetBody1() : b2Body
      {
         return this.m_body1;
      }
      
      public function GetBody2() : b2Body
      {
         return this.m_body2;
      }
      
      public function GetNext() : b2Joint
      {
         return this.m_next;
      }
      
      public function GetUserData() : *
      {
         return this.m_userData;
      }
      
      public function SetUserData(param1:*) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!(_loc3_ && Boolean(_loc3_)))
         {
            this.m_userData = param1;
         }
      }
      
      public function InitVelocityConstraints(param1:b2TimeStep) : void
      {
      }
      
      public function SolveVelocityConstraints(param1:b2TimeStep) : void
      {
      }
      
      public function InitPositionConstraints() : void
      {
      }
      
      public function SolvePositionConstraints() : Boolean
      {
         return false;
      }
   }
}

