package Box2D.Dynamics.Joints
{
   import Box2D.Common.Math.b2Mat22;
   import Box2D.Common.Math.b2Vec2;
   import Box2D.Common.b2Settings;
   import Box2D.Dynamics.b2Body;
   import Box2D.Dynamics.b2TimeStep;
   
   public class b2GearJoint extends b2Joint
   {
      
      public var m_ground1:b2Body;
      
      public var m_ground2:b2Body;
      
      public var m_revolute1:b2RevoluteJoint;
      
      public var m_prismatic1:b2PrismaticJoint;
      
      public var m_revolute2:b2RevoluteJoint;
      
      public var m_prismatic2:b2PrismaticJoint;
      
      public var m_groundAnchor1:b2Vec2;
      
      public var m_groundAnchor2:b2Vec2;
      
      public var m_localAnchor1:b2Vec2;
      
      public var m_localAnchor2:b2Vec2;
      
      public var m_J:b2Jacobian;
      
      public var m_constant:Number;
      
      public var m_ratio:Number;
      
      public var m_mass:Number;
      
      public var m_force:Number;
      
      public function b2GearJoint(param1:b2GearJointDef)
      {
         var _temp_1:* = true;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = _temp_1;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         this.m_groundAnchor1 = new b2Vec2();
         this.m_groundAnchor2 = new b2Vec2();
         this.m_localAnchor1 = new b2Vec2();
         this.m_localAnchor2 = new b2Vec2();
         while(true)
         {
            if(_loc7_ || Boolean(this))
            {
               this.m_J = new b2Jacobian();
               if(!(_loc7_ || Boolean(this)))
               {
                  break;
               }
            }
            super(param1);
            break;
         }
         §§push(param1.joint1.m_type);
         if(!_loc6_)
         {
            §§push(int(§§pop()));
         }
         var _loc2_:* = §§pop();
         §§push(param1.joint2.m_type);
         if(!(_loc6_ && Boolean(param1)))
         {
            §§push(int(§§pop()));
         }
         var _loc3_:* = §§pop();
         loop1:
         while(true)
         {
            while(true)
            {
               loop3:
               while(true)
               {
                  if(!(_loc6_ && Boolean(this)))
                  {
                     this.m_revolute1 = null;
                     this.m_prismatic1 = null;
                     loop6:
                     while(true)
                     {
                        loop7:
                        while(true)
                        {
                           if(!_loc6_)
                           {
                              this.m_revolute2 = null;
                              if(!(_loc7_ || Boolean(param1)))
                              {
                                 break loop6;
                              }
                              this.m_prismatic2 = null;
                              this.m_ground1 = param1.joint1.m_body1;
                              m_body1 = param1.joint1.m_body2;
                              while(true)
                              {
                                 §§push(_loc2_);
                                 if(_loc7_ || Boolean(this))
                                 {
                                    if(§§pop() != b2Joint.e_revoluteJoint)
                                    {
                                       this.m_prismatic1 = param1.joint1 as b2PrismaticJoint;
                                       if(!_loc6_)
                                       {
                                          addr017d:
                                          §§push(this.m_groundAnchor1);
                                          break loop7;
                                       }
                                       break loop6;
                                    }
                                    if(_loc6_)
                                    {
                                       break loop3;
                                    }
                                    this.m_revolute1 = param1.joint1 as b2RevoluteJoint;
                                    §§push(this.m_groundAnchor1);
                                    if(!_loc7_)
                                    {
                                       break loop7;
                                    }
                                    §§pop().SetV(this.m_revolute1.m_localAnchor1);
                                    §§push(this.m_localAnchor1);
                                    if(!(_loc6_ && Boolean(_loc2_)))
                                    {
                                       §§pop().SetV(this.m_revolute1.m_localAnchor2);
                                       if(!(_loc6_ && Boolean(this)))
                                       {
                                          §§push(this.m_revolute1.GetJointAngle());
                                          if(!(_loc7_ || Boolean(param1)))
                                          {
                                             break loop1;
                                          }
                                          _loc4_ = §§pop();
                                          continue loop4;
                                       }
                                       addr018a:
                                       §§push(this.m_localAnchor1);
                                    }
                                    §§pop().SetV(this.m_prismatic1.m_localAnchor2);
                                    if(_loc6_ && Boolean(_loc2_))
                                    {
                                       break;
                                    }
                                    _loc4_ = this.m_prismatic1.GetJointTranslation();
                                    if(!(_loc6_ && Boolean(_loc3_)))
                                    {
                                       continue loop4;
                                    }
                                    §§goto(addr01ee);
                                 }
                                 else
                                 {
                                    §§goto(addr01d9);
                                 }
                              }
                              §§goto(addr026e);
                           }
                           §§goto(addr017d);
                        }
                        §§pop().SetV(this.m_prismatic1.m_localAnchor1);
                        §§goto(addr018a);
                     }
                     §§goto(addr022c);
                  }
                  §§goto(addr0167);
               }
               §§goto(addr0252);
            }
            this.m_ground2 = param1.joint2.m_body1;
            m_body2 = param1.joint2.m_body2;
            loop4:
            while(true)
            {
               while(true)
               {
                  if(_loc7_)
                  {
                     addr01d9:
                     if(_loc3_ != b2Joint.e_revoluteJoint)
                     {
                        this.m_prismatic2 = param1.joint2 as b2PrismaticJoint;
                        if(!_loc6_)
                        {
                           §§push(this.m_groundAnchor2);
                           break loop4;
                        }
                        break;
                     }
                  }
                  this.m_revolute2 = param1.joint2 as b2RevoluteJoint;
                  addr01ee:
                  §§push(this.m_groundAnchor2);
                  if(_loc7_)
                  {
                     §§pop().SetV(this.m_revolute2.m_localAnchor1);
                     §§push(this.m_localAnchor2);
                     if(_loc7_)
                     {
                        §§pop().SetV(this.m_revolute2.m_localAnchor2);
                        §§push(this.m_revolute2.GetJointAngle());
                        break loop1;
                     }
                     addr0252:
                     §§pop().SetV(this.m_prismatic2.m_localAnchor2);
                     _loc5_ = this.m_prismatic2.GetJointTranslation();
                     break;
                  }
                  break loop4;
               }
               §§goto(addr0266);
            }
            §§pop().SetV(this.m_prismatic2.m_localAnchor1);
            break loop3;
         }
         _loc5_ = §§pop();
         if(!(_loc6_ && Boolean(_loc3_)))
         {
            addr0266:
            this.m_ratio = param1.ratio;
            addr026e:
            §§push(this);
            §§push(_loc4_);
            if(!(_loc6_ && Boolean(_loc3_)))
            {
               §§push(this.m_ratio);
               if(!_loc6_)
               {
                  §§push(§§pop() * _loc5_);
               }
               §§push(§§pop() + §§pop());
            }
            §§pop().m_constant = §§pop();
            addr022c:
         }
         this.m_force = 0;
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
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            §§push(§§findproperty(b2Vec2));
            §§push(this.m_force);
            if(!_loc3_)
            {
               §§push(this.m_J.linear2.x);
               if(!_loc2_)
               {
                  break;
               }
               §§push(§§pop() * §§pop());
            }
            §§push(this.m_force);
            if(_loc2_ || Boolean(_loc3_))
            {
               break;
            }
            §§goto(addr0061);
         }
         addr0061:
         return new §§pop().b2Vec2(§§pop(),§§pop());
      }
      
      override public function GetReactionTorque() : Number
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc1_:b2Mat22 = m_body2.m_xf.R;
         while(true)
         {
            §§push(this.m_localAnchor1.x);
            if(_loc6_)
            {
               §§push(§§pop() - m_body2.m_sweep.localCenter.x);
               if(!(_loc6_ || Boolean(this)))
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
            §§push(this.m_localAnchor1.y);
            if(!_loc5_)
            {
               §§push(§§pop() - m_body2.m_sweep.localCenter.y);
               if(!(_loc6_ || Boolean(_loc2_)))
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
            while(true)
            {
               §§push(_loc1_.col1.x);
               if(_loc6_)
               {
                  §§push(_loc2_);
                  if(!(_loc6_ || Boolean(this)))
                  {
                     break;
                  }
                  §§push(§§pop() * §§pop());
                  if(_loc5_ && Boolean(this))
                  {
                     continue loop4;
                  }
               }
               §§push(_loc1_.col2.x);
               if(_loc6_)
               {
                  break;
               }
               addr009d:
               §§push(§§pop() + §§pop());
               if(!_loc5_)
               {
                  §§push(Number(§§pop()));
               }
               continue loop4;
            }
            §§goto(addr009d);
         }
         var _loc4_:* = §§pop();
         loop4:
         while(true)
         {
            while(true)
            {
               if(_loc6_)
               {
                  §§push(_loc1_.col1.y);
                  if(!(_loc6_ || Boolean(_loc1_)))
                  {
                     continue loop8;
                  }
                  §§push(§§pop() * _loc2_);
                  if(!_loc6_)
                  {
                     continue loop8;
                  }
                  §§push(_loc1_.col2.y);
                  §§push(_loc3_);
                  if(_loc5_ && Boolean(_loc2_))
                  {
                     break loop8;
                  }
                  §§push(§§pop() * §§pop());
                  if(_loc6_)
                  {
                     §§push(§§pop() + §§pop());
                     if(_loc5_ && Boolean(this))
                     {
                        break;
                     }
                     _loc3_ = §§pop();
                     if(!(_loc6_ || Boolean(this)))
                     {
                        break loop4;
                     }
                  }
                  else
                  {
                     §§goto(addr013c);
                  }
               }
               §§push(_loc4_);
               if(!_loc5_)
               {
                  §§push(Number(§§pop()));
                  if(!_loc5_)
                  {
                     _loc2_ = §§pop();
                     break loop4;
                  }
               }
               §§goto(addr01c4);
            }
            §§push(Number(§§pop()));
            if(!(_loc5_ && Boolean(this)))
            {
               var _temp_14:* = §§pop();
               §§push(_temp_14);
               §§push(_temp_14);
               break loop7;
            }
            §§goto(addr01c4);
         }
         while(true)
         {
            §§push(this.m_force);
            §§push(this.m_J.angular2);
            if(!_loc5_)
            {
               §§push(§§pop() * §§pop());
               if(_loc5_)
               {
                  break loop5;
               }
               loop7:
               while(true)
               {
                  loop8:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(_loc2_);
                        if(!_loc5_)
                        {
                           addr013c:
                           §§push(this.m_force);
                           if(!(_loc5_ && Boolean(this)))
                           {
                              §§push(this.m_J.linear2.y);
                              if(_loc5_ && Boolean(_loc1_))
                              {
                                 break;
                              }
                              §§push(§§pop() * §§pop());
                              if(!_loc6_)
                              {
                                 break loop8;
                              }
                           }
                           §§push(§§pop() * §§pop());
                           if(!(_loc6_ || Boolean(_loc1_)))
                           {
                              break loop7;
                           }
                        }
                        §§push(_loc3_);
                        if(_loc6_ || Boolean(this))
                        {
                           break loop8;
                        }
                        §§goto(addr01a5);
                     }
                     §§goto(addr01a4);
                  }
                  §§push(this.m_force);
                  if(!(_loc5_ && Boolean(_loc1_)))
                  {
                     break loop9;
                  }
                  addr01a5:
                  addr01a4:
                  §§push(§§pop() - (§§pop() - §§pop() * §§pop()));
                  break loop5;
               }
            }
            break loop7;
         }
         addr01c4:
         return §§pop();
      }
      
      public function GetRatio() : Number
      {
         return this.m_ratio;
      }
      
      override public function InitVelocityConstraints(param1:b2TimeStep) : void
      {
         var _temp_1:* = true;
         var _loc16_:Boolean = false;
         var _loc17_:Boolean = _temp_1;
         var _loc6_:* = NaN;
         var _loc7_:* = NaN;
         var _loc8_:* = NaN;
         var _loc9_:* = NaN;
         var _loc10_:b2Mat22 = null;
         var _loc11_:b2Vec2 = null;
         var _loc12_:* = NaN;
         var _loc13_:* = NaN;
         var _loc15_:* = NaN;
         var _loc2_:b2Body = this.m_ground1;
         var _loc3_:b2Body = this.m_ground2;
         var _loc4_:b2Body = m_body1;
         var _loc5_:b2Body = m_body2;
         §§push(0);
         if(!_loc16_)
         {
            §§push(Number(§§pop()));
         }
         var _loc14_:* = §§pop();
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  loop19:
                  while(true)
                  {
                     loop20:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(this.m_J);
                           if(!(_loc16_ && Boolean(_loc3_)))
                           {
                              §§pop().SetZero();
                              if(!_loc17_)
                              {
                                 break;
                              }
                              if(this.m_revolute1)
                              {
                                 §§push(this.m_J);
                                 if(!_loc17_)
                                 {
                                    break loop0;
                                 }
                              }
                              else
                              {
                                 §§push(_loc2_.m_xf);
                                 if(!(_loc16_ && Boolean(_loc2_)))
                                 {
                                    §§push(§§pop().R);
                                    if(_loc17_)
                                    {
                                       _loc10_ = §§pop();
                                       _loc11_ = this.m_prismatic1.m_localXAxis1;
                                       while(true)
                                       {
                                          loop46:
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
                                                      while(true)
                                                      {
                                                         if(!_loc16_)
                                                         {
                                                            §§push(_loc10_.col1);
                                                            if(_loc16_ && Boolean(param1))
                                                            {
                                                               break;
                                                            }
                                                            §§push(§§pop().x);
                                                            §§push(_loc11_.x);
                                                            if(!_loc17_)
                                                            {
                                                               break loop65;
                                                            }
                                                            §§push(§§pop() * §§pop());
                                                            §§push(_loc10_.col2);
                                                            if(!(_loc17_ || Boolean(param1)))
                                                            {
                                                               break loop64;
                                                            }
                                                            §§push(§§pop().x);
                                                            if(_loc16_ && Boolean(param1))
                                                            {
                                                               break loop46;
                                                            }
                                                            §§push(_loc11_.y);
                                                            if(_loc16_ && Boolean(param1))
                                                            {
                                                               break loop63;
                                                            }
                                                            §§push(§§pop() * §§pop());
                                                            if(!_loc17_)
                                                            {
                                                               break loop46;
                                                            }
                                                            _loc6_ = §§pop() + §§pop();
                                                            if(!(_loc17_ || Boolean(_loc3_)))
                                                            {
                                                               continue loop51;
                                                            }
                                                         }
                                                         §§push(_loc10_.col1);
                                                         break;
                                                      }
                                                      §§push(§§pop().y);
                                                      if(_loc17_ || Boolean(_loc2_))
                                                      {
                                                         §§push(_loc11_.x);
                                                         if(_loc17_)
                                                         {
                                                            §§push(§§pop() * §§pop());
                                                            §§push(_loc10_.col2);
                                                            break loop64;
                                                         }
                                                         break;
                                                      }
                                                      §§goto(addr0199);
                                                   }
                                                   §§goto(addr0198);
                                                }
                                                §§push(§§pop().y);
                                                if(_loc17_ || Boolean(param1))
                                                {
                                                   break loop46;
                                                }
                                                break loop65;
                                             }
                                             addr0199:
                                             _loc7_ = §§pop() + §§pop() * §§pop();
                                             addr0198:
                                             continue loop51;
                                          }
                                          §§push(_loc11_.y);
                                          break loop63;
                                       }
                                       _loc10_ = _loc4_.m_xf.R;
                                       loop47:
                                       while(true)
                                       {
                                          loop48:
                                          while(true)
                                          {
                                             loop51:
                                             while(true)
                                             {
                                                loop52:
                                                while(true)
                                                {
                                                   if(!_loc16_)
                                                   {
                                                      loop53:
                                                      while(true)
                                                      {
                                                         loop54:
                                                         while(true)
                                                         {
                                                            while(true)
                                                            {
                                                               §§push(this.m_localAnchor1);
                                                               if(!_loc16_)
                                                               {
                                                                  §§push(§§pop().x);
                                                                  if(!_loc16_)
                                                                  {
                                                                     §§push(_loc4_.m_sweep);
                                                                     if(!(_loc17_ || Boolean(_loc3_)))
                                                                     {
                                                                        break;
                                                                     }
                                                                     §§push(§§pop().localCenter);
                                                                     if(_loc16_ && Boolean(_loc2_))
                                                                     {
                                                                        break loop54;
                                                                     }
                                                                     §§push(§§pop().x);
                                                                     if(_loc16_)
                                                                     {
                                                                        break loop53;
                                                                     }
                                                                     _loc8_ = §§pop() - §§pop();
                                                                     §§push(this.m_localAnchor1);
                                                                  }
                                                                  else
                                                                  {
                                                                     §§goto(addr0230);
                                                                  }
                                                               }
                                                               §§push(§§pop().y);
                                                               §§push(_loc4_.m_sweep);
                                                               break;
                                                            }
                                                            §§push(§§pop().localCenter);
                                                            break;
                                                         }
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
                                                                        while(true)
                                                                        {
                                                                           §§push(§§pop() - §§pop().y);
                                                                           if(_loc17_ || Boolean(_loc2_))
                                                                           {
                                                                              §§push(Number(§§pop()));
                                                                              if(!_loc17_)
                                                                              {
                                                                                 break loop52;
                                                                              }
                                                                              _loc9_ = §§pop();
                                                                              if(!_loc17_)
                                                                              {
                                                                                 break;
                                                                              }
                                                                              while(true)
                                                                              {
                                                                                 §§push(_loc10_.col1);
                                                                                 if(!_loc16_)
                                                                                 {
                                                                                    §§push(§§pop().x);
                                                                                    if(!(_loc17_ || Boolean(_loc3_)))
                                                                                    {
                                                                                       break loop52;
                                                                                    }
                                                                                    §§push(§§pop() * _loc8_);
                                                                                    if(_loc16_ && Boolean(param1))
                                                                                    {
                                                                                       break loop60;
                                                                                    }
                                                                                    §§push(_loc10_.col2);
                                                                                    if(!(_loc17_ || Boolean(_loc2_)))
                                                                                    {
                                                                                       break;
                                                                                    }
                                                                                    §§push(§§pop().x);
                                                                                    §§push(_loc9_);
                                                                                    if(_loc16_ && Boolean(this))
                                                                                    {
                                                                                       break loop59;
                                                                                    }
                                                                                    §§push(§§pop() * §§pop());
                                                                                    if(!(_loc17_ || Boolean(param1)))
                                                                                    {
                                                                                       break loop58;
                                                                                    }
                                                                                    §§push(§§pop() + §§pop());
                                                                                    if(_loc16_)
                                                                                    {
                                                                                       break loop52;
                                                                                    }
                                                                                    _loc13_ = §§pop();
                                                                                    §§push(_loc10_.col1);
                                                                                 }
                                                                                 addr02b9:
                                                                                 §§push(§§pop().y * _loc8_);
                                                                                 if(!_loc16_)
                                                                                 {
                                                                                    §§push(_loc10_.col2);
                                                                                    break;
                                                                                 }
                                                                                 _loc9_ = Number(§§pop());
                                                                                 §§push(_loc13_);
                                                                                 if(!(_loc17_ || Boolean(this)))
                                                                                 {
                                                                                    break loop57;
                                                                                 }
                                                                                 §§push(Number(§§pop()));
                                                                                 if(_loc16_)
                                                                                 {
                                                                                    break loop56;
                                                                                 }
                                                                              }
                                                                              §§push(§§pop().y);
                                                                              if(_loc17_ || Boolean(param1))
                                                                              {
                                                                                 §§push(_loc9_);
                                                                                 if(!_loc17_)
                                                                                 {
                                                                                    break loop49;
                                                                                 }
                                                                                 §§push(§§pop() * §§pop());
                                                                                 if(!(_loc17_ || Boolean(this)))
                                                                                 {
                                                                                    break loop53;
                                                                                 }
                                                                              }
                                                                              §§goto(addr02b9);
                                                                           }
                                                                           var _temp_76:* = §§pop();
                                                                           §§push(_temp_76);
                                                                           §§push(_temp_76);
                                                                           break loop53;
                                                                        }
                                                                     }
                                                                     §§goto(addr02f3);
                                                                  }
                                                                  §§goto(addr037d);
                                                               }
                                                               §§goto(addr02f2);
                                                            }
                                                            §§goto(addr0391);
                                                         }
                                                         §§goto(addr02d6);
                                                      }
                                                      _loc8_ = §§pop();
                                                      addr02d6:
                                                      §§push(§§pop() * _loc7_);
                                                      §§push(_loc9_);
                                                      §§push(_loc6_);
                                                      if(_loc17_ || Boolean(this))
                                                      {
                                                         §§push(§§pop() * §§pop());
                                                         if(!_loc17_)
                                                         {
                                                            break loop51;
                                                         }
                                                         addr02f2:
                                                         addr02f3:
                                                         §§push(§§pop() - §§pop());
                                                         if(_loc16_ && Boolean(param1))
                                                         {
                                                            break loop48;
                                                         }
                                                         _loc12_ = §§pop();
                                                         §§push(this.m_J);
                                                         if(_loc16_ && Boolean(_loc3_))
                                                         {
                                                            break loop47;
                                                         }
                                                         §§push(§§pop().linear1);
                                                         §§push(_loc6_);
                                                         if(_loc17_ || Boolean(_loc3_))
                                                         {
                                                            §§push(-§§pop());
                                                         }
                                                         §§push(_loc7_);
                                                         if(_loc17_)
                                                         {
                                                            §§push(-§§pop());
                                                         }
                                                         §§pop().Set(§§pop(),§§pop());
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr0366);
                                                      }
                                                   }
                                                   §§push(this.m_J);
                                                   break loop47;
                                                }
                                                §§goto(addr0350);
                                             }
                                             §§goto(addr0354);
                                          }
                                          §§goto(addr0391);
                                       }
                                       addr0354:
                                       addr0350:
                                       §§push(_loc12_);
                                       if(!(_loc16_ && Boolean(_loc3_)))
                                       {
                                          §§push(-§§pop());
                                       }
                                       §§pop().angular1 = §§pop();
                                       loop49:
                                       while(true)
                                       {
                                          while(true)
                                          {
                                             §§push(_loc14_);
                                             §§push(_loc4_.m_invMass);
                                             §§push(_loc4_.m_invI);
                                             if(!(_loc16_ && Boolean(param1)))
                                             {
                                                addr0366:
                                                §§push(_loc12_);
                                                if(_loc16_ && Boolean(param1))
                                                {
                                                   break;
                                                }
                                                §§push(§§pop() * §§pop());
                                                if(!_loc17_)
                                                {
                                                   break loop49;
                                                }
                                             }
                                             addr037d:
                                             §§push(_loc12_);
                                             break;
                                          }
                                          §§push(§§pop() * §§pop());
                                          break;
                                       }
                                       §§push(§§pop() + (§§pop() + §§pop()));
                                       if(!(_loc16_ && Boolean(param1)))
                                       {
                                          break loop48;
                                       }
                                       addr0391:
                                       _loc14_ = §§pop();
                                       break loop20;
                                    }
                                    continue loop43;
                                 }
                                 §§goto(addr03fe);
                              }
                           }
                           §§pop().angular1 = -1;
                           if(!_loc17_)
                           {
                              break loop1;
                           }
                           while(true)
                           {
                              while(true)
                              {
                                 §§push(_loc14_);
                                 §§push(_loc4_.m_invI);
                                 if(!(_loc16_ && Boolean(_loc2_)))
                                 {
                                    while(true)
                                    {
                                       §§push(§§pop() + §§pop());
                                       if(!_loc16_)
                                       {
                                          §§push(Number(§§pop()));
                                          if(!(_loc17_ || Boolean(_loc3_)))
                                          {
                                             break;
                                          }
                                       }
                                       _loc14_ = §§pop();
                                       break loop20;
                                    }
                                    §§goto(addr076d);
                                 }
                                 §§goto(addr03e8);
                              }
                              §§goto(addr03f3);
                           }
                           §§goto(addr03ec);
                        }
                        §§goto(addr0979);
                     }
                     if(this.m_revolute2)
                     {
                        §§push(this.m_J);
                        break loop0;
                     }
                     _loc10_ = _loc3_.m_xf.R;
                     _loc11_ = this.m_prismatic2.m_localXAxis1;
                     addr03fe:
                     loop22:
                     while(true)
                     {
                        loop23:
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
                                    while(true)
                                    {
                                       if(!_loc16_)
                                       {
                                          §§push(_loc10_.col1);
                                          if(_loc16_ && Boolean(this))
                                          {
                                             break;
                                          }
                                          §§push(§§pop().x);
                                          §§push(_loc11_.x);
                                          if(!(_loc16_ && Boolean(this)))
                                          {
                                             §§push(§§pop() * §§pop());
                                             §§push(_loc10_.col2);
                                             if(!_loc17_)
                                             {
                                                break loop43;
                                             }
                                             §§push(§§pop().x);
                                             if(!(_loc16_ && Boolean(_loc2_)))
                                             {
                                                §§push(_loc11_.y);
                                                if(_loc16_ && Boolean(param1))
                                                {
                                                   break loop42;
                                                }
                                                §§push(§§pop() * §§pop());
                                                if(!(_loc17_ || Boolean(this)))
                                                {
                                                   break loop41;
                                                }
                                             }
                                          }
                                          §§push(§§pop() + §§pop());
                                          if(!(_loc17_ || Boolean(_loc2_)))
                                          {
                                             break loop23;
                                          }
                                          _loc6_ = §§pop();
                                          if(!_loc17_)
                                          {
                                             break loop22;
                                          }
                                       }
                                       §§push(_loc10_.col1);
                                       break;
                                    }
                                    §§push(§§pop().y);
                                    §§push(_loc11_.x);
                                    if(_loc17_)
                                    {
                                       §§push(§§pop() * §§pop());
                                       §§push(_loc10_.col2);
                                       break;
                                    }
                                    break loop41;
                                 }
                                 §§push(§§pop().y);
                                 if(_loc17_ || Boolean(this))
                                 {
                                    break loop41;
                                 }
                                 §§goto(addr04c5);
                              }
                              addr04c5:
                              §§push(§§pop() + §§pop() * §§pop());
                              break loop23;
                           }
                           §§push(_loc11_.y);
                           break loop42;
                        }
                        _loc7_ = §§pop();
                        break;
                     }
                     _loc10_ = _loc5_.m_xf.R;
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
                                 loop30:
                                 while(true)
                                 {
                                    if(_loc17_ || Boolean(param1))
                                    {
                                       loop31:
                                       while(true)
                                       {
                                          loop32:
                                          while(true)
                                          {
                                             loop35:
                                             while(true)
                                             {
                                                loop37:
                                                while(true)
                                                {
                                                   while(true)
                                                   {
                                                      §§push(this.m_localAnchor2);
                                                      if(_loc17_ || Boolean(param1))
                                                      {
                                                         §§push(§§pop().x);
                                                         §§push(_loc5_.m_sweep);
                                                         if(!(_loc17_ || Boolean(param1)))
                                                         {
                                                            break;
                                                         }
                                                         §§push(§§pop().localCenter);
                                                         if(!(_loc17_ || Boolean(this)))
                                                         {
                                                            break loop37;
                                                         }
                                                         §§push(§§pop().x);
                                                         if(_loc16_ && Boolean(_loc3_))
                                                         {
                                                            break loop35;
                                                         }
                                                         §§push(§§pop() - §§pop());
                                                         if(_loc16_ && Boolean(_loc3_))
                                                         {
                                                            break loop32;
                                                         }
                                                         §§push(Number(§§pop()));
                                                         if(_loc16_ && Boolean(param1))
                                                         {
                                                            break loop31;
                                                         }
                                                         _loc8_ = §§pop();
                                                         §§push(this.m_localAnchor2);
                                                      }
                                                      §§push(§§pop().y);
                                                      §§push(_loc5_.m_sweep);
                                                      break;
                                                   }
                                                   §§push(§§pop().localCenter);
                                                   break;
                                                }
                                                _loc9_ = §§pop() - §§pop().y;
                                                while(true)
                                                {
                                                   if(_loc17_ || Boolean(_loc2_))
                                                   {
                                                      §§push(_loc10_.col1);
                                                      if(_loc17_ || Boolean(_loc3_))
                                                      {
                                                         §§push(§§pop().x);
                                                         if(!_loc17_)
                                                         {
                                                            break loop32;
                                                         }
                                                         §§push(_loc8_);
                                                         if(_loc17_ || Boolean(this))
                                                         {
                                                            while(true)
                                                            {
                                                               §§push(§§pop() * §§pop());
                                                               §§push(_loc10_.col2);
                                                               if(!_loc16_)
                                                               {
                                                                  §§push(§§pop().x);
                                                                  if(!_loc17_)
                                                                  {
                                                                     break loop35;
                                                                  }
                                                                  §§push(_loc9_);
                                                                  if(_loc17_ || Boolean(this))
                                                                  {
                                                                     §§push(§§pop() * §§pop());
                                                                     if(!_loc16_)
                                                                     {
                                                                        §§push(§§pop() + §§pop());
                                                                        if(_loc17_ || Boolean(param1))
                                                                        {
                                                                           break loop32;
                                                                        }
                                                                        break loop30;
                                                                     }
                                                                     §§goto(addr0662);
                                                                  }
                                                                  §§goto(addr0672);
                                                               }
                                                               §§goto(addr0602);
                                                            }
                                                            §§goto(addr061b);
                                                         }
                                                         §§goto(addr062b);
                                                      }
                                                      §§goto(addr05dd);
                                                   }
                                                   §§goto(addr05d9);
                                                }
                                                §§goto(addr0652);
                                             }
                                             _loc9_ = §§pop() + §§pop();
                                             §§goto(addr061b);
                                          }
                                          while(true)
                                          {
                                             §§push(Number(§§pop()));
                                             if(!(_loc16_ && Boolean(_loc3_)))
                                             {
                                                _loc13_ = §§pop();
                                                addr05dd:
                                                addr05d9:
                                                §§push(_loc10_.col1.y);
                                                if(_loc17_ || Boolean(this))
                                                {
                                                   §§push(§§pop() * _loc8_);
                                                   if(_loc17_ || Boolean(this))
                                                   {
                                                      addr0602:
                                                      §§push(_loc10_.col2.y);
                                                      §§push(_loc9_);
                                                      if(!(_loc16_ && Boolean(this)))
                                                      {
                                                         §§push(§§pop() * §§pop());
                                                         break loop35;
                                                      }
                                                      break loop25;
                                                   }
                                                   break loop24;
                                                }
                                                addr061b:
                                                var _temp_35:* = Number(§§pop());
                                                §§push(_temp_35);
                                                §§push(_temp_35);
                                                if(!(_loc17_ || Boolean(_loc2_)))
                                                {
                                                   break loop27;
                                                }
                                                _loc8_ = §§pop();
                                                if(_loc16_)
                                                {
                                                   break;
                                                }
                                                §§push(_loc7_);
                                                if(!(_loc17_ || Boolean(_loc2_)))
                                                {
                                                   break loop27;
                                                }
                                                §§push(§§pop() * §§pop());
                                                if(!(_loc17_ || Boolean(param1)))
                                                {
                                                   break loop31;
                                                }
                                             }
                                             addr0652:
                                             §§push(_loc9_);
                                             if(_loc17_ || Boolean(_loc2_))
                                             {
                                                addr0662:
                                                §§push(_loc6_);
                                                if(!(_loc16_ && Boolean(_loc3_)))
                                                {
                                                   addr0672:
                                                   §§push(§§pop() - §§pop() * §§pop());
                                                   if(_loc17_)
                                                   {
                                                      break;
                                                   }
                                                   break loop31;
                                                }
                                                break loop25;
                                             }
                                             break loop26;
                                          }
                                          §§push(Number(§§pop()));
                                          if(!_loc16_)
                                          {
                                             break;
                                          }
                                          break loop24;
                                       }
                                       _loc12_ = §§pop();
                                       §§push(this.m_J);
                                       if(!_loc16_)
                                       {
                                          while(true)
                                          {
                                             §§push(§§pop().linear2);
                                             §§push(this.m_ratio);
                                             if(!(_loc16_ && Boolean(param1)))
                                             {
                                                §§push(-§§pop());
                                                if(_loc17_)
                                                {
                                                   §§push(_loc6_);
                                                   if(_loc16_)
                                                   {
                                                      break;
                                                   }
                                                   §§push(§§pop() * §§pop());
                                                }
                                             }
                                             §§push(this.m_ratio);
                                             if(_loc17_)
                                             {
                                                §§push(-§§pop());
                                                if(!_loc17_)
                                                {
                                                   break;
                                                }
                                             }
                                             §§push(§§pop() * _loc7_);
                                             break;
                                          }
                                          §§pop().Set(§§pop(),§§pop());
                                          if(_loc16_ && Boolean(this))
                                          {
                                             break loop19;
                                          }
                                          §§push(this.m_J);
                                       }
                                       while(true)
                                       {
                                          §§push(this.m_ratio);
                                          if(!_loc16_)
                                          {
                                             §§push(-§§pop());
                                             if(!_loc17_)
                                             {
                                                break;
                                             }
                                          }
                                          §§push(§§pop() * _loc12_);
                                          break;
                                       }
                                       §§pop().angular2 = §§pop();
                                       if(_loc16_ && Boolean(this))
                                       {
                                          break loop19;
                                       }
                                    }
                                    §§push(_loc14_);
                                    if(_loc17_)
                                    {
                                       §§push(this.m_ratio);
                                       break loop27;
                                    }
                                    break loop24;
                                 }
                                 §§goto(addr0756);
                              }
                              §§push(this.m_ratio);
                              if(!(_loc16_ && Boolean(this)))
                              {
                                 §§push(§§pop() * §§pop());
                                 break;
                              }
                              break loop25;
                           }
                           §§push(_loc5_.m_invMass);
                           if(!(_loc16_ && Boolean(param1)))
                           {
                              loop28:
                              while(true)
                              {
                                 while(true)
                                 {
                                    §§push(_loc5_.m_invI);
                                    if(!_loc16_)
                                    {
                                       §§push(_loc12_);
                                       if(_loc16_)
                                       {
                                          break;
                                       }
                                       §§push(§§pop() * §§pop());
                                       if(!_loc17_)
                                       {
                                          break loop28;
                                       }
                                    }
                                    §§push(_loc12_);
                                    break;
                                 }
                                 §§push(§§pop() * §§pop());
                                 break;
                              }
                              §§push(§§pop() + §§pop());
                           }
                           break;
                        }
                        §§push(§§pop() + §§pop() * §§pop());
                        if(_loc17_)
                        {
                           addr0756:
                           §§push(Number(§§pop()));
                        }
                        break;
                     }
                     _loc14_ = §§pop();
                     break;
                  }
                  §§goto(addr0759);
               }
               §§goto(addr0770);
            }
            §§goto(addr0904);
         }
         §§push(this.m_ratio);
         if(_loc17_ || Boolean(this))
         {
            §§push(-§§pop());
         }
         §§pop().angular2 = §§pop();
         loop2:
         while(true)
         {
            §§push(_loc14_);
            if(_loc17_ || Boolean(param1))
            {
               while(true)
               {
                  §§push(this.m_ratio);
                  if(!(_loc16_ && Boolean(_loc3_)))
                  {
                     §§push(this.m_ratio);
                     if(_loc17_)
                     {
                        §§push(§§pop() * §§pop());
                        if(!_loc17_)
                        {
                           break;
                        }
                        §§push(_loc5_.m_invI);
                     }
                     addr03ec:
                     §§push(§§pop() * §§pop());
                     if(!_loc17_)
                     {
                        break;
                     }
                  }
                  addr03f3:
                  _loc14_ = §§pop() + §§pop();
                  addr0759:
                  this.m_mass = 1 / _loc14_;
                  if(param1.warmStarting)
                  {
                     addr076d:
                     §§push(param1.dt);
                     §§push(this.m_force);
                     break;
                  }
                  this.m_force = 0;
                  break loop2;
               }
               addr0770:
               §§push(§§pop() * §§pop());
               if(!(_loc16_ && Boolean(param1)))
               {
                  §§push(Number(§§pop()));
               }
            }
            _loc15_ = §§pop();
            loop4:
            while(true)
            {
               loop5:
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
                           loop14:
                           while(true)
                           {
                              loop15:
                              while(true)
                              {
                                 if(_loc17_)
                                 {
                                    §§push(_loc4_.m_linearVelocity);
                                    if(_loc16_)
                                    {
                                       break;
                                    }
                                    §§push(_loc4_.m_linearVelocity);
                                    if(_loc16_)
                                    {
                                       break loop14;
                                    }
                                    §§push(§§pop().x);
                                    §§push(_loc4_.m_invMass);
                                    if(!_loc17_)
                                    {
                                       break loop13;
                                    }
                                    §§push(_loc15_);
                                    if(_loc16_ && Boolean(_loc2_))
                                    {
                                       break loop12;
                                    }
                                    §§push(§§pop() * §§pop());
                                    §§push(this.m_J);
                                    if(!(_loc17_ || Boolean(this)))
                                    {
                                       break loop7;
                                    }
                                    §§push(§§pop().linear1);
                                    if(!(_loc17_ || Boolean(_loc3_)))
                                    {
                                       break loop5;
                                    }
                                    §§push(§§pop() * §§pop().x);
                                    if(!(_loc17_ || Boolean(this)))
                                    {
                                       break loop4;
                                    }
                                    §§pop().x = §§pop() + §§pop();
                                 }
                                 while(true)
                                 {
                                    while(true)
                                    {
                                       §§push(_loc4_.m_linearVelocity);
                                       if(_loc17_)
                                       {
                                          break loop15;
                                       }
                                       §§goto(addr0904);
                                    }
                                    §§goto(addr0979);
                                 }
                                 §§goto(addr0908);
                              }
                              §§push(_loc4_.m_linearVelocity);
                              if(_loc17_ || Boolean(_loc3_))
                              {
                                 §§push(§§pop().y);
                                 §§push(_loc4_.m_invMass);
                                 if(!_loc16_)
                                 {
                                    §§push(_loc15_);
                                    break loop12;
                                 }
                                 break loop9;
                              }
                              break;
                           }
                           §§goto(addr08b4);
                        }
                        §§goto(addr08bd);
                     }
                     §§push(§§pop() * §§pop());
                     if(_loc17_ || Boolean(_loc3_))
                     {
                        §§push(this.m_J);
                        if(!_loc16_)
                        {
                           §§push(§§pop().linear1);
                           break loop5;
                        }
                        break;
                     }
                     §§goto(addr08ba);
                  }
                  §§push(§§pop().linear2);
                  if(!(_loc16_ && Boolean(_loc2_)))
                  {
                     §§push(§§pop().x);
                     if(_loc16_ && Boolean(this))
                     {
                        break loop10;
                     }
                     §§push(§§pop() * §§pop());
                     if(!_loc16_)
                     {
                        break loop4;
                     }
                     §§goto(addr091c);
                  }
                  §§goto(addr0926);
               }
               §§push(§§pop() + §§pop() * §§pop().y);
               if(!(_loc16_ && Boolean(this)))
               {
                  §§pop().y = §§pop();
                  if(!_loc16_)
                  {
                     §§push(_loc4_);
                     §§push(_loc4_.m_angularVelocity);
                     if(!_loc16_)
                     {
                        §§push(_loc4_.m_invI);
                        if(!_loc16_)
                        {
                           while(true)
                           {
                              §§push(_loc15_);
                              if(_loc17_ || Boolean(this))
                              {
                                 §§push(§§pop() * §§pop());
                                 if(_loc16_ && Boolean(param1))
                                 {
                                    break;
                                 }
                                 §§push(this.m_J.angular1);
                              }
                              §§push(§§pop() * §§pop());
                              break;
                           }
                        }
                        §§push(§§pop() + §§pop());
                     }
                     §§pop().m_angularVelocity = §§pop();
                     §§push(_loc5_.m_linearVelocity);
                     if(_loc17_ || Boolean(this))
                     {
                        §§push(_loc5_.m_linearVelocity);
                        if(_loc17_ || Boolean(_loc2_))
                        {
                           addr08ba:
                           addr08bd:
                           addr08b4:
                           while(true)
                           {
                              while(true)
                              {
                                 while(true)
                                 {
                                    §§push(§§pop().x);
                                    §§push(_loc5_.m_invMass * _loc15_);
                                    §§push(this.m_J);
                                    if(!(_loc16_ && Boolean(param1)))
                                    {
                                       break loop7;
                                    }
                                    addr0923:
                                    §§push(§§pop().linear2);
                                    break;
                                 }
                                 addr0926:
                                 §§push(§§pop().y);
                                 break;
                              }
                              §§push(§§pop() * §§pop());
                              break;
                           }
                           §§pop().y = §§pop() + §§pop();
                           §§goto(addr092c);
                        }
                        addr0908:
                        §§push(§§pop().y);
                        §§push(_loc5_.m_invMass);
                        if(!(_loc17_ || Boolean(_loc2_)))
                        {
                           break loop9;
                        }
                        addr091c:
                        §§goto(addr0923);
                        §§push(§§pop() * _loc15_);
                        §§push(this.m_J);
                     }
                     addr0904:
                     §§goto(addr0908);
                     §§push(_loc5_.m_linearVelocity);
                  }
                  §§goto(addr0979);
               }
               §§goto(addr08f8);
            }
            addr08f8:
            §§pop().x = §§pop() + §§pop();
            if(_loc17_)
            {
               break loop1;
            }
            addr092c:
            §§push(_loc5_);
            §§push(_loc5_.m_angularVelocity);
            if(_loc17_)
            {
               §§push(_loc5_.m_invI);
               if(_loc17_ || Boolean(this))
               {
                  while(true)
                  {
                     §§push(_loc15_);
                     if(_loc17_ || Boolean(_loc2_))
                     {
                        §§push(§§pop() * §§pop());
                        if(_loc16_)
                        {
                           break;
                        }
                        §§push(this.m_J.angular2);
                     }
                     §§push(§§pop() * §§pop());
                     break;
                  }
               }
               §§push(§§pop() + §§pop());
            }
            §§pop().m_angularVelocity = §§pop();
            addr0979:
            break;
         }
      }
      
      override public function SolveVelocityConstraints(param1:b2TimeStep) : void
      {
         var _temp_1:* = true;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = _temp_1;
         var _loc2_:b2Body = m_body1;
         var _loc3_:b2Body = m_body2;
         §§push(this.m_J.Compute(_loc2_.m_linearVelocity,_loc2_.m_angularVelocity,_loc3_.m_linearVelocity,_loc3_.m_angularVelocity));
         if(_loc8_)
         {
            §§push(Number(§§pop()));
         }
         var _loc4_:* = §§pop();
         §§push(param1.inv_dt);
         if(_loc8_ || Boolean(_loc2_))
         {
            while(true)
            {
               §§push(-§§pop());
               if(_loc8_ || Boolean(this))
               {
                  §§push(this.m_mass);
                  if(!_loc7_)
                  {
                     §§push(§§pop() * §§pop());
                     if(!(_loc8_ || Boolean(this)))
                     {
                        break;
                     }
                     §§push(_loc4_);
                  }
                  §§push(§§pop() * §§pop());
                  if(_loc7_)
                  {
                     break;
                  }
               }
               §§push(Number(§§pop()));
               break;
            }
         }
         var _loc5_:* = §§pop();
         if(_loc8_ || Boolean(_loc3_))
         {
            §§push(this);
            §§push(this.m_force);
            if(_loc8_ || Boolean(_loc3_))
            {
               §§push(§§pop() + _loc5_);
            }
            §§pop().m_force = §§pop();
         }
         §§push(param1.dt);
         if(!_loc7_)
         {
            §§push(§§pop() * _loc5_);
            if(_loc8_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc6_:* = §§pop();
         loop1:
         while(true)
         {
            loop2:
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
                                 while(true)
                                 {
                                    §§push(_loc2_.m_linearVelocity);
                                    if(_loc8_ || Boolean(this))
                                    {
                                       §§push(_loc2_.m_linearVelocity);
                                       if(!_loc8_)
                                       {
                                          break;
                                       }
                                       §§push(§§pop().x);
                                       §§push(_loc2_.m_invMass * _loc6_);
                                       §§push(this.m_J);
                                       if(!_loc8_)
                                       {
                                          break loop10;
                                       }
                                       while(true)
                                       {
                                          §§push(§§pop().linear1);
                                          if(!(_loc7_ && Boolean(_loc2_)))
                                          {
                                             §§push(§§pop() + §§pop() * §§pop().x);
                                             if(!(_loc8_ || Boolean(param1)))
                                             {
                                                break loop5;
                                             }
                                             §§pop().x = §§pop();
                                             §§push(_loc2_.m_linearVelocity);
                                             if(_loc7_)
                                             {
                                                break;
                                             }
                                             §§push(_loc2_.m_linearVelocity);
                                             if(!_loc8_)
                                             {
                                                break loop9;
                                             }
                                             §§push(§§pop().y);
                                             if(_loc7_ && Boolean(this))
                                             {
                                                break loop8;
                                             }
                                             §§push(_loc2_.m_invMass * _loc6_);
                                             §§push(this.m_J);
                                             if(_loc7_)
                                             {
                                                break loop7;
                                             }
                                             §§push(§§pop().linear1);
                                          }
                                          §§push(§§pop() * §§pop().y);
                                          if(!(_loc7_ && Boolean(this)))
                                          {
                                             §§push(§§pop() + §§pop());
                                             if(!(_loc7_ && Boolean(_loc3_)))
                                             {
                                                §§pop().y = §§pop();
                                                if(_loc8_ || Boolean(param1))
                                                {
                                                   §§push(_loc2_);
                                                   §§push(_loc2_.m_angularVelocity);
                                                   if(!(_loc7_ && Boolean(_loc2_)))
                                                   {
                                                      §§push(_loc2_.m_invI);
                                                      if(_loc8_)
                                                      {
                                                         while(true)
                                                         {
                                                            §§push(_loc6_);
                                                            if(_loc8_ || Boolean(this))
                                                            {
                                                               §§push(§§pop() * §§pop());
                                                               if(!_loc8_)
                                                               {
                                                                  break;
                                                               }
                                                               §§push(this.m_J.angular1);
                                                            }
                                                            §§push(§§pop() * §§pop());
                                                            break;
                                                         }
                                                      }
                                                      §§push(§§pop() + §§pop());
                                                   }
                                                   §§pop().m_angularVelocity = §§pop();
                                                   §§push(_loc3_.m_linearVelocity);
                                                   if(_loc8_)
                                                   {
                                                      break;
                                                   }
                                                   break loop1;
                                                }
                                                break loop2;
                                             }
                                             break loop5;
                                          }
                                          break loop6;
                                       }
                                    }
                                    §§push(_loc3_.m_linearVelocity);
                                    if(_loc8_)
                                    {
                                       break;
                                    }
                                    break loop9;
                                 }
                                 §§push(§§pop().x);
                                 if(_loc8_)
                                 {
                                    break loop8;
                                 }
                                 §§goto(addr0244);
                              }
                              §§goto(addr01f4);
                           }
                           §§goto(addr022b);
                        }
                        §§push(_loc3_.m_invMass);
                        if(!_loc8_)
                        {
                           break loop6;
                        }
                        §§push(§§pop() * _loc6_);
                        §§push(this.m_J);
                        if(_loc7_ && Boolean(_loc2_))
                        {
                           break;
                        }
                        addr01f4:
                        §§push(§§pop().linear2);
                        if(!_loc7_)
                        {
                           §§push(§§pop().x);
                           if(!(_loc7_ && Boolean(this)))
                           {
                              §§push(§§pop() * §§pop());
                              if(_loc8_)
                              {
                                 §§pop().x = §§pop() + §§pop();
                                 if(!(_loc7_ && Boolean(this)))
                                 {
                                    break loop2;
                                 }
                                 §§goto(addr0246);
                              }
                              §§goto(addr0230);
                           }
                           §§goto(addr0242);
                        }
                        §§goto(addr0240);
                     }
                     §§goto(addr023d);
                  }
                  §§goto(addr0243);
               }
               §§goto(addr022d);
            }
            §§push(_loc3_.m_linearVelocity);
            break;
         }
         addr022d:
         addr0243:
         addr0230:
         addr0242:
         addr022b:
         addr0244:
         §§push(_loc3_.m_linearVelocity.y);
         §§push(_loc3_.m_invMass);
         §§push(_loc6_);
         if(_loc8_)
         {
            addr023d:
            addr0240:
            §§push(§§pop() * §§pop());
            §§push(this.m_J.linear2.y);
         }
         §§pop().y = §§pop() + §§pop() * §§pop();
         addr0246:
         §§push(_loc3_);
         §§push(_loc3_.m_angularVelocity);
         if(_loc8_)
         {
            loop3:
            while(true)
            {
               while(true)
               {
                  §§push(_loc3_.m_invI);
                  if(!(_loc7_ && Boolean(param1)))
                  {
                     §§push(_loc6_);
                     if(_loc7_ && Boolean(_loc2_))
                     {
                        break;
                     }
                     §§push(§§pop() * §§pop());
                     if(_loc7_ && Boolean(param1))
                     {
                        break loop3;
                     }
                  }
                  §§push(this.m_J.angular2);
                  break;
               }
               §§push(§§pop() * §§pop());
               break;
            }
         }
         §§pop().m_angularVelocity = §§pop();
      }
      
      override public function SolvePositionConstraints() : Boolean
      {
         var _temp_1:* = true;
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = _temp_1;
         var _loc4_:* = NaN;
         var _loc5_:* = NaN;
         §§push(0);
         if(_loc9_)
         {
            §§push(Number(§§pop()));
         }
         var _loc1_:* = §§pop();
         var _loc2_:b2Body = m_body1;
         var _loc3_:b2Body = m_body2;
         loop0:
         while(true)
         {
            while(true)
            {
               §§push(this.m_revolute1);
               if(!(_loc8_ && Boolean(this)))
               {
                  if(!§§pop())
                  {
                     _loc4_ = this.m_prismatic1.GetJointTranslation();
                     break;
                  }
                  §§push(this.m_revolute1);
               }
               §§push(Number(§§pop().GetJointAngle()));
               if(_loc9_)
               {
                  _loc4_ = §§pop();
                  break;
               }
               break loop0;
            }
            §§push(this.m_revolute2);
            if(_loc9_ || Boolean(_loc2_))
            {
               if(§§pop())
               {
                  §§push(this.m_revolute2);
               }
               else
               {
                  §§push(this.m_prismatic2.GetJointTranslation());
                  if(_loc9_)
                  {
                     _loc5_ = Number(§§pop());
                     §§goto(addr00af);
                  }
                  §§goto(addr00d2);
               }
            }
            §§push(§§pop().GetJointAngle());
            if(_loc9_ || Boolean(_loc3_))
            {
               §§push(Number(§§pop()));
            }
            break;
         }
         _loc5_ = §§pop();
         if(_loc9_)
         {
         }
         addr00af:
         addr00d2:
         §§push(this.m_constant);
         §§push(_loc4_);
         if(_loc9_ || Boolean(_loc1_))
         {
            §§push(this.m_ratio);
            if(_loc9_)
            {
               §§push(§§pop() * _loc5_);
            }
            §§push(§§pop() + §§pop());
         }
         var _loc6_:Number = §§pop() - §§pop();
         while(true)
         {
            §§push(this.m_mass);
            if(!_loc8_)
            {
               §§push(-§§pop());
               if(!(_loc8_ && Boolean(_loc2_)))
               {
                  §§push(§§pop() * _loc6_);
                  if(_loc8_ && Boolean(_loc1_))
                  {
                     break;
                  }
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc7_:* = §§pop();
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
                              while(true)
                              {
                                 §§push(_loc2_.m_sweep);
                                 if(!_loc8_)
                                 {
                                    loop11:
                                    while(true)
                                    {
                                       loop12:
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
                                                         loop19:
                                                         while(true)
                                                         {
                                                            loop20:
                                                            while(true)
                                                            {
                                                               loop21:
                                                               while(true)
                                                               {
                                                                  §§push(§§pop().c);
                                                                  if(_loc9_)
                                                                  {
                                                                     §§push(_loc2_.m_sweep);
                                                                     if(_loc8_ && Boolean(this))
                                                                     {
                                                                        break loop12;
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
                                                                                 while(true)
                                                                                 {
                                                                                    §§push(§§pop().c);
                                                                                    if(_loc9_)
                                                                                    {
                                                                                       §§push(§§pop().x);
                                                                                       if(!(_loc9_ || Boolean(this)))
                                                                                       {
                                                                                          break;
                                                                                       }
                                                                                       loop27:
                                                                                       while(true)
                                                                                       {
                                                                                          loop28:
                                                                                          while(true)
                                                                                          {
                                                                                             while(true)
                                                                                             {
                                                                                                §§push(_loc2_.m_invMass);
                                                                                                if(!_loc8_)
                                                                                                {
                                                                                                   §§push(§§pop() * _loc7_);
                                                                                                   if(_loc8_ && Boolean(_loc1_))
                                                                                                   {
                                                                                                      break loop25;
                                                                                                   }
                                                                                                   §§push(this.m_J);
                                                                                                   if(_loc8_ && Boolean(this))
                                                                                                   {
                                                                                                      break loop24;
                                                                                                   }
                                                                                                   §§push(§§pop().linear1);
                                                                                                   if(!(_loc9_ || Boolean(_loc3_)))
                                                                                                   {
                                                                                                      break;
                                                                                                   }
                                                                                                   §§push(§§pop() * §§pop().x);
                                                                                                   if(!_loc9_)
                                                                                                   {
                                                                                                      break loop11;
                                                                                                   }
                                                                                                   §§pop().x = §§pop() + §§pop();
                                                                                                   if(!(_loc9_ || Boolean(_loc1_)))
                                                                                                   {
                                                                                                      break loop28;
                                                                                                   }
                                                                                                   §§push(_loc2_.m_sweep);
                                                                                                   if(!(_loc9_ || Boolean(_loc1_)))
                                                                                                   {
                                                                                                      break loop27;
                                                                                                   }
                                                                                                   §§push(§§pop().c);
                                                                                                   if(_loc8_ && Boolean(this))
                                                                                                   {
                                                                                                      break loop22;
                                                                                                   }
                                                                                                   §§push(_loc2_.m_sweep);
                                                                                                   if(!_loc9_)
                                                                                                   {
                                                                                                      break loop12;
                                                                                                   }
                                                                                                   §§push(§§pop().c);
                                                                                                   if(_loc8_)
                                                                                                   {
                                                                                                      break loop16;
                                                                                                   }
                                                                                                   §§push(§§pop().y);
                                                                                                   §§push(_loc2_.m_invMass);
                                                                                                }
                                                                                                §§push(§§pop() * _loc7_);
                                                                                                if(_loc9_ || Boolean(_loc3_))
                                                                                                {
                                                                                                   §§push(this.m_J);
                                                                                                   if(_loc9_ || Boolean(this))
                                                                                                   {
                                                                                                      §§push(§§pop().linear1);
                                                                                                      break;
                                                                                                   }
                                                                                                   break loop24;
                                                                                                }
                                                                                                break loop15;
                                                                                             }
                                                                                             §§push(§§pop() + §§pop() * §§pop().y);
                                                                                             if(_loc9_ || Boolean(this))
                                                                                             {
                                                                                                §§pop().y = §§pop();
                                                                                                break;
                                                                                             }
                                                                                             break loop14;
                                                                                          }
                                                                                          §§push(_loc2_.m_sweep);
                                                                                          if(_loc9_)
                                                                                          {
                                                                                             break;
                                                                                          }
                                                                                          §§goto(addr029d);
                                                                                       }
                                                                                       §§push(_loc2_.m_sweep);
                                                                                       if(_loc8_ && Boolean(_loc3_))
                                                                                       {
                                                                                          break loop9;
                                                                                       }
                                                                                       §§push(§§pop().a);
                                                                                       if(!(_loc9_ || Boolean(this)))
                                                                                       {
                                                                                          break loop8;
                                                                                       }
                                                                                       §§push(_loc2_.m_invI);
                                                                                       if(_loc8_)
                                                                                       {
                                                                                          break loop5;
                                                                                       }
                                                                                       §§push(_loc7_);
                                                                                       if(!(_loc8_ && Boolean(_loc1_)))
                                                                                       {
                                                                                          §§push(§§pop() * §§pop());
                                                                                          if(_loc8_)
                                                                                          {
                                                                                             break loop5;
                                                                                          }
                                                                                          §§push(this.m_J);
                                                                                          if(!_loc9_)
                                                                                          {
                                                                                             break loop7;
                                                                                          }
                                                                                          §§push(§§pop().angular1);
                                                                                          if(_loc8_)
                                                                                          {
                                                                                             break loop6;
                                                                                          }
                                                                                       }
                                                                                       §§push(§§pop() * §§pop());
                                                                                       if(!_loc9_)
                                                                                       {
                                                                                          break loop5;
                                                                                       }
                                                                                       §§push(§§pop() + §§pop());
                                                                                       if(_loc8_ && Boolean(_loc1_))
                                                                                       {
                                                                                          break loop4;
                                                                                       }
                                                                                       §§pop().a = §§pop();
                                                                                       if(!(_loc9_ || Boolean(this)))
                                                                                       {
                                                                                          break loop3;
                                                                                       }
                                                                                       §§push(_loc3_.m_sweep);
                                                                                       if(_loc8_)
                                                                                       {
                                                                                          break loop23;
                                                                                       }
                                                                                       addr029d:
                                                                                       §§push(§§pop().c);
                                                                                       if(!(_loc9_ || Boolean(_loc2_)))
                                                                                       {
                                                                                          break loop22;
                                                                                       }
                                                                                       §§push(_loc3_.m_sweep);
                                                                                       if(!(_loc9_ || Boolean(_loc2_)))
                                                                                       {
                                                                                          break loop12;
                                                                                       }
                                                                                       §§push(§§pop().c);
                                                                                       if(!(_loc9_ || Boolean(_loc1_)))
                                                                                       {
                                                                                          break loop16;
                                                                                       }
                                                                                    }
                                                                                    §§push(§§pop().x);
                                                                                    §§push(_loc3_.m_invMass);
                                                                                    §§push(_loc7_);
                                                                                    if(_loc9_)
                                                                                    {
                                                                                       §§push(§§pop() * §§pop());
                                                                                       break loop25;
                                                                                    }
                                                                                    break loop21;
                                                                                 }
                                                                                 §§goto(addr0301);
                                                                              }
                                                                              §§push(this.m_J);
                                                                              if(!(_loc8_ && Boolean(_loc1_)))
                                                                              {
                                                                                 break;
                                                                              }
                                                                              break loop20;
                                                                           }
                                                                           §§push(§§pop().linear2);
                                                                           if(_loc9_)
                                                                           {
                                                                              §§push(§§pop() * §§pop().x);
                                                                              if(_loc9_)
                                                                              {
                                                                                 addr0301:
                                                                                 §§pop().x = §§pop() + §§pop();
                                                                                 §§push(_loc3_.m_sweep);
                                                                                 if(!_loc8_)
                                                                                 {
                                                                                    break;
                                                                                 }
                                                                                 break loop17;
                                                                              }
                                                                              break loop18;
                                                                           }
                                                                           break loop19;
                                                                        }
                                                                        §§push(§§pop().c);
                                                                        break;
                                                                     }
                                                                  }
                                                                  break loop22;
                                                               }
                                                               §§goto(addr034e);
                                                            }
                                                            §§goto(addr0349);
                                                         }
                                                         §§goto(addr034c);
                                                      }
                                                      §§goto(addr034f);
                                                   }
                                                }
                                                §§goto(addr0313);
                                             }
                                             §§goto(addr0345);
                                          }
                                          §§push(_loc3_.m_invMass);
                                          break loop11;
                                       }
                                       addr0313:
                                       §§push(§§pop().c.y);
                                       if(_loc9_ || Boolean(this))
                                       {
                                          break loop14;
                                       }
                                       §§goto(addr0350);
                                    }
                                    while(true)
                                    {
                                       §§push(_loc7_);
                                       if(_loc9_ || Boolean(_loc1_))
                                       {
                                          §§push(§§pop() * §§pop());
                                          if(!(_loc9_ || Boolean(_loc2_)))
                                          {
                                             break;
                                          }
                                          §§push(this.m_J.linear2.y);
                                       }
                                       addr034e:
                                       §§push(§§pop() * §§pop());
                                       break;
                                    }
                                    addr0350:
                                    §§pop().y = §§pop() + §§pop();
                                    addr034f:
                                    if(_loc8_)
                                    {
                                       break;
                                    }
                                    §§push(_loc3_.m_sweep);
                                 }
                                 break loop17;
                              }
                              §§goto(addr03a2);
                           }
                           §§push(§§pop().a);
                           if(!_loc8_)
                           {
                              break;
                           }
                           break loop4;
                        }
                        §§push(_loc3_.m_invI);
                        if(!_loc8_)
                        {
                           §§push(_loc7_);
                           if(!_loc8_)
                           {
                              break loop6;
                           }
                           §§goto(addr038d);
                        }
                        §§goto(addr0386);
                     }
                     addr038d:
                     §§push(§§pop() * §§pop().angular2);
                     break loop5;
                  }
                  §§push(§§pop() * §§pop());
                  if(_loc9_ || Boolean(_loc2_))
                  {
                     addr0386:
                     §§push(this.m_J);
                     break loop7;
                  }
                  break;
               }
               §§push(§§pop() + §§pop());
               break;
            }
            §§pop().a = §§pop();
            break;
         }
         _loc2_.SynchronizeTransform();
         addr03a2:
         _loc3_.SynchronizeTransform();
         return _loc1_ < b2Settings.b2_linearSlop;
      }
   }
}

