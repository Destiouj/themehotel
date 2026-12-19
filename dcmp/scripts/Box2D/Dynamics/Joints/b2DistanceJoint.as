package Box2D.Dynamics.Joints
{
   import Box2D.Common.Math.b2Mat22;
   import Box2D.Common.Math.b2Math;
   import Box2D.Common.Math.b2Vec2;
   import Box2D.Common.b2Settings;
   import Box2D.Dynamics.b2Body;
   import Box2D.Dynamics.b2TimeStep;
   
   public class b2DistanceJoint extends b2Joint
   {
      
      public var m_localAnchor1:b2Vec2;
      
      public var m_localAnchor2:b2Vec2;
      
      public var m_u:b2Vec2;
      
      public var m_frequencyHz:Number;
      
      public var m_dampingRatio:Number;
      
      public var m_gamma:Number;
      
      public var m_bias:Number;
      
      public var m_impulse:Number;
      
      public var m_mass:Number;
      
      public var m_length:Number;
      
      public function b2DistanceJoint(param1:b2DistanceJointDef)
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         var _loc2_:b2Mat22 = null;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc5_)
               {
                  this.m_localAnchor1 = new b2Vec2();
                  if(_loc6_ && Boolean(_loc2_))
                  {
                     break;
                  }
                  this.m_localAnchor2 = new b2Vec2();
                  if(_loc6_ && Boolean(_loc3_))
                  {
                     break loop0;
                  }
               }
               this.m_u = new b2Vec2();
               super(param1);
               if(!(_loc6_ && Boolean(_loc3_)))
               {
                  this.m_localAnchor1.SetV(param1.localAnchor1);
                  this.m_localAnchor2.SetV(param1.localAnchor2);
                  break loop0;
               }
               §§goto(addr00d2);
            }
            this.m_frequencyHz = param1.frequencyHz;
            if(_loc5_ || Boolean(this))
            {
               this.m_dampingRatio = param1.dampingRatio;
               if(_loc5_ || Boolean(_loc3_))
               {
                  this.m_impulse = 0;
               }
            }
            addr00d2:
            this.m_gamma = 0;
            this.m_bias = 0;
            m_inv_dt = 0;
            return;
         }
         this.m_length = param1.length;
         break loop1;
      }
      
      override public function InitVelocityConstraints(param1:b2TimeStep) : void
      {
         §§push(false);
         var _loc20_:Boolean = true;
         var _loc21_:* = §§pop();
         var _loc2_:b2Mat22 = null;
         var _loc3_:Number = NaN;
         var _loc4_:b2Body = null;
         var _loc5_:b2Body = null;
         var _loc6_:* = NaN;
         var _loc8_:* = NaN;
         var _loc14_:* = NaN;
         var _loc15_:* = NaN;
         var _loc16_:* = NaN;
         var _loc17_:Number = NaN;
         var _loc18_:* = NaN;
         var _loc19_:Number = NaN;
         if(_loc20_ || Boolean(_loc2_))
         {
            m_inv_dt = param1.inv_dt;
         }
         _loc4_ = m_body1;
         _loc5_ = m_body2;
         _loc2_ = _loc4_.m_xf.R;
         loop0:
         while(true)
         {
            loop1:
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
                        if(!(_loc21_ && Boolean(param1)))
                        {
                           §§push(this.m_localAnchor1);
                           if(!(_loc20_ || Boolean(param1)))
                           {
                              break;
                           }
                           §§push(§§pop().x);
                           if(!(_loc21_ && Boolean(_loc2_)))
                           {
                              §§push(_loc4_.m_sweep);
                              if(_loc21_)
                              {
                                 break loop64;
                              }
                              §§push(§§pop().localCenter);
                              if(!(_loc20_ || Boolean(this)))
                              {
                                 break loop63;
                              }
                              §§push(§§pop().x);
                              if(_loc21_)
                              {
                                 break loop1;
                              }
                              §§push(§§pop() - §§pop());
                              if(!_loc20_)
                              {
                                 break loop0;
                              }
                           }
                           §§push(Number(§§pop()));
                           if(!_loc20_)
                           {
                              break loop0;
                           }
                           _loc6_ = §§pop();
                        }
                        §§push(this.m_localAnchor1);
                        break;
                     }
                     §§push(§§pop().y);
                     if(_loc20_)
                     {
                        §§push(_loc4_.m_sweep);
                        break;
                     }
                     §§goto(addr00e7);
                  }
                  §§push(§§pop().localCenter);
                  break;
               }
               §§push(§§pop().y);
               break;
            }
            §§push(§§pop() - §§pop());
            if(!_loc21_)
            {
               addr00e7:
               §§push(Number(§§pop()));
            }
            break;
         }
         var _loc7_:* = §§pop();
         while(true)
         {
            while(true)
            {
               if(_loc20_ || Boolean(param1))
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
                           while(true)
                           {
                              §§push(_loc2_.col1);
                              if(_loc20_ || Boolean(_loc2_))
                              {
                                 §§push(§§pop().x);
                                 if(!_loc20_)
                                 {
                                    break;
                                 }
                                 §§push(_loc6_);
                                 if(!(_loc20_ || Boolean(this)))
                                 {
                                    break loop59;
                                 }
                                 §§push(§§pop() * §§pop());
                                 §§push(_loc2_.col2);
                                 if(_loc21_ && Boolean(param1))
                                 {
                                    break loop61;
                                 }
                                 §§push(§§pop().x);
                                 if(_loc21_ && Boolean(param1))
                                 {
                                    break loop59;
                                 }
                                 §§push(_loc7_);
                                 if(!(_loc20_ || Boolean(this)))
                                 {
                                    break loop60;
                                 }
                                 §§push(§§pop() * §§pop());
                                 if(_loc21_)
                                 {
                                    break loop59;
                                 }
                                 _loc3_ = §§pop() + §§pop();
                                 if(_loc21_)
                                 {
                                    continue loop57;
                                 }
                                 §§push(_loc2_.col1);
                              }
                              §§push(§§pop().y);
                              §§push(_loc6_);
                              if(_loc20_ || Boolean(_loc3_))
                              {
                                 break loop59;
                              }
                              §§goto(addr0184);
                           }
                           §§goto(addr018e);
                        }
                        §§goto(addr017c);
                     }
                     §§goto(addr0187);
                  }
                  addr0187:
                  addr017c:
                  §§push(§§pop() * §§pop());
                  §§push(_loc2_.col2.y);
                  if(!_loc21_)
                  {
                     addr0184:
                     §§push(_loc7_);
                     break loop60;
                  }
                  §§push(§§pop() + §§pop());
                  if(_loc21_)
                  {
                     break;
                  }
                  addr018e:
                  §§push(Number(§§pop()));
                  if(!(_loc20_ || Boolean(this)))
                  {
                     break;
                  }
                  _loc7_ = §§pop();
                  if(_loc21_ && Boolean(_loc2_))
                  {
                     continue loop57;
                  }
               }
               §§push(_loc3_);
               if(!(_loc21_ && Boolean(this)))
               {
                  break;
               }
               addr01bd:
               _loc6_ = §§pop();
               continue loop57;
            }
            §§goto(addr01bd);
         }
         _loc2_ = _loc5_.m_xf.R;
         loop4:
         while(true)
         {
            while(true)
            {
               loop6:
               while(true)
               {
                  loop56:
                  while(true)
                  {
                     loop57:
                     while(true)
                     {
                        while(true)
                        {
                           if(_loc20_)
                           {
                              §§push(this.m_localAnchor2);
                              if(_loc21_)
                              {
                                 break;
                              }
                              §§push(§§pop().x);
                              if(_loc21_)
                              {
                                 break loop4;
                              }
                              §§push(_loc5_.m_sweep);
                              if(_loc21_)
                              {
                                 break loop57;
                              }
                              §§push(§§pop().localCenter);
                              if(_loc21_)
                              {
                                 break loop56;
                              }
                              §§push(§§pop().x);
                              if(_loc21_ && Boolean(_loc3_))
                              {
                                 break loop6;
                              }
                              §§push(§§pop() - §§pop());
                              if(!_loc20_)
                              {
                                 continue loop8;
                              }
                              §§push(Number(§§pop()));
                              if(!_loc20_)
                              {
                                 break loop4;
                              }
                              _loc8_ = §§pop();
                           }
                           §§push(this.m_localAnchor2);
                           break;
                        }
                        §§push(§§pop().y);
                        if(!_loc21_)
                        {
                           break loop4;
                        }
                        §§goto(addr022b);
                     }
                     §§goto(addr0220);
                  }
                  §§goto(addr0222);
               }
               §§goto(addr0224);
            }
            var _loc9_:* = §§pop();
            loop7:
            while(true)
            {
               loop8:
               while(true)
               {
                  loop9:
                  while(true)
                  {
                     if(_loc20_)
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
                                       while(true)
                                       {
                                          §§push(_loc2_.col1);
                                          if(_loc20_ || Boolean(_loc2_))
                                          {
                                             §§push(§§pop().x);
                                             if(_loc21_ && Boolean(_loc2_))
                                             {
                                                break;
                                             }
                                             §§push(_loc8_);
                                             if(!_loc20_)
                                             {
                                                break loop14;
                                             }
                                             §§push(§§pop() * §§pop());
                                             if(!(_loc20_ || Boolean(_loc3_)))
                                             {
                                                break loop13;
                                             }
                                             §§push(_loc2_.col2);
                                             if(_loc21_ && Boolean(_loc2_))
                                             {
                                                break loop12;
                                             }
                                             §§push(§§pop().x);
                                             if(!_loc21_)
                                             {
                                                §§push(_loc9_);
                                                if(_loc21_)
                                                {
                                                   break loop11;
                                                }
                                                §§push(§§pop() * §§pop());
                                             }
                                             _loc3_ = §§pop() + §§pop();
                                             if(_loc21_)
                                             {
                                                break loop10;
                                             }
                                             §§push(_loc2_.col1);
                                          }
                                          §§push(§§pop().y);
                                          break;
                                       }
                                       §§push(§§pop() * _loc8_);
                                       break loop13;
                                    }
                                    §§goto(addr02a4);
                                 }
                                 §§push(_loc2_.col2);
                                 break;
                              }
                              addr02a4:
                              §§push(§§pop().y);
                              §§push(_loc9_);
                              break;
                           }
                           §§push(§§pop() * §§pop());
                           if(_loc21_)
                           {
                              break loop9;
                           }
                           §§push(§§pop() + §§pop());
                           if(_loc20_ || Boolean(_loc2_))
                           {
                              §§push(Number(§§pop()));
                              if(!(_loc21_ && Boolean(_loc3_)))
                              {
                                 _loc9_ = §§pop();
                                 if(_loc20_)
                                 {
                                    break;
                                 }
                                 break loop7;
                              }
                              break loop8;
                           }
                           §§goto(addr02da);
                        }
                        §§push(_loc3_);
                        if(_loc20_)
                        {
                           addr02da:
                           §§push(Number(§§pop()));
                           if(_loc21_ && Boolean(_loc2_))
                           {
                              break loop8;
                           }
                        }
                        _loc8_ = §§pop();
                        if(_loc21_)
                        {
                           break loop7;
                        }
                     }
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
                                    §§push(this.m_u);
                                    if(!_loc21_)
                                    {
                                       §§push(_loc5_.m_sweep);
                                       if(_loc21_)
                                       {
                                          break;
                                       }
                                       §§push(§§pop().c);
                                       if(!(_loc20_ || Boolean(this)))
                                       {
                                          break loop19;
                                       }
                                       §§push(§§pop().x);
                                       §§push(_loc8_);
                                       if(!_loc21_)
                                       {
                                          §§push(§§pop() + §§pop());
                                          §§push(_loc4_.m_sweep);
                                          if(!(_loc20_ || Boolean(param1)))
                                          {
                                             break loop18;
                                          }
                                          §§push(§§pop().c);
                                          if(!_loc20_)
                                          {
                                             break loop17;
                                          }
                                          §§push(§§pop().x);
                                          if(!(_loc21_ && Boolean(param1)))
                                          {
                                             §§push(§§pop() - §§pop());
                                             §§push(_loc6_);
                                             if(!_loc20_)
                                             {
                                                break loop16;
                                             }
                                          }
                                       }
                                       §§pop().x = §§pop() - §§pop();
                                       if(_loc21_)
                                       {
                                          break loop7;
                                       }
                                       §§push(this.m_u);
                                    }
                                    §§push(_loc5_.m_sweep);
                                    break;
                                 }
                                 §§push(§§pop().c);
                                 break;
                              }
                              §§push(§§pop().y);
                              §§push(_loc9_);
                              if(!_loc21_)
                              {
                                 break loop16;
                              }
                              §§goto(addr0398);
                           }
                           §§goto(addr0383);
                        }
                        addr0398:
                        §§push(§§pop().y);
                        if(!(_loc21_ && Boolean(param1)))
                        {
                           §§push(§§pop() - §§pop());
                           §§push(_loc7_);
                        }
                        §§goto(addr0399);
                     }
                     addr0399:
                     §§push(§§pop() + §§pop());
                     if(_loc20_ || Boolean(_loc2_))
                     {
                        addr0383:
                        §§push(_loc4_.m_sweep.c);
                        break loop17;
                     }
                     §§pop().y = §§pop();
                     break loop7;
                  }
                  var _loc10_:* = §§pop();
                  loop21:
                  while(true)
                  {
                     loop22:
                     while(true)
                     {
                        loop53:
                        while(true)
                        {
                           while(true)
                           {
                              if(!(_loc21_ && Boolean(_loc3_)))
                              {
                                 §§push(b2Settings.b2_linearSlop);
                                 if(_loc21_)
                                 {
                                    break;
                                 }
                                 while(true)
                                 {
                                    if(§§pop() > §§pop())
                                    {
                                       if(!(_loc21_ && Boolean(_loc3_)))
                                       {
                                          §§push(this.m_u);
                                          if(_loc21_)
                                          {
                                             addr040c:
                                             §§pop().SetZero();
                                             break;
                                          }
                                          §§pop().Multiply(1 / _loc10_);
                                          if(_loc21_)
                                          {
                                             break;
                                          }
                                       }
                                       break;
                                    }
                                    §§push(this.m_u);
                                    §§goto(addr040c);
                                 }
                                 §§push(_loc6_);
                                 if(!_loc20_)
                                 {
                                    break loop53;
                                 }
                                 §§push(this.m_u.y);
                                 if(_loc21_)
                                 {
                                    break loop22;
                                 }
                                 §§push(§§pop() * §§pop());
                                 if(!(_loc20_ || Boolean(param1)))
                                 {
                                    break loop21;
                                 }
                              }
                              §§push(_loc7_);
                              if(!_loc21_)
                              {
                                 break;
                              }
                              break loop22;
                           }
                           §§push(§§pop() * this.m_u.x);
                           break loop22;
                        }
                        §§push(Number(§§pop()));
                        break loop21;
                     }
                     §§push(§§pop() - §§pop());
                     if(!(_loc21_ && Boolean(this)))
                     {
                        break loop53;
                     }
                     break;
                  }
                  var _loc11_:* = §§pop();
                  loop23:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(_loc8_);
                        if(_loc20_ || Boolean(param1))
                        {
                           §§push(this.m_u.y);
                           if(_loc21_)
                           {
                              break;
                           }
                           §§push(§§pop() * §§pop());
                           if(_loc21_)
                           {
                              break loop23;
                           }
                        }
                        §§push(_loc9_);
                        if(!_loc21_)
                        {
                           break;
                        }
                        addr0493:
                        §§push(§§pop() - §§pop());
                        if(!_loc21_)
                        {
                           §§push(Number(§§pop()));
                        }
                        break loop23;
                     }
                     §§goto(addr0493);
                  }
                  var _loc12_:* = §§pop();
                  loop25:
                  while(true)
                  {
                     §§push(_loc4_.m_invMass);
                     if(!(_loc21_ && Boolean(_loc2_)))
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
                                 §§push(_loc4_.m_invI);
                                 §§push(_loc11_);
                                 if(_loc20_ || Boolean(this))
                                 {
                                    while(true)
                                    {
                                       §§push(§§pop() * §§pop());
                                       if(!_loc21_)
                                       {
                                          §§push(_loc11_);
                                          if(_loc21_)
                                          {
                                             break;
                                          }
                                          §§push(§§pop() + §§pop() * §§pop());
                                          if(_loc21_ && Boolean(_loc3_))
                                          {
                                             break loop25;
                                          }
                                          §§push(§§pop() + _loc5_.m_invMass);
                                          if(_loc21_ && Boolean(this))
                                          {
                                             break loop28;
                                          }
                                          §§push(_loc5_.m_invI);
                                          if(!(_loc20_ || Boolean(this)))
                                          {
                                             break loop27;
                                          }
                                       }
                                       §§push(_loc12_);
                                       if(_loc20_ || Boolean(_loc2_))
                                       {
                                          break;
                                       }
                                       break loop26;
                                    }
                                 }
                                 §§push(§§pop() * §§pop());
                                 §§push(_loc12_);
                                 break loop26;
                              }
                           }
                           §§push(§§pop() + §§pop());
                           if(!_loc21_)
                           {
                              break loop28;
                           }
                           break loop25;
                        }
                        §§push(§§pop() * §§pop());
                        break loop27;
                     }
                     §§push(Number(§§pop()));
                     break;
                  }
                  var _loc13_:* = §§pop();
                  this.m_mass = 1 / _loc13_;
                  loop30:
                  while(true)
                  {
                     loop31:
                     while(true)
                     {
                        loop32:
                        while(true)
                        {
                           while(true)
                           {
                              if(!(_loc21_ && Boolean(_loc3_)))
                              {
                                 §§push(this.m_frequencyHz);
                                 §§push(0);
                                 if(!(_loc21_ && Boolean(_loc3_)))
                                 {
                                    if(§§pop() > §§pop())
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
                                                loop51:
                                                while(true)
                                                {
                                                   while(true)
                                                   {
                                                      §§push(_loc10_);
                                                      if(!_loc21_)
                                                      {
                                                         §§push(§§pop() - this.m_length);
                                                         if(_loc20_ || Boolean(this))
                                                         {
                                                            §§push(Number(§§pop()));
                                                            if(!(_loc20_ || Boolean(_loc3_)))
                                                            {
                                                               break;
                                                            }
                                                            _loc14_ = §§pop();
                                                            if(!(_loc20_ || Boolean(_loc3_)))
                                                            {
                                                               break loop51;
                                                            }
                                                            §§push(2);
                                                            if(_loc21_ && Boolean(param1))
                                                            {
                                                               break loop48;
                                                            }
                                                            §§push(§§pop() * Math.PI);
                                                            if(_loc21_ && Boolean(this))
                                                            {
                                                               break loop47;
                                                            }
                                                            §§push(§§pop() * this.m_frequencyHz);
                                                         }
                                                         §§push(Number(§§pop()));
                                                         if(!(_loc20_ || Boolean(param1)))
                                                         {
                                                            break loop46;
                                                         }
                                                      }
                                                      _loc15_ = §§pop();
                                                      break loop51;
                                                   }
                                                   §§goto(addr05dd);
                                                }
                                                §§push(2);
                                                break;
                                             }
                                             §§push(§§pop() * this.m_mass * this.m_dampingRatio);
                                             if(_loc20_)
                                             {
                                                addr05dd:
                                                §§push(§§pop() * _loc15_);
                                             }
                                             _loc16_ = §§pop();
                                             §§push(this.m_mass);
                                             break loop46;
                                          }
                                          §§push(§§pop() * _loc15_);
                                          if(_loc21_)
                                          {
                                             break loop31;
                                          }
                                          _loc17_ = §§pop();
                                          §§push(this);
                                          §§push(1);
                                          §§push(param1.dt);
                                          if(_loc20_ || Boolean(_loc2_))
                                          {
                                             §§push(_loc16_);
                                             if(!_loc21_)
                                             {
                                                §§push(param1.dt);
                                                if(_loc20_)
                                                {
                                                   §§push(§§pop() * _loc17_);
                                                }
                                                §§push(§§pop() + §§pop());
                                             }
                                             §§push(§§pop() * §§pop());
                                          }
                                          §§pop().m_gamma = §§pop() / §§pop();
                                          if(_loc21_)
                                          {
                                             break loop30;
                                          }
                                          loop49:
                                          while(true)
                                          {
                                             while(true)
                                             {
                                                §§push(this);
                                                §§push(_loc14_);
                                                if(_loc20_)
                                                {
                                                   §§push(param1.dt);
                                                   if(_loc21_ && Boolean(_loc3_))
                                                   {
                                                      break;
                                                   }
                                                   §§push(§§pop() * §§pop());
                                                   if(!_loc20_)
                                                   {
                                                      break loop49;
                                                   }
                                                   §§push(_loc17_);
                                                   if(_loc21_)
                                                   {
                                                      break;
                                                   }
                                                   §§push(§§pop() * §§pop());
                                                   if(!_loc20_)
                                                   {
                                                      break loop49;
                                                   }
                                                }
                                                §§push(this.m_gamma);
                                                break;
                                             }
                                             §§push(§§pop() * §§pop());
                                             break;
                                          }
                                          §§pop().m_bias = §§pop();
                                       }
                                       §§push(§§pop() * _loc15_);
                                       break loop47;
                                    }
                                    break loop32;
                                 }
                                 break;
                              }
                              §§push(this);
                              §§push(1);
                              §§push(_loc13_);
                              if(!(_loc21_ && Boolean(_loc3_)))
                              {
                                 §§push(§§pop() + this.m_gamma);
                              }
                              §§pop().m_mass = §§pop() / §§pop();
                              break loop32;
                           }
                           §§push(§§pop() * §§pop());
                           if(!_loc21_)
                           {
                              break loop31;
                           }
                           continue loop36;
                        }
                        if(!param1.warmStarting)
                        {
                           this.m_impulse = 0;
                           break loop30;
                        }
                        §§push(this);
                        §§push(this.m_impulse);
                        if(!(_loc21_ && Boolean(param1)))
                        {
                           §§push(§§pop() * param1.dtRatio);
                        }
                        §§pop().m_impulse = §§pop();
                        §§push(this.m_impulse);
                        §§push(this.m_u);
                        if(!_loc21_)
                        {
                           §§push(§§pop().x);
                           break loop45;
                        }
                        §§goto(addr06cc);
                     }
                     while(true)
                     {
                        §§push(Number(§§pop()));
                        if(_loc20_)
                        {
                           _loc18_ = §§pop();
                           §§push(this.m_impulse);
                           if(!_loc20_)
                           {
                              break;
                           }
                        }
                        addr06cc:
                        §§push(§§pop() * this.m_u.y);
                        break;
                     }
                     _loc19_ = §§pop();
                     loop34:
                     while(true)
                     {
                        loop35:
                        while(true)
                        {
                           loop36:
                           while(true)
                           {
                              loop37:
                              while(true)
                              {
                                 §§push(_loc4_.m_linearVelocity);
                                 if(_loc20_)
                                 {
                                    loop40:
                                    while(true)
                                    {
                                       loop41:
                                       while(true)
                                       {
                                          while(true)
                                          {
                                             §§push(_loc4_.m_linearVelocity);
                                             if(_loc20_ || Boolean(this))
                                             {
                                                §§push(§§pop().x);
                                                §§push(_loc4_.m_invMass);
                                                §§push(_loc18_);
                                                if(_loc21_ && Boolean(param1))
                                                {
                                                   break loop36;
                                                }
                                                §§push(§§pop() * §§pop());
                                                if(_loc21_ && Boolean(this))
                                                {
                                                   break;
                                                }
                                                §§pop().x = §§pop() - §§pop();
                                                §§push(_loc4_.m_linearVelocity);
                                                if(!(_loc20_ || Boolean(_loc3_)))
                                                {
                                                   break loop41;
                                                }
                                                §§push(_loc4_.m_linearVelocity);
                                                if(!_loc20_)
                                                {
                                                   break loop40;
                                                }
                                             }
                                             while(true)
                                             {
                                                §§push(§§pop().y);
                                                §§push(_loc4_.m_invMass);
                                                if(!(_loc21_ && Boolean(this)))
                                                {
                                                   §§push(_loc19_);
                                                   if(!(_loc20_ || Boolean(_loc2_)))
                                                   {
                                                      break;
                                                   }
                                                   §§push(§§pop() * §§pop());
                                                   if(!_loc20_)
                                                   {
                                                      break loop35;
                                                   }
                                                }
                                                §§push(§§pop() - §§pop());
                                                if(!(_loc21_ && Boolean(_loc2_)))
                                                {
                                                   §§pop().y = §§pop();
                                                   if(!_loc21_)
                                                   {
                                                      §§push(_loc4_);
                                                      §§push(_loc4_.m_angularVelocity);
                                                      if(_loc20_ || Boolean(_loc2_))
                                                      {
                                                         §§push(_loc4_.m_invI);
                                                         if(!(_loc21_ && Boolean(param1)))
                                                         {
                                                            §§push(_loc6_);
                                                            if(!(_loc21_ && Boolean(this)))
                                                            {
                                                               while(true)
                                                               {
                                                                  §§push(_loc19_);
                                                                  if(_loc20_)
                                                                  {
                                                                     §§push(§§pop() * §§pop());
                                                                     if(_loc21_)
                                                                     {
                                                                        break;
                                                                     }
                                                                     §§push(_loc7_);
                                                                     if(!_loc21_)
                                                                     {
                                                                        §§push(§§pop() * _loc18_);
                                                                     }
                                                                  }
                                                                  §§push(§§pop() - §§pop());
                                                                  break;
                                                               }
                                                            }
                                                            §§push(§§pop() * §§pop());
                                                         }
                                                         §§push(§§pop() - §§pop());
                                                      }
                                                      §§pop().m_angularVelocity = §§pop();
                                                      §§push(_loc5_.m_linearVelocity);
                                                      if(!_loc21_)
                                                      {
                                                         break loop41;
                                                      }
                                                      addr0809:
                                                      §§push(_loc5_.m_linearVelocity);
                                                      break loop37;
                                                   }
                                                   break loop34;
                                                }
                                                §§goto(addr07e7);
                                             }
                                             §§goto(addr07fb);
                                          }
                                          §§goto(addr07fc);
                                       }
                                       §§push(_loc5_.m_linearVelocity);
                                       if(!(_loc21_ && Boolean(_loc3_)))
                                       {
                                          break;
                                       }
                                       break loop37;
                                    }
                                    addr07e7:
                                    §§push(§§pop().x);
                                    §§push(_loc5_.m_invMass);
                                    §§push(_loc18_);
                                    if(_loc21_ && Boolean(_loc3_))
                                    {
                                       break loop36;
                                    }
                                    addr07fc:
                                    §§pop().x = §§pop() + §§pop() * §§pop();
                                    addr07fb:
                                    if(!_loc20_)
                                    {
                                       break loop34;
                                    }
                                    §§push(_loc5_.m_linearVelocity);
                                 }
                                 §§goto(addr0809);
                              }
                              §§push(§§pop().y);
                              if(!_loc21_)
                              {
                                 §§push(_loc5_.m_invMass);
                                 if(!(_loc21_ && Boolean(this)))
                                 {
                                    break loop35;
                                 }
                                 §§goto(addr082a);
                              }
                              §§goto(addr082b);
                           }
                           addr082b:
                           §§pop().y = §§pop() + §§pop() * §§pop();
                           addr082a:
                           if(!(_loc21_ && Boolean(_loc2_)))
                           {
                              §§push(_loc5_);
                              §§push(_loc5_.m_angularVelocity);
                              if(!(_loc21_ && Boolean(_loc3_)))
                              {
                                 §§push(_loc5_.m_invI);
                                 if(_loc20_)
                                 {
                                    loop38:
                                    while(true)
                                    {
                                       while(true)
                                       {
                                          §§push(_loc8_);
                                          if(_loc20_ || Boolean(param1))
                                          {
                                             §§push(_loc19_);
                                             if(!_loc20_)
                                             {
                                                break;
                                             }
                                             §§push(§§pop() * §§pop());
                                             if(!_loc20_)
                                             {
                                                break loop38;
                                             }
                                          }
                                          §§push(_loc9_);
                                          if(!_loc21_)
                                          {
                                             §§push(§§pop() * _loc18_);
                                          }
                                          break;
                                       }
                                       §§push(§§pop() - §§pop());
                                       break;
                                    }
                                 }
                                 §§push(§§pop() + §§pop());
                              }
                              §§pop().m_angularVelocity = §§pop();
                           }
                           break loop34;
                        }
                        §§push(_loc19_);
                        break loop36;
                     }
                     break;
                  }
                  return;
               }
               var _temp_4:* = §§pop();
               §§push(_temp_4);
               §§push(_temp_4);
               break loop9;
            }
            §§push(Math.sqrt(this.m_u.x * this.m_u.x + this.m_u.y * this.m_u.y));
            break loop8;
         }
         addr0224:
         addr0222:
         addr0220:
         §§push(§§pop() - _loc5_.m_sweep.localCenter.y);
         if(_loc20_)
         {
            addr022b:
            §§push(Number(§§pop()));
         }
         break loop5;
      }
      
      override public function SolveVelocityConstraints(param1:b2TimeStep) : void
      {
         §§push(false);
         var _loc18_:Boolean = true;
         var _loc19_:* = §§pop();
         var _loc2_:b2Mat22 = null;
         var _loc3_:b2Body = m_body1;
         var _loc4_:b2Body = m_body2;
         _loc2_ = _loc3_.m_xf.R;
         while(true)
         {
            §§push(this.m_localAnchor1.x);
            if(!(_loc19_ && Boolean(param1)))
            {
               §§push(§§pop() - _loc3_.m_sweep.localCenter.x);
               if(_loc19_ && Boolean(_loc3_))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc5_:* = §§pop();
         §§push(this.m_localAnchor1.y);
         if(!_loc19_)
         {
            §§push(§§pop() - _loc3_.m_sweep.localCenter.y);
            if(!_loc19_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc6_:* = §§pop();
         loop1:
         while(true)
         {
            while(true)
            {
               §§push(_loc2_.col1.x);
               if(_loc18_ || Boolean(_loc2_))
               {
                  §§push(_loc5_);
                  if(!_loc18_)
                  {
                     break;
                  }
                  §§push(§§pop() * §§pop());
                  if(_loc19_ && Boolean(this))
                  {
                     break loop1;
                  }
               }
               §§push(_loc2_.col2.x);
               if(_loc18_)
               {
                  §§push(§§pop() * _loc6_);
               }
               break;
            }
            §§push(§§pop() + §§pop());
            if(!_loc19_)
            {
               break;
            }
            §§goto(addr00b5);
         }
         addr00b5:
         var _loc7_:Number = §§pop();
         if(_loc18_ || Boolean(_loc3_))
         {
            loop3:
            while(true)
            {
               while(true)
               {
                  §§push(_loc2_.col1.y);
                  if(_loc18_ || Boolean(_loc3_))
                  {
                     §§push(_loc5_);
                     if(!_loc18_)
                     {
                        break;
                     }
                     §§push(§§pop() * §§pop());
                     if(!(_loc18_ || Boolean(param1)))
                     {
                        break loop3;
                     }
                  }
                  §§push(_loc2_.col2.y);
                  if(!(_loc19_ && Boolean(_loc2_)))
                  {
                     §§push(§§pop() * _loc6_);
                  }
                  break;
               }
               §§push(§§pop() + §§pop());
               if(!(_loc18_ || Boolean(_loc2_)))
               {
                  break;
               }
               §§push(Number(§§pop()));
               if(_loc19_ && Boolean(_loc2_))
               {
                  break;
               }
               _loc6_ = §§pop();
               if(!(_loc19_ && Boolean(this)))
               {
                  §§push(_loc7_);
                  if(_loc18_ || Boolean(_loc2_))
                  {
                     §§push(Number(§§pop()));
                  }
                  break;
               }
            }
            _loc5_ = §§pop();
         }
         _loc2_ = _loc4_.m_xf.R;
         while(true)
         {
            §§push(this.m_localAnchor2.x);
            if(!_loc19_)
            {
               §§push(§§pop() - _loc4_.m_sweep.localCenter.x);
               if(_loc19_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc8_:* = §§pop();
         §§push(this.m_localAnchor2.y);
         if(_loc18_ || Boolean(param1))
         {
            §§push(§§pop() - _loc4_.m_sweep.localCenter.y);
            if(_loc18_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc9_:* = §§pop();
         loop6:
         while(true)
         {
            loop7:
            while(true)
            {
               loop31:
               while(true)
               {
                  loop32:
                  while(true)
                  {
                     if(_loc18_ || Boolean(this))
                     {
                        loop33:
                        while(true)
                        {
                           loop34:
                           while(true)
                           {
                              while(true)
                              {
                                 §§push(_loc2_.col1);
                                 if(!_loc19_)
                                 {
                                    §§push(§§pop().x);
                                    §§push(_loc8_);
                                    if(_loc19_)
                                    {
                                       break loop7;
                                    }
                                    §§push(§§pop() * §§pop());
                                    §§push(_loc2_.col2);
                                    if(_loc19_ && Boolean(_loc3_))
                                    {
                                       break;
                                    }
                                    §§push(§§pop().x);
                                    §§push(_loc9_);
                                    if(!(_loc18_ || Boolean(_loc3_)))
                                    {
                                       break loop31;
                                    }
                                    §§push(§§pop() + §§pop() * §§pop());
                                    if(!_loc18_)
                                    {
                                       break loop34;
                                    }
                                    _loc7_ = §§pop();
                                    if(_loc19_ && Boolean(this))
                                    {
                                       break loop33;
                                    }
                                    §§push(_loc2_.col1);
                                 }
                                 §§push(§§pop().y);
                                 if(_loc18_ || Boolean(_loc3_))
                                 {
                                    §§push(§§pop() * _loc8_);
                                 }
                                 §§push(_loc2_.col2);
                                 break;
                              }
                              §§push(§§pop().y);
                              if(_loc19_)
                              {
                                 break loop32;
                              }
                              §§push(_loc9_);
                              if(!(_loc18_ || Boolean(param1)))
                              {
                                 break loop31;
                              }
                              §§push(§§pop() * §§pop());
                              if(_loc19_)
                              {
                                 break loop7;
                              }
                              §§push(§§pop() + §§pop());
                              if(_loc19_)
                              {
                                 break loop6;
                              }
                              _loc9_ = Number(§§pop());
                              if(_loc18_ || Boolean(param1))
                              {
                                 break loop33;
                              }
                           }
                           _loc8_ = §§pop();
                        }
                        §§push(_loc7_);
                        if(!_loc19_)
                        {
                           §§push(Number(§§pop()));
                           if(!_loc19_)
                           {
                              break loop34;
                           }
                           break loop6;
                        }
                        break loop34;
                     }
                     §§push(_loc3_.m_linearVelocity.x);
                     break loop6;
                  }
                  §§goto(addr0262);
               }
               §§goto(addr0261);
            }
            §§goto(addr025f);
         }
         §§push(_loc3_.m_angularVelocity);
         if(!_loc19_)
         {
            break loop7;
         }
         addr025f:
         addr0261:
         addr0262:
         §§push(§§pop() + §§pop() * _loc6_);
         if(_loc18_)
         {
            §§push(Number(§§pop()));
         }
         var _loc10_:* = §§pop();
         while(true)
         {
            §§push(_loc3_.m_linearVelocity.y);
            if(!(_loc19_ && Boolean(_loc3_)))
            {
               §§push(_loc3_.m_angularVelocity);
               if(!(_loc19_ && Boolean(param1)))
               {
                  §§push(§§pop() * _loc5_);
               }
               §§push(§§pop() + §§pop());
               if(_loc19_ && Boolean(this))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc11_:* = §§pop();
         §§push(_loc4_.m_linearVelocity.x);
         if(_loc18_ || Boolean(_loc2_))
         {
            while(true)
            {
               §§push(_loc4_.m_angularVelocity);
               if(_loc18_)
               {
                  §§push(-§§pop());
                  if(!_loc18_)
                  {
                     break;
                  }
               }
               §§push(§§pop() * _loc9_);
               break;
            }
            §§push(§§pop() + §§pop());
            if(!(_loc19_ && Boolean(param1)))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc12_:* = §§pop();
         while(true)
         {
            §§push(_loc4_.m_linearVelocity.y);
            if(_loc18_ || Boolean(this))
            {
               §§push(_loc4_.m_angularVelocity);
               if(_loc18_ || Boolean(this))
               {
                  §§push(§§pop() * _loc8_);
               }
               §§push(§§pop() + §§pop());
               if(!_loc18_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc13_:* = §§pop();
         §§push(this.m_u.x);
         if(_loc18_ || Boolean(_loc3_))
         {
            loop11:
            while(true)
            {
               §§push(_loc12_);
               if(_loc18_ || Boolean(this))
               {
                  while(true)
                  {
                     §§push(_loc10_);
                     if(_loc18_ || Boolean(param1))
                     {
                        §§push(§§pop() - §§pop());
                        if(!_loc19_)
                        {
                           §§push(§§pop() * §§pop());
                           if(!_loc18_)
                           {
                              break loop11;
                           }
                           §§push(this.m_u.y);
                           if(_loc19_)
                           {
                              break;
                           }
                        }
                        §§push(_loc13_);
                        if(!_loc19_)
                        {
                           §§push(§§pop() - _loc11_);
                        }
                     }
                     §§push(§§pop() * §§pop());
                     break;
                  }
               }
               §§push(§§pop() + §§pop());
               if(!(_loc19_ && Boolean(this)))
               {
                  break;
               }
            }
         }
         var _loc14_:* = §§pop();
         while(true)
         {
            §§push(this.m_mass);
            if(_loc18_)
            {
               §§push(-§§pop());
               if(!(_loc18_ || Boolean(_loc3_)))
               {
                  break;
               }
            }
            loop14:
            while(true)
            {
               while(true)
               {
                  §§push(_loc14_);
                  if(_loc18_)
                  {
                     §§push(this.m_bias);
                     if(_loc19_ && Boolean(_loc2_))
                     {
                        break;
                     }
                     §§push(§§pop() + §§pop());
                     if(!(_loc18_ || Boolean(this)))
                     {
                        break loop14;
                     }
                  }
                  §§push(this.m_gamma);
                  if(!_loc19_)
                  {
                     break;
                  }
                  addr03dd:
                  §§push(§§pop() + §§pop());
                  break loop14;
               }
               §§goto(addr03dd);
            }
            §§push(§§pop() * §§pop());
            if(_loc18_)
            {
               break;
            }
            addr03e6:
            var _loc15_:* = §§pop();
            if(_loc18_)
            {
               §§push(this);
               §§push(this.m_impulse);
               if(_loc18_ || Boolean(this))
               {
                  §§push(§§pop() + _loc15_);
               }
               §§pop().m_impulse = §§pop();
            }
            while(true)
            {
               §§push(_loc15_);
               if(_loc18_)
               {
                  §§push(§§pop() * this.m_u.x);
                  if(_loc19_ && Boolean(param1))
                  {
                     break;
                  }
               }
               §§push(Number(§§pop()));
               break;
            }
            var _loc16_:* = §§pop();
            §§push(_loc15_);
            if(!_loc19_)
            {
               §§push(§§pop() * this.m_u.y);
               if(_loc18_ || Boolean(_loc2_))
               {
                  §§push(Number(§§pop()));
               }
            }
            var _loc17_:* = §§pop();
            loop17:
            while(true)
            {
               loop18:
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
                              §§push(_loc3_.m_linearVelocity);
                              if(_loc18_)
                              {
                                 loop25:
                                 while(true)
                                 {
                                    loop26:
                                    while(true)
                                    {
                                       loop27:
                                       while(true)
                                       {
                                          while(true)
                                          {
                                             §§push(_loc3_.m_linearVelocity);
                                             if(_loc18_)
                                             {
                                                §§push(§§pop().x);
                                                if(!_loc18_)
                                                {
                                                   break;
                                                }
                                                §§push(_loc3_.m_invMass);
                                                §§push(_loc16_);
                                                if(_loc18_)
                                                {
                                                   §§push(§§pop() * §§pop());
                                                   if(!_loc18_)
                                                   {
                                                      break loop27;
                                                   }
                                                   §§pop().x = §§pop() - §§pop();
                                                   §§push(_loc3_.m_linearVelocity);
                                                   if(!(_loc18_ || Boolean(this)))
                                                   {
                                                      break loop25;
                                                   }
                                                   §§push(_loc3_.m_linearVelocity);
                                                   if(!_loc18_)
                                                   {
                                                      break loop23;
                                                   }
                                                   §§push(§§pop().y);
                                                   if(_loc19_ && Boolean(_loc2_))
                                                   {
                                                      break loop22;
                                                   }
                                                   §§push(_loc3_.m_invMass);
                                                   §§push(_loc17_);
                                                   if(_loc19_ && Boolean(this))
                                                   {
                                                      break loop26;
                                                   }
                                                }
                                                §§push(§§pop() * §§pop());
                                                if(!_loc18_)
                                                {
                                                   break loop21;
                                                }
                                                §§pop().y = §§pop() - §§pop();
                                                if(_loc19_ && Boolean(_loc3_))
                                                {
                                                   break loop18;
                                                }
                                                §§push(_loc3_);
                                                §§push(_loc3_.m_angularVelocity);
                                                if(!(_loc19_ && Boolean(_loc3_)))
                                                {
                                                   §§push(_loc3_.m_invI);
                                                   if(!(_loc19_ && Boolean(param1)))
                                                   {
                                                      §§push(_loc5_);
                                                      if(_loc18_)
                                                      {
                                                         loop29:
                                                         while(true)
                                                         {
                                                            while(true)
                                                            {
                                                               §§push(_loc17_);
                                                               if(!_loc19_)
                                                               {
                                                                  §§push(§§pop() * §§pop());
                                                                  if(_loc19_)
                                                                  {
                                                                     break;
                                                                  }
                                                                  §§push(_loc6_);
                                                                  if(_loc19_ && Boolean(_loc3_))
                                                                  {
                                                                     break loop29;
                                                                  }
                                                               }
                                                               §§push(§§pop() * _loc16_);
                                                               break loop29;
                                                            }
                                                         }
                                                         §§push(§§pop() - §§pop());
                                                         break loop30;
                                                      }
                                                      §§push(§§pop() * §§pop());
                                                   }
                                                   §§push(§§pop() - §§pop());
                                                }
                                                §§pop().m_angularVelocity = §§pop();
                                                if(!_loc18_)
                                                {
                                                   break loop17;
                                                }
                                                §§push(_loc4_.m_linearVelocity);
                                                if(!(_loc18_ || Boolean(this)))
                                                {
                                                   break loop25;
                                                }
                                                §§push(_loc4_.m_linearVelocity);
                                                if(_loc19_)
                                                {
                                                   break loop23;
                                                }
                                             }
                                             §§push(§§pop().x);
                                             §§push(_loc4_.m_invMass);
                                             §§push(_loc16_);
                                             if(_loc18_ || Boolean(_loc2_))
                                             {
                                                break loop26;
                                             }
                                             break loop24;
                                          }
                                          §§pop().x = §§pop();
                                          if(!(_loc19_ && Boolean(param1)))
                                          {
                                             §§push(_loc4_.m_linearVelocity);
                                             break loop25;
                                          }
                                          break loop17;
                                       }
                                       §§push(§§pop() + §§pop());
                                       break loop28;
                                    }
                                    §§push(§§pop() * §§pop());
                                    break loop27;
                                 }
                              }
                              break loop25;
                           }
                           §§push(§§pop() * §§pop());
                           break loop21;
                        }
                        §§push(§§pop().y);
                        if(_loc18_)
                        {
                           §§push(_loc4_.m_invMass);
                           §§push(_loc17_);
                           break loop24;
                        }
                        break;
                     }
                     §§pop().y = §§pop();
                     break loop17;
                  }
                  §§push(§§pop() + §§pop());
                  break loop22;
               }
               return;
            }
            §§push(_loc4_);
            §§push(_loc4_.m_angularVelocity);
            if(_loc18_)
            {
               §§push(_loc4_.m_invI);
               if(!_loc19_)
               {
                  loop19:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(_loc8_);
                        if(!(_loc19_ && Boolean(_loc2_)))
                        {
                           §§push(_loc17_);
                           if(_loc19_ && Boolean(_loc3_))
                           {
                              break;
                           }
                           §§push(§§pop() * §§pop());
                           if(_loc19_ && Boolean(this))
                           {
                              break loop19;
                           }
                        }
                        §§push(_loc9_);
                        if(!(_loc19_ && Boolean(_loc3_)))
                        {
                           break;
                        }
                        addr05e5:
                        §§push(§§pop() - §§pop());
                        break loop19;
                     }
                     §§goto(addr05e5);
                  }
               }
               §§push(§§pop() + §§pop());
            }
            §§pop().m_angularVelocity = §§pop();
            break loop18;
         }
         §§goto(addr03e6);
      }
      
      override public function SolvePositionConstraints() : Boolean
      {
         §§push(false);
         var _loc16_:Boolean = true;
         var _loc17_:* = §§pop();
         var _loc1_:b2Mat22 = null;
         if(!_loc17_)
         {
            if(this.m_frequencyHz > 0)
            {
               if(!(_loc17_ && Boolean(_loc1_)))
               {
                  return true;
               }
            }
         }
         var _loc2_:b2Body = m_body1;
         var _loc3_:b2Body = m_body2;
         _loc1_ = _loc2_.m_xf.R;
         §§push(this.m_localAnchor1.x);
         if(_loc16_)
         {
            §§push(§§pop() - _loc2_.m_sweep.localCenter.x);
            if(!_loc17_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc4_:* = §§pop();
         while(true)
         {
            §§push(this.m_localAnchor1.y);
            if(!_loc17_)
            {
               §§push(§§pop() - _loc2_.m_sweep.localCenter.y);
               if(_loc17_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc5_:* = §§pop();
         loop1:
         while(true)
         {
            while(true)
            {
               §§push(_loc1_.col1.x);
               if(!(_loc17_ && Boolean(_loc3_)))
               {
                  §§push(_loc4_);
                  if(!(_loc16_ || Boolean(_loc2_)))
                  {
                     break;
                  }
                  §§push(§§pop() * §§pop());
                  if(!_loc16_)
                  {
                     break loop1;
                  }
               }
               §§push(_loc1_.col2.x);
               if(_loc16_ || Boolean(_loc3_))
               {
                  break;
               }
               addr00c5:
               §§push(§§pop() + §§pop());
               if(!(_loc17_ && Boolean(_loc1_)))
               {
                  break loop1;
               }
               §§goto(addr00d5);
            }
            §§goto(addr00c5);
         }
         addr00d5:
         var _loc6_:Number = §§pop();
         if(_loc16_ || Boolean(_loc3_))
         {
            while(true)
            {
               §§push(_loc1_.col1.y);
               if(!_loc17_)
               {
                  §§push(_loc4_);
                  if(!(_loc17_ && Boolean(_loc1_)))
                  {
                     §§push(§§pop() * §§pop());
                     if(!_loc16_)
                     {
                        break;
                     }
                     §§push(_loc1_.col2.y);
                     if(!_loc17_)
                     {
                        §§push(§§pop() * _loc5_);
                     }
                  }
                  §§push(§§pop() + §§pop());
                  if(_loc17_ && Boolean(_loc3_))
                  {
                     break;
                  }
                  §§push(Number(§§pop()));
                  if(_loc17_ && Boolean(_loc3_))
                  {
                     break;
                  }
               }
               _loc5_ = §§pop();
               if(_loc16_)
               {
                  §§push(_loc6_);
                  if(_loc16_ || Boolean(_loc1_))
                  {
                     break;
                  }
                  addr014c:
                  _loc4_ = §§pop();
               }
            }
            §§goto(addr014c);
         }
         _loc1_ = _loc3_.m_xf.R;
         §§push(this.m_localAnchor2.x);
         if(!(_loc17_ && Boolean(this)))
         {
            §§push(§§pop() - _loc3_.m_sweep.localCenter.x);
            if(_loc16_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc7_:* = §§pop();
         while(true)
         {
            §§push(this.m_localAnchor2.y);
            if(!_loc17_)
            {
               §§push(§§pop() - _loc3_.m_sweep.localCenter.y);
               if(_loc17_ && Boolean(_loc1_))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc8_:* = §§pop();
         loop5:
         while(true)
         {
            loop6:
            while(true)
            {
               if(!(_loc17_ && Boolean(_loc3_)))
               {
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
                              while(true)
                              {
                                 §§push(_loc1_.col1);
                                 if(!_loc17_)
                                 {
                                    §§push(§§pop().x);
                                    if(!_loc16_)
                                    {
                                       break;
                                    }
                                    §§push(§§pop() * _loc7_);
                                    if(!_loc16_)
                                    {
                                       break;
                                    }
                                    §§push(_loc1_.col2);
                                    if(_loc17_ && Boolean(this))
                                    {
                                       break loop39;
                                    }
                                    §§push(§§pop().x);
                                    §§push(_loc8_);
                                    if(!_loc16_)
                                    {
                                       break loop38;
                                    }
                                    §§push(§§pop() * §§pop());
                                    if(!_loc16_)
                                    {
                                       break loop37;
                                    }
                                    §§push(§§pop() + §§pop());
                                    if(!_loc16_)
                                    {
                                       break loop5;
                                    }
                                    _loc6_ = §§pop();
                                    if(!_loc16_)
                                    {
                                       break loop36;
                                    }
                                    §§push(_loc1_.col1);
                                 }
                                 §§push(§§pop().y * _loc7_);
                                 if(!(_loc17_ && Boolean(_loc2_)))
                                 {
                                    §§push(_loc1_.col2);
                                    break loop39;
                                 }
                                 break;
                              }
                              §§goto(addr0217);
                           }
                           §§push(§§pop().y);
                           §§push(_loc8_);
                           break;
                        }
                        §§push(§§pop() * §§pop());
                        break;
                     }
                     addr0217:
                     _loc8_ = §§pop() + §§pop();
                     if(_loc16_ || Boolean(this))
                     {
                        §§push(_loc6_);
                        if(!_loc17_)
                        {
                           _loc7_ = §§pop();
                           break;
                        }
                        break loop6;
                     }
                     break;
                  }
               }
               break loop36;
            }
            §§push(_loc7_);
            if(!_loc17_)
            {
               §§push(§§pop() + §§pop());
               §§push(_loc2_.m_sweep.c.x);
               if(!(_loc17_ && Boolean(_loc1_)))
               {
                  §§push(§§pop() - §§pop());
                  break;
               }
            }
            §§goto(addr0269);
         }
         var _loc9_:* = §§pop() - _loc4_;
         addr0269:
         loop7:
         while(true)
         {
            while(true)
            {
               §§push(_loc3_.m_sweep.c.y);
               if(!(_loc17_ && Boolean(this)))
               {
                  §§push(_loc8_);
                  if(!(_loc16_ || Boolean(_loc1_)))
                  {
                     break;
                  }
                  §§push(§§pop() + §§pop());
                  if(!_loc16_)
                  {
                     break loop7;
                  }
               }
               §§push(_loc2_.m_sweep.c.y);
               if(!_loc17_)
               {
                  while(true)
                  {
                     §§push(§§pop() - §§pop());
                     if(_loc16_)
                     {
                        break loop7;
                     }
                     addr02be:
                     §§push(Number(§§pop()));
                     break;
                  }
                  var _loc10_:* = §§pop();
                  var _loc11_:Number = Math.sqrt(_loc9_ * _loc9_ + _loc10_ * _loc10_);
                  loop10:
                  while(true)
                  {
                     loop11:
                     while(true)
                     {
                        while(true)
                        {
                           if(!_loc17_)
                           {
                              §§push(_loc9_);
                              §§push(_loc11_);
                              if(!_loc16_)
                              {
                                 break;
                              }
                              §§push(§§pop() / §§pop());
                              if(_loc16_ || Boolean(_loc2_))
                              {
                                 §§push(Number(§§pop()));
                                 if(!_loc16_)
                                 {
                                    break loop11;
                                 }
                              }
                              _loc9_ = §§pop();
                              if(!_loc16_)
                              {
                                 break loop10;
                              }
                           }
                           §§push(_loc10_);
                           §§push(_loc11_);
                           if(_loc16_)
                           {
                              break;
                           }
                           §§goto(addr032b);
                        }
                        _loc10_ = §§pop() / §§pop();
                        break loop10;
                     }
                     addr032b:
                     §§push(§§pop() - this.m_length);
                     if(!(_loc17_ && Boolean(_loc3_)))
                     {
                        §§push(Number(§§pop()));
                     }
                     continue loop12;
                  }
                  §§push(_loc11_);
                  if(!_loc17_)
                  {
                     break loop11;
                  }
                  var _loc12_:* = §§pop();
                  loop12:
                  while(true)
                  {
                     while(true)
                     {
                        if(!_loc17_)
                        {
                           §§push(b2Math);
                           §§push(_loc12_);
                           §§push(b2Settings.b2_maxLinearCorrection);
                           if(!_loc17_)
                           {
                              §§push(-§§pop());
                           }
                           §§push(§§pop().b2Clamp(§§pop(),§§pop(),b2Settings.b2_maxLinearCorrection));
                           if(!_loc16_)
                           {
                              break;
                           }
                           §§push(Number(§§pop()));
                           if(!(_loc16_ || Boolean(_loc3_)))
                           {
                              break loop12;
                           }
                           _loc12_ = §§pop();
                        }
                        §§push(this.m_mass);
                        if(_loc16_ || Boolean(_loc1_))
                        {
                           break loop12;
                        }
                        §§goto(addr0395);
                     }
                     var _loc13_:* = §§pop();
                     if(_loc16_ || Boolean(this))
                     {
                        this.m_u.Set(_loc9_,_loc10_);
                     }
                     while(true)
                     {
                        §§push(_loc13_);
                        if(!_loc17_)
                        {
                           §§push(§§pop() * this.m_u.x);
                           if(_loc17_ && Boolean(_loc2_))
                           {
                              break;
                           }
                        }
                        §§push(Number(§§pop()));
                        break;
                     }
                     var _loc14_:* = §§pop();
                     while(true)
                     {
                        §§push(_loc13_);
                        if(_loc16_)
                        {
                           §§push(§§pop() * this.m_u.y);
                           if(!(_loc16_ || Boolean(this)))
                           {
                              break;
                           }
                        }
                        §§push(Number(§§pop()));
                        break;
                     }
                     var _loc15_:* = §§pop();
                     loop16:
                     while(true)
                     {
                        loop17:
                        while(true)
                        {
                           while(true)
                           {
                              loop21:
                              while(true)
                              {
                                 loop33:
                                 while(true)
                                 {
                                    while(true)
                                    {
                                       if(_loc16_)
                                       {
                                          §§push(_loc2_.m_sweep);
                                          if(!(_loc17_ && Boolean(_loc3_)))
                                          {
                                             §§push(§§pop().c);
                                             if(_loc17_)
                                             {
                                                break;
                                             }
                                             §§push(_loc2_.m_sweep);
                                             if(_loc17_)
                                             {
                                                break loop33;
                                             }
                                             §§push(§§pop().c);
                                             if(!_loc16_)
                                             {
                                                break loop21;
                                             }
                                             §§push(§§pop().x);
                                             §§push(_loc2_.m_invMass);
                                             §§push(_loc14_);
                                             if(_loc17_ && Boolean(_loc3_))
                                             {
                                                continue loop30;
                                             }
                                             §§push(§§pop() * §§pop());
                                             if(!(_loc16_ || Boolean(_loc3_)))
                                             {
                                                break loop17;
                                             }
                                             §§push(§§pop() - §§pop());
                                             if(!(_loc16_ || Boolean(_loc2_)))
                                             {
                                                break loop16;
                                             }
                                             §§pop().x = §§pop();
                                          }
                                          else
                                          {
                                             §§goto(addr0536);
                                          }
                                       }
                                       §§push(_loc2_.m_sweep);
                                       if(_loc16_ || Boolean(this))
                                       {
                                          §§push(§§pop().c);
                                          if(!(_loc17_ && Boolean(_loc1_)))
                                          {
                                             break;
                                          }
                                          break loop25;
                                       }
                                       break loop26;
                                    }
                                    §§push(_loc2_.m_sweep);
                                    if(_loc16_)
                                    {
                                       §§push(§§pop().c);
                                       if(_loc16_ || Boolean(this))
                                       {
                                          break loop21;
                                       }
                                       break loop23;
                                    }
                                    break;
                                 }
                                 §§goto(addr054f);
                              }
                              §§push(§§pop().y);
                              §§push(_loc2_.m_invMass);
                              §§push(_loc15_);
                              if(!(_loc16_ || Boolean(_loc3_)))
                              {
                                 break loop22;
                              }
                              continue loop30;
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
                                    loop25:
                                    while(true)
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
                                                   loop30:
                                                   while(true)
                                                   {
                                                      while(true)
                                                      {
                                                         §§push(§§pop() - §§pop() * §§pop());
                                                         if(!_loc17_)
                                                         {
                                                            §§pop().y = §§pop();
                                                            §§push(_loc2_.m_sweep);
                                                            if(!_loc16_)
                                                            {
                                                               break loop26;
                                                            }
                                                            §§push(_loc2_.m_sweep);
                                                            if(_loc17_)
                                                            {
                                                               break;
                                                            }
                                                            §§push(§§pop().a);
                                                            if(_loc17_)
                                                            {
                                                               break loop30;
                                                            }
                                                            §§push(_loc2_.m_invI);
                                                            if(!_loc16_)
                                                            {
                                                               break loop29;
                                                            }
                                                            §§push(_loc4_);
                                                            if(!_loc17_)
                                                            {
                                                               §§push(_loc15_);
                                                               if(!(_loc17_ && Boolean(_loc1_)))
                                                               {
                                                                  §§push(§§pop() * §§pop());
                                                                  if(_loc16_)
                                                                  {
                                                                     while(true)
                                                                     {
                                                                        §§push(_loc5_);
                                                                        if(!_loc17_)
                                                                        {
                                                                           §§push(_loc14_);
                                                                           if(_loc17_)
                                                                           {
                                                                              break;
                                                                           }
                                                                           §§push(§§pop() * §§pop());
                                                                           if(!_loc17_)
                                                                           {
                                                                              §§push(§§pop() - §§pop());
                                                                              if(!_loc17_)
                                                                              {
                                                                                 addr050f:
                                                                                 §§push(§§pop() * §§pop());
                                                                                 if(!_loc17_)
                                                                                 {
                                                                                    §§push(§§pop() - §§pop());
                                                                                    if(!_loc17_)
                                                                                    {
                                                                                       §§pop().a = §§pop();
                                                                                       if(_loc16_)
                                                                                       {
                                                                                          §§push(_loc3_.m_sweep);
                                                                                          if(_loc16_ || Boolean(_loc3_))
                                                                                          {
                                                                                             addr0536:
                                                                                             §§push(§§pop().c);
                                                                                             if(_loc16_ || Boolean(_loc2_))
                                                                                             {
                                                                                                §§push(_loc3_.m_sweep);
                                                                                                if(!_loc17_)
                                                                                                {
                                                                                                   addr054f:
                                                                                                   §§push(§§pop().c);
                                                                                                   if(!(_loc17_ && Boolean(this)))
                                                                                                   {
                                                                                                      §§push(§§pop().x);
                                                                                                      if(_loc16_ || Boolean(_loc1_))
                                                                                                      {
                                                                                                         §§push(_loc3_.m_invMass);
                                                                                                         §§push(_loc14_);
                                                                                                         if(!_loc17_)
                                                                                                         {
                                                                                                            §§push(§§pop() * §§pop());
                                                                                                            if(!_loc17_)
                                                                                                            {
                                                                                                               addr0582:
                                                                                                               §§pop().x = §§pop() + §§pop();
                                                                                                               §§push(_loc3_.m_sweep);
                                                                                                               if(!_loc17_)
                                                                                                               {
                                                                                                                  §§push(§§pop().c);
                                                                                                                  break loop25;
                                                                                                               }
                                                                                                               break loop26;
                                                                                                            }
                                                                                                            break loop17;
                                                                                                         }
                                                                                                         break loop22;
                                                                                                      }
                                                                                                      break loop16;
                                                                                                   }
                                                                                                   break loop23;
                                                                                                }
                                                                                                break loop24;
                                                                                             }
                                                                                             break loop25;
                                                                                          }
                                                                                          break loop26;
                                                                                       }
                                                                                       break loop27;
                                                                                    }
                                                                                    break loop28;
                                                                                 }
                                                                                 break loop29;
                                                                              }
                                                                              break loop18;
                                                                           }
                                                                        }
                                                                        §§goto(addr05f3);
                                                                     }
                                                                     §§goto(addr05f5);
                                                                  }
                                                                  §§goto(addr050f);
                                                               }
                                                               else
                                                               {
                                                                  §§goto(addr05dc);
                                                               }
                                                            }
                                                            §§goto(addr050f);
                                                         }
                                                         §§goto(addr0582);
                                                      }
                                                      §§goto(addr05ab);
                                                   }
                                                   §§goto(addr05f9);
                                                }
                                                §§goto(addr05bc);
                                             }
                                             §§goto(addr05b3);
                                          }
                                          §§goto(addr05a5);
                                       }
                                       §§goto(addr05a8);
                                    }
                                    §§push(_loc3_.m_sweep);
                                    break;
                                 }
                                 §§push(§§pop().c);
                                 break;
                              }
                              §§push(§§pop().y);
                              §§push(_loc3_.m_invMass);
                              if(!_loc17_)
                              {
                                 break loop17;
                              }
                              §§goto(addr05a2);
                           }
                           §§goto(addr05a1);
                        }
                        addr05a1:
                        addr05a2:
                        §§push(§§pop() + §§pop() * _loc15_);
                        break;
                     }
                     §§pop().y = §§pop();
                     addr05a8:
                     addr05a5:
                     addr05f9:
                     addr05ab:
                     §§push(_loc3_.m_sweep);
                     §§push(_loc3_.m_sweep.a);
                     if(!_loc17_)
                     {
                        addr05b3:
                        §§push(_loc3_.m_invI);
                        if(_loc16_)
                        {
                           addr05bc:
                           loop18:
                           while(true)
                           {
                              while(true)
                              {
                                 §§push(_loc7_);
                                 if(_loc16_ || Boolean(_loc1_))
                                 {
                                    §§push(_loc15_);
                                    if(!(_loc16_ || Boolean(this)))
                                    {
                                       break;
                                    }
                                    §§push(§§pop() * §§pop());
                                    if(_loc17_)
                                    {
                                       break loop18;
                                    }
                                 }
                                 §§push(_loc8_);
                                 if(_loc16_ || Boolean(_loc1_))
                                 {
                                    break;
                                 }
                                 addr05f6:
                                 §§push(§§pop() - §§pop());
                                 break loop18;
                              }
                              addr05f3:
                              addr05f5:
                              §§goto(addr05f6);
                           }
                        }
                        §§push(§§pop() + §§pop());
                     }
                     §§pop().a = §§pop();
                     _loc2_.SynchronizeTransform();
                     _loc3_.SynchronizeTransform();
                     return b2Math.b2Abs(_loc12_) < b2Settings.b2_linearSlop;
                  }
                  §§push(-§§pop());
                  if(!_loc17_)
                  {
                     §§push(§§pop() * _loc12_);
                     if(_loc16_)
                     {
                        addr0395:
                        §§push(Number(§§pop()));
                     }
                  }
                  break loop13;
               }
               break;
            }
            §§push(§§pop() - §§pop());
            if(!(_loc16_ || Boolean(this)))
            {
               continue loop11;
            }
            §§goto(addr02be);
         }
         §§push(_loc5_);
         break loop8;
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
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         var _loc1_:b2Vec2 = new b2Vec2();
         while(true)
         {
            if(!_loc2_)
            {
               _loc1_.SetV(this.m_u);
               if(_loc2_)
               {
                  break;
               }
            }
            _loc1_.Multiply(m_inv_dt * this.m_impulse);
            break;
         }
         return _loc1_;
      }
      
      override public function GetReactionTorque() : Number
      {
         return 0;
      }
   }
}

