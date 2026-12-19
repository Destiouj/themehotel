package Box2D.Dynamics.Joints
{
   import Box2D.Common.Math.b2Mat22;
   import Box2D.Common.Math.b2Math;
   import Box2D.Common.Math.b2Vec2;
   import Box2D.Common.b2Settings;
   import Box2D.Dynamics.b2Body;
   import Box2D.Dynamics.b2TimeStep;
   
   public class b2PulleyJoint extends b2Joint
   {
      
      public static const b2_minPulleyLength:Number = 2;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      if(!(_loc2_ && _loc1_))
      {
         b2_minPulleyLength = 2;
      }
      
      public var m_ground:b2Body;
      
      public var m_groundAnchor1:b2Vec2;
      
      public var m_groundAnchor2:b2Vec2;
      
      public var m_localAnchor1:b2Vec2;
      
      public var m_localAnchor2:b2Vec2;
      
      public var m_u1:b2Vec2;
      
      public var m_u2:b2Vec2;
      
      public var m_constant:Number;
      
      public var m_ratio:Number;
      
      public var m_maxLength1:Number;
      
      public var m_maxLength2:Number;
      
      public var m_pulleyMass:Number;
      
      public var m_limitMass1:Number;
      
      public var m_limitMass2:Number;
      
      public var m_force:Number;
      
      public var m_limitForce1:Number;
      
      public var m_limitForce2:Number;
      
      public var m_positionImpulse:Number;
      
      public var m_limitPositionImpulse1:Number;
      
      public var m_limitPositionImpulse2:Number;
      
      public var m_state:int;
      
      public var m_limitState1:int;
      
      public var m_limitState2:int;
      
      public function b2PulleyJoint(param1:b2PulleyJointDef)
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         var _loc2_:b2Mat22 = null;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         if(_loc5_)
         {
            this.m_groundAnchor1 = new b2Vec2();
            this.m_groundAnchor2 = new b2Vec2();
         }
         this.m_localAnchor1 = new b2Vec2();
         this.m_localAnchor2 = new b2Vec2();
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc5_ || Boolean(param1))
               {
                  this.m_u1 = new b2Vec2();
                  this.m_u2 = new b2Vec2();
                  if(!_loc5_)
                  {
                     break;
                  }
                  super(param1);
                  this.m_ground = m_body1.m_world.m_groundBody;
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
                              loop12:
                              while(true)
                              {
                                 loop13:
                                 while(true)
                                 {
                                    while(true)
                                    {
                                       §§push(this.m_groundAnchor1);
                                       if(_loc5_ || Boolean(param1))
                                       {
                                          §§push(param1.groundAnchor1);
                                          if(_loc6_ && Boolean(_loc3_))
                                          {
                                             break;
                                          }
                                          §§push(§§pop().x);
                                          if(!_loc5_)
                                          {
                                             break loop5;
                                          }
                                          §§push(this.m_ground);
                                          if(!(_loc5_ || Boolean(_loc3_)))
                                          {
                                             break loop13;
                                          }
                                          §§push(§§pop().m_xf);
                                          if(_loc6_ && Boolean(_loc2_))
                                          {
                                             break loop12;
                                          }
                                          §§push(§§pop().position);
                                          if(!(_loc5_ || Boolean(this)))
                                          {
                                             break loop7;
                                          }
                                          §§push(§§pop().x);
                                          if(!_loc5_)
                                          {
                                             break loop6;
                                          }
                                          §§push(§§pop() - §§pop());
                                          if(!_loc5_)
                                          {
                                             break loop5;
                                          }
                                          §§pop().x = §§pop();
                                          if(!_loc5_)
                                          {
                                             break loop4;
                                          }
                                          §§push(this.m_groundAnchor1);
                                       }
                                       §§push(param1.groundAnchor1);
                                       break;
                                    }
                                    §§push(§§pop().y);
                                    if(_loc5_ || Boolean(param1))
                                    {
                                       break loop5;
                                    }
                                    §§goto(addr0114);
                                 }
                                 §§goto(addr010d);
                              }
                              §§goto(addr010f);
                           }
                           §§goto(addr0111);
                        }
                        addr0114:
                        §§pop().y = §§pop() - §§pop();
                        §§push(this.m_groundAnchor2);
                        if(_loc5_ || Boolean(this))
                        {
                           §§push(param1.groundAnchor2);
                           if(_loc5_)
                           {
                              §§push(§§pop().x);
                              if(!(_loc6_ && Boolean(param1)))
                              {
                                 while(true)
                                 {
                                    loop9:
                                    while(true)
                                    {
                                       loop10:
                                       while(true)
                                       {
                                          while(true)
                                          {
                                             §§push(this.m_ground);
                                             if(!_loc6_)
                                             {
                                                §§push(§§pop().m_xf);
                                                if(!(_loc5_ || Boolean(_loc3_)))
                                                {
                                                   break;
                                                }
                                                §§push(§§pop().position);
                                                if(_loc6_ && Boolean(_loc3_))
                                                {
                                                   break loop10;
                                                }
                                                §§push(§§pop().x);
                                                if(!_loc5_)
                                                {
                                                   break loop9;
                                                }
                                                §§push(§§pop() - §§pop());
                                                if(_loc5_ || Boolean(this))
                                                {
                                                   §§pop().x = §§pop();
                                                   if(_loc5_ || Boolean(param1))
                                                   {
                                                      break loop4;
                                                   }
                                                   break loop0;
                                                }
                                                §§goto(addr01b8);
                                             }
                                             §§goto(addr01bc);
                                          }
                                          §§goto(addr01be);
                                       }
                                       §§goto(addr01c0);
                                    }
                                    §§goto(addr01c2);
                                 }
                              }
                              break loop8;
                           }
                           §§goto(addr01a8);
                        }
                        §§goto(addr01a4);
                     }
                     addr0111:
                     addr010f:
                     addr010d:
                     §§push(this.m_ground.m_xf.position.y);
                     break loop6;
                  }
                  addr01a8:
                  addr01a4:
                  §§push(this.m_groundAnchor2);
                  §§push(param1.groundAnchor2.y);
                  if(!(_loc6_ && Boolean(_loc2_)))
                  {
                     addr01c2:
                     addr01c0:
                     addr01b8:
                     addr01bc:
                     addr01be:
                     §§push(§§pop() - this.m_ground.m_xf.position.y);
                  }
                  §§pop().y = §§pop();
                  if(_loc6_ && Boolean(param1))
                  {
                     break loop0;
                  }
               }
               this.m_localAnchor1.SetV(param1.localAnchor1);
               if(!_loc5_)
               {
                  break loop0;
               }
               this.m_localAnchor2.SetV(param1.localAnchor2);
               if(_loc5_)
               {
                  this.m_ratio = param1.ratio;
                  §§push(this);
                  §§push(param1.length1);
                  if(!(_loc6_ && Boolean(this)))
                  {
                     §§push(this.m_ratio);
                     if(_loc5_)
                     {
                        §§push(§§pop() * param1.length2);
                     }
                     §§push(§§pop() + §§pop());
                  }
                  §§pop().m_constant = §§pop();
                  break loop0;
               }
               §§goto(addr02b1);
            }
            return;
         }
         §§push(this);
         §§push(b2Math);
         §§push(param1.maxLength1);
         §§push(this.m_constant);
         if(!_loc6_)
         {
            §§push(this.m_ratio);
            if(_loc5_)
            {
               §§push(§§pop() * b2_minPulleyLength);
            }
            §§push(§§pop() - §§pop());
         }
         §§pop().m_maxLength1 = §§pop().b2Min(§§pop(),§§pop());
         if(_loc5_)
         {
            loop2:
            while(true)
            {
               while(true)
               {
                  §§push(this);
                  §§push(b2Math);
                  §§push(param1.maxLength2);
                  §§push(this.m_constant);
                  if(!(_loc6_ && Boolean(_loc3_)))
                  {
                     §§push(b2_minPulleyLength);
                     if(!_loc5_)
                     {
                        break;
                     }
                     §§push(§§pop() - §§pop());
                     if(_loc6_ && Boolean(_loc3_))
                     {
                        break loop2;
                     }
                  }
                  §§push(this.m_ratio);
                  break;
               }
               §§push(§§pop() / §§pop());
               break;
            }
            §§pop().m_maxLength2 = §§pop().b2Min(§§pop(),§§pop());
         }
         this.m_force = 0;
         if(!(_loc6_ && Boolean(param1)))
         {
            this.m_limitForce1 = 0;
            addr02b1:
            this.m_limitForce2 = 0;
         }
         break loop1;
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
         var _loc1_:b2Vec2 = this.m_u2.Copy();
         if(!_loc2_)
         {
            _loc1_.Multiply(this.m_force);
         }
         return _loc1_;
      }
      
      override public function GetReactionTorque() : Number
      {
         return 0;
      }
      
      public function GetGroundAnchor1() : b2Vec2
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         var _loc1_:b2Vec2 = this.m_ground.m_xf.position.Copy();
         if(!_loc2_)
         {
            _loc1_.Add(this.m_groundAnchor1);
         }
         return _loc1_;
      }
      
      public function GetGroundAnchor2() : b2Vec2
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         var _loc1_:b2Vec2 = this.m_ground.m_xf.position.Copy();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.Add(this.m_groundAnchor2);
         }
         return _loc1_;
      }
      
      public function GetLength1() : Number
      {
         var _temp_1:* = true;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = _temp_1;
         var _loc1_:b2Vec2 = m_body1.GetWorldPoint(this.m_localAnchor1);
         while(true)
         {
            §§push(this.m_ground.m_xf.position.x);
            if(!(_loc6_ && Boolean(_loc2_)))
            {
               §§push(§§pop() + this.m_groundAnchor1.x);
               if(_loc6_ && Boolean(_loc1_))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc2_:* = §§pop();
         while(true)
         {
            §§push(this.m_ground.m_xf.position.y);
            if(_loc7_ || Boolean(_loc2_))
            {
               §§push(§§pop() + this.m_groundAnchor1.y);
               if(!_loc7_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc3_:* = §§pop();
         while(true)
         {
            §§push(_loc1_.x);
            if(!(_loc6_ && Boolean(this)))
            {
               §§push(§§pop() - _loc2_);
               if(!_loc7_)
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
            §§push(_loc1_.y);
            if(!_loc6_)
            {
               §§push(§§pop() - _loc3_);
               if(_loc6_ && Boolean(this))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc5_:* = §§pop();
         return Math.sqrt(_loc4_ * _loc4_ + _loc5_ * _loc5_);
      }
      
      public function GetLength2() : Number
      {
         var _temp_1:* = true;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = _temp_1;
         var _loc1_:b2Vec2 = m_body2.GetWorldPoint(this.m_localAnchor2);
         §§push(this.m_ground.m_xf.position.x);
         if(!_loc6_)
         {
            §§push(§§pop() + this.m_groundAnchor2.x);
            if(_loc7_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc2_:* = §§pop();
         §§push(this.m_ground.m_xf.position.y);
         if(!_loc6_)
         {
            §§push(§§pop() + this.m_groundAnchor2.y);
            if(_loc7_ || Boolean(_loc1_))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc3_:* = §§pop();
         while(true)
         {
            §§push(_loc1_.x);
            if(!(_loc6_ && Boolean(this)))
            {
               §§push(§§pop() - _loc2_);
               if(!_loc7_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc4_:* = §§pop();
         §§push(_loc1_.y);
         if(_loc7_)
         {
            §§push(§§pop() - _loc3_);
            if(_loc7_ || Boolean(_loc1_))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc5_:* = §§pop();
         return Math.sqrt(_loc4_ * _loc4_ + _loc5_ * _loc5_);
      }
      
      public function GetRatio() : Number
      {
         return this.m_ratio;
      }
      
      override public function InitVelocityConstraints(param1:b2TimeStep) : void
      {
         §§push(false);
         var _loc27_:Boolean = true;
         var _loc28_:* = §§pop();
         var _loc4_:b2Mat22 = null;
         var _loc23_:Number = NaN;
         var _loc24_:Number = NaN;
         var _loc25_:Number = NaN;
         var _loc26_:Number = NaN;
         var _loc2_:b2Body = m_body1;
         var _loc3_:b2Body = m_body2;
         _loc4_ = _loc2_.m_xf.R;
         §§push(this.m_localAnchor1.x);
         if(!_loc28_)
         {
            §§push(§§pop() - _loc2_.m_sweep.localCenter.x);
            if(_loc27_ || Boolean(param1))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc5_:* = §§pop();
         §§push(this.m_localAnchor1.y);
         if(!_loc28_)
         {
            §§push(§§pop() - _loc2_.m_sweep.localCenter.y);
            if(_loc27_ || Boolean(this))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc6_:* = §§pop();
         §§push(_loc4_.col1.x);
         if(!_loc28_)
         {
            loop0:
            while(true)
            {
               while(true)
               {
                  §§push(_loc5_);
                  if(_loc27_ || Boolean(_loc3_))
                  {
                     §§push(§§pop() * §§pop());
                     if(_loc28_ && Boolean(param1))
                     {
                        break;
                     }
                     §§push(_loc4_.col2.x);
                     if(_loc28_)
                     {
                        break loop0;
                     }
                  }
                  §§push(§§pop() * _loc6_);
                  break loop0;
               }
            }
            §§push(§§pop() + §§pop());
            if(_loc27_)
            {
               break loop1;
            }
         }
         var _loc7_:* = §§pop();
         loop2:
         while(true)
         {
            loop3:
            while(true)
            {
               loop29:
               while(true)
               {
                  if(!_loc28_)
                  {
                     while(true)
                     {
                        §§push(_loc4_.col1.y);
                        if(!_loc28_)
                        {
                           while(true)
                           {
                              §§push(_loc5_);
                              if(!_loc28_)
                              {
                                 §§push(§§pop() * §§pop());
                                 if(_loc28_)
                                 {
                                    break loop29;
                                 }
                                 §§push(_loc4_.col2.y);
                                 if(_loc28_ && Boolean(param1))
                                 {
                                    break;
                                 }
                              }
                              §§push(§§pop() * _loc6_);
                              break;
                           }
                           §§push(§§pop() + §§pop());
                           if(!_loc27_)
                           {
                              break;
                           }
                        }
                        §§push(Number(§§pop()));
                        if(_loc27_)
                        {
                           break;
                        }
                        break loop3;
                     }
                     _loc6_ = §§pop();
                     if(!_loc27_)
                     {
                        break loop2;
                     }
                  }
                  §§push(_loc7_);
                  if(!_loc28_)
                  {
                     break loop3;
                  }
                  break;
               }
               _loc5_ = §§pop();
               break loop2;
            }
            §§push(Number(§§pop()));
            break loop29;
         }
         _loc4_ = _loc3_.m_xf.R;
         §§push(this.m_localAnchor2.x);
         if(_loc27_ || Boolean(this))
         {
            §§push(§§pop() - _loc3_.m_sweep.localCenter.x);
            if(_loc27_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc8_:* = §§pop();
         while(true)
         {
            §§push(this.m_localAnchor2.y);
            if(!(_loc28_ && Boolean(_loc3_)))
            {
               §§push(§§pop() - _loc3_.m_sweep.localCenter.y);
               if(!(_loc27_ || Boolean(_loc2_)))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc9_:* = §§pop();
         loop5:
         while(true)
         {
            loop6:
            while(true)
            {
               loop21:
               while(true)
               {
                  loop22:
                  while(true)
                  {
                     loop25:
                     while(true)
                     {
                        loop27:
                        while(true)
                        {
                           while(true)
                           {
                              if(!(_loc28_ && Boolean(param1)))
                              {
                                 §§push(_loc4_.col1);
                                 if(_loc28_ && Boolean(this))
                                 {
                                    break;
                                 }
                                 §§push(§§pop().x);
                                 if(_loc28_)
                                 {
                                    break loop27;
                                 }
                                 §§push(§§pop() * _loc8_);
                                 §§push(_loc4_.col2);
                                 if(_loc28_ && Boolean(_loc3_))
                                 {
                                    break loop25;
                                 }
                                 §§push(§§pop().x);
                                 if(!_loc27_)
                                 {
                                    break loop22;
                                 }
                                 §§push(_loc9_);
                                 if(!_loc27_)
                                 {
                                    break loop21;
                                 }
                                 §§push(§§pop() + §§pop() * §§pop());
                                 if(_loc27_ || Boolean(param1))
                                 {
                                    §§push(Number(§§pop()));
                                    if(!(_loc27_ || Boolean(_loc3_)))
                                    {
                                       break loop6;
                                    }
                                 }
                                 _loc7_ = §§pop();
                                 if(_loc28_)
                                 {
                                    break loop5;
                                 }
                              }
                              §§push(_loc4_.col1);
                              break;
                           }
                           §§push(§§pop().y);
                           if(_loc27_)
                           {
                              §§push(_loc8_);
                              break loop22;
                           }
                           §§goto(addr0253);
                        }
                        §§goto(addr0254);
                     }
                     §§push(§§pop().y);
                     §§push(_loc9_);
                     break loop21;
                  }
                  while(true)
                  {
                     §§push(§§pop() * §§pop());
                     if(!_loc28_)
                     {
                        §§push(_loc4_.col2);
                        break loop25;
                     }
                     §§goto(addr0219);
                  }
                  §§goto(addr0252);
               }
               while(true)
               {
                  §§push(§§pop() * §§pop());
                  if(!(_loc28_ && Boolean(_loc2_)))
                  {
                     addr0219:
                     while(true)
                     {
                        §§push(§§pop() + §§pop());
                        if(!_loc28_)
                        {
                           break loop6;
                        }
                        §§goto(addr0239);
                     }
                     §§goto(addr0254);
                  }
                  §§goto(addr0252);
               }
               §§goto(addr0253);
            }
            _loc9_ = §§pop();
            if(!(_loc27_ || Boolean(_loc2_)))
            {
               break;
            }
            §§push(_loc7_);
            if(_loc27_)
            {
               addr0239:
               _loc8_ = Number(§§pop());
               break;
            }
            §§goto(addr0254);
         }
         addr0254:
         addr0253:
         §§push(_loc2_.m_sweep.c.x);
         if(!(_loc28_ && Boolean(param1)))
         {
            addr0252:
            §§push(§§pop() + _loc5_);
         }
         var _loc10_:Number = §§pop();
         while(true)
         {
            §§push(_loc2_.m_sweep.c.y);
            if(!(_loc28_ && Boolean(_loc3_)))
            {
               §§push(§§pop() + _loc6_);
               if(_loc28_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc11_:* = §§pop();
         §§push(_loc3_.m_sweep.c.x);
         if(!_loc28_)
         {
            §§push(§§pop() + _loc8_);
            if(!(_loc28_ && Boolean(this)))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc12_:* = §§pop();
         while(true)
         {
            §§push(_loc3_.m_sweep.c.y);
            if(_loc27_ || Boolean(_loc3_))
            {
               §§push(§§pop() + _loc9_);
               if(_loc28_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc13_:* = §§pop();
         §§push(this.m_ground.m_xf.position.x);
         if(!(_loc28_ && Boolean(_loc3_)))
         {
            §§push(§§pop() + this.m_groundAnchor1.x);
            if(!_loc28_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc14_:* = §§pop();
         §§push(this.m_ground.m_xf.position.y);
         if(!_loc28_)
         {
            §§push(§§pop() + this.m_groundAnchor1.y);
            if(_loc27_ || Boolean(this))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc15_:* = §§pop();
         §§push(this.m_ground.m_xf.position.x);
         if(_loc27_ || Boolean(param1))
         {
            §§push(§§pop() + this.m_groundAnchor2.x);
            if(!_loc28_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc16_:* = §§pop();
         §§push(this.m_ground.m_xf.position.y);
         if(!(_loc28_ && Boolean(this)))
         {
            §§push(§§pop() + this.m_groundAnchor2.y);
            if(_loc27_ || Boolean(_loc3_))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc17_:* = §§pop();
         loop9:
         while(true)
         {
            while(true)
            {
               if(_loc27_)
               {
                  §§push(this.m_u1);
                  if(!_loc27_)
                  {
                     break;
                  }
                  while(true)
                  {
                     §§push(_loc10_);
                     if(!(_loc28_ && Boolean(this)))
                     {
                        §§push(_loc14_);
                        if(_loc28_ && Boolean(this))
                        {
                           break;
                        }
                        §§push(§§pop() - §§pop());
                     }
                     §§push(_loc11_);
                     if(_loc27_ || Boolean(this))
                     {
                        break;
                     }
                     addr03a5:
                     §§pop().Set(§§pop(),§§pop());
                     if(_loc28_)
                     {
                        break loop9;
                     }
                  }
                  §§goto(addr03a5);
               }
               while(true)
               {
                  §§push(this.m_u2);
                  §§push(_loc12_);
                  if(_loc27_)
                  {
                     §§push(_loc16_);
                     if(_loc28_)
                     {
                        break;
                     }
                     §§push(§§pop() - §§pop());
                  }
                  §§push(_loc13_);
                  if(!(_loc28_ && Boolean(this)))
                  {
                     §§push(§§pop() - _loc17_);
                  }
                  break;
               }
               §§pop().Set(§§pop(),§§pop());
               break loop9;
            }
            §§push(§§pop().Length());
            if(!(_loc28_ && Boolean(param1)))
            {
               §§push(Number(§§pop()));
            }
            var _loc18_:* = §§pop();
            §§push(this.m_u2.Length());
            if(!_loc28_)
            {
               §§push(Number(§§pop()));
            }
            var _loc19_:* = §§pop();
            loop13:
            while(true)
            {
               loop14:
               while(true)
               {
                  while(true)
                  {
                     §§push(_loc18_);
                     if(!(_loc28_ && Boolean(param1)))
                     {
                        §§push(b2Settings.b2_linearSlop);
                        if(_loc28_ && Boolean(param1))
                        {
                           break;
                        }
                        while(true)
                        {
                           if(§§pop() > §§pop())
                           {
                              if(_loc28_)
                              {
                                 break loop14;
                              }
                              §§push(this.m_u1);
                              if(!(_loc28_ && Boolean(param1)))
                              {
                                 §§pop().Multiply(1 / _loc18_);
                                 break;
                              }
                           }
                           else
                           {
                              §§push(this.m_u1);
                           }
                           §§pop().SetZero();
                           if(_loc27_ || Boolean(param1))
                           {
                              break;
                           }
                           break loop14;
                        }
                        §§push(_loc19_);
                        if(!(_loc27_ || Boolean(this)))
                        {
                           break loop13;
                        }
                     }
                     §§push(b2Settings.b2_linearSlop);
                     if(!_loc28_)
                     {
                        if(§§pop() > §§pop())
                        {
                           §§push(this.m_u2);
                           if(_loc27_)
                           {
                              §§pop().Multiply(1 / _loc19_);
                              break loop14;
                           }
                        }
                        else
                        {
                           §§push(this.m_u2);
                        }
                        §§pop().SetZero();
                        break loop14;
                     }
                     §§goto(addr0500);
                  }
                  §§push(§§pop() - §§pop());
                  if(!(_loc27_ || Boolean(_loc3_)))
                  {
                     break loop13;
                  }
                  §§goto(addr04fe);
               }
               while(true)
               {
                  §§push(this.m_constant);
                  if(_loc27_ || Boolean(_loc3_))
                  {
                     §§push(_loc18_);
                     if(_loc28_ && Boolean(this))
                     {
                        break loop18;
                     }
                     §§push(§§pop() - §§pop());
                     if(_loc28_)
                     {
                        break;
                     }
                  }
                  §§push(this.m_ratio);
                  if(!(_loc28_ && Boolean(_loc3_)))
                  {
                     §§push(§§pop() * _loc19_);
                     if(!(_loc28_ && Boolean(_loc2_)))
                     {
                        break loop18;
                     }
                  }
                  §§goto(addr0500);
               }
               addr04fe:
               §§push(Number(§§pop()));
               break;
            }
            var _temp_24:* = §§pop();
            addr0500:
            var _loc20_:* = §§pop();
            §§push(_loc20_);
            if(_loc27_ || Boolean(this))
            {
               loop15:
               while(true)
               {
                  loop16:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(0);
                        if(_loc27_ || Boolean(param1))
                        {
                           if(§§pop() > §§pop())
                           {
                              this.m_state = e_inactiveLimit;
                              this.m_force = 0;
                           }
                           else
                           {
                              this.m_state = e_atUpperLimit;
                              this.m_positionImpulse = 0;
                           }
                           §§push(_loc18_);
                           if(_loc27_ || Boolean(_loc2_))
                           {
                              §§push(this.m_maxLength1);
                              if(_loc28_)
                              {
                                 break;
                              }
                              if(§§pop() < §§pop())
                              {
                                 this.m_limitState1 = e_inactiveLimit;
                                 this.m_limitForce1 = 0;
                              }
                              else
                              {
                                 this.m_limitState1 = e_atUpperLimit;
                                 this.m_limitPositionImpulse1 = 0;
                              }
                              §§push(_loc19_);
                              if(_loc27_)
                              {
                                 §§push(this.m_maxLength2);
                                 if(_loc28_)
                                 {
                                    break loop15;
                                 }
                                 if(§§pop() < §§pop())
                                 {
                                    if(!_loc28_)
                                    {
                                       this.m_limitState2 = e_inactiveLimit;
                                       this.m_limitForce2 = 0;
                                       if(_loc28_ && Boolean(param1))
                                       {
                                       }
                                    }
                                 }
                                 else
                                 {
                                    this.m_limitState2 = e_atUpperLimit;
                                    if(_loc27_)
                                    {
                                       this.m_limitPositionImpulse2 = 0;
                                    }
                                 }
                                 §§push(_loc5_);
                                 if(_loc28_ && Boolean(param1))
                                 {
                                    break loop16;
                                 }
                              }
                           }
                           §§push(this.m_u1.y);
                           if(!_loc27_)
                           {
                              break loop15;
                           }
                        }
                        §§push(§§pop() * §§pop());
                        §§push(_loc6_);
                        if(_loc27_ || Boolean(_loc3_))
                        {
                           break;
                        }
                        break loop15;
                     }
                     §§push(§§pop() * this.m_u1.x);
                     break loop15;
                  }
               }
               §§push(§§pop() - §§pop());
               if(_loc27_)
               {
                  §§push(Number(§§pop()));
               }
            }
            break loop16;
         }
         §§push(this.m_u1);
         break loop10;
      }
      
      override public function SolveVelocityConstraints(param1:b2TimeStep) : void
      {
         §§push(false);
         var _loc21_:Boolean = true;
         var _loc22_:* = §§pop();
         var _loc4_:b2Mat22 = null;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:* = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:* = NaN;
         var _loc15_:* = NaN;
         var _loc16_:* = NaN;
         var _loc17_:* = NaN;
         var _loc18_:* = NaN;
         var _loc19_:* = NaN;
         var _loc20_:* = NaN;
         var _loc2_:b2Body = m_body1;
         var _loc3_:b2Body = m_body2;
         _loc4_ = _loc2_.m_xf.R;
         while(true)
         {
            §§push(this.m_localAnchor1.x);
            if(_loc21_)
            {
               §§push(§§pop() - _loc2_.m_sweep.localCenter.x);
               if(!(_loc21_ || Boolean(this)))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc5_:* = §§pop();
         while(true)
         {
            §§push(this.m_localAnchor1.y);
            if(!_loc22_)
            {
               §§push(§§pop() - _loc2_.m_sweep.localCenter.y);
               if(_loc22_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc6_:* = §§pop();
         §§push(_loc4_.col1.x);
         if(_loc21_ || Boolean(_loc2_))
         {
            while(true)
            {
               §§push(_loc5_);
               if(!_loc22_)
               {
                  §§push(§§pop() * §§pop());
                  if(_loc22_ && Boolean(_loc3_))
                  {
                     break;
                  }
                  §§push(_loc4_.col2.x);
                  if(_loc21_)
                  {
                     §§push(§§pop() * _loc6_);
                  }
               }
               §§push(§§pop() + §§pop());
               if(_loc21_)
               {
                  break;
               }
            }
         }
         var _loc7_:* = §§pop();
         loop3:
         while(true)
         {
            loop4:
            while(true)
            {
               while(true)
               {
                  if(!_loc22_)
                  {
                     §§push(_loc4_.col1.y);
                     if(_loc22_ && Boolean(param1))
                     {
                        break;
                     }
                     §§push(_loc5_);
                     if(!(_loc22_ && Boolean(_loc2_)))
                     {
                        §§push(§§pop() * §§pop());
                        if(!_loc21_)
                        {
                           break;
                        }
                        §§push(_loc4_.col2.y);
                        if(!_loc22_)
                        {
                           §§push(§§pop() * _loc6_);
                        }
                     }
                     §§push(§§pop() + §§pop());
                     if(!(_loc22_ && Boolean(_loc3_)))
                     {
                        §§push(Number(§§pop()));
                        if(!(_loc21_ || Boolean(this)))
                        {
                           break loop4;
                        }
                     }
                     _loc6_ = §§pop();
                     if(_loc22_ && Boolean(this))
                     {
                        break loop3;
                     }
                  }
                  §§push(_loc7_);
                  if(!_loc22_)
                  {
                     break loop4;
                  }
                  break;
               }
               _loc5_ = §§pop();
               break loop3;
            }
            §§push(Number(§§pop()));
            break loop94;
         }
         _loc4_ = _loc3_.m_xf.R;
         §§push(this.m_localAnchor2.x);
         if(_loc21_ || Boolean(this))
         {
            §§push(§§pop() - _loc3_.m_sweep.localCenter.x);
            if(_loc21_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc8_:* = §§pop();
         §§push(this.m_localAnchor2.y);
         if(!(_loc22_ && Boolean(this)))
         {
            §§push(§§pop() - _loc3_.m_sweep.localCenter.y);
            if(_loc21_ || Boolean(param1))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc9_:* = §§pop();
         loop5:
         while(true)
         {
            loop6:
            while(true)
            {
               loop68:
               while(true)
               {
                  while(true)
                  {
                     §§push(_loc4_.col1);
                     if(_loc21_)
                     {
                        §§push(§§pop().x);
                        if(_loc22_ && Boolean(_loc2_))
                        {
                           break;
                        }
                        §§push(§§pop() * _loc8_);
                        §§push(_loc4_.col2);
                        if(!_loc21_)
                        {
                           break loop68;
                        }
                        §§push(§§pop().x * _loc9_);
                        if(_loc22_ && Boolean(_loc3_))
                        {
                           break loop6;
                        }
                        _loc7_ = §§pop() + §§pop();
                        if(!_loc21_)
                        {
                           break loop5;
                        }
                        §§push(_loc4_.col1);
                     }
                     §§push(§§pop().y);
                     §§push(_loc8_);
                     if(!(_loc22_ && Boolean(_loc3_)))
                     {
                        §§push(§§pop() * §§pop());
                        §§push(_loc4_.col2);
                        break loop68;
                     }
                     break loop76;
                  }
                  §§goto(addr07ee);
               }
               §§push(§§pop().y);
               if(!_loc22_)
               {
                  §§push(§§pop() + §§pop() * _loc9_);
                  if(_loc21_ || Boolean(_loc2_))
                  {
                     _loc9_ = §§pop();
                     loop70:
                     while(true)
                     {
                        loop71:
                        while(true)
                        {
                           §§push(Number(_loc7_));
                           if(_loc21_ || Boolean(_loc2_))
                           {
                              _loc8_ = §§pop();
                              while(true)
                              {
                                 §§push(this.m_state);
                                 if(_loc21_ || Boolean(_loc3_))
                                 {
                                    if(§§pop() == e_atUpperLimit)
                                    {
                                       if(!_loc21_)
                                       {
                                          break;
                                       }
                                       loop73:
                                       while(true)
                                       {
                                          loop74:
                                          while(true)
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
                                                         loop79:
                                                         while(true)
                                                         {
                                                            loop80:
                                                            while(true)
                                                            {
                                                               loop81:
                                                               while(true)
                                                               {
                                                                  loop82:
                                                                  while(true)
                                                                  {
                                                                     loop83:
                                                                     while(true)
                                                                     {
                                                                        loop84:
                                                                        while(true)
                                                                        {
                                                                           §§push(_loc2_.m_linearVelocity);
                                                                           if(_loc21_)
                                                                           {
                                                                              loop85:
                                                                              while(true)
                                                                              {
                                                                                 loop86:
                                                                                 while(true)
                                                                                 {
                                                                                    §§push(§§pop().x);
                                                                                    if(_loc21_ || Boolean(_loc2_))
                                                                                    {
                                                                                       loop87:
                                                                                       while(true)
                                                                                       {
                                                                                          loop88:
                                                                                          while(true)
                                                                                          {
                                                                                             loop89:
                                                                                             while(true)
                                                                                             {
                                                                                                loop90:
                                                                                                while(true)
                                                                                                {
                                                                                                   loop91:
                                                                                                   while(true)
                                                                                                   {
                                                                                                      while(true)
                                                                                                      {
                                                                                                         §§push(_loc2_.m_angularVelocity);
                                                                                                         if(_loc21_)
                                                                                                         {
                                                                                                            §§push(-§§pop());
                                                                                                            §§push(_loc6_);
                                                                                                            if(!_loc21_)
                                                                                                            {
                                                                                                               continue loop32;
                                                                                                            }
                                                                                                            §§push(§§pop() + §§pop() * §§pop());
                                                                                                            if(!_loc21_)
                                                                                                            {
                                                                                                               break loop78;
                                                                                                            }
                                                                                                            _loc10_ = §§pop();
                                                                                                            if(!(_loc21_ || Boolean(param1)))
                                                                                                            {
                                                                                                               break;
                                                                                                            }
                                                                                                            §§push(_loc2_.m_linearVelocity.y);
                                                                                                            §§push(_loc2_.m_angularVelocity * _loc5_);
                                                                                                            if(!_loc21_)
                                                                                                            {
                                                                                                               break loop77;
                                                                                                            }
                                                                                                            _loc11_ = §§pop() + §§pop();
                                                                                                            if(_loc21_ || Boolean(this))
                                                                                                            {
                                                                                                               §§push(_loc3_.m_linearVelocity.x);
                                                                                                               §§push(_loc3_.m_angularVelocity);
                                                                                                               if(_loc22_)
                                                                                                               {
                                                                                                                  break loop71;
                                                                                                               }
                                                                                                               §§push(-§§pop());
                                                                                                               if(_loc22_)
                                                                                                               {
                                                                                                                  break loop76;
                                                                                                               }
                                                                                                               while(true)
                                                                                                               {
                                                                                                                  §§push(_loc9_);
                                                                                                                  if(!(_loc22_ && Boolean(_loc3_)))
                                                                                                                  {
                                                                                                                     §§push(§§pop() + §§pop() * §§pop());
                                                                                                                     if(!_loc21_)
                                                                                                                     {
                                                                                                                        break loop75;
                                                                                                                     }
                                                                                                                     _loc12_ = §§pop();
                                                                                                                     §§push(_loc3_.m_linearVelocity.y);
                                                                                                                     if(_loc22_ && Boolean(this))
                                                                                                                     {
                                                                                                                        break loop70;
                                                                                                                     }
                                                                                                                     §§push(_loc3_.m_angularVelocity);
                                                                                                                     if(!(_loc21_ || Boolean(this)))
                                                                                                                     {
                                                                                                                        break loop74;
                                                                                                                     }
                                                                                                                     _loc13_ = §§pop() + §§pop() * _loc8_;
                                                                                                                     §§push(this.m_u1);
                                                                                                                     if(!(_loc21_ || Boolean(param1)))
                                                                                                                     {
                                                                                                                        break loop73;
                                                                                                                     }
                                                                                                                     §§push(§§pop().x);
                                                                                                                     §§push(_loc10_);
                                                                                                                     if(_loc22_)
                                                                                                                     {
                                                                                                                        break;
                                                                                                                     }
                                                                                                                     §§push(§§pop() * §§pop());
                                                                                                                     if(_loc22_)
                                                                                                                     {
                                                                                                                        break loop91;
                                                                                                                     }
                                                                                                                     §§push(this.m_u1);
                                                                                                                     if(!_loc21_)
                                                                                                                     {
                                                                                                                        break loop90;
                                                                                                                     }
                                                                                                                     §§push(§§pop().y);
                                                                                                                     if(!_loc21_)
                                                                                                                     {
                                                                                                                        break loop89;
                                                                                                                     }
                                                                                                                     §§push(_loc11_);
                                                                                                                  }
                                                                                                                  §§push(-(§§pop() + §§pop() * §§pop()));
                                                                                                                  if(!(_loc22_ && Boolean(this)))
                                                                                                                  {
                                                                                                                     §§push(this.m_ratio);
                                                                                                                     if(_loc21_)
                                                                                                                     {
                                                                                                                        §§push(this.m_u2.x);
                                                                                                                        §§push(_loc12_);
                                                                                                                        if(!(_loc22_ && Boolean(_loc2_)))
                                                                                                                        {
                                                                                                                           §§push(§§pop() * §§pop());
                                                                                                                           §§push(this.m_u2.y);
                                                                                                                           if(_loc21_)
                                                                                                                           {
                                                                                                                              §§push(§§pop() * _loc13_);
                                                                                                                           }
                                                                                                                        }
                                                                                                                        §§push(§§pop() + §§pop());
                                                                                                                        if(!_loc22_)
                                                                                                                        {
                                                                                                                           §§push(§§pop() - §§pop() * §§pop());
                                                                                                                           if(!_loc22_)
                                                                                                                           {
                                                                                                                              §§push(Number(§§pop()));
                                                                                                                              if(_loc21_ || Boolean(_loc2_))
                                                                                                                              {
                                                                                                                                 _loc18_ = §§pop();
                                                                                                                                 §§push(param1.inv_dt);
                                                                                                                                 if(_loc21_)
                                                                                                                                 {
                                                                                                                                    §§push(-§§pop());
                                                                                                                                    §§push(this.m_pulleyMass);
                                                                                                                                    break;
                                                                                                                                 }
                                                                                                                                 break loop86;
                                                                                                                              }
                                                                                                                              break loop83;
                                                                                                                           }
                                                                                                                           break loop87;
                                                                                                                        }
                                                                                                                        break loop84;
                                                                                                                     }
                                                                                                                     break loop88;
                                                                                                                  }
                                                                                                                  continue loop36;
                                                                                                               }
                                                                                                            }
                                                                                                            else
                                                                                                            {
                                                                                                               §§goto(addr0601);
                                                                                                            }
                                                                                                         }
                                                                                                         §§push(§§pop() * §§pop());
                                                                                                         if(_loc21_)
                                                                                                         {
                                                                                                            §§push(§§pop() * _loc18_);
                                                                                                            if(_loc21_ || Boolean(param1))
                                                                                                            {
                                                                                                               §§push(Number(§§pop()));
                                                                                                               if(_loc21_ || Boolean(this))
                                                                                                               {
                                                                                                                  _loc19_ = §§pop();
                                                                                                                  §§push(this.m_force);
                                                                                                                  if(_loc21_)
                                                                                                                  {
                                                                                                                     _loc20_ = Number(§§pop());
                                                                                                                     §§push(this);
                                                                                                                     §§push(b2Math);
                                                                                                                     §§push(0);
                                                                                                                     §§push(this.m_force);
                                                                                                                     if(!(_loc22_ && Boolean(param1)))
                                                                                                                     {
                                                                                                                        §§push(§§pop() + _loc19_);
                                                                                                                     }
                                                                                                                     §§pop().m_force = §§pop().b2Max(§§pop(),§§pop());
                                                                                                                     if(!_loc22_)
                                                                                                                     {
                                                                                                                        break;
                                                                                                                     }
                                                                                                                     break loop85;
                                                                                                                  }
                                                                                                                  break loop79;
                                                                                                               }
                                                                                                               break loop80;
                                                                                                            }
                                                                                                            break loop81;
                                                                                                         }
                                                                                                         break loop82;
                                                                                                      }
                                                                                                      §§push(this.m_force);
                                                                                                      §§push(_loc20_);
                                                                                                      break loop89;
                                                                                                   }
                                                                                                   §§goto(addr0759);
                                                                                                }
                                                                                                §§goto(addr0483);
                                                                                             }
                                                                                             _loc19_ = §§pop() - §§pop();
                                                                                             §§push(param1.dt);
                                                                                             if(_loc21_ || Boolean(param1))
                                                                                             {
                                                                                                §§push(-§§pop());
                                                                                                if(_loc21_ || Boolean(_loc3_))
                                                                                                {
                                                                                                   §§push(§§pop() * _loc19_);
                                                                                                   §§push(this.m_u1);
                                                                                                   if(_loc21_ || Boolean(param1))
                                                                                                   {
                                                                                                      §§push(§§pop() * §§pop().x);
                                                                                                      if(!_loc22_)
                                                                                                      {
                                                                                                         _loc14_ = §§pop();
                                                                                                         break loop5;
                                                                                                      }
                                                                                                      §§goto(addr04fe);
                                                                                                   }
                                                                                                   else
                                                                                                   {
                                                                                                      §§goto(addr06ff);
                                                                                                   }
                                                                                                }
                                                                                                else
                                                                                                {
                                                                                                   §§goto(addr0479);
                                                                                                }
                                                                                             }
                                                                                             else
                                                                                             {
                                                                                                §§goto(addr068c);
                                                                                             }
                                                                                          }
                                                                                          §§goto(addr0485);
                                                                                       }
                                                                                       §§goto(addr04a4);
                                                                                    }
                                                                                    §§goto(addr04cf);
                                                                                 }
                                                                                 §§goto(addr04db);
                                                                              }
                                                                              §§goto(addr050f);
                                                                           }
                                                                           else
                                                                           {
                                                                              §§goto(addr0551);
                                                                           }
                                                                        }
                                                                        §§goto(addr06a0);
                                                                     }
                                                                     §§goto(addr07df);
                                                                  }
                                                                  §§goto(addr0a3a);
                                                               }
                                                               §§goto(addr06d3);
                                                            }
                                                            §§goto(addr076e);
                                                         }
                                                         §§goto(addr0a4b);
                                                      }
                                                      §§goto(addr082d);
                                                   }
                                                   §§goto(addr093a);
                                                }
                                                §§goto(addr06de);
                                             }
                                             §§goto(addr06ed);
                                          }
                                          §§goto(addr0949);
                                       }
                                       §§goto(addr06da);
                                    }
                                    §§goto(addr066e);
                                 }
                                 §§goto(addr0680);
                              }
                              §§goto(addr08ad);
                           }
                           §§goto(addr04e0);
                        }
                        §§goto(addr0a38);
                     }
                     §§goto(addr097d);
                  }
                  §§goto(addr09c1);
               }
               §§goto(addr07de);
            }
            §§push(§§pop() * §§pop());
            if(_loc21_ || Boolean(param1))
            {
               §§goto(addr0a96);
            }
            §§goto(addr0a9e);
         }
         while(true)
         {
            loop8:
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
                                                               §§push(param1.dt);
                                                               if(!(_loc22_ && Boolean(param1)))
                                                               {
                                                                  loop62:
                                                                  while(true)
                                                                  {
                                                                     while(true)
                                                                     {
                                                                        §§push(-§§pop());
                                                                        if(_loc21_)
                                                                        {
                                                                           addr0479:
                                                                           §§push(§§pop() * _loc19_);
                                                                           §§push(this.m_u1);
                                                                           if(!_loc21_)
                                                                           {
                                                                              break loop54;
                                                                           }
                                                                           §§push(§§pop() * §§pop().y);
                                                                           if(!_loc21_)
                                                                           {
                                                                              break;
                                                                           }
                                                                           _loc15_ = Number(§§pop());
                                                                           §§push(param1.dt);
                                                                           if(_loc21_)
                                                                           {
                                                                              §§push(-§§pop());
                                                                              §§push(this.m_ratio);
                                                                              if(_loc22_)
                                                                              {
                                                                                 break loop53;
                                                                              }
                                                                              §§push(§§pop() * §§pop() * _loc19_);
                                                                              if(!(_loc21_ || Boolean(_loc2_)))
                                                                              {
                                                                                 break loop62;
                                                                              }
                                                                           }
                                                                           else
                                                                           {
                                                                              §§goto(addr07b8);
                                                                           }
                                                                        }
                                                                        §§push(this.m_u2);
                                                                        if(_loc22_)
                                                                        {
                                                                           break loop60;
                                                                        }
                                                                        §§push(§§pop().x);
                                                                        if(_loc22_)
                                                                        {
                                                                           break loop59;
                                                                        }
                                                                        §§push(§§pop() * §§pop());
                                                                        if(!_loc22_)
                                                                        {
                                                                           §§push(Number(§§pop()));
                                                                           break;
                                                                        }
                                                                        §§goto(addr0734);
                                                                     }
                                                                     addr04cf:
                                                                     _loc16_ = §§pop();
                                                                     if(_loc21_)
                                                                     {
                                                                        §§push(param1.dt);
                                                                        break;
                                                                     }
                                                                     break loop58;
                                                                  }
                                                                  addr04db:
                                                                  addr04e0:
                                                                  §§push(-§§pop() * this.m_ratio * _loc19_);
                                                                  if(!_loc22_)
                                                                  {
                                                                     §§push(this.m_u2);
                                                                     if(_loc21_ || Boolean(_loc3_))
                                                                     {
                                                                        addr04fe:
                                                                        _loc17_ = §§pop() * §§pop().y;
                                                                        if(_loc21_ || Boolean(this))
                                                                        {
                                                                           addr050f:
                                                                           §§push(_loc2_.m_linearVelocity);
                                                                           if(_loc21_)
                                                                           {
                                                                              §§push(_loc2_.m_linearVelocity.x);
                                                                              if(!_loc22_)
                                                                              {
                                                                                 loop64:
                                                                                 while(true)
                                                                                 {
                                                                                    while(true)
                                                                                    {
                                                                                       §§push(_loc2_.m_invMass);
                                                                                       §§push(_loc14_);
                                                                                       if(!(_loc22_ && Boolean(_loc2_)))
                                                                                       {
                                                                                          §§push(§§pop() * §§pop());
                                                                                          if(!(_loc21_ || Boolean(_loc3_)))
                                                                                          {
                                                                                             break loop49;
                                                                                          }
                                                                                          §§push(§§pop() + §§pop());
                                                                                          if(_loc22_)
                                                                                          {
                                                                                             break loop48;
                                                                                          }
                                                                                          §§pop().x = §§pop();
                                                                                          §§push(_loc2_.m_linearVelocity);
                                                                                          §§push(_loc2_.m_linearVelocity);
                                                                                          if(!(_loc21_ || Boolean(this)))
                                                                                          {
                                                                                             break loop47;
                                                                                          }
                                                                                          §§push(§§pop().y);
                                                                                          §§push(_loc2_.m_invMass);
                                                                                          §§push(_loc15_);
                                                                                          if(!_loc21_)
                                                                                          {
                                                                                             break;
                                                                                          }
                                                                                          §§pop().y = §§pop() + §§pop() * §§pop();
                                                                                          §§push(_loc2_);
                                                                                          §§push(_loc2_.m_angularVelocity);
                                                                                          if(!_loc22_)
                                                                                          {
                                                                                             §§push(_loc2_.m_invI);
                                                                                             if(!(_loc22_ && Boolean(this)))
                                                                                             {
                                                                                                §§push(_loc5_);
                                                                                                if(_loc21_ || Boolean(this))
                                                                                                {
                                                                                                   while(true)
                                                                                                   {
                                                                                                      §§push(_loc15_);
                                                                                                      if(_loc21_)
                                                                                                      {
                                                                                                         §§push(§§pop() * §§pop());
                                                                                                         if(_loc22_ && Boolean(param1))
                                                                                                         {
                                                                                                            break;
                                                                                                         }
                                                                                                         §§push(_loc6_);
                                                                                                         if(_loc21_)
                                                                                                         {
                                                                                                            §§push(§§pop() * _loc14_);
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
                                                                                          §§push(_loc3_.m_linearVelocity);
                                                                                          if(!(_loc21_ || Boolean(_loc2_)))
                                                                                          {
                                                                                             break loop64;
                                                                                          }
                                                                                          §§push(_loc3_.m_linearVelocity);
                                                                                          if(!(_loc21_ || Boolean(_loc2_)))
                                                                                          {
                                                                                             break loop61;
                                                                                          }
                                                                                          §§push(§§pop().x);
                                                                                          §§push(_loc3_.m_invMass);
                                                                                          §§push(_loc16_);
                                                                                       }
                                                                                       §§pop().x = §§pop() + §§pop() * §§pop();
                                                                                       addr0601:
                                                                                       §§push(_loc3_.m_linearVelocity);
                                                                                       if(!_loc22_)
                                                                                       {
                                                                                          break loop64;
                                                                                       }
                                                                                       break loop46;
                                                                                    }
                                                                                    §§push(§§pop() * §§pop());
                                                                                    if(_loc22_)
                                                                                    {
                                                                                       break loop45;
                                                                                    }
                                                                                    §§pop().y = §§pop() + §§pop();
                                                                                    §§push(_loc3_);
                                                                                    §§push(_loc3_.m_angularVelocity);
                                                                                    if(_loc21_)
                                                                                    {
                                                                                       §§push(_loc3_.m_invI);
                                                                                       if(_loc21_)
                                                                                       {
                                                                                          §§push(_loc8_);
                                                                                          if(!_loc22_)
                                                                                          {
                                                                                             while(true)
                                                                                             {
                                                                                                §§push(_loc17_);
                                                                                                if(_loc21_)
                                                                                                {
                                                                                                   §§push(§§pop() * §§pop());
                                                                                                   if(!(_loc21_ || Boolean(_loc3_)))
                                                                                                   {
                                                                                                      break;
                                                                                                   }
                                                                                                   §§push(_loc9_);
                                                                                                   if(_loc21_ || Boolean(_loc2_))
                                                                                                   {
                                                                                                      §§push(§§pop() * _loc16_);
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
                                                                                    §§push(this.m_limitState1);
                                                                                    if(!(_loc21_ || Boolean(_loc3_)))
                                                                                    {
                                                                                       break loop44;
                                                                                    }
                                                                                    if(§§pop() != e_atUpperLimit)
                                                                                    {
                                                                                       break loop43;
                                                                                    }
                                                                                    §§push(_loc2_.m_linearVelocity.x);
                                                                                    §§push(_loc2_.m_angularVelocity);
                                                                                    if(!(_loc21_ || Boolean(param1)))
                                                                                    {
                                                                                       break loop8;
                                                                                    }
                                                                                    _loc10_ = §§pop() + -§§pop() * _loc6_;
                                                                                    §§push(_loc2_.m_linearVelocity.y);
                                                                                    if(_loc22_)
                                                                                    {
                                                                                       continue loop34;
                                                                                    }
                                                                                 }
                                                                                 §§push(_loc3_.m_linearVelocity.y);
                                                                                 §§push(_loc3_.m_invMass);
                                                                                 §§push(_loc17_);
                                                                                 if(_loc21_)
                                                                                 {
                                                                                    break loop65;
                                                                                 }
                                                                                 break loop22;
                                                                              }
                                                                              break loop26;
                                                                           }
                                                                           break loop34;
                                                                        }
                                                                        break loop50;
                                                                     }
                                                                     break loop51;
                                                                  }
                                                                  break loop52;
                                                               }
                                                               §§push(_loc2_.m_angularVelocity);
                                                               break loop53;
                                                            }
                                                            §§goto(addr0aac);
                                                         }
                                                         §§goto(addr0a61);
                                                      }
                                                      §§goto(addr07c9);
                                                   }
                                                   §§goto(addr0a7b);
                                                }
                                                §§goto(addr07dc);
                                             }
                                             loop55:
                                             while(true)
                                             {
                                                §§push(_loc5_);
                                                if(_loc21_ || Boolean(param1))
                                                {
                                                   §§push(§§pop() + §§pop() * §§pop());
                                                   if(_loc22_ && Boolean(param1))
                                                   {
                                                      break;
                                                   }
                                                   _loc11_ = §§pop();
                                                   §§push(this.m_u1.x * _loc10_);
                                                   if(_loc22_ && Boolean(_loc2_))
                                                   {
                                                      continue loop36;
                                                   }
                                                   §§push(this.m_u1);
                                                   if(_loc22_ && Boolean(_loc2_))
                                                   {
                                                      break loop54;
                                                   }
                                                   §§push(§§pop().y);
                                                   §§push(_loc11_);
                                                }
                                                §§push(§§pop() * §§pop());
                                                if(!_loc22_)
                                                {
                                                   §§push(§§pop() + §§pop());
                                                   if(!_loc22_)
                                                   {
                                                      §§push(-§§pop());
                                                      if(_loc22_ && Boolean(_loc2_))
                                                      {
                                                         continue loop36;
                                                      }
                                                      _loc18_ = Number(§§pop());
                                                      if(!_loc21_)
                                                      {
                                                         break loop20;
                                                      }
                                                      loop56:
                                                      while(true)
                                                      {
                                                         while(true)
                                                         {
                                                            §§push(param1.inv_dt);
                                                            if(_loc21_)
                                                            {
                                                               addr0734:
                                                               §§push(-§§pop());
                                                               §§push(this.m_limitMass1);
                                                               if(!(_loc21_ || Boolean(param1)))
                                                               {
                                                                  break;
                                                               }
                                                               §§push(§§pop() * §§pop());
                                                               if(!(_loc21_ || Boolean(_loc3_)))
                                                               {
                                                                  break loop56;
                                                               }
                                                               §§push(§§pop() * _loc18_);
                                                            }
                                                            addr0759:
                                                            _loc19_ = Number(§§pop());
                                                            if(_loc21_ || Boolean(this))
                                                            {
                                                               §§push(this.m_limitForce1);
                                                               break loop55;
                                                            }
                                                            §§goto(addr08ad);
                                                         }
                                                         §§goto(addr097b);
                                                      }
                                                      §§goto(addr0a4c);
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr07b9);
                                                   }
                                                }
                                                §§goto(addr0a38);
                                             }
                                             addr076e:
                                             _loc20_ = §§pop();
                                             §§push(this);
                                             §§push(b2Math);
                                             §§push(0);
                                             §§push(this.m_limitForce1);
                                             if(_loc21_ || Boolean(this))
                                             {
                                                §§push(§§pop() + _loc19_);
                                             }
                                             §§pop().m_limitForce1 = §§pop().b2Max(§§pop(),§§pop());
                                             §§push(this.m_limitForce1);
                                             if(_loc21_ || Boolean(param1))
                                             {
                                                §§push(§§pop() - _loc20_);
                                                continue loop34;
                                             }
                                             §§goto(addr0801);
                                          }
                                          §§goto(addr0a39);
                                       }
                                       §§goto(addr0a9a);
                                    }
                                    §§goto(addr0950);
                                 }
                                 §§goto(addr0ab7);
                              }
                              §§goto(addr084b);
                           }
                           §§goto(addr0ac9);
                        }
                        §§goto(addr0927);
                     }
                     §§goto(addr0854);
                  }
                  §§goto(addr0909);
               }
               §§goto(addr0905);
            }
            §§goto(addr0a02);
         }
         loop9:
         while(true)
         {
            loop10:
            while(true)
            {
               loop15:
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
                                                   while(true)
                                                   {
                                                      loop31:
                                                      while(true)
                                                      {
                                                         loop34:
                                                         while(true)
                                                         {
                                                            loop35:
                                                            while(true)
                                                            {
                                                               §§push(Number(§§pop()));
                                                               if(!_loc22_)
                                                               {
                                                                  _loc19_ = §§pop();
                                                                  loop36:
                                                                  while(true)
                                                                  {
                                                                     while(true)
                                                                     {
                                                                        §§push(param1.dt);
                                                                        if(!_loc22_)
                                                                        {
                                                                           addr07b9:
                                                                           addr07b8:
                                                                           §§push(-§§pop());
                                                                           §§push(_loc19_);
                                                                           if(_loc22_ && Boolean(param1))
                                                                           {
                                                                              break;
                                                                           }
                                                                           §§push(§§pop() * §§pop());
                                                                           §§push(this.m_u1);
                                                                           if(!(_loc21_ || Boolean(this)))
                                                                           {
                                                                              break loop36;
                                                                           }
                                                                           §§push(§§pop() * §§pop().x);
                                                                        }
                                                                        addr07df:
                                                                        §§push(Number(§§pop()));
                                                                        if(!(_loc21_ || Boolean(this)))
                                                                        {
                                                                           break loop29;
                                                                        }
                                                                        _loc14_ = §§pop();
                                                                        while(true)
                                                                        {
                                                                           while(true)
                                                                           {
                                                                              if(!(_loc22_ && Boolean(_loc3_)))
                                                                              {
                                                                                 addr0801:
                                                                                 §§push(-param1.dt);
                                                                                 §§push(_loc19_);
                                                                                 if(_loc21_)
                                                                                 {
                                                                                    §§push(§§pop() * §§pop());
                                                                                    §§push(this.m_u1);
                                                                                    break loop36;
                                                                                 }
                                                                                 §§goto(addr097b);
                                                                              }
                                                                              §§goto(addr0950);
                                                                           }
                                                                           §§goto(addr0959);
                                                                        }
                                                                        §§goto(addr097c);
                                                                     }
                                                                     §§push(§§pop() * §§pop());
                                                                     if(!(_loc21_ || Boolean(param1)))
                                                                     {
                                                                        break loop9;
                                                                     }
                                                                  }
                                                                  §§push(§§pop().y);
                                                                  if(!_loc21_)
                                                                  {
                                                                     break loop10;
                                                                  }
                                                                  §§push(§§pop() * §§pop());
                                                                  if(_loc22_)
                                                                  {
                                                                     break loop28;
                                                                  }
                                                                  §§push(Number(§§pop()));
                                                                  if(_loc22_ && Boolean(_loc3_))
                                                                  {
                                                                     break loop28;
                                                                  }
                                                                  _loc15_ = §§pop();
                                                                  while(true)
                                                                  {
                                                                     if(_loc21_)
                                                                     {
                                                                        §§push(_loc2_.m_linearVelocity);
                                                                        if(!(_loc21_ || Boolean(param1)))
                                                                        {
                                                                           break;
                                                                        }
                                                                        §§push(_loc2_.m_linearVelocity.x);
                                                                        §§push(_loc2_.m_invMass);
                                                                        if(!_loc21_)
                                                                        {
                                                                           break loop23;
                                                                        }
                                                                        §§push(_loc14_);
                                                                        if(!(_loc21_ || Boolean(param1)))
                                                                        {
                                                                           break loop27;
                                                                        }
                                                                        §§push(§§pop() + §§pop() * §§pop());
                                                                        if(!(_loc21_ || Boolean(this)))
                                                                        {
                                                                           break loop26;
                                                                        }
                                                                        §§pop().x = §§pop();
                                                                        if(!(_loc21_ || Boolean(_loc2_)))
                                                                        {
                                                                           break loop25;
                                                                        }
                                                                        §§push(_loc2_.m_linearVelocity);
                                                                        §§push(_loc2_.m_linearVelocity.y);
                                                                        if(_loc22_)
                                                                        {
                                                                           break loop24;
                                                                        }
                                                                        §§push(_loc2_.m_invMass);
                                                                        if(_loc22_)
                                                                        {
                                                                           break loop23;
                                                                        }
                                                                        §§push(_loc15_);
                                                                        if(!_loc21_)
                                                                        {
                                                                           break loop22;
                                                                        }
                                                                        §§pop().y = §§pop() + §§pop() * §§pop();
                                                                        if(_loc22_)
                                                                        {
                                                                           break loop21;
                                                                        }
                                                                        §§push(_loc2_);
                                                                        §§push(_loc2_.m_angularVelocity);
                                                                        if(_loc21_ || Boolean(_loc3_))
                                                                        {
                                                                           §§push(_loc2_.m_invI);
                                                                           if(_loc21_)
                                                                           {
                                                                              loop39:
                                                                              while(true)
                                                                              {
                                                                                 while(true)
                                                                                 {
                                                                                    §§push(_loc5_);
                                                                                    if(_loc21_)
                                                                                    {
                                                                                       §§push(_loc15_);
                                                                                       if(_loc22_)
                                                                                       {
                                                                                          break;
                                                                                       }
                                                                                       §§push(§§pop() * §§pop());
                                                                                       if(!(_loc21_ || Boolean(param1)))
                                                                                       {
                                                                                          break loop39;
                                                                                       }
                                                                                    }
                                                                                    §§push(_loc6_);
                                                                                    if(_loc21_ || Boolean(param1))
                                                                                    {
                                                                                       §§push(§§pop() * _loc14_);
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
                                                                        if(_loc22_)
                                                                        {
                                                                           break loop21;
                                                                        }
                                                                     }
                                                                     addr0905:
                                                                     addr0909:
                                                                     if(this.m_limitState2 == e_atUpperLimit)
                                                                     {
                                                                        if(_loc21_ || Boolean(_loc3_))
                                                                        {
                                                                           §§push(_loc3_.m_linearVelocity);
                                                                           if(_loc21_)
                                                                           {
                                                                              addr0927:
                                                                              §§push(§§pop().x);
                                                                              if(!(_loc22_ && Boolean(param1)))
                                                                              {
                                                                                 addr093a:
                                                                                 §§push(-_loc3_.m_angularVelocity);
                                                                                 if(_loc21_ || Boolean(_loc3_))
                                                                                 {
                                                                                    addr0949:
                                                                                    _loc12_ = §§pop() + §§pop() * _loc9_;
                                                                                    addr0950:
                                                                                    §§push(_loc3_.m_linearVelocity);
                                                                                    if(!_loc22_)
                                                                                    {
                                                                                       break;
                                                                                    }
                                                                                    break loop34;
                                                                                 }
                                                                                 break loop35;
                                                                              }
                                                                              addr097d:
                                                                              _loc13_ = §§pop();
                                                                              addr097c:
                                                                              §§push(this.m_u2.x);
                                                                              §§push(_loc12_);
                                                                              if(_loc21_)
                                                                              {
                                                                                 break loop37;
                                                                              }
                                                                              break loop10;
                                                                           }
                                                                           break loop15;
                                                                        }
                                                                        break loop19;
                                                                     }
                                                                     break loop20;
                                                                  }
                                                                  addr0959:
                                                                  §§push(§§pop().y);
                                                                  if(_loc21_)
                                                                  {
                                                                     §§push(_loc3_.m_angularVelocity);
                                                                     if(!_loc21_)
                                                                     {
                                                                        break loop31;
                                                                     }
                                                                     §§push(_loc8_);
                                                                     if(_loc22_ && Boolean(_loc2_))
                                                                     {
                                                                        continue loop32;
                                                                     }
                                                                     addr097b:
                                                                     §§goto(addr097c);
                                                                     §§push(§§pop() + §§pop() * §§pop());
                                                                  }
                                                                  §§goto(addr0a08);
                                                               }
                                                               §§push(this.m_u2);
                                                               if(!(_loc22_ && Boolean(_loc3_)))
                                                               {
                                                                  §§push(§§pop().y);
                                                                  §§push(_loc13_);
                                                                  continue loop32;
                                                               }
                                                               §§goto(addr0a61);
                                                            }
                                                            §§goto(addr0a63);
                                                         }
                                                         §§goto(addr0ac6);
                                                      }
                                                      §§goto(addr0a4e);
                                                   }
                                                   while(true)
                                                   {
                                                      while(true)
                                                      {
                                                         §§push(§§pop() * §§pop());
                                                         if(!_loc22_)
                                                         {
                                                            break loop10;
                                                         }
                                                         §§goto(addr0a9c);
                                                      }
                                                      §§goto(addr0a9e);
                                                   }
                                                   §§goto(addr0aa6);
                                                }
                                                §§goto(addr0a64);
                                             }
                                             §§goto(addr0a36);
                                          }
                                          §§goto(addr0ad6);
                                       }
                                       §§goto(addr0ad1);
                                    }
                                    §§goto(addr0a0b);
                                 }
                                 §§goto(addr0ab4);
                              }
                              §§goto(addr0ad4);
                           }
                           §§goto(addr0ab9);
                        }
                        §§goto(addr0a04);
                     }
                     §§goto(addr0b27);
                  }
                  §§goto(addr09e0);
               }
               §§goto(addr0aa9);
            }
            addr0a02:
            §§push(§§pop() + §§pop());
            if(_loc21_)
            {
               addr09c1:
               while(true)
               {
                  §§push(-§§pop());
                  if(!(_loc22_ && Boolean(_loc3_)))
                  {
                     _loc18_ = §§pop();
                     if(_loc22_ && Boolean(param1))
                     {
                        break;
                     }
                     §§push(param1.inv_dt);
                  }
                  §§push(-§§pop());
                  §§push(this.m_limitMass2);
                  if(_loc21_ || Boolean(param1))
                  {
                     addr0a3a:
                     §§push(§§pop() * §§pop());
                     if(_loc21_)
                     {
                        §§push(_loc18_);
                        break loop8;
                     }
                     _loc19_ = §§pop();
                     while(true)
                     {
                        if(_loc21_)
                        {
                           §§push(param1.dt);
                           if(!_loc22_)
                           {
                              addr0a4e:
                              addr0a4c:
                              addr0a4b:
                              §§push(-§§pop() * _loc19_);
                           }
                           break loop9;
                        }
                        §§goto(addr0ac3);
                     }
                     §§goto(addr0ada);
                  }
                  addr0a38:
                  addr0a39:
                  §§goto(addr0a3a);
               }
               §§goto(addr0aa6);
               §§push(§§pop() - §§pop());
            }
            _loc19_ = §§pop();
            addr0a08:
            _loc20_ = this.m_limitForce2;
            addr0a0b:
            §§push(this);
            §§push(b2Math);
            §§push(0);
            §§push(this.m_limitForce2);
            if(_loc21_ || Boolean(_loc2_))
            {
               §§push(§§pop() + _loc19_);
            }
            §§pop().m_limitForce2 = §§pop().b2Max(§§pop(),§§pop());
            while(true)
            {
               if(!_loc22_)
               {
                  addr0a36:
                  §§goto(addr0a38);
                  §§push(this.m_limitForce2);
                  §§push(_loc20_);
               }
               §§goto(addr0aa6);
            }
            §§goto(addr0ac3);
            addr0a04:
         }
         while(true)
         {
            addr0a9a:
            §§push(this.m_u2);
            if(_loc21_ || Boolean(this))
            {
               addr0a64:
               addr0a61:
               addr0a63:
               §§push(§§pop() * §§pop().x);
               if(_loc21_)
               {
                  _loc16_ = §§pop();
                  §§goto(addr0aa6);
               }
               addr0a96:
               §§push(this.m_u2);
            }
            §§goto(addr0a9c);
         }
         addr0a9e:
         _loc17_ = §§pop();
         while(true)
         {
            if(!_loc22_)
            {
               addr0aa6:
               addr0aa9:
               addr0aac:
               if(!(_loc22_ && Boolean(_loc2_)))
               {
                  addr0a7b:
                  §§push(-param1.dt);
                  §§push(_loc19_);
                  if(_loc21_)
                  {
                     break loop6;
                  }
                  addr0a9c:
                  §§push(§§pop() * §§pop());
                  break loop11;
               }
               §§push(_loc3_.m_linearVelocity);
               §§push(_loc3_.m_linearVelocity.x);
               if(!_loc22_)
               {
                  addr0ab9:
                  addr0ab4:
                  addr0ab7:
                  §§push(§§pop() + _loc3_.m_invMass * _loc16_);
               }
               §§pop().x = §§pop();
               if(_loc21_)
               {
                  addr0ac3:
                  addr0ac6:
                  addr0ac9:
                  §§push(_loc3_.m_linearVelocity);
                  §§push(_loc3_.m_linearVelocity.y);
                  if(_loc21_)
                  {
                     addr0ad4:
                     addr0ad1:
                     addr0ad6:
                     §§push(§§pop() + _loc3_.m_invMass * _loc17_);
                  }
                  §§pop().y = §§pop();
               }
               §§goto(addr0ada);
            }
            §§goto(addr0ac3);
         }
         addr0ada:
         §§push(_loc3_);
         §§push(_loc3_.m_angularVelocity);
         if(!_loc22_)
         {
            §§push(_loc3_.m_invI);
            if(!_loc22_)
            {
               §§push(_loc8_);
               if(!_loc22_)
               {
                  loop12:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(_loc17_);
                        if(!_loc22_)
                        {
                           §§push(§§pop() * §§pop());
                           if(!_loc21_)
                           {
                              break;
                           }
                           §§push(_loc9_);
                           if(_loc22_ && Boolean(_loc2_))
                           {
                              break loop12;
                           }
                        }
                        §§push(§§pop() * _loc16_);
                        break loop12;
                     }
                  }
                  §§push(§§pop() - §§pop());
                  break loop13;
               }
               §§push(§§pop() * §§pop());
            }
            §§push(§§pop() + §§pop());
         }
         §§pop().m_angularVelocity = §§pop();
         addr0b27:
      }
      
      override public function SolvePositionConstraints() : Boolean
      {
         var _temp_1:* = true;
         var _loc24_:Boolean = false;
         var _loc25_:Boolean = _temp_1;
         var _loc3_:b2Mat22 = null;
         var _loc8_:* = NaN;
         var _loc9_:* = NaN;
         var _loc10_:* = NaN;
         var _loc11_:* = NaN;
         var _loc12_:* = NaN;
         var _loc13_:* = NaN;
         var _loc14_:* = NaN;
         var _loc15_:* = NaN;
         var _loc16_:* = NaN;
         var _loc17_:* = NaN;
         var _loc18_:* = NaN;
         var _loc19_:* = NaN;
         var _loc20_:* = NaN;
         var _loc21_:* = NaN;
         var _loc22_:* = NaN;
         var _loc1_:b2Body = m_body1;
         var _loc2_:b2Body = m_body2;
         while(true)
         {
            §§push(this.m_ground.m_xf.position.x);
            if(!_loc24_)
            {
               §§push(§§pop() + this.m_groundAnchor1.x);
               if(_loc24_ && Boolean(_loc1_))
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
            §§push(this.m_ground.m_xf.position.y);
            if(_loc25_ || Boolean(this))
            {
               §§push(§§pop() + this.m_groundAnchor1.y);
               if(_loc24_ && Boolean(_loc3_))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc5_:* = §§pop();
         while(true)
         {
            §§push(this.m_ground.m_xf.position.x);
            if(_loc25_ || Boolean(_loc1_))
            {
               §§push(§§pop() + this.m_groundAnchor2.x);
               if(_loc24_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc6_:* = §§pop();
         §§push(this.m_ground.m_xf.position.y);
         if(!(_loc24_ && Boolean(_loc3_)))
         {
            §§push(§§pop() + this.m_groundAnchor2.y);
            if(_loc25_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc7_:* = §§pop();
         §§push(0);
         if(!(_loc24_ && Boolean(this)))
         {
            §§push(Number(§§pop()));
         }
         var _loc23_:* = §§pop();
         loop3:
         while(true)
         {
            loop4:
            while(true)
            {
               loop5:
               while(true)
               {
                  if(!_loc24_)
                  {
                     loop42:
                     while(true)
                     {
                        §§push(this.m_state);
                        if(_loc25_)
                        {
                           while(true)
                           {
                              while(true)
                              {
                                 if(§§pop() == e_atUpperLimit)
                                 {
                                    if(!(_loc25_ || Boolean(_loc3_)))
                                    {
                                       break loop42;
                                    }
                                    §§push(_loc1_.m_xf);
                                    if(!(_loc25_ || Boolean(_loc3_)))
                                    {
                                       break;
                                    }
                                    §§push(§§pop().R);
                                    if(!_loc25_)
                                    {
                                       continue loop46;
                                    }
                                    _loc3_ = §§pop();
                                    while(true)
                                    {
                                       loop81:
                                       while(true)
                                       {
                                          if(!_loc24_)
                                          {
                                             loop140:
                                             while(true)
                                             {
                                                loop141:
                                                while(true)
                                                {
                                                   loop142:
                                                   while(true)
                                                   {
                                                      while(true)
                                                      {
                                                         §§push(this.m_localAnchor1);
                                                         if(_loc25_)
                                                         {
                                                            §§push(§§pop().x);
                                                            §§push(_loc1_.m_sweep);
                                                            if(!_loc25_)
                                                            {
                                                               break;
                                                            }
                                                            §§push(§§pop().localCenter);
                                                            if(!_loc25_)
                                                            {
                                                               break loop142;
                                                            }
                                                            §§push(§§pop() - §§pop().x);
                                                            if(_loc24_ && Boolean(_loc1_))
                                                            {
                                                               break loop141;
                                                            }
                                                            _loc8_ = §§pop();
                                                            if(!_loc25_)
                                                            {
                                                               break loop140;
                                                            }
                                                            §§push(this.m_localAnchor1);
                                                         }
                                                         §§push(§§pop().y);
                                                         if(!_loc24_)
                                                         {
                                                            break loop141;
                                                         }
                                                         §§goto(addr01ac);
                                                      }
                                                      §§goto(addr0198);
                                                   }
                                                   §§push(§§pop() - §§pop().y);
                                                   if(!(_loc25_ || Boolean(this)))
                                                   {
                                                      break loop81;
                                                   }
                                                   addr01ac:
                                                   _loc9_ = Number(§§pop());
                                                   if(!_loc24_)
                                                   {
                                                      break loop140;
                                                   }
                                                   continue loop104;
                                                }
                                                addr0198:
                                                §§push(_loc1_.m_sweep.localCenter);
                                                break loop142;
                                             }
                                          }
                                          break loop140;
                                       }
                                       _loc22_ = §§pop();
                                       if(!_loc24_)
                                       {
                                          §§push(_loc3_.col1.y);
                                          if(_loc25_)
                                          {
                                             §§push(§§pop() * _loc8_ + _loc3_.col2.y * _loc9_);
                                             if(_loc25_)
                                             {
                                                §§push(Number(§§pop()));
                                                if(!_loc24_)
                                                {
                                                   _loc9_ = §§pop();
                                                   if(!(_loc25_ || Boolean(_loc1_)))
                                                   {
                                                      continue loop104;
                                                   }
                                                   §§push(_loc22_);
                                                }
                                             }
                                             §§push(Number(§§pop()));
                                          }
                                          _loc8_ = §§pop();
                                       }
                                       continue loop104;
                                    }
                                    _loc3_ = _loc2_.m_xf.R;
                                    loop82:
                                    while(true)
                                    {
                                       loop83:
                                       while(true)
                                       {
                                          loop104:
                                          while(true)
                                          {
                                             while(true)
                                             {
                                                §§push(this.m_localAnchor2);
                                                if(_loc25_)
                                                {
                                                   §§push(§§pop().x);
                                                   §§push(_loc2_.m_sweep);
                                                   if(!_loc25_)
                                                   {
                                                      break;
                                                   }
                                                   §§push(§§pop().localCenter);
                                                   if(_loc24_ && Boolean(_loc1_))
                                                   {
                                                      break loop104;
                                                   }
                                                   §§push(§§pop() - §§pop().x);
                                                   if(_loc24_ && Boolean(_loc3_))
                                                   {
                                                      break loop83;
                                                   }
                                                   §§push(Number(§§pop()));
                                                   if(!_loc25_)
                                                   {
                                                      break loop82;
                                                   }
                                                   _loc10_ = §§pop();
                                                   §§push(this.m_localAnchor2);
                                                }
                                                §§push(§§pop().y);
                                                if(!_loc24_)
                                                {
                                                   §§push(_loc2_.m_sweep);
                                                   break;
                                                }
                                                break loop117;
                                             }
                                             §§push(§§pop().localCenter);
                                             break;
                                          }
                                          while(true)
                                          {
                                             §§push(§§pop() - §§pop().y);
                                             if(_loc25_)
                                             {
                                                §§push(Number(§§pop()));
                                                if(_loc24_)
                                                {
                                                   break;
                                                }
                                                _loc11_ = §§pop();
                                                loop135:
                                                while(true)
                                                {
                                                   loop136:
                                                   while(true)
                                                   {
                                                      loop137:
                                                      while(true)
                                                      {
                                                         §§push(_loc3_.col1);
                                                         if(_loc25_)
                                                         {
                                                            while(true)
                                                            {
                                                               while(true)
                                                               {
                                                                  §§push(§§pop().x);
                                                                  if(_loc25_)
                                                                  {
                                                                     §§push(_loc10_);
                                                                     if(!_loc24_)
                                                                     {
                                                                        §§push(§§pop() * §§pop());
                                                                        §§push(_loc3_.col2);
                                                                        if(_loc24_ && Boolean(_loc3_))
                                                                        {
                                                                           break loop137;
                                                                        }
                                                                        §§push(§§pop().x);
                                                                        §§push(_loc11_);
                                                                        if(_loc24_ && Boolean(_loc2_))
                                                                        {
                                                                           break loop136;
                                                                        }
                                                                        §§push(§§pop() * §§pop());
                                                                        if(!(_loc25_ || Boolean(_loc2_)))
                                                                        {
                                                                           break loop135;
                                                                        }
                                                                        _loc22_ = §§pop() + §§pop();
                                                                        §§push(_loc3_.col1.y * _loc10_);
                                                                        if(_loc25_ || Boolean(this))
                                                                        {
                                                                           §§push(_loc3_.col2);
                                                                           break loop137;
                                                                        }
                                                                        §§goto(addr03cf);
                                                                     }
                                                                     else
                                                                     {
                                                                        §§goto(addr036f);
                                                                     }
                                                                  }
                                                                  §§goto(addr039c);
                                                               }
                                                               §§goto(addr03a8);
                                                            }
                                                            §§goto(addr070a);
                                                         }
                                                         §§goto(addr02f8);
                                                      }
                                                      §§push(§§pop().y);
                                                      §§push(_loc11_);
                                                      if(!_loc25_)
                                                      {
                                                         break;
                                                      }
                                                      §§push(§§pop() + §§pop() * §§pop());
                                                      if(!_loc24_)
                                                      {
                                                         break loop83;
                                                      }
                                                      §§goto(addr0679);
                                                   }
                                                   §§goto(addr05a1);
                                                }
                                                §§goto(addr0648);
                                             }
                                             §§goto(addr06b6);
                                          }
                                          §§goto(addr0725);
                                       }
                                       §§push(Number(§§pop()));
                                       if(_loc25_ || Boolean(_loc1_))
                                       {
                                          _loc11_ = §§pop();
                                          loop105:
                                          while(true)
                                          {
                                             loop106:
                                             while(true)
                                             {
                                                loop107:
                                                while(true)
                                                {
                                                   loop108:
                                                   while(true)
                                                   {
                                                      loop109:
                                                      while(true)
                                                      {
                                                         loop115:
                                                         while(true)
                                                         {
                                                            loop117:
                                                            while(true)
                                                            {
                                                               loop118:
                                                               while(true)
                                                               {
                                                                  loop119:
                                                                  while(true)
                                                                  {
                                                                     loop120:
                                                                     while(true)
                                                                     {
                                                                        loop121:
                                                                        while(true)
                                                                        {
                                                                           loop122:
                                                                           while(true)
                                                                           {
                                                                              loop123:
                                                                              while(true)
                                                                              {
                                                                                 loop124:
                                                                                 while(true)
                                                                                 {
                                                                                    while(true)
                                                                                    {
                                                                                       §§push(Number(_loc22_));
                                                                                       if(_loc25_ || Boolean(_loc3_))
                                                                                       {
                                                                                          _loc10_ = §§pop();
                                                                                          if(!(_loc25_ || Boolean(_loc3_)))
                                                                                          {
                                                                                             continue loop85;
                                                                                          }
                                                                                          §§push(_loc1_.m_sweep);
                                                                                          if(_loc25_ || Boolean(_loc3_))
                                                                                          {
                                                                                             §§push(§§pop().c.x);
                                                                                             if(!_loc25_)
                                                                                             {
                                                                                                break loop123;
                                                                                             }
                                                                                             §§push(§§pop() + _loc8_);
                                                                                             if(_loc24_ && Boolean(this))
                                                                                             {
                                                                                                break loop122;
                                                                                             }
                                                                                             _loc12_ = §§pop();
                                                                                             if(!_loc24_)
                                                                                             {
                                                                                                §§push(_loc1_.m_sweep.c.y);
                                                                                                if(_loc24_ && Boolean(this))
                                                                                                {
                                                                                                   break;
                                                                                                }
                                                                                                §§push(§§pop() + _loc9_);
                                                                                                if(!_loc25_)
                                                                                                {
                                                                                                   break loop124;
                                                                                                }
                                                                                                _loc13_ = Number(§§pop());
                                                                                             }
                                                                                             §§push(_loc2_.m_sweep);
                                                                                             if(!(_loc25_ || Boolean(_loc1_)))
                                                                                             {
                                                                                                break loop121;
                                                                                             }
                                                                                          }
                                                                                          loop126:
                                                                                          while(true)
                                                                                          {
                                                                                             loop127:
                                                                                             while(true)
                                                                                             {
                                                                                                loop128:
                                                                                                while(true)
                                                                                                {
                                                                                                   loop129:
                                                                                                   while(true)
                                                                                                   {
                                                                                                      §§push(§§pop().c.x + _loc10_);
                                                                                                      if(!(_loc24_ && Boolean(this)))
                                                                                                      {
                                                                                                         addr03cf:
                                                                                                         _loc14_ = §§pop();
                                                                                                         §§push(_loc2_.m_sweep.c);
                                                                                                         if(_loc25_)
                                                                                                         {
                                                                                                            §§push(§§pop().y);
                                                                                                            if(_loc24_)
                                                                                                            {
                                                                                                               break loop82;
                                                                                                            }
                                                                                                            while(true)
                                                                                                            {
                                                                                                               §§push(§§pop() + _loc11_);
                                                                                                               if(!(_loc24_ && Boolean(_loc2_)))
                                                                                                               {
                                                                                                                  _loc15_ = §§pop();
                                                                                                                  §§push(this.m_u1);
                                                                                                                  if(!(_loc24_ && Boolean(_loc1_)))
                                                                                                                  {
                                                                                                                     while(true)
                                                                                                                     {
                                                                                                                        §§push(_loc12_);
                                                                                                                        if(_loc25_ || Boolean(this))
                                                                                                                        {
                                                                                                                           §§push(_loc4_);
                                                                                                                           if(_loc24_ && Boolean(_loc3_))
                                                                                                                           {
                                                                                                                              break;
                                                                                                                           }
                                                                                                                           §§push(§§pop() - §§pop());
                                                                                                                           if(_loc24_)
                                                                                                                           {
                                                                                                                              break loop128;
                                                                                                                           }
                                                                                                                        }
                                                                                                                        §§push(_loc13_);
                                                                                                                        if(_loc25_)
                                                                                                                        {
                                                                                                                           break;
                                                                                                                        }
                                                                                                                        addr043c:
                                                                                                                        §§pop().Set(§§pop(),§§pop());
                                                                                                                        §§push(this.m_u2);
                                                                                                                        if(_loc24_ && Boolean(this))
                                                                                                                        {
                                                                                                                           break loop127;
                                                                                                                        }
                                                                                                                        while(true)
                                                                                                                        {
                                                                                                                           §§push(_loc14_);
                                                                                                                           if(_loc25_ || Boolean(_loc1_))
                                                                                                                           {
                                                                                                                              §§push(_loc6_);
                                                                                                                              if(_loc24_ && Boolean(_loc2_))
                                                                                                                              {
                                                                                                                                 break;
                                                                                                                              }
                                                                                                                              §§push(§§pop() - §§pop());
                                                                                                                              if(!_loc25_)
                                                                                                                              {
                                                                                                                                 break loop129;
                                                                                                                              }
                                                                                                                           }
                                                                                                                           §§push(_loc15_);
                                                                                                                           if(!_loc24_)
                                                                                                                           {
                                                                                                                              §§push(§§pop() - _loc7_);
                                                                                                                           }
                                                                                                                           break;
                                                                                                                        }
                                                                                                                        §§pop().Set(§§pop(),§§pop());
                                                                                                                        if(_loc25_)
                                                                                                                        {
                                                                                                                           §§push(this.m_u1);
                                                                                                                           if(!(_loc25_ || Boolean(_loc3_)))
                                                                                                                           {
                                                                                                                              break loop126;
                                                                                                                           }
                                                                                                                        }
                                                                                                                        else
                                                                                                                        {
                                                                                                                           §§goto(addr0660);
                                                                                                                        }
                                                                                                                     }
                                                                                                                     §§goto(addr043c);
                                                                                                                  }
                                                                                                                  §§push(§§pop().Length());
                                                                                                                  if(!(_loc25_ || Boolean(_loc1_)))
                                                                                                                  {
                                                                                                                     break loop120;
                                                                                                                  }
                                                                                                                  §§push(Number(§§pop()));
                                                                                                                  if(!_loc25_)
                                                                                                                  {
                                                                                                                     break loop119;
                                                                                                                  }
                                                                                                                  _loc16_ = §§pop();
                                                                                                                  if(_loc24_ && Boolean(_loc1_))
                                                                                                                  {
                                                                                                                     break loop118;
                                                                                                                  }
                                                                                                                  §§push(this.m_u2);
                                                                                                                  if(_loc25_)
                                                                                                                  {
                                                                                                                     §§push(§§pop().Length());
                                                                                                                     if(_loc24_ && Boolean(_loc1_))
                                                                                                                     {
                                                                                                                        break loop117;
                                                                                                                     }
                                                                                                                     _loc17_ = Number(§§pop());
                                                                                                                     if(_loc24_)
                                                                                                                     {
                                                                                                                        break loop115;
                                                                                                                     }
                                                                                                                     §§push(_loc16_);
                                                                                                                     §§push(b2Settings.b2_linearSlop);
                                                                                                                     if(!(_loc25_ || Boolean(_loc3_)))
                                                                                                                     {
                                                                                                                        break loop109;
                                                                                                                     }
                                                                                                                     if(§§pop() > §§pop())
                                                                                                                     {
                                                                                                                        if(_loc24_ && Boolean(this))
                                                                                                                        {
                                                                                                                           break loop108;
                                                                                                                        }
                                                                                                                        §§push(this.m_u1);
                                                                                                                        if(_loc25_ || Boolean(_loc3_))
                                                                                                                        {
                                                                                                                           break loop126;
                                                                                                                        }
                                                                                                                     }
                                                                                                                     else
                                                                                                                     {
                                                                                                                        §§push(this.m_u1);
                                                                                                                     }
                                                                                                                     §§pop().SetZero();
                                                                                                                     if(_loc24_)
                                                                                                                     {
                                                                                                                        break loop107;
                                                                                                                     }
                                                                                                                     §§goto(addr0546);
                                                                                                                  }
                                                                                                                  §§goto(addr0563);
                                                                                                               }
                                                                                                               §§goto(addr0679);
                                                                                                            }
                                                                                                            §§goto(addr0725);
                                                                                                         }
                                                                                                         else
                                                                                                         {
                                                                                                            §§goto(addr0784);
                                                                                                         }
                                                                                                      }
                                                                                                      §§goto(addr04b0);
                                                                                                   }
                                                                                                   §§goto(addr0568);
                                                                                                }
                                                                                                §§goto(addr052a);
                                                                                             }
                                                                                             §§pop().SetZero();
                                                                                             if(_loc24_ && Boolean(this))
                                                                                             {
                                                                                                break loop107;
                                                                                             }
                                                                                             §§goto(addr0586);
                                                                                          }
                                                                                          addr052a:
                                                                                          §§pop().Multiply(1 / _loc16_);
                                                                                          if(!_loc25_)
                                                                                          {
                                                                                             break loop115;
                                                                                          }
                                                                                          addr0546:
                                                                                          if(_loc17_ <= b2Settings.b2_linearSlop)
                                                                                          {
                                                                                             §§push(this.m_u2);
                                                                                             break loop127;
                                                                                          }
                                                                                          §§push(this.m_u2);
                                                                                          if(!(_loc25_ || Boolean(_loc3_)))
                                                                                          {
                                                                                             break loop127;
                                                                                          }
                                                                                          addr0568:
                                                                                          §§pop().Multiply(1 / _loc17_);
                                                                                          addr0586:
                                                                                          §§push(this.m_constant);
                                                                                          §§push(_loc16_);
                                                                                          if(_loc24_ && Boolean(this))
                                                                                          {
                                                                                             break loop106;
                                                                                          }
                                                                                          §§push(§§pop() - §§pop() - this.m_ratio * _loc17_);
                                                                                          if(_loc24_ && Boolean(_loc3_))
                                                                                          {
                                                                                             break loop105;
                                                                                          }
                                                                                          §§push(Number(§§pop()));
                                                                                          addr0563:
                                                                                       }
                                                                                       _loc18_ = §§pop();
                                                                                       §§push(b2Math);
                                                                                       §§push(_loc23_);
                                                                                       §§push(_loc18_);
                                                                                       if(!(_loc24_ && Boolean(_loc1_)))
                                                                                       {
                                                                                          §§push(-§§pop());
                                                                                       }
                                                                                       §§push(Number(§§pop().b2Max(§§pop(),§§pop())));
                                                                                       if(_loc25_ || Boolean(_loc1_))
                                                                                       {
                                                                                          break loop122;
                                                                                       }
                                                                                       break loop101;
                                                                                    }
                                                                                    §§goto(addr070a);
                                                                                 }
                                                                                 §§goto(addr06c8);
                                                                              }
                                                                              §§goto(addr06c7);
                                                                           }
                                                                           _loc23_ = §§pop();
                                                                           if(_loc25_ || Boolean(_loc2_))
                                                                           {
                                                                              break loop108;
                                                                           }
                                                                           break loop85;
                                                                        }
                                                                        §§goto(addr08ac);
                                                                     }
                                                                     §§goto(addr06eb);
                                                                  }
                                                                  §§goto(addr0646);
                                                               }
                                                               §§goto(addr074d);
                                                            }
                                                            §§goto(addr0650);
                                                         }
                                                         §§goto(addr0807);
                                                      }
                                                      §§push(§§pop() - §§pop());
                                                      if(!_loc25_)
                                                      {
                                                         break loop112;
                                                      }
                                                      while(true)
                                                      {
                                                         §§push(Number(§§pop()));
                                                         if(_loc25_)
                                                         {
                                                            §§goto(addr06b6);
                                                         }
                                                         §§goto(addr06c7);
                                                      }
                                                      §§goto(addr0703);
                                                   }
                                                   while(true)
                                                   {
                                                      §§push(b2Math);
                                                      §§push(_loc18_);
                                                      if(_loc25_ || Boolean(_loc3_))
                                                      {
                                                         §§push(b2Settings.b2_linearSlop);
                                                         if(!(_loc25_ || Boolean(_loc2_)))
                                                         {
                                                            break;
                                                         }
                                                         §§push(§§pop() + §§pop());
                                                      }
                                                      §§push(b2Settings.b2_maxLinearCorrection);
                                                      if(!(_loc24_ && Boolean(_loc3_)))
                                                      {
                                                         break;
                                                      }
                                                      addr0626:
                                                      §§push(§§pop().b2Clamp(§§pop(),§§pop(),0));
                                                      if(!_loc25_)
                                                      {
                                                         break loop105;
                                                      }
                                                      _loc18_ = Number(§§pop());
                                                      if(!_loc24_)
                                                      {
                                                         §§push(-this.m_pulleyMass);
                                                         if(!_loc25_)
                                                         {
                                                            break loop84;
                                                         }
                                                         loop111:
                                                         while(true)
                                                         {
                                                            §§push(§§pop() * _loc18_);
                                                            if(!_loc24_)
                                                            {
                                                               addr0650:
                                                               _loc19_ = §§pop();
                                                               loop112:
                                                               while(true)
                                                               {
                                                                  while(true)
                                                                  {
                                                                     if(_loc25_ || Boolean(_loc3_))
                                                                     {
                                                                        addr0660:
                                                                        §§push(this.m_positionImpulse);
                                                                        if(_loc24_ && Boolean(this))
                                                                        {
                                                                           break;
                                                                        }
                                                                        §§push(Number(§§pop()));
                                                                        if(!_loc25_)
                                                                        {
                                                                           break loop112;
                                                                        }
                                                                        _loc20_ = §§pop();
                                                                        §§push(this);
                                                                        §§push(b2Math);
                                                                        §§push(0);
                                                                        §§push(this.m_positionImpulse);
                                                                        if(_loc25_)
                                                                        {
                                                                           §§push(§§pop() + _loc19_);
                                                                        }
                                                                        §§pop().m_positionImpulse = §§pop().b2Max(§§pop(),§§pop());
                                                                        if(!(_loc25_ || Boolean(_loc3_)))
                                                                        {
                                                                           §§goto(addr08a9);
                                                                        }
                                                                     }
                                                                     §§push(this.m_positionImpulse);
                                                                     §§push(_loc20_);
                                                                     break loop109;
                                                                  }
                                                                  §§goto(addr0725);
                                                               }
                                                               §§goto(addr0768);
                                                            }
                                                            addr06b6:
                                                            var _temp_131:* = §§pop();
                                                            while(true)
                                                            {
                                                               §§push(_temp_131);
                                                               §§push(_temp_131);
                                                               if(_loc25_ || Boolean(_loc3_))
                                                               {
                                                                  _loc19_ = §§pop();
                                                                  break loop111;
                                                               }
                                                               §§goto(addr0703);
                                                            }
                                                            §§goto(addr070a);
                                                         }
                                                         §§push(-§§pop());
                                                         §§push(this.m_u1);
                                                         if(_loc25_ || Boolean(_loc2_))
                                                         {
                                                            §§push(§§pop() * §§pop().x);
                                                            if(!(_loc24_ && Boolean(_loc2_)))
                                                            {
                                                               addr06eb:
                                                               §§push(Number(§§pop()));
                                                               if(!_loc24_)
                                                               {
                                                                  break loop82;
                                                               }
                                                            }
                                                         }
                                                         else
                                                         {
                                                            §§goto(addr0701);
                                                         }
                                                         §§goto(addr070a);
                                                      }
                                                      §§goto(addr08a9);
                                                   }
                                                   §§goto(addr0626);
                                                }
                                                §§goto(addr096d);
                                             }
                                             §§goto(addr075a);
                                          }
                                          §§goto(addr074b);
                                       }
                                       break loop112;
                                    }
                                    _loc12_ = §§pop();
                                    loop84:
                                    while(true)
                                    {
                                       loop85:
                                       while(true)
                                       {
                                          while(true)
                                          {
                                             §§push(-_loc19_);
                                             if(_loc25_)
                                             {
                                                addr0703:
                                                addr0701:
                                                §§push(§§pop() * this.m_u1.y);
                                                if(_loc24_)
                                                {
                                                   break;
                                                }
                                                _loc13_ = Number(§§pop());
                                                if(!_loc25_)
                                                {
                                                   break loop85;
                                                }
                                                §§push(this.m_ratio);
                                                if(_loc24_ && Boolean(_loc2_))
                                                {
                                                   break loop84;
                                                }
                                             }
                                             addr0725:
                                             while(true)
                                             {
                                                while(true)
                                                {
                                                   §§push(-§§pop());
                                                   if(_loc25_ || Boolean(_loc3_))
                                                   {
                                                      §§push(§§pop() * _loc19_);
                                                      §§push(this.m_u2);
                                                      if(_loc24_)
                                                      {
                                                         break;
                                                      }
                                                      while(true)
                                                      {
                                                         §§push(§§pop().x);
                                                         if(_loc25_)
                                                         {
                                                            §§push(§§pop() * §§pop());
                                                            break loop84;
                                                         }
                                                         §§goto(addr075a);
                                                      }
                                                   }
                                                   §§goto(addr0761);
                                                }
                                                §§goto(addr0765);
                                             }
                                             §§goto(addr0769);
                                          }
                                          §§goto(addr0768);
                                       }
                                       while(true)
                                       {
                                          §§push(_loc1_.m_sweep.c);
                                          if(!_loc24_)
                                          {
                                             §§goto(addr07cd);
                                          }
                                          §§goto(addr08ff);
                                       }
                                    }
                                    addr074b:
                                    _loc14_ = Number(§§pop());
                                    addr074d:
                                    while(true)
                                    {
                                       §§push(-this.m_ratio);
                                       if(!_loc24_)
                                       {
                                          addr075a:
                                          §§push(§§pop() * _loc19_);
                                          if(_loc24_)
                                          {
                                             break;
                                          }
                                       }
                                       addr0761:
                                       addr0765:
                                       addr0768:
                                       §§push(§§pop() * this.m_u2.y);
                                       break;
                                    }
                                    addr0769:
                                    _loc15_ = §§pop();
                                    loop87:
                                    while(true)
                                    {
                                       loop88:
                                       while(true)
                                       {
                                          loop91:
                                          while(true)
                                          {
                                             loop92:
                                             while(true)
                                             {
                                                loop93:
                                                while(true)
                                                {
                                                   §§push(_loc1_.m_sweep);
                                                   if(!(_loc24_ && Boolean(_loc3_)))
                                                   {
                                                      §§push(§§pop().c);
                                                      if(!_loc24_)
                                                      {
                                                         addr0784:
                                                         §§push(_loc1_.m_sweep);
                                                         if(!_loc25_)
                                                         {
                                                            break;
                                                         }
                                                         §§push(§§pop().c);
                                                         if(!(_loc25_ || Boolean(this)))
                                                         {
                                                            break loop92;
                                                         }
                                                         §§push(§§pop().x);
                                                         §§push(_loc1_.m_invMass);
                                                         §§push(_loc12_);
                                                         if(_loc25_)
                                                         {
                                                            §§push(§§pop() + §§pop() * §§pop());
                                                            if(!_loc24_)
                                                            {
                                                               §§pop().x = §§pop();
                                                               if(_loc25_ || Boolean(_loc2_))
                                                               {
                                                                  break loop85;
                                                               }
                                                               §§goto(addr0968);
                                                            }
                                                            §§goto(addr0913);
                                                         }
                                                         addr0803:
                                                         §§pop().y = §§pop() + §§pop() * §§pop();
                                                         addr080a:
                                                         §§push(_loc1_.m_sweep);
                                                         §§push(_loc1_.m_sweep);
                                                         if(!(_loc24_ && Boolean(_loc2_)))
                                                         {
                                                            while(true)
                                                            {
                                                               loop95:
                                                               while(true)
                                                               {
                                                                  while(true)
                                                                  {
                                                                     §§push(§§pop().a);
                                                                     if(_loc25_ || Boolean(this))
                                                                     {
                                                                        §§push(_loc1_.m_invI);
                                                                        if(_loc24_)
                                                                        {
                                                                           break;
                                                                        }
                                                                        §§push(_loc8_);
                                                                        if(_loc25_ || Boolean(_loc1_))
                                                                        {
                                                                           while(true)
                                                                           {
                                                                              while(true)
                                                                              {
                                                                                 §§push(_loc13_);
                                                                                 if(_loc25_)
                                                                                 {
                                                                                    §§push(§§pop() * §§pop());
                                                                                    if(_loc25_ || Boolean(this))
                                                                                    {
                                                                                       §§push(_loc9_);
                                                                                       if(!(_loc24_ && Boolean(_loc1_)))
                                                                                       {
                                                                                          §§push(_loc12_);
                                                                                          if(!(_loc25_ || Boolean(_loc3_)))
                                                                                          {
                                                                                             break;
                                                                                          }
                                                                                          §§push(§§pop() * §§pop());
                                                                                          if(_loc25_)
                                                                                          {
                                                                                             §§push(§§pop() - §§pop());
                                                                                             if(_loc25_ || Boolean(_loc1_))
                                                                                             {
                                                                                                addr0891:
                                                                                                §§push(§§pop() * §§pop());
                                                                                                if(!_loc25_)
                                                                                                {
                                                                                                   break loop95;
                                                                                                }
                                                                                                §§push(§§pop() + §§pop());
                                                                                                if(_loc25_ || Boolean(_loc3_))
                                                                                                {
                                                                                                   §§pop().a = §§pop();
                                                                                                   addr08a9:
                                                                                                   addr08ac:
                                                                                                   §§push(_loc2_.m_sweep.c);
                                                                                                   §§push(_loc2_.m_sweep);
                                                                                                   if(!_loc24_)
                                                                                                   {
                                                                                                      break loop93;
                                                                                                   }
                                                                                                   break loop91;
                                                                                                }
                                                                                                §§goto(addr092b);
                                                                                             }
                                                                                             else
                                                                                             {
                                                                                                §§goto(addr0953);
                                                                                             }
                                                                                          }
                                                                                       }
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       §§goto(addr0944);
                                                                                    }
                                                                                 }
                                                                                 §§goto(addr095b);
                                                                              }
                                                                              §§goto(addr095d);
                                                                           }
                                                                           §§goto(addr095e);
                                                                        }
                                                                        §§goto(addr0891);
                                                                     }
                                                                     §§goto(addr092b);
                                                                  }
                                                                  §§goto(addr0934);
                                                               }
                                                               §§goto(addr0960);
                                                            }
                                                            §§goto(addr0961);
                                                         }
                                                         §§goto(addr091b);
                                                      }
                                                      addr07cd:
                                                      §§push(_loc1_.m_sweep);
                                                      if(_loc24_ && Boolean(_loc1_))
                                                      {
                                                         break loop91;
                                                      }
                                                      §§push(§§pop().c);
                                                      if(!(_loc25_ || Boolean(_loc3_)))
                                                      {
                                                         break loop88;
                                                      }
                                                      §§push(§§pop().y);
                                                      §§push(_loc1_.m_invMass);
                                                      §§push(_loc13_);
                                                      if(_loc24_ && Boolean(_loc1_))
                                                      {
                                                         break loop87;
                                                      }
                                                      §§goto(addr0803);
                                                   }
                                                   §§goto(addr080a);
                                                }
                                                §§push(§§pop().c);
                                                if(!(_loc24_ && Boolean(this)))
                                                {
                                                   break;
                                                }
                                                break loop88;
                                             }
                                             §§push(§§pop().x);
                                             if(!(_loc24_ && Boolean(this)))
                                             {
                                                §§push(_loc2_.m_invMass);
                                                §§push(_loc14_);
                                                if(!(_loc24_ && Boolean(this)))
                                                {
                                                   break loop87;
                                                }
                                                §§goto(addr0911);
                                             }
                                             §§goto(addr08f2);
                                          }
                                          §§goto(addr0902);
                                       }
                                       §§push(§§pop().y);
                                       if(_loc25_)
                                       {
                                          addr0911:
                                          §§goto(addr0912);
                                          §§push(_loc2_.m_invMass * _loc15_);
                                       }
                                       §§goto(addr0913);
                                    }
                                    §§push(§§pop() * §§pop());
                                    if(!_loc24_)
                                    {
                                       addr08f2:
                                       §§pop().x = §§pop() + §§pop();
                                       addr096d:
                                       if(!_loc24_)
                                       {
                                          addr0902:
                                          addr08ff:
                                          §§push(_loc2_.m_sweep.c);
                                          §§push(_loc2_.m_sweep.c);
                                          break loop88;
                                       }
                                       §§push(this.m_limitState1);
                                       if(!(_loc24_ && Boolean(this)))
                                       {
                                          if(§§pop() == e_atUpperLimit)
                                          {
                                             if(_loc25_ || Boolean(this))
                                             {
                                                §§push(_loc1_.m_xf);
                                                if(!_loc24_)
                                                {
                                                   break;
                                                }
                                                break loop5;
                                             }
                                             break loop42;
                                          }
                                          break loop50;
                                       }
                                       addr0e43:
                                       if(§§pop() == e_atUpperLimit)
                                       {
                                          break loop42;
                                       }
                                       break loop3;
                                    }
                                    addr0913:
                                    §§pop().y = §§pop() + §§pop();
                                    addr0912:
                                    addr0961:
                                    addr091b:
                                    §§push(_loc2_.m_sweep);
                                    §§push(_loc2_.m_sweep.a);
                                    if(!(_loc24_ && Boolean(this)))
                                    {
                                       addr092b:
                                       §§push(_loc2_.m_invI);
                                       if(_loc25_)
                                       {
                                          addr0934:
                                          loop89:
                                          while(true)
                                          {
                                             while(true)
                                             {
                                                §§push(_loc10_);
                                                if(!(_loc24_ && Boolean(this)))
                                                {
                                                   addr0944:
                                                   §§push(_loc15_);
                                                   if(_loc24_)
                                                   {
                                                      break;
                                                   }
                                                   §§push(§§pop() * §§pop());
                                                   if(_loc24_)
                                                   {
                                                      break loop89;
                                                   }
                                                }
                                                addr0953:
                                                §§push(_loc11_);
                                                if(!_loc24_)
                                                {
                                                   break;
                                                }
                                                addr095e:
                                                §§push(§§pop() - §§pop());
                                                break loop89;
                                             }
                                             addr095b:
                                             addr095d:
                                             §§goto(addr095e);
                                          }
                                       }
                                       addr0960:
                                       §§push(§§pop() + §§pop());
                                    }
                                    §§pop().a = §§pop();
                                    _loc1_.SynchronizeTransform();
                                    addr0968:
                                    _loc2_.SynchronizeTransform();
                                 }
                                 break loop107;
                              }
                              §§push(§§pop().R);
                              if(!_loc25_)
                              {
                                 break loop4;
                              }
                              continue loop46;
                           }
                           _loc3_ = §§pop();
                           while(true)
                           {
                              while(true)
                              {
                                 while(true)
                                 {
                                    §§push(this.m_localAnchor1);
                                    if(_loc25_)
                                    {
                                       §§push(§§pop().x);
                                       §§push(_loc1_.m_sweep);
                                       if(!_loc25_)
                                       {
                                          break;
                                       }
                                       §§push(§§pop().localCenter);
                                       if(_loc24_)
                                       {
                                          continue loop66;
                                       }
                                       §§push(§§pop().x);
                                       if(_loc24_)
                                       {
                                          continue loop47;
                                       }
                                       _loc8_ = §§pop() - §§pop();
                                       §§push(this.m_localAnchor1);
                                    }
                                    §§push(§§pop().y);
                                    §§push(_loc1_.m_sweep);
                                    break;
                                 }
                                 §§push(§§pop().localCenter);
                                 continue loop66;
                              }
                              _loc9_ = §§pop() - §§pop().y;
                              loop64:
                              while(true)
                              {
                                 loop65:
                                 while(true)
                                 {
                                    while(true)
                                    {
                                       while(true)
                                       {
                                          §§push(_loc3_.col1);
                                          if(_loc25_)
                                          {
                                             §§push(§§pop().x * _loc8_);
                                             §§push(_loc3_.col2);
                                             if(!(_loc25_ || Boolean(_loc3_)))
                                             {
                                                break;
                                             }
                                             §§push(§§pop().x);
                                             if(_loc24_)
                                             {
                                                continue loop76;
                                             }
                                             §§push(_loc9_);
                                             if(_loc24_)
                                             {
                                                break loop65;
                                             }
                                             §§push(§§pop() + §§pop() * §§pop());
                                             if(!(_loc25_ || Boolean(_loc1_)))
                                             {
                                                break loop64;
                                             }
                                             _loc22_ = Number(§§pop());
                                             §§push(_loc3_.col1);
                                          }
                                          §§push(§§pop().y * _loc8_);
                                          §§push(_loc3_.col2);
                                          break;
                                       }
                                       §§push(§§pop().y);
                                       if(_loc25_ || Boolean(_loc2_))
                                       {
                                          §§push(_loc9_);
                                          break loop65;
                                       }
                                       §§goto(addr0b51);
                                    }
                                    while(true)
                                    {
                                       while(true)
                                       {
                                          §§push(§§pop() + §§pop());
                                          if(!_loc24_)
                                          {
                                             _loc13_ = §§pop();
                                             if(!(_loc24_ && Boolean(_loc1_)))
                                             {
                                                §§push(this.m_u1);
                                                if(_loc25_ || Boolean(_loc2_))
                                                {
                                                   loop78:
                                                   while(true)
                                                   {
                                                      while(true)
                                                      {
                                                         §§push(_loc12_);
                                                         if(_loc25_)
                                                         {
                                                            §§push(_loc4_);
                                                            if(_loc25_)
                                                            {
                                                               §§push(§§pop() - §§pop());
                                                               if(_loc25_)
                                                               {
                                                                  §§push(_loc13_);
                                                                  if(_loc25_ || Boolean(_loc2_))
                                                                  {
                                                                     addr0b10:
                                                                     §§push(§§pop() - _loc5_);
                                                                     if(!(_loc24_ && Boolean(_loc2_)))
                                                                     {
                                                                        §§pop().Set(§§pop(),§§pop());
                                                                        §§push(this.m_u1);
                                                                        if(_loc25_ || Boolean(_loc3_))
                                                                        {
                                                                           §§push(§§pop().Length());
                                                                           if(!(_loc24_ && Boolean(_loc3_)))
                                                                           {
                                                                              break loop67;
                                                                           }
                                                                           break;
                                                                        }
                                                                        break loop78;
                                                                     }
                                                                     break loop71;
                                                                  }
                                                                  §§goto(addr0ba6);
                                                               }
                                                               §§goto(addr0bb5);
                                                            }
                                                            §§goto(addr0b10);
                                                         }
                                                         §§goto(addr0bb5);
                                                      }
                                                      §§goto(addr0d07);
                                                   }
                                                   §§goto(addr0bc9);
                                                }
                                                §§goto(addr0b65);
                                             }
                                             else
                                             {
                                                §§goto(addr0c2b);
                                             }
                                          }
                                          §§goto(addr0c88);
                                       }
                                       §§goto(addr0c8f);
                                    }
                                    §§goto(addr0cc8);
                                 }
                                 _loc9_ = §§pop() + §§pop() * §§pop();
                                 if(!_loc24_)
                                 {
                                    _loc8_ = Number(_loc22_);
                                    loop67:
                                    while(true)
                                    {
                                       loop68:
                                       while(true)
                                       {
                                          while(true)
                                          {
                                             §§push(_loc1_.m_sweep);
                                             if(!_loc24_)
                                             {
                                                §§push(§§pop().c);
                                                if(!(_loc25_ || Boolean(_loc2_)))
                                                {
                                                   break;
                                                }
                                                §§push(§§pop().x);
                                                if(!(_loc25_ || Boolean(_loc3_)))
                                                {
                                                   break loop68;
                                                }
                                                §§push(§§pop() + _loc8_);
                                                if(_loc24_ && Boolean(_loc3_))
                                                {
                                                   break loop67;
                                                }
                                                _loc12_ = Number(§§pop());
                                                §§push(_loc1_.m_sweep);
                                                if(_loc24_ && Boolean(_loc3_))
                                                {
                                                   break loop49;
                                                }
                                             }
                                             §§push(§§pop().c);
                                             if(_loc25_ || Boolean(this))
                                             {
                                                §§push(§§pop().y);
                                                §§push(_loc9_);
                                                break loop66;
                                             }
                                             break;
                                          }
                                          §§goto(addr0db4);
                                       }
                                       §§goto(addr0c62);
                                    }
                                    addr0b51:
                                    loop69:
                                    while(true)
                                    {
                                       _loc16_ = Number(§§pop());
                                       if(_loc16_ > b2Settings.b2_linearSlop)
                                       {
                                          if(_loc25_)
                                          {
                                             §§push(this.m_u1);
                                             if(!_loc24_)
                                             {
                                                addr0b65:
                                                loop70:
                                                while(true)
                                                {
                                                   loop71:
                                                   while(true)
                                                   {
                                                      loop72:
                                                      while(true)
                                                      {
                                                         while(true)
                                                         {
                                                            §§push(this.m_u1);
                                                            if(!(_loc24_ && Boolean(_loc2_)))
                                                            {
                                                               §§push(§§pop().x);
                                                               if(_loc25_)
                                                               {
                                                                  §§push(1);
                                                                  if(_loc24_)
                                                                  {
                                                                     break;
                                                                  }
                                                                  §§push(_loc16_);
                                                                  if(!(_loc25_ || Boolean(_loc1_)))
                                                                  {
                                                                     break loop72;
                                                                  }
                                                                  §§push(§§pop() / §§pop());
                                                                  if(_loc24_ && Boolean(_loc3_))
                                                                  {
                                                                     break loop71;
                                                                  }
                                                                  §§push(§§pop() * §§pop());
                                                                  if(_loc24_ && Boolean(_loc1_))
                                                                  {
                                                                     break loop70;
                                                                  }
                                                               }
                                                               addr0bb5:
                                                               §§pop().x = §§pop();
                                                               §§push(this.m_u1);
                                                               if(!(_loc25_ || Boolean(_loc2_)))
                                                               {
                                                                  addr0bed:
                                                                  §§pop().SetZero();
                                                                  break loop69;
                                                               }
                                                               §§push(this.m_u1);
                                                            }
                                                            §§push(§§pop().y);
                                                            if(!(_loc24_ && Boolean(this)))
                                                            {
                                                               break loop70;
                                                            }
                                                            §§goto(addr0be3);
                                                         }
                                                         §§goto(addr0bdf);
                                                      }
                                                      §§goto(addr0be1);
                                                   }
                                                   addr0be3:
                                                   §§pop().y = §§pop() * §§pop();
                                                   break loop69;
                                                }
                                                addr0be1:
                                                addr0bdf:
                                                §§push(1 / _loc16_);
                                                break loop71;
                                             }
                                          }
                                          else
                                          {
                                             §§goto(addr0cb9);
                                          }
                                       }
                                       else
                                       {
                                          §§push(this.m_u1);
                                       }
                                       §§goto(addr0bed);
                                    }
                                    §§push(this.m_maxLength1);
                                    §§push(_loc16_);
                                    if(_loc25_ || Boolean(_loc2_))
                                    {
                                       continue loop47;
                                    }
                                    §§goto(addr0cbf);
                                 }
                                 §§goto(addr0e3a);
                              }
                              §§goto(addr0cbd);
                           }
                           loop47:
                           while(true)
                           {
                              loop48:
                              while(true)
                              {
                                 §§push(§§pop() - §§pop());
                                 if(_loc25_)
                                 {
                                    _loc18_ = §§pop();
                                    §§push(b2Math);
                                    §§push(_loc23_);
                                    §§push(_loc18_);
                                    if(_loc25_ || Boolean(_loc2_))
                                    {
                                       §§push(-§§pop());
                                    }
                                    _loc23_ = Number(§§pop().b2Max(§§pop(),§§pop()));
                                    addr0c2b:
                                    while(true)
                                    {
                                       §§push(b2Math);
                                       §§push(_loc18_);
                                       if(_loc25_)
                                       {
                                          §§push(b2Settings.b2_linearSlop);
                                          if(!_loc25_)
                                          {
                                             break;
                                          }
                                          §§push(§§pop() + §§pop());
                                       }
                                       §§push(b2Settings.b2_maxLinearCorrection);
                                       if(_loc25_)
                                       {
                                          §§push(-§§pop());
                                       }
                                       break;
                                    }
                                    §§push(Number(§§pop().b2Clamp(§§pop(),§§pop(),0)));
                                    if(!(_loc25_ || Boolean(_loc2_)))
                                    {
                                       break loop47;
                                    }
                                    _loc18_ = §§pop();
                                    loop60:
                                    while(true)
                                    {
                                       §§push(this.m_limitMass1);
                                       if(!(_loc24_ && Boolean(_loc1_)))
                                       {
                                          §§push(-§§pop());
                                          §§push(_loc18_);
                                          if(_loc24_ && Boolean(_loc2_))
                                          {
                                             break;
                                          }
                                          _loc19_ = §§pop() * §§pop();
                                          §§push(this.m_limitPositionImpulse1);
                                       }
                                       addr0c8f:
                                       §§push(Number(§§pop()));
                                       if(_loc25_ || Boolean(_loc1_))
                                       {
                                          _loc21_ = §§pop();
                                          §§push(this);
                                          §§push(b2Math);
                                          §§push(0);
                                          §§push(this.m_limitPositionImpulse1);
                                          if(!_loc24_)
                                          {
                                             §§push(§§pop() + _loc19_);
                                          }
                                          §§pop().m_limitPositionImpulse1 = §§pop().b2Max(§§pop(),§§pop());
                                          addr0cbf:
                                          var _temp_71:* = this.m_limitPositionImpulse1 - _loc21_;
                                          addr0cbd:
                                          addr0cb9:
                                          while(true)
                                          {
                                             §§push(_temp_71);
                                             §§push(_temp_71);
                                             if(!_loc24_)
                                             {
                                                break loop60;
                                             }
                                             addr0cfb:
                                             §§push(§§pop() * §§pop());
                                             break;
                                          }
                                       }
                                    }
                                    _loc19_ = §§pop();
                                    while(true)
                                    {
                                       if(_loc25_ || Boolean(_loc2_))
                                       {
                                          §§push(-§§pop());
                                          if(!(_loc25_ || Boolean(_loc2_)))
                                          {
                                             break;
                                          }
                                       }
                                       §§push(this.m_u1);
                                       if(!(_loc25_ || Boolean(_loc3_)))
                                       {
                                          break loop48;
                                       }
                                       §§goto(addr0cfb);
                                       §§push(§§pop().x);
                                    }
                                 }
                                 _loc12_ = §§pop();
                                 if(!_loc24_)
                                 {
                                    addr0d07:
                                    §§push(-_loc19_);
                                    §§push(this.m_u1);
                                    break;
                                 }
                                 §§goto(addr0dd6);
                              }
                              §§push(§§pop() * §§pop().y);
                              if(_loc25_ || Boolean(_loc2_))
                              {
                                 break;
                              }
                              continue loop57;
                           }
                           _loc13_ = Number(§§pop());
                           loop49:
                           while(true)
                           {
                              loop50:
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
                                                while(true)
                                                {
                                                   §§push(_loc1_.m_sweep);
                                                   if(_loc25_)
                                                   {
                                                      §§push(§§pop().c);
                                                      if(!(_loc25_ || Boolean(_loc3_)))
                                                      {
                                                         break;
                                                      }
                                                      §§push(_loc1_.m_sweep);
                                                      if(_loc24_ && Boolean(_loc1_))
                                                      {
                                                         break loop57;
                                                      }
                                                      §§push(§§pop().c);
                                                      if(!(_loc25_ || Boolean(_loc3_)))
                                                      {
                                                         break loop56;
                                                      }
                                                      §§push(§§pop().x);
                                                      if(_loc24_ && Boolean(_loc1_))
                                                      {
                                                         break loop53;
                                                      }
                                                      §§push(_loc1_.m_invMass);
                                                      if(_loc24_)
                                                      {
                                                         break loop54;
                                                      }
                                                      §§push(_loc12_);
                                                      if(!_loc25_)
                                                      {
                                                         break loop55;
                                                      }
                                                      §§push(§§pop() * §§pop());
                                                      if(!_loc25_)
                                                      {
                                                         break loop54;
                                                      }
                                                      §§push(§§pop() + §§pop());
                                                      if(_loc24_ && Boolean(this))
                                                      {
                                                         break loop53;
                                                      }
                                                      §§pop().x = §§pop();
                                                      if(!(_loc25_ || Boolean(this)))
                                                      {
                                                         break loop50;
                                                      }
                                                      §§push(_loc1_.m_sweep);
                                                      if(!(_loc25_ || Boolean(_loc1_)))
                                                      {
                                                         break loop49;
                                                      }
                                                   }
                                                   §§push(§§pop().c);
                                                   break;
                                                }
                                                addr0db4:
                                                §§push(_loc1_.m_sweep);
                                                break;
                                             }
                                             §§push(§§pop().c);
                                             break;
                                          }
                                          §§push(§§pop().y);
                                          if(!_loc25_)
                                          {
                                             break loop53;
                                          }
                                          §§push(_loc1_.m_invMass);
                                          if(!_loc24_)
                                          {
                                             break loop54;
                                          }
                                          §§goto(addr0dcd);
                                       }
                                       addr0dcd:
                                       §§push(§§pop() + §§pop() * §§pop());
                                       break loop53;
                                    }
                                    §§push(_loc13_);
                                    break loop55;
                                 }
                                 §§pop().y = §§pop();
                                 if(!_loc24_)
                                 {
                                    addr0dd6:
                                    §§push(_loc1_.m_sweep);
                                    break loop49;
                                 }
                                 break;
                              }
                           }
                           §§push(_loc1_.m_sweep.a);
                           if(!_loc24_)
                           {
                              §§push(_loc1_.m_invI);
                              if(_loc25_)
                              {
                                 §§push(_loc8_);
                                 if(_loc25_)
                                 {
                                    loop51:
                                    while(true)
                                    {
                                       while(true)
                                       {
                                          §§push(_loc13_);
                                          if(_loc25_ || Boolean(this))
                                          {
                                             §§push(§§pop() * §§pop());
                                             if(!(_loc25_ || Boolean(this)))
                                             {
                                                break;
                                             }
                                             §§push(_loc9_);
                                             if(_loc24_ && Boolean(_loc1_))
                                             {
                                                break loop51;
                                             }
                                          }
                                          §§push(§§pop() * _loc12_);
                                          break loop51;
                                       }
                                    }
                                    §§push(§§pop() - §§pop());
                                    break loop52;
                                 }
                                 §§push(§§pop() * §§pop());
                              }
                              §§push(§§pop() + §§pop());
                           }
                           §§pop().a = §§pop();
                           if(_loc25_ || Boolean(this))
                           {
                              addr0e3a:
                              _loc1_.SynchronizeTransform();
                           }
                           break loop50;
                        }
                        §§goto(addr0e43);
                     }
                  }
                  §§push(_loc2_.m_xf);
                  break;
               }
               §§push(§§pop().R);
               break;
            }
            _loc3_ = §§pop();
            loop6:
            while(true)
            {
               while(true)
               {
                  while(true)
                  {
                     §§push(this.m_localAnchor2);
                     if(!(_loc24_ && Boolean(_loc2_)))
                     {
                        §§push(§§pop().x);
                        §§push(_loc2_.m_sweep);
                        if(_loc24_)
                        {
                           break;
                        }
                        §§push(§§pop().localCenter);
                        if(_loc24_ && Boolean(_loc1_))
                        {
                           continue loop31;
                        }
                        _loc10_ = §§pop() - §§pop().x;
                        if(_loc24_)
                        {
                           break loop6;
                        }
                        §§push(this.m_localAnchor2);
                     }
                     §§push(§§pop().y);
                     §§push(_loc2_.m_sweep);
                     break;
                  }
                  §§push(§§pop().localCenter);
                  continue loop31;
               }
               loop21:
               while(true)
               {
                  loop22:
                  while(true)
                  {
                     loop25:
                     while(true)
                     {
                        loop26:
                        while(true)
                        {
                           loop31:
                           while(true)
                           {
                              loop32:
                              while(true)
                              {
                                 §§push(§§pop().y);
                                 if(_loc25_)
                                 {
                                    _loc11_ = §§pop() - §§pop();
                                    if(!(_loc25_ || Boolean(_loc2_)))
                                    {
                                       break loop31;
                                    }
                                    loop33:
                                    while(true)
                                    {
                                       loop34:
                                       while(true)
                                       {
                                          loop40:
                                          while(true)
                                          {
                                             while(true)
                                             {
                                                §§push(_loc3_.col1);
                                                if(!(_loc24_ && Boolean(_loc3_)))
                                                {
                                                   §§push(§§pop().x);
                                                   if(!(_loc24_ && Boolean(_loc2_)))
                                                   {
                                                      §§push(_loc10_);
                                                      if(!(_loc25_ || Boolean(_loc1_)))
                                                      {
                                                         break loop9;
                                                      }
                                                      §§push(§§pop() * §§pop());
                                                      if(_loc24_ && Boolean(this))
                                                      {
                                                         break loop40;
                                                      }
                                                      §§push(_loc3_.col2);
                                                      if(_loc24_ && Boolean(_loc3_))
                                                      {
                                                         break loop34;
                                                      }
                                                      §§push(§§pop().x);
                                                      §§push(_loc11_);
                                                      if(_loc24_ && Boolean(_loc3_))
                                                      {
                                                         break loop33;
                                                      }
                                                      _loc22_ = §§pop() + §§pop() * §§pop();
                                                      §§push(_loc3_.col1);
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr1173);
                                                   }
                                                }
                                                §§push(§§pop().y);
                                                if(!_loc24_)
                                                {
                                                   §§push(_loc10_);
                                                   if(!(_loc24_ && Boolean(_loc1_)))
                                                   {
                                                      §§push(§§pop() * §§pop());
                                                      §§push(_loc3_.col2);
                                                      break loop34;
                                                   }
                                                   §§goto(addr0f7e);
                                                }
                                                else
                                                {
                                                   §§goto(addr1020);
                                                }
                                             }
                                             §§goto(addr1184);
                                          }
                                          §§goto(addr1191);
                                       }
                                       §§push(§§pop().y);
                                       §§push(_loc11_);
                                       break;
                                    }
                                    §§push(§§pop() * §§pop());
                                    if(!(_loc25_ || Boolean(_loc2_)))
                                    {
                                       continue loop17;
                                    }
                                    _loc11_ = §§pop() + §§pop();
                                    §§push(_loc22_);
                                    if(!_loc25_)
                                    {
                                       continue loop12;
                                    }
                                    loop35:
                                    while(true)
                                    {
                                       while(true)
                                       {
                                          §§push(Number(§§pop()));
                                          if(!_loc24_)
                                          {
                                             _loc10_ = §§pop();
                                             §§push(_loc2_.m_sweep);
                                             if(_loc24_)
                                             {
                                                break;
                                             }
                                             §§push(§§pop().c);
                                             if(!_loc25_)
                                             {
                                                break loop35;
                                             }
                                             §§push(§§pop().x);
                                             if(_loc24_)
                                             {
                                                break loop12;
                                             }
                                             §§push(_loc10_);
                                             if(!_loc25_)
                                             {
                                                break loop32;
                                             }
                                             §§push(§§pop() + §§pop());
                                          }
                                          §§push(Number(§§pop()));
                                          if(!_loc24_)
                                          {
                                             _loc14_ = §§pop();
                                             if(_loc25_ || Boolean(_loc3_))
                                             {
                                                §§push(_loc2_.m_sweep);
                                                if(_loc24_)
                                                {
                                                   break;
                                                }
                                                while(true)
                                                {
                                                   while(true)
                                                   {
                                                      §§push(§§pop().c);
                                                      if(_loc25_ || Boolean(_loc1_))
                                                      {
                                                         break loop35;
                                                      }
                                                      §§goto(addr1247);
                                                   }
                                                   §§goto(addr12e4);
                                                }
                                                §§goto(addr12ad);
                                             }
                                             §§goto(addr10d1);
                                          }
                                          else
                                          {
                                             §§goto(addr1184);
                                          }
                                       }
                                       §§goto(addr12e7);
                                    }
                                    §§push(§§pop().y + _loc11_);
                                    if(_loc24_)
                                    {
                                       break loop26;
                                    }
                                    _loc15_ = Number(§§pop());
                                    §§push(this.m_u2);
                                    if(!(_loc25_ || Boolean(this)))
                                    {
                                       break loop25;
                                    }
                                    while(true)
                                    {
                                       §§push(_loc14_);
                                       if(!_loc24_)
                                       {
                                          §§push(_loc6_);
                                          if(!(_loc25_ || Boolean(_loc3_)))
                                          {
                                             break;
                                          }
                                          §§push(§§pop() - §§pop());
                                          if(!_loc25_)
                                          {
                                             break loop27;
                                          }
                                       }
                                       §§push(_loc15_);
                                       if(!(_loc24_ && Boolean(_loc2_)))
                                       {
                                          break;
                                       }
                                       break loop22;
                                    }
                                    §§push(§§pop() - _loc7_);
                                    if(_loc24_ && Boolean(this))
                                    {
                                       break loop22;
                                    }
                                    §§pop().Set(§§pop(),§§pop());
                                    §§push(this.m_u2);
                                    if(!_loc25_)
                                    {
                                       break loop21;
                                    }
                                    addr1020:
                                    var _temp_45:* = Number(§§pop().Length());
                                    §§push(_temp_45);
                                    §§push(_temp_45);
                                 }
                                 _loc17_ = §§pop();
                                 §§push(b2Settings.b2_linearSlop);
                                 break;
                              }
                              if(§§pop() > §§pop())
                              {
                                 break;
                              }
                              §§push(this.m_u2);
                              break loop21;
                           }
                           §§push(this.m_u2);
                           if(_loc25_)
                           {
                              break loop25;
                           }
                           break loop21;
                        }
                        §§goto(addr10d5);
                     }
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
                                 §§push(this.m_u2);
                                 if(_loc25_ || Boolean(_loc2_))
                                 {
                                    §§push(§§pop().x);
                                    if(!(_loc25_ || Boolean(_loc1_)))
                                    {
                                       break;
                                    }
                                    §§push(1);
                                    if(!_loc25_)
                                    {
                                       break loop29;
                                    }
                                    §§push(_loc17_);
                                    if(!(_loc25_ || Boolean(_loc1_)))
                                    {
                                       break loop28;
                                    }
                                    §§push(§§pop() / §§pop());
                                    if(!_loc25_)
                                    {
                                       break loop22;
                                    }
                                    §§push(§§pop() * §§pop());
                                    if(_loc24_ && Boolean(_loc3_))
                                    {
                                       break loop27;
                                    }
                                    §§pop().x = §§pop();
                                    §§push(this.m_u2);
                                    if(!(_loc25_ || Boolean(_loc2_)))
                                    {
                                       break loop21;
                                    }
                                    §§push(this.m_u2);
                                 }
                                 §§push(§§pop().y);
                                 if(_loc25_ || Boolean(_loc1_))
                                 {
                                    break loop27;
                                 }
                                 break;
                              }
                              §§goto(addr10b5);
                           }
                           §§goto(addr10b1);
                        }
                        §§push(§§pop() / §§pop());
                        break loop22;
                     }
                     addr10b1:
                     §§push(1);
                     §§push(_loc17_);
                     break loop28;
                  }
                  addr10b5:
                  §§pop().y = §§pop() * §§pop();
                  §§goto(addr10d1);
               }
               §§pop().SetZero();
               while(true)
               {
                  while(true)
                  {
                     if(!(_loc24_ && Boolean(_loc3_)))
                     {
                        addr10d1:
                        addr10d5:
                        §§push(this.m_maxLength2);
                        §§push(_loc17_);
                        if(_loc24_ && Boolean(_loc1_))
                        {
                           break;
                        }
                        §§push(§§pop() - §§pop());
                        if(_loc25_ || Boolean(_loc2_))
                        {
                           _loc18_ = Number(§§pop());
                           break loop6;
                        }
                        §§goto(addr11e1);
                     }
                     else
                     {
                        §§goto(addr1194);
                     }
                  }
                  §§goto(addr1216);
               }
               §§goto(addr1344);
            }
            §§push(b2Math);
            §§push(_loc23_);
            §§push(_loc18_);
            if(!(_loc24_ && Boolean(_loc2_)))
            {
               §§push(-§§pop());
            }
            _loc23_ = Number(§§pop().b2Max(§§pop(),§§pop()));
            loop8:
            while(true)
            {
               loop9:
               while(true)
               {
                  loop12:
                  while(true)
                  {
                     loop16:
                     while(true)
                     {
                        if(_loc25_)
                        {
                           while(true)
                           {
                              §§push(b2Math);
                              §§push(_loc18_);
                              if(_loc25_ || Boolean(_loc3_))
                              {
                                 §§push(b2Settings.b2_linearSlop);
                                 if(!(_loc25_ || Boolean(_loc1_)))
                                 {
                                    break;
                                 }
                                 §§push(§§pop() + §§pop());
                              }
                              §§push(b2Settings.b2_maxLinearCorrection);
                              if(!_loc24_)
                              {
                                 break;
                              }
                              addr114b:
                              §§push(Number(§§pop().b2Clamp(§§pop(),§§pop(),0)));
                              if(!_loc25_)
                              {
                                 break loop16;
                              }
                              _loc18_ = §§pop();
                              §§push(this.m_limitMass2);
                              if(!(_loc25_ || Boolean(this)))
                              {
                                 break loop16;
                              }
                              §§push(-§§pop());
                              if(_loc24_)
                              {
                                 break loop12;
                              }
                              §§push(_loc18_);
                              if(_loc24_ && Boolean(_loc1_))
                              {
                                 break loop9;
                              }
                              _loc19_ = §§pop() * §§pop();
                              if(!_loc25_)
                              {
                                 break loop8;
                              }
                           }
                           §§goto(addr114b);
                        }
                        addr1191:
                        _loc21_ = this.m_limitPositionImpulse2;
                        addr1194:
                        §§push(this);
                        §§push(b2Math);
                        §§push(0);
                        §§push(this.m_limitPositionImpulse2);
                        if(!_loc24_)
                        {
                           §§push(§§pop() + _loc19_);
                        }
                        §§pop().m_limitPositionImpulse2 = §§pop().b2Max(§§pop(),§§pop());
                        if(_loc25_ || Boolean(_loc1_))
                        {
                           §§push(this.m_limitPositionImpulse2);
                           if(_loc25_ || Boolean(_loc2_))
                           {
                              break loop12;
                           }
                           break;
                        }
                        break loop3;
                     }
                     §§goto(addr11ee);
                  }
                  §§push(_loc21_);
                  if(!_loc25_)
                  {
                     break;
                  }
                  var _temp_22:* = §§pop() - §§pop();
                  while(true)
                  {
                     while(true)
                     {
                        _loc19_ = §§pop() - §§pop();
                        §§push(_loc19_);
                        if(!_loc24_)
                        {
                           addr11e1:
                           §§push(-§§pop());
                           §§push(this.m_u2);
                           if(_loc25_)
                           {
                              §§push(§§pop().x);
                              break loop9;
                           }
                           §§goto(addr1214);
                        }
                        §§goto(addr1210);
                     }
                     §§goto(addr1344);
                  }
                  §§goto(addr121e);
               }
               addr11ee:
               _loc14_ = §§pop() * §§pop();
               if(!(_loc24_ && Boolean(_loc3_)))
               {
                  addr121e:
                  §§push(_loc19_);
                  if(!(_loc24_ && Boolean(_loc2_)))
                  {
                     addr1214:
                     addr1210:
                     addr1216:
                     §§push(-§§pop() * this.m_u2.y);
                     if(_loc25_)
                     {
                        §§push(Number(§§pop()));
                     }
                  }
                  _loc15_ = §§pop();
                  while(true)
                  {
                     if(!(_loc24_ && Boolean(_loc3_)))
                     {
                        §§push(_loc2_.m_sweep);
                        if(_loc25_)
                        {
                           §§push(§§pop().c);
                           if(_loc25_ || Boolean(_loc3_))
                           {
                              addr1247:
                              §§push(_loc2_.m_sweep);
                              if(_loc25_)
                              {
                                 §§push(§§pop().c);
                                 if(!_loc24_)
                                 {
                                    §§push(§§pop().x);
                                    if(_loc25_ || Boolean(this))
                                    {
                                       loop14:
                                       while(true)
                                       {
                                          while(true)
                                          {
                                             §§push(_loc2_.m_invMass);
                                             if(!_loc24_)
                                             {
                                                §§push(_loc14_);
                                                if(_loc25_ || Boolean(_loc1_))
                                                {
                                                   §§push(§§pop() * §§pop());
                                                   if(!_loc25_)
                                                   {
                                                      break loop14;
                                                   }
                                                   §§push(§§pop() + §§pop());
                                                   if(!_loc25_)
                                                   {
                                                      break;
                                                   }
                                                   §§pop().x = §§pop();
                                                   if(!_loc24_)
                                                   {
                                                      break loop8;
                                                   }
                                                   §§goto(addr12e4);
                                                }
                                                §§goto(addr12d2);
                                             }
                                             §§goto(addr12d0);
                                          }
                                       }
                                       §§goto(addr12d3);
                                    }
                                    §§goto(addr12d4);
                                 }
                                 §§goto(addr12af);
                              }
                              §§goto(addr12ad);
                           }
                           §§goto(addr12aa);
                        }
                        §§goto(addr12a8);
                     }
                     §§goto(addr12e4);
                  }
                  §§goto(addr12e7);
               }
               §§goto(addr1344);
            }
            §§push(_loc2_.m_sweep);
            if(!(_loc24_ && Boolean(_loc3_)))
            {
               addr12d4:
               addr12af:
               addr12ad:
               addr12aa:
               addr12a8:
               §§push(§§pop().c);
               §§push(_loc2_.m_sweep.c.y);
               if(!(_loc24_ && Boolean(_loc1_)))
               {
                  addr12d3:
                  §§push(_loc2_.m_invMass);
                  if(_loc25_ || Boolean(_loc3_))
                  {
                     addr12d2:
                     addr12d0:
                     §§push(§§pop() * _loc15_);
                  }
                  §§push(§§pop() + §§pop());
               }
               §§pop().y = §§pop();
               if(!(_loc25_ || Boolean(this)))
               {
                  break;
               }
               addr12e4:
               §§push(_loc2_.m_sweep);
            }
            addr12e7:
            §§push(_loc2_.m_sweep.a);
            if(!(_loc24_ && Boolean(this)))
            {
               §§push(_loc2_.m_invI);
               if(_loc25_)
               {
                  loop10:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(_loc10_);
                        if(_loc25_)
                        {
                           §§push(_loc15_);
                           if(_loc24_)
                           {
                              break;
                           }
                           §§push(§§pop() * §§pop());
                           if(!(_loc25_ || Boolean(_loc1_)))
                           {
                              break loop10;
                           }
                        }
                        §§push(_loc11_);
                        if(!_loc24_)
                        {
                           break;
                        }
                        addr132d:
                        §§push(§§pop() - §§pop());
                        break loop10;
                     }
                     §§goto(addr132d);
                  }
               }
               §§push(§§pop() + §§pop());
            }
            §§pop().a = §§pop();
            if(!_loc24_)
            {
               addr1344:
               _loc2_.SynchronizeTransform();
            }
            break;
         }
         return _loc23_ < b2Settings.b2_linearSlop;
      }
   }
}

