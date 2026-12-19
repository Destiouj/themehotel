package Box2D.Dynamics
{
   import Box2D.Collision.Shapes.b2MassData;
   import Box2D.Collision.Shapes.b2Shape;
   import Box2D.Collision.Shapes.b2ShapeDef;
   import Box2D.Common.Math.b2Mat22;
   import Box2D.Common.Math.b2Math;
   import Box2D.Common.Math.b2Sweep;
   import Box2D.Common.Math.b2Vec2;
   import Box2D.Common.Math.b2XForm;
   import Box2D.Dynamics.Contacts.b2ContactEdge;
   import Box2D.Dynamics.Joints.b2JointEdge;
   
   public class b2Body
   {
      
      private static var s_xf1:b2XForm;
      
      public static var e_sleepFlag:uint = 8;
      
      public static var e_allowSleepFlag:uint = 16;
      
      public static var e_bulletFlag:uint = 32;
      
      public static var e_fixedRotationFlag:uint = 64;
      
      public static var e_staticType:uint = 1;
      
      public static var e_dynamicType:uint = 2;
      
      public static var e_maxTypes:uint = 3;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      
      private static var s_massData:b2MassData = new b2MassData();
      
      if(_loc2_)
      {
         s_xf1 = new b2XForm();
      }
      
      public static var e_frozenFlag:uint = 2;
      
      public static var e_islandFlag:uint = 4;
      
      loop0:
      while(true)
      {
         while(true)
         {
            if(!_loc1_)
            {
               e_sleepFlag = 8;
               e_allowSleepFlag = 16;
               if(_loc1_)
               {
                  break;
               }
               e_bulletFlag = 32;
               if(_loc1_)
               {
                  break loop0;
               }
            }
            e_fixedRotationFlag = 64;
            if(_loc2_)
            {
               break;
            }
            addr009b:
            e_maxTypes = 3;
            break loop0;
         }
         e_staticType = 1;
         if(!_loc1_)
         {
            e_dynamicType = 2;
         }
         §§goto(addr009b);
      }
      
      public var m_flags:uint;
      
      public var m_type:int;
      
      public var m_xf:b2XForm;
      
      public var m_sweep:b2Sweep;
      
      public var m_linearVelocity:b2Vec2;
      
      public var m_angularVelocity:Number;
      
      public var m_force:b2Vec2;
      
      public var m_torque:Number;
      
      public var m_world:b2World;
      
      public var m_prev:b2Body;
      
      public var m_next:b2Body;
      
      public var m_shapeList:b2Shape;
      
      public var m_shapeCount:int;
      
      public var m_jointList:b2JointEdge;
      
      public var m_contactList:b2ContactEdge;
      
      public var m_mass:Number;
      
      public var m_invMass:Number;
      
      public var m_I:Number;
      
      public var m_invI:Number;
      
      public var m_linearDamping:Number;
      
      public var m_angularDamping:Number;
      
      public var m_sleepTime:Number;
      
      public var m_userData:*;
      
      public function b2Body(param1:b2BodyDef, param2:b2World)
      {
         var _temp_1:* = true;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = _temp_1;
         this.m_xf = new b2XForm();
         this.m_sweep = new b2Sweep();
         this.m_linearVelocity = new b2Vec2();
         this.m_force = new b2Vec2();
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  if(_loc7_ || Boolean(_loc3_))
                  {
                     super();
                     loop26:
                     while(true)
                     {
                        loop27:
                        while(true)
                        {
                           while(true)
                           {
                              if(_loc7_ || Boolean(param2))
                              {
                                 this.m_flags = 0;
                                 if(!_loc7_)
                                 {
                                    break;
                                 }
                                 §§push(param1.isBullet);
                                 if(_loc6_ && Boolean(_loc3_))
                                 {
                                    break loop27;
                                 }
                                 if(!§§pop())
                                 {
                                    break loop26;
                                 }
                              }
                              this.m_flags |= e_bulletFlag;
                              break loop26;
                           }
                           §§goto(addr00d7);
                        }
                        if(§§pop())
                        {
                           this.m_flags |= e_fixedRotationFlag;
                        }
                        while(true)
                        {
                           §§push(param1.allowSleep);
                           if(!(_loc6_ && Boolean(param1)))
                           {
                              if(§§pop())
                              {
                                 if(!(_loc7_ || Boolean(this)))
                                 {
                                    break;
                                 }
                                 this.m_flags |= e_allowSleepFlag;
                              }
                              §§push(param1.isSleeping);
                           }
                           §§goto(addr00d3);
                        }
                        §§goto(addr00ec);
                     }
                     while(true)
                     {
                        §§push(param1.fixedRotation);
                        if(!(_loc6_ && Boolean(_loc3_)))
                        {
                           break loop27;
                        }
                        addr00d3:
                        if(§§pop())
                        {
                           addr00d7:
                           this.m_flags |= e_sleepFlag;
                           if(!_loc7_)
                           {
                              break;
                           }
                        }
                        this.m_world = param2;
                        break;
                     }
                     addr00ec:
                     §§push(this.m_xf);
                     if(_loc6_)
                     {
                        break;
                     }
                     §§pop().position.SetV(param1.position);
                     §§push(this.m_xf);
                     if(_loc6_)
                     {
                        break;
                     }
                     §§push(§§pop().R);
                     if(!(_loc7_ || Boolean(param1)))
                     {
                        break loop1;
                     }
                     §§pop().Set(param1.angle);
                     §§push(this.m_sweep);
                     if(!(_loc7_ || Boolean(this)))
                     {
                        break loop0;
                     }
                     §§pop().localCenter.SetV(param1.massData.center);
                     §§push(this.m_sweep);
                     if(!(_loc7_ || Boolean(param2)))
                     {
                        break loop0;
                     }
                     §§pop().t0 = 1;
                  }
                  §§push(this.m_sweep);
                  break loop0;
               }
               §§goto(addr0169);
            }
            var _loc3_:b2Mat22 = §§pop();
            var _loc4_:b2Vec2 = this.m_sweep.localCenter;
            loop3:
            while(true)
            {
               loop4:
               while(true)
               {
                  loop17:
                  while(true)
                  {
                     loop19:
                     while(true)
                     {
                        loop20:
                        while(true)
                        {
                           loop21:
                           while(true)
                           {
                              §§push(this.m_sweep);
                              if(_loc7_ || Boolean(_loc3_))
                              {
                                 §§push(§§pop().c);
                                 if(!(_loc7_ || Boolean(this)))
                                 {
                                    break loop20;
                                 }
                                 loop22:
                                 while(true)
                                 {
                                    loop23:
                                    while(true)
                                    {
                                       loop24:
                                       while(true)
                                       {
                                          while(true)
                                          {
                                             §§push(_loc3_.col1);
                                             if(_loc7_ || Boolean(_loc3_))
                                             {
                                                §§push(§§pop().x);
                                                if(_loc6_)
                                                {
                                                   break loop19;
                                                }
                                                §§push(_loc4_.x);
                                                if(!(_loc7_ || Boolean(this)))
                                                {
                                                   break loop17;
                                                }
                                                §§push(§§pop() * §§pop());
                                                if(_loc6_ && Boolean(_loc3_))
                                                {
                                                   break loop4;
                                                }
                                                §§push(_loc3_.col2);
                                                if(!_loc7_)
                                                {
                                                   break;
                                                }
                                                §§push(§§pop().x);
                                                §§push(_loc4_.y);
                                                if(_loc6_ && Boolean(param1))
                                                {
                                                   break loop24;
                                                }
                                                §§push(§§pop() * §§pop());
                                                if(!(_loc7_ || Boolean(param1)))
                                                {
                                                   break loop23;
                                                }
                                                §§pop().x = §§pop() + §§pop();
                                                §§push(this.m_sweep);
                                                if(!(_loc7_ || Boolean(_loc3_)))
                                                {
                                                   break loop22;
                                                }
                                                §§push(§§pop().c);
                                                if(!(_loc7_ || Boolean(param1)))
                                                {
                                                   break loop20;
                                                }
                                                §§push(_loc3_.col1);
                                             }
                                             §§push(§§pop().y);
                                             §§push(_loc4_.x);
                                             if(!(_loc6_ && Boolean(param2)))
                                             {
                                                §§push(§§pop() * §§pop());
                                                §§push(_loc3_.col2);
                                                break;
                                             }
                                             break loop17;
                                          }
                                          §§push(§§pop().y);
                                          §§push(_loc4_.y);
                                          break;
                                       }
                                       §§push(§§pop() * §§pop());
                                       if(!_loc6_)
                                       {
                                          break;
                                       }
                                       break loop17;
                                    }
                                    §§pop().y = §§pop() + §§pop();
                                    if(_loc7_ || Boolean(this))
                                    {
                                       §§push(this.m_sweep);
                                       if(!_loc6_)
                                       {
                                          break;
                                       }
                                       break loop3;
                                    }
                                    break loop21;
                                 }
                              }
                              break loop22;
                           }
                           §§goto(addr04a5);
                        }
                        §§goto(addr02c3);
                     }
                     §§goto(addr02d8);
                  }
                  §§pop().x = §§pop() + §§pop();
                  §§push(this.m_sweep);
                  if(!_loc6_)
                  {
                     break loop3;
                  }
                  §§goto(addr02eb);
               }
               while(true)
               {
                  §§push(this.m_xf);
                  if(!_loc6_)
                  {
                     §§push(§§pop().position);
                     if(!_loc6_)
                     {
                        §§push(§§pop().x);
                        break loop17;
                     }
                     §§goto(addr02d5);
                  }
                  §§goto(addr02d3);
               }
               §§goto(addr02d8);
            }
            addr02d8:
            addr02c3:
            §§push(§§pop().c);
            §§push(this.m_sweep.c.y);
            if(_loc7_)
            {
               addr02d5:
               addr02d3:
               §§push(§§pop() + this.m_xf.position.y);
            }
            §§pop().y = §§pop();
            loop5:
            while(true)
            {
               loop6:
               while(true)
               {
                  loop12:
                  while(true)
                  {
                     loop13:
                     while(true)
                     {
                        loop14:
                        while(true)
                        {
                           while(true)
                           {
                              if(!(_loc6_ && Boolean(this)))
                              {
                                 addr02eb:
                                 this.m_sweep.c0.SetV(this.m_sweep.c);
                                 this.m_jointList = null;
                                 this.m_contactList = null;
                                 this.m_prev = null;
                                 if(!_loc7_)
                                 {
                                    break;
                                 }
                                 this.m_next = null;
                                 if(!_loc7_)
                                 {
                                    break loop14;
                                 }
                                 this.m_linearDamping = param1.linearDamping;
                                 if(!_loc7_)
                                 {
                                    break loop13;
                                 }
                                 this.m_angularDamping = param1.angularDamping;
                                 this.m_force.Set(0,0);
                                 this.m_torque = 0;
                                 if(_loc7_)
                                 {
                                    this.m_linearVelocity.SetZero();
                                    this.m_angularVelocity = 0;
                                 }
                                 this.m_sleepTime = 0;
                                 if(_loc6_ && Boolean(param2))
                                 {
                                    break loop12;
                                 }
                                 this.m_invMass = 0;
                                 if(!(_loc7_ || Boolean(_loc3_)))
                                 {
                                    break loop6;
                                 }
                                 this.m_I = 0;
                                 if(_loc6_ && Boolean(_loc3_))
                                 {
                                    break loop5;
                                 }
                              }
                              this.m_invI = 0;
                              break;
                           }
                           this.m_mass = param1.massData.mass;
                           while(true)
                           {
                              §§push(this.m_mass);
                              if(_loc7_ || Boolean(param2))
                              {
                                 §§push(0);
                                 if(!_loc6_)
                                 {
                                    if(§§pop() > §§pop())
                                    {
                                       this.m_invMass = 1 / this.m_mass;
                                    }
                                    break loop5;
                                 }
                                 §§goto(addr0402);
                              }
                              §§goto(addr0427);
                           }
                           §§goto(addr044d);
                        }
                        §§goto(addr046f);
                     }
                     §§goto(addr0494);
                  }
                  §§goto(addr044a);
               }
               §§push(this.m_I);
               if(_loc7_ || Boolean(this))
               {
                  §§push(0);
                  if(!_loc7_)
                  {
                     break loop8;
                  }
                  addr0402:
                  if(§§pop() > §§pop())
                  {
                     this.m_invI = 1 / this.m_I;
                     if(!(_loc7_ || Boolean(param1)))
                     {
                        break loop7;
                     }
                  }
                  §§goto(addr041e);
               }
               §§goto(addr044d);
            }
            if((this.m_flags & b2Body.e_fixedRotationFlag) == 0)
            {
               this.m_I = param1.massData.I;
               loop7:
               while(true)
               {
                  loop8:
                  while(true)
                  {
                     loop9:
                     while(true)
                     {
                        if(_loc7_ || Boolean(this))
                        {
                           break loop6;
                        }
                        addr041e:
                        §§push(this.m_invMass);
                        if(!_loc7_)
                        {
                           break;
                        }
                        §§push(0);
                        if(!(_loc7_ || Boolean(param1)))
                        {
                           break loop8;
                        }
                        while(true)
                        {
                           §§push(§§pop() == §§pop());
                           if(_loc7_)
                           {
                              var _temp_9:* = §§pop();
                              §§push(_temp_9);
                              if(!_temp_9)
                              {
                                 break;
                              }
                              if(_loc6_)
                              {
                                 break;
                              }
                           }
                           §§pop();
                           addr044a:
                           §§push(this.m_invI);
                           break loop9;
                        }
                        §§goto(addr0450);
                     }
                     addr044d:
                     §§push(0);
                     break;
                  }
                  addr0450:
                  while(true)
                  {
                     if(§§pop() == §§pop())
                     {
                        if(!(_loc7_ || Boolean(_loc3_)))
                        {
                           break;
                        }
                        this.m_type = e_staticType;
                        if(!_loc6_)
                        {
                           addr046f:
                           break loop7;
                        }
                     }
                     else
                     {
                        this.m_type = e_dynamicType;
                        if(_loc7_)
                        {
                           break loop7;
                        }
                     }
                     §§goto(addr049f);
                  }
                  §§goto(addr04a5);
               }
               this.m_userData = param1.userData;
               addr0494:
               this.m_shapeList = null;
               if(!_loc6_)
               {
                  addr049f:
                  this.m_shapeCount = 0;
               }
               addr04a5:
               return;
            }
            break loop6;
         }
         §§pop().a0 = this.m_sweep.a = param1.angle;
         addr0169:
         §§push(this.m_xf.R);
         break loop1;
      }
      
      public function CreateShape(param1:b2ShapeDef) : b2Shape
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc2_:b2Shape = null;
         if(_loc6_)
         {
            if(this.m_world.m_lock == true)
            {
               if(_loc6_)
               {
                  return null;
               }
            }
         }
         _loc2_ = b2Shape.Create(param1,this.m_world.m_blockAllocator);
         _loc2_.m_next = this.m_shapeList;
         if(_loc6_ || Boolean(param1))
         {
            this.m_shapeList = _loc2_;
            var _loc3_:b2Body = this;
            §§push(_loc3_.m_shapeCount);
            if(!(_loc5_ && Boolean(this)))
            {
               §§push(§§pop() + 1);
            }
            var _loc4_:* = §§pop();
            if(_loc6_)
            {
               _loc3_.m_shapeCount = _loc4_;
            }
            if(_loc6_)
            {
               _loc2_.m_body = this;
               _loc2_.CreateProxy(this.m_world.m_broadPhase,this.m_xf);
            }
            _loc2_.UpdateSweepRadius(this.m_sweep.localCenter);
         }
         return _loc2_;
      }
      
      public function DestroyShape(param1:b2Shape) : void
      {
         var _temp_1:* = true;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc7_ && Boolean(param1)))
            {
               if(this.m_world.m_lock == true)
               {
                  if(!_loc7_)
                  {
                     return;
                  }
                  break;
               }
            }
            param1.DestroyProxy(this.m_world.m_broadPhase);
            break;
         }
         var _loc2_:b2Shape = this.m_shapeList;
         var _loc3_:b2Shape = null;
         var _loc4_:Boolean = false;
         while(true)
         {
            if(_loc2_ == null)
            {
               if(_loc8_ || Boolean(_loc3_))
               {
                  break;
               }
            }
            else
            {
               if(_loc2_ != param1)
               {
                  continue;
               }
               if(_loc3_)
               {
                  _loc3_.m_next = param1.m_next;
               }
               else
               {
                  this.m_shapeList = param1.m_next;
               }
               _loc4_ = true;
               if(!_loc7_)
               {
                  break;
               }
               param1.m_next = null;
               var _loc5_:b2Body = this;
               §§push(_loc5_.m_shapeCount);
               if(_loc8_)
               {
                  §§push(§§pop() - 1);
               }
               var _loc6_:* = §§pop();
               if(_loc8_ || Boolean(param1))
               {
                  _loc5_.m_shapeCount = _loc6_;
               }
            }
            b2Shape.Destroy(param1,this.m_world.m_blockAllocator);
            return;
            _loc3_ = _loc2_;
            _loc2_ = _loc2_.m_next;
         }
         param1.m_body = null;
         §§goto(addr00b3);
      }
      
      public function SetMass(param1:b2MassData) : void
      {
         §§push(false);
         var _loc6_:Boolean = true;
         var _loc7_:* = §§pop();
         var _loc2_:b2Shape = null;
         if(_loc6_ || Boolean(_loc2_))
         {
            if(this.m_world.m_lock == true)
            {
               if(_loc6_ || Boolean(param1))
               {
                  return;
               }
            }
            else
            {
               this.m_invMass = 0;
               this.m_I = 0;
            }
         }
         this.m_invI = 0;
         if(_loc6_)
         {
            this.m_mass = param1.mass;
            loop2:
            while(true)
            {
               while(true)
               {
                  if(_loc6_)
                  {
                     while(true)
                     {
                        §§push(this.m_mass);
                        if(!_loc7_)
                        {
                           §§push(0);
                           if(!(_loc6_ || Boolean(_loc3_)))
                           {
                              break;
                           }
                           while(true)
                           {
                              if(§§pop() > §§pop())
                              {
                                 if(!(_loc6_ || Boolean(this)))
                                 {
                                    break;
                                 }
                                 this.m_invMass = 1 / this.m_mass;
                              }
                              if((this.m_flags & b2Body.e_fixedRotationFlag) == 0)
                              {
                                 this.m_I = param1.I;
                                 if(_loc6_ || Boolean(_loc2_))
                                 {
                                    break;
                                 }
                                 break loop2;
                              }
                              break;
                           }
                        }
                        §§push(0);
                        break;
                     }
                     if(§§pop() <= §§pop())
                     {
                        break;
                     }
                     if(!_loc6_)
                     {
                        break loop2;
                     }
                  }
                  this.m_invI = 1 / this.m_I;
                  break;
               }
               this.m_sweep.localCenter.SetV(param1.center);
               break;
            }
         }
         break loop2;
      }
      
      public function SetMassFromShapes() : void
      {
         §§push(false);
         var _loc8_:Boolean = true;
         var _loc9_:* = §§pop();
         var _loc1_:b2Shape = null;
         if(_loc8_ || Boolean(_loc3_))
         {
            if(this.m_world.m_lock == true)
            {
               return;
            }
            this.m_mass = 0;
            if(_loc8_)
            {
               this.m_invMass = 0;
               this.m_I = 0;
            }
            this.m_invI = 0;
         }
         §§push(0);
         if(!_loc9_)
         {
            §§push(Number(§§pop()));
         }
         var _loc2_:* = §§pop();
         §§push(0);
         if(_loc8_ || Boolean(_loc3_))
         {
            §§push(Number(§§pop()));
         }
         var _loc3_:* = §§pop();
         var _loc4_:b2MassData = s_massData;
         _loc1_ = this.m_shapeList;
         loop0:
         while(true)
         {
            while(true)
            {
               loop26:
               while(true)
               {
                  while(true)
                  {
                     while(true)
                     {
                        if(!_loc1_)
                        {
                           if(!(_loc8_ || Boolean(_loc2_)))
                           {
                              break;
                           }
                           §§push(this.m_mass);
                           if(_loc8_)
                           {
                              §§push(0);
                              break loop0;
                           }
                           §§goto(addr01bf);
                        }
                        else
                        {
                           _loc1_.ComputeMass(_loc4_);
                           §§push(this);
                           §§push(this.m_mass);
                           if(!(_loc9_ && Boolean(_loc2_)))
                           {
                              §§push(§§pop() + _loc4_.mass);
                           }
                           §§pop().m_mass = §§pop();
                           §§push(_loc2_);
                           §§push(_loc4_.mass);
                           if(!(_loc9_ && Boolean(_loc1_)))
                           {
                              while(true)
                              {
                                 loop30:
                                 while(true)
                                 {
                                    while(true)
                                    {
                                       §§push(_loc4_.center);
                                       if(!_loc9_)
                                       {
                                          §§push(§§pop().x);
                                          if(_loc9_ && Boolean(_loc1_))
                                          {
                                             break;
                                          }
                                          §§push(§§pop() * §§pop());
                                          if(_loc9_ && Boolean(_loc3_))
                                          {
                                             break loop0;
                                          }
                                          §§push(§§pop() + §§pop());
                                          if(_loc9_ && Boolean(_loc2_))
                                          {
                                             break loop30;
                                          }
                                          §§push(Number(§§pop()));
                                          if(!(_loc9_ && Boolean(this)))
                                          {
                                             _loc2_ = §§pop();
                                             if(_loc9_ && Boolean(this))
                                             {
                                                break loop26;
                                             }
                                             §§push(_loc3_);
                                             §§push(_loc4_.mass);
                                             §§push(_loc4_.center);
                                          }
                                          else
                                          {
                                             §§goto(addr01ad);
                                          }
                                       }
                                       §§push(§§pop().y);
                                       break;
                                    }
                                    §§push(§§pop() + §§pop() * §§pop());
                                    if(!(_loc9_ && Boolean(this)))
                                    {
                                       break;
                                    }
                                    break loop4;
                                 }
                                 _loc3_ = Number(§§pop());
                                 if(_loc9_)
                                 {
                                    break;
                                 }
                                 §§push(this);
                                 §§push(this.m_I);
                                 if(!(_loc9_ && Boolean(this)))
                                 {
                                    §§push(§§pop() + _loc4_.I);
                                 }
                                 §§pop().m_I = §§pop();
                                 if(!(_loc9_ && Boolean(_loc1_)))
                                 {
                                    continue loop0;
                                 }
                                 §§goto(addr019e);
                              }
                              §§goto(addr01c7);
                           }
                        }
                        §§goto(addr01d9);
                     }
                     §§goto(addr028e);
                  }
                  §§goto(addr01f6);
               }
               §§goto(addr02b5);
            }
            _loc1_ = _loc1_.m_next;
            _loc3_ = §§pop();
            if(!_loc8_)
            {
               break loop26;
            }
            §§goto(addr01f0);
         }
         addr01f0:
         if(§§pop() > §§pop())
         {
            this.m_invMass = 1 / this.m_mass;
            addr019e:
            loop4:
            while(true)
            {
               while(true)
               {
                  §§push(_loc2_);
                  if(_loc8_ || Boolean(_loc3_))
                  {
                     addr01ad:
                     §§push(this.m_invMass);
                     if(_loc9_ && Boolean(_loc2_))
                     {
                        break;
                     }
                     §§push(§§pop() * §§pop());
                     if(_loc9_)
                     {
                        break loop4;
                     }
                  }
                  _loc2_ = §§pop();
                  addr01c7:
                  §§push(_loc3_);
                  if(_loc8_ || Boolean(this))
                  {
                     break loop4;
                  }
                  break loop3;
               }
               addr01f6:
               while(true)
               {
                  §§push(§§pop() > §§pop());
                  if(!_loc9_)
                  {
                     var _temp_7:* = §§pop();
                     §§push(_temp_7);
                     if(!_temp_7)
                     {
                        break;
                     }
                     if(_loc9_ && Boolean(_loc2_))
                     {
                        break;
                     }
                  }
                  §§pop();
                  §§push((this.m_flags & e_fixedRotationFlag) == 0);
                  break;
               }
               while(true)
               {
                  if(§§pop())
                  {
                     §§push(this);
                     §§push(this.m_I);
                     if(_loc8_ || Boolean(_loc1_))
                     {
                        §§push(this.m_mass);
                        if(_loc8_ || Boolean(_loc1_))
                        {
                           loop8:
                           while(true)
                           {
                              while(true)
                              {
                                 §§push(_loc2_);
                                 if(!_loc9_)
                                 {
                                    §§push(_loc2_);
                                    if(_loc9_)
                                    {
                                       break;
                                    }
                                    §§push(§§pop() * §§pop());
                                    if(!(_loc8_ || Boolean(_loc2_)))
                                    {
                                       break loop8;
                                    }
                                 }
                                 §§push(_loc3_);
                                 if(!_loc9_)
                                 {
                                    break;
                                 }
                                 addr026a:
                                 §§push(§§pop() + §§pop());
                                 break loop8;
                              }
                              §§goto(addr026a);
                           }
                        }
                        §§push(§§pop() - §§pop());
                     }
                     §§pop().m_I = §§pop();
                     if(!_loc8_)
                     {
                        break;
                     }
                     this.m_invI = 1 / this.m_I;
                     if(_loc9_ && Boolean(this))
                     {
                        addr02a6:
                        this.m_invI = 0;
                     }
                     else
                     {
                        addr028e:
                     }
                  }
                  else
                  {
                     this.m_I = 0;
                     if(!(_loc9_ && Boolean(_loc2_)))
                     {
                        §§goto(addr02a6);
                     }
                  }
                  this.m_sweep.localCenter.Set(_loc2_,_loc3_);
                  break;
               }
               addr02b5:
               var _loc5_:b2Mat22 = this.m_xf.R;
               var _loc6_:b2Vec2 = this.m_sweep.localCenter;
               loop10:
               while(true)
               {
                  loop11:
                  while(true)
                  {
                     if(_loc8_ || Boolean(_loc2_))
                     {
                        loop17:
                        while(true)
                        {
                           loop18:
                           while(true)
                           {
                              loop19:
                              while(true)
                              {
                                 loop20:
                                 while(true)
                                 {
                                    loop21:
                                    while(true)
                                    {
                                       §§push(this.m_sweep);
                                       if(_loc8_)
                                       {
                                          §§push(§§pop().c);
                                          if(!(_loc8_ || Boolean(_loc2_)))
                                          {
                                             break loop18;
                                          }
                                          loop22:
                                          while(true)
                                          {
                                             loop23:
                                             while(true)
                                             {
                                                loop24:
                                                while(true)
                                                {
                                                   while(true)
                                                   {
                                                      §§push(_loc5_.col1);
                                                      if(!(_loc9_ && Boolean(this)))
                                                      {
                                                         §§push(§§pop().x);
                                                         if(!_loc9_)
                                                         {
                                                            §§push(_loc6_.x);
                                                            if(_loc9_ && Boolean(_loc2_))
                                                            {
                                                               break;
                                                            }
                                                            §§push(§§pop() * §§pop());
                                                         }
                                                         §§push(_loc5_.col2);
                                                         if(_loc9_ && Boolean(_loc1_))
                                                         {
                                                            break loop24;
                                                         }
                                                         §§push(§§pop().x);
                                                         §§push(_loc6_.y);
                                                         if(!(_loc8_ || Boolean(_loc3_)))
                                                         {
                                                            break loop23;
                                                         }
                                                         §§pop().x = §§pop() + §§pop() * §§pop();
                                                         if(!_loc8_)
                                                         {
                                                            break loop22;
                                                         }
                                                         §§push(this.m_sweep);
                                                         if(!_loc8_)
                                                         {
                                                            break loop11;
                                                         }
                                                         §§push(§§pop().c);
                                                         if(!_loc8_)
                                                         {
                                                            break loop18;
                                                         }
                                                         §§push(_loc5_.col1);
                                                      }
                                                      §§push(§§pop().y);
                                                      if(_loc8_)
                                                      {
                                                         §§push(_loc6_.x);
                                                         if(!(_loc9_ && Boolean(this)))
                                                         {
                                                            §§push(§§pop() * §§pop());
                                                            if(!(_loc9_ && Boolean(_loc2_)))
                                                            {
                                                               §§push(_loc5_.col2);
                                                               break loop24;
                                                            }
                                                            break loop20;
                                                         }
                                                         break loop19;
                                                      }
                                                      break loop21;
                                                   }
                                                   §§push(_loc6_.y);
                                                   break loop23;
                                                }
                                                §§push(§§pop().y);
                                                if(!(_loc9_ && Boolean(_loc1_)))
                                                {
                                                   break loop25;
                                                }
                                                break loop19;
                                             }
                                             §§pop().y = §§pop() + §§pop() * §§pop();
                                             if(_loc8_ || Boolean(this))
                                             {
                                                break;
                                             }
                                             break loop17;
                                          }
                                          §§push(this.m_sweep);
                                          if(!_loc8_)
                                          {
                                             break loop11;
                                          }
                                       }
                                       §§push(§§pop().c);
                                       if(!(_loc8_ || Boolean(this)))
                                       {
                                          break loop18;
                                       }
                                       §§push(this.m_sweep);
                                       if(_loc8_ || Boolean(_loc3_))
                                       {
                                          §§push(§§pop().c);
                                          if(!(_loc9_ && Boolean(_loc1_)))
                                          {
                                             §§push(§§pop().x);
                                             if(_loc9_)
                                             {
                                                break loop20;
                                             }
                                             §§push(this.m_xf);
                                             if(!(_loc9_ && Boolean(_loc3_)))
                                             {
                                                §§push(§§pop().position);
                                                if(!_loc9_)
                                                {
                                                   §§push(§§pop().x);
                                                   break loop19;
                                                }
                                                §§goto(addr0460);
                                             }
                                             §§goto(addr045e);
                                          }
                                          §§goto(addr044b);
                                       }
                                       §§goto(addr0449);
                                    }
                                    §§goto(addr045b);
                                 }
                                 §§pop().x = §§pop();
                                 if(_loc8_)
                                 {
                                    §§push(this.m_sweep);
                                    if(_loc8_ || Boolean(this))
                                    {
                                       §§push(§§pop().c);
                                       break loop18;
                                    }
                                    break loop11;
                                 }
                                 break loop10;
                              }
                              §§push(§§pop() + §§pop());
                              if(!(_loc9_ && Boolean(this)))
                              {
                                 break loop20;
                              }
                              §§goto(addr0463);
                           }
                           addr0463:
                           addr044b:
                           addr0449:
                           §§push(this.m_sweep.c.y);
                           if(!(_loc9_ && Boolean(_loc2_)))
                           {
                              addr0460:
                              addr045e:
                              addr045b:
                              §§push(§§pop() + this.m_xf.position.y);
                           }
                           §§pop().y = §§pop();
                           if(_loc8_ || Boolean(this))
                           {
                              break;
                           }
                           break loop10;
                        }
                     }
                     break loop17;
                  }
                  §§pop().c0.SetV(this.m_sweep.c);
                  break;
               }
               _loc1_ = this.m_shapeList;
               if(!(_loc9_ && Boolean(_loc3_)))
               {
                  while(_loc1_)
                  {
                     _loc1_.UpdateSweepRadius(this.m_sweep.localCenter);
                     if(_loc9_ && Boolean(this))
                     {
                        break;
                     }
                     _loc1_ = _loc1_.m_next;
                  }
               }
               §§push(this.m_type);
               if(_loc8_ || Boolean(_loc3_))
               {
                  §§push(int(§§pop()));
               }
               var _loc7_:* = §§pop();
               loop12:
               while(true)
               {
                  loop13:
                  while(true)
                  {
                     loop14:
                     while(true)
                     {
                        while(true)
                        {
                           if(_loc8_ || Boolean(_loc1_))
                           {
                              §§push(this.m_invMass);
                              if(!(_loc8_ || Boolean(_loc1_)))
                              {
                                 break;
                              }
                              §§push(0);
                              if(_loc9_ && Boolean(_loc2_))
                              {
                                 break loop14;
                              }
                              §§push(§§pop() == §§pop());
                              if(!_loc8_)
                              {
                                 break loop13;
                              }
                              var _temp_25:* = §§pop();
                              §§push(_temp_25);
                              if(!_temp_25)
                              {
                                 break loop13;
                              }
                              if(!(_loc8_ || Boolean(_loc2_)))
                              {
                                 break loop13;
                              }
                              §§pop();
                              if(_loc9_)
                              {
                                 break loop12;
                              }
                           }
                           §§push(this.m_invI);
                           break;
                        }
                        §§push(0);
                        break;
                     }
                     §§push(§§pop() == §§pop());
                     break;
                  }
                  while(true)
                  {
                     if(§§pop())
                     {
                        if(_loc8_)
                        {
                           this.m_type = e_staticType;
                           if(_loc8_ || Boolean(_loc3_))
                           {
                              break loop12;
                           }
                        }
                        §§goto(addr0561);
                     }
                     else
                     {
                        this.m_type = e_dynamicType;
                        if(_loc8_ || Boolean(_loc1_))
                        {
                           §§goto(addr0561);
                        }
                     }
                     §§goto(addr056b);
                  }
                  §§goto(addr05af);
               }
               addr0561:
               if(_loc7_ != this.m_type)
               {
                  addr056b:
                  _loc1_ = this.m_shapeList;
                  if(!(_loc9_ && Boolean(_loc3_)))
                  {
                     while(_loc1_)
                     {
                        _loc1_.RefilterProxy(this.m_world.m_broadPhase,this.m_xf);
                        if(_loc9_)
                        {
                           break;
                        }
                        _loc1_ = _loc1_.m_next;
                     }
                  }
               }
               addr05af:
               return;
            }
            addr01d9:
            §§push(§§pop() * this.m_invMass);
            if(!(_loc9_ && Boolean(_loc1_)))
            {
               break loop3;
            }
            addr01f4:
            §§push(0);
            break loop5;
         }
         §§goto(addr01f4);
         §§push(this.m_I);
      }
      
      public function SetXForm(param1:b2Vec2, param2:Number) : Boolean
      {
         var _temp_1:* = true;
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = _temp_1;
         var _loc3_:b2Shape = null;
         var _loc7_:* = false;
         if(!(_loc9_ && Boolean(param1)))
         {
            §§push(this.m_world.m_lock);
            if(!_loc9_)
            {
               if(§§pop() == true)
               {
                  §§push(true);
                  if(!_loc9_)
                  {
                     §§goto(addr0043);
                  }
               }
               else
               {
                  §§push(this.IsFrozen());
                  if(_loc10_)
                  {
                     if(§§pop())
                     {
                        return false;
                     }
                     else
                     {
                        §§goto(addr0055);
                     }
                  }
               }
               return §§pop();
            }
            addr0043:
            return §§pop();
         }
         addr0055:
         loop2:
         while(true)
         {
            while(true)
            {
               §§push(this.m_xf);
               if(_loc10_ || Boolean(this))
               {
                  §§push(§§pop().R);
                  if(!_loc10_)
                  {
                     continue loop17;
                  }
                  §§pop().Set(param2);
                  if(!_loc10_)
                  {
                     break;
                  }
                  §§push(this.m_xf);
                  if(_loc9_)
                  {
                     break loop2;
                  }
               }
               §§pop().position.SetV(param1);
               break;
            }
            §§push(this.m_xf);
            break;
         }
         var _loc4_:b2Mat22 = §§pop().R;
         var _loc5_:b2Vec2 = this.m_sweep.localCenter;
         loop4:
         while(true)
         {
            loop5:
            while(true)
            {
               loop10:
               while(true)
               {
                  loop11:
                  while(true)
                  {
                     loop12:
                     while(true)
                     {
                        loop13:
                        while(true)
                        {
                           loop14:
                           while(true)
                           {
                              loop15:
                              while(true)
                              {
                                 loop16:
                                 while(true)
                                 {
                                    loop17:
                                    while(true)
                                    {
                                       loop18:
                                       while(true)
                                       {
                                          if(_loc10_)
                                          {
                                             §§push(this.m_sweep);
                                             if(_loc9_ && Boolean(param1))
                                             {
                                                break;
                                             }
                                             loop19:
                                             while(true)
                                             {
                                                loop20:
                                                while(true)
                                                {
                                                   loop21:
                                                   while(true)
                                                   {
                                                      loop22:
                                                      while(true)
                                                      {
                                                         loop23:
                                                         while(true)
                                                         {
                                                            loop24:
                                                            while(true)
                                                            {
                                                               loop25:
                                                               while(true)
                                                               {
                                                                  while(true)
                                                                  {
                                                                     §§push(§§pop().c);
                                                                     if(!(_loc9_ && Boolean(this)))
                                                                     {
                                                                        §§push(_loc4_.col1);
                                                                        if(!(_loc10_ || Boolean(param2)))
                                                                        {
                                                                           break;
                                                                        }
                                                                        §§push(§§pop().x);
                                                                        if(!(_loc10_ || Boolean(this)))
                                                                        {
                                                                           break loop25;
                                                                        }
                                                                        §§push(§§pop() * _loc5_.x);
                                                                        §§push(_loc4_.col2);
                                                                        if(!(_loc10_ || Boolean(param2)))
                                                                        {
                                                                           break loop24;
                                                                        }
                                                                        §§push(§§pop().x);
                                                                        if(_loc9_ && Boolean(param1))
                                                                        {
                                                                           break loop23;
                                                                        }
                                                                        §§push(_loc5_.y);
                                                                        if(!(_loc10_ || Boolean(_loc3_)))
                                                                        {
                                                                           break loop22;
                                                                        }
                                                                        §§push(§§pop() * §§pop());
                                                                        if(!(_loc10_ || Boolean(_loc3_)))
                                                                        {
                                                                           break loop21;
                                                                        }
                                                                        §§push(§§pop() + §§pop());
                                                                        if(_loc9_)
                                                                        {
                                                                           break loop20;
                                                                        }
                                                                        §§pop().x = §§pop();
                                                                        if(_loc9_)
                                                                        {
                                                                           break loop17;
                                                                        }
                                                                        §§push(this.m_sweep);
                                                                        if(!(_loc10_ || Boolean(param1)))
                                                                        {
                                                                           break loop16;
                                                                        }
                                                                        §§push(§§pop().c);
                                                                        if(_loc9_)
                                                                        {
                                                                           break loop19;
                                                                        }
                                                                     }
                                                                     §§push(_loc4_.col1);
                                                                     break;
                                                                  }
                                                                  §§push(§§pop().y);
                                                                  if(!(_loc9_ && Boolean(param2)))
                                                                  {
                                                                     break;
                                                                  }
                                                                  break loop20;
                                                               }
                                                               §§push(§§pop() * _loc5_.x);
                                                               break loop20;
                                                            }
                                                            §§goto(addr016f);
                                                         }
                                                         §§pop().y = §§pop() + §§pop();
                                                         §§push(this.m_sweep);
                                                         if(_loc10_)
                                                         {
                                                            §§push(§§pop().c);
                                                            if(!(_loc9_ && Boolean(this)))
                                                            {
                                                               break loop19;
                                                            }
                                                            break loop15;
                                                         }
                                                         break loop18;
                                                      }
                                                      §§push(§§pop() * §§pop());
                                                      if(!(_loc9_ && Boolean(this)))
                                                      {
                                                         break loop23;
                                                      }
                                                      break loop10;
                                                   }
                                                   §§push(_loc5_.y);
                                                   break loop22;
                                                }
                                                addr016f:
                                                §§push(_loc4_.col2.y);
                                                break loop21;
                                             }
                                             §§push(this.m_sweep);
                                             if(!_loc10_)
                                             {
                                                break loop14;
                                             }
                                             §§push(§§pop().c);
                                             if(_loc9_)
                                             {
                                                break loop13;
                                             }
                                             §§push(§§pop().x);
                                             §§push(this.m_xf);
                                             if(!(_loc10_ || Boolean(param2)))
                                             {
                                                break loop12;
                                             }
                                             §§push(§§pop().position);
                                             if(!_loc10_)
                                             {
                                                break loop11;
                                             }
                                             §§push(§§pop().x);
                                             if(!_loc10_)
                                             {
                                                break loop10;
                                             }
                                             §§push(§§pop() + §§pop());
                                             if(_loc9_)
                                             {
                                                break loop5;
                                             }
                                             §§pop().x = §§pop();
                                             if(_loc9_ && Boolean(param1))
                                             {
                                                break loop4;
                                             }
                                          }
                                          §§push(this.m_sweep);
                                          if(_loc10_ || Boolean(this))
                                          {
                                             §§push(§§pop().c);
                                             break loop15;
                                          }
                                          break;
                                       }
                                       §§goto(addr0241);
                                    }
                                    §§goto(addr023e);
                                 }
                                 §§goto(addr022d);
                              }
                              §§push(this.m_sweep);
                              break;
                           }
                           §§push(§§pop().c);
                           break;
                        }
                        §§push(§§pop().y);
                        break loop5;
                     }
                     §§goto(addr0215);
                  }
                  §§goto(addr0217);
               }
               §§pop().y = §§pop() + §§pop();
               break loop4;
            }
            addr0217:
            addr0215:
            §§push(this.m_xf.position.y);
            break loop10;
         }
         while(true)
         {
            §§push(this.m_sweep);
            if(_loc10_ || Boolean(param2))
            {
               addr022d:
               §§pop().c0.SetV(this.m_sweep.c);
               if(!_loc10_)
               {
                  break;
               }
               §§push(this.m_sweep);
            }
            addr0241:
            §§pop().a0 = this.m_sweep.a = param2;
            break;
         }
         var _loc6_:* = false;
         _loc3_ = this.m_shapeList;
         loop0:
         for(; _loc3_; _loc3_ = _loc3_.m_next)
         {
            while(true)
            {
               §§push(_loc3_.Synchronize(this.m_world.m_broadPhase,this.m_xf,this.m_xf));
               if(!(_loc9_ && Boolean(this)))
               {
                  §§push(Boolean(§§pop()));
                  if(!(_loc10_ || Boolean(this)))
                  {
                     break;
                  }
               }
               var _temp_8:* = §§pop();
               while(true)
               {
                  §§push(_temp_8);
                  §§push(_temp_8);
                  if(!(_loc9_ && Boolean(param2)))
                  {
                     _loc7_ = §§pop();
                     if(_loc9_ && Boolean(param2))
                     {
                        break;
                     }
                     §§push(false);
                     if(_loc10_)
                     {
                        if(§§pop() == §§pop())
                        {
                           if(_loc10_ || Boolean(param2))
                           {
                              §§push(true);
                              if(_loc10_ || Boolean(param1))
                              {
                                 _loc6_ = §§pop();
                                 break loop0;
                              }
                              break;
                           }
                           addr0368:
                           §§push(true);
                           break;
                        }
                        continue loop0;
                     }
                  }
                  addr02f0:
                  while(true)
                  {
                     if(§§pop() == §§pop())
                     {
                        if(!_loc10_)
                        {
                           break;
                        }
                        this.m_flags |= e_frozenFlag;
                        this.m_linearVelocity.SetZero();
                        this.m_angularVelocity = 0;
                        _loc3_ = this.m_shapeList;
                        if(_loc10_)
                        {
                           while(true)
                           {
                              if(!_loc3_)
                              {
                                 if(_loc10_ || Boolean(param1))
                                 {
                                    return false;
                                 }
                                 break;
                              }
                              _loc3_.DestroyProxy(this.m_world.m_broadPhase);
                              if(_loc9_)
                              {
                                 break;
                              }
                              _loc3_ = _loc3_.m_next;
                           }
                        }
                     }
                     this.m_world.m_broadPhase.Commit();
                     break;
                  }
                  §§goto(addr0368);
               }
               §§goto(addr0369);
            }
            §§goto(addr02f0);
         }
         §§push(_loc6_);
         if(_loc10_)
         {
            §§goto(addr02ef);
         }
         addr0369:
         return §§pop();
      }
      
      public function GetXForm() : b2XForm
      {
         return this.m_xf;
      }
      
      public function GetPosition() : b2Vec2
      {
         return this.m_xf.position;
      }
      
      public function GetAngle() : Number
      {
         return this.m_sweep.a;
      }
      
      public function GetWorldCenter() : b2Vec2
      {
         return this.m_sweep.c;
      }
      
      public function GetLocalCenter() : b2Vec2
      {
         return this.m_sweep.localCenter;
      }
      
      public function SetLinearVelocity(param1:b2Vec2) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!(_loc3_ && Boolean(this)))
         {
            this.m_linearVelocity.SetV(param1);
         }
      }
      
      public function GetLinearVelocity() : b2Vec2
      {
         return this.m_linearVelocity;
      }
      
      public function SetAngularVelocity(param1:Number) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            this.m_angularVelocity = param1;
         }
      }
      
      public function GetAngularVelocity() : Number
      {
         return this.m_angularVelocity;
      }
      
      public function ApplyForce(param1:b2Vec2, param2:b2Vec2) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            if(_loc4_)
            {
               loop1:
               while(true)
               {
                  if(this.IsSleeping())
                  {
                     if(_loc3_)
                     {
                        break;
                     }
                     this.WakeUp();
                     if(!_loc4_)
                     {
                        break loop0;
                     }
                  }
                  loop2:
                  while(true)
                  {
                     loop3:
                     while(true)
                     {
                        loop4:
                        while(true)
                        {
                           while(true)
                           {
                              §§push(this.m_force);
                              if(_loc4_ || _loc3_)
                              {
                                 §§push(this.m_force);
                                 if(_loc3_)
                                 {
                                    break;
                                 }
                                 §§push(§§pop().x);
                                 if(_loc3_)
                                 {
                                    break loop4;
                                 }
                                 §§push(param1.x);
                                 if(_loc3_ && Boolean(param1))
                                 {
                                    break loop3;
                                 }
                                 §§push(§§pop() + §§pop());
                                 if(!_loc4_)
                                 {
                                    break loop2;
                                 }
                                 §§pop().x = §§pop();
                                 if(_loc3_)
                                 {
                                    break loop1;
                                 }
                                 §§push(this.m_force);
                              }
                              §§push(this.m_force);
                              break;
                           }
                           §§push(§§pop().y);
                           if(!_loc3_)
                           {
                              break;
                           }
                           break loop2;
                        }
                        §§push(param1.y);
                        break;
                     }
                     §§push(§§pop() + §§pop());
                     break;
                  }
                  §§pop().y = §§pop();
                  if(!(_loc3_ && _loc3_))
                  {
                     break;
                  }
                  break loop0;
               }
            }
            §§push(this);
            §§push(this.m_torque);
            if(_loc4_)
            {
               loop6:
               while(true)
               {
                  loop7:
                  while(true)
                  {
                     §§push(param2.x);
                     if(_loc4_)
                     {
                        §§push(this.m_sweep.c.x);
                        if(!_loc4_)
                        {
                           break;
                        }
                        §§push(§§pop() - §§pop());
                        if(!(_loc4_ || _loc3_))
                        {
                           break loop6;
                        }
                     }
                     while(true)
                     {
                        while(true)
                        {
                           §§push(param1.y);
                           if(!_loc3_)
                           {
                              break loop7;
                           }
                           addr011b:
                           §§push(param1.x);
                           break;
                        }
                        addr011e:
                        §§push(§§pop() * §§pop());
                        break;
                     }
                     §§push(§§pop() - §§pop());
                     break loop6;
                  }
                  §§push(§§pop() * §§pop());
                  if(_loc3_ && Boolean(this))
                  {
                     break;
                  }
                  while(true)
                  {
                     §§push(param2.y);
                     if(!(_loc3_ && _loc3_))
                     {
                        §§push(this.m_sweep.c.y);
                        if(_loc3_)
                        {
                           break;
                        }
                        §§push(§§pop() - §§pop());
                        if(_loc3_ && Boolean(param1))
                        {
                           break loop8;
                        }
                     }
                     §§goto(addr011b);
                  }
                  §§goto(addr011e);
               }
            }
            §§pop().m_torque = §§pop();
            break;
         }
      }
      
      public function ApplyTorque(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_)
            {
               if(!this.IsSleeping())
               {
                  break;
               }
               if(_loc2_)
               {
                  break;
               }
            }
            this.WakeUp();
            if(_loc3_)
            {
               break;
            }
            §§goto(addr0060);
         }
         §§push(this);
         §§push(this.m_torque);
         if(_loc3_ || _loc2_)
         {
            §§push(§§pop() + param1);
         }
         §§pop().m_torque = §§pop();
         addr0060:
      }
      
      public function ApplyImpulse(param1:b2Vec2, param2:b2Vec2) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         loop0:
         while(true)
         {
            if(_loc3_)
            {
               while(true)
               {
                  if(this.IsSleeping())
                  {
                     if(!(_loc4_ && Boolean(param2)))
                     {
                        this.WakeUp();
                        if(!(_loc3_ || _loc3_))
                        {
                           break;
                        }
                     }
                  }
                  loop2:
                  while(true)
                  {
                     loop3:
                     while(true)
                     {
                        loop4:
                        while(true)
                        {
                           loop5:
                           while(true)
                           {
                              while(true)
                              {
                                 §§push(this.m_linearVelocity);
                                 if(_loc3_)
                                 {
                                    §§push(this.m_linearVelocity);
                                    if(_loc4_)
                                    {
                                       break;
                                    }
                                    §§push(§§pop().x);
                                    if(!_loc3_)
                                    {
                                       break loop2;
                                    }
                                    §§push(this.m_invMass);
                                    if(_loc4_ && Boolean(param2))
                                    {
                                       break loop5;
                                    }
                                    §§push(param1.x);
                                    if(!_loc3_)
                                    {
                                       break loop4;
                                    }
                                    §§push(§§pop() * §§pop());
                                    if(_loc4_)
                                    {
                                       break loop3;
                                    }
                                    §§push(§§pop() + §§pop());
                                    if(!_loc3_)
                                    {
                                       break loop2;
                                    }
                                    §§pop().x = §§pop();
                                    if(_loc4_)
                                    {
                                       break loop0;
                                    }
                                    §§push(this.m_linearVelocity);
                                 }
                                 §§push(this.m_linearVelocity);
                                 break;
                              }
                              §§push(§§pop().y);
                              if(_loc3_ || Boolean(param1))
                              {
                                 break loop2;
                              }
                              §§goto(addr00bd);
                           }
                           §§goto(addr00bc);
                        }
                        §§push(§§pop() * §§pop());
                        break loop5;
                     }
                     §§push(param1.y);
                     break loop4;
                  }
                  §§push(this.m_invMass);
                  if(_loc3_ || Boolean(param1))
                  {
                     break loop3;
                  }
                  addr00bd:
                  §§pop().y = §§pop() + §§pop();
                  addr00bc:
                  if(_loc3_ || _loc3_)
                  {
                     break;
                  }
                  break loop0;
               }
            }
            §§push(this);
            §§push(this.m_angularVelocity);
            if(_loc3_)
            {
               §§push(this.m_invI);
               if(!_loc4_)
               {
                  §§push(param2.x);
                  if(_loc3_)
                  {
                     while(true)
                     {
                        §§push(this.m_sweep.c.x);
                        if(!(_loc4_ && Boolean(param1)))
                        {
                           §§push(§§pop() - §§pop());
                           if(_loc4_)
                           {
                              break;
                           }
                           §§push(param1.y);
                           if(!(_loc4_ && Boolean(param1)))
                           {
                              §§push(§§pop() * §§pop());
                              if(!(_loc3_ || Boolean(this)))
                              {
                                 break;
                              }
                              §§push(param2.y);
                              if(_loc3_)
                              {
                                 while(true)
                                 {
                                    §§push(this.m_sweep.c.y);
                                    if(!(_loc4_ && Boolean(this)))
                                    {
                                       §§push(§§pop() - §§pop());
                                       if(!_loc3_)
                                       {
                                          break;
                                       }
                                       §§push(param1.x);
                                    }
                                    §§push(§§pop() * §§pop());
                                    break;
                                 }
                              }
                           }
                        }
                        §§push(§§pop() - §§pop());
                        break;
                     }
                  }
                  §§push(§§pop() * §§pop());
               }
               §§push(§§pop() + §§pop());
            }
            §§pop().m_angularVelocity = §§pop();
            break;
         }
      }
      
      public function GetMass() : Number
      {
         return this.m_mass;
      }
      
      public function GetInertia() : Number
      {
         return this.m_I;
      }
      
      public function GetWorldPoint(param1:b2Vec2) : b2Vec2
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc2_:b2Mat22 = this.m_xf.R;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  §§push(§§findproperty(b2Vec2));
                  §§push(_loc2_.col1.x);
                  if(!_loc4_)
                  {
                     §§push(param1.x);
                     if(!_loc5_)
                     {
                        break;
                     }
                     §§push(§§pop() * §§pop());
                     if(!_loc4_)
                     {
                        §§push(_loc2_.col2.x);
                        if(_loc4_)
                        {
                           break;
                        }
                        §§push(param1.y);
                        if(_loc4_ && Boolean(this))
                        {
                           break loop1;
                        }
                        §§push(§§pop() * §§pop());
                        if(_loc4_)
                        {
                           break loop0;
                        }
                        §§push(§§pop() + §§pop());
                     }
                  }
                  §§push(_loc2_.col1.y);
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     break;
                  }
                  break loop0;
               }
               §§push(param1.x);
               if(!_loc4_)
               {
                  §§push(§§pop() * §§pop());
                  if(!(_loc4_ && Boolean(this)))
                  {
                     break loop0;
                  }
                  §§goto(addr00aa);
               }
               §§goto(addr00a9);
            }
            §§goto(addr00a9);
         }
         §§push(_loc2_.col2.y);
         if(_loc5_)
         {
            break loop1;
         }
         addr00aa:
         var _loc3_:b2Vec2 = new §§pop().b2Vec2(§§pop(),§§pop() + §§pop());
         addr00a9:
         if(!_loc4_)
         {
            §§push(_loc3_);
            §§push(_loc3_.x);
            if(_loc5_)
            {
               §§push(§§pop() + this.m_xf.position.x);
            }
            §§pop().x = §§pop();
            if(!_loc4_)
            {
               §§push(_loc3_);
               §§push(_loc3_.y);
               if(_loc5_ || Boolean(_loc3_))
               {
                  §§push(§§pop() + this.m_xf.position.y);
               }
               §§pop().y = §§pop();
            }
         }
         return _loc3_;
      }
      
      public function GetWorldVector(param1:b2Vec2) : b2Vec2
      {
         return b2Math.b2MulMV(this.m_xf.R,param1);
      }
      
      public function GetLocalPoint(param1:b2Vec2) : b2Vec2
      {
         return b2Math.b2MulXT(this.m_xf,param1);
      }
      
      public function GetLocalVector(param1:b2Vec2) : b2Vec2
      {
         return b2Math.b2MulTMV(this.m_xf.R,param1);
      }
      
      public function GetLinearVelocityFromWorldPoint(param1:b2Vec2) : b2Vec2
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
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
                     §§push(§§findproperty(b2Vec2));
                     §§push(this.m_linearVelocity.x);
                     if(!_loc3_)
                     {
                        §§push(this.m_angularVelocity);
                        if(!_loc2_)
                        {
                           break;
                        }
                        §§push(param1.y);
                        if(!(_loc3_ && Boolean(param1)))
                        {
                           §§push(this.m_sweep.c.y);
                           if(_loc3_)
                           {
                              break loop2;
                           }
                           §§push(§§pop() - §§pop());
                           if(_loc3_ && Boolean(this))
                           {
                              break loop1;
                           }
                        }
                        §§push(§§pop() * §§pop());
                        if(!(_loc2_ || Boolean(param1)))
                        {
                           break loop0;
                        }
                        §§push(§§pop() - §§pop());
                     }
                     §§push(this.m_linearVelocity.y);
                     if(!(_loc3_ && Boolean(_loc3_)))
                     {
                        break;
                     }
                     break loop0;
                  }
                  §§push(this.m_angularVelocity);
                  if(!(_loc2_ || Boolean(_loc3_)))
                  {
                     break loop1;
                  }
                  §§push(param1.x);
                  if(_loc2_ || Boolean(_loc3_))
                  {
                     break;
                  }
                  §§goto(addr00b2);
               }
               addr00b2:
               §§push(§§pop() * (§§pop() - this.m_sweep.c.x));
               break;
            }
            §§push(§§pop() + §§pop());
            break;
         }
         return new §§pop().b2Vec2(§§pop(),§§pop());
      }
      
      public function GetLinearVelocityFromLocalPoint(param1:b2Vec2) : b2Vec2
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc2_:b2Mat22 = this.m_xf.R;
         loop0:
         while(true)
         {
            while(true)
            {
               §§push(§§findproperty(b2Vec2));
               §§push(_loc2_.col1.x);
               if(!_loc4_)
               {
                  §§push(param1.x);
                  if(_loc4_)
                  {
                     break;
                  }
                  §§push(§§pop() * §§pop());
                  if(_loc4_)
                  {
                     break loop0;
                  }
               }
               §§push(_loc2_.col2.x);
               if(!_loc4_)
               {
                  break;
               }
               break loop2;
            }
            §§push(param1.y);
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               §§push(§§pop() * §§pop());
               if(!_loc4_)
               {
                  §§push(§§pop() + §§pop());
                  break;
               }
               break loop2;
            }
            §§goto(addr007a);
         }
         loop2:
         while(true)
         {
            while(true)
            {
               §§push(_loc2_.col1.y);
               if(_loc5_ || Boolean(this))
               {
                  §§push(param1.x);
                  if(!_loc5_)
                  {
                     break;
                  }
                  §§push(§§pop() * §§pop());
                  if(!_loc5_)
                  {
                     break loop2;
                  }
               }
               §§push(_loc2_.col2.y);
               if(_loc5_ || Boolean(param1))
               {
                  break;
               }
               addr0098:
               §§push(§§pop() + §§pop());
               break loop2;
            }
            §§goto(addr0098);
         }
         var _loc3_:b2Vec2 = new §§pop().b2Vec2(§§pop(),§§pop());
         while(true)
         {
            if(_loc5_ || Boolean(_loc3_))
            {
               §§push(_loc3_);
               §§push(_loc3_.x);
               if(_loc5_)
               {
                  §§push(§§pop() + this.m_xf.position.x);
               }
               §§pop().x = §§pop();
               if(!_loc5_)
               {
                  break;
               }
            }
            §§push(_loc3_);
            §§push(_loc3_.y);
            if(!(_loc4_ && Boolean(param1)))
            {
               §§push(§§pop() + this.m_xf.position.y);
            }
            §§pop().y = §§pop();
            break;
         }
         loop5:
         while(true)
         {
            loop6:
            while(true)
            {
               loop7:
               while(true)
               {
                  loop8:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(§§findproperty(b2Vec2));
                        §§push(this.m_linearVelocity.x);
                        if(_loc5_ || Boolean(this))
                        {
                           §§push(this.m_angularVelocity);
                           if(_loc4_)
                           {
                              break;
                           }
                           §§push(_loc3_.y);
                           if(_loc4_)
                           {
                              break loop8;
                           }
                           §§push(this.m_sweep.c.y);
                           if(_loc4_)
                           {
                              break loop7;
                           }
                           §§push(§§pop() - §§pop());
                           if(_loc4_ && Boolean(param1))
                           {
                              break loop6;
                           }
                           §§push(§§pop() * §§pop());
                           if(_loc4_ && Boolean(_loc2_))
                           {
                              break loop5;
                           }
                           §§push(§§pop() + §§pop());
                        }
                        §§push(this.m_linearVelocity.x);
                        if(_loc5_ || Boolean(_loc2_))
                        {
                           break;
                        }
                        break loop5;
                     }
                     §§push(this.m_angularVelocity);
                     if(_loc5_ || Boolean(this))
                     {
                        break loop6;
                     }
                     break;
                  }
                  §§push(§§pop() - §§pop());
                  break loop5;
               }
               §§push(§§pop() * §§pop());
               break loop8;
            }
            §§push(_loc3_.x);
            if(_loc5_ || Boolean(this))
            {
               §§push(§§pop() - this.m_sweep.c.x);
            }
            break loop7;
         }
         return new §§pop().b2Vec2(§§pop(),§§pop());
      }
      
      public function IsBullet() : Boolean
      {
         return (this.m_flags & e_bulletFlag) == e_bulletFlag;
      }
      
      public function SetBullet(param1:Boolean) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!(_loc3_ && _loc2_))
         {
            if(param1)
            {
               if(_loc2_)
               {
                  this.m_flags |= e_bulletFlag;
                  if(_loc2_)
                  {
                  }
               }
            }
            else
            {
               this.m_flags &= ~e_bulletFlag;
            }
         }
      }
      
      public function IsStatic() : Boolean
      {
         return this.m_type == e_staticType;
      }
      
      public function IsDynamic() : Boolean
      {
         return this.m_type == e_dynamicType;
      }
      
      public function IsFrozen() : Boolean
      {
         return (this.m_flags & e_frozenFlag) == e_frozenFlag;
      }
      
      public function IsSleeping() : Boolean
      {
         return (this.m_flags & e_sleepFlag) == e_sleepFlag;
      }
      
      public function AllowSleeping(param1:Boolean) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_ || _loc2_)
            {
               if(!param1)
               {
                  this.m_flags &= ~e_allowSleepFlag;
                  if(_loc3_ || param1)
                  {
                     this.WakeUp();
                  }
                  break;
               }
               if(!_loc2_)
               {
                  this.m_flags |= e_allowSleepFlag;
                  if(_loc2_ && Boolean(this))
                  {
                     break;
                  }
               }
            }
            break;
         }
      }
      
      public function WakeUp() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_ || _loc2_)
         {
            this.m_flags &= ~e_sleepFlag;
            if(_loc2_)
            {
               this.m_sleepTime = 0;
            }
         }
      }
      
      public function PutToSleep() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         this.m_flags |= e_sleepFlag;
         while(true)
         {
            if(_loc2_)
            {
               this.m_sleepTime = 0;
               if(!(_loc2_ || _loc1_))
               {
                  break;
               }
               this.m_linearVelocity.SetZero();
               this.m_angularVelocity = 0;
            }
            this.m_force.SetZero();
            break;
         }
         this.m_torque = 0;
      }
      
      public function GetShapeList() : b2Shape
      {
         return this.m_shapeList;
      }
      
      public function GetJointList() : b2JointEdge
      {
         return this.m_jointList;
      }
      
      public function GetNext() : b2Body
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
         if(!(_loc3_ && _loc2_))
         {
            this.m_userData = param1;
         }
      }
      
      public function GetWorld() : b2World
      {
         return this.m_world;
      }
      
      public function SynchronizeShapes() : Boolean
      {
         §§push(false);
         var _loc6_:Boolean = true;
         var _loc7_:* = §§pop();
         var _loc4_:b2Shape = null;
         var _loc1_:b2XForm = s_xf1;
         while(true)
         {
            if(!_loc7_)
            {
               §§push(_loc1_.R);
               if(_loc7_ && Boolean(_loc1_))
               {
                  break;
               }
               §§pop().Set(this.m_sweep.a0);
            }
            §§push(_loc1_.R);
            break;
         }
         var _loc2_:b2Mat22 = §§pop();
         var _loc3_:b2Vec2 = this.m_sweep.localCenter;
         loop3:
         while(true)
         {
            loop4:
            while(true)
            {
               loop10:
               while(true)
               {
                  loop12:
                  while(true)
                  {
                     loop13:
                     while(true)
                     {
                        loop14:
                        while(true)
                        {
                           loop15:
                           while(true)
                           {
                              loop16:
                              while(true)
                              {
                                 loop17:
                                 while(true)
                                 {
                                    while(true)
                                    {
                                       if(!_loc7_)
                                       {
                                          §§push(_loc1_.position);
                                          if(!(_loc6_ || Boolean(_loc2_)))
                                          {
                                             break;
                                          }
                                          §§push(this.m_sweep);
                                          if(!(_loc6_ || Boolean(_loc2_)))
                                          {
                                             break loop17;
                                          }
                                          §§push(§§pop().c0);
                                          if(_loc7_ && Boolean(_loc2_))
                                          {
                                             break loop16;
                                          }
                                          §§push(§§pop().x);
                                          if(!(_loc6_ || Boolean(_loc2_)))
                                          {
                                             break loop4;
                                          }
                                          §§push(_loc2_.col1);
                                          if(_loc7_ && Boolean(_loc3_))
                                          {
                                             break loop15;
                                          }
                                          loop19:
                                          while(true)
                                          {
                                             while(true)
                                             {
                                                §§push(§§pop().x);
                                                if(_loc6_ || Boolean(_loc1_))
                                                {
                                                   §§push(_loc3_.x);
                                                   if(_loc7_)
                                                   {
                                                      break;
                                                   }
                                                   §§push(§§pop() * §§pop());
                                                   if(!(_loc6_ || Boolean(_loc1_)))
                                                   {
                                                      break loop19;
                                                   }
                                                }
                                                §§push(_loc2_.col2);
                                                if(_loc6_ || Boolean(_loc2_))
                                                {
                                                   §§push(§§pop().x);
                                                   if(!(_loc7_ && Boolean(this)))
                                                   {
                                                      break;
                                                   }
                                                   break loop12;
                                                }
                                                break loop14;
                                             }
                                             §§push(_loc3_.y);
                                             if(_loc6_ || Boolean(_loc2_))
                                             {
                                                §§push(§§pop() * §§pop());
                                                if(_loc6_)
                                                {
                                                   §§push(§§pop() + §§pop());
                                                   if(_loc6_)
                                                   {
                                                      break;
                                                   }
                                                   break loop10;
                                                }
                                                break loop12;
                                             }
                                             break loop13;
                                          }
                                          §§push(§§pop() - §§pop());
                                          if(!_loc6_)
                                          {
                                             break loop4;
                                          }
                                          §§pop().x = §§pop();
                                          if(!(_loc6_ || Boolean(_loc1_)))
                                          {
                                             break loop3;
                                          }
                                       }
                                       §§push(_loc1_.position);
                                       break;
                                    }
                                    §§push(this.m_sweep);
                                    break;
                                 }
                                 §§push(§§pop().c0);
                                 break;
                              }
                              §§push(§§pop().y);
                              if(_loc6_)
                              {
                                 break loop4;
                              }
                              §§goto(addr0181);
                           }
                           §§goto(addr013c);
                        }
                        §§goto(addr016b);
                     }
                     §§goto(addr017e);
                  }
                  §§goto(addr017b);
               }
               addr0181:
               §§pop().y = §§pop() - §§pop();
               break loop3;
            }
            addr013c:
            while(true)
            {
               §§push(_loc2_.col1.y);
               if(!(_loc7_ && Boolean(_loc3_)))
               {
                  §§push(_loc3_.x);
                  if(!_loc6_)
                  {
                     break;
                  }
                  §§push(§§pop() * §§pop());
                  if(!_loc6_)
                  {
                     break loop10;
                  }
               }
               addr016b:
               §§push(_loc2_.col2.y);
               if(_loc6_ || Boolean(_loc2_))
               {
                  break;
               }
               addr017f:
               §§push(§§pop() + §§pop());
               break loop10;
            }
            addr017b:
            addr017e:
            §§goto(addr017f);
         }
         var _loc5_:* = true;
         _loc4_ = this.m_shapeList;
         loop0:
         while(true)
         {
            loop5:
            while(true)
            {
               if(!_loc4_)
               {
                  while(true)
                  {
                     if(_loc6_ || Boolean(_loc1_))
                     {
                        addr0209:
                        §§push(_loc5_);
                        if(!(_loc7_ && Boolean(_loc1_)))
                        {
                           break loop0;
                        }
                        break loop5;
                     }
                     §§goto(addr023c);
                  }
                  §§goto(addr0251);
               }
               else
               {
                  §§push(_loc4_.Synchronize(this.m_world.m_broadPhase,_loc1_,this.m_xf));
                  if(!(_loc7_ && Boolean(_loc3_)))
                  {
                     §§push(Boolean(§§pop()));
                     if(!_loc6_)
                     {
                        break loop0;
                     }
                  }
                  var _temp_9:* = §§pop();
                  §§push(_temp_9);
                  §§push(_temp_9);
                  if(_loc6_)
                  {
                     _loc5_ = §§pop();
                     if(!(_loc6_ || Boolean(_loc1_)))
                     {
                        break;
                     }
                     §§push(false);
                     if(_loc6_)
                     {
                        if(§§pop() != §§pop())
                        {
                           continue loop0;
                        }
                        if(_loc6_ || Boolean(_loc3_))
                        {
                        }
                        §§goto(addr0209);
                     }
                  }
                  §§goto(addr021a);
               }
            }
            _loc4_ = _loc4_.m_next;
            return §§pop();
         }
         addr021a:
         if(§§pop() == false)
         {
            while(true)
            {
               if(_loc6_ || Boolean(_loc2_))
               {
                  this.m_flags |= e_frozenFlag;
                  if(!_loc6_)
                  {
                     break;
                  }
               }
               addr023c:
               this.m_linearVelocity.SetZero();
               if(!(_loc7_ && Boolean(_loc3_)))
               {
                  break;
               }
               addr0256:
               _loc4_ = this.m_shapeList;
               loop7:
               while(true)
               {
                  loop8:
                  while(true)
                  {
                     if(!(_loc7_ && Boolean(this)))
                     {
                        while(true)
                        {
                           if(!_loc4_)
                           {
                              break loop8;
                           }
                           _loc4_.DestroyProxy(this.m_world.m_broadPhase);
                           if(!(_loc6_ || Boolean(_loc2_)))
                           {
                              break loop7;
                           }
                        }
                        break;
                        addr02a0:
                     }
                     _loc4_ = _loc4_.m_next;
                     §§goto(addr02a0);
                  }
                  if(_loc6_)
                  {
                     return false;
                  }
                  break;
               }
            }
            addr0251:
            this.m_angularVelocity = 0;
            §§goto(addr0256);
         }
         break loop7;
      }
      
      public function SynchronizeTransform() : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  §§push(this.m_xf);
                  if(_loc3_)
                  {
                     break;
                  }
                  §§push(§§pop().R);
                  if(_loc3_ && _loc3_)
                  {
                     break loop0;
                  }
                  §§pop().Set(this.m_sweep.a);
               }
               §§push(this.m_xf);
               break;
            }
            §§push(§§pop().R);
            break;
         }
         var _loc1_:b2Mat22 = §§pop();
         var _loc2_:b2Vec2 = this.m_sweep.localCenter;
         if(!_loc3_)
         {
            loop2:
            while(true)
            {
               loop3:
               while(true)
               {
                  loop4:
                  while(true)
                  {
                     loop5:
                     while(true)
                     {
                        loop6:
                        while(true)
                        {
                           loop7:
                           while(true)
                           {
                              loop8:
                              while(true)
                              {
                                 loop9:
                                 while(true)
                                 {
                                    loop10:
                                    while(true)
                                    {
                                       loop11:
                                       while(true)
                                       {
                                          loop12:
                                          while(true)
                                          {
                                             loop13:
                                             while(true)
                                             {
                                                while(true)
                                                {
                                                   §§push(this.m_xf);
                                                   if(_loc4_ || Boolean(_loc1_))
                                                   {
                                                      §§push(§§pop().position);
                                                      if(!(_loc4_ || Boolean(this)))
                                                      {
                                                         break;
                                                      }
                                                      §§push(this.m_sweep);
                                                      if(!(_loc4_ || _loc3_))
                                                      {
                                                         break loop13;
                                                      }
                                                      §§push(§§pop().c);
                                                      if(!(_loc4_ || Boolean(_loc1_)))
                                                      {
                                                         break loop12;
                                                      }
                                                      §§push(§§pop().x);
                                                      if(_loc3_ && Boolean(this))
                                                      {
                                                         break loop11;
                                                      }
                                                      §§push(_loc1_.col1);
                                                      if(!(_loc4_ || Boolean(_loc1_)))
                                                      {
                                                         break loop10;
                                                      }
                                                      §§push(§§pop().x);
                                                      if(!(_loc3_ && _loc3_))
                                                      {
                                                         §§push(_loc2_.x);
                                                         if(_loc3_)
                                                         {
                                                            break loop9;
                                                         }
                                                         §§push(§§pop() * §§pop());
                                                         if(_loc3_ && Boolean(_loc1_))
                                                         {
                                                            break loop8;
                                                         }
                                                      }
                                                      §§push(_loc1_.col2);
                                                      if(_loc3_)
                                                      {
                                                         break loop7;
                                                      }
                                                      §§push(§§pop().x);
                                                      if(!_loc3_)
                                                      {
                                                         §§push(_loc2_.y);
                                                         if(_loc3_)
                                                         {
                                                            break loop6;
                                                         }
                                                         §§push(§§pop() * §§pop());
                                                         if(!_loc4_)
                                                         {
                                                            break loop5;
                                                         }
                                                      }
                                                      §§push(§§pop() + §§pop());
                                                      if(_loc3_ && _loc3_)
                                                      {
                                                         break loop4;
                                                      }
                                                      §§push(§§pop() - §§pop());
                                                      if(!_loc4_)
                                                      {
                                                         break loop3;
                                                      }
                                                      §§pop().x = §§pop();
                                                      if(!(_loc4_ || Boolean(this)))
                                                      {
                                                         break loop2;
                                                      }
                                                      §§push(this.m_xf);
                                                   }
                                                   §§push(§§pop().position);
                                                   break;
                                                }
                                                §§push(this.m_sweep);
                                                break;
                                             }
                                             §§push(§§pop().c);
                                             break;
                                          }
                                          §§push(§§pop().y);
                                          if(_loc4_ || Boolean(_loc2_))
                                          {
                                             break loop3;
                                          }
                                          break;
                                       }
                                       §§goto(addr0187);
                                    }
                                    §§goto(addr0146);
                                 }
                                 §§goto(addr015d);
                              }
                              §§goto(addr016b);
                           }
                           §§goto(addr017a);
                        }
                        §§goto(addr0184);
                     }
                     §§goto(addr0185);
                  }
                  addr0187:
                  §§pop().y = §§pop() - §§pop();
                  break loop2;
               }
               addr0146:
               §§push(_loc1_.col1.y);
               if(!(_loc3_ && _loc3_))
               {
                  §§push(_loc2_.x);
                  if(!_loc3_)
                  {
                     addr015d:
                     §§push(§§pop() * §§pop());
                     if(_loc3_ && _loc3_)
                     {
                        break loop4;
                     }
                     addr017a:
                     addr016b:
                     §§push(_loc1_.col2.y);
                     if(!_loc3_)
                     {
                        addr0184:
                        §§push(§§pop() * _loc2_.y);
                     }
                  }
                  addr0185:
                  §§push(§§pop() + §§pop());
               }
               break loop4;
            }
         }
         break loop2;
      }
      
      public function IsConnected(param1:b2Body) : Boolean
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:b2JointEdge = this.m_jointList;
         while(_loc2_)
         {
            if(_loc2_.other == param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  §§push(_loc2_.joint.m_collideConnected);
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§push(§§pop() == false);
                     if(_loc4_)
                     {
                        return §§pop();
                     }
                  }
                  §§goto(addr0081);
               }
               break;
            }
            _loc2_ = _loc2_.next;
         }
         addr0081:
         false;
         return §§pop();
      }
      
      public function Advance(param1:Number) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            loop0:
            while(true)
            {
               loop1:
               while(true)
               {
                  while(true)
                  {
                     §§push(this.m_sweep);
                     if(!(_loc3_ && Boolean(param1)))
                     {
                        §§push(param1);
                        if(!_loc2_)
                        {
                           break;
                        }
                        §§pop().Advance(§§pop());
                        if(_loc3_)
                        {
                           break loop1;
                        }
                        §§push(this.m_sweep);
                        if(!_loc2_)
                        {
                           break loop0;
                        }
                     }
                     §§pop().c.SetV(this.m_sweep.c0);
                     if(_loc2_)
                     {
                        §§push(this.m_sweep);
                        break loop0;
                     }
                     break loop1;
                  }
                  §§goto(addr0063);
               }
               this.SynchronizeTransform();
            }
            addr0063:
            §§pop().a = this.m_sweep.a0;
            if(_loc2_ || Boolean(_loc3_))
            {
               break loop1;
            }
         }
      }
   }
}

