package Box2D.Dynamics.Joints
{
   import Box2D.Common.Math.b2Mat22;
   import Box2D.Common.Math.b2Vec2;
   import Box2D.Common.b2Settings;
   import Box2D.Dynamics.b2Body;
   import Box2D.Dynamics.b2TimeStep;
   
   public class b2MouseJoint extends b2Joint
   {
      
      private var K:b2Mat22;
      
      private var K1:b2Mat22;
      
      private var K2:b2Mat22;
      
      public var m_localAnchor:b2Vec2;
      
      public var m_target:b2Vec2;
      
      public var m_impulse:b2Vec2;
      
      public var m_mass:b2Mat22;
      
      public var m_C:b2Vec2;
      
      public var m_maxForce:Number;
      
      public var m_beta:Number;
      
      public var m_gamma:Number;
      
      public function b2MouseJoint(param1:b2MouseJointDef)
      {
         var _temp_1:* = true;
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = _temp_1;
         var _loc3_:* = NaN;
         while(true)
         {
            if(!(_loc9_ && Boolean(_loc3_)))
            {
               this.K = new b2Mat22();
               this.K1 = new b2Mat22();
               this.K2 = new b2Mat22();
               if(_loc10_ || Boolean(_loc3_))
               {
                  this.m_localAnchor = new b2Vec2();
                  this.m_target = new b2Vec2();
                  if(_loc9_)
                  {
                     break;
                  }
                  this.m_impulse = new b2Vec2();
               }
            }
            this.m_mass = new b2Mat22();
            this.m_C = new b2Vec2();
            if(_loc10_ || Boolean(param1))
            {
               super(param1);
               §§push(this.m_target);
               if(_loc10_ || Boolean(_loc2_))
               {
                  §§pop().SetV(param1.target);
                  break;
               }
               §§goto(addr00af);
            }
            break;
         }
         addr00af:
         while(true)
         {
            §§push(§§pop().x);
            if(!_loc9_)
            {
               §§push(§§pop() - m_body2.m_xf.position.x);
               if(_loc9_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc2_:* = §§pop();
         if(!_loc9_)
         {
            §§push(this.m_target.y);
            if(!(_loc9_ && Boolean(param1)))
            {
               §§push(§§pop() - m_body2.m_xf.position.y);
               if(_loc10_)
               {
                  §§push(Number(§§pop()));
               }
            }
            _loc3_ = §§pop();
         }
         var _loc4_:b2Mat22 = m_body2.m_xf.R;
         loop2:
         while(true)
         {
            if(!_loc9_)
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
                        §§push(this.m_localAnchor);
                        if(!_loc9_)
                        {
                           while(true)
                           {
                              §§push(_loc2_);
                              if(_loc10_ || Boolean(_loc3_))
                              {
                                 §§push(_loc4_.col1.x);
                                 if(_loc9_ && Boolean(_loc3_))
                                 {
                                    break;
                                 }
                                 §§push(§§pop() * §§pop());
                                 if(_loc9_ && Boolean(_loc2_))
                                 {
                                    break loop3;
                                 }
                              }
                              §§push(_loc3_);
                              if(_loc10_)
                              {
                                 §§push(_loc4_.col1.y);
                                 if(!(_loc9_ && Boolean(this)))
                                 {
                                    §§push(§§pop() * §§pop());
                                    if(_loc10_ || Boolean(param1))
                                    {
                                       break;
                                    }
                                    break loop4;
                                 }
                                 break loop5;
                              }
                              break loop4;
                           }
                           §§push(§§pop() + §§pop());
                           if(!(_loc10_ || Boolean(this)))
                           {
                              break loop3;
                           }
                           §§pop().x = §§pop();
                           if(!(_loc10_ || Boolean(_loc2_)))
                           {
                              break loop2;
                           }
                           §§push(this.m_localAnchor);
                        }
                        while(true)
                        {
                           §§push(_loc2_);
                           if(_loc10_ || Boolean(this))
                           {
                              break loop3;
                           }
                           §§goto(addr01c3);
                        }
                        §§goto(addr01da);
                     }
                     §§goto(addr01d8);
                  }
                  §§goto(addr01da);
               }
               §§push(_loc4_.col2.x);
               if(_loc9_)
               {
                  break loop4;
               }
               §§push(§§pop() * §§pop());
               if(_loc10_ || Boolean(this))
               {
                  addr01c3:
                  §§push(_loc3_);
                  if(!(_loc9_ && Boolean(this)))
                  {
                     addr01d8:
                     §§push(§§pop() * _loc4_.col2.y);
                  }
                  break loop4;
               }
               addr01da:
               §§pop().y = §§pop();
               if(!_loc10_)
               {
                  break;
               }
            }
            this.m_maxForce = param1.maxForce;
            if(_loc10_ || Boolean(_loc3_))
            {
               this.m_impulse.SetZero();
            }
            break;
         }
         var _loc5_:Number = m_body2.m_mass;
         while(true)
         {
            §§push(2 * b2Settings.b2_pi);
            if(!(_loc9_ && Boolean(_loc2_)))
            {
               §§push(§§pop() * param1.frequencyHz);
               if(!_loc10_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc6_:* = §§pop();
         §§push(2 * _loc5_);
         if(_loc10_)
         {
            while(true)
            {
               §§push(param1.dampingRatio);
               if(!(_loc9_ && Boolean(this)))
               {
                  §§push(§§pop() * §§pop());
                  if(_loc9_)
                  {
                     break;
                  }
                  §§push(_loc6_);
               }
               §§push(§§pop() * §§pop());
               if(_loc10_)
               {
                  break;
               }
            }
         }
         var _loc7_:* = §§pop();
         loop10:
         while(true)
         {
            while(true)
            {
               §§push(param1.timeStep);
               if(_loc10_)
               {
                  §§push(_loc5_);
                  if(_loc9_)
                  {
                     break;
                  }
                  §§push(§§pop() * §§pop());
                  if(_loc9_)
                  {
                     break loop10;
                  }
               }
               §§push(_loc6_);
               if(_loc10_)
               {
                  break;
               }
               addr0280:
               §§push(§§pop() * §§pop());
               if(!(_loc9_ && Boolean(this)))
               {
                  break loop10;
               }
               §§goto(addr0290);
            }
            §§goto(addr0280);
         }
         addr0290:
         var _loc8_:Number = §§pop();
         if(_loc10_)
         {
            §§push(this);
            §§push(1);
            §§push(_loc7_);
            if(!_loc9_)
            {
               §§push(§§pop() + _loc8_);
            }
            §§pop().m_gamma = §§pop() / §§pop();
            if(_loc10_)
            {
               §§push(this);
               §§push(_loc8_);
               if(_loc10_)
               {
                  §§push(_loc7_);
                  if(!(_loc9_ && Boolean(_loc2_)))
                  {
                     §§push(§§pop() + _loc8_);
                  }
                  §§push(§§pop() / §§pop());
               }
               §§pop().m_beta = §§pop();
            }
         }
      }
      
      override public function GetAnchor1() : b2Vec2
      {
         return this.m_target;
      }
      
      override public function GetAnchor2() : b2Vec2
      {
         return m_body2.GetWorldPoint(this.m_localAnchor);
      }
      
      override public function GetReactionForce() : b2Vec2
      {
         return this.m_impulse;
      }
      
      override public function GetReactionTorque() : Number
      {
         return 0;
      }
      
      public function SetTarget(param1:b2Vec2) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(_loc2_)
            {
               if(m_body2.IsSleeping())
               {
                  if(_loc3_ && Boolean(param1))
                  {
                     break;
                  }
                  m_body2.WakeUp();
                  if(_loc3_ && Boolean(param1))
                  {
                     break;
                  }
               }
            }
            this.m_target = param1;
            break;
         }
      }
      
      override public function InitVelocityConstraints(param1:b2TimeStep) : void
      {
         var _temp_1:* = true;
         var _loc11_:Boolean = false;
         var _loc12_:Boolean = _temp_1;
         var _loc2_:b2Body = null;
         var _loc3_:b2Mat22 = null;
         var _loc4_:Number = NaN;
         var _loc5_:* = NaN;
         var _loc7_:* = NaN;
         var _loc8_:* = NaN;
         _loc2_ = m_body2;
         _loc3_ = _loc2_.m_xf.R;
         loop0:
         while(true)
         {
            while(true)
            {
               loop2:
               while(true)
               {
                  loop37:
                  while(true)
                  {
                     if(!_loc11_)
                     {
                        loop38:
                        while(true)
                        {
                           loop39:
                           while(true)
                           {
                              while(true)
                              {
                                 §§push(this.m_localAnchor);
                                 if(_loc12_ || Boolean(this))
                                 {
                                    §§push(§§pop().x);
                                    §§push(_loc2_.m_sweep);
                                    if(!(_loc12_ || Boolean(this)))
                                    {
                                       break;
                                    }
                                    §§push(§§pop().localCenter);
                                    if(_loc11_ && Boolean(this))
                                    {
                                       break loop39;
                                    }
                                    §§push(§§pop().x);
                                    if(_loc11_)
                                    {
                                       break loop0;
                                    }
                                    _loc4_ = §§pop() - §§pop();
                                    if(_loc11_ && Boolean(_loc3_))
                                    {
                                       break loop38;
                                    }
                                    §§push(this.m_localAnchor);
                                 }
                                 §§push(§§pop().y);
                                 if(_loc12_)
                                 {
                                    §§push(_loc2_.m_sweep);
                                    break;
                                 }
                                 break loop2;
                              }
                              §§push(§§pop().localCenter);
                              break;
                           }
                           §§push(§§pop().y);
                           if(!_loc12_)
                           {
                              break loop37;
                           }
                           §§push(§§pop() - §§pop());
                           if(_loc11_)
                           {
                              break loop2;
                           }
                           §§push(Number(§§pop()));
                           if(!(_loc11_ && Boolean(param1)))
                           {
                              _loc5_ = §§pop();
                              break;
                           }
                           continue loop14;
                        }
                     }
                     break loop38;
                  }
                  §§push(§§pop() * §§pop());
                  §§push(_loc3_.col2.x);
                  if(!_loc11_)
                  {
                     break loop0;
                  }
                  §§goto(addr00e7);
               }
               §§push(_loc4_);
               if(!_loc11_)
               {
                  break loop37;
               }
               break loop0;
            }
            var _loc6_:Number = §§pop();
            loop3:
            while(true)
            {
               loop4:
               while(true)
               {
                  loop14:
                  while(true)
                  {
                     loop21:
                     while(true)
                     {
                        if(_loc12_)
                        {
                           loop22:
                           while(true)
                           {
                              loop23:
                              while(true)
                              {
                                 loop30:
                                 while(true)
                                 {
                                    loop34:
                                    while(true)
                                    {
                                       §§push(_loc3_.col1);
                                       if(_loc12_ || Boolean(_loc3_))
                                       {
                                          while(true)
                                          {
                                             §§push(§§pop().y);
                                             §§push(_loc4_);
                                             if(!(_loc11_ && Boolean(this)))
                                             {
                                                §§push(§§pop() * §§pop());
                                                §§push(_loc3_.col2.y);
                                                if(_loc11_)
                                                {
                                                   break;
                                                }
                                             }
                                             §§push(§§pop() * _loc5_);
                                             if(_loc11_)
                                             {
                                                break;
                                             }
                                             _loc5_ = §§pop() + §§pop();
                                             _loc4_ = _loc6_;
                                             §§push(_loc2_.m_invMass);
                                             if(_loc12_)
                                             {
                                                _loc7_ = §§pop();
                                                §§push(_loc2_.m_invI);
                                             }
                                             §§push(Number(§§pop()));
                                             if(!_loc12_)
                                             {
                                                break loop14;
                                             }
                                             _loc8_ = §§pop();
                                             if(_loc12_)
                                             {
                                                §§push(this.K1);
                                                if(!_loc12_)
                                                {
                                                   break loop23;
                                                }
                                                §§push(§§pop().col1);
                                                if(!_loc12_)
                                                {
                                                   break loop22;
                                                }
                                                §§push(_loc7_);
                                                if(_loc12_ || Boolean(this))
                                                {
                                                   §§pop().x = §§pop();
                                                   §§push(this.K1);
                                                   if(_loc11_)
                                                   {
                                                      break loop23;
                                                   }
                                                   §§push(§§pop().col2);
                                                   if(!_loc12_)
                                                   {
                                                      break loop34;
                                                   }
                                                   §§push(0);
                                                   if(!_loc12_)
                                                   {
                                                      break loop30;
                                                   }
                                                   §§pop().x = §§pop();
                                                   addr0190:
                                                   §§push(this.K1);
                                                   if(_loc11_ && Boolean(param1))
                                                   {
                                                      break loop23;
                                                   }
                                                   §§push(§§pop().col1);
                                                   if(_loc11_)
                                                   {
                                                      break loop22;
                                                   }
                                                   §§pop().y = 0;
                                                   if(_loc12_)
                                                   {
                                                      §§push(this.K1);
                                                      break loop23;
                                                   }
                                                   §§goto(addr01da);
                                                }
                                                §§goto(addr036a);
                                             }
                                             §§goto(addr0190);
                                          }
                                          §§goto(addr0481);
                                       }
                                       §§goto(addr01aa);
                                    }
                                    §§goto(addr01c8);
                                 }
                                 while(true)
                                 {
                                    §§push(_loc4_);
                                    if(_loc12_)
                                    {
                                       §§push(§§pop() * §§pop());
                                       §§push(_loc5_);
                                       if(_loc12_)
                                       {
                                          §§pop().x = §§pop() * §§pop();
                                          §§push(this.K2);
                                          if(_loc12_ || Boolean(param1))
                                          {
                                             §§goto(addr0277);
                                          }
                                          else
                                          {
                                             §§goto(addr02e1);
                                          }
                                       }
                                       §§goto(addr0303);
                                    }
                                    §§goto(addr031a);
                                 }
                                 §§goto(addr0386);
                              }
                              §§push(§§pop().col2);
                              if(!(_loc11_ && Boolean(_loc2_)))
                              {
                                 addr01c8:
                                 §§pop().y = _loc7_;
                                 if(!(_loc12_ || Boolean(this)))
                                 {
                                    break loop4;
                                 }
                                 addr01da:
                                 loop31:
                                 while(true)
                                 {
                                    while(true)
                                    {
                                       §§push(this.K2);
                                       if(!(_loc11_ && Boolean(param1)))
                                       {
                                          §§push(§§pop().col1);
                                          if(!_loc12_)
                                          {
                                             break loop31;
                                          }
                                          §§push(_loc8_);
                                          if(_loc12_ || Boolean(_loc3_))
                                          {
                                             while(true)
                                             {
                                                §§push(_loc5_);
                                                if(!_loc11_)
                                                {
                                                   §§push(§§pop() * §§pop());
                                                   if(!(_loc11_ && Boolean(_loc2_)))
                                                   {
                                                      §§push(_loc5_);
                                                      if(!(_loc11_ && Boolean(this)))
                                                      {
                                                         §§pop().x = §§pop() * §§pop();
                                                         if(!(_loc11_ && Boolean(this)))
                                                         {
                                                            §§push(this.K2);
                                                            if(_loc12_)
                                                            {
                                                               §§push(§§pop().col2);
                                                               if(_loc12_)
                                                               {
                                                                  §§push(-_loc8_);
                                                                  break loop30;
                                                               }
                                                               §§goto(addr0386);
                                                            }
                                                            addr0277:
                                                            §§push(§§pop().col1);
                                                            if(!(_loc11_ && Boolean(this)))
                                                            {
                                                               break loop22;
                                                            }
                                                            break loop31;
                                                         }
                                                         break loop3;
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr0298);
                                                   }
                                                }
                                                §§goto(addr02a8);
                                             }
                                             §§goto(addr02bf);
                                          }
                                          §§goto(addr0289);
                                       }
                                       §§goto(addr02e1);
                                    }
                                    §§goto(addr0303);
                                 }
                                 §§goto(addr035d);
                              }
                              §§goto(addr0386);
                           }
                           addr0289:
                           loop24:
                           while(true)
                           {
                              while(true)
                              {
                                 §§push(-_loc8_);
                                 if(_loc12_ || Boolean(this))
                                 {
                                    addr0298:
                                    §§push(_loc4_);
                                    if(!(_loc12_ || Boolean(this)))
                                    {
                                       break;
                                    }
                                    §§push(§§pop() * §§pop());
                                    if(_loc11_ && Boolean(this))
                                    {
                                       break loop24;
                                    }
                                 }
                                 §§push(_loc5_);
                                 if(!_loc11_)
                                 {
                                    break;
                                 }
                                 §§goto(addr0369);
                              }
                              addr02bf:
                              §§pop().y = §§pop() * §§pop();
                              loop26:
                              while(true)
                              {
                                 loop27:
                                 while(true)
                                 {
                                    loop28:
                                    while(true)
                                    {
                                       while(true)
                                       {
                                          if(_loc12_ || Boolean(param1))
                                          {
                                             addr02e1:
                                             §§push(this.K2.col2);
                                             if(!(_loc12_ || Boolean(_loc2_)))
                                             {
                                                break;
                                             }
                                             §§push(_loc8_);
                                             §§push(_loc4_);
                                             if(_loc11_ && Boolean(_loc3_))
                                             {
                                                break loop27;
                                             }
                                             §§push(§§pop() * §§pop());
                                             if(!(_loc12_ || Boolean(this)))
                                             {
                                                break loop28;
                                             }
                                             §§push(_loc4_);
                                             if(!_loc12_)
                                             {
                                                break loop27;
                                             }
                                             §§pop().y = §§pop() * §§pop();
                                             §§push(this.K);
                                             if(!_loc12_)
                                             {
                                                break loop26;
                                             }
                                             §§pop().SetM(this.K1);
                                          }
                                          §§push(this.K);
                                          if(!(_loc11_ && Boolean(_loc3_)))
                                          {
                                             §§pop().AddM(this.K2);
                                             §§push(this.K);
                                             if(_loc12_ || Boolean(this))
                                             {
                                                addr035d:
                                                §§push(§§pop().col1);
                                                §§push(this.K.col1.x);
                                                break loop24;
                                             }
                                             break loop21;
                                          }
                                          break loop26;
                                       }
                                       §§goto(addr0386);
                                    }
                                    §§goto(addr0399);
                                 }
                                 §§goto(addr0398);
                              }
                              §§goto(addr0384);
                           }
                           addr036a:
                           §§pop().x = §§pop() + this.m_gamma;
                           addr0369:
                           if(_loc11_)
                           {
                              break loop3;
                           }
                           §§push(this.K);
                           if(_loc11_ && Boolean(this))
                           {
                              break;
                           }
                           addr0384:
                           addr0399:
                           addr0386:
                           §§push(§§pop().col2);
                           §§push(this.K.col2.y);
                           if(!_loc11_)
                           {
                              addr0398:
                              §§push(§§pop() + this.m_gamma);
                           }
                           §§pop().y = §§pop();
                        }
                        §§push(this.K);
                        break;
                     }
                     §§pop().Invert(this.m_mass);
                     break loop4;
                  }
                  §§goto(addr0488);
               }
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
                           loop19:
                           while(true)
                           {
                              while(true)
                              {
                                 §§push(this.m_C);
                                 if(!(_loc11_ && Boolean(param1)))
                                 {
                                    §§push(_loc2_.m_sweep);
                                    if(_loc11_ && Boolean(_loc3_))
                                    {
                                       break;
                                    }
                                    §§push(§§pop().c);
                                    if(!_loc12_)
                                    {
                                       break loop19;
                                    }
                                    §§push(§§pop().x);
                                    if(_loc11_)
                                    {
                                       break loop18;
                                    }
                                    §§push(_loc4_);
                                    if(_loc11_ && Boolean(this))
                                    {
                                       break loop16;
                                    }
                                    §§push(§§pop() + §§pop());
                                    if(!(_loc11_ && Boolean(_loc2_)))
                                    {
                                       §§push(this.m_target);
                                       if(_loc11_ && Boolean(param1))
                                       {
                                          break loop17;
                                       }
                                       §§push(§§pop().x);
                                       if(_loc11_)
                                       {
                                          break loop16;
                                       }
                                       §§push(§§pop() - §§pop());
                                       if(!(_loc12_ || Boolean(this)))
                                       {
                                          break loop15;
                                       }
                                    }
                                    §§pop().x = §§pop();
                                    if(!(_loc12_ || Boolean(this)))
                                    {
                                       break loop3;
                                    }
                                    §§push(this.m_C);
                                 }
                                 §§push(_loc2_.m_sweep);
                                 break;
                              }
                              §§push(§§pop().c);
                              break;
                           }
                           §§push(§§pop().y);
                           if(!(_loc11_ && Boolean(_loc2_)))
                           {
                              break loop15;
                           }
                           §§goto(addr0461);
                        }
                        §§goto(addr045a);
                     }
                     §§goto(addr0460);
                  }
                  §§push(§§pop() + §§pop());
                  if(_loc12_)
                  {
                     addr045a:
                     §§push(this.m_target);
                     break loop17;
                  }
                  §§goto(addr0461);
               }
               §§push(_loc5_);
               if(!_loc11_)
               {
                  break loop16;
               }
               addr0461:
               §§pop().y = §§pop() - §§pop();
               addr0460:
               break;
            }
            §§push(_loc2_);
            §§push(_loc2_.m_angularVelocity);
            if(!_loc11_)
            {
               §§push(§§pop() * 0.98);
            }
            §§pop().m_angularVelocity = §§pop();
            §§push(param1.dt);
            if(_loc12_)
            {
               addr0481:
               §§push(§§pop() * this.m_impulse.x);
               if(!_loc11_)
               {
                  addr0488:
                  §§push(Number(§§pop()));
               }
            }
            var _loc9_:* = §§pop();
            §§push(param1.dt);
            if(_loc12_ || Boolean(_loc3_))
            {
               §§push(§§pop() * this.m_impulse.y);
               if(!(_loc11_ && Boolean(_loc3_)))
               {
                  §§push(Number(§§pop()));
               }
            }
            var _loc10_:* = §§pop();
            if(!(_loc11_ && Boolean(param1)))
            {
               loop5:
               while(true)
               {
                  loop6:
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
                                 while(true)
                                 {
                                    §§push(_loc2_.m_linearVelocity);
                                    if(!(_loc11_ && Boolean(_loc3_)))
                                    {
                                       §§push(_loc2_.m_linearVelocity);
                                       if(!_loc12_)
                                       {
                                          break;
                                       }
                                       §§push(§§pop().x);
                                       if(!(_loc12_ || Boolean(this)))
                                       {
                                          break loop12;
                                       }
                                       §§push(_loc7_);
                                       if(!(_loc12_ || Boolean(_loc3_)))
                                       {
                                          break loop11;
                                       }
                                       §§push(_loc9_);
                                       if(!(_loc12_ || Boolean(_loc2_)))
                                       {
                                          break loop10;
                                       }
                                       §§push(§§pop() * §§pop());
                                       if(_loc11_ && Boolean(param1))
                                       {
                                          break loop9;
                                       }
                                       §§push(§§pop() + §§pop());
                                       if(_loc11_ && Boolean(_loc2_))
                                       {
                                          break loop6;
                                       }
                                       §§pop().x = §§pop();
                                       if(_loc11_)
                                       {
                                          break loop5;
                                       }
                                       §§push(_loc2_.m_linearVelocity);
                                    }
                                    §§push(_loc2_.m_linearVelocity);
                                    break;
                                 }
                                 §§push(§§pop().y);
                                 if(_loc12_)
                                 {
                                    break;
                                 }
                                 break loop6;
                              }
                              §§push(_loc7_);
                              if(!(_loc11_ && Boolean(this)))
                              {
                                 break loop9;
                              }
                              break;
                           }
                           §§push(§§pop() + §§pop());
                           break loop6;
                        }
                        §§push(§§pop() * §§pop());
                        break loop11;
                     }
                     §§push(_loc10_);
                     break loop10;
                  }
                  §§pop().y = §§pop();
                  if(_loc12_)
                  {
                     break;
                  }
               }
               §§push(_loc2_);
               §§push(_loc2_.m_angularVelocity);
               if(!_loc11_)
               {
                  §§push(_loc8_);
                  if(_loc12_ || Boolean(_loc3_))
                  {
                     loop7:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(_loc4_);
                           if(_loc12_ || Boolean(_loc2_))
                           {
                              §§push(_loc10_);
                              if(_loc11_)
                              {
                                 break;
                              }
                              §§push(§§pop() * §§pop());
                              if(_loc11_ && Boolean(_loc3_))
                              {
                                 break loop7;
                              }
                           }
                           §§push(_loc5_);
                           if(!(_loc11_ && Boolean(_loc3_)))
                           {
                              break;
                           }
                           addr05bc:
                           §§push(§§pop() - §§pop());
                           break loop7;
                        }
                        §§goto(addr05bc);
                     }
                  }
                  §§push(§§pop() + §§pop());
               }
               §§pop().m_angularVelocity = §§pop();
            }
            return;
         }
         addr00e7:
         §§push(§§pop() + §§pop() * _loc5_);
         break loop1;
      }
      
      override public function SolveVelocityConstraints(param1:b2TimeStep) : void
      {
         var _temp_1:* = true;
         var _loc17_:Boolean = false;
         var _loc18_:Boolean = _temp_1;
         var _loc3_:b2Mat22 = null;
         var _loc4_:* = NaN;
         var _loc5_:Number = NaN;
         var _loc2_:b2Body = m_body2;
         _loc3_ = _loc2_.m_xf.R;
         §§push(this.m_localAnchor.x);
         if(!(_loc17_ && Boolean(this)))
         {
            §§push(§§pop() - _loc2_.m_sweep.localCenter.x);
            if(!(_loc17_ && Boolean(param1)))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc6_:* = §§pop();
         while(true)
         {
            §§push(this.m_localAnchor.y);
            if(_loc18_ || Boolean(_loc2_))
            {
               §§push(§§pop() - _loc2_.m_sweep.localCenter.y);
               if(_loc17_ && Boolean(_loc2_))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc7_:* = §§pop();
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
                     if(_loc18_)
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
                                 while(true)
                                 {
                                    §§push(_loc3_.col1);
                                    if(!(_loc17_ && Boolean(this)))
                                    {
                                       §§push(§§pop().x);
                                       §§push(_loc6_);
                                       if(!_loc18_)
                                       {
                                          break loop3;
                                       }
                                       §§push(§§pop() * §§pop());
                                       §§push(_loc3_.col2);
                                       if(_loc17_)
                                       {
                                          break;
                                       }
                                       §§push(§§pop().x);
                                       if(!(_loc18_ || Boolean(_loc3_)))
                                       {
                                          break loop3;
                                       }
                                       §§push(_loc7_);
                                       if(_loc17_ && Boolean(param1))
                                       {
                                          break loop7;
                                       }
                                       §§push(§§pop() * §§pop());
                                       if(!_loc18_)
                                       {
                                          break loop6;
                                       }
                                       _loc4_ = §§pop() + §§pop();
                                       if(!(_loc18_ || Boolean(_loc2_)))
                                       {
                                          break loop5;
                                       }
                                       §§push(_loc3_.col1);
                                    }
                                    §§push(§§pop().y);
                                    §§push(_loc6_);
                                    break loop6;
                                 }
                                 §§goto(addr00f5);
                              }
                              §§push(§§pop() * §§pop());
                              if(_loc17_ && Boolean(_loc3_))
                              {
                                 break loop1;
                              }
                              §§push(§§pop() + §§pop());
                              if(!(_loc17_ && Boolean(param1)))
                              {
                                 _loc7_ = Number(§§pop());
                                 if(!(_loc17_ && Boolean(_loc2_)))
                                 {
                                    break loop5;
                                 }
                                 addr0141:
                                 §§push(_loc2_.m_linearVelocity.x);
                                 §§push(_loc2_.m_angularVelocity);
                                 if(_loc18_)
                                 {
                                    §§push(-§§pop());
                                    break loop1;
                                 }
                                 break loop3;
                              }
                              §§goto(addr0130);
                           }
                           addr00f5:
                           §§push(§§pop() * §§pop());
                           §§push(_loc3_.col2.y);
                           §§push(_loc7_);
                           if(_loc18_)
                           {
                              break loop7;
                           }
                           break loop2;
                        }
                        addr0130:
                        §§push(Number(_loc4_));
                        if(_loc17_ && Boolean(param1))
                        {
                           break;
                        }
                        _loc6_ = §§pop();
                     }
                     §§goto(addr0141);
                  }
                  var _loc8_:* = §§pop();
                  while(true)
                  {
                     §§push(_loc2_.m_linearVelocity.y);
                     if(!_loc17_)
                     {
                        §§push(_loc2_.m_angularVelocity);
                        if(_loc18_ || Boolean(param1))
                        {
                           §§push(§§pop() * _loc6_);
                        }
                        §§push(§§pop() + §§pop());
                        if(!(_loc18_ || Boolean(_loc3_)))
                        {
                           break;
                        }
                     }
                     §§push(Number(§§pop()));
                     break;
                  }
                  var _loc9_:* = §§pop();
                  _loc3_ = this.m_mass;
                  loop10:
                  while(true)
                  {
                     loop11:
                     while(true)
                     {
                        loop12:
                        while(true)
                        {
                           loop33:
                           while(true)
                           {
                              loop34:
                              while(true)
                              {
                                 if(!(_loc17_ && Boolean(_loc2_)))
                                 {
                                    §§push(_loc8_);
                                    §§push(this.m_beta);
                                    if(_loc17_)
                                    {
                                       break loop11;
                                    }
                                    §§push(param1.inv_dt);
                                    if(_loc17_)
                                    {
                                       break loop12;
                                    }
                                    loop35:
                                    while(true)
                                    {
                                       §§push(§§pop() * §§pop());
                                       if(!_loc17_)
                                       {
                                          loop36:
                                          while(true)
                                          {
                                             loop37:
                                             while(true)
                                             {
                                                while(true)
                                                {
                                                   §§push(this.m_C);
                                                   if(!_loc17_)
                                                   {
                                                      §§push(§§pop() * §§pop().x);
                                                      if(!_loc18_)
                                                      {
                                                         break;
                                                      }
                                                      §§push(§§pop() + §§pop());
                                                      §§push(this.m_gamma);
                                                      if(_loc17_ && Boolean(this))
                                                      {
                                                         break loop11;
                                                      }
                                                      §§push(§§pop() * param1.dt);
                                                      §§push(this.m_impulse);
                                                      if(!(_loc18_ || Boolean(this)))
                                                      {
                                                         break loop37;
                                                      }
                                                      §§push(§§pop() + §§pop() * §§pop().x);
                                                      if(!(_loc18_ || Boolean(param1)))
                                                      {
                                                         break loop10;
                                                      }
                                                      _loc4_ = §§pop();
                                                      if(_loc17_ && Boolean(param1))
                                                      {
                                                         break loop35;
                                                      }
                                                      §§push(_loc9_);
                                                      §§push(this.m_beta);
                                                      if(!_loc18_)
                                                      {
                                                         break loop36;
                                                      }
                                                      §§push(§§pop() * param1.inv_dt);
                                                      §§push(this.m_C);
                                                   }
                                                   §§push(§§pop() * §§pop().y);
                                                   if(!_loc17_)
                                                   {
                                                      §§push(§§pop() + §§pop());
                                                      §§push(this.m_gamma);
                                                      break;
                                                   }
                                                   break loop36;
                                                }
                                                §§push(param1.dt);
                                                if(!(_loc17_ && Boolean(param1)))
                                                {
                                                   §§push(§§pop() * §§pop());
                                                   break loop36;
                                                }
                                                break loop34;
                                             }
                                             §§push(§§pop().y);
                                             if(_loc17_)
                                             {
                                                break loop12;
                                             }
                                             §§push(§§pop() * §§pop());
                                             if(_loc17_ && Boolean(_loc2_))
                                             {
                                                break loop33;
                                             }
                                          }
                                          §§push(this.m_impulse);
                                          break loop37;
                                       }
                                       _loc5_ = §§pop() + §§pop();
                                       break;
                                    }
                                 }
                                 §§push(param1.inv_dt);
                                 if(!(_loc17_ && Boolean(param1)))
                                 {
                                    break loop10;
                                 }
                                 §§goto(addr0280);
                              }
                              §§goto(addr02b0);
                           }
                           §§goto(addr02b1);
                        }
                        §§goto(addr02b0);
                     }
                     §§push(_loc3_.col2.x);
                     if(!(_loc17_ && Boolean(_loc2_)))
                     {
                        break loop12;
                     }
                     addr02b1:
                     var _loc10_:Number = §§pop() * (§§pop() + §§pop());
                     addr02b0:
                     §§push(param1.inv_dt);
                     if(!_loc17_)
                     {
                        while(true)
                        {
                           §§push(-§§pop());
                           if(!_loc17_)
                           {
                              §§push(_loc3_.col1.y);
                              if(_loc18_ || Boolean(_loc2_))
                              {
                                 while(true)
                                 {
                                    §§push(_loc4_);
                                    if(!_loc17_)
                                    {
                                       §§push(§§pop() * §§pop());
                                       if(_loc17_)
                                       {
                                          break;
                                       }
                                       §§push(_loc3_.col2.y);
                                       if(!_loc17_)
                                       {
                                          §§push(§§pop() * _loc5_);
                                       }
                                    }
                                    §§push(§§pop() + §§pop());
                                    break;
                                 }
                              }
                              §§push(§§pop() * §§pop());
                              if(!_loc18_)
                              {
                                 break;
                              }
                           }
                           §§push(Number(§§pop()));
                           break;
                        }
                     }
                     var _loc11_:* = §§pop();
                     §§push(this.m_impulse.x);
                     if(_loc18_)
                     {
                        §§push(Number(§§pop()));
                     }
                     var _loc12_:* = §§pop();
                     §§push(this.m_impulse.y);
                     if(!(_loc17_ && Boolean(_loc2_)))
                     {
                        §§push(Number(§§pop()));
                     }
                     var _loc13_:* = §§pop();
                     loop15:
                     while(true)
                     {
                        if(_loc18_ || Boolean(this))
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
                                    loop19:
                                    while(true)
                                    {
                                       while(true)
                                       {
                                          §§push(this.m_impulse);
                                          if(_loc18_ || Boolean(_loc2_))
                                          {
                                             §§push(this.m_impulse);
                                             if(_loc17_ && Boolean(this))
                                             {
                                                break;
                                             }
                                             §§push(§§pop().x);
                                             if(!_loc18_)
                                             {
                                                break loop19;
                                             }
                                             §§push(_loc10_);
                                             if(_loc17_ && Boolean(param1))
                                             {
                                                break loop18;
                                             }
                                             §§push(§§pop() + §§pop());
                                             if(_loc17_ && Boolean(param1))
                                             {
                                                break loop17;
                                             }
                                             §§pop().x = §§pop();
                                             if(_loc17_ && Boolean(_loc2_))
                                             {
                                                break loop16;
                                             }
                                             §§push(this.m_impulse);
                                             if(_loc17_ && Boolean(param1))
                                             {
                                                break loop15;
                                             }
                                          }
                                          §§push(this.m_impulse);
                                          break;
                                       }
                                       §§push(§§pop().y);
                                       if(!_loc17_)
                                       {
                                          break loop17;
                                       }
                                       break;
                                    }
                                    §§pop().y = §§pop();
                                    break loop16;
                                 }
                                 §§push(§§pop() + §§pop());
                                 break loop19;
                              }
                              §§push(_loc11_);
                              break loop18;
                           }
                        }
                        break loop16;
                     }
                     §§push(§§pop().Length());
                     if(_loc18_)
                     {
                        §§push(Number(§§pop()));
                     }
                     loop21:
                     while(true)
                     {
                        var _loc14_:* = §§pop();
                        §§push(_loc14_);
                        if(!(_loc17_ && Boolean(param1)))
                        {
                           loop22:
                           while(true)
                           {
                              loop23:
                              while(true)
                              {
                                 while(true)
                                 {
                                    §§push(this.m_maxForce);
                                    if(!_loc17_)
                                    {
                                       if(§§pop() > §§pop())
                                       {
                                          if(!_loc17_)
                                          {
                                             §§push(this.m_impulse);
                                             if(!_loc18_)
                                             {
                                                break loop23;
                                             }
                                             §§push(this.m_maxForce);
                                             if(!(_loc17_ && Boolean(_loc3_)))
                                             {
                                                §§push(§§pop() / _loc14_);
                                             }
                                             §§pop().Multiply(§§pop());
                                             if(!_loc18_)
                                             {
                                                break;
                                             }
                                          }
                                       }
                                       §§push(this.m_impulse);
                                       if(!(_loc18_ || Boolean(_loc3_)))
                                       {
                                          break loop23;
                                       }
                                       §§push(§§pop().x);
                                       if(_loc17_ && Boolean(_loc3_))
                                       {
                                          break loop21;
                                       }
                                       §§push(_loc12_);
                                       if(!(_loc18_ || Boolean(this)))
                                       {
                                          break loop22;
                                       }
                                    }
                                    §§push(§§pop() - §§pop());
                                    if(_loc18_ || Boolean(_loc2_))
                                    {
                                       _loc10_ = §§pop();
                                       if(_loc18_)
                                       {
                                          §§push(this.m_impulse);
                                          break loop23;
                                       }
                                       break;
                                    }
                                 }
                                 §§goto(addr0474);
                              }
                              §§push(§§pop().y);
                              §§push(_loc13_);
                              if(_loc18_ || Boolean(_loc3_))
                              {
                                 break;
                              }
                              §§goto(addr047f);
                           }
                           _loc11_ = §§pop() - §§pop();
                           addr0474:
                           §§push(param1.dt);
                           if(!_loc17_)
                           {
                              addr047f:
                              §§push(§§pop() * _loc10_);
                              if(!_loc18_)
                              {
                                 break;
                              }
                           }
                        }
                        §§push(Number(§§pop()));
                        break;
                     }
                     var _loc15_:* = §§pop();
                     while(true)
                     {
                        §§push(param1.dt);
                        if(_loc18_)
                        {
                           §§push(§§pop() * _loc11_);
                           if(_loc17_)
                           {
                              break;
                           }
                        }
                        §§push(Number(§§pop()));
                        break;
                     }
                     var _loc16_:* = §§pop();
                     loop26:
                     while(true)
                     {
                        loop27:
                        while(true)
                        {
                           loop28:
                           while(true)
                           {
                              loop30:
                              while(true)
                              {
                                 loop31:
                                 while(true)
                                 {
                                    while(true)
                                    {
                                       if(_loc18_)
                                       {
                                          §§push(_loc2_.m_linearVelocity);
                                          if(!_loc18_)
                                          {
                                             break;
                                          }
                                          §§push(_loc2_.m_linearVelocity);
                                          if(_loc17_ && Boolean(_loc3_))
                                          {
                                             break loop31;
                                          }
                                          §§push(§§pop().x);
                                          if(!(_loc17_ && Boolean(_loc2_)))
                                          {
                                             §§push(_loc2_.m_invMass);
                                             if(_loc17_ && Boolean(_loc3_))
                                             {
                                                break loop28;
                                             }
                                             §§push(_loc15_);
                                             if(!_loc18_)
                                             {
                                                break loop30;
                                             }
                                             §§push(§§pop() * §§pop());
                                             if(!(_loc18_ || Boolean(param1)))
                                             {
                                                break loop28;
                                             }
                                             §§push(§§pop() + §§pop());
                                             if(!_loc18_)
                                             {
                                                break loop27;
                                             }
                                          }
                                          §§pop().x = §§pop();
                                          if(_loc17_)
                                          {
                                             break loop26;
                                          }
                                       }
                                       §§push(_loc2_.m_linearVelocity);
                                       break;
                                    }
                                    §§push(_loc2_.m_linearVelocity);
                                    break;
                                 }
                                 §§push(§§pop().y);
                                 if(_loc18_)
                                 {
                                    break loop27;
                                 }
                                 §§goto(addr0528);
                              }
                              §§goto(addr0527);
                           }
                           §§push(_loc16_);
                           break loop30;
                        }
                        §§push(_loc2_.m_invMass);
                        if(!(_loc17_ && Boolean(_loc2_)))
                        {
                           break loop28;
                        }
                        addr0528:
                        §§pop().y = §§pop() + §§pop();
                        addr0527:
                        if(!_loc17_)
                        {
                           §§push(_loc2_);
                           §§push(_loc2_.m_angularVelocity);
                           if(!_loc17_)
                           {
                              §§push(_loc2_.m_invI);
                              if(!_loc17_)
                              {
                                 §§push(_loc6_);
                                 if(_loc18_ || Boolean(_loc2_))
                                 {
                                    while(true)
                                    {
                                       §§push(_loc16_);
                                       if(_loc18_)
                                       {
                                          §§push(§§pop() * §§pop());
                                          if(_loc17_ && Boolean(_loc3_))
                                          {
                                             break;
                                          }
                                          §§push(_loc7_);
                                          if(_loc18_ || Boolean(param1))
                                          {
                                             §§push(§§pop() * _loc15_);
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
                        }
                        break;
                     }
                     return;
                  }
                  addr0280:
                  §§push(-§§pop());
                  §§push(_loc3_.col1.x);
                  if(!_loc17_)
                  {
                     §§push(§§pop() * _loc4_);
                  }
                  break loop11;
               }
               §§push(§§pop() + §§pop());
               break loop4;
            }
            §§push(§§pop() * §§pop());
            break loop3;
         }
         §§push(_loc7_);
         break loop2;
      }
      
      override public function SolvePositionConstraints() : Boolean
      {
         return true;
      }
   }
}

