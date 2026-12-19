package Box2D.Dynamics.Joints
{
   import Box2D.Common.Math.b2Mat22;
   import Box2D.Common.Math.b2Math;
   import Box2D.Common.Math.b2Vec2;
   import Box2D.Common.b2Settings;
   import Box2D.Dynamics.b2Body;
   import Box2D.Dynamics.b2TimeStep;
   
   public class b2RevoluteJoint extends b2Joint
   {
      
      public static var tImpulse:b2Vec2;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      if(_loc1_)
      {
         tImpulse = new b2Vec2();
      }
      
      private var K:b2Mat22;
      
      private var K1:b2Mat22;
      
      private var K2:b2Mat22;
      
      private var K3:b2Mat22;
      
      public var m_localAnchor1:b2Vec2;
      
      public var m_localAnchor2:b2Vec2;
      
      public var m_pivotForce:b2Vec2;
      
      public var m_motorForce:Number;
      
      public var m_limitForce:Number;
      
      public var m_limitPositionImpulse:Number;
      
      public var m_pivotMass:b2Mat22;
      
      public var m_motorMass:Number;
      
      public var m_enableMotor:Boolean;
      
      public var m_maxMotorTorque:Number;
      
      public var m_motorSpeed:Number;
      
      public var m_enableLimit:Boolean;
      
      public var m_referenceAngle:Number;
      
      public var m_lowerAngle:Number;
      
      public var m_upperAngle:Number;
      
      public var m_limitState:int;
      
      public function b2RevoluteJoint(param1:b2RevoluteJointDef)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         this.K = new b2Mat22();
         this.K1 = new b2Mat22();
         this.K2 = new b2Mat22();
         this.K3 = new b2Mat22();
         loop0:
         while(true)
         {
            if(_loc2_)
            {
               this.m_localAnchor1 = new b2Vec2();
               this.m_localAnchor2 = new b2Vec2();
               this.m_pivotForce = new b2Vec2();
               this.m_pivotMass = new b2Mat22();
               if(_loc3_)
               {
                  break;
               }
            }
            super(param1);
            if(!_loc3_)
            {
               this.m_localAnchor1.SetV(param1.localAnchor1);
               this.m_localAnchor2.SetV(param1.localAnchor2);
            }
            this.m_referenceAngle = param1.referenceAngle;
            this.m_pivotForce.Set(0,0);
            while(true)
            {
               if(!_loc3_)
               {
                  this.m_motorForce = 0;
                  if(!_loc2_)
                  {
                     break;
                  }
               }
               this.m_limitForce = 0;
               this.m_limitPositionImpulse = 0;
               break loop0;
            }
            §§goto(addr0113);
         }
         this.m_lowerAngle = param1.lowerAngle;
         if(!(_loc3_ && Boolean(param1)))
         {
            this.m_upperAngle = param1.upperAngle;
            this.m_maxMotorTorque = param1.maxMotorTorque;
         }
         this.m_motorSpeed = param1.motorSpeed;
         this.m_enableLimit = param1.enableLimit;
         if(_loc2_ || Boolean(this))
         {
            this.m_enableMotor = param1.enableMotor;
         }
         addr0113:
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
         return this.m_pivotForce;
      }
      
      override public function GetReactionTorque() : Number
      {
         return this.m_limitForce;
      }
      
      public function GetJointAngle() : Number
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         §§push(m_body2.m_sweep.a - m_body1.m_sweep.a);
         if(!(_loc1_ && _loc2_))
         {
            return §§pop() - this.m_referenceAngle;
         }
      }
      
      public function GetJointSpeed() : Number
      {
         return m_body2.m_angularVelocity - m_body1.m_angularVelocity;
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
         if(_loc3_)
         {
            this.m_enableLimit = param1;
         }
      }
      
      public function GetLowerLimit() : Number
      {
         return this.m_lowerAngle;
      }
      
      public function GetUpperLimit() : Number
      {
         return this.m_upperAngle;
      }
      
      public function SetLimits(param1:Number, param2:Number) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(!_loc3_)
         {
            this.m_lowerAngle = param1;
            if(!_loc3_)
            {
               this.m_upperAngle = param2;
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
         if(_loc3_)
         {
            this.m_motorSpeed = param1;
         }
      }
      
      public function GetMotorSpeed() : Number
      {
         return this.m_motorSpeed;
      }
      
      public function SetMaxMotorTorque(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && Boolean(this)))
         {
            this.m_maxMotorTorque = param1;
         }
      }
      
      public function GetMotorTorque() : Number
      {
         return this.m_motorForce;
      }
      
      override public function InitVelocityConstraints(param1:b2TimeStep) : void
      {
         §§push(false);
         var _loc15_:Boolean = true;
         var _loc16_:* = §§pop();
         var _loc2_:b2Body = null;
         var _loc3_:b2Body = null;
         var _loc4_:b2Mat22 = null;
         var _loc5_:* = NaN;
         var _loc7_:Number = NaN;
         var _loc14_:Number = NaN;
         _loc2_ = m_body1;
         _loc3_ = m_body2;
         _loc4_ = _loc2_.m_xf.R;
         §§push(this.m_localAnchor1.x);
         if(_loc15_)
         {
            §§push(§§pop() - _loc2_.m_sweep.localCenter.x);
            if(!(_loc16_ && Boolean(this)))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc6_:* = §§pop();
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  loop50:
                  while(true)
                  {
                     loop51:
                     while(true)
                     {
                        while(true)
                        {
                           if(!_loc16_)
                           {
                              _loc7_ = this.m_localAnchor1.y - _loc2_.m_sweep.localCenter.y;
                              if(!(_loc15_ || Boolean(param1)))
                              {
                                 break loop0;
                              }
                              §§push(_loc4_.col1);
                              if(!_loc15_)
                              {
                                 break;
                              }
                              §§push(§§pop().x * _loc6_);
                              §§push(_loc4_.col2);
                              if(_loc16_ && Boolean(_loc2_))
                              {
                                 break loop51;
                              }
                              §§push(§§pop().x);
                              if(!_loc15_)
                              {
                                 break loop50;
                              }
                              §§push(_loc7_);
                              if(!_loc15_)
                              {
                                 break loop2;
                              }
                              §§push(§§pop() + §§pop() * §§pop());
                              if(_loc16_ && Boolean(this))
                              {
                                 break loop1;
                              }
                              _loc5_ = Number(§§pop());
                              if(!_loc15_)
                              {
                                 break loop0;
                              }
                           }
                           §§push(_loc4_.col1);
                           break;
                        }
                        §§push(§§pop().y);
                        if(_loc15_)
                        {
                           §§push(§§pop() * _loc6_);
                           if(_loc15_)
                           {
                              §§push(_loc4_.col2);
                              break;
                           }
                        }
                        break loop1;
                     }
                     §§push(§§pop().y);
                     if(_loc15_ || Boolean(param1))
                     {
                        break;
                     }
                     §§goto(addr00fd);
                  }
                  §§push(_loc7_);
                  break;
               }
               addr00fd:
               §§push(§§pop() + §§pop() * §§pop());
               if(!(_loc16_ && Boolean(_loc3_)))
               {
                  _loc7_ = §§pop();
                  if(!_loc16_)
                  {
                     break loop0;
                  }
                  §§goto(addr011a);
               }
               §§goto(addr0118);
            }
            addr0118:
            _loc6_ = Number(§§pop());
            addr011a:
            _loc4_ = _loc3_.m_xf.R;
            §§push(this.m_localAnchor2.x);
            if(_loc15_)
            {
               §§push(§§pop() - _loc3_.m_sweep.localCenter.x);
               if(_loc15_)
               {
                  §§push(Number(§§pop()));
               }
            }
            var _loc8_:* = §§pop();
            while(true)
            {
               §§push(this.m_localAnchor2.y);
               if(!(_loc16_ && Boolean(_loc3_)))
               {
                  §§push(§§pop() - _loc3_.m_sweep.localCenter.y);
                  if(_loc16_ && Boolean(param1))
                  {
                     break;
                  }
               }
               §§push(Number(§§pop()));
               break;
            }
            var _loc9_:* = §§pop();
            if(!_loc16_)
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
                           while(true)
                           {
                              §§push(_loc4_.col1);
                              if(_loc15_ || Boolean(this))
                              {
                                 §§push(§§pop().x);
                                 §§push(_loc8_);
                                 if(_loc16_)
                                 {
                                    break loop6;
                                 }
                                 §§push(§§pop() * §§pop());
                                 §§push(_loc4_.col2);
                                 if(!_loc15_)
                                 {
                                    break;
                                 }
                                 §§push(§§pop().x);
                                 if(!_loc15_)
                                 {
                                    break loop6;
                                 }
                                 §§push(_loc9_);
                                 if(_loc16_ && Boolean(param1))
                                 {
                                    break loop7;
                                 }
                                 §§push(§§pop() * §§pop());
                                 if(!_loc15_)
                                 {
                                    break loop6;
                                 }
                                 §§push(§§pop() + §§pop());
                                 if(_loc16_)
                                 {
                                    break loop5;
                                 }
                                 _loc5_ = §§pop();
                                 if(!_loc15_)
                                 {
                                    break loop4;
                                 }
                                 §§push(_loc4_.col1);
                              }
                              addr01e2:
                              §§push(§§pop().y);
                              §§push(_loc8_);
                              if(_loc15_)
                              {
                                 §§push(§§pop() * §§pop());
                                 §§push(_loc4_.col2);
                                 break;
                              }
                              §§push(_loc9_);
                              break loop7;
                           }
                           §§push(§§pop().y);
                           if(!_loc15_)
                           {
                              break loop6;
                           }
                           §§goto(addr01e2);
                        }
                        §§push(§§pop() * §§pop());
                        break;
                     }
                     _loc9_ = §§pop() + §§pop();
                     if(!(_loc16_ && Boolean(_loc2_)))
                     {
                        break loop4;
                     }
                  }
                  _loc8_ = Number(§§pop());
               }
               §§push(_loc5_);
               break loop5;
            }
            var _loc10_:Number = _loc2_.m_invMass;
            §§push(_loc3_.m_invMass);
            if(!_loc16_)
            {
               §§push(Number(§§pop()));
            }
            var _loc11_:* = §§pop();
            §§push(_loc2_.m_invI);
            if(_loc15_)
            {
               §§push(Number(§§pop()));
            }
            var _loc12_:* = §§pop();
            §§push(_loc3_.m_invI);
            if(_loc15_ || Boolean(this))
            {
               §§push(Number(§§pop()));
            }
            var _loc13_:* = §§pop();
            loop9:
            while(true)
            {
               loop10:
               while(true)
               {
                  while(true)
                  {
                     loop46:
                     while(true)
                     {
                        loop47:
                        while(true)
                        {
                           while(true)
                           {
                              §§push(this.K1);
                              if(!(_loc16_ && Boolean(_loc2_)))
                              {
                                 §§push(§§pop().col1);
                                 if(!(_loc15_ || Boolean(_loc3_)))
                                 {
                                    break loop10;
                                 }
                                 §§push(_loc10_);
                                 if(_loc16_)
                                 {
                                    break;
                                 }
                                 §§pop().x = §§pop() + _loc11_;
                                 §§push(this.K1);
                                 if(_loc15_ || Boolean(param1))
                                 {
                                    §§push(§§pop().col2);
                                    if(!_loc15_)
                                    {
                                       break loop36;
                                    }
                                    §§push(0);
                                    if(_loc15_ || Boolean(this))
                                    {
                                       §§pop().x = §§pop();
                                       §§push(this.K1);
                                       if(!_loc16_)
                                       {
                                          §§push(§§pop().col1);
                                          if(_loc16_)
                                          {
                                             break loop10;
                                          }
                                          §§push(0);
                                          if(!(_loc15_ || Boolean(_loc3_)))
                                          {
                                             break loop9;
                                          }
                                          §§pop().y = §§pop();
                                          §§push(this.K1);
                                       }
                                    }
                                    else
                                    {
                                       §§goto(addr0394);
                                    }
                                 }
                              }
                              §§push(§§pop().col2);
                              if(_loc15_)
                              {
                                 §§push(_loc10_ + _loc11_);
                                 if(_loc15_)
                                 {
                                    §§pop().y = §§pop();
                                    while(true)
                                    {
                                       §§push(this.K2);
                                       if(!(_loc16_ && Boolean(this)))
                                       {
                                          §§push(§§pop().col1);
                                          if(!(_loc15_ || Boolean(_loc3_)))
                                          {
                                             break loop10;
                                          }
                                          §§push(_loc12_ * _loc7_);
                                          §§push(_loc7_);
                                          if(_loc16_)
                                          {
                                             break;
                                          }
                                          §§pop().x = §§pop() * §§pop();
                                          if(_loc16_)
                                          {
                                             break loop47;
                                          }
                                          §§push(this.K2);
                                          if(_loc16_ && Boolean(_loc2_))
                                          {
                                             continue loop33;
                                          }
                                          §§push(§§pop().col2);
                                          if(_loc15_ || Boolean(_loc2_))
                                          {
                                             §§push(-_loc12_ * _loc6_);
                                             if(!(_loc15_ || Boolean(param1)))
                                             {
                                                continue loop37;
                                             }
                                             §§pop().x = §§pop() * _loc7_;
                                             §§push(this.K2);
                                             if(_loc16_ && Boolean(_loc2_))
                                             {
                                                continue loop33;
                                             }
                                          }
                                          else
                                          {
                                             §§goto(addr0386);
                                          }
                                       }
                                       §§push(§§pop().col1);
                                       if(!(_loc15_ || Boolean(_loc2_)))
                                       {
                                          break loop46;
                                       }
                                       §§push(-_loc12_);
                                       if(_loc15_)
                                       {
                                          §§push(§§pop() * _loc6_);
                                          break loop9;
                                       }
                                       §§goto(addr03b2);
                                    }
                                    §§goto(addr0369);
                                 }
                                 §§goto(addr0421);
                              }
                              §§goto(addr0386);
                           }
                           §§goto(addr044c);
                        }
                        §§goto(addr0396);
                     }
                     §§goto(addr044a);
                  }
                  §§goto(addr0467);
               }
               addr03b2:
               while(true)
               {
                  §§push(_loc13_ * _loc9_);
                  if(_loc15_)
                  {
                     §§push(§§pop() * _loc9_);
                     if(!(_loc15_ || Boolean(param1)))
                     {
                        break;
                     }
                  }
                  §§pop().x = §§pop();
                  if(_loc16_ && Boolean(this))
                  {
                     break loop22;
                  }
                  §§push(this.K3);
                  if(_loc16_)
                  {
                     break loop37;
                  }
                  §§push(§§pop().col2);
                  if(_loc16_ && Boolean(_loc3_))
                  {
                     break loop36;
                  }
                  §§push(_loc13_);
                  if(!_loc15_)
                  {
                     break loop35;
                  }
                  §§goto(addr03fe);
               }
               §§goto(addr044d);
            }
            addr0369:
            §§pop().y = §§pop() * _loc7_;
            loop11:
            while(true)
            {
               loop12:
               while(true)
               {
                  loop13:
                  while(true)
                  {
                     if(_loc15_ || Boolean(_loc3_))
                     {
                        loop33:
                        while(true)
                        {
                           loop34:
                           while(true)
                           {
                              §§push(this.K2.col2);
                              if(!_loc16_)
                              {
                                 addr0386:
                                 loop35:
                                 while(true)
                                 {
                                    while(true)
                                    {
                                       loop37:
                                       while(true)
                                       {
                                          while(true)
                                          {
                                             §§push(_loc12_ * _loc6_);
                                             if(!_loc16_)
                                             {
                                                addr0394:
                                                §§pop().y = §§pop() * _loc6_;
                                                addr0396:
                                                §§push(this.K3);
                                                if(!_loc15_)
                                                {
                                                   break loop37;
                                                }
                                                §§push(§§pop().col1);
                                                if(!(_loc16_ && Boolean(this)))
                                                {
                                                   break loop10;
                                                }
                                                §§goto(addr044a);
                                             }
                                             addr03fe:
                                             §§push(-§§pop());
                                             if(!(_loc16_ && Boolean(_loc3_)))
                                             {
                                                break loop35;
                                             }
                                             break loop34;
                                          }
                                          §§goto(addr044d);
                                       }
                                       §§goto(addr0448);
                                    }
                                 }
                                 §§push(§§pop() * _loc8_ * _loc9_);
                                 if(_loc15_ || Boolean(_loc2_))
                                 {
                                    addr0421:
                                    §§pop().x = §§pop();
                                    if(!(_loc16_ && Boolean(_loc3_)))
                                    {
                                       addr0467:
                                       §§push(this.K3);
                                       if(!_loc16_)
                                       {
                                          addr0448:
                                          addr044a:
                                          addr044d:
                                          addr044c:
                                          §§push(§§pop().col1);
                                          §§push(-_loc13_);
                                          §§push(_loc8_);
                                          if(!(_loc16_ && Boolean(_loc3_)))
                                          {
                                             §§push(§§pop() * §§pop());
                                             §§push(_loc9_);
                                          }
                                          §§pop().y = §§pop() * §§pop();
                                          §§push(this.K3);
                                       }
                                       §§push(§§pop().col2);
                                       break loop36;
                                    }
                                    break loop11;
                                 }
                                 break loop33;
                              }
                              break loop36;
                           }
                           §§pop().y = §§pop();
                           while(true)
                           {
                              §§push(this.K);
                              if(!_loc16_)
                              {
                                 §§pop().SetM(this.K1);
                                 §§push(this.K);
                                 if(_loc15_)
                                 {
                                    §§pop().AddM(this.K2);
                                    if(_loc16_)
                                    {
                                       break;
                                    }
                                    §§push(this.K);
                                    if(_loc15_ || Boolean(param1))
                                    {
                                       §§pop().AddM(this.K3);
                                       §§push(this.K);
                                    }
                                 }
                              }
                              §§pop().Invert(this.m_pivotMass);
                              break;
                           }
                           §§push(this);
                           §§push(1);
                           §§push(_loc12_);
                           if(_loc15_ || Boolean(_loc2_))
                           {
                              §§push(§§pop() + _loc13_);
                           }
                           §§pop().m_motorMass = §§pop() / §§pop();
                           if(_loc16_ && Boolean(_loc3_))
                           {
                              break loop13;
                           }
                           §§push(this.m_enableMotor);
                           if(_loc16_)
                           {
                              break loop12;
                           }
                           loop40:
                           while(true)
                           {
                              while(true)
                              {
                                 if(§§pop() == false)
                                 {
                                    if(_loc16_ && Boolean(_loc2_))
                                    {
                                       break;
                                    }
                                    this.m_motorForce = 0;
                                    if(_loc16_)
                                    {
                                       break loop40;
                                    }
                                 }
                                 §§push(this.m_enableLimit);
                                 if(!_loc15_)
                                 {
                                    break loop12;
                                 }
                                 if(§§pop())
                                 {
                                    loop42:
                                    while(true)
                                    {
                                       while(true)
                                       {
                                          §§push(_loc3_.m_sweep.a);
                                          §§push(_loc2_.m_sweep.a);
                                          if(!(_loc16_ && Boolean(param1)))
                                          {
                                             §§push(§§pop() - §§pop());
                                             if(_loc15_ || Boolean(this))
                                             {
                                                §§push(this.m_referenceAngle);
                                                if(!(_loc15_ || Boolean(this)))
                                                {
                                                   break;
                                                }
                                                §§push(§§pop() - §§pop());
                                             }
                                             _loc14_ = §§pop();
                                             §§push(b2Math);
                                             §§push(this.m_upperAngle);
                                             if(_loc15_)
                                             {
                                                §§push(§§pop() - this.m_lowerAngle);
                                             }
                                             §§push(§§pop().b2Abs(§§pop()));
                                             §§push(2 * b2Settings.b2_angularSlop);
                                             if(!_loc15_)
                                             {
                                                break loop42;
                                             }
                                          }
                                          if(§§pop() < §§pop())
                                          {
                                             this.m_limitState = e_equalLimits;
                                             break loop11;
                                          }
                                          addr05db:
                                          §§push(_loc14_);
                                          if(!_loc16_)
                                          {
                                             §§push(this.m_lowerAngle);
                                             if(_loc15_ || Boolean(param1))
                                             {
                                                break;
                                             }
                                             break loop42;
                                          }
                                          §§push(this.m_upperAngle);
                                          break loop42;
                                       }
                                       if(§§pop() <= §§pop())
                                       {
                                          §§push(this.m_limitState);
                                          if(!(_loc16_ && Boolean(_loc2_)))
                                          {
                                             if(§§pop() != e_atLowerLimit)
                                             {
                                                this.m_limitForce = 0;
                                             }
                                             this.m_limitState = e_atLowerLimit;
                                          }
                                          else
                                          {
                                             §§goto(addr05e7);
                                          }
                                       }
                                       else
                                       {
                                          §§goto(addr05db);
                                          §§push(_loc14_);
                                       }
                                    }
                                    if(§§pop() >= §§pop())
                                    {
                                       addr05e7:
                                       if(this.m_limitState != e_atUpperLimit)
                                       {
                                          this.m_limitForce = 0;
                                       }
                                       break loop40;
                                    }
                                    this.m_limitState = e_inactiveLimit;
                                    this.m_limitForce = 0;
                                    break loop11;
                                 }
                                 this.m_limitForce = 0;
                                 if(_loc16_ && Boolean(_loc2_))
                                 {
                                    break loop22;
                                 }
                                 §§goto(addr062a);
                              }
                              break loop11;
                           }
                           this.m_limitState = e_atUpperLimit;
                           if(_loc15_)
                           {
                              break loop41;
                           }
                           §§goto(addr08b8);
                        }
                        §§push(§§pop() * _loc8_ * _loc8_);
                        break loop34;
                     }
                     break loop11;
                  }
                  §§push(_loc3_.m_linearVelocity);
                  if(!_loc16_)
                  {
                     §§push(_loc3_.m_linearVelocity);
                     if(!(_loc16_ && Boolean(param1)))
                     {
                        break loop26;
                     }
                     break loop21;
                  }
                  §§goto(addr07d0);
               }
               loop14:
               while(true)
               {
                  if(§§pop())
                  {
                     loop15:
                     while(true)
                     {
                        loop16:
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
                                       while(true)
                                       {
                                          §§push(_loc2_.m_linearVelocity);
                                          if(!_loc16_)
                                          {
                                             §§push(_loc2_.m_linearVelocity);
                                             if(_loc15_ || Boolean(_loc2_))
                                             {
                                                loop26:
                                                while(true)
                                                {
                                                   while(true)
                                                   {
                                                      §§push(§§pop().x);
                                                      if(_loc15_ || Boolean(_loc3_))
                                                      {
                                                         §§push(param1.dt * _loc10_);
                                                         if(_loc16_)
                                                         {
                                                            break loop16;
                                                         }
                                                         §§push(this.m_pivotForce);
                                                         if(_loc16_)
                                                         {
                                                            break loop15;
                                                         }
                                                         §§pop().x = §§pop() - §§pop() * §§pop().x;
                                                         if(!_loc15_)
                                                         {
                                                            break loop13;
                                                         }
                                                         §§push(_loc2_.m_linearVelocity);
                                                         if(_loc16_ && Boolean(_loc3_))
                                                         {
                                                            break;
                                                         }
                                                         §§push(_loc2_.m_linearVelocity);
                                                         if(_loc16_)
                                                         {
                                                            break loop26;
                                                         }
                                                         §§push(§§pop().y);
                                                      }
                                                      §§push(param1.dt);
                                                      if(_loc15_ || Boolean(param1))
                                                      {
                                                         §§push(§§pop() * _loc10_);
                                                         if(_loc15_)
                                                         {
                                                            §§push(this.m_pivotForce);
                                                            if(_loc15_ || Boolean(_loc3_))
                                                            {
                                                               §§push(§§pop() * §§pop().y);
                                                               if(!(_loc16_ && Boolean(this)))
                                                               {
                                                                  §§pop().y = §§pop() - §§pop();
                                                                  if(_loc15_ || Boolean(param1))
                                                                  {
                                                                     §§push(_loc2_);
                                                                     §§push(_loc2_.m_angularVelocity);
                                                                     if(_loc15_)
                                                                     {
                                                                        §§push(param1.dt);
                                                                        if(_loc15_)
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
                                                                                    loop31:
                                                                                    while(true)
                                                                                    {
                                                                                       while(true)
                                                                                       {
                                                                                          §§push(_loc12_);
                                                                                          if(_loc15_ || Boolean(_loc3_))
                                                                                          {
                                                                                             §§push(§§pop() * §§pop());
                                                                                             if(_loc16_)
                                                                                             {
                                                                                                break;
                                                                                             }
                                                                                             §§push(_loc6_);
                                                                                             if(!_loc15_)
                                                                                             {
                                                                                                break loop31;
                                                                                             }
                                                                                             §§push(this.m_pivotForce.y);
                                                                                             if(!_loc15_)
                                                                                             {
                                                                                                break loop30;
                                                                                             }
                                                                                             §§push(§§pop() * §§pop());
                                                                                             if(!(_loc15_ || Boolean(_loc3_)))
                                                                                             {
                                                                                                break loop28;
                                                                                             }
                                                                                             §§push(_loc7_);
                                                                                             if(!_loc16_)
                                                                                             {
                                                                                                §§push(§§pop() * this.m_pivotForce.x);
                                                                                                if(!_loc15_)
                                                                                                {
                                                                                                   break loop29;
                                                                                                }
                                                                                             }
                                                                                             §§push(§§pop() - §§pop());
                                                                                             if(_loc16_ && Boolean(_loc2_))
                                                                                             {
                                                                                                break loop28;
                                                                                             }
                                                                                          }
                                                                                          §§push(this.m_motorForce);
                                                                                          if(!(_loc16_ && Boolean(_loc2_)))
                                                                                          {
                                                                                             break loop29;
                                                                                          }
                                                                                          break loop30;
                                                                                       }
                                                                                    }
                                                                                    §§goto(addr0777);
                                                                                 }
                                                                                 §§goto(addr0776);
                                                                              }
                                                                              §§push(§§pop() + §§pop());
                                                                              if(!_loc16_)
                                                                              {
                                                                                 break;
                                                                              }
                                                                              §§goto(addr0777);
                                                                           }
                                                                           addr0777:
                                                                           addr0776:
                                                                        }
                                                                        §§push(§§pop() - §§pop());
                                                                     }
                                                                     §§pop().m_angularVelocity = §§pop();
                                                                     break loop13;
                                                                  }
                                                                  addr08b8:
                                                                  addr08b2:
                                                                  this.m_motorForce = 0;
                                                                  this.m_limitForce = 0;
                                                                  break loop14;
                                                               }
                                                               §§goto(addr07c4);
                                                            }
                                                            §§goto(addr07c1);
                                                         }
                                                         §§goto(addr07b7);
                                                      }
                                                      §§goto(addr07a6);
                                                   }
                                                }
                                                §§push(§§pop().x);
                                                if(_loc15_)
                                                {
                                                   §§push(param1.dt);
                                                   if(!_loc16_)
                                                   {
                                                      addr07a6:
                                                      §§push(_loc11_);
                                                      if(_loc15_ || Boolean(param1))
                                                      {
                                                         addr07b7:
                                                         §§push(§§pop() * §§pop());
                                                         §§push(this.m_pivotForce);
                                                         if(!_loc16_)
                                                         {
                                                            addr07c4:
                                                            §§pop().x = §§pop() + §§pop() * §§pop().x;
                                                            addr07c1:
                                                            if(!_loc16_)
                                                            {
                                                               §§push(_loc3_.m_linearVelocity);
                                                               break loop27;
                                                            }
                                                            break loop22;
                                                         }
                                                         break loop15;
                                                      }
                                                      break loop23;
                                                   }
                                                   break loop24;
                                                }
                                                break;
                                             }
                                             break loop21;
                                          }
                                          addr07d0:
                                          §§push(_loc3_.m_linearVelocity);
                                          break loop21;
                                       }
                                       §§goto(addr07f7);
                                    }
                                    §§goto(addr07f6);
                                 }
                                 §§goto(addr07f5);
                              }
                              §§goto(addr08c4);
                           }
                           §§push(§§pop().y);
                           §§push(param1.dt);
                           if(_loc15_ || Boolean(this))
                           {
                              break;
                           }
                           §§goto(addr07f6);
                        }
                        §§push(_loc11_);
                        if(!_loc16_)
                        {
                           §§push(§§pop() * §§pop());
                           §§push(this.m_pivotForce);
                           break;
                        }
                        §§goto(addr07f5);
                     }
                     addr07f7:
                     §§pop().y = §§pop() + §§pop() * §§pop().y;
                     addr07f5:
                     addr07f6:
                     §§push(_loc3_);
                     §§push(_loc3_.m_angularVelocity);
                     if(_loc15_ || Boolean(_loc3_))
                     {
                        loop17:
                        while(true)
                        {
                           loop18:
                           while(true)
                           {
                              §§push(param1.dt);
                              if(!_loc16_)
                              {
                                 §§push(_loc13_);
                                 if(!_loc15_)
                                 {
                                    break;
                                 }
                                 §§push(§§pop() * §§pop());
                                 if(_loc16_)
                                 {
                                    break loop17;
                                 }
                              }
                              §§push(_loc8_);
                              if(_loc15_ || Boolean(param1))
                              {
                                 loop19:
                                 while(true)
                                 {
                                    while(true)
                                    {
                                       §§push(this.m_pivotForce.y);
                                       if(_loc15_)
                                       {
                                          §§push(§§pop() * §§pop());
                                          if(!_loc15_)
                                          {
                                             break;
                                          }
                                          §§push(_loc9_);
                                          if(!(_loc15_ || Boolean(_loc3_)))
                                          {
                                             break loop19;
                                          }
                                       }
                                       §§push(§§pop() * this.m_pivotForce.x);
                                       if(_loc15_ || Boolean(this))
                                       {
                                          §§push(§§pop() - §§pop());
                                          if(_loc15_)
                                          {
                                             break loop18;
                                          }
                                          §§goto(addr0883);
                                       }
                                       §§goto(addr0887);
                                    }
                                    §§push(§§pop() * §§pop());
                                    break loop17;
                                 }
                                 §§push(§§pop() + §§pop());
                                 if(!_loc16_)
                                 {
                                    addr0883:
                                    addr0887:
                                    §§push(§§pop() + this.m_limitForce);
                                 }
                                 break loop20;
                              }
                              break;
                           }
                           §§push(this.m_motorForce);
                           if(_loc15_)
                           {
                              break loop19;
                           }
                           §§goto(addr0887);
                        }
                     }
                     §§pop().m_angularVelocity = §§pop();
                     if(_loc15_ || Boolean(param1))
                     {
                        break;
                     }
                     addr08c4:
                     return;
                  }
                  this.m_pivotForce.SetZero();
                  §§goto(addr08b2);
               }
               this.m_limitPositionImpulse = 0;
               break loop22;
            }
            addr062a:
            §§push(param1.warmStarting);
            break loop12;
         }
         §§push(_loc5_);
         break loop1;
      }
      
      override public function SolveVelocityConstraints(param1:b2TimeStep) : void
      {
         §§push(false);
         var _loc22_:Boolean = true;
         var _loc23_:* = §§pop();
         var _loc4_:b2Mat22 = null;
         var _loc5_:* = NaN;
         var _loc10_:Number = NaN;
         var _loc16_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc18_:Number = NaN;
         var _loc19_:Number = NaN;
         var _loc20_:Number = NaN;
         var _loc21_:Number = NaN;
         var _loc2_:b2Body = m_body1;
         var _loc3_:b2Body = m_body2;
         _loc4_ = _loc2_.m_xf.R;
         §§push(this.m_localAnchor1.x);
         if(!(_loc23_ && Boolean(_loc2_)))
         {
            §§push(§§pop() - _loc2_.m_sweep.localCenter.x);
            if(_loc22_ || Boolean(_loc3_))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc6_:* = §§pop();
         §§push(this.m_localAnchor1.y);
         if(_loc22_)
         {
            §§push(§§pop() - _loc2_.m_sweep.localCenter.y);
            if(!(_loc23_ && Boolean(_loc2_)))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc7_:* = §§pop();
         if(_loc22_)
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
                                 §§push(_loc4_.col1);
                                 if(_loc22_)
                                 {
                                    §§push(§§pop().x);
                                    §§push(_loc6_);
                                    if(_loc23_)
                                    {
                                       break loop4;
                                    }
                                    §§push(§§pop() * §§pop());
                                    if(_loc23_ && Boolean(param1))
                                    {
                                       break;
                                    }
                                    §§push(_loc4_.col2);
                                    if(!_loc22_)
                                    {
                                       break loop5;
                                    }
                                    §§push(§§pop().x);
                                    if(_loc23_)
                                    {
                                       break loop4;
                                    }
                                    §§push(_loc7_);
                                    if(!_loc22_)
                                    {
                                       break loop3;
                                    }
                                    §§push(§§pop() * §§pop());
                                    if(_loc23_)
                                    {
                                       break loop2;
                                    }
                                    §§push(§§pop() + §§pop());
                                    if(!_loc22_)
                                    {
                                       break loop1;
                                    }
                                    _loc5_ = §§pop();
                                    if(!(_loc22_ || Boolean(this)))
                                    {
                                       break loop0;
                                    }
                                    §§push(_loc4_.col1);
                                 }
                                 §§push(§§pop().y);
                                 §§push(_loc6_);
                                 if(!(_loc23_ && Boolean(this)))
                                 {
                                    break loop2;
                                 }
                                 break loop4;
                              }
                              §§goto(addr0136);
                           }
                           §§goto(addr0114);
                        }
                        §§goto(addr0127);
                     }
                     §§push(§§pop() * §§pop());
                     break loop4;
                  }
                  addr0127:
                  addr0114:
                  §§push(§§pop() * §§pop());
                  §§push(_loc4_.col2.y);
                  if(_loc22_ || Boolean(_loc2_))
                  {
                     §§push(_loc7_);
                     break loop3;
                  }
                  §§push(§§pop() + §§pop());
                  if(!(_loc23_ && Boolean(param1)))
                  {
                     addr0136:
                     §§push(Number(§§pop()));
                  }
                  _loc7_ = §§pop();
                  if(_loc22_ || Boolean(_loc3_))
                  {
                     §§push(_loc5_);
                     break;
                  }
                  break loop0;
               }
               _loc6_ = Number(§§pop());
               break;
            }
         }
         break loop0;
      }
      
      override public function SolvePositionConstraints() : Boolean
      {
         §§push(false);
         var _loc27_:Boolean = true;
         var _loc28_:* = §§pop();
         var _loc1_:* = NaN;
         var _loc2_:* = NaN;
         var _loc6_:b2Mat22 = null;
         var _loc25_:* = NaN;
         var _loc26_:* = NaN;
         var _loc3_:b2Body = m_body1;
         var _loc4_:b2Body = m_body2;
         §§push(0);
         if(_loc27_)
         {
            §§push(Number(§§pop()));
         }
         var _loc5_:* = §§pop();
         _loc6_ = _loc3_.m_xf.R;
         while(true)
         {
            §§push(this.m_localAnchor1.x);
            if(_loc27_ || Boolean(_loc2_))
            {
               §§push(§§pop() - _loc3_.m_sweep.localCenter.x);
               if(!_loc27_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc7_:* = §§pop();
         while(true)
         {
            §§push(this.m_localAnchor1.y);
            if(!_loc28_)
            {
               §§push(§§pop() - _loc3_.m_sweep.localCenter.y);
               if(_loc28_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc8_:* = §§pop();
         while(true)
         {
            §§push(_loc6_.col1.x);
            if(!_loc28_)
            {
               §§push(_loc7_);
               if(!_loc28_)
               {
                  §§push(§§pop() * §§pop());
                  if(!_loc27_)
                  {
                     break;
                  }
                  §§push(_loc6_.col2.x);
                  if(!(_loc28_ && Boolean(_loc3_)))
                  {
                     §§push(§§pop() * _loc8_);
                  }
               }
               §§push(§§pop() + §§pop());
               if(_loc28_ && Boolean(_loc3_))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc9_:* = §§pop();
         if(_loc27_)
         {
            while(true)
            {
               §§push(_loc6_.col1.y);
               if(_loc27_)
               {
                  loop4:
                  while(true)
                  {
                     §§push(_loc7_);
                     if(_loc27_)
                     {
                        §§push(§§pop() * §§pop());
                        if(_loc28_ && Boolean(_loc2_))
                        {
                           break;
                        }
                        §§push(_loc6_.col2.y);
                        if(!_loc28_)
                        {
                           §§push(§§pop() * _loc8_);
                        }
                     }
                     while(true)
                     {
                        §§push(§§pop() + §§pop());
                        if(!_loc28_)
                        {
                           §§push(Number(§§pop()));
                           if(!_loc28_)
                           {
                              break loop4;
                           }
                           break;
                        }
                        addr0124:
                        §§push(Number(§§pop()));
                        break;
                     }
                  }
                  _loc8_ = §§pop();
                  if(!(_loc27_ || Boolean(_loc3_)))
                  {
                     break;
                  }
                  §§push(_loc9_);
                  if(_loc27_)
                  {
                     §§goto(addr0124);
                  }
               }
               _loc7_ = §§pop();
               break;
            }
         }
         _loc6_ = _loc4_.m_xf.R;
         while(true)
         {
            §§push(this.m_localAnchor2.x);
            if(!_loc28_)
            {
               §§push(§§pop() - _loc4_.m_sweep.localCenter.x);
               if(!_loc27_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc10_:* = §§pop();
         while(true)
         {
            §§push(this.m_localAnchor2.y);
            if(!_loc28_)
            {
               §§push(§§pop() - _loc4_.m_sweep.localCenter.y);
               if(!(_loc27_ || Boolean(this)))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc11_:* = §§pop();
         loop8:
         while(true)
         {
            if(!(_loc28_ && Boolean(_loc1_)))
            {
               loop9:
               while(true)
               {
                  loop10:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(_loc6_.col1);
                        if(_loc27_)
                        {
                           §§push(§§pop().x * _loc10_);
                           §§push(_loc6_.col2);
                           if(_loc28_)
                           {
                              break;
                           }
                           §§push(§§pop().x);
                           §§push(_loc11_);
                           if(!_loc27_)
                           {
                              break loop10;
                           }
                           §§push(§§pop() + §§pop() * §§pop());
                           if(_loc28_)
                           {
                              break loop9;
                           }
                           _loc9_ = §§pop();
                           if(!(_loc27_ || Boolean(_loc2_)))
                           {
                              break loop8;
                           }
                           §§push(_loc6_.col1);
                        }
                        §§push(§§pop().y);
                        if(!_loc28_)
                        {
                           §§push(§§pop() * _loc10_);
                        }
                        §§push(_loc6_.col2);
                        break;
                     }
                     §§push(§§pop().y);
                     §§push(_loc11_);
                     break;
                  }
                  §§push(§§pop() + §§pop() * §§pop());
                  break;
               }
               _loc11_ = Number(§§pop());
               if(!_loc27_)
               {
                  break;
               }
            }
            _loc10_ = Number(_loc9_);
            break;
         }
         §§push(_loc3_.m_sweep.c.x + _loc7_);
         if(!(_loc28_ && Boolean(_loc1_)))
         {
            §§push(Number(§§pop()));
         }
         var _loc12_:* = §§pop();
         while(true)
         {
            §§push(_loc3_.m_sweep.c.y);
            if(!_loc28_)
            {
               §§push(§§pop() + _loc8_);
               if(!_loc27_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc13_:* = §§pop();
         §§push(_loc4_.m_sweep.c.x);
         if(!_loc28_)
         {
            §§push(§§pop() + _loc10_);
            if(!_loc28_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc14_:* = §§pop();
         while(true)
         {
            §§push(_loc4_.m_sweep.c.y);
            if(!(_loc28_ && Boolean(_loc3_)))
            {
               §§push(§§pop() + _loc11_);
               if(!(_loc27_ || Boolean(this)))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc15_:* = §§pop();
         §§push(_loc14_);
         if(_loc27_)
         {
            §§push(§§pop() - _loc12_);
            if(!_loc28_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc16_:* = §§pop();
         while(true)
         {
            §§push(_loc15_);
            if(_loc27_ || Boolean(_loc2_))
            {
               §§push(§§pop() - _loc13_);
               if(!(_loc27_ || Boolean(this)))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc17_:* = §§pop();
         while(true)
         {
            if(_loc27_)
            {
               §§push(Math.sqrt(_loc16_ * _loc16_ + _loc17_ * _loc17_));
               if(_loc28_)
               {
                  break;
               }
               _loc5_ = §§pop();
            }
            §§push(_loc3_.m_invMass);
            if(!(_loc28_ && Boolean(_loc3_)))
            {
               §§push(Number(§§pop()));
            }
            break;
         }
         var _loc18_:* = §§pop();
         §§push(_loc4_.m_invMass);
         if(_loc27_)
         {
            §§push(Number(§§pop()));
         }
         var _loc19_:* = §§pop();
         §§push(_loc3_.m_invI);
         if(_loc27_ || Boolean(this))
         {
            §§push(Number(§§pop()));
         }
         var _loc20_:* = §§pop();
         §§push(_loc4_.m_invI);
         if(!(_loc28_ && Boolean(_loc1_)))
         {
            §§push(Number(§§pop()));
         }
         var _loc21_:* = §§pop();
         loop16:
         while(true)
         {
            loop17:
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
                        loop77:
                        while(true)
                        {
                           loop78:
                           while(true)
                           {
                              loop81:
                              while(true)
                              {
                                 §§push(this.K1);
                                 if(!_loc28_)
                                 {
                                    §§push(§§pop().col1);
                                    if(_loc28_)
                                    {
                                       break loop72;
                                    }
                                    §§push(_loc18_);
                                    §§push(_loc19_);
                                    if(!(_loc27_ || Boolean(_loc1_)))
                                    {
                                       break loop71;
                                    }
                                    §§pop().x = §§pop() + §§pop();
                                    while(true)
                                    {
                                       §§push(this.K1);
                                       if(!(_loc28_ && Boolean(_loc1_)))
                                       {
                                          §§push(§§pop().col2);
                                          if(!(_loc27_ || Boolean(_loc3_)))
                                          {
                                             break loop70;
                                          }
                                          §§push(0);
                                          if(_loc28_ && Boolean(_loc1_))
                                          {
                                             break loop17;
                                          }
                                          §§pop().x = §§pop();
                                          if(_loc28_)
                                          {
                                             break loop16;
                                          }
                                          §§push(this.K1);
                                          if(!_loc27_)
                                          {
                                             break;
                                          }
                                       }
                                       §§push(§§pop().col1);
                                       if(_loc27_)
                                       {
                                          §§push(0);
                                          if(!(_loc28_ && Boolean(_loc1_)))
                                          {
                                             §§pop().y = §§pop();
                                             if(_loc27_ || Boolean(_loc2_))
                                             {
                                                §§push(this.K1);
                                                break;
                                             }
                                             break loop77;
                                          }
                                          break loop78;
                                       }
                                       break loop81;
                                    }
                                 }
                                 §§push(§§pop().col2);
                                 if(_loc27_ || Boolean(_loc1_))
                                 {
                                    §§pop().y = _loc18_ + _loc19_;
                                    break loop77;
                                 }
                                 §§goto(addr0512);
                              }
                              §§goto(addr03ce);
                           }
                           §§pop().x = §§pop();
                           while(true)
                           {
                              while(true)
                              {
                                 while(true)
                                 {
                                    §§push(this.K2);
                                    if(_loc27_ || Boolean(_loc3_))
                                    {
                                       §§goto(addr03f8);
                                    }
                                    §§goto(addr042b);
                                 }
                                 §§goto(addr0466);
                              }
                              §§goto(addr04d7);
                           }
                           §§goto(addr0456);
                        }
                        loop79:
                        while(true)
                        {
                           §§push(this.K2);
                           if(!(_loc28_ && Boolean(_loc3_)))
                           {
                              §§push(§§pop().col1);
                              if(!(_loc28_ && Boolean(_loc3_)))
                              {
                                 addr03ce:
                                 §§push(_loc20_ * _loc8_ * _loc8_);
                                 if(!(_loc28_ && Boolean(this)))
                                 {
                                    break loop78;
                                 }
                                 §§goto(addr043d);
                              }
                              §§goto(addr049c);
                           }
                           addr03f8:
                           while(true)
                           {
                              §§push(§§pop().col2);
                              if(!_loc28_)
                              {
                                 §§push(-_loc20_ * _loc7_ * _loc8_);
                                 if(_loc28_ && Boolean(this))
                                 {
                                    break;
                                 }
                                 §§pop().x = §§pop();
                                 §§push(this.K2);
                                 if(_loc27_ || Boolean(this))
                                 {
                                    break loop79;
                                 }
                                 §§goto(addr0456);
                              }
                              §§goto(addr0466);
                           }
                           §§goto(addr04d7);
                        }
                        addr042b:
                        §§push(§§pop().col1);
                        if(_loc27_ || Boolean(_loc2_))
                        {
                           break;
                        }
                        §§goto(addr049c);
                     }
                     addr043d:
                     §§push(-_loc20_);
                     if(_loc27_)
                     {
                        §§push(_loc7_);
                        if(!_loc28_)
                        {
                           §§push(§§pop() * §§pop());
                           §§push(_loc8_);
                           break;
                        }
                        break loop75;
                     }
                     §§goto(addr04f5);
                  }
                  §§pop().y = §§pop() * §§pop();
                  addr0456:
                  §§push(this.K2.col2);
                  if(!(_loc27_ || Boolean(_loc2_)))
                  {
                     break;
                  }
                  addr0466:
                  while(true)
                  {
                     §§push(_loc20_);
                     if(!_loc28_)
                     {
                        §§push(§§pop() * _loc7_);
                        §§push(_loc7_);
                        if(_loc28_)
                        {
                           break;
                        }
                        §§push(§§pop() * §§pop());
                        if(!_loc28_)
                        {
                           §§pop().y = §§pop();
                           while(true)
                           {
                              loop75:
                              while(true)
                              {
                                 while(true)
                                 {
                                    §§push(this.K3);
                                    if(_loc27_)
                                    {
                                       §§push(§§pop().col1);
                                       if(!(_loc27_ || Boolean(_loc3_)))
                                       {
                                          break;
                                       }
                                       §§push(_loc21_);
                                       §§push(_loc11_);
                                       if(!_loc27_)
                                       {
                                          break loop75;
                                       }
                                       §§push(§§pop() * §§pop());
                                       §§push(_loc11_);
                                       if(!(_loc27_ || Boolean(_loc1_)))
                                       {
                                          break loop75;
                                       }
                                       §§pop().x = §§pop() * §§pop();
                                       §§push(this.K3);
                                       if(_loc27_ || Boolean(_loc3_))
                                       {
                                          §§push(§§pop().col2);
                                          if(!_loc28_)
                                          {
                                             break loop70;
                                          }
                                          §§goto(addr0512);
                                       }
                                    }
                                    §§goto(addr04f1);
                                 }
                                 §§goto(addr04f3);
                              }
                              §§goto(addr04f8);
                           }
                           §§goto(addr0510);
                        }
                        §§goto(addr04d6);
                     }
                     §§goto(addr04da);
                  }
                  §§goto(addr04dc);
               }
               addr04dc:
               §§pop().x = -_loc21_ * _loc10_ * _loc11_;
               addr04d6:
               addr04da:
               addr04d7:
               break loop16;
            }
            §§push(§§pop() * _loc10_);
            if(_loc27_)
            {
               §§push(§§pop() * _loc10_);
            }
            §§pop().y = §§pop();
            if(!_loc28_)
            {
               continue loop19;
            }
            §§goto(addr0591);
         }
         while(true)
         {
            §§push(this.K3);
            if(!(_loc28_ && Boolean(_loc1_)))
            {
               addr04f8:
               §§pop().col1.y = -_loc21_ * _loc10_ * _loc11_;
               addr04f1:
               addr04f3:
               addr04f5:
               if(!(_loc27_ || Boolean(_loc1_)))
               {
                  break;
               }
               §§push(this.K3);
            }
            addr0510:
            addr0512:
            §§push(§§pop().col2);
            §§push(_loc21_);
            break loop17;
         }
         loop19:
         while(true)
         {
            while(true)
            {
               §§push(this.K);
               if(!_loc28_)
               {
                  §§pop().SetM(this.K1);
                  §§push(this.K);
                  if(!(_loc28_ && Boolean(_loc1_)))
                  {
                     §§pop().AddM(this.K2);
                     if(!_loc27_)
                     {
                        break;
                     }
                     §§push(this.K);
                     if(!_loc27_)
                     {
                        break loop19;
                     }
                  }
               }
               §§pop().AddM(this.K3);
               break;
            }
            §§push(this.K);
            break;
         }
         §§push(tImpulse);
         §§push(_loc16_);
         if(_loc27_)
         {
            §§push(-§§pop());
         }
         §§push(_loc17_);
         if(!(_loc28_ && Boolean(_loc1_)))
         {
            §§push(-§§pop());
         }
         §§pop().Solve(§§pop(),§§pop(),§§pop());
         addr0591:
         §§push(tImpulse.x);
         if(!_loc28_)
         {
            §§push(Number(§§pop()));
         }
         var _loc22_:* = §§pop();
         §§push(tImpulse.y);
         if(!(_loc28_ && Boolean(_loc3_)))
         {
            §§push(Number(§§pop()));
         }
         var _loc23_:* = §§pop();
         loop21:
         while(true)
         {
            if(!_loc28_)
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
                                       loop30:
                                       while(true)
                                       {
                                          §§push(_loc3_.m_sweep);
                                          if(!_loc28_)
                                          {
                                             loop31:
                                             while(true)
                                             {
                                                loop32:
                                                while(true)
                                                {
                                                   loop33:
                                                   while(true)
                                                   {
                                                      loop34:
                                                      while(true)
                                                      {
                                                         loop35:
                                                         while(true)
                                                         {
                                                            while(true)
                                                            {
                                                               §§push(§§pop().c);
                                                               if(!(_loc28_ && Boolean(_loc1_)))
                                                               {
                                                                  §§push(_loc3_.m_sweep);
                                                                  if(_loc27_ || Boolean(_loc1_))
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
                                                                                 §§push(§§pop().c);
                                                                                 if(!_loc28_)
                                                                                 {
                                                                                    §§push(§§pop().x);
                                                                                    §§push(_loc3_.m_invMass);
                                                                                    if(_loc28_ && Boolean(_loc2_))
                                                                                    {
                                                                                       break loop34;
                                                                                    }
                                                                                    §§push(_loc22_);
                                                                                    if(_loc28_ && Boolean(_loc2_))
                                                                                    {
                                                                                       break loop33;
                                                                                    }
                                                                                    §§push(§§pop() * §§pop());
                                                                                    if(_loc28_ && Boolean(this))
                                                                                    {
                                                                                       break;
                                                                                    }
                                                                                    §§pop().x = §§pop() - §§pop();
                                                                                    §§push(_loc3_.m_sweep);
                                                                                    if(_loc28_)
                                                                                    {
                                                                                       break loop39;
                                                                                    }
                                                                                    §§push(§§pop().c);
                                                                                    if(_loc28_)
                                                                                    {
                                                                                       break loop38;
                                                                                    }
                                                                                    §§push(_loc3_.m_sweep);
                                                                                    if(_loc28_ && Boolean(_loc3_))
                                                                                    {
                                                                                       break loop37;
                                                                                    }
                                                                                    §§push(§§pop().c);
                                                                                    if(_loc28_ && Boolean(_loc3_))
                                                                                    {
                                                                                       break loop32;
                                                                                    }
                                                                                 }
                                                                                 §§push(§§pop().y);
                                                                                 if(_loc27_ || Boolean(this))
                                                                                 {
                                                                                    §§push(_loc3_.m_invMass);
                                                                                    §§push(_loc23_);
                                                                                    if(!_loc28_)
                                                                                    {
                                                                                       §§pop().y = §§pop() - §§pop() * §§pop();
                                                                                       §§push(_loc3_.m_sweep);
                                                                                       if(!_loc28_)
                                                                                       {
                                                                                          §§push(_loc3_.m_sweep);
                                                                                          if(!(_loc28_ && Boolean(_loc2_)))
                                                                                          {
                                                                                             §§push(§§pop().a);
                                                                                             if(!(_loc28_ && Boolean(_loc3_)))
                                                                                             {
                                                                                                §§push(_loc3_.m_invI);
                                                                                                if(_loc28_)
                                                                                                {
                                                                                                   break loop23;
                                                                                                }
                                                                                                §§push(_loc7_);
                                                                                                if(_loc28_ && Boolean(_loc3_))
                                                                                                {
                                                                                                   break loop24;
                                                                                                }
                                                                                                §§push(_loc23_);
                                                                                                if(!_loc28_)
                                                                                                {
                                                                                                   §§push(§§pop() * §§pop());
                                                                                                   if(!(_loc27_ || Boolean(this)))
                                                                                                   {
                                                                                                      break loop28;
                                                                                                   }
                                                                                                   §§push(_loc8_);
                                                                                                   if(_loc28_ && Boolean(_loc2_))
                                                                                                   {
                                                                                                      break loop27;
                                                                                                   }
                                                                                                   §§push(_loc22_);
                                                                                                   if(!(_loc27_ || Boolean(_loc3_)))
                                                                                                   {
                                                                                                      break loop26;
                                                                                                   }
                                                                                                   §§push(§§pop() * §§pop());
                                                                                                   if(_loc28_)
                                                                                                   {
                                                                                                      break loop25;
                                                                                                   }
                                                                                                }
                                                                                                §§push(§§pop() - §§pop());
                                                                                                if(_loc28_)
                                                                                                {
                                                                                                   break loop24;
                                                                                                }
                                                                                                §§push(§§pop() * §§pop());
                                                                                                if(!(_loc27_ || Boolean(_loc2_)))
                                                                                                {
                                                                                                   break loop23;
                                                                                                }
                                                                                                §§push(§§pop() - §§pop());
                                                                                                if(_loc28_ && Boolean(_loc3_))
                                                                                                {
                                                                                                   break loop22;
                                                                                                }
                                                                                             }
                                                                                             §§pop().a = §§pop();
                                                                                             if(!(_loc28_ && Boolean(this)))
                                                                                             {
                                                                                                §§push(_loc4_.m_sweep);
                                                                                                if(!(_loc28_ && Boolean(_loc1_)))
                                                                                                {
                                                                                                   §§push(§§pop().c);
                                                                                                   if(_loc27_)
                                                                                                   {
                                                                                                      §§push(_loc4_.m_sweep);
                                                                                                      if(_loc27_)
                                                                                                      {
                                                                                                         break loop37;
                                                                                                      }
                                                                                                      break loop35;
                                                                                                   }
                                                                                                   break loop38;
                                                                                                }
                                                                                                break loop31;
                                                                                             }
                                                                                             break loop21;
                                                                                          }
                                                                                          break loop29;
                                                                                       }
                                                                                       break loop39;
                                                                                    }
                                                                                    §§goto(addr077a);
                                                                                 }
                                                                                 §§goto(addr0766);
                                                                              }
                                                                              §§goto(addr076a);
                                                                           }
                                                                           §§goto(addr078e);
                                                                        }
                                                                     }
                                                                     §§push(§§pop().c);
                                                                     if(!_loc28_)
                                                                     {
                                                                        addr0766:
                                                                        addr076a:
                                                                        §§push(§§pop().x);
                                                                        §§push(_loc4_.m_invMass);
                                                                        §§push(_loc22_);
                                                                        if(!(_loc28_ && Boolean(_loc1_)))
                                                                        {
                                                                           addr077a:
                                                                           §§pop().x = §§pop() + §§pop() * §§pop();
                                                                           if(!_loc28_)
                                                                           {
                                                                              §§push(_loc4_.m_sweep);
                                                                              if(!_loc28_)
                                                                              {
                                                                                 addr078e:
                                                                                 §§push(§§pop().c);
                                                                                 break loop38;
                                                                              }
                                                                              break loop31;
                                                                           }
                                                                           break;
                                                                        }
                                                                        break loop33;
                                                                     }
                                                                     break loop32;
                                                                  }
                                                                  break loop35;
                                                               }
                                                               break loop38;
                                                            }
                                                            §§goto(addr07b6);
                                                         }
                                                         §§push(§§pop().c);
                                                         break loop32;
                                                      }
                                                      §§goto(addr07ae);
                                                   }
                                                   §§push(§§pop() * §§pop());
                                                   break loop34;
                                                }
                                                addr07ae:
                                                §§push(§§pop().y);
                                                if(!(_loc28_ && Boolean(_loc3_)))
                                                {
                                                   §§push(_loc4_.m_invMass);
                                                   §§push(_loc23_);
                                                   break loop33;
                                                }
                                                §§pop().y = §§pop();
                                                if(_loc27_)
                                                {
                                                   addr07b6:
                                                   §§push(_loc4_.m_sweep);
                                                   break;
                                                }
                                                break loop30;
                                             }
                                          }
                                          break loop31;
                                       }
                                    }
                                    §§push(§§pop().a);
                                    if(!_loc28_)
                                    {
                                       §§push(_loc4_.m_invI);
                                       if(_loc27_)
                                       {
                                          §§push(_loc10_);
                                          if(_loc27_)
                                          {
                                             §§push(_loc23_);
                                             if(_loc27_ || Boolean(this))
                                             {
                                                §§push(§§pop() * §§pop());
                                                if(_loc27_)
                                                {
                                                   break;
                                                }
                                                break loop24;
                                             }
                                             break loop25;
                                          }
                                          break;
                                       }
                                       break loop23;
                                    }
                                    break loop22;
                                 }
                                 §§push(_loc11_);
                                 if(_loc27_ || Boolean(this))
                                 {
                                    break loop25;
                                 }
                                 break;
                              }
                              §§push(§§pop() - §§pop());
                              break loop24;
                           }
                           §§push(§§pop() * §§pop());
                           break loop27;
                        }
                        §§push(_loc22_);
                        break loop26;
                     }
                     §§push(§§pop() * §§pop());
                     break;
                  }
                  §§push(§§pop() + §§pop());
                  break;
               }
               §§pop().a = §§pop();
               _loc3_.SynchronizeTransform();
            }
            _loc4_.SynchronizeTransform();
            break;
         }
         §§push(0);
         if(_loc27_)
         {
            §§push(Number(§§pop()));
         }
         var _loc24_:* = §§pop();
         var _temp_43:* = this.m_enableLimit;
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
                        §§push(_temp_43);
                        §§push(_temp_43);
                        if(_loc27_)
                        {
                           while(true)
                           {
                              while(true)
                              {
                                 if(§§pop())
                                 {
                                    if(_loc28_ && Boolean(_loc1_))
                                    {
                                       break loop44;
                                    }
                                    §§pop();
                                    if(!(_loc27_ || Boolean(_loc3_)))
                                    {
                                       break;
                                    }
                                    §§push(this.m_limitState);
                                    if(!_loc27_)
                                    {
                                       continue loop50;
                                    }
                                    §§push(§§pop() != e_inactiveLimit);
                                    if(!_loc27_)
                                    {
                                       break loop43;
                                    }
                                 }
                                 if(§§pop())
                                 {
                                    while(true)
                                    {
                                       §§push(_loc4_.m_sweep);
                                       if(!_loc28_)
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
                                                      while(true)
                                                      {
                                                         §§push(§§pop().a);
                                                         if(_loc27_)
                                                         {
                                                            loop67:
                                                            while(true)
                                                            {
                                                               loop68:
                                                               while(true)
                                                               {
                                                                  while(true)
                                                                  {
                                                                     §§push(§§pop() - _loc3_.m_sweep.a);
                                                                     if(!_loc28_)
                                                                     {
                                                                        §§push(§§pop() - this.m_referenceAngle);
                                                                        if(!_loc27_)
                                                                        {
                                                                           break;
                                                                        }
                                                                        _loc25_ = §§pop();
                                                                        §§push(0);
                                                                        if(!_loc27_)
                                                                        {
                                                                           break loop68;
                                                                        }
                                                                        _loc26_ = §§pop();
                                                                        if(_loc27_)
                                                                        {
                                                                           §§push(this.m_limitState);
                                                                           if(!_loc28_)
                                                                           {
                                                                              if(§§pop() == e_equalLimits)
                                                                              {
                                                                                 §§push(b2Math);
                                                                                 §§push(_loc25_);
                                                                                 §§push(b2Settings.b2_maxAngularCorrection);
                                                                                 if(_loc27_)
                                                                                 {
                                                                                    §§push(-§§pop());
                                                                                 }
                                                                                 §§push(Number(§§pop().b2Clamp(§§pop(),§§pop(),b2Settings.b2_maxAngularCorrection)));
                                                                                 if(!(_loc27_ || Boolean(_loc1_)))
                                                                                 {
                                                                                    break loop64;
                                                                                 }
                                                                                 _loc2_ = §§pop();
                                                                                 §§push(-this.m_motorMass);
                                                                                 §§push(_loc2_);
                                                                                 if(!_loc28_)
                                                                                 {
                                                                                    §§push(§§pop() * §§pop());
                                                                                    if(_loc27_)
                                                                                    {
                                                                                       _loc26_ = Number(§§pop());
                                                                                       if(!_loc28_)
                                                                                       {
                                                                                          addr08f6:
                                                                                          §§push(b2Math.b2Abs(_loc2_));
                                                                                          if(_loc27_ || Boolean(_loc3_))
                                                                                          {
                                                                                             _loc24_ = §§pop();
                                                                                             break loop63;
                                                                                          }
                                                                                          break loop62;
                                                                                       }
                                                                                       break loop67;
                                                                                    }
                                                                                    break loop64;
                                                                                 }
                                                                                 §§goto(addr098a);
                                                                              }
                                                                              else
                                                                              {
                                                                                 §§push(this.m_limitState);
                                                                                 if(!_loc28_)
                                                                                 {
                                                                                    continue loop50;
                                                                                 }
                                                                              }
                                                                           }
                                                                           §§goto(addr0a0a);
                                                                        }
                                                                        §§goto(addr08f6);
                                                                     }
                                                                     else
                                                                     {
                                                                        §§goto(addr0930);
                                                                     }
                                                                  }
                                                                  §§goto(addr09a8);
                                                               }
                                                               §§goto(addr09bd);
                                                            }
                                                            §§goto(addr09be);
                                                         }
                                                         §§goto(addr09fa);
                                                      }
                                                      §§goto(addr0b0e);
                                                   }
                                                   §§goto(addr0a17);
                                                }
                                                §§goto(addr0a19);
                                             }
                                             §§goto(addr0b10);
                                          }
                                          §§goto(addr0a76);
                                       }
                                       §§goto(addr0b19);
                                    }
                                    §§goto(addr0b63);
                                 }
                                 §§goto(addr0bb2);
                              }
                              §§push(this.m_limitPositionImpulse);
                              if(!(_loc27_ || Boolean(_loc2_)))
                              {
                                 break loop41;
                              }
                              §§push(_loc1_);
                              if(_loc28_ && Boolean(this))
                              {
                                 break loop50;
                              }
                              §§goto(addr0aff);
                              §§push(§§pop() - §§pop());
                           }
                           loop48:
                           while(true)
                           {
                              loop49:
                              while(true)
                              {
                                 while(true)
                                 {
                                    loop51:
                                    while(true)
                                    {
                                       if(§§pop() == e_atLowerLimit)
                                       {
                                          if(!_loc27_)
                                          {
                                             break loop49;
                                          }
                                          _loc2_ = _loc25_ - this.m_lowerAngle;
                                          §§push(b2Math);
                                          §§push(0);
                                          §§push(_loc2_);
                                          if(_loc27_ || Boolean(_loc2_))
                                          {
                                             §§push(-§§pop());
                                          }
                                          _loc24_ = Number(§§pop().b2Max(§§pop(),§§pop()));
                                          while(true)
                                          {
                                             §§push(b2Math);
                                             §§push(_loc2_);
                                             if(!_loc28_)
                                             {
                                                §§push(b2Settings.b2_angularSlop);
                                                if(!(_loc27_ || Boolean(_loc2_)))
                                                {
                                                   break;
                                                }
                                                §§push(§§pop() + §§pop());
                                             }
                                             §§push(b2Settings.b2_maxAngularCorrection);
                                             if(_loc27_)
                                             {
                                                §§push(-§§pop());
                                             }
                                             break;
                                          }
                                          §§push(Number(§§pop().b2Clamp(§§pop(),§§pop(),0)));
                                          if(_loc28_)
                                          {
                                             break loop48;
                                          }
                                          _loc2_ = §§pop();
                                          while(true)
                                          {
                                             §§push(-this.m_motorMass * _loc2_);
                                             if(!(_loc28_ && Boolean(_loc3_)))
                                             {
                                                §§push(Number(§§pop()));
                                                if(!(_loc27_ || Boolean(_loc3_)))
                                                {
                                                   break;
                                                }
                                                _loc26_ = §§pop();
                                                if(!(_loc27_ || Boolean(_loc2_)))
                                                {
                                                   break loop45;
                                                }
                                                §§push(this.m_limitPositionImpulse);
                                             }
                                             addr09bd:
                                             _loc1_ = §§pop();
                                             addr09be:
                                             while(true)
                                             {
                                                §§push(this);
                                                §§push(b2Math);
                                                §§push(this.m_limitPositionImpulse);
                                                if(!(_loc28_ && Boolean(_loc2_)))
                                                {
                                                   §§push(_loc26_);
                                                   if(_loc28_ && Boolean(_loc2_))
                                                   {
                                                      break;
                                                   }
                                                   §§push(§§pop() + §§pop());
                                                }
                                                §§push(0);
                                                break;
                                             }
                                             §§pop().m_limitPositionImpulse = §§pop().b2Max(§§pop(),§§pop());
                                             while(true)
                                             {
                                                §§push(this.m_limitPositionImpulse - _loc1_);
                                                if(_loc27_)
                                                {
                                                   addr09fa:
                                                   _loc26_ = Number(§§pop());
                                                   if(_loc27_)
                                                   {
                                                      addr0b10:
                                                      §§push(_loc3_.m_sweep);
                                                      if(!_loc28_)
                                                      {
                                                         addr0b63:
                                                         addr0b19:
                                                         §§push(_loc3_.m_sweep);
                                                         if(_loc27_)
                                                         {
                                                            §§push(§§pop().a);
                                                            if(!_loc28_)
                                                            {
                                                               loop56:
                                                               while(true)
                                                               {
                                                                  while(true)
                                                                  {
                                                                     while(true)
                                                                     {
                                                                        §§push(_loc3_.m_invI);
                                                                        if(!_loc28_)
                                                                        {
                                                                           §§push(_loc26_);
                                                                           if(_loc28_ && Boolean(_loc3_))
                                                                           {
                                                                              break;
                                                                           }
                                                                           §§push(§§pop() * §§pop());
                                                                           if(_loc28_ && Boolean(_loc2_))
                                                                           {
                                                                              break loop56;
                                                                           }
                                                                           §§push(§§pop() - §§pop());
                                                                           if(!_loc28_)
                                                                           {
                                                                              §§pop().a = §§pop();
                                                                              break loop51;
                                                                           }
                                                                           §§push(_loc4_.m_invI);
                                                                           if(_loc28_ && Boolean(_loc1_))
                                                                           {
                                                                              break loop56;
                                                                           }
                                                                        }
                                                                        §§push(_loc26_);
                                                                        break;
                                                                     }
                                                                     §§push(§§pop() * §§pop());
                                                                     break loop56;
                                                                  }
                                                               }
                                                               §§push(§§pop() + §§pop());
                                                            }
                                                            break loop57;
                                                         }
                                                         §§push(§§pop().a);
                                                         if(!(_loc27_ || Boolean(_loc2_)))
                                                         {
                                                            break loop57;
                                                         }
                                                         §§goto(addr0b73);
                                                      }
                                                      addr0b5f:
                                                      §§goto(addr0b63);
                                                      §§push(_loc4_.m_sweep);
                                                   }
                                                   else
                                                   {
                                                      addr0a17:
                                                      addr0a19:
                                                      §§push(_loc25_);
                                                      §§push(this.m_upperAngle);
                                                      if(!(_loc27_ || Boolean(_loc1_)))
                                                      {
                                                         break;
                                                      }
                                                      _loc2_ = §§pop() - §§pop();
                                                      if(!(_loc28_ && Boolean(_loc2_)))
                                                      {
                                                         _loc24_ = b2Math.b2Max(0,_loc2_);
                                                      }
                                                      while(true)
                                                      {
                                                         §§push(b2Math);
                                                         §§push(_loc2_);
                                                         if(_loc27_)
                                                         {
                                                            §§push(b2Settings.b2_angularSlop);
                                                            if(_loc28_ && Boolean(_loc3_))
                                                            {
                                                               break;
                                                            }
                                                            §§push(§§pop() - §§pop());
                                                         }
                                                         §§push(0);
                                                         break;
                                                      }
                                                      §§push(§§pop().b2Clamp(§§pop(),§§pop(),b2Settings.b2_maxAngularCorrection));
                                                      if(_loc28_)
                                                      {
                                                         break loop48;
                                                      }
                                                   }
                                                }
                                                addr0a76:
                                                _loc2_ = Number(§§pop());
                                                if(!_loc28_)
                                                {
                                                   §§push(-this.m_motorMass);
                                                   §§push(_loc2_);
                                                   if(!(_loc28_ && Boolean(_loc2_)))
                                                   {
                                                      break;
                                                   }
                                                   break loop42;
                                                }
                                                break loop47;
                                             }
                                             §§push(§§pop() * §§pop());
                                             if(_loc27_ || Boolean(this))
                                             {
                                                §§push(Number(§§pop()));
                                                if(_loc27_)
                                                {
                                                   _loc26_ = §§pop();
                                                   _loc1_ = this.m_limitPositionImpulse;
                                                   while(true)
                                                   {
                                                      §§push(this);
                                                      §§push(b2Math);
                                                      §§push(this.m_limitPositionImpulse);
                                                      if(!(_loc28_ && Boolean(_loc2_)))
                                                      {
                                                         §§push(_loc26_);
                                                         if(_loc28_)
                                                         {
                                                            break;
                                                         }
                                                         §§push(§§pop() + §§pop());
                                                      }
                                                      §§push(0);
                                                      break;
                                                   }
                                                   §§pop().m_limitPositionImpulse = §§pop().b2Min(§§pop(),§§pop());
                                                   if(_loc27_)
                                                   {
                                                      break loop47;
                                                   }
                                                   break loop49;
                                                }
                                                break;
                                             }
                                             addr0aff:
                                             §§push(Number(§§pop()));
                                             if(_loc27_ || Boolean(this))
                                             {
                                                break;
                                             }
                                             break loop41;
                                          }
                                          _loc26_ = §§pop();
                                       }
                                       else
                                       {
                                          addr0a0a:
                                          if(this.m_limitState == e_atUpperLimit)
                                          {
                                             if(!_loc27_)
                                             {
                                                break;
                                             }
                                             §§goto(addr0a17);
                                          }
                                       }
                                       §§goto(addr0b10);
                                    }
                                    §§goto(addr0b5f);
                                 }
                                 §§goto(addr0bc6);
                              }
                              _loc3_.SynchronizeTransform();
                              _loc4_.SynchronizeTransform();
                              if(!(_loc28_ && Boolean(_loc3_)))
                              {
                                 addr0bb2:
                                 §§push(_loc5_);
                                 break;
                              }
                              break loop45;
                           }
                           addr0bc6:
                           var _temp_44:* = §§pop() <= b2Settings.b2_linearSlop;
                        }
                        if(§§pop())
                        {
                           break loop44;
                        }
                        break loop43;
                     }
                     §§push(_loc24_);
                     break loop41;
                  }
                  §§pop();
                  break loop45;
               }
               return §§pop();
            }
            §§push(§§pop() <= §§pop());
            break loop43;
         }
         §§push(b2Settings.b2_angularSlop);
         break loop42;
      }
   }
}

