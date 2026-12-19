package Box2D.Dynamics.Joints
{
   import Box2D.Common.Math.b2Mat22;
   import Box2D.Common.Math.b2Math;
   import Box2D.Common.Math.b2Vec2;
   import Box2D.Common.b2Settings;
   import Box2D.Dynamics.b2Body;
   import Box2D.Dynamics.b2TimeStep;
   
   public class b2PrismaticJoint extends b2Joint
   {
      
      public var m_localAnchor1:b2Vec2;
      
      public var m_localAnchor2:b2Vec2;
      
      public var m_localXAxis1:b2Vec2;
      
      public var m_localYAxis1:b2Vec2;
      
      public var m_refAngle:Number;
      
      public var m_linearJacobian:b2Jacobian;
      
      public var m_linearMass:Number;
      
      public var m_force:Number;
      
      public var m_angularMass:Number;
      
      public var m_torque:Number;
      
      public var m_motorJacobian:b2Jacobian;
      
      public var m_motorMass:Number;
      
      public var m_motorForce:Number;
      
      public var m_limitForce:Number;
      
      public var m_limitPositionImpulse:Number;
      
      public var m_lowerTranslation:Number;
      
      public var m_upperTranslation:Number;
      
      public var m_maxMotorForce:Number;
      
      public var m_motorSpeed:Number;
      
      public var m_enableLimit:Boolean;
      
      public var m_enableMotor:Boolean;
      
      public var m_limitState:int;
      
      public function b2PrismaticJoint(param1:b2PrismaticJointDef)
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         var _loc2_:b2Mat22 = null;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         this.m_localAnchor1 = new b2Vec2();
         this.m_localAnchor2 = new b2Vec2();
         this.m_localXAxis1 = new b2Vec2();
         this.m_localYAxis1 = new b2Vec2();
         this.m_linearJacobian = new b2Jacobian();
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  loop6:
                  while(true)
                  {
                     if(_loc5_)
                     {
                        this.m_motorJacobian = new b2Jacobian();
                        super(param1);
                        while(true)
                        {
                           while(true)
                           {
                              if(!_loc6_)
                              {
                                 this.m_localAnchor1.SetV(param1.localAnchor1);
                                 this.m_localAnchor2.SetV(param1.localAnchor2);
                                 if(!_loc6_)
                                 {
                                    this.m_localXAxis1.SetV(param1.localAxis1);
                                    if(!(_loc6_ && Boolean(param1)))
                                    {
                                       §§push(this.m_localYAxis1);
                                       if(!(_loc6_ && Boolean(this)))
                                       {
                                          §§push(this.m_localXAxis1);
                                          if(!(_loc6_ && Boolean(this)))
                                          {
                                             §§push(§§pop().y);
                                             if(!_loc6_)
                                             {
                                                §§push(-§§pop());
                                                if(_loc5_ || Boolean(_loc2_))
                                                {
                                                   §§pop().x = §§pop();
                                                   if(!_loc6_)
                                                   {
                                                      addr00e7:
                                                      §§push(this.m_localYAxis1);
                                                      break loop6;
                                                   }
                                                   break loop0;
                                                }
                                             }
                                             break loop1;
                                          }
                                          break loop2;
                                       }
                                       break loop6;
                                    }
                                    §§goto(addr012a);
                                 }
                                 §§goto(addr0130);
                              }
                              else
                              {
                                 §§goto(addr0109);
                              }
                           }
                           §§goto(addr01c1);
                        }
                        §§goto(addr0170);
                     }
                     §§goto(addr00e7);
                  }
                  §§push(this.m_localXAxis1);
                  break;
               }
               §§push(§§pop().x);
               break;
            }
            §§pop().y = §§pop();
            this.m_refAngle = param1.referenceAngle;
            loop3:
            while(true)
            {
               loop4:
               while(true)
               {
                  if(_loc5_ || Boolean(param1))
                  {
                     addr0109:
                     this.m_linearJacobian.SetZero();
                     this.m_linearMass = 0;
                     while(true)
                     {
                        if(!(_loc6_ && Boolean(_loc3_)))
                        {
                           this.m_force = 0;
                           addr012a:
                           this.m_angularMass = 0;
                           addr0130:
                           this.m_torque = 0;
                           this.m_motorJacobian.SetZero();
                           if(!(_loc5_ || Boolean(param1)))
                           {
                              break loop4;
                           }
                           this.m_motorMass = 0;
                           this.m_motorForce = 0;
                           if(_loc6_)
                           {
                              break;
                           }
                        }
                        addr015e:
                        this.m_limitForce = 0;
                        this.m_limitPositionImpulse = 0;
                        if(!_loc6_)
                        {
                           break;
                        }
                        addr0186:
                        this.m_upperTranslation = param1.upperTranslation;
                        this.m_maxMotorForce = param1.maxMotorForce;
                     }
                     addr0170:
                     this.m_lowerTranslation = param1.lowerTranslation;
                     if(!(_loc5_ || Boolean(_loc2_)))
                     {
                        break loop3;
                     }
                     §§goto(addr0186);
                  }
                  this.m_motorSpeed = param1.motorSpeed;
                  break loop3;
               }
               addr01c1:
               this.m_enableMotor = param1.enableMotor;
               break loop0;
            }
            this.m_enableLimit = param1.enableLimit;
            if(!(_loc6_ && Boolean(param1)))
            {
               break loop4;
            }
            break;
         }
      }
      
      override public function GetAnchor1() : b2Vec2
      {
         return m_body1.GetWorldPoint(this.m_localAnchor1);
      }
      
      override public function GetAnchor2() : b2Vec2
      {
         return m_body2.GetWorldPoint(this.m_localAnchor2);
      }
      
      override public function GetReactionForce() : b2Vec2
      {
         var _temp_1:* = true;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = _temp_1;
         var _loc1_:b2Mat22 = m_body1.m_xf.R;
         §§push(this.m_limitForce);
         if(!(_loc6_ && Boolean(this)))
         {
            §§push(_loc1_.col1.x);
            if(_loc7_ || Boolean(_loc3_))
            {
               while(true)
               {
                  §§push(this.m_localXAxis1.x);
                  if(!_loc6_)
                  {
                     §§push(§§pop() * §§pop());
                     if(_loc6_ && Boolean(_loc1_))
                     {
                        break;
                     }
                     §§push(_loc1_.col2.x);
                     if(!_loc6_)
                     {
                        §§push(§§pop() * this.m_localXAxis1.y);
                     }
                  }
                  §§push(§§pop() + §§pop());
                  break;
               }
            }
            §§push(§§pop() * §§pop());
            if(!_loc6_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc2_:* = §§pop();
         §§push(this.m_limitForce);
         if(!_loc6_)
         {
            §§push(_loc1_.col1.y);
            if(_loc7_)
            {
               while(true)
               {
                  §§push(this.m_localXAxis1.x);
                  if(_loc7_ || Boolean(_loc3_))
                  {
                     §§push(§§pop() * §§pop());
                     if(!_loc7_)
                     {
                        break;
                     }
                     §§push(_loc1_.col2.y);
                     if(!_loc6_)
                     {
                        §§push(§§pop() * this.m_localXAxis1.y);
                     }
                  }
                  §§push(§§pop() + §§pop());
                  break;
               }
            }
            §§push(§§pop() * §§pop());
            if(!(_loc6_ && Boolean(_loc1_)))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc3_:* = §§pop();
         §§push(this.m_force);
         if(!_loc6_)
         {
            loop2:
            while(true)
            {
               while(true)
               {
                  §§push(_loc1_.col1.x);
                  if(!(_loc6_ && Boolean(this)))
                  {
                     §§push(this.m_localYAxis1.x);
                     if(!_loc7_)
                     {
                        break;
                     }
                     §§push(§§pop() * §§pop());
                     if(!_loc7_)
                     {
                        break loop2;
                     }
                  }
                  §§push(_loc1_.col2.x);
                  if(!_loc6_)
                  {
                     §§push(§§pop() * this.m_localYAxis1.y);
                  }
                  break;
               }
               §§push(§§pop() + §§pop());
               break;
            }
            §§push(§§pop() * §§pop());
            if(!(_loc6_ && Boolean(_loc1_)))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc4_:* = §§pop();
         §§push(this.m_force);
         if(_loc7_)
         {
            loop4:
            while(true)
            {
               while(true)
               {
                  §§push(_loc1_.col1.y);
                  if(_loc7_)
                  {
                     §§push(this.m_localYAxis1.x);
                     if(_loc6_)
                     {
                        break;
                     }
                     §§push(§§pop() * §§pop());
                     if(_loc6_)
                     {
                        break loop4;
                     }
                  }
                  §§push(_loc1_.col2.y);
                  if(!_loc6_)
                  {
                     break;
                  }
                  addr016b:
                  §§push(§§pop() + §§pop());
                  break loop4;
               }
               §§goto(addr016b);
            }
            §§push(§§pop() * §§pop());
            if(!_loc6_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc5_:* = §§pop();
         loop6:
         while(true)
         {
            while(true)
            {
               §§push(§§findproperty(b2Vec2));
               §§push(this.m_limitForce);
               if(_loc7_ || Boolean(_loc2_))
               {
                  §§push(_loc2_);
                  if(_loc6_)
                  {
                     break;
                  }
                  §§push(§§pop() * §§pop());
                  if(_loc6_ && Boolean(_loc2_))
                  {
                     break loop6;
                  }
               }
               §§push(this.m_force);
               if(!_loc6_)
               {
                  break;
               }
               §§goto(addr0201);
            }
            while(true)
            {
               §§push(_loc4_);
               if(_loc7_)
               {
                  while(true)
                  {
                     §§push(§§pop() * §§pop());
                     if(!_loc6_)
                     {
                        §§push(§§pop() + §§pop());
                        break loop6;
                     }
                     §§goto(addr01f4);
                  }
               }
               §§goto(addr0200);
            }
            §§goto(addr0201);
         }
         §§push(this.m_limitForce);
         if(_loc7_ || Boolean(this))
         {
            while(true)
            {
               §§push(_loc3_);
               if(!(_loc6_ && Boolean(_loc3_)))
               {
                  §§push(§§pop() * §§pop());
                  if(_loc6_ && Boolean(_loc2_))
                  {
                     break;
                  }
                  §§push(this.m_force);
                  if(!_loc6_)
                  {
                     §§push(§§pop() * _loc5_);
                  }
               }
               addr0200:
               §§push(§§pop() + §§pop());
               break;
            }
         }
         addr0201:
         return new §§pop().b2Vec2(§§pop(),§§pop());
      }
      
      override public function GetReactionTorque() : Number
      {
         return this.m_torque;
      }
      
      public function GetJointTranslation() : Number
      {
         §§push(false);
         var _loc10_:Boolean = true;
         var _loc11_:* = §§pop();
         var _loc3_:b2Mat22 = null;
         var _loc1_:b2Body = m_body1;
         var _loc2_:b2Body = m_body2;
         var _loc4_:b2Vec2 = _loc1_.GetWorldPoint(this.m_localAnchor1);
         while(true)
         {
            var _loc5_:b2Vec2 = _loc2_.GetWorldPoint(this.m_localAnchor2);
            §§push(_loc5_.x);
            if(_loc10_ || Boolean(_loc3_))
            {
               §§push(§§pop() - _loc4_.x);
               if(_loc11_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc6_:* = §§pop();
         §§push(_loc5_.y);
         if(!(_loc11_ && Boolean(_loc1_)))
         {
            §§push(§§pop() - _loc4_.y);
            if(!_loc11_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc7_:* = §§pop();
         loop1:
         while(true)
         {
            while(true)
            {
               var _loc8_:b2Vec2 = _loc1_.GetWorldVector(this.m_localXAxis1);
               §§push(_loc8_.x);
               if(!_loc11_)
               {
                  §§push(_loc6_);
                  if(_loc11_)
                  {
                     break;
                  }
                  §§push(§§pop() * §§pop());
                  if(_loc11_ && Boolean(_loc2_))
                  {
                     break loop1;
                  }
               }
               §§push(_loc8_.y);
               if(!_loc11_)
               {
                  break;
               }
               §§goto(addr00e3);
            }
            §§push(§§pop() * _loc7_);
            if(!_loc11_)
            {
               §§push(§§pop() + §§pop());
               if(!(_loc11_ && Boolean(_loc2_)))
               {
                  break;
               }
               §§goto(addr00e2);
            }
            §§goto(addr00e3);
         }
         addr00e2:
         var _temp_5:* = Number(§§pop());
         addr00e3:
         return Number(§§pop());
      }
      
      public function GetJointSpeed() : Number
      {
         var _temp_1:* = true;
         var _loc21_:Boolean = false;
         var _loc22_:Boolean = _temp_1;
         var _loc3_:b2Mat22 = null;
         var _loc1_:b2Body = m_body1;
         var _loc2_:b2Body = m_body2;
         _loc3_ = _loc1_.m_xf.R;
         while(true)
         {
            §§push(this.m_localAnchor1.x);
            if(!_loc21_)
            {
               §§push(§§pop() - _loc1_.m_sweep.localCenter.x);
               if(!_loc22_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc4_:* = §§pop();
         while(true)
         {
            §§push(this.m_localAnchor1.y);
            if(_loc22_ || Boolean(_loc1_))
            {
               §§push(§§pop() - _loc1_.m_sweep.localCenter.y);
               if(!(_loc22_ || Boolean(this)))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc5_:* = §§pop();
         §§push(_loc3_.col1.x);
         if(!_loc21_)
         {
            while(true)
            {
               §§push(_loc4_);
               if(!(_loc21_ && Boolean(_loc2_)))
               {
                  §§push(§§pop() * §§pop());
                  if(!(_loc22_ || Boolean(this)))
                  {
                     break;
                  }
                  §§push(_loc3_.col2.x);
                  if(!(_loc21_ && Boolean(_loc1_)))
                  {
                     §§push(§§pop() * _loc5_);
                  }
               }
               §§push(§§pop() + §§pop());
               if(_loc22_)
               {
                  break;
               }
            }
         }
         var _loc6_:* = §§pop();
         loop3:
         while(true)
         {
            loop4:
            while(true)
            {
               loop23:
               while(true)
               {
                  if(_loc22_ || Boolean(_loc1_))
                  {
                     §§push(_loc3_.col1.y);
                     if(_loc22_ || Boolean(_loc1_))
                     {
                        while(true)
                        {
                           §§push(_loc4_);
                           if(!_loc21_)
                           {
                              §§push(§§pop() * §§pop());
                              if(!_loc22_)
                              {
                                 break;
                              }
                              §§push(_loc3_.col2.y);
                              if(_loc22_)
                              {
                                 §§push(§§pop() * _loc5_);
                              }
                           }
                           §§push(§§pop() + §§pop());
                           if(!(_loc21_ && Boolean(_loc1_)))
                           {
                              break;
                           }
                           break loop23;
                        }
                        §§push(Number(§§pop()));
                        if(_loc21_ && Boolean(_loc3_))
                        {
                           break loop4;
                        }
                     }
                     _loc5_ = §§pop();
                     if(!(_loc22_ || Boolean(_loc1_)))
                     {
                        break loop3;
                     }
                  }
                  §§push(_loc6_);
                  if(_loc22_ || Boolean(_loc1_))
                  {
                     break loop4;
                  }
                  break;
               }
               _loc4_ = §§pop();
               break loop3;
            }
            §§push(Number(§§pop()));
            break loop23;
         }
         _loc3_ = _loc2_.m_xf.R;
         while(true)
         {
            §§push(this.m_localAnchor2.x);
            if(!_loc21_)
            {
               §§push(§§pop() - _loc2_.m_sweep.localCenter.x);
               if(!_loc22_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc7_:* = §§pop();
         §§push(this.m_localAnchor2.y);
         if(_loc22_)
         {
            §§push(§§pop() - _loc2_.m_sweep.localCenter.y);
            if(!_loc21_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc8_:* = §§pop();
         loop6:
         while(true)
         {
            loop7:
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
                        while(true)
                        {
                           if(!_loc21_)
                           {
                              §§push(_loc3_.col1);
                              if(_loc21_ && Boolean(this))
                              {
                                 break;
                              }
                              §§push(§§pop().x * _loc7_);
                              if(_loc21_)
                              {
                                 break loop21;
                              }
                              §§push(_loc3_.col2);
                              if(!_loc22_)
                              {
                                 break loop20;
                              }
                              §§push(§§pop().x);
                              if(_loc21_)
                              {
                                 break loop19;
                              }
                              §§push(_loc8_);
                              if(_loc21_)
                              {
                                 break loop7;
                              }
                              _loc6_ = §§pop() + §§pop() * §§pop();
                              if(_loc21_ && Boolean(this))
                              {
                                 break loop6;
                              }
                           }
                           §§push(_loc3_.col1);
                           break;
                        }
                        §§push(§§pop().y);
                        if(!(_loc21_ && Boolean(_loc3_)))
                        {
                           §§push(_loc7_);
                           if(!_loc21_)
                           {
                              break loop19;
                           }
                           §§goto(addr01ed);
                        }
                        §§goto(addr01e8);
                     }
                     §§goto(addr023c);
                  }
                  addr01ed:
                  §§push(§§pop().y);
                  §§push(_loc8_);
                  break loop7;
               }
               addr01e8:
               §§push(§§pop() * §§pop());
               §§push(_loc3_.col2);
               break loop20;
            }
            §§push(§§pop() + §§pop() * §§pop());
            if(_loc22_ || Boolean(_loc3_))
            {
               _loc8_ = §§pop();
               if(_loc21_ && Boolean(this))
               {
                  break;
               }
               §§push(_loc6_);
               if(_loc22_ || Boolean(this))
               {
                  _loc7_ = Number(§§pop());
                  break;
               }
               §§goto(addr023c);
            }
            §§goto(addr023b);
         }
         addr023c:
         var _loc9_:Number = _loc1_.m_sweep.c.x + _loc4_;
         addr023b:
         while(true)
         {
            §§push(_loc1_.m_sweep.c.y);
            if(_loc22_ || Boolean(_loc3_))
            {
               §§push(§§pop() + _loc5_);
               if(_loc21_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc10_:* = §§pop();
         §§push(_loc2_.m_sweep.c.x);
         if(_loc22_ || Boolean(_loc3_))
         {
            §§push(§§pop() + _loc7_);
            if(!_loc21_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc11_:* = §§pop();
         while(true)
         {
            §§push(_loc2_.m_sweep.c.y);
            if(_loc22_)
            {
               §§push(§§pop() + _loc8_);
               if(_loc21_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc12_:* = §§pop();
         §§push(_loc11_);
         if(!_loc21_)
         {
            §§push(§§pop() - _loc9_);
            if(_loc22_ || Boolean(_loc3_))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc13_:* = §§pop();
         §§push(_loc12_);
         if(!(_loc21_ && Boolean(_loc1_)))
         {
            §§push(§§pop() - _loc10_);
            if(_loc22_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc14_:* = §§pop();
         var _loc15_:b2Vec2 = _loc1_.GetWorldVector(this.m_localXAxis1);
         var _loc16_:b2Vec2 = _loc1_.m_linearVelocity;
         var _loc17_:b2Vec2 = _loc2_.m_linearVelocity;
         §§push(_loc1_.m_angularVelocity);
         if(!(_loc21_ && Boolean(_loc1_)))
         {
            §§push(Number(§§pop()));
         }
         var _loc18_:* = §§pop();
         §§push(_loc2_.m_angularVelocity);
         if(_loc22_)
         {
            §§push(Number(§§pop()));
         }
         var _loc19_:* = §§pop();
         loop10:
         while(true)
         {
            loop11:
            while(true)
            {
               while(true)
               {
                  §§push(_loc13_);
                  if(_loc22_ || Boolean(_loc2_))
                  {
                     §§push(-_loc18_ * _loc15_.y);
                     if(_loc21_ && Boolean(this))
                     {
                        break;
                     }
                     §§push(§§pop() * §§pop());
                     if(!(_loc21_ && Boolean(_loc1_)))
                     {
                        §§push(_loc14_);
                        §§push(_loc18_);
                        if(_loc21_ && Boolean(_loc2_))
                        {
                           break loop11;
                        }
                        §§push(§§pop() * _loc15_.x);
                        if(_loc21_)
                        {
                           break loop11;
                        }
                        §§push(§§pop() + §§pop() * §§pop());
                        if(!_loc22_)
                        {
                           break loop10;
                        }
                     }
                  }
                  §§push(_loc15_.x);
                  break;
               }
               loop14:
               while(true)
               {
                  while(true)
                  {
                     §§push(_loc17_.x);
                     if(!_loc21_)
                     {
                        §§push(_loc19_);
                        if(!_loc21_)
                        {
                           §§push(-§§pop());
                           if(_loc21_)
                           {
                              break;
                           }
                           §§push(§§pop() * _loc8_);
                        }
                        §§push(§§pop() + §§pop());
                        if(!_loc22_)
                        {
                           break loop14;
                        }
                     }
                     while(true)
                     {
                        while(true)
                        {
                           while(true)
                           {
                              §§push(_loc16_.x);
                              if(!(_loc21_ && Boolean(_loc1_)))
                              {
                                 §§push(§§pop() - §§pop());
                                 §§push(_loc18_);
                                 if(_loc21_ && Boolean(this))
                                 {
                                    break;
                                 }
                                 §§push(-§§pop());
                                 if(_loc22_ || Boolean(this))
                                 {
                                    §§push(§§pop() - §§pop() * _loc5_);
                                    if(!(_loc21_ && Boolean(this)))
                                    {
                                       break loop14;
                                    }
                                    break loop11;
                                 }
                              }
                              §§goto(addr0408);
                           }
                           §§goto(addr0433);
                        }
                        §§goto(addr0425);
                     }
                     §§goto(addr0432);
                  }
                  §§goto(addr0413);
               }
               §§push(§§pop() * §§pop());
               if(_loc22_)
               {
                  §§push(_loc15_.y);
                  break;
               }
               §§goto(addr0435);
            }
            §§push(_loc17_.y);
            §§push(_loc19_);
            if(!(_loc21_ && Boolean(this)))
            {
               while(true)
               {
                  §§push(_loc7_);
                  if(!(_loc21_ && Boolean(this)))
                  {
                     §§push(§§pop() * §§pop());
                     if(!_loc22_)
                     {
                        break;
                     }
                     §§push(§§pop() + §§pop());
                     §§push(_loc16_.y);
                     if(_loc21_)
                     {
                        break;
                     }
                     §§push(§§pop() - §§pop());
                     §§push(_loc18_);
                     if(!(_loc22_ || Boolean(_loc3_)))
                     {
                        break;
                     }
                     §§push(_loc4_);
                  }
                  addr0425:
                  §§push(§§pop() * §§pop());
                  break;
               }
            }
            addr0435:
            addr0432:
            addr0433:
            §§push(§§pop() + (§§pop() + §§pop() * (§§pop() - §§pop())));
            if(_loc22_)
            {
               break;
            }
            §§goto(addr043d);
         }
         addr043d:
         return Number(§§pop());
      }
      
      public function IsLimitEnabled() : Boolean
      {
         return this.m_enableLimit;
      }
      
      public function EnableLimit(param1:Boolean) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || _loc2_)
         {
            this.m_enableLimit = param1;
         }
      }
      
      public function GetLowerLimit() : Number
      {
         return this.m_lowerTranslation;
      }
      
      public function GetUpperLimit() : Number
      {
         return this.m_upperTranslation;
      }
      
      public function SetLimits(param1:Number, param2:Number) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         if(_loc3_ || _loc3_)
         {
            this.m_lowerTranslation = param1;
            if(!_loc4_)
            {
               this.m_upperTranslation = param2;
            }
         }
      }
      
      public function IsMotorEnabled() : Boolean
      {
         return this.m_enableMotor;
      }
      
      public function EnableMotor(param1:Boolean) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            this.m_enableMotor = param1;
         }
      }
      
      public function SetMotorSpeed(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && Boolean(this)))
         {
            this.m_motorSpeed = param1;
         }
      }
      
      public function GetMotorSpeed() : Number
      {
         return this.m_motorSpeed;
      }
      
      public function SetMaxMotorForce(param1:Number) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            this.m_maxMotorForce = param1;
         }
      }
      
      public function GetMotorForce() : Number
      {
         return this.m_motorForce;
      }
      
      override public function InitVelocityConstraints(param1:b2TimeStep) : void
      {
         var _temp_1:* = true;
         var _loc29_:Boolean = false;
         var _loc30_:Boolean = _temp_1;
         var _loc4_:b2Mat22 = null;
         var _loc5_:Number = NaN;
         var _loc18_:Number = NaN;
         var _loc19_:Number = NaN;
         var _loc20_:Number = NaN;
         var _loc21_:* = NaN;
         var _loc22_:* = NaN;
         var _loc23_:* = NaN;
         var _loc24_:* = NaN;
         var _loc25_:* = NaN;
         var _loc26_:* = NaN;
         var _loc27_:* = NaN;
         var _loc28_:* = NaN;
         var _loc2_:b2Body = m_body1;
         var _loc3_:b2Body = m_body2;
         _loc4_ = _loc2_.m_xf.R;
         while(true)
         {
            §§push(this.m_localAnchor1.x);
            if(!_loc29_)
            {
               §§push(§§pop() - _loc2_.m_sweep.localCenter.x);
               if(_loc29_ && Boolean(param1))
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
            §§push(this.m_localAnchor1.y);
            if(_loc30_ || Boolean(_loc2_))
            {
               §§push(§§pop() - _loc2_.m_sweep.localCenter.y);
               if(!(_loc30_ || Boolean(param1)))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc7_:* = §§pop();
         if(_loc30_)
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
                     loop91:
                     while(true)
                     {
                        loop92:
                        while(true)
                        {
                           while(true)
                           {
                              §§push(_loc4_.col1);
                              if(!_loc29_)
                              {
                                 §§push(§§pop().x);
                                 §§push(_loc6_);
                                 if(!_loc30_)
                                 {
                                    break;
                                 }
                                 §§push(§§pop() * §§pop());
                                 §§push(_loc4_.col2);
                                 if(_loc29_)
                                 {
                                    break loop92;
                                 }
                                 §§push(§§pop().x);
                                 if(!(_loc30_ || Boolean(_loc3_)))
                                 {
                                    break loop91;
                                 }
                                 §§push(_loc7_);
                                 if(_loc29_ && Boolean(_loc2_))
                                 {
                                    break loop4;
                                 }
                                 §§push(§§pop() * §§pop());
                                 if(!(_loc30_ || Boolean(this)))
                                 {
                                    break loop3;
                                 }
                                 _loc5_ = §§pop() + §§pop();
                                 if(_loc29_ && Boolean(this))
                                 {
                                    break loop2;
                                 }
                                 §§push(_loc4_.col1);
                              }
                              §§push(§§pop().y);
                              §§push(_loc6_);
                              if(_loc30_ || Boolean(param1))
                              {
                                 break loop3;
                              }
                              break;
                           }
                           §§goto(addr013a);
                        }
                        §§goto(addr012a);
                     }
                     §§goto(addr013d);
                  }
                  §§push(§§pop() * §§pop());
                  break loop91;
               }
               §§push(§§pop() * §§pop());
               if(!_loc29_)
               {
                  addr013d:
                  addr012a:
                  §§push(_loc4_.col2.y);
                  if(!(_loc29_ && Boolean(_loc3_)))
                  {
                     addr013a:
                     §§push(_loc7_);
                     break loop4;
                  }
                  §§push(§§pop() + §§pop());
                  if(_loc30_ || Boolean(param1))
                  {
                     §§push(Number(§§pop()));
                  }
                  _loc7_ = §§pop();
                  if(!(_loc29_ && Boolean(_loc3_)))
                  {
                     break;
                  }
                  §§goto(addr0168);
               }
               §§goto(addr0166);
            }
            addr0166:
            §§push(_loc5_);
            if(!_loc29_)
            {
               §§push(Number(§§pop()));
            }
            _loc6_ = §§pop();
         }
         addr0168:
         _loc4_ = _loc3_.m_xf.R;
         §§push(this.m_localAnchor2.x);
         if(_loc30_ || Boolean(this))
         {
            §§push(§§pop() - _loc3_.m_sweep.localCenter.x);
            if(_loc30_ || Boolean(param1))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc8_:* = §§pop();
         §§push(this.m_localAnchor2.y);
         if(!(_loc29_ && Boolean(param1)))
         {
            §§push(§§pop() - _loc3_.m_sweep.localCenter.y);
            if(_loc30_ || Boolean(_loc3_))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc9_:* = §§pop();
         loop5:
         while(true)
         {
            if(_loc30_)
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
                           §§push(_loc4_.col1);
                           if(_loc30_ || Boolean(param1))
                           {
                              §§push(§§pop().x);
                              §§push(_loc8_);
                              if(_loc29_)
                              {
                                 break loop6;
                              }
                              §§push(§§pop() * §§pop());
                              §§push(_loc4_.col2);
                              if(_loc29_)
                              {
                                 break;
                              }
                              §§push(§§pop().x);
                              if(!_loc30_)
                              {
                                 break loop8;
                              }
                              §§push(_loc9_);
                              if(!(_loc30_ || Boolean(_loc2_)))
                              {
                                 break loop7;
                              }
                              §§push(§§pop() * §§pop());
                              if(_loc29_)
                              {
                                 break loop6;
                              }
                              _loc5_ = §§pop() + §§pop();
                              if(!_loc30_)
                              {
                                 break loop5;
                              }
                              §§push(_loc4_.col1);
                           }
                           §§push(§§pop().y);
                           §§push(_loc8_);
                           if(_loc30_)
                           {
                              break loop8;
                           }
                           break loop6;
                        }
                        §§push(§§pop().y);
                        if(!(_loc29_ && Boolean(this)))
                        {
                           break loop6;
                        }
                        §§goto(addr0245);
                     }
                     §§push(§§pop() * §§pop());
                     §§push(_loc4_.col2);
                     break loop9;
                  }
                  addr0245:
                  _loc9_ = §§pop() + §§pop() * §§pop();
                  if(_loc29_)
                  {
                     break loop5;
                  }
               }
               §§push(_loc9_);
               break loop7;
            }
            §§push(_loc5_);
            if(_loc30_)
            {
               §§push(Number(§§pop()));
               if(!_loc29_)
               {
                  _loc8_ = §§pop();
                  break;
               }
            }
            §§goto(addr0264);
         }
         addr0264:
         var _loc10_:* = §§pop();
         §§push(_loc3_.m_invMass);
         if(_loc30_ || Boolean(_loc2_))
         {
            §§push(Number(§§pop()));
         }
         var _loc11_:* = §§pop();
         §§push(_loc2_.m_invI);
         if(!_loc29_)
         {
            §§push(Number(§§pop()));
         }
         var _loc12_:* = §§pop();
         §§push(_loc3_.m_invI);
         if(!_loc29_)
         {
            §§push(Number(§§pop()));
         }
         var _loc13_:* = §§pop();
         loop10:
         while(true)
         {
            while(true)
            {
               _loc4_ = _loc2_.m_xf.R;
               §§push(_loc4_.col1.x);
               if(_loc30_)
               {
                  §§push(this.m_localYAxis1.x);
                  if(_loc29_)
                  {
                     break;
                  }
                  §§push(§§pop() * §§pop());
                  if(!_loc30_)
                  {
                     break loop10;
                  }
               }
               §§push(_loc4_.col2.x);
               if(_loc30_)
               {
                  §§push(§§pop() * this.m_localYAxis1.y);
               }
               break;
            }
            §§push(§§pop() + §§pop());
            if(!_loc29_)
            {
               break;
            }
            continue loop12;
         }
         var _loc14_:Number = §§pop();
         loop12:
         while(true)
         {
            while(true)
            {
               §§push(_loc4_.col1.y);
               if(!_loc29_)
               {
                  §§push(this.m_localYAxis1.x);
                  if(!_loc30_)
                  {
                     break;
                  }
                  §§push(§§pop() * §§pop());
                  if(!(_loc30_ || Boolean(this)))
                  {
                     break loop12;
                  }
               }
               §§push(_loc4_.col2.y);
               if(_loc30_ || Boolean(_loc2_))
               {
                  break;
               }
               addr0318:
               §§push(§§pop() + §§pop());
               if(!_loc29_)
               {
                  break loop12;
               }
               §§goto(addr0320);
            }
            §§goto(addr0318);
         }
         addr0320:
         var _loc15_:Number = §§pop();
         §§push(_loc3_.m_sweep.c.x);
         if(_loc30_)
         {
            while(true)
            {
               §§push(_loc8_);
               if(_loc30_)
               {
                  §§push(§§pop() + §§pop());
                  if(_loc29_)
                  {
                     break;
                  }
                  §§push(_loc2_.m_sweep.c.x);
               }
               §§push(§§pop() - §§pop());
               if(!_loc29_)
               {
                  break;
               }
            }
         }
         var _loc16_:* = §§pop();
         §§push(_loc3_.m_sweep.c.y);
         if(!_loc29_)
         {
            while(true)
            {
               §§push(_loc9_);
               if(_loc30_)
               {
                  §§push(§§pop() + §§pop());
                  if(!_loc30_)
                  {
                     break;
                  }
                  §§push(_loc2_.m_sweep.c.y);
               }
               §§push(§§pop() - §§pop());
               if(_loc30_ || Boolean(_loc3_))
               {
                  §§push(Number(§§pop()));
               }
               break;
            }
         }
         var _loc17_:* = §§pop();
         loop16:
         while(true)
         {
            loop17:
            while(true)
            {
               loop88:
               while(true)
               {
                  loop89:
                  while(true)
                  {
                     if(_loc30_)
                     {
                        §§push(this.m_linearJacobian);
                        if(!_loc29_)
                        {
                           while(true)
                           {
                              §§push(§§pop().linear1);
                              if(_loc30_)
                              {
                                 §§push(_loc14_);
                                 if(!(_loc29_ && Boolean(_loc2_)))
                                 {
                                    §§push(-§§pop());
                                    if(!(_loc30_ || Boolean(this)))
                                    {
                                       break;
                                    }
                                 }
                                 §§pop().x = §§pop();
                                 if(!(_loc30_ || Boolean(param1)))
                                 {
                                    break loop89;
                                 }
                                 §§push(this.m_linearJacobian);
                                 if(_loc29_)
                                 {
                                    break loop88;
                                 }
                                 §§push(§§pop().linear1);
                              }
                              §§push(_loc15_);
                              if(!_loc29_)
                              {
                                 break;
                              }
                              addr03e2:
                              §§pop().y = §§pop();
                              §§push(this.m_linearJacobian);
                              if(!(_loc30_ || Boolean(this)))
                              {
                                 break loop88;
                              }
                           }
                           §§goto(addr03e2);
                        }
                        §§push(§§pop().linear2);
                        if(_loc29_ && Boolean(this))
                        {
                           break loop17;
                        }
                        §§push(_loc14_);
                        if(_loc29_ && Boolean(_loc3_))
                        {
                           break loop16;
                        }
                        §§pop().x = §§pop();
                     }
                     §§push(this.m_linearJacobian);
                     if(_loc30_ || Boolean(_loc2_))
                     {
                        §§push(§§pop().linear2);
                        break loop17;
                     }
                     break loop88;
                  }
                  §§goto(addr04a5);
               }
               §§goto(addr0444);
            }
            §§push(_loc15_);
            break;
         }
         §§pop().y = §§pop();
         loop18:
         while(true)
         {
            loop19:
            while(true)
            {
               loop81:
               while(true)
               {
                  loop82:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(this.m_linearJacobian);
                        if(!(_loc29_ && Boolean(param1)))
                        {
                           addr0444:
                           §§push(_loc16_);
                           §§push(_loc15_);
                           if(!_loc30_)
                           {
                              break;
                           }
                           §§push(§§pop() * §§pop());
                           if(_loc30_ || Boolean(_loc3_))
                           {
                              §§push(_loc17_);
                              if(!(_loc30_ || Boolean(this)))
                              {
                                 break loop81;
                              }
                              §§push(_loc14_);
                              if(_loc29_ && Boolean(param1))
                              {
                                 break loop82;
                              }
                              §§push(§§pop() * §§pop());
                              if(!(_loc30_ || Boolean(this)))
                              {
                                 break loop81;
                              }
                              §§push(§§pop() - §§pop());
                              if(!_loc30_)
                              {
                                 break loop19;
                              }
                           }
                           §§pop().angular1 = -§§pop();
                           if(!(_loc30_ || Boolean(this)))
                           {
                              break loop18;
                           }
                           §§push(this.m_linearJacobian);
                        }
                        §§push(_loc8_);
                        if(_loc30_ || Boolean(_loc3_))
                        {
                           §§push(_loc15_);
                           if(!(_loc29_ && Boolean(param1)))
                           {
                              §§push(§§pop() * §§pop());
                              break loop19;
                           }
                           break;
                        }
                        §§goto(addr04de);
                     }
                     §§goto(addr04da);
                  }
                  §§goto(addr04dc);
               }
               addr04de:
               §§pop().angular2 = §§pop() - §§pop();
               loop83:
               while(true)
               {
                  loop84:
                  while(true)
                  {
                     loop85:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(this);
                           §§push(_loc10_);
                           if(_loc30_ || Boolean(_loc2_))
                           {
                              §§push(_loc12_);
                              §§push(this.m_linearJacobian);
                              if(!(_loc30_ || Boolean(param1)))
                              {
                                 break;
                              }
                              §§push(§§pop().angular1);
                              if(_loc29_)
                              {
                                 break loop84;
                              }
                              §§push(§§pop() * §§pop());
                              if(!_loc29_)
                              {
                                 §§push(this.m_linearJacobian);
                                 if(_loc29_ && Boolean(param1))
                                 {
                                    break loop85;
                                 }
                                 §§push(§§pop().angular1);
                                 if(_loc29_)
                                 {
                                    break loop84;
                                 }
                                 §§push(§§pop() * §§pop());
                              }
                              §§push(§§pop() + §§pop());
                              if(_loc29_)
                              {
                                 break loop83;
                              }
                           }
                           §§push(§§pop() + _loc11_);
                           if(!(_loc29_ && Boolean(_loc3_)))
                           {
                              §§push(_loc13_);
                              §§push(this.m_linearJacobian);
                              if(!(_loc29_ && Boolean(_loc3_)))
                              {
                                 break;
                              }
                              break loop85;
                           }
                           break loop83;
                        }
                        §§push(§§pop().angular2);
                        if(!_loc29_)
                        {
                           break loop84;
                        }
                        §§goto(addr0575);
                     }
                     addr0575:
                     §§goto(addr0576);
                  }
                  addr0576:
                  §§push(§§pop() * §§pop());
                  if(_loc30_)
                  {
                     §§push(this.m_linearJacobian);
                     break loop85;
                  }
                  §§push(§§pop() + §§pop());
                  break;
               }
               §§pop().m_linearMass = §§pop();
               this.m_linearMass = 1 / this.m_linearMass;
               if(!(_loc29_ && Boolean(_loc2_)))
               {
                  break loop18;
               }
               §§goto(addr0a43);
            }
            §§push(_loc9_);
            if(!(_loc29_ && Boolean(this)))
            {
               addr04dc:
               addr04da:
               §§push(§§pop() * _loc14_);
            }
            break loop81;
         }
         §§push(this);
         §§push(_loc12_);
         if(!(_loc29_ && Boolean(_loc3_)))
         {
            §§push(§§pop() + _loc13_);
         }
         §§pop().m_angularMass = §§pop();
         if(this.m_angularMass > Number.MIN_VALUE)
         {
            this.m_angularMass = 1 / this.m_angularMass;
         }
         var _temp_20:* = this.m_enableLimit;
         loop20:
         while(true)
         {
            §§push(_temp_20);
            §§push(_temp_20);
            if(_loc30_)
            {
               loop21:
               while(true)
               {
                  loop22:
                  while(true)
                  {
                     if(!§§pop())
                     {
                        if(_loc30_)
                        {
                           §§pop();
                           §§push(this.m_enableMotor);
                           if(!_loc30_)
                           {
                              break;
                           }
                           §§push(Boolean(§§pop()));
                           if(!_loc30_)
                           {
                              break loop21;
                           }
                        }
                     }
                     if(§§pop())
                     {
                        loop23:
                        while(true)
                        {
                           loop24:
                           while(true)
                           {
                              loop45:
                              while(true)
                              {
                                 loop46:
                                 while(true)
                                 {
                                    loop47:
                                    while(true)
                                    {
                                       _loc4_ = _loc2_.m_xf.R;
                                       §§push(_loc4_.col1);
                                       if(_loc30_)
                                       {
                                          §§push(§§pop().x);
                                          if(!(_loc29_ && Boolean(_loc3_)))
                                          {
                                             §§push(this.m_localXAxis1);
                                             if(_loc29_ && Boolean(_loc3_))
                                             {
                                                break;
                                             }
                                             §§push(§§pop().x);
                                             if(!(_loc30_ || Boolean(_loc3_)))
                                             {
                                                break loop25;
                                             }
                                             while(true)
                                             {
                                                while(true)
                                                {
                                                   §§push(§§pop() * §§pop());
                                                   if(_loc30_ || Boolean(this))
                                                   {
                                                      §§push(_loc4_.col2);
                                                      if(_loc29_ && Boolean(param1))
                                                      {
                                                         break loop46;
                                                      }
                                                      §§push(§§pop().x);
                                                      §§push(this.m_localXAxis1);
                                                      if(!_loc30_)
                                                      {
                                                         break loop45;
                                                      }
                                                      §§push(§§pop().y);
                                                      if(_loc30_ || Boolean(param1))
                                                      {
                                                         §§push(§§pop() * §§pop());
                                                         if(_loc30_ || Boolean(param1))
                                                         {
                                                            §§push(§§pop() + §§pop());
                                                            if(!_loc29_)
                                                            {
                                                               _loc18_ = §§pop();
                                                               addr068c:
                                                               §§push(_loc4_.col1.y);
                                                               §§push(this.m_localXAxis1);
                                                               break loop47;
                                                            }
                                                            break loop23;
                                                         }
                                                         break loop24;
                                                      }
                                                      §§goto(addr0951);
                                                   }
                                                   §§goto(addr0968);
                                                }
                                                §§goto(addr0998);
                                             }
                                             §§goto(addr097f);
                                          }
                                          §§goto(addr0924);
                                       }
                                       §§goto(addr068c);
                                    }
                                    §§push(§§pop().x);
                                    if(!(_loc29_ && Boolean(_loc2_)))
                                    {
                                       §§push(§§pop() * §§pop());
                                       if(_loc30_)
                                       {
                                          break loop23;
                                       }
                                       §§goto(addr06cb);
                                    }
                                    §§goto(addr06af);
                                 }
                                 §§goto(addr06ad);
                              }
                              §§goto(addr06b3);
                           }
                           §§push(§§pop() - §§pop());
                           if(_loc30_ || Boolean(this))
                           {
                              _loc20_ = §§pop();
                              §§push(_loc17_);
                              if(_loc30_ || Boolean(this))
                              {
                                 §§push(_loc7_);
                                 if(!(_loc30_ || Boolean(this)))
                                 {
                                    break loop31;
                                 }
                                 §§push(§§pop() - §§pop());
                              }
                           }
                           addr0924:
                           _loc21_ = §§pop();
                           if(!_loc30_)
                           {
                              break loop29;
                           }
                           §§goto(addr092c);
                        }
                        addr06b3:
                        addr06ad:
                        addr06af:
                        loop25:
                        while(true)
                        {
                           loop26:
                           while(true)
                           {
                              while(true)
                              {
                                 loop30:
                                 while(true)
                                 {
                                    loop31:
                                    while(true)
                                    {
                                       loop32:
                                       while(true)
                                       {
                                          §§push(_loc4_.col2.y);
                                          §§push(this.m_localXAxis1.y);
                                          if(_loc30_ || Boolean(_loc2_))
                                          {
                                             §§push(§§pop() * §§pop());
                                             if(_loc29_)
                                             {
                                                break loop31;
                                             }
                                             _loc19_ = §§pop() + §§pop();
                                             if(!_loc30_)
                                             {
                                                break loop30;
                                             }
                                             while(true)
                                             {
                                                loop34:
                                                while(true)
                                                {
                                                   §§push(this.m_motorJacobian);
                                                   if(!_loc29_)
                                                   {
                                                      loop43:
                                                      while(true)
                                                      {
                                                         while(true)
                                                         {
                                                            §§push(§§pop().linear1);
                                                            if(!(_loc29_ && Boolean(this)))
                                                            {
                                                               §§push(_loc18_);
                                                               if(!_loc30_)
                                                               {
                                                                  break;
                                                               }
                                                               §§push(-§§pop());
                                                               if(!_loc30_)
                                                               {
                                                                  break;
                                                               }
                                                               §§pop().x = §§pop();
                                                               if(_loc29_)
                                                               {
                                                                  break loop34;
                                                               }
                                                               §§push(this.m_motorJacobian);
                                                               if(!(_loc30_ || Boolean(this)))
                                                               {
                                                                  break loop43;
                                                               }
                                                               §§push(§§pop().linear1);
                                                            }
                                                            §§push(_loc19_);
                                                            if(_loc30_)
                                                            {
                                                               break;
                                                            }
                                                            addr0733:
                                                            §§pop().y = §§pop();
                                                            if(!(_loc29_ && Boolean(_loc2_)))
                                                            {
                                                               §§push(this.m_motorJacobian);
                                                               if(_loc30_ || Boolean(_loc2_))
                                                               {
                                                                  break loop43;
                                                               }
                                                               continue loop35;
                                                            }
                                                            §§goto(addr08d9);
                                                         }
                                                         §§goto(addr0733);
                                                      }
                                                   }
                                                   break loop43;
                                                }
                                                §§push(this.m_motorJacobian);
                                                if(!(_loc29_ && Boolean(_loc2_)))
                                                {
                                                   §§pop().linear2.y = _loc19_;
                                                   if(_loc29_ && Boolean(param1))
                                                   {
                                                      break loop32;
                                                   }
                                                   §§push(this.m_motorJacobian);
                                                   if(_loc30_ || Boolean(_loc2_))
                                                   {
                                                      continue loop35;
                                                   }
                                                }
                                                §§goto(addr0806);
                                             }
                                             loop35:
                                             while(true)
                                             {
                                                loop36:
                                                while(true)
                                                {
                                                   §§push(_loc16_);
                                                   §§push(_loc19_);
                                                   if(!_loc29_)
                                                   {
                                                      while(true)
                                                      {
                                                         §§push(§§pop() * §§pop());
                                                         if(!(_loc29_ && Boolean(param1)))
                                                         {
                                                            §§push(_loc17_);
                                                            if(_loc30_)
                                                            {
                                                               §§push(_loc18_);
                                                               if(_loc29_)
                                                               {
                                                                  break loop36;
                                                               }
                                                               §§push(§§pop() * §§pop());
                                                               if(_loc29_ && Boolean(this))
                                                               {
                                                                  break;
                                                               }
                                                            }
                                                            §§pop().angular1 = -(§§pop() - §§pop());
                                                            if(_loc29_ && Boolean(_loc2_))
                                                            {
                                                               addr092c:
                                                               §§push(_loc18_);
                                                               §§push(_loc20_);
                                                               if(_loc30_ || Boolean(_loc3_))
                                                               {
                                                                  §§push(§§pop() * §§pop());
                                                                  §§push(_loc19_);
                                                                  if(!(_loc29_ && Boolean(this)))
                                                                  {
                                                                     addr0951:
                                                                     §§push(§§pop() * _loc21_);
                                                                     break loop26;
                                                                  }
                                                                  break loop25;
                                                               }
                                                               break loop26;
                                                            }
                                                            §§push(this.m_motorJacobian);
                                                            §§push(_loc8_);
                                                         }
                                                         §§push(_loc19_);
                                                         if(_loc30_ || Boolean(_loc2_))
                                                         {
                                                            break;
                                                         }
                                                         break loop35;
                                                      }
                                                      §§push(§§pop() * §§pop());
                                                      §§push(_loc9_);
                                                      if(_loc29_)
                                                      {
                                                         break loop35;
                                                      }
                                                   }
                                                   §§push(_loc18_);
                                                   break;
                                                }
                                                §§push(§§pop() * §§pop());
                                                break;
                                             }
                                             §§pop().angular2 = §§pop() - §§pop();
                                             while(true)
                                             {
                                                if(!(_loc29_ && Boolean(param1)))
                                                {
                                                   loop38:
                                                   while(true)
                                                   {
                                                      loop39:
                                                      while(true)
                                                      {
                                                         loop40:
                                                         while(true)
                                                         {
                                                            while(true)
                                                            {
                                                               §§push(this);
                                                               §§push(_loc10_);
                                                               if(!(_loc29_ && Boolean(_loc2_)))
                                                               {
                                                                  §§push(_loc12_);
                                                                  §§push(this.m_motorJacobian);
                                                                  if(!_loc30_)
                                                                  {
                                                                     break;
                                                                  }
                                                                  §§push(§§pop().angular1);
                                                                  if(_loc30_ || Boolean(_loc2_))
                                                                  {
                                                                     §§push(§§pop() * §§pop());
                                                                     §§push(this.m_motorJacobian);
                                                                     if(!(_loc30_ || Boolean(param1)))
                                                                     {
                                                                        break loop40;
                                                                     }
                                                                     §§push(§§pop().angular1);
                                                                     if(_loc29_ && Boolean(this))
                                                                     {
                                                                        break loop39;
                                                                     }
                                                                  }
                                                                  §§push(§§pop() + §§pop() * §§pop());
                                                                  if(!_loc29_)
                                                                  {
                                                                     §§push(§§pop() + _loc11_);
                                                                     if(!_loc30_)
                                                                     {
                                                                        break loop38;
                                                                     }
                                                                  }
                                                               }
                                                               §§push(_loc13_);
                                                               §§push(this.m_motorJacobian);
                                                               if(!(_loc29_ && Boolean(this)))
                                                               {
                                                                  break;
                                                               }
                                                               break loop40;
                                                            }
                                                            §§push(§§pop().angular2);
                                                            if(!(_loc30_ || Boolean(param1)))
                                                            {
                                                               break loop39;
                                                            }
                                                            §§push(§§pop() * §§pop());
                                                            if(_loc30_ || Boolean(this))
                                                            {
                                                               §§push(this.m_motorJacobian);
                                                               break;
                                                            }
                                                            §§goto(addr08d5);
                                                         }
                                                         §§push(§§pop().angular2);
                                                         break;
                                                      }
                                                      addr08d5:
                                                      §§push(§§pop() + §§pop() * §§pop());
                                                      break;
                                                   }
                                                   §§pop().m_motorMass = §§pop();
                                                   addr08d9:
                                                   this.m_motorMass = 1 / this.m_motorMass;
                                                   addr0a13:
                                                   if(this.m_enableLimit)
                                                   {
                                                      §§push(_loc16_);
                                                      §§push(_loc6_);
                                                      break loop24;
                                                   }
                                                   §§push(this.m_enableMotor);
                                                   if(!_loc29_)
                                                   {
                                                      break loop22;
                                                   }
                                                   break loop21;
                                                }
                                                §§goto(addr09a6);
                                             }
                                             §§goto(addr09e8);
                                          }
                                          §§goto(addr0951);
                                       }
                                       §§goto(addr0a0d);
                                    }
                                    §§goto(addr099c);
                                 }
                                 §§goto(addr09f5);
                              }
                              §§push(b2Math);
                              §§push(this.m_upperTranslation);
                              if(!_loc29_)
                              {
                                 §§push(§§pop() - this.m_lowerTranslation);
                              }
                              §§goto(addr097f);
                           }
                           §§push(§§pop() + §§pop());
                           if(_loc30_ || Boolean(param1))
                           {
                              §§push(Number(§§pop()));
                              if(!_loc29_)
                              {
                                 addr0968:
                                 _loc22_ = §§pop();
                                 break loop29;
                              }
                              addr097f:
                              §§push(2 * b2Settings.b2_linearSlop);
                              break;
                           }
                           §§goto(addr0998);
                        }
                        if(§§pop() < §§pop())
                        {
                           this.m_limitState = e_equalLimits;
                        }
                        else
                        {
                           addr0998:
                           addr099c:
                           if(_loc22_ <= this.m_lowerTranslation)
                           {
                              loop27:
                              while(true)
                              {
                                 if(_loc30_)
                                 {
                                    addr09a6:
                                    §§push(this.m_limitState);
                                    if(!_loc29_)
                                    {
                                       while(true)
                                       {
                                          if(§§pop() != e_atLowerLimit)
                                          {
                                             if(!_loc30_)
                                             {
                                                break loop27;
                                             }
                                             this.m_limitForce = 0;
                                             if(_loc29_)
                                             {
                                                break;
                                             }
                                          }
                                          this.m_limitState = e_atLowerLimit;
                                          break;
                                       }
                                       break;
                                    }
                                 }
                                 else
                                 {
                                    addr09e4:
                                    §§push(this.m_limitState);
                                 }
                                 addr09e8:
                                 if(§§pop() != e_atUpperLimit)
                                 {
                                    this.m_limitForce = 0;
                                 }
                                 addr09f5:
                                 this.m_limitState = e_atUpperLimit;
                                 break;
                              }
                           }
                           else if(_loc22_ >= this.m_upperTranslation)
                           {
                              if(!_loc29_)
                              {
                                 §§goto(addr09e4);
                              }
                              §§goto(addr09f5);
                           }
                           else
                           {
                              this.m_limitState = e_inactiveLimit;
                              if(_loc30_)
                              {
                                 addr0a0d:
                                 this.m_limitForce = 0;
                              }
                           }
                        }
                     }
                     §§goto(addr0a13);
                  }
                  §§push(false);
                  if(_loc30_)
                  {
                     if(§§pop() == §§pop())
                     {
                        this.m_motorForce = 0;
                        if(_loc29_)
                        {
                           break loop20;
                        }
                     }
                     §§push(this.m_enableLimit);
                     break;
                  }
               }
            }
            if(§§pop() == §§pop())
            {
               this.m_limitForce = 0;
            }
            break;
         }
         addr0a43:
         if(param1.warmStarting)
         {
            if(_loc30_)
            {
               loop50:
               while(true)
               {
                  loop51:
                  while(true)
                  {
                     loop60:
                     while(true)
                     {
                        loop61:
                        while(true)
                        {
                           loop62:
                           while(true)
                           {
                              loop63:
                              while(true)
                              {
                                 §§push(param1.dt);
                                 §§push(this.m_force);
                                 if(!(_loc29_ && Boolean(_loc2_)))
                                 {
                                    loop64:
                                    while(true)
                                    {
                                       loop65:
                                       while(true)
                                       {
                                          loop66:
                                          while(true)
                                          {
                                             loop67:
                                             while(true)
                                             {
                                                loop68:
                                                while(true)
                                                {
                                                   loop69:
                                                   while(true)
                                                   {
                                                      loop70:
                                                      while(true)
                                                      {
                                                         loop71:
                                                         while(true)
                                                         {
                                                            loop72:
                                                            while(true)
                                                            {
                                                               loop73:
                                                               while(true)
                                                               {
                                                                  loop74:
                                                                  while(true)
                                                                  {
                                                                     §§push(this.m_linearJacobian);
                                                                     if(_loc30_ || Boolean(_loc3_))
                                                                     {
                                                                        loop75:
                                                                        while(true)
                                                                        {
                                                                           loop76:
                                                                           while(true)
                                                                           {
                                                                              loop77:
                                                                              while(true)
                                                                              {
                                                                                 loop78:
                                                                                 while(true)
                                                                                 {
                                                                                    while(true)
                                                                                    {
                                                                                       §§push(§§pop().linear1);
                                                                                       if(!_loc29_)
                                                                                       {
                                                                                          §§push(§§pop() * §§pop().x);
                                                                                          if(!_loc30_)
                                                                                          {
                                                                                             break loop69;
                                                                                          }
                                                                                          §§push(this.m_motorForce + this.m_limitForce);
                                                                                          if(_loc29_ && Boolean(_loc2_))
                                                                                          {
                                                                                             break;
                                                                                          }
                                                                                          §§push(this.m_motorJacobian);
                                                                                          if(!(_loc30_ || Boolean(this)))
                                                                                          {
                                                                                             break loop68;
                                                                                          }
                                                                                          §§push(§§pop().linear1);
                                                                                          if(_loc29_ && Boolean(_loc3_))
                                                                                          {
                                                                                             break loop78;
                                                                                          }
                                                                                          §§push(§§pop().x);
                                                                                          if(_loc29_ && Boolean(param1))
                                                                                          {
                                                                                             break loop77;
                                                                                          }
                                                                                          §§push(§§pop() + §§pop() * §§pop());
                                                                                          if(_loc29_)
                                                                                          {
                                                                                             break loop67;
                                                                                          }
                                                                                          §§push(§§pop() * §§pop());
                                                                                          if(_loc29_ && Boolean(_loc2_))
                                                                                          {
                                                                                             break loop66;
                                                                                          }
                                                                                          §§push(Number(§§pop()));
                                                                                          if(!(_loc30_ || Boolean(_loc2_)))
                                                                                          {
                                                                                             break loop76;
                                                                                          }
                                                                                          _loc23_ = §§pop();
                                                                                          §§push(param1.dt);
                                                                                          if(!_loc30_)
                                                                                          {
                                                                                             break loop65;
                                                                                          }
                                                                                          §§push(this.m_force);
                                                                                          §§push(this.m_linearJacobian);
                                                                                          if(!_loc30_)
                                                                                          {
                                                                                             break loop75;
                                                                                          }
                                                                                          §§push(§§pop().linear1);
                                                                                       }
                                                                                       §§push(§§pop().y);
                                                                                       break;
                                                                                    }
                                                                                    §§push(§§pop() * §§pop());
                                                                                    if(!_loc29_)
                                                                                    {
                                                                                       §§push(this.m_motorForce);
                                                                                       §§push(this.m_limitForce);
                                                                                       if(!_loc29_)
                                                                                       {
                                                                                          §§push(§§pop() + §§pop());
                                                                                          §§push(this.m_motorJacobian);
                                                                                          if(_loc30_)
                                                                                          {
                                                                                             §§push(§§pop().linear1);
                                                                                             break;
                                                                                          }
                                                                                          break loop74;
                                                                                       }
                                                                                       §§goto(addr0bbd);
                                                                                    }
                                                                                    §§goto(addr0b69);
                                                                                 }
                                                                                 §§push(§§pop().y);
                                                                                 if(_loc30_ || Boolean(param1))
                                                                                 {
                                                                                    §§push(§§pop() * (§§pop() + §§pop() * §§pop()));
                                                                                    if(_loc30_)
                                                                                    {
                                                                                       _loc24_ = §§pop();
                                                                                       §§push(param1.dt);
                                                                                       if(_loc29_ && Boolean(_loc3_))
                                                                                       {
                                                                                          break loop66;
                                                                                       }
                                                                                    }
                                                                                    addr0b69:
                                                                                    §§push(this.m_force);
                                                                                    §§push(this.m_linearJacobian);
                                                                                    if(!(_loc29_ && Boolean(param1)))
                                                                                    {
                                                                                       §§push(§§pop().linear2);
                                                                                       if(!(_loc29_ && Boolean(param1)))
                                                                                       {
                                                                                          §§push(§§pop() * §§pop().x);
                                                                                          §§push(this.m_motorForce);
                                                                                          §§push(this.m_limitForce);
                                                                                          break;
                                                                                       }
                                                                                       break loop72;
                                                                                    }
                                                                                    break loop64;
                                                                                 }
                                                                                 break loop73;
                                                                              }
                                                                              §§push(§§pop() + §§pop());
                                                                              §§push(this.m_motorJacobian);
                                                                              if(!(_loc29_ && Boolean(this)))
                                                                              {
                                                                                 §§push(§§pop().linear2);
                                                                                 if(!(_loc29_ && Boolean(_loc2_)))
                                                                                 {
                                                                                    addr0bbd:
                                                                                    §§push(§§pop() + §§pop() * §§pop().x);
                                                                                    if(!_loc29_)
                                                                                    {
                                                                                       §§push(§§pop() * §§pop());
                                                                                       if(!(_loc29_ && Boolean(this)))
                                                                                       {
                                                                                          break;
                                                                                       }
                                                                                       break loop70;
                                                                                    }
                                                                                    break loop60;
                                                                                 }
                                                                                 break loop71;
                                                                              }
                                                                              break loop50;
                                                                           }
                                                                           _loc25_ = §§pop();
                                                                           §§push(param1.dt);
                                                                           §§push(this.m_force);
                                                                           §§push(this.m_linearJacobian);
                                                                           if(!_loc29_)
                                                                           {
                                                                              break;
                                                                           }
                                                                           break loop64;
                                                                        }
                                                                     }
                                                                     break loop75;
                                                                  }
                                                                  §§goto(addr0ca5);
                                                               }
                                                               §§goto(addr0c2f);
                                                            }
                                                            §§push(§§pop().y);
                                                            if(_loc30_ || Boolean(_loc3_))
                                                            {
                                                               §§push(§§pop() * §§pop());
                                                               if(!(_loc30_ || Boolean(this)))
                                                               {
                                                                  break loop51;
                                                               }
                                                               §§push(this.m_motorForce);
                                                               §§push(this.m_limitForce);
                                                               if(_loc30_)
                                                               {
                                                                  §§push(§§pop() + §§pop());
                                                                  §§push(this.m_motorJacobian);
                                                                  if(!(_loc29_ && Boolean(this)))
                                                                  {
                                                                     break loop68;
                                                                  }
                                                                  §§goto(addr0ca5);
                                                               }
                                                               §§goto(addr0c92);
                                                            }
                                                            §§goto(addr0cc5);
                                                         }
                                                         §§goto(addr0c2d);
                                                      }
                                                      §§goto(addr0cc7);
                                                   }
                                                   §§goto(addr0c7e);
                                                }
                                                addr0c2d:
                                                addr0c2f:
                                                §§push(§§pop() * (§§pop() + §§pop() * §§pop().linear2.y));
                                                if(!(_loc29_ && Boolean(this)))
                                                {
                                                   §§push(Number(§§pop()));
                                                   break loop66;
                                                }
                                                §§goto(addr0c4c);
                                             }
                                          }
                                          _loc26_ = §§pop();
                                          §§push(param1.dt);
                                          if(_loc30_)
                                          {
                                             addr0c4c:
                                             §§push(this.m_force);
                                             if(_loc30_ || Boolean(this))
                                             {
                                                §§push(this.m_linearJacobian);
                                                if(_loc30_ || Boolean(this))
                                                {
                                                   break loop64;
                                                }
                                                break loop63;
                                             }
                                             §§goto(addr0c79);
                                          }
                                          §§goto(addr0ccd);
                                       }
                                       _loc27_ = §§pop();
                                       addr0ccd:
                                    }
                                    §§push(§§pop() * §§pop().angular1);
                                    if(_loc30_)
                                    {
                                       addr0c79:
                                       addr0c7e:
                                       §§push(§§pop() - this.m_torque);
                                       §§push(this.m_motorForce);
                                       if(_loc30_)
                                       {
                                          §§push(this.m_limitForce);
                                          if(!_loc30_)
                                          {
                                             break loop62;
                                          }
                                          addr0c92:
                                          §§push(§§pop() + §§pop());
                                          §§push(this.m_motorJacobian);
                                          if(!(_loc30_ || Boolean(param1)))
                                          {
                                             break loop50;
                                          }
                                          addr0ca5:
                                          §§push(§§pop().angular1);
                                          if(_loc29_ && Boolean(this))
                                          {
                                             break loop62;
                                          }
                                          §§push(§§pop() * §§pop());
                                          if(_loc29_ && Boolean(param1))
                                          {
                                             break loop61;
                                          }
                                       }
                                       addr0cc7:
                                       addr0cc5:
                                       §§push(§§pop() * (§§pop() + §§pop()));
                                       break loop65;
                                    }
                                    break loop51;
                                 }
                                 break loop67;
                              }
                              while(true)
                              {
                                 §§push(§§pop() * §§pop().angular2);
                                 if(_loc30_ || Boolean(this))
                                 {
                                    break loop51;
                                 }
                                 §§goto(addr0cf9);
                              }
                              §§goto(addr0cfd);
                           }
                           §§goto(addr0d07);
                        }
                        §§goto(addr0d10);
                     }
                     §§goto(addr0d11);
                  }
                  addr0cfd:
                  §§push(this.m_torque);
                  if(_loc30_ || Boolean(_loc3_))
                  {
                     addr0cf9:
                     §§push(§§pop() + §§pop());
                     §§push(this.m_motorForce);
                  }
                  §§push(this.m_limitForce);
                  if(!_loc29_)
                  {
                     addr0d07:
                     §§push(§§pop() + §§pop());
                     §§push(this.m_motorJacobian);
                     break;
                  }
                  §§goto(addr0d0f);
               }
               addr0d0f:
               addr0d11:
               addr0d10:
               §§push(§§pop() * (§§pop() + §§pop() * §§pop().angular2));
               if(!_loc29_)
               {
                  §§push(Number(§§pop()));
               }
               _loc28_ = §§pop();
               loop52:
               while(true)
               {
                  while(true)
                  {
                     loop54:
                     while(true)
                     {
                        loop57:
                        while(true)
                        {
                           while(true)
                           {
                              §§push(_loc2_.m_linearVelocity);
                              if(_loc30_)
                              {
                                 §§push(_loc2_.m_linearVelocity);
                                 if(_loc29_)
                                 {
                                    break;
                                 }
                                 §§push(§§pop().x);
                                 if(!(_loc29_ && Boolean(this)))
                                 {
                                    §§push(_loc10_);
                                    §§push(_loc23_);
                                    if(_loc29_ && Boolean(this))
                                    {
                                       break loop57;
                                    }
                                    §§push(§§pop() * §§pop());
                                    if(_loc29_)
                                    {
                                       break loop54;
                                    }
                                    §§push(§§pop() + §§pop());
                                    if(_loc29_)
                                    {
                                       continue loop55;
                                    }
                                 }
                                 §§pop().x = §§pop();
                                 §§push(_loc2_.m_linearVelocity);
                                 if(!(_loc30_ || Boolean(_loc3_)))
                                 {
                                    break loop52;
                                 }
                              }
                              while(true)
                              {
                                 §§push(_loc2_.m_linearVelocity);
                                 if(!(_loc29_ && Boolean(_loc2_)))
                                 {
                                    §§push(§§pop().y);
                                    §§push(_loc10_);
                                    break loop54;
                                 }
                                 §§goto(addr0e09);
                              }
                              §§goto(addr0e13);
                           }
                           §§goto(addr0dd9);
                        }
                        §§goto(addr0e0f);
                     }
                     §§push(_loc24_);
                     if(!_loc30_)
                     {
                        break loop57;
                     }
                     §§pop().y = §§pop() + §§pop() * §§pop();
                     §§push(_loc2_);
                     §§push(_loc2_.m_angularVelocity);
                     if(!(_loc29_ && Boolean(_loc3_)))
                     {
                        §§push(_loc12_);
                        if(_loc30_)
                        {
                           §§push(§§pop() * _loc27_);
                        }
                        §§push(§§pop() + §§pop());
                     }
                     §§pop().m_angularVelocity = §§pop();
                     if(!_loc29_)
                     {
                        §§push(_loc3_.m_linearVelocity);
                        if(!(_loc30_ || Boolean(this)))
                        {
                           break loop52;
                        }
                        §§push(_loc3_.m_linearVelocity);
                        if(!(_loc29_ && Boolean(param1)))
                        {
                           addr0dd9:
                           §§push(§§pop().x);
                           continue loop55;
                        }
                        §§goto(addr0e09);
                     }
                     §§goto(addr0e13);
                  }
                  loop55:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(_loc11_);
                        if(_loc30_)
                        {
                           §§push(_loc25_);
                           if(!_loc30_)
                           {
                              break;
                           }
                           §§push(§§pop() * §§pop());
                           if(!(_loc30_ || Boolean(this)))
                           {
                              break loop55;
                           }
                        }
                        §§push(§§pop() + §§pop());
                        if(_loc30_)
                        {
                           §§pop().x = §§pop();
                           §§push(_loc3_.m_linearVelocity);
                           break loop52;
                        }
                        §§goto(addr0e11);
                     }
                     §§goto(addr0e0f);
                  }
                  §§goto(addr0e0d);
               }
               addr0e11:
               §§pop().y = _loc3_.m_linearVelocity.y + _loc11_ * _loc26_;
               addr0e13:
               §§push(_loc3_);
               §§push(_loc3_.m_angularVelocity);
               if(!(_loc29_ && Boolean(_loc3_)))
               {
                  §§push(_loc13_);
                  if(!(_loc29_ && Boolean(_loc3_)))
                  {
                     §§push(§§pop() * _loc28_);
                  }
                  §§push(§§pop() + §§pop());
               }
               §§pop().m_angularVelocity = §§pop();
               addr0e0d:
               addr0e0f:
               addr0e09:
            }
            addr0e6f:
            this.m_limitPositionImpulse = 0;
         }
         else
         {
            this.m_force = 0;
            this.m_torque = 0;
            if(_loc30_)
            {
               this.m_limitForce = 0;
               this.m_motorForce = 0;
               if(!_loc29_)
               {
                  §§goto(addr0e6f);
               }
            }
         }
      }
      
      override public function SolveVelocityConstraints(param1:b2TimeStep) : void
      {
         var _temp_1:* = true;
         var _loc20_:Boolean = false;
         var _loc21_:Boolean = _temp_1;
         var _loc8_:* = NaN;
         var _loc15_:Number = NaN;
         var _loc16_:* = NaN;
         var _loc17_:Number = NaN;
         var _loc18_:Number = NaN;
         var _loc19_:* = NaN;
         var _loc2_:b2Body = m_body1;
         var _loc3_:b2Body = m_body2;
         §§push(_loc2_.m_invMass);
         if(_loc21_ || Boolean(param1))
         {
            §§push(Number(§§pop()));
         }
         var _loc4_:* = §§pop();
         §§push(_loc3_.m_invMass);
         if(!_loc20_)
         {
            §§push(Number(§§pop()));
         }
         var _loc5_:* = §§pop();
         §§push(_loc2_.m_invI);
         if(_loc21_ || Boolean(_loc3_))
         {
            §§push(Number(§§pop()));
         }
         var _loc6_:* = §§pop();
         §§push(_loc3_.m_invI);
         if(_loc21_ || Boolean(this))
         {
            §§push(Number(§§pop()));
         }
         var _loc7_:* = §§pop();
         §§push(this.m_linearJacobian.Compute(_loc2_.m_linearVelocity,_loc2_.m_angularVelocity,_loc3_.m_linearVelocity,_loc3_.m_angularVelocity));
         if(!_loc20_)
         {
            §§push(Number(§§pop()));
         }
         var _loc9_:* = §§pop();
         §§push(param1.inv_dt);
         if(_loc21_ || Boolean(param1))
         {
            loop0:
            while(true)
            {
               while(true)
               {
                  §§push(-§§pop());
                  if(!(_loc20_ && Boolean(param1)))
                  {
                     §§push(this.m_linearMass);
                     if(_loc20_)
                     {
                        break;
                     }
                     §§push(§§pop() * §§pop());
                     if(_loc20_)
                     {
                        break loop0;
                     }
                  }
                  §§push(_loc9_);
                  break;
               }
               §§push(§§pop() * §§pop());
               if(_loc21_ || Boolean(_loc3_))
               {
                  break;
               }
            }
         }
         var _loc10_:* = §§pop();
         if(_loc21_)
         {
            §§push(this);
            §§push(this.m_force);
            if(_loc21_ || Boolean(param1))
            {
               §§push(§§pop() + _loc10_);
            }
            §§pop().m_force = §§pop();
         }
         while(true)
         {
            §§push(param1.dt);
            if(!(_loc20_ && Boolean(param1)))
            {
               §§push(§§pop() * _loc10_);
               if(_loc20_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc11_:* = §§pop();
         loop3:
         while(true)
         {
            if(!_loc20_)
            {
               loop4:
               while(true)
               {
                  loop5:
                  while(true)
                  {
                     while(true)
                     {
                        while(true)
                        {
                           §§push(_loc2_.m_linearVelocity);
                           if(!(_loc20_ && Boolean(this)))
                           {
                              §§push(_loc2_.m_linearVelocity);
                              if(!_loc20_)
                              {
                                 §§push(§§pop().x);
                                 §§push(_loc4_);
                                 §§push(_loc11_);
                                 if(_loc20_ && Boolean(_loc3_))
                                 {
                                    break;
                                 }
                                 §§push(§§pop() * §§pop());
                                 §§push(this.m_linearJacobian);
                                 if(_loc20_ && Boolean(_loc2_))
                                 {
                                    break loop7;
                                 }
                                 §§push(§§pop().linear1);
                                 if(!(_loc21_ || Boolean(param1)))
                                 {
                                    continue loop12;
                                 }
                                 §§push(§§pop() * §§pop().x);
                                 if(!_loc21_)
                                 {
                                    break loop5;
                                 }
                                 §§pop().x = §§pop() + §§pop();
                                 §§push(_loc2_.m_linearVelocity);
                                 if(_loc20_ && Boolean(this))
                                 {
                                    break loop4;
                                 }
                              }
                              else
                              {
                                 §§goto(addr021d);
                              }
                           }
                           §§push(_loc2_.m_linearVelocity);
                           if(_loc21_)
                           {
                              §§push(§§pop().y);
                              §§push(_loc4_);
                              break loop5;
                           }
                           §§goto(addr0273);
                        }
                        §§goto(addr019d);
                     }
                     while(true)
                     {
                        while(true)
                        {
                           §§push(§§pop().y);
                           if(!_loc20_)
                           {
                              §§pop().y = §§pop() + §§pop() * §§pop();
                              §§push(_loc2_);
                              §§push(_loc2_.m_angularVelocity);
                              if(_loc21_ || Boolean(param1))
                              {
                                 §§push(_loc6_);
                                 if(!_loc20_)
                                 {
                                    while(true)
                                    {
                                       §§push(_loc11_);
                                       if(_loc21_)
                                       {
                                          §§push(§§pop() * §§pop());
                                          if(!(_loc21_ || Boolean(param1)))
                                          {
                                             break;
                                          }
                                          §§push(this.m_linearJacobian.angular1);
                                       }
                                       §§push(§§pop() * §§pop());
                                       break;
                                    }
                                 }
                                 §§push(§§pop() + §§pop());
                              }
                              §§pop().m_angularVelocity = §§pop();
                              §§push(_loc3_.m_linearVelocity);
                              if(_loc20_ && Boolean(_loc2_))
                              {
                                 break loop4;
                              }
                              §§push(_loc3_.m_linearVelocity);
                              if(_loc20_ && Boolean(this))
                              {
                                 break;
                              }
                              §§push(§§pop().x);
                              if(!(_loc21_ || Boolean(param1)))
                              {
                                 break loop9;
                              }
                              §§push(_loc5_ * _loc11_);
                              if(!_loc21_)
                              {
                                 break loop8;
                              }
                              §§push(this.m_linearJacobian);
                              if(!_loc21_)
                              {
                                 break loop7;
                              }
                              §§goto(addr0242);
                           }
                           §§goto(addr0255);
                        }
                        §§goto(addr0273);
                     }
                     §§goto(addr028f);
                  }
                  addr019d:
                  while(true)
                  {
                     loop8:
                     while(true)
                     {
                        while(true)
                        {
                           while(true)
                           {
                              addr0242:
                              §§push(§§pop() * _loc11_);
                              §§push(this.m_linearJacobian);
                              if(_loc21_ || Boolean(_loc2_))
                              {
                                 §§push(§§pop().linear1);
                                 break loop6;
                              }
                              §§push(§§pop().linear2);
                              if(_loc21_ || Boolean(param1))
                              {
                                 addr0255:
                                 §§push(§§pop() * §§pop().x);
                                 break loop8;
                              }
                              §§goto(addr028f);
                           }
                           §§goto(addr0273);
                        }
                        §§goto(addr0283);
                     }
                     §§push(§§pop() + §§pop());
                     if(_loc21_ || Boolean(_loc3_))
                     {
                        §§pop().x = §§pop();
                        if(!_loc20_)
                        {
                           §§push(_loc3_.m_linearVelocity);
                           break loop4;
                        }
                        break loop3;
                     }
                     §§goto(addr0293);
                  }
                  §§goto(addr028c);
               }
               addr0293:
               addr0273:
               §§push(_loc3_.m_linearVelocity.y);
               if(_loc21_ || Boolean(_loc2_))
               {
                  addr028c:
                  addr0283:
                  addr028f:
                  §§push(§§pop() + _loc5_ * _loc11_ * this.m_linearJacobian.linear2.y);
               }
               §§pop().y = §§pop();
            }
            §§push(_loc3_);
            §§push(_loc3_.m_angularVelocity);
            if(_loc21_ || Boolean(_loc3_))
            {
               §§push(_loc7_);
               if(_loc21_)
               {
                  while(true)
                  {
                     §§push(_loc11_);
                     if(_loc21_ || Boolean(param1))
                     {
                        §§push(§§pop() * §§pop());
                        if(!_loc21_)
                        {
                           break;
                        }
                        §§push(this.m_linearJacobian.angular2);
                     }
                     §§push(§§pop() * §§pop());
                     break;
                  }
               }
               §§push(§§pop() + §§pop());
            }
            §§pop().m_angularVelocity = §§pop();
            break;
         }
         §§push(_loc3_.m_angularVelocity);
         if(_loc21_)
         {
            §§push(§§pop() - _loc2_.m_angularVelocity);
            if(!(_loc20_ && Boolean(param1)))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc12_:* = §§pop();
         loop16:
         while(true)
         {
            §§push(param1.inv_dt);
            if(!(_loc20_ && Boolean(_loc2_)))
            {
               §§push(-§§pop());
               if(_loc21_ || Boolean(_loc3_))
               {
                  while(true)
                  {
                     §§push(this.m_angularMass);
                     if(!(_loc20_ && Boolean(param1)))
                     {
                        §§push(§§pop() * §§pop());
                        if(_loc20_ && Boolean(param1))
                        {
                           break;
                        }
                        §§push(_loc12_);
                     }
                     §§push(§§pop() * §§pop());
                     if(_loc21_)
                     {
                        break;
                     }
                     break loop16;
                  }
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc13_:* = §§pop();
         if(_loc21_)
         {
            §§push(this);
            §§push(this.m_torque);
            if(!_loc20_)
            {
               §§push(§§pop() + _loc13_);
            }
            §§pop().m_torque = §§pop();
         }
         §§push(param1.dt);
         if(!(_loc20_ && Boolean(_loc2_)))
         {
            §§push(§§pop() * _loc13_);
            if(_loc21_ || Boolean(_loc3_))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc14_:* = §§pop();
         §§push(_loc2_);
         §§push(_loc2_.m_angularVelocity);
         if(!(_loc20_ && Boolean(param1)))
         {
            §§push(_loc6_);
            if(_loc21_)
            {
               §§push(§§pop() * _loc14_);
            }
            §§push(§§pop() - §§pop());
         }
         §§pop().m_angularVelocity = §§pop();
         §§push(_loc3_);
         §§push(_loc3_.m_angularVelocity);
         if(!(_loc20_ && Boolean(this)))
         {
            §§push(_loc7_);
            if(_loc21_)
            {
               §§push(§§pop() * _loc14_);
            }
            §§push(§§pop() + §§pop());
         }
         §§pop().m_angularVelocity = §§pop();
         var _temp_35:* = this.m_enableMotor;
         while(true)
         {
            loop19:
            while(true)
            {
               loop27:
               while(true)
               {
                  loop28:
                  while(true)
                  {
                     loop29:
                     while(true)
                     {
                        loop30:
                        while(true)
                        {
                           while(true)
                           {
                              loop32:
                              while(true)
                              {
                                 loop33:
                                 while(true)
                                 {
                                    loop41:
                                    while(true)
                                    {
                                       loop42:
                                       while(true)
                                       {
                                          loop43:
                                          while(true)
                                          {
                                             loop44:
                                             while(true)
                                             {
                                                loop45:
                                                while(true)
                                                {
                                                   loop46:
                                                   while(true)
                                                   {
                                                      loop47:
                                                      while(true)
                                                      {
                                                         loop48:
                                                         while(true)
                                                         {
                                                            loop49:
                                                            while(true)
                                                            {
                                                               loop50:
                                                               while(true)
                                                               {
                                                                  loop51:
                                                                  while(true)
                                                                  {
                                                                     loop52:
                                                                     while(true)
                                                                     {
                                                                        loop53:
                                                                        while(true)
                                                                        {
                                                                           loop54:
                                                                           while(true)
                                                                           {
                                                                              loop55:
                                                                              while(true)
                                                                              {
                                                                                 loop56:
                                                                                 while(true)
                                                                                 {
                                                                                    loop57:
                                                                                    while(true)
                                                                                    {
                                                                                       loop58:
                                                                                       while(true)
                                                                                       {
                                                                                          loop59:
                                                                                          while(true)
                                                                                          {
                                                                                             loop60:
                                                                                             while(true)
                                                                                             {
                                                                                                loop61:
                                                                                                while(true)
                                                                                                {
                                                                                                   loop62:
                                                                                                   while(true)
                                                                                                   {
                                                                                                      loop63:
                                                                                                      while(true)
                                                                                                      {
                                                                                                         loop64:
                                                                                                         while(true)
                                                                                                         {
                                                                                                            loop65:
                                                                                                            while(true)
                                                                                                            {
                                                                                                               loop66:
                                                                                                               while(true)
                                                                                                               {
                                                                                                                  loop67:
                                                                                                                  while(true)
                                                                                                                  {
                                                                                                                     loop68:
                                                                                                                     while(true)
                                                                                                                     {
                                                                                                                        loop69:
                                                                                                                        while(true)
                                                                                                                        {
                                                                                                                           §§push(_temp_35);
                                                                                                                           §§push(_temp_35);
                                                                                                                           if(!_loc20_)
                                                                                                                           {
                                                                                                                              loop70:
                                                                                                                              while(true)
                                                                                                                              {
                                                                                                                                 while(true)
                                                                                                                                 {
                                                                                                                                    if(§§pop())
                                                                                                                                    {
                                                                                                                                       if(!(_loc21_ || Boolean(_loc2_)))
                                                                                                                                       {
                                                                                                                                          break;
                                                                                                                                       }
                                                                                                                                       §§pop();
                                                                                                                                       if(_loc20_)
                                                                                                                                       {
                                                                                                                                          break loop70;
                                                                                                                                       }
                                                                                                                                       §§push(this.m_limitState);
                                                                                                                                       if(_loc20_ && Boolean(this))
                                                                                                                                       {
                                                                                                                                          break loop34;
                                                                                                                                       }
                                                                                                                                       §§push(§§pop() != e_equalLimits);
                                                                                                                                       if(!_loc21_)
                                                                                                                                       {
                                                                                                                                          break loop64;
                                                                                                                                       }
                                                                                                                                    }
                                                                                                                                    if(§§pop())
                                                                                                                                    {
                                                                                                                                       §§push(this.m_motorJacobian);
                                                                                                                                       if(_loc20_)
                                                                                                                                       {
                                                                                                                                          break loop63;
                                                                                                                                       }
                                                                                                                                       §§push(_loc2_.m_linearVelocity);
                                                                                                                                       if(!(_loc21_ || Boolean(_loc2_)))
                                                                                                                                       {
                                                                                                                                          break loop62;
                                                                                                                                       }
                                                                                                                                       §§push(_loc2_.m_angularVelocity);
                                                                                                                                       if(_loc20_)
                                                                                                                                       {
                                                                                                                                          break loop61;
                                                                                                                                       }
                                                                                                                                       §§push(_loc3_.m_linearVelocity);
                                                                                                                                       if(!_loc21_)
                                                                                                                                       {
                                                                                                                                          break loop60;
                                                                                                                                       }
                                                                                                                                       §§push(_loc3_.m_angularVelocity);
                                                                                                                                       if(_loc20_ && Boolean(param1))
                                                                                                                                       {
                                                                                                                                          break loop59;
                                                                                                                                       }
                                                                                                                                       §§push(§§pop().Compute(§§pop(),§§pop(),§§pop(),§§pop()));
                                                                                                                                       if(_loc21_ || Boolean(_loc2_))
                                                                                                                                       {
                                                                                                                                          §§push(§§pop() - this.m_motorSpeed);
                                                                                                                                          if(_loc20_)
                                                                                                                                          {
                                                                                                                                             break loop58;
                                                                                                                                          }
                                                                                                                                          _loc15_ = §§pop();
                                                                                                                                          if(_loc20_ && Boolean(_loc2_))
                                                                                                                                          {
                                                                                                                                             break loop35;
                                                                                                                                          }
                                                                                                                                          §§push(-param1.inv_dt);
                                                                                                                                          §§push(this.m_motorMass);
                                                                                                                                          if(!_loc21_)
                                                                                                                                          {
                                                                                                                                             break loop51;
                                                                                                                                          }
                                                                                                                                          §§push(§§pop() * §§pop());
                                                                                                                                          if(_loc20_)
                                                                                                                                          {
                                                                                                                                             break loop57;
                                                                                                                                          }
                                                                                                                                          §§push(_loc15_);
                                                                                                                                          if(_loc20_)
                                                                                                                                          {
                                                                                                                                             break loop56;
                                                                                                                                          }
                                                                                                                                          §§push(§§pop() * §§pop());
                                                                                                                                          if(!(_loc21_ || Boolean(param1)))
                                                                                                                                          {
                                                                                                                                             break loop55;
                                                                                                                                          }
                                                                                                                                       }
                                                                                                                                       §§push(Number(§§pop()));
                                                                                                                                       if(!_loc21_)
                                                                                                                                       {
                                                                                                                                          break loop52;
                                                                                                                                       }
                                                                                                                                       _loc16_ = §§pop();
                                                                                                                                       if(_loc20_ && Boolean(this))
                                                                                                                                       {
                                                                                                                                          break loop54;
                                                                                                                                       }
                                                                                                                                       _loc17_ = this.m_motorForce;
                                                                                                                                       if(!(_loc20_ && Boolean(_loc3_)))
                                                                                                                                       {
                                                                                                                                          while(true)
                                                                                                                                          {
                                                                                                                                             §§push(this);
                                                                                                                                             §§push(b2Math);
                                                                                                                                             §§push(this.m_motorForce);
                                                                                                                                             if(!_loc20_)
                                                                                                                                             {
                                                                                                                                                §§push(_loc16_);
                                                                                                                                                if(!(_loc21_ || Boolean(this)))
                                                                                                                                                {
                                                                                                                                                   break;
                                                                                                                                                }
                                                                                                                                                §§push(§§pop() + §§pop());
                                                                                                                                             }
                                                                                                                                             §§push(this.m_maxMotorForce);
                                                                                                                                             if(!(_loc20_ && Boolean(_loc2_)))
                                                                                                                                             {
                                                                                                                                                break;
                                                                                                                                             }
                                                                                                                                             addr04f5:
                                                                                                                                             §§pop().m_motorForce = §§pop().b2Clamp(§§pop(),§§pop(),this.m_maxMotorForce);
                                                                                                                                             §§push(this.m_motorForce);
                                                                                                                                             if(!(_loc20_ && Boolean(this)))
                                                                                                                                             {
                                                                                                                                                §§push(§§pop() - _loc17_);
                                                                                                                                                if(!_loc20_)
                                                                                                                                                {
                                                                                                                                                   _loc16_ = §§pop();
                                                                                                                                                   break loop70;
                                                                                                                                                }
                                                                                                                                                break loop52;
                                                                                                                                             }
                                                                                                                                             break loop53;
                                                                                                                                          }
                                                                                                                                          §§goto(addr04f5);
                                                                                                                                       }
                                                                                                                                    }
                                                                                                                                    §§goto(addr0738);
                                                                                                                                 }
                                                                                                                                 var _temp_88:* = Boolean(§§pop());
                                                                                                                              }
                                                                                                                              §§push(param1.dt);
                                                                                                                              if(!_loc20_)
                                                                                                                              {
                                                                                                                                 §§push(_loc16_);
                                                                                                                                 if(!_loc21_)
                                                                                                                                 {
                                                                                                                                    break loop51;
                                                                                                                                 }
                                                                                                                                 §§push(§§pop() * §§pop());
                                                                                                                              }
                                                                                                                              _loc11_ = Number(§§pop());
                                                                                                                              §§push(_loc2_.m_linearVelocity);
                                                                                                                              §§push(_loc2_.m_linearVelocity);
                                                                                                                              if(!_loc20_)
                                                                                                                              {
                                                                                                                                 §§push(§§pop().x);
                                                                                                                                 §§push(_loc4_);
                                                                                                                                 if(_loc21_)
                                                                                                                                 {
                                                                                                                                    §§push(_loc11_);
                                                                                                                                    if(_loc21_ || Boolean(param1))
                                                                                                                                    {
                                                                                                                                       §§push(§§pop() * §§pop());
                                                                                                                                       if(_loc21_)
                                                                                                                                       {
                                                                                                                                          §§push(this.m_motorJacobian.linear1);
                                                                                                                                          if(!(_loc20_ && Boolean(_loc2_)))
                                                                                                                                          {
                                                                                                                                             §§push(§§pop() * §§pop().x);
                                                                                                                                             if(!_loc20_)
                                                                                                                                             {
                                                                                                                                                §§push(§§pop() + §§pop());
                                                                                                                                                if(_loc21_ || Boolean(_loc3_))
                                                                                                                                                {
                                                                                                                                                   §§pop().x = §§pop();
                                                                                                                                                   §§push(_loc2_.m_linearVelocity);
                                                                                                                                                   §§push(_loc2_.m_linearVelocity.y);
                                                                                                                                                   if(_loc21_)
                                                                                                                                                   {
                                                                                                                                                      §§push(_loc4_ * _loc11_);
                                                                                                                                                      if(_loc20_ && Boolean(_loc3_))
                                                                                                                                                      {
                                                                                                                                                         break loop45;
                                                                                                                                                      }
                                                                                                                                                      §§push(this.m_motorJacobian);
                                                                                                                                                      if(_loc20_)
                                                                                                                                                      {
                                                                                                                                                         break loop44;
                                                                                                                                                      }
                                                                                                                                                      §§push(§§pop().linear1);
                                                                                                                                                      if(!(_loc21_ || Boolean(_loc3_)))
                                                                                                                                                      {
                                                                                                                                                         break loop43;
                                                                                                                                                      }
                                                                                                                                                      §§push(§§pop().y);
                                                                                                                                                      if(!_loc21_)
                                                                                                                                                      {
                                                                                                                                                         break loop42;
                                                                                                                                                      }
                                                                                                                                                      §§push(§§pop() * §§pop());
                                                                                                                                                      if(_loc20_)
                                                                                                                                                      {
                                                                                                                                                         break loop41;
                                                                                                                                                      }
                                                                                                                                                      §§push(§§pop() + §§pop());
                                                                                                                                                      if(_loc20_)
                                                                                                                                                      {
                                                                                                                                                         break loop33;
                                                                                                                                                      }
                                                                                                                                                      §§pop().y = §§pop();
                                                                                                                                                      if(!_loc21_)
                                                                                                                                                      {
                                                                                                                                                         break loop32;
                                                                                                                                                      }
                                                                                                                                                      §§push(_loc2_);
                                                                                                                                                      §§push(_loc2_.m_angularVelocity);
                                                                                                                                                      if(!(_loc20_ && Boolean(_loc2_)))
                                                                                                                                                      {
                                                                                                                                                         loop72:
                                                                                                                                                         while(true)
                                                                                                                                                         {
                                                                                                                                                            while(true)
                                                                                                                                                            {
                                                                                                                                                               §§push(_loc6_);
                                                                                                                                                               if(!(_loc20_ && Boolean(_loc3_)))
                                                                                                                                                               {
                                                                                                                                                                  §§push(_loc11_);
                                                                                                                                                                  if(!(_loc21_ || Boolean(param1)))
                                                                                                                                                                  {
                                                                                                                                                                     break;
                                                                                                                                                                  }
                                                                                                                                                                  §§push(§§pop() * §§pop());
                                                                                                                                                                  if(_loc20_)
                                                                                                                                                                  {
                                                                                                                                                                     break loop72;
                                                                                                                                                                  }
                                                                                                                                                               }
                                                                                                                                                               §§push(this.m_motorJacobian.angular1);
                                                                                                                                                               break;
                                                                                                                                                            }
                                                                                                                                                            §§push(§§pop() * §§pop());
                                                                                                                                                            break;
                                                                                                                                                         }
                                                                                                                                                      }
                                                                                                                                                      §§pop().m_angularVelocity = §§pop();
                                                                                                                                                      §§push(_loc3_.m_linearVelocity);
                                                                                                                                                      if(!(_loc20_ && Boolean(this)))
                                                                                                                                                      {
                                                                                                                                                         §§push(_loc3_.m_linearVelocity.x);
                                                                                                                                                         §§push(_loc5_ * _loc11_);
                                                                                                                                                         §§push(this.m_motorJacobian.linear2);
                                                                                                                                                         if(!(_loc21_ || Boolean(param1)))
                                                                                                                                                         {
                                                                                                                                                            break loop27;
                                                                                                                                                         }
                                                                                                                                                         while(true)
                                                                                                                                                         {
                                                                                                                                                            §§push(§§pop().x);
                                                                                                                                                            if(_loc21_ || Boolean(param1))
                                                                                                                                                            {
                                                                                                                                                               §§push(§§pop() * §§pop());
                                                                                                                                                               if(_loc20_)
                                                                                                                                                               {
                                                                                                                                                                  break loop19;
                                                                                                                                                               }
                                                                                                                                                               §§push(§§pop() + §§pop());
                                                                                                                                                               if(!(_loc21_ || Boolean(param1)))
                                                                                                                                                               {
                                                                                                                                                                  break;
                                                                                                                                                               }
                                                                                                                                                               §§pop().x = §§pop();
                                                                                                                                                               if(!_loc21_)
                                                                                                                                                               {
                                                                                                                                                                  break loop69;
                                                                                                                                                               }
                                                                                                                                                               §§push(_loc3_.m_linearVelocity);
                                                                                                                                                               if(!(_loc21_ || Boolean(_loc3_)))
                                                                                                                                                               {
                                                                                                                                                                  break loop68;
                                                                                                                                                               }
                                                                                                                                                               §§push(_loc3_.m_linearVelocity);
                                                                                                                                                               if(_loc20_ && Boolean(this))
                                                                                                                                                               {
                                                                                                                                                                  break loop67;
                                                                                                                                                               }
                                                                                                                                                               §§push(§§pop().y);
                                                                                                                                                               if(_loc20_)
                                                                                                                                                               {
                                                                                                                                                                  break loop66;
                                                                                                                                                               }
                                                                                                                                                               §§push(_loc5_);
                                                                                                                                                               §§push(_loc11_);
                                                                                                                                                               if(!_loc21_)
                                                                                                                                                               {
                                                                                                                                                                  break loop65;
                                                                                                                                                               }
                                                                                                                                                               §§push(§§pop() * §§pop());
                                                                                                                                                               §§push(this.m_motorJacobian.linear2);
                                                                                                                                                               if(_loc20_)
                                                                                                                                                               {
                                                                                                                                                                  break loop27;
                                                                                                                                                               }
                                                                                                                                                               §§push(§§pop().y);
                                                                                                                                                            }
                                                                                                                                                            §§push(§§pop() + §§pop() * §§pop());
                                                                                                                                                            if(_loc21_ || Boolean(this))
                                                                                                                                                            {
                                                                                                                                                               break;
                                                                                                                                                            }
                                                                                                                                                            continue loop24;
                                                                                                                                                         }
                                                                                                                                                      }
                                                                                                                                                      else
                                                                                                                                                      {
                                                                                                                                                         §§goto(addr0911);
                                                                                                                                                      }
                                                                                                                                                   }
                                                                                                                                                   §§pop().y = §§pop();
                                                                                                                                                   §§push(_loc3_);
                                                                                                                                                   §§push(_loc3_.m_angularVelocity);
                                                                                                                                                   if(_loc21_ || Boolean(this))
                                                                                                                                                   {
                                                                                                                                                      §§push(_loc7_);
                                                                                                                                                      if(!(_loc20_ && Boolean(this)))
                                                                                                                                                      {
                                                                                                                                                         while(true)
                                                                                                                                                         {
                                                                                                                                                            §§push(_loc11_);
                                                                                                                                                            if(!(_loc20_ && Boolean(param1)))
                                                                                                                                                            {
                                                                                                                                                               §§push(§§pop() * §§pop());
                                                                                                                                                               if(!(_loc21_ || Boolean(_loc3_)))
                                                                                                                                                               {
                                                                                                                                                                  break;
                                                                                                                                                               }
                                                                                                                                                               §§push(this.m_motorJacobian.angular2);
                                                                                                                                                            }
                                                                                                                                                            §§push(§§pop() * §§pop());
                                                                                                                                                            break;
                                                                                                                                                         }
                                                                                                                                                      }
                                                                                                                                                      §§push(§§pop() + §§pop());
                                                                                                                                                   }
                                                                                                                                                   §§pop().m_angularVelocity = §§pop();
                                                                                                                                                   addr0738:
                                                                                                                                                   §§push(this.m_enableLimit);
                                                                                                                                                   break loop71;
                                                                                                                                                }
                                                                                                                                                break loop46;
                                                                                                                                             }
                                                                                                                                             break loop47;
                                                                                                                                          }
                                                                                                                                          break loop48;
                                                                                                                                       }
                                                                                                                                       break loop41;
                                                                                                                                    }
                                                                                                                                    break loop49;
                                                                                                                                 }
                                                                                                                                 break loop50;
                                                                                                                              }
                                                                                                                              §§goto(addr091a);
                                                                                                                           }
                                                                                                                           if(§§pop())
                                                                                                                           {
                                                                                                                              if(!_loc20_)
                                                                                                                              {
                                                                                                                                 break loop64;
                                                                                                                              }
                                                                                                                           }
                                                                                                                           §§goto(addr0758);
                                                                                                                        }
                                                                                                                        §§goto(addr08b2);
                                                                                                                     }
                                                                                                                     §§goto(addr09dd);
                                                                                                                  }
                                                                                                                  §§goto(addr09e0);
                                                                                                               }
                                                                                                               §§goto(addr0992);
                                                                                                            }
                                                                                                            §§goto(addr08f0);
                                                                                                         }
                                                                                                         §§pop();
                                                                                                         §§push(this.m_limitState);
                                                                                                         if(!_loc20_)
                                                                                                         {
                                                                                                            addr0758:
                                                                                                            if(§§pop() != e_inactiveLimit)
                                                                                                            {
                                                                                                               §§push(this.m_motorJacobian);
                                                                                                               break;
                                                                                                            }
                                                                                                            break loop28;
                                                                                                         }
                                                                                                         §§goto(addr07b7);
                                                                                                      }
                                                                                                      §§push(_loc2_.m_linearVelocity);
                                                                                                      break;
                                                                                                   }
                                                                                                   §§push(_loc2_.m_angularVelocity);
                                                                                                   break;
                                                                                                }
                                                                                                §§push(_loc3_.m_linearVelocity);
                                                                                                break;
                                                                                             }
                                                                                             §§push(_loc3_.m_angularVelocity);
                                                                                             break;
                                                                                          }
                                                                                          §§push(§§pop().Compute(§§pop(),§§pop(),§§pop(),§§pop()));
                                                                                          break loop53;
                                                                                       }
                                                                                       §§goto(addr0786);
                                                                                    }
                                                                                    §§goto(addr0791);
                                                                                 }
                                                                                 §§goto(addr0899);
                                                                              }
                                                                              §§goto(addr084e);
                                                                           }
                                                                           §§goto(addr098a);
                                                                        }
                                                                        _loc18_ = §§pop();
                                                                        §§push(param1.inv_dt);
                                                                        if(!(_loc20_ && Boolean(this)))
                                                                        {
                                                                           addr0786:
                                                                           §§push(-§§pop());
                                                                           §§push(this.m_motorMass);
                                                                           if(!_loc20_)
                                                                           {
                                                                              break loop51;
                                                                           }
                                                                           §§goto(addr0899);
                                                                        }
                                                                        §§goto(addr0897);
                                                                     }
                                                                     §§goto(addr083f);
                                                                  }
                                                                  addr0791:
                                                                  §§push(§§pop() * §§pop());
                                                                  §§push(_loc18_);
                                                                  if(_loc21_ || Boolean(param1))
                                                                  {
                                                                     _loc19_ = §§pop() * §§pop();
                                                                     break loop32;
                                                                  }
                                                                  §§goto(addr0838);
                                                               }
                                                               §§goto(addr09a5);
                                                            }
                                                            §§goto(addr094c);
                                                         }
                                                         §§goto(addr08e8);
                                                      }
                                                      §§goto(addr092f);
                                                   }
                                                   §§goto(addr091c);
                                                }
                                                §§goto(addr08cd);
                                             }
                                             §§goto(addr09a9);
                                          }
                                          §§goto(addr093c);
                                       }
                                       §§goto(addr09a4);
                                    }
                                    §§goto(addr0994);
                                 }
                                 §§goto(addr0a06);
                              }
                              loop34:
                              while(true)
                              {
                                 loop35:
                                 while(true)
                                 {
                                    loop37:
                                    while(true)
                                    {
                                       §§push(this.m_limitState);
                                       if(_loc21_ || Boolean(_loc3_))
                                       {
                                          addr07b7:
                                          if(§§pop() == e_equalLimits)
                                          {
                                             §§push(this);
                                             §§push(this.m_limitForce);
                                             if(!_loc20_)
                                             {
                                                §§push(§§pop() + _loc19_);
                                             }
                                             §§pop().m_limitForce = §§pop();
                                             if(_loc21_)
                                             {
                                                break loop35;
                                             }
                                             §§goto(addr08b2);
                                          }
                                          else
                                          {
                                             §§push(this.m_limitState);
                                             if(_loc20_)
                                             {
                                                break loop34;
                                             }
                                          }
                                       }
                                       if(§§pop() != e_atLowerLimit)
                                       {
                                          §§push(this.m_limitState);
                                          break loop34;
                                       }
                                       while(true)
                                       {
                                          §§push(this.m_limitForce);
                                          if(_loc21_)
                                          {
                                             _loc8_ = §§pop();
                                             while(true)
                                             {
                                                §§push(this);
                                                §§push(b2Math);
                                                §§push(this.m_limitForce);
                                                if(_loc21_)
                                                {
                                                   §§push(_loc19_);
                                                   if(!(_loc21_ || Boolean(_loc2_)))
                                                   {
                                                      break;
                                                   }
                                                   §§push(§§pop() + §§pop());
                                                }
                                                §§push(0);
                                                break;
                                             }
                                             §§pop().m_limitForce = §§pop().b2Max(§§pop(),§§pop());
                                             §§push(this.m_limitForce);
                                             if(!_loc20_)
                                             {
                                                §§push(_loc8_);
                                                if(_loc20_ && Boolean(_loc3_))
                                                {
                                                   break;
                                                }
                                                §§push(§§pop() - §§pop());
                                                if(!_loc20_)
                                                {
                                                   addr083f:
                                                   §§push(Number(§§pop()));
                                                   if(_loc21_ || Boolean(_loc2_))
                                                   {
                                                      addr084e:
                                                      _loc19_ = §§pop();
                                                      if(!_loc20_)
                                                      {
                                                         break loop35;
                                                      }
                                                      break loop37;
                                                   }
                                                }
                                             }
                                          }
                                          else
                                          {
                                             §§goto(addr0869);
                                          }
                                          §§goto(addr086a);
                                       }
                                       §§goto(addr0899);
                                    }
                                    §§goto(addr0950);
                                 }
                                 §§push(param1.dt);
                                 if(_loc21_)
                                 {
                                    §§push(§§pop() * _loc19_);
                                 }
                                 _loc11_ = §§pop();
                                 if(_loc20_)
                                 {
                                    break loop20;
                                 }
                                 addr08b2:
                                 §§push(_loc2_.m_linearVelocity);
                                 §§push(_loc2_.m_linearVelocity.x);
                                 if(!(_loc21_ || Boolean(param1)))
                                 {
                                    break loop29;
                                 }
                                 addr08cd:
                                 §§push(_loc4_ * _loc11_);
                                 §§push(this.m_motorJacobian);
                                 if(_loc20_ && Boolean(this))
                                 {
                                    break loop30;
                                 }
                                 §§push(§§pop().linear1);
                                 if(_loc21_)
                                 {
                                    addr08e8:
                                    while(true)
                                    {
                                       §§push(§§pop().x);
                                       if(_loc21_)
                                       {
                                          addr08f0:
                                          §§push(§§pop() * §§pop());
                                          if(_loc21_)
                                          {
                                             break loop19;
                                          }
                                          §§goto(addr09a5);
                                       }
                                       §§goto(addr09a4);
                                    }
                                    §§goto(addr0a04);
                                 }
                                 §§goto(addr093c);
                              }
                              if(§§pop() == e_atUpperLimit)
                              {
                                 addr086a:
                                 _loc8_ = this.m_limitForce;
                                 addr0869:
                                 while(true)
                                 {
                                    §§push(this);
                                    §§push(b2Math);
                                    §§push(this.m_limitForce);
                                    if(_loc21_)
                                    {
                                       §§push(_loc19_);
                                       if(_loc20_ && Boolean(this))
                                       {
                                          break;
                                       }
                                       §§push(§§pop() + §§pop());
                                    }
                                    §§push(0);
                                    break;
                                 }
                                 §§pop().m_limitForce = §§pop().b2Min(§§pop(),§§pop());
                                 addr0899:
                                 _loc19_ = this.m_limitForce - _loc8_;
                                 addr0897:
                              }
                              break loop35;
                           }
                           §§goto(addr0990);
                        }
                        §§goto(addr0939);
                     }
                     §§goto(addr09ca);
                  }
                  §§goto(addr0a67);
               }
               §§goto(addr0a02);
            }
            §§push(§§pop() + §§pop());
            if(!(_loc20_ && Boolean(_loc3_)))
            {
               continue loop24;
            }
            §§goto(addr091c);
         }
         §§pop().x = §§pop();
         loop20:
         while(true)
         {
            loop21:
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
                        if(!_loc20_)
                        {
                           addr0911:
                           §§push(_loc2_.m_linearVelocity);
                           §§push(_loc2_.m_linearVelocity);
                           if(!_loc21_)
                           {
                              break;
                           }
                           §§push(§§pop().y);
                           §§push(_loc4_);
                           if(!(_loc21_ || Boolean(param1)))
                           {
                              break loop24;
                           }
                           §§push(§§pop() * _loc11_);
                           §§push(this.m_motorJacobian);
                           if(_loc20_)
                           {
                              break loop23;
                           }
                           §§push(§§pop().linear1.y);
                           if(!(_loc21_ || Boolean(_loc3_)))
                           {
                              break loop21;
                           }
                           §§pop().y = §§pop() + §§pop() * §§pop();
                           §§push(_loc2_);
                           §§push(_loc2_.m_angularVelocity);
                           if(_loc21_)
                           {
                              §§push(_loc6_);
                              if(_loc21_)
                              {
                                 while(true)
                                 {
                                    §§push(_loc11_);
                                    if(!_loc20_)
                                    {
                                       §§push(§§pop() * §§pop());
                                       if(_loc20_ && Boolean(param1))
                                       {
                                          break;
                                       }
                                       §§push(this.m_motorJacobian.angular1);
                                    }
                                    §§push(§§pop() * §§pop());
                                    break;
                                 }
                              }
                              §§push(§§pop() + §§pop());
                           }
                           §§pop().m_angularVelocity = §§pop();
                           if(_loc20_)
                           {
                              break loop20;
                           }
                        }
                        addr098a:
                        §§push(_loc3_.m_linearVelocity);
                        §§push(_loc3_.m_linearVelocity);
                        break;
                     }
                     addr0990:
                     addr0994:
                     addr0992:
                     §§push(§§pop().x);
                     §§push(_loc5_);
                     §§push(_loc11_);
                     if(!(_loc20_ && Boolean(param1)))
                     {
                        addr09a5:
                        addr09a4:
                        addr09a9:
                        §§push(§§pop() * §§pop());
                        §§push(this.m_motorJacobian.linear2);
                        if(!_loc20_)
                        {
                           §§push(§§pop().x);
                           if(_loc20_)
                           {
                              break loop21;
                           }
                           §§push(§§pop() * §§pop());
                           if(_loc20_ && Boolean(this))
                           {
                              break;
                           }
                           addr09ca:
                           §§pop().x = §§pop() + §§pop();
                           if(_loc21_ || Boolean(this))
                           {
                              addr09e0:
                              addr09dd:
                              §§push(_loc3_.m_linearVelocity);
                              §§push(_loc3_.m_linearVelocity.y);
                              §§push(_loc5_);
                              break;
                           }
                           §§goto(addr0a67);
                        }
                        §§goto(addr0a02);
                     }
                     §§goto(addr0a04);
                  }
                  §§push(_loc11_);
                  if(!(_loc20_ && Boolean(_loc2_)))
                  {
                     break loop21;
                  }
                  §§goto(addr0a04);
               }
               addr0a04:
               addr0a02:
               §§goto(addr0a05);
            }
            addr0a05:
            addr0a06:
            §§push(§§pop() * §§pop());
            if(!_loc20_)
            {
               §§push(this.m_motorJacobian);
               break loop23;
            }
            §§pop().y = §§pop() + §§pop();
            if(!(_loc20_ && Boolean(this)))
            {
               break;
            }
            §§goto(addr0a67);
         }
         §§push(_loc3_);
         §§push(_loc3_.m_angularVelocity);
         if(_loc21_)
         {
            §§push(_loc7_);
            if(!(_loc20_ && Boolean(param1)))
            {
               while(true)
               {
                  §§push(_loc11_);
                  if(!(_loc20_ && Boolean(this)))
                  {
                     §§push(§§pop() * §§pop());
                     if(_loc20_ && Boolean(_loc2_))
                     {
                        break;
                     }
                     §§push(this.m_motorJacobian.angular2);
                  }
                  §§push(§§pop() * §§pop());
                  break;
               }
            }
            §§push(§§pop() + §§pop());
         }
         §§pop().m_angularVelocity = §§pop();
         addr0a67:
      }
      
      override public function SolvePositionConstraints() : Boolean
      {
         var _temp_1:* = true;
         var _loc33_:Boolean = false;
         var _loc34_:Boolean = _temp_1;
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc9_:b2Mat22 = null;
         var _loc10_:* = NaN;
         var _loc29_:Number = NaN;
         var _loc30_:Number = NaN;
         var _loc31_:Number = NaN;
         var _loc32_:Number = NaN;
         var _loc3_:b2Body = m_body1;
         var _loc4_:b2Body = m_body2;
         §§push(_loc3_.m_invMass);
         if(_loc34_)
         {
            §§push(Number(§§pop()));
         }
         var _loc5_:* = §§pop();
         §§push(_loc4_.m_invMass);
         if(!_loc33_)
         {
            §§push(Number(§§pop()));
         }
         var _loc6_:* = §§pop();
         §§push(_loc3_.m_invI);
         if(!(_loc33_ && Boolean(_loc3_)))
         {
            §§push(Number(§§pop()));
         }
         var _loc7_:* = §§pop();
         §§push(_loc4_.m_invI);
         if(!(_loc33_ && Boolean(_loc3_)))
         {
            §§push(Number(§§pop()));
         }
         var _loc8_:* = §§pop();
         _loc9_ = _loc3_.m_xf.R;
         §§push(this.m_localAnchor1.x);
         if(_loc34_ || Boolean(_loc2_))
         {
            §§push(§§pop() - _loc3_.m_sweep.localCenter.x);
            if(!_loc33_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc11_:* = §§pop();
         §§push(this.m_localAnchor1.y);
         if(_loc34_)
         {
            §§push(§§pop() - _loc3_.m_sweep.localCenter.y);
            if(_loc34_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc12_:* = §§pop();
         if(_loc34_)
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
                                 §§push(_loc9_.col1);
                                 if(_loc34_)
                                 {
                                    §§push(§§pop().x);
                                    if(_loc34_ || Boolean(this))
                                    {
                                       §§push(_loc11_);
                                       if(_loc33_ && Boolean(_loc2_))
                                       {
                                          break loop5;
                                       }
                                       §§push(§§pop() * §§pop());
                                       if(_loc34_)
                                       {
                                          §§push(_loc9_.col2);
                                          if(_loc33_)
                                          {
                                             break;
                                          }
                                          §§push(§§pop().x);
                                          if(_loc33_)
                                          {
                                             break loop5;
                                          }
                                          §§push(_loc12_);
                                          if(_loc33_)
                                          {
                                             break loop4;
                                          }
                                          §§push(§§pop() * §§pop());
                                          if(_loc33_)
                                          {
                                             break loop3;
                                          }
                                          §§push(§§pop() + §§pop());
                                          if(!(_loc34_ || Boolean(_loc1_)))
                                          {
                                             break loop2;
                                          }
                                       }
                                    }
                                    §§push(Number(§§pop()));
                                    if(!_loc34_)
                                    {
                                       break loop1;
                                    }
                                    _loc10_ = §§pop();
                                    if(_loc33_ && Boolean(_loc1_))
                                    {
                                       break loop0;
                                    }
                                    §§push(_loc9_.col1);
                                 }
                                 §§push(§§pop().y);
                                 §§push(_loc11_);
                                 if(!_loc33_)
                                 {
                                    break loop3;
                                 }
                                 break loop5;
                              }
                              §§goto(addr0164);
                           }
                           §§goto(addr0177);
                        }
                        §§push(§§pop() * §§pop());
                        break loop5;
                     }
                     §§push(§§pop() * §§pop());
                     if(_loc34_ || Boolean(_loc1_))
                     {
                        addr0177:
                        addr0164:
                        §§push(_loc9_.col2.y);
                        if(_loc34_ || Boolean(_loc2_))
                        {
                           §§push(_loc12_);
                           break loop4;
                        }
                        §§push(§§pop() + §§pop());
                        if(_loc34_)
                        {
                           break;
                        }
                        break loop1;
                     }
                     break;
                  }
                  §§push(Number(§§pop()));
                  if(_loc34_)
                  {
                     break;
                  }
                  §§goto(addr0198);
               }
               _loc12_ = §§pop();
               if(!(_loc33_ && Boolean(_loc3_)))
               {
                  break;
               }
            }
            addr0198:
            _loc11_ = Number(_loc10_);
         }
         _loc9_ = _loc4_.m_xf.R;
         while(true)
         {
            §§push(this.m_localAnchor2.x);
            if(_loc34_ || Boolean(_loc3_))
            {
               §§push(§§pop() - _loc4_.m_sweep.localCenter.x);
               if(!_loc34_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc13_:* = §§pop();
         §§push(this.m_localAnchor2.y);
         if(_loc34_ || Boolean(this))
         {
            §§push(§§pop() - _loc4_.m_sweep.localCenter.y);
            if(!(_loc33_ && Boolean(_loc3_)))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc14_:* = §§pop();
         loop8:
         while(true)
         {
            loop9:
            while(true)
            {
               loop10:
               while(true)
               {
                  loop66:
                  while(true)
                  {
                     loop67:
                     while(true)
                     {
                        if(_loc34_ || Boolean(_loc2_))
                        {
                           loop68:
                           while(true)
                           {
                              loop69:
                              while(true)
                              {
                                 loop70:
                                 while(true)
                                 {
                                    loop71:
                                    while(true)
                                    {
                                       while(true)
                                       {
                                          §§push(_loc9_.col1);
                                          if(!(_loc33_ && Boolean(_loc2_)))
                                          {
                                             §§push(§§pop().x);
                                             §§push(_loc13_);
                                             if(!_loc34_)
                                             {
                                                break loop71;
                                             }
                                             §§push(§§pop() * §§pop());
                                             if(_loc33_)
                                             {
                                                break loop10;
                                             }
                                             §§push(_loc9_.col2);
                                             if(_loc33_ && Boolean(_loc3_))
                                             {
                                                break;
                                             }
                                             §§push(§§pop().x);
                                             if(!_loc34_)
                                             {
                                                break loop71;
                                             }
                                             §§push(_loc14_);
                                             if(!_loc34_)
                                             {
                                                break loop70;
                                             }
                                             §§push(§§pop() * §§pop());
                                             if(_loc33_ && Boolean(_loc1_))
                                             {
                                                break loop69;
                                             }
                                             §§push(§§pop() + §§pop());
                                             if(_loc33_ && Boolean(_loc3_))
                                             {
                                                break loop9;
                                             }
                                             _loc10_ = §§pop();
                                             if(_loc33_)
                                             {
                                                break loop68;
                                             }
                                             §§push(_loc9_.col1);
                                          }
                                          §§push(§§pop().y);
                                          if(_loc33_ && Boolean(_loc1_))
                                          {
                                             break loop10;
                                          }
                                          §§push(_loc13_);
                                          if(!_loc33_)
                                          {
                                             break loop71;
                                          }
                                          §§goto(addr029c);
                                       }
                                       §§push(§§pop().y);
                                       break loop69;
                                    }
                                    §§push(§§pop() * §§pop());
                                    §§push(_loc9_.col2);
                                    break loop72;
                                 }
                                 §§push(§§pop() * §§pop());
                                 if(!_loc33_)
                                 {
                                    addr029c:
                                    §§push(§§pop() + §§pop());
                                    if(_loc34_ || Boolean(_loc3_))
                                    {
                                       _loc14_ = Number(§§pop());
                                       if(!(_loc33_ && Boolean(this)))
                                       {
                                          break loop68;
                                       }
                                       break loop8;
                                    }
                                    break loop66;
                                 }
                                 break loop67;
                              }
                              §§push(_loc14_);
                              break loop70;
                           }
                        }
                        break loop68;
                     }
                     §§goto(addr02de);
                  }
                  _loc13_ = §§pop();
                  break loop8;
               }
               §§goto(addr02df);
            }
            var _loc15_:* = §§pop();
            §§push(_loc3_.m_sweep.c.y);
            if(!_loc33_)
            {
               §§push(§§pop() + _loc12_);
               if(!(_loc33_ && Boolean(_loc3_)))
               {
                  §§push(Number(§§pop()));
               }
            }
            var _loc16_:* = §§pop();
            §§push(_loc4_.m_sweep.c.x);
            if(_loc34_)
            {
               §§push(§§pop() + _loc13_);
               if(!_loc33_)
               {
                  §§push(Number(§§pop()));
               }
            }
            var _loc17_:* = §§pop();
            §§push(_loc4_.m_sweep.c.y);
            if(!(_loc33_ && Boolean(_loc1_)))
            {
               §§push(§§pop() + _loc14_);
               if(!(_loc33_ && Boolean(_loc3_)))
               {
                  §§push(Number(§§pop()));
               }
            }
            var _loc18_:* = §§pop();
            while(true)
            {
               §§push(_loc17_);
               if(!_loc33_)
               {
                  §§push(§§pop() - _loc15_);
                  if(_loc33_ && Boolean(_loc2_))
                  {
                     break;
                  }
               }
               §§push(Number(§§pop()));
               break;
            }
            var _loc19_:* = §§pop();
            while(true)
            {
               §§push(_loc18_);
               if(_loc34_)
               {
                  §§push(§§pop() - _loc16_);
                  if(_loc33_)
                  {
                     break;
                  }
               }
               §§push(Number(§§pop()));
               break;
            }
            var _loc20_:* = §§pop();
            loop13:
            while(true)
            {
               _loc9_ = _loc3_.m_xf.R;
               §§push(_loc9_.col1.x);
               if(_loc34_ || Boolean(_loc1_))
               {
                  while(true)
                  {
                     §§push(this.m_localYAxis1.x);
                     if(_loc34_ || Boolean(_loc3_))
                     {
                        §§push(§§pop() * §§pop());
                        if(!_loc34_)
                        {
                           break;
                        }
                        §§push(_loc9_.col2.x);
                        if(!(_loc33_ && Boolean(this)))
                        {
                           §§push(§§pop() * this.m_localYAxis1.y);
                        }
                     }
                     §§push(§§pop() + §§pop());
                     if(!(_loc33_ && Boolean(_loc2_)))
                     {
                        break;
                     }
                     break loop13;
                  }
               }
               §§push(Number(§§pop()));
               break;
            }
            var _loc21_:* = §§pop();
            loop15:
            while(true)
            {
               while(true)
               {
                  §§push(_loc9_.col1.y);
                  if(!(_loc33_ && Boolean(_loc3_)))
                  {
                     §§push(this.m_localYAxis1.x);
                     if(!_loc34_)
                     {
                        break;
                     }
                     §§push(§§pop() * §§pop());
                     if(!(_loc34_ || Boolean(_loc1_)))
                     {
                        break loop15;
                     }
                  }
                  §§push(_loc9_.col2.y);
                  if(!(_loc33_ && Boolean(_loc2_)))
                  {
                     break;
                  }
                  addr0425:
                  §§push(§§pop() + §§pop());
                  if(!(_loc33_ && Boolean(_loc2_)))
                  {
                     break loop15;
                  }
                  §§goto(addr0435);
               }
               §§goto(addr0425);
            }
            addr0435:
            var _loc22_:Number = §§pop();
            §§push(_loc21_);
            if(_loc34_)
            {
               while(true)
               {
                  §§push(_loc19_);
                  if(!(_loc33_ && Boolean(_loc1_)))
                  {
                     §§push(§§pop() * §§pop());
                     if(!_loc34_)
                     {
                        break;
                     }
                     §§push(_loc22_);
                     if(_loc34_ || Boolean(_loc1_))
                     {
                        §§push(§§pop() * _loc20_);
                     }
                  }
                  §§push(§§pop() + §§pop());
                  if(_loc34_ || Boolean(_loc3_))
                  {
                     §§push(Number(§§pop()));
                  }
                  break;
               }
            }
            var _loc23_:* = §§pop();
            while(true)
            {
               if(!(_loc33_ && Boolean(this)))
               {
                  §§push(b2Math);
                  §§push(_loc23_);
                  §§push(b2Settings.b2_maxLinearCorrection);
                  if(!(_loc33_ && Boolean(_loc2_)))
                  {
                     §§push(-§§pop());
                  }
                  §§push(§§pop().b2Clamp(§§pop(),§§pop(),b2Settings.b2_maxLinearCorrection));
                  if(_loc34_)
                  {
                     §§push(Number(§§pop()));
                     if(!_loc34_)
                     {
                        break;
                     }
                  }
                  _loc23_ = §§pop();
               }
               §§push(this.m_linearMass);
               if(!(_loc33_ && Boolean(_loc3_)))
               {
                  break;
               }
               addr04d2:
               addr04dc:
               §§push(§§pop() * _loc23_);
               if(!_loc33_)
               {
                  §§push(Number(§§pop()));
               }
               var _loc24_:* = §§pop();
               loop19:
               while(true)
               {
                  loop20:
                  while(true)
                  {
                     loop46:
                     while(true)
                     {
                        loop51:
                        while(true)
                        {
                           loop52:
                           while(true)
                           {
                              loop53:
                              while(true)
                              {
                                 loop54:
                                 while(true)
                                 {
                                    loop55:
                                    while(true)
                                    {
                                       loop56:
                                       while(true)
                                       {
                                          loop57:
                                          while(true)
                                          {
                                             loop58:
                                             while(true)
                                             {
                                                loop59:
                                                while(true)
                                                {
                                                   §§push(_loc3_.m_sweep);
                                                   if(!(_loc33_ && Boolean(_loc1_)))
                                                   {
                                                      §§push(§§pop().c);
                                                      if(!(_loc34_ || Boolean(_loc1_)))
                                                      {
                                                         break;
                                                      }
                                                      §§push(_loc3_.m_sweep);
                                                      if(_loc33_ && Boolean(_loc3_))
                                                      {
                                                         break loop52;
                                                      }
                                                      §§push(§§pop().c);
                                                      if(_loc33_)
                                                      {
                                                         break loop51;
                                                      }
                                                      §§push(§§pop().x);
                                                      §§push(_loc5_);
                                                      §§push(_loc24_);
                                                      if(_loc34_ || Boolean(_loc2_))
                                                      {
                                                         §§push(§§pop() * §§pop());
                                                         §§push(this.m_linearJacobian);
                                                         if(!(_loc34_ || Boolean(_loc2_)))
                                                         {
                                                            break loop58;
                                                         }
                                                         while(true)
                                                         {
                                                            §§push(§§pop().linear1);
                                                            if(!(_loc33_ && Boolean(this)))
                                                            {
                                                               §§push(§§pop() * §§pop().x);
                                                               if(!_loc33_)
                                                               {
                                                                  §§push(§§pop() + §§pop());
                                                                  if(_loc33_)
                                                                  {
                                                                     break loop56;
                                                                  }
                                                                  §§pop().x = §§pop();
                                                                  if(!(_loc34_ || Boolean(this)))
                                                                  {
                                                                     break loop55;
                                                                  }
                                                                  §§push(_loc3_.m_sweep);
                                                                  if(_loc33_ && Boolean(_loc3_))
                                                                  {
                                                                     break loop54;
                                                                  }
                                                                  §§push(§§pop().c);
                                                                  if(!(_loc34_ || Boolean(_loc2_)))
                                                                  {
                                                                     break loop53;
                                                                  }
                                                                  §§push(_loc3_.m_sweep);
                                                                  if(!_loc34_)
                                                                  {
                                                                     break loop52;
                                                                  }
                                                                  §§push(§§pop().c);
                                                                  if(_loc33_)
                                                                  {
                                                                     break loop51;
                                                                  }
                                                                  §§push(§§pop().y);
                                                                  if(_loc33_)
                                                                  {
                                                                     break loop46;
                                                                  }
                                                                  §§push(_loc5_);
                                                                  §§push(_loc24_);
                                                                  if(_loc33_)
                                                                  {
                                                                     break;
                                                                  }
                                                                  §§push(§§pop() * §§pop());
                                                                  if(_loc34_)
                                                                  {
                                                                     §§push(this.m_linearJacobian);
                                                                     if(!_loc33_)
                                                                     {
                                                                        addr05c8:
                                                                        §§push(§§pop().linear1.y);
                                                                        break;
                                                                     }
                                                                     break loop58;
                                                                  }
                                                               }
                                                               §§goto(addr069a);
                                                            }
                                                            §§goto(addr05c8);
                                                         }
                                                         §§push(§§pop() + §§pop() * §§pop());
                                                         if(!(_loc34_ || Boolean(_loc2_)))
                                                         {
                                                            break loop20;
                                                         }
                                                         §§pop().y = §§pop();
                                                         §§push(_loc3_.m_sweep);
                                                         if(!(_loc34_ || Boolean(_loc1_)))
                                                         {
                                                            break loop19;
                                                         }
                                                         addr05ed:
                                                         §§push(_loc3_.m_sweep);
                                                         if(!_loc33_)
                                                         {
                                                            §§push(§§pop().a);
                                                            if(_loc34_)
                                                            {
                                                               loop61:
                                                               while(true)
                                                               {
                                                                  loop62:
                                                                  while(true)
                                                                  {
                                                                     loop63:
                                                                     while(true)
                                                                     {
                                                                        loop64:
                                                                        while(true)
                                                                        {
                                                                           while(true)
                                                                           {
                                                                              §§push(_loc7_);
                                                                              if(!_loc33_)
                                                                              {
                                                                                 §§push(_loc24_);
                                                                                 if(_loc33_)
                                                                                 {
                                                                                    break;
                                                                                 }
                                                                                 §§push(§§pop() * §§pop());
                                                                                 if(_loc33_)
                                                                                 {
                                                                                    break loop64;
                                                                                 }
                                                                                 §§push(this.m_linearJacobian);
                                                                                 if(_loc33_ && Boolean(_loc2_))
                                                                                 {
                                                                                    break loop63;
                                                                                 }
                                                                                 §§push(§§pop().angular1);
                                                                                 if(_loc33_ && Boolean(_loc2_))
                                                                                 {
                                                                                    break loop62;
                                                                                 }
                                                                                 §§push(§§pop() * §§pop());
                                                                                 if(_loc33_)
                                                                                 {
                                                                                    break loop61;
                                                                                 }
                                                                              }
                                                                              §§push(§§pop() + §§pop());
                                                                              if(_loc34_ || Boolean(this))
                                                                              {
                                                                                 §§pop().a = §§pop();
                                                                                 if(!_loc33_)
                                                                                 {
                                                                                    §§push(_loc4_.m_sweep);
                                                                                    if(!(_loc33_ && Boolean(_loc3_)))
                                                                                    {
                                                                                       §§push(§§pop().c);
                                                                                       if(!_loc33_)
                                                                                       {
                                                                                          break loop53;
                                                                                       }
                                                                                       break loop59;
                                                                                    }
                                                                                    break loop19;
                                                                                 }
                                                                                 break loop57;
                                                                              }
                                                                           }
                                                                           §§goto(addr0748);
                                                                        }
                                                                        §§goto(addr0741);
                                                                     }
                                                                     §§goto(addr0745);
                                                                  }
                                                                  §§goto(addr073a);
                                                               }
                                                               §§goto(addr0732);
                                                            }
                                                            §§goto(addr074a);
                                                         }
                                                         §§goto(addr0722);
                                                      }
                                                      §§goto(addr06c0);
                                                   }
                                                   §§goto(addr05ed);
                                                }
                                                §§goto(addr06ec);
                                             }
                                             §§goto(addr0711);
                                          }
                                          §§goto(addr06e0);
                                       }
                                       §§goto(addr06f4);
                                    }
                                    §§goto(addr071a);
                                 }
                                 §§goto(addr06ea);
                              }
                              §§push(_loc4_.m_sweep);
                              if(!_loc33_)
                              {
                                 break;
                              }
                              §§goto(addr06f0);
                           }
                           §§push(§§pop().c);
                           if(_loc34_)
                           {
                              break;
                           }
                           §§goto(addr06f2);
                        }
                        §§push(§§pop().x);
                        if(!_loc33_)
                        {
                           break loop20;
                        }
                        break;
                     }
                     §§pop().y = §§pop();
                     addr071a:
                     §§push(_loc4_.m_sweep);
                     break loop19;
                  }
                  loop47:
                  while(true)
                  {
                     loop48:
                     while(true)
                     {
                        loop49:
                        while(true)
                        {
                           while(true)
                           {
                              §§push(_loc6_);
                              if(_loc34_ || Boolean(_loc2_))
                              {
                                 addr069a:
                                 §§push(§§pop() * _loc24_);
                                 §§push(this.m_linearJacobian);
                                 if(!_loc34_)
                                 {
                                    break;
                                 }
                                 §§push(§§pop().linear2);
                                 if(!(_loc34_ || Boolean(_loc3_)))
                                 {
                                    break loop49;
                                 }
                                 §§push(§§pop().x);
                                 if(!_loc34_)
                                 {
                                    break loop48;
                                 }
                                 §§push(§§pop() * §§pop());
                                 if(!(_loc34_ || Boolean(_loc3_)))
                                 {
                                    break loop47;
                                 }
                              }
                              §§push(§§pop() + §§pop());
                              if(_loc34_ || Boolean(this))
                              {
                                 §§pop().x = §§pop();
                                 addr06e0:
                                 §§push(_loc4_.m_sweep);
                                 if(!_loc33_)
                                 {
                                    addr06f2:
                                    addr06f0:
                                    addr06ea:
                                    addr06f4:
                                    addr06ec:
                                    §§push(§§pop().c);
                                    §§push(_loc4_.m_sweep.c.y);
                                    §§push(_loc6_);
                                    if(_loc34_)
                                    {
                                       §§push(_loc24_);
                                       break loop48;
                                    }
                                    break loop47;
                                 }
                                 break loop19;
                              }
                              break loop46;
                           }
                           §§goto(addr0711);
                        }
                        §§push(§§pop() * §§pop().y);
                        break loop47;
                     }
                     §§push(§§pop() * §§pop());
                     if(!(_loc33_ && Boolean(_loc1_)))
                     {
                        addr0711:
                        §§push(this.m_linearJacobian.linear2);
                        break loop49;
                     }
                     break;
                  }
                  §§push(§§pop() + §§pop());
                  break loop46;
               }
               addr074a:
               addr0722:
               §§push(_loc4_.m_sweep.a);
               if(_loc34_)
               {
                  §§push(_loc8_);
                  if(_loc34_)
                  {
                     addr0732:
                     while(true)
                     {
                        §§push(_loc24_);
                        if(!_loc33_)
                        {
                           addr073a:
                           §§push(§§pop() * §§pop());
                           if(_loc33_)
                           {
                              break;
                           }
                           §§push(this.m_linearJacobian.angular2);
                        }
                        addr0748:
                        §§push(§§pop() * §§pop());
                        break;
                     }
                  }
                  §§push(§§pop() + §§pop());
               }
               §§pop().a = §§pop();
               §§push(b2Math.b2Abs(_loc23_));
               if(!_loc33_)
               {
                  §§push(Number(§§pop()));
               }
               var _loc25_:* = §§pop();
               while(true)
               {
                  §§push(_loc4_.m_sweep.a);
                  if(!(_loc33_ && Boolean(_loc1_)))
                  {
                     §§push(_loc3_.m_sweep.a);
                     if(!(_loc33_ && Boolean(_loc2_)))
                     {
                        §§push(§§pop() - §§pop());
                        if(!(_loc34_ || Boolean(_loc1_)))
                        {
                           break;
                        }
                        §§push(this.m_refAngle);
                     }
                     §§push(§§pop() - §§pop());
                     if(!(_loc34_ || Boolean(this)))
                     {
                        break;
                     }
                  }
                  §§push(Number(§§pop()));
                  break;
               }
               var _loc26_:* = §§pop();
               loop23:
               while(true)
               {
                  while(true)
                  {
                     if(_loc34_)
                     {
                        §§push(b2Math);
                        §§push(_loc26_);
                        §§push(b2Settings.b2_maxAngularCorrection);
                        if(!(_loc33_ && Boolean(_loc1_)))
                        {
                           §§push(-§§pop());
                        }
                        §§push(§§pop().b2Clamp(§§pop(),§§pop(),b2Settings.b2_maxAngularCorrection));
                        if(_loc33_)
                        {
                           break;
                        }
                        §§push(Number(§§pop()));
                        if(_loc33_ && Boolean(_loc2_))
                        {
                           break loop23;
                        }
                        _loc26_ = §§pop();
                     }
                     §§push(this.m_angularMass);
                     if(_loc33_)
                     {
                        break;
                     }
                     §§push(-§§pop());
                     if(!_loc33_)
                     {
                        break;
                     }
                     §§goto(addr0802);
                  }
                  §§push(§§pop() * _loc26_);
                  if(_loc34_)
                  {
                     break;
                  }
                  §§goto(addr0802);
               }
               addr0802:
               var _loc27_:Number = §§pop();
               loop25:
               while(true)
               {
                  if(!_loc33_)
                  {
                     loop26:
                     while(true)
                     {
                        loop27:
                        while(true)
                        {
                           loop28:
                           while(true)
                           {
                              loop29:
                              while(true)
                              {
                                 while(true)
                                 {
                                    §§push(_loc3_.m_sweep);
                                    if(_loc34_ || Boolean(_loc1_))
                                    {
                                       §§push(_loc3_.m_sweep);
                                       if(_loc33_)
                                       {
                                          break;
                                       }
                                       §§push(§§pop().a);
                                       if(!_loc33_)
                                       {
                                          §§push(_loc3_.m_invI);
                                          if(!(_loc34_ || Boolean(_loc3_)))
                                          {
                                             break loop29;
                                          }
                                          §§push(_loc27_);
                                          if(_loc33_ && Boolean(_loc1_))
                                          {
                                             break loop28;
                                          }
                                          §§push(§§pop() * §§pop());
                                          if(_loc33_ && Boolean(this))
                                          {
                                             break loop27;
                                          }
                                          §§push(§§pop() - §§pop());
                                          if(!_loc34_)
                                          {
                                             break loop26;
                                          }
                                       }
                                       §§pop().a = §§pop();
                                       if(!(_loc34_ || Boolean(_loc3_)))
                                       {
                                          break loop25;
                                       }
                                       §§push(_loc4_.m_sweep);
                                    }
                                    §§push(_loc4_.m_sweep);
                                    break;
                                 }
                                 §§push(§§pop().a);
                                 if(_loc34_ || Boolean(_loc3_))
                                 {
                                    §§push(_loc4_.m_invI);
                                    if(!_loc33_)
                                    {
                                       break;
                                    }
                                    break loop27;
                                 }
                                 break loop26;
                              }
                              §§push(_loc27_);
                              break;
                           }
                           §§push(§§pop() * §§pop());
                           break;
                        }
                        §§push(§§pop() + §§pop());
                        break;
                     }
                     §§pop().a = §§pop();
                     if(!_loc34_)
                     {
                        break;
                     }
                  }
                  _loc3_.SynchronizeTransform();
                  if(_loc34_ || Boolean(this))
                  {
                     break;
                  }
                  addr08ba:
                  §§push(b2Math.b2Abs(_loc26_));
                  if(!(_loc33_ && Boolean(_loc3_)))
                  {
                     §§push(Number(§§pop()));
                  }
                  var _loc28_:* = §§pop();
                  loop31:
                  while(true)
                  {
                     loop32:
                     while(true)
                     {
                        loop42:
                        while(true)
                        {
                           while(true)
                           {
                              if(_loc34_ || Boolean(this))
                              {
                                 §§push(this.m_enableLimit);
                                 if(!_loc34_)
                                 {
                                    break;
                                 }
                                 var _temp_55:* = Boolean(§§pop());
                                 §§push(_temp_55);
                                 §§push(_temp_55);
                                 if(_loc33_)
                                 {
                                    break loop42;
                                 }
                                 if(!§§pop())
                                 {
                                    break loop32;
                                 }
                                 §§pop();
                                 if(_loc33_ && Boolean(_loc2_))
                                 {
                                    break loop31;
                                 }
                              }
                              §§push(this.m_limitState != e_inactiveLimit);
                              break loop32;
                           }
                           §§goto(addr122e);
                        }
                        if(§§pop())
                        {
                           break loop45;
                        }
                        §§goto(addr1237);
                     }
                     if(§§pop())
                     {
                        while(true)
                        {
                           while(true)
                           {
                              if(!(_loc33_ && Boolean(_loc1_)))
                              {
                                 break loop31;
                              }
                              addr122f:
                              §§push(_loc28_);
                              break;
                           }
                           addr1231:
                           §§push(b2Settings.b2_angularSlop);
                           break;
                        }
                        addr1237:
                        return §§pop() <= §§pop();
                     }
                     §§push(_loc25_);
                     if(!_loc33_)
                     {
                        §§push(b2Settings.b2_linearSlop);
                        if(!_loc34_)
                        {
                           break loop43;
                        }
                        addr122e:
                        §§push(§§pop() <= §§pop());
                        if(!_loc33_)
                        {
                           var _temp_54:* = §§pop();
                           §§push(_temp_54);
                           §§push(_temp_54);
                           break loop42;
                        }
                        §§pop();
                        §§goto(addr122f);
                     }
                     §§goto(addr1231);
                  }
                  _loc9_ = _loc3_.m_xf.R;
                  if(!_loc33_)
                  {
                     loop33:
                     while(true)
                     {
                        while(true)
                        {
                           while(true)
                           {
                              §§push(this.m_localAnchor1);
                              if(_loc34_)
                              {
                                 §§push(§§pop().x);
                                 §§push(_loc3_.m_sweep);
                                 if(!_loc34_)
                                 {
                                    break;
                                 }
                                 §§push(§§pop().localCenter);
                                 if(!(_loc34_ || Boolean(_loc2_)))
                                 {
                                    continue loop40;
                                 }
                                 _loc11_ = §§pop() - §§pop().x;
                                 if(!_loc34_)
                                 {
                                    break loop33;
                                 }
                                 §§push(this.m_localAnchor1);
                              }
                              §§push(§§pop().y);
                              §§push(_loc3_.m_sweep);
                              break;
                           }
                           §§push(§§pop().localCenter);
                           continue loop40;
                        }
                        loop36:
                        while(true)
                        {
                           loop37:
                           while(true)
                           {
                              loop38:
                              while(true)
                              {
                                 loop39:
                                 while(true)
                                 {
                                    loop40:
                                    while(true)
                                    {
                                       while(true)
                                       {
                                          §§push(§§pop().y);
                                          if(!_loc33_)
                                          {
                                             _loc12_ = §§pop() - §§pop();
                                             if(!(_loc34_ || Boolean(_loc2_)))
                                             {
                                                break;
                                             }
                                             §§push(_loc9_.col1);
                                             if(_loc33_)
                                             {
                                                break loop40;
                                             }
                                             §§push(§§pop().x);
                                             §§push(_loc11_);
                                             if(!_loc34_)
                                             {
                                                break loop39;
                                             }
                                             §§push(§§pop() * §§pop());
                                             if(_loc33_ && Boolean(this))
                                             {
                                                break loop38;
                                             }
                                             §§push(_loc9_.col2);
                                             if(_loc33_)
                                             {
                                                break loop37;
                                             }
                                             §§push(§§pop().x);
                                             §§push(_loc12_);
                                             if(_loc33_)
                                             {
                                                break loop36;
                                             }
                                             §§push(§§pop() * §§pop());
                                          }
                                          §§push(§§pop() + §§pop());
                                          if(_loc34_ || Boolean(_loc3_))
                                          {
                                             _loc10_ = Number(§§pop());
                                             if(!(_loc33_ && Boolean(_loc2_)))
                                             {
                                                break;
                                             }
                                             §§goto(addr0a0b);
                                          }
                                          §§goto(addr0a1c);
                                       }
                                       §§push(_loc9_.col1);
                                       break;
                                    }
                                    §§push(§§pop().y);
                                    §§push(_loc11_);
                                    break;
                                 }
                                 §§push(§§pop() * §§pop());
                                 if(!_loc33_)
                                 {
                                    §§push(_loc9_.col2);
                                    break loop37;
                                 }
                                 §§goto(addr0a02);
                              }
                              §§goto(addr0a1b);
                           }
                           §§push(§§pop().y);
                           §§push(_loc12_);
                           break;
                        }
                        addr0a02:
                        _loc12_ = §§pop() + §§pop() * §§pop();
                        if(!_loc33_)
                        {
                           addr0a0b:
                           addr0a1c:
                           §§push(_loc10_);
                           if(_loc34_ || Boolean(_loc1_))
                           {
                              addr0a1b:
                              §§push(Number(§§pop()));
                           }
                           _loc11_ = §§pop();
                        }
                        break;
                     }
                  }
                  break loop33;
               }
               _loc4_.SynchronizeTransform();
               §§goto(addr08ba);
            }
            §§push(-§§pop());
            if(!_loc33_)
            {
               §§goto(addr04d2);
            }
            §§goto(addr04dc);
         }
         §§push(_loc3_.m_sweep.c.x);
         if(!(_loc33_ && Boolean(this)))
         {
            addr02df:
            addr02de:
            §§push(§§pop() + _loc11_);
         }
         break loop9;
      }
   }
}

