package Box2D.Dynamics
{
   import Box2D.Collision.*;
   import Box2D.Common.*;
   import Box2D.Common.Math.*;
   import Box2D.Dynamics.Contacts.*;
   import Box2D.Dynamics.Joints.*;
   
   public class b2Island
   {
      
      private static var s_reportCR:b2ContactResult;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      if(_loc2_)
      {
         s_reportCR = new b2ContactResult();
      }
      
      public var m_allocator:*;
      
      public var m_listener:b2ContactListener;
      
      public var m_bodies:Array;
      
      public var m_contacts:Array;
      
      public var m_joints:Array;
      
      public var m_bodyCount:int;
      
      public var m_jointCount:int;
      
      public var m_contactCount:int;
      
      public var m_bodyCapacity:int;
      
      public var m_contactCapacity:int;
      
      public var m_jointCapacity:int;
      
      public var m_positionIterationCount:int;
      
      public function b2Island(param1:int, param2:int, param3:int, param4:*, param5:b2ContactListener)
      {
         var _temp_1:* = true;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = _temp_1;
         var _loc6_:* = 0;
         while(true)
         {
            if(!_loc7_)
            {
               super();
               this.m_bodyCapacity = param1;
               while(true)
               {
                  if(!(_loc7_ && Boolean(param3)))
                  {
                     this.m_contactCapacity = param2;
                     if(_loc8_ || Boolean(param3))
                     {
                        this.m_jointCapacity = param3;
                        if(_loc7_ && Boolean(param1))
                        {
                           break;
                        }
                     }
                  }
                  this.m_bodyCount = 0;
                  this.m_contactCount = 0;
                  this.m_jointCount = 0;
                  break;
               }
               this.m_allocator = param4;
               this.m_listener = param5;
               if(!_loc8_)
               {
                  break;
               }
            }
            this.m_bodies = new Array(param1);
            break;
         }
         _loc6_ = 0;
         loop0:
         while(true)
         {
            §§push(_loc6_);
            if(_loc8_)
            {
               §§push(param1);
               if(_loc7_)
               {
                  break;
               }
               loop8:
               while(true)
               {
                  if(§§pop() >= §§pop())
                  {
                     this.m_contacts = new Array(param2);
                     §§push(0);
                     if(!_loc7_)
                     {
                        _loc6_ = §§pop();
                        while(true)
                        {
                           §§push(_loc6_);
                           if(_loc8_ || Boolean(param2))
                           {
                              §§push(param2);
                              if(_loc8_)
                              {
                                 break loop0;
                              }
                              addr0196:
                              if(§§pop() >= §§pop())
                              {
                                 break loop8;
                              }
                              addr0172:
                              addr0175:
                              addr0174:
                              addr0172:
                              this.m_joints[_loc6_] = null;
                              if(!_loc7_)
                              {
                                 _loc6_++;
                                 if(!_loc7_)
                                 {
                                    while(true)
                                    {
                                       addr0195:
                                       §§goto(addr0196);
                                    }
                                    addr0167:
                                    _loc6_ = §§pop();
                                    addr0193:
                                    §§goto(addr0193);
                                 }
                                 §§goto(addr01a6);
                              }
                              break loop6;
                           }
                           §§goto(addr0195);
                           _loc6_++;
                        }
                        continue loop6;
                        addr012c:
                     }
                     else
                     {
                        §§goto(addr0167);
                     }
                     §§goto(addr0193);
                  }
                  else
                  {
                     while(true)
                     {
                        §§push(this.m_bodies);
                        if(_loc8_)
                        {
                           §§push(_loc6_);
                           if(_loc8_)
                           {
                              while(true)
                              {
                                 while(true)
                                 {
                                    §§push(null);
                                    if(!_loc7_)
                                    {
                                       §§pop()[§§pop()] = §§pop();
                                       _loc6_++;
                                       if(!_loc7_)
                                       {
                                          continue loop0;
                                       }
                                       addr012a:
                                       _loc6_++;
                                       §§goto(addr012c);
                                    }
                                    addr0119:
                                    §§pop()[§§pop()] = §§pop();
                                    if(!(_loc8_ || Boolean(param2)))
                                    {
                                       break loop6;
                                    }
                                    §§goto(addr012a);
                                 }
                              }
                              §§goto(addr0175);
                           }
                           §§goto(addr0174);
                        }
                        addr00fa:
                        §§push(_loc6_);
                        if(_loc8_ || Boolean(param1))
                        {
                           §§push(null);
                           if(!(_loc8_ || Boolean(param3)))
                           {
                              break loop10;
                           }
                           §§goto(addr0119);
                        }
                     }
                     §§goto(addr0172);
                  }
               }
               if(_loc8_)
               {
                  break loop6;
               }
               addr01a6:
               return;
            }
            §§goto(addr0195);
         }
         if(§§pop() >= §§pop())
         {
            continue loop6;
         }
         while(true)
         {
            §§push(this.m_contacts);
            if(_loc8_)
            {
               §§goto(addr00fa);
            }
            §§goto(addr0172);
         }
         §§goto(addr019a);
      }
      
      public function Clear() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!_loc2_)
         {
            this.m_bodyCount = 0;
            if(_loc1_)
            {
               this.m_contactCount = 0;
               if(!_loc2_)
               {
                  this.m_jointCount = 0;
               }
            }
         }
      }
      
      public function Solve(param1:b2TimeStep, param2:b2Vec2, param3:Boolean, param4:Boolean) : void
      {
         var _temp_1:* = true;
         var _loc18_:Boolean = false;
         var _loc19_:Boolean = _temp_1;
         var _loc5_:* = 0;
         var _loc6_:b2Body = null;
         var _loc7_:b2Joint = null;
         var _loc9_:int = 0;
         var _loc10_:Boolean = false;
         var _loc11_:* = false;
         var _loc12_:* = false;
         var _loc13_:* = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:* = NaN;
         if(_loc19_)
         {
            _loc5_ = 0;
         }
         loop0:
         while(_loc5_ < this.m_bodyCount)
         {
            _loc6_ = this.m_bodies[_loc5_];
            if(!_loc6_.IsStatic())
            {
               loop10:
               while(true)
               {
                  while(true)
                  {
                     while(true)
                     {
                        loop15:
                        while(true)
                        {
                           loop17:
                           while(true)
                           {
                              loop18:
                              while(true)
                              {
                                 §§push(_loc6_.m_linearVelocity);
                                 if(_loc19_)
                                 {
                                    §§push(_loc6_.m_linearVelocity);
                                    if(!_loc18_)
                                    {
                                       §§push(§§pop().x);
                                       if(!(_loc18_ && Boolean(param1)))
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
                                                         while(true)
                                                         {
                                                            §§push(param1.dt);
                                                            if(_loc19_)
                                                            {
                                                               §§push(param2.x);
                                                               if(!_loc18_)
                                                               {
                                                                  §§push(_loc6_.m_invMass);
                                                                  if(!(_loc19_ || Boolean(this)))
                                                                  {
                                                                     break loop22;
                                                                  }
                                                                  §§push(_loc6_.m_force);
                                                                  if(_loc18_)
                                                                  {
                                                                     break;
                                                                  }
                                                                  §§push(§§pop().x);
                                                                  if(!(_loc19_ || Boolean(param2)))
                                                                  {
                                                                     break loop23;
                                                                  }
                                                                  §§push(§§pop() * §§pop());
                                                                  if(_loc18_)
                                                                  {
                                                                     break loop22;
                                                                  }
                                                                  §§push(§§pop() + §§pop());
                                                                  if(_loc18_ && Boolean(param1))
                                                                  {
                                                                     break loop21;
                                                                  }
                                                               }
                                                               §§push(§§pop() * §§pop());
                                                               if(_loc19_)
                                                               {
                                                                  §§push(§§pop() + §§pop());
                                                                  if(!(_loc19_ || Boolean(param1)))
                                                                  {
                                                                     break loop17;
                                                                  }
                                                                  §§pop().x = §§pop();
                                                                  §§push(_loc6_.m_linearVelocity);
                                                                  §§push(_loc6_.m_linearVelocity);
                                                                  if(!_loc19_)
                                                                  {
                                                                     break loop15;
                                                                  }
                                                                  §§push(§§pop().y);
                                                                  if(!_loc19_)
                                                                  {
                                                                     break loop20;
                                                                  }
                                                                  §§push(param1.dt);
                                                                  if(_loc18_)
                                                                  {
                                                                     break loop19;
                                                                  }
                                                               }
                                                            }
                                                            §§push(param2.y);
                                                            if(_loc19_)
                                                            {
                                                               break loop21;
                                                            }
                                                            §§goto(addr012c);
                                                         }
                                                         §§goto(addr0128);
                                                      }
                                                      §§goto(addr012a);
                                                   }
                                                   addr012c:
                                                   §§push(§§pop() * (§§pop() + §§pop()));
                                                   if(_loc19_)
                                                   {
                                                      break loop19;
                                                   }
                                                   break loop18;
                                                }
                                                §§push(_loc6_.m_invMass);
                                                if(!_loc18_)
                                                {
                                                   addr012a:
                                                   addr0128:
                                                   §§push(§§pop() * _loc6_.m_force.y);
                                                }
                                                break loop22;
                                             }
                                          }
                                          §§push(§§pop() + §§pop());
                                       }
                                       break loop20;
                                    }
                                    break loop15;
                                 }
                                 §§push(_loc6_.m_linearVelocity);
                                 if(!_loc18_)
                                 {
                                    §§push(§§pop().x);
                                    break loop17;
                                 }
                                 break loop15;
                              }
                              §§goto(addr025f);
                           }
                           §§push(b2Settings.b2_maxLinearVelocity);
                           if(!_loc18_)
                           {
                              §§pop().x = §§pop() * §§pop();
                              §§push(_loc6_.m_linearVelocity);
                              break loop10;
                           }
                           break loop18;
                        }
                        §§goto(addr0258);
                     }
                     while(true)
                     {
                        §§push(§§pop() * §§pop());
                        if(_loc19_)
                        {
                           §§push(b2Settings.b2_maxAngularVelocitySquared);
                           if(_loc18_)
                           {
                              break;
                           }
                           §§goto(addr0290);
                        }
                        §§goto(addr0298);
                     }
                     §§goto(addr029a);
                  }
                  loop13:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(_loc6_.m_angularVelocity);
                        if(!(_loc18_ && Boolean(this)))
                        {
                           §§push(_loc6_.m_angularVelocity);
                           if(_loc19_)
                           {
                              break loop12;
                           }
                           addr0290:
                           if(§§pop() <= §§pop())
                           {
                              break loop13;
                           }
                           §§push(_loc6_.m_angularVelocity);
                        }
                        addr0298:
                        §§push(0);
                        break;
                     }
                     addr029a:
                     if(§§pop() < §§pop())
                     {
                        if(_loc19_)
                        {
                           §§push(_loc6_);
                           §§push(b2Settings.b2_maxAngularVelocity);
                           if(!_loc18_)
                           {
                              §§push(-§§pop());
                           }
                           §§pop().m_angularVelocity = §§pop();
                           if(_loc18_ && Boolean(param2))
                           {
                              break;
                           }
                        }
                        break;
                     }
                     _loc6_.m_angularVelocity = b2Settings.b2_maxAngularVelocity;
                     if(!(_loc18_ && Boolean(this)))
                     {
                        break;
                     }
                     continue loop0;
                  }
               }
               addr025f:
               §§pop().y = _loc6_.m_linearVelocity.y * b2Settings.b2_maxLinearVelocity;
               addr0258:
               break loop11;
            }
            break loop13;
         }
         var _loc8_:b2ContactSolver = new b2ContactSolver(param1,this.m_contacts,this.m_contactCount,this.m_allocator);
         _loc8_.InitVelocityConstraints(param1);
         while(true)
         {
            loop26:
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
                                 if(_loc19_ || Boolean(this))
                                 {
                                    _loc5_ = 0;
                                    loop1:
                                    while(true)
                                    {
                                       §§push(_loc5_);
                                       if(_loc18_ && Boolean(param2))
                                       {
                                          break;
                                       }
                                       if(§§pop() >= this.m_jointCount)
                                       {
                                          §§push(0);
                                          break;
                                       }
                                       while(true)
                                       {
                                          loop48:
                                          while(true)
                                          {
                                             §§push(this.m_joints);
                                             if(_loc18_ && Boolean(param2))
                                             {
                                                addr0412:
                                                §§push(_loc5_);
                                                if(_loc19_)
                                                {
                                                   _loc6_ = §§pop()[§§pop()];
                                                   if(_loc6_.IsStatic())
                                                   {
                                                      addr0580:
                                                      _loc5_++;
                                                      while(true)
                                                      {
                                                         §§push(_loc5_);
                                                         if(!_loc19_)
                                                         {
                                                            break loop48;
                                                         }
                                                         if(§§pop() >= this.m_bodyCount)
                                                         {
                                                            break;
                                                         }
                                                         §§goto(addr0412);
                                                         §§push(this.m_bodies);
                                                      }
                                                      §§goto(addr0592);
                                                      addr0582:
                                                   }
                                                   §§push(_loc6_.m_sweep);
                                                   if(_loc19_ || param3)
                                                   {
                                                      §§pop().c0.SetV(_loc6_.m_sweep.c);
                                                      while(true)
                                                      {
                                                         while(true)
                                                         {
                                                            §§push(_loc6_.m_sweep);
                                                            if(!_loc18_)
                                                            {
                                                               §§push(_loc6_.m_sweep);
                                                               if(!(_loc18_ && param3))
                                                               {
                                                                  §§push(§§pop().a);
                                                                  if(_loc19_ || Boolean(param1))
                                                                  {
                                                                     §§pop().a0 = §§pop();
                                                                     §§push(_loc6_.m_sweep);
                                                                     if(!_loc18_)
                                                                     {
                                                                        addr0485:
                                                                        §§push(§§pop().c);
                                                                        if(_loc19_)
                                                                        {
                                                                           §§push(_loc6_.m_sweep);
                                                                           if(_loc19_)
                                                                           {
                                                                              §§push(§§pop().c);
                                                                              if(!_loc18_)
                                                                              {
                                                                                 §§push(§§pop().x);
                                                                                 if(_loc19_ || Boolean(param2))
                                                                                 {
                                                                                    §§push(param1.dt);
                                                                                    if(_loc19_ || Boolean(param1))
                                                                                    {
                                                                                       §§push(_loc6_.m_linearVelocity);
                                                                                       if(_loc19_ || Boolean(this))
                                                                                       {
                                                                                          §§push(§§pop().x);
                                                                                          if(!(_loc18_ && Boolean(param2)))
                                                                                          {
                                                                                             §§push(§§pop() * §§pop());
                                                                                             if(_loc19_ || param3)
                                                                                             {
                                                                                                §§push(§§pop() + §§pop());
                                                                                                if(_loc19_ || Boolean(this))
                                                                                                {
                                                                                                   §§pop().x = §§pop();
                                                                                                   addr056c:
                                                                                                   addr054d:
                                                                                                   §§push(_loc6_.m_sweep);
                                                                                                   if(_loc19_)
                                                                                                   {
                                                                                                      addr0543:
                                                                                                      addr0522:
                                                                                                      addr0520:
                                                                                                      addr051c:
                                                                                                      addr051a:
                                                                                                      §§push(§§pop().c);
                                                                                                      §§push(_loc6_.m_sweep.c.y);
                                                                                                      if(!_loc18_)
                                                                                                      {
                                                                                                         addr052a:
                                                                                                         §§push(param1.dt);
                                                                                                         if(!(_loc18_ && param3))
                                                                                                         {
                                                                                                            addr053b:
                                                                                                            addr0541:
                                                                                                            addr053f:
                                                                                                            §§push(§§pop() * _loc6_.m_linearVelocity.y);
                                                                                                         }
                                                                                                         §§push(§§pop() + §§pop());
                                                                                                      }
                                                                                                      §§pop().y = §§pop();
                                                                                                      §§push(_loc6_.m_sweep);
                                                                                                   }
                                                                                                   §§push(_loc6_.m_sweep.a);
                                                                                                   if(_loc19_)
                                                                                                   {
                                                                                                      §§push(param1.dt);
                                                                                                      if(!(_loc18_ && Boolean(param2)))
                                                                                                      {
                                                                                                         §§push(§§pop() * _loc6_.m_angularVelocity);
                                                                                                      }
                                                                                                      §§push(§§pop() + §§pop());
                                                                                                   }
                                                                                                   §§pop().a = §§pop();
                                                                                                   if(_loc19_)
                                                                                                   {
                                                                                                      _loc6_.SynchronizeTransform();
                                                                                                      if(!_loc18_)
                                                                                                      {
                                                                                                         §§goto(addr0580);
                                                                                                      }
                                                                                                   }
                                                                                                   §§goto(addr0582);
                                                                                                }
                                                                                                §§goto(addr0543);
                                                                                             }
                                                                                             §§goto(addr053b);
                                                                                          }
                                                                                          §§goto(addr0541);
                                                                                       }
                                                                                       §§goto(addr053f);
                                                                                    }
                                                                                    §§goto(addr053b);
                                                                                 }
                                                                                 §§goto(addr052a);
                                                                              }
                                                                              §§goto(addr0522);
                                                                           }
                                                                           §§goto(addr0520);
                                                                        }
                                                                        §§goto(addr051c);
                                                                     }
                                                                     §§goto(addr051a);
                                                                  }
                                                                  §§goto(addr056c);
                                                               }
                                                               §§goto(addr054d);
                                                            }
                                                            §§goto(addr051a);
                                                         }
                                                         §§goto(addr0592);
                                                      }
                                                      §§goto(addr05a6);
                                                   }
                                                   §§goto(addr0485);
                                                }
                                                break loop51;
                                             }
                                             §§push(_loc5_);
                                             if(_loc18_)
                                             {
                                                _loc7_ = §§pop()[§§pop()];
                                                §§push(_loc7_.SolvePositionConstraints());
                                                if(_loc19_)
                                                {
                                                   addr064c:
                                                   _loc12_ = §§pop();
                                                   while(true)
                                                   {
                                                      while(true)
                                                      {
                                                         if(!(_loc18_ && Boolean(param1)))
                                                         {
                                                            §§push(_loc11_);
                                                            if(!(_loc18_ && Boolean(param1)))
                                                            {
                                                               var _temp_53:* = Boolean(§§pop());
                                                               §§push(_temp_53);
                                                               if(_temp_53)
                                                               {
                                                                  if(_loc19_)
                                                                  {
                                                                     §§pop();
                                                                     if(_loc19_)
                                                                     {
                                                                        addr0681:
                                                                        §§push(Boolean(_loc12_));
                                                                        if(_loc19_)
                                                                        {
                                                                           addr0688:
                                                                           §§push(Boolean(§§pop()));
                                                                        }
                                                                        _loc11_ = §§pop();
                                                                        if(_loc19_)
                                                                        {
                                                                           addr0691:
                                                                           _loc5_++;
                                                                        }
                                                                        §§goto(addr0693);
                                                                     }
                                                                     §§goto(addr0691);
                                                                  }
                                                                  §§goto(addr0681);
                                                               }
                                                               §§goto(addr0688);
                                                            }
                                                            §§goto(addr0681);
                                                         }
                                                         §§goto(addr0691);
                                                      }
                                                      §§goto(addr064c);
                                                   }
                                                   §§goto(addr0957);
                                                }
                                                §§goto(addr0681);
                                             }
                                             else
                                             {
                                                addr0639:
                                             }
                                             _loc7_ = §§pop()[§§pop()];
                                             _loc7_.InitVelocityConstraints(param1);
                                             if(!(_loc18_ && Boolean(this)))
                                             {
                                                _loc5_++;
                                             }
                                             continue loop1;
                                          }
                                          addr0695:
                                          §§push(this.m_jointCount);
                                          if(!(_loc19_ || Boolean(this)))
                                          {
                                             break loop46;
                                          }
                                          if(§§pop() >= §§pop())
                                          {
                                             addr06ab:
                                             §§goto(addr06ad);
                                             §§push(_loc10_);
                                          }
                                          §§push(this.m_joints);
                                          if(_loc18_ && Boolean(param2))
                                          {
                                             break loop49;
                                          }
                                          §§goto(addr0639);
                                          §§push(_loc5_);
                                       }
                                       addr05c4:
                                       if(_loc18_)
                                       {
                                          break loop44;
                                       }
                                       this.m_positionIterationCount = 0;
                                       if(!_loc19_)
                                       {
                                          break loop44;
                                       }
                                       while(true)
                                       {
                                          §§push(this.m_positionIterationCount);
                                          if(!(_loc19_ || Boolean(param2)))
                                          {
                                             break loop43;
                                          }
                                          if(§§pop() >= param1.maxIterations)
                                          {
                                             break loop42;
                                          }
                                          _loc10_ = _loc8_.SolvePositionConstraints(b2Settings.b2_contactBaumgarte);
                                          if(!(_loc19_ || Boolean(this)))
                                          {
                                             break loop41;
                                          }
                                          §§push(true);
                                          if(!(_loc18_ && param3))
                                          {
                                             _loc11_ = §§pop();
                                             if(!_loc18_)
                                             {
                                                §§push(0);
                                                if(_loc19_ || Boolean(param2))
                                                {
                                                   _loc5_ = §§pop();
                                                   while(true)
                                                   {
                                                      §§push(_loc5_);
                                                      break loop48;
                                                   }
                                                   break loop44;
                                                   addr0693:
                                                }
                                                break loop48;
                                             }
                                             break loop44;
                                          }
                                          §§push(Boolean(§§pop()));
                                          if(_loc18_ && Boolean(this))
                                          {
                                             break loop26;
                                          }
                                          var _temp_43:* = §§pop();
                                          §§push(_temp_43);
                                          if(_temp_43)
                                          {
                                             if(_loc19_ || param3)
                                             {
                                                §§pop();
                                                if(_loc18_)
                                                {
                                                   continue loop27;
                                                }
                                                §§push(_loc11_);
                                             }
                                             §§push(Boolean(§§pop()));
                                          }
                                          if(§§pop())
                                          {
                                             break loop44;
                                          }
                                          var _loc16_:b2Island = this;
                                          §§push(_loc16_.m_positionIterationCount);
                                          if(!_loc18_)
                                          {
                                             §§push(§§pop() + 1);
                                          }
                                          var _loc17_:* = §§pop();
                                          if(!(_loc18_ && Boolean(param1)))
                                          {
                                             _loc16_.m_positionIterationCount = _loc17_;
                                          }
                                       }
                                       addr0592:
                                       if(!param3)
                                       {
                                          break loop42;
                                       }
                                       _loc5_ = 0;
                                       while(true)
                                       {
                                          if(_loc5_ < this.m_jointCount)
                                          {
                                             addr05a6:
                                             _loc7_ = this.m_joints[_loc5_];
                                             _loc7_.InitPositionConstraints();
                                             if(_loc19_)
                                             {
                                                _loc5_++;
                                             }
                                             continue;
                                          }
                                          §§goto(addr05c4);
                                       }
                                       §§goto(addr0592);
                                    }
                                    _loc5_ = §§pop();
                                    if(_loc19_ || Boolean(this))
                                    {
                                       while(true)
                                       {
                                          if(_loc5_ >= param1.maxIterations)
                                          {
                                             if(_loc19_)
                                             {
                                                _loc8_.FinalizeVelocityConstraints();
                                                if(_loc19_)
                                                {
                                                   while(true)
                                                   {
                                                      §§push(0);
                                                      if(!_loc18_)
                                                      {
                                                         _loc5_ = §§pop();
                                                         if(_loc18_)
                                                         {
                                                            break loop45;
                                                         }
                                                         §§goto(addr0582);
                                                      }
                                                      §§goto(addr058a);
                                                   }
                                                   §§goto(addr0695);
                                                }
                                                §§goto(addr06ab);
                                             }
                                             §§goto(addr06d6);
                                          }
                                          else
                                          {
                                             _loc8_.SolveVelocityConstraints();
                                             if(!(_loc19_ || Boolean(param1)))
                                             {
                                                break;
                                             }
                                             _loc9_ = 0;
                                             while(_loc9_ < this.m_jointCount)
                                             {
                                                _loc7_ = this.m_joints[_loc9_];
                                                _loc7_.SolveVelocityConstraints(param1);
                                                if(!_loc18_)
                                                {
                                                   _loc9_++;
                                                }
                                             }
                                             if(_loc19_)
                                             {
                                                _loc5_++;
                                                if(_loc19_ || Boolean(this))
                                                {
                                                   continue;
                                                }
                                                continue loop27;
                                             }
                                          }
                                       }
                                       §§goto(addr0592);
                                    }
                                    §§goto(addr070a);
                                 }
                                 §§goto(addr06d6);
                              }
                              §§goto(addr0935);
                           }
                           §§goto(addr09ac);
                        }
                        §§goto(addr06dd);
                     }
                     §§goto(addr07aa);
                  }
                  §§goto(addr0724);
               }
               §§goto(addr0944);
            }
            if(§§pop())
            {
               _loc13_ = Number.MAX_VALUE;
               if(!(_loc19_ || Boolean(param1)))
               {
                  break loop41;
               }
               continue loop27;
            }
            §§goto(addr09ac);
         }
         loop27:
         while(true)
         {
            while(true)
            {
               §§push(b2Settings.b2_linearSleepTolerance);
               if(!_loc18_)
               {
                  loop29:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(b2Settings.b2_linearSleepTolerance);
                        if(_loc19_)
                        {
                           §§push(§§pop() * §§pop());
                           if(_loc18_ && Boolean(param1))
                           {
                              break;
                           }
                           _loc14_ = §§pop();
                           §§push(b2Settings.b2_angularSleepTolerance);
                           if(!_loc19_)
                           {
                              break loop29;
                           }
                           §§push(b2Settings.b2_angularSleepTolerance);
                           if(!(_loc19_ || Boolean(this)))
                           {
                              break loop27;
                           }
                        }
                        §§push(§§pop() * §§pop());
                        if(_loc19_)
                        {
                           break loop29;
                        }
                        break;
                     }
                  }
                  _loc15_ = §§pop();
                  if(_loc19_ || Boolean(param1))
                  {
                     addr07aa:
                     _loc5_ = 0;
                     loop8:
                     while(true)
                     {
                        addr0935:
                        if(_loc5_ >= this.m_bodyCount)
                        {
                           §§push(_loc13_);
                           break loop30;
                        }
                        loop31:
                        while(true)
                        {
                           _loc6_ = this.m_bodies[_loc5_];
                           §§push(_loc6_.m_invMass);
                           if(_loc18_ && Boolean(this))
                           {
                              _loc13_ = §§pop();
                              break;
                           }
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
                                       loop36:
                                       while(true)
                                       {
                                          §§push(0);
                                          if(_loc19_ || Boolean(this))
                                          {
                                             if(§§pop() == §§pop())
                                             {
                                                if(_loc19_)
                                                {
                                                   break loop31;
                                                }
                                                break;
                                             }
                                             loop37:
                                             while(true)
                                             {
                                                loop38:
                                                while(true)
                                                {
                                                   while(true)
                                                   {
                                                      §§push(_loc6_.m_flags);
                                                      if(_loc19_ || Boolean(param2))
                                                      {
                                                         §§push(b2Body.e_allowSleepFlag);
                                                         if(!(_loc19_ || Boolean(this)))
                                                         {
                                                            break;
                                                         }
                                                         §§push(§§pop() & §§pop());
                                                         if(!_loc19_)
                                                         {
                                                            break loop38;
                                                         }
                                                         §§push(0);
                                                         if(_loc18_)
                                                         {
                                                            break loop37;
                                                         }
                                                         if(§§pop() == §§pop())
                                                         {
                                                            if(!_loc19_)
                                                            {
                                                               continue loop8;
                                                            }
                                                            _loc6_.m_sleepTime = 0;
                                                            if(!_loc19_)
                                                            {
                                                               break loop36;
                                                            }
                                                            _loc13_ = 0;
                                                         }
                                                         §§push(_loc6_.m_flags);
                                                      }
                                                      §§push(b2Body.e_allowSleepFlag);
                                                      break;
                                                   }
                                                   §§push(§§pop() & §§pop());
                                                   break;
                                                }
                                                §§push(0);
                                                break;
                                             }
                                             §§push(§§pop() == §§pop());
                                             if(!_loc19_)
                                             {
                                                break loop33;
                                             }
                                             var _temp_26:* = §§pop();
                                             §§push(_temp_26);
                                             §§push(_temp_26);
                                             if(!_loc19_)
                                             {
                                                break loop35;
                                             }
                                             if(§§pop())
                                             {
                                                break loop34;
                                             }
                                             if(!(_loc19_ || param3))
                                             {
                                                break loop33;
                                             }
                                             §§pop();
                                             §§push(_loc6_.m_angularVelocity);
                                             §§push(_loc6_.m_angularVelocity);
                                             if(!_loc19_)
                                             {
                                                break loop32;
                                             }
                                          }
                                          while(true)
                                          {
                                             §§push(§§pop() * §§pop());
                                             if(!(_loc18_ && Boolean(param2)))
                                             {
                                                §§push(_loc15_);
                                                if(_loc19_ || param3)
                                                {
                                                   break loop32;
                                                }
                                                §§goto(addr08d8);
                                             }
                                             §§goto(addr08d6);
                                          }
                                          §§goto(addr0925);
                                       }
                                       §§goto(addr0917);
                                    }
                                    §§goto(addr08a7);
                                 }
                                 §§goto(addr08a6);
                              }
                              if(§§pop())
                              {
                                 _loc6_.m_sleepTime = 0;
                                 §§push(0);
                              }
                              else
                              {
                                 §§push(_loc6_);
                                 §§push(_loc6_.m_sleepTime);
                                 if(_loc19_ || Boolean(this))
                                 {
                                    §§push(§§pop() + param1.dt);
                                 }
                                 §§pop().m_sleepTime = §§pop();
                                 if(_loc18_ && param3)
                                 {
                                    continue loop8;
                                 }
                                 addr0917:
                                 §§goto(addr0925);
                                 §§push(b2Math.b2Min(_loc13_,_loc6_.m_sleepTime));
                              }
                           }
                           §§push(§§pop() > §§pop());
                           if(!(_loc18_ && Boolean(param2)))
                           {
                              addr08a6:
                              var _temp_20:* = §§pop();
                              addr08a7:
                              §§push(_temp_20);
                              if(_temp_20)
                              {
                                 break loop33;
                              }
                              if(!(_loc19_ || param3))
                              {
                                 break loop33;
                              }
                           }
                           §§pop();
                           addr0925:
                           §§push(b2Math.b2Dot(_loc6_.m_linearVelocity,_loc6_.m_linearVelocity));
                           if(_loc19_ || Boolean(this))
                           {
                              addr08d8:
                              addr08d6:
                              §§push(§§pop() > _loc14_);
                              break loop33;
                           }
                           _loc13_ = §§pop();
                           if(!_loc18_)
                           {
                              break;
                           }
                           continue loop8;
                        }
                        _loc5_++;
                     }
                     addr0724:
                     this.Report(_loc8_.m_constraints);
                     §§push(param4);
                     break loop26;
                     addr06dd:
                  }
                  break;
               }
               §§push(b2Settings.b2_timeToSleep);
               break loop27;
            }
            addr09ac:
            return;
         }
         if(§§pop() < §§pop())
         {
            break loop28;
         }
         addr0944:
         §§push(0);
         if(_loc19_)
         {
            _loc5_ = §§pop();
            while(true)
            {
            }
            break loop28;
            addr09a2:
         }
         if(§§pop() >= this.m_bodyCount)
         {
            break loop28;
         }
         addr0957:
         _loc6_ = this.m_bodies[_loc5_];
         _loc6_.m_flags |= b2Body.e_sleepFlag;
         if(!_loc18_)
         {
            _loc6_.m_linearVelocity.SetZero();
            if(_loc19_ || param3)
            {
               _loc6_.m_angularVelocity = 0;
               addr0988:
               if(!_loc18_)
               {
                  addr09a0:
                  _loc5_++;
               }
               §§goto(addr09a2);
            }
            §§goto(addr09a0);
         }
         §§goto(addr0988);
      }
      
      public function SolveTOI(param1:b2TimeStep) : void
      {
         §§push(false);
         var _loc7_:Boolean = true;
         var _loc8_:* = §§pop();
         var _loc2_:* = 0;
         var _loc5_:b2Body = null;
         var _loc6_:* = false;
         var _loc3_:b2ContactSolver = new b2ContactSolver(param1,this.m_contacts,this.m_contactCount,this.m_allocator);
         if(_loc7_ || Boolean(_loc2_))
         {
            _loc2_ = 0;
         }
         loop0:
         while(true)
         {
            while(true)
            {
               §§push(_loc2_);
               if(_loc7_)
               {
                  §§push(param1.maxIterations);
                  if(_loc7_ || Boolean(_loc3_))
                  {
                     if(§§pop() >= §§pop())
                     {
                        if(_loc7_ || Boolean(param1))
                        {
                           break loop0;
                        }
                        break;
                     }
                     _loc3_.SolveVelocityConstraints();
                     if(!(_loc7_ || Boolean(_loc2_)))
                     {
                        break loop0;
                     }
                     _loc2_++;
                     if(_loc8_ && Boolean(_loc3_))
                     {
                        break;
                     }
                     continue;
                  }
                  §§goto(addr024e);
               }
               §§goto(addr024a);
            }
            §§push(0.75);
            if(!(_loc8_ && Boolean(this)))
            {
               §§push(Number(§§pop()));
            }
            var _loc4_:* = §§pop();
            if(_loc7_ || Boolean(_loc2_))
            {
               while(true)
               {
                  §§push(0);
                  if(_loc7_)
                  {
                     _loc2_ = §§pop();
                     if(!(_loc7_ || Boolean(this)))
                     {
                        break;
                     }
                     while(true)
                     {
                     }
                     addr02eb:
                     if(!_loc8_)
                     {
                        addr02f1:
                        this.Report(_loc3_.m_constraints);
                     }
                     addr02fa:
                     return;
                     addr02d4:
                  }
                  if(§§pop() < param1.maxIterations)
                  {
                     §§push(_loc3_.SolvePositionConstraints(_loc4_));
                     if(!(_loc8_ && Boolean(this)))
                     {
                        while(true)
                        {
                           §§push(Boolean(§§pop()));
                           if(_loc7_)
                           {
                              _loc6_ = §§pop();
                              §§push(_loc6_);
                           }
                        }
                        §§goto(addr02eb);
                     }
                     if(!§§pop())
                     {
                        _loc2_++;
                        if(!(_loc8_ && Boolean(param1)))
                        {
                           §§goto(addr02d4);
                        }
                        §§goto(addr02fa);
                     }
                     if(_loc7_ || Boolean(_loc2_))
                     {
                        break;
                     }
                     §§goto(addr02f1);
                  }
                  §§goto(addr02eb);
               }
               §§goto(addr02f1);
            }
            §§goto(addr02fa);
         }
         §§push(0);
         if(_loc7_)
         {
            _loc2_ = §§pop();
            if(_loc8_ && Boolean(_loc3_))
            {
               break loop5;
            }
            while(true)
            {
            }
            break loop5;
            addr0249:
         }
         addr024e:
         addr024a:
         if(§§pop() >= this.m_bodyCount)
         {
            break loop5;
         }
         _loc5_ = this.m_bodies[_loc2_];
         if(_loc5_.IsStatic())
         {
            if(_loc8_ && Boolean(_loc3_))
            {
            }
            addr0247:
            _loc2_++;
            §§goto(addr0249);
         }
         §§push(_loc5_.m_sweep);
         if(_loc7_ || Boolean(param1))
         {
            §§pop().c0.SetV(_loc5_.m_sweep.c);
            if(!_loc8_)
            {
               §§push(_loc5_.m_sweep);
               if(!(_loc8_ && Boolean(_loc3_)))
               {
                  §§push(_loc5_.m_sweep);
                  if(_loc7_ || Boolean(param1))
                  {
                     §§push(§§pop().a);
                     if(!(_loc8_ && Boolean(_loc3_)))
                     {
                        §§pop().a0 = §§pop();
                        if(!_loc8_)
                        {
                           §§push(_loc5_.m_sweep);
                           if(_loc7_)
                           {
                              §§push(§§pop().c);
                              if(_loc7_ || Boolean(param1))
                              {
                                 §§push(_loc5_.m_sweep);
                                 if(_loc7_)
                                 {
                                    §§push(§§pop().c);
                                    if(!_loc8_)
                                    {
                                       §§push(§§pop().x);
                                       if(!(_loc8_ && Boolean(_loc2_)))
                                       {
                                          §§push(param1.dt);
                                          if(!(_loc8_ && Boolean(_loc2_)))
                                          {
                                             §§push(_loc5_.m_linearVelocity);
                                             if(_loc7_)
                                             {
                                                §§push(§§pop().x);
                                                if(_loc7_ || Boolean(this))
                                                {
                                                   §§push(§§pop() * §§pop());
                                                   if(!_loc8_)
                                                   {
                                                      addr01be:
                                                      §§push(§§pop() + §§pop());
                                                      if(_loc7_ || Boolean(_loc3_))
                                                      {
                                                         addr01cd:
                                                         §§pop().x = §§pop();
                                                         if(_loc7_ || Boolean(_loc3_))
                                                         {
                                                            addr01dd:
                                                            §§push(_loc5_.m_sweep);
                                                            if(!_loc8_)
                                                            {
                                                               addr0210:
                                                               addr01ef:
                                                               addr01ed:
                                                               addr01e9:
                                                               addr01e7:
                                                               §§push(§§pop().c);
                                                               §§push(_loc5_.m_sweep.c.y);
                                                               if(_loc7_)
                                                               {
                                                                  §§push(param1.dt);
                                                                  if(!(_loc8_ && Boolean(_loc3_)))
                                                                  {
                                                                     addr0208:
                                                                     addr020e:
                                                                     addr020c:
                                                                     §§push(§§pop() * _loc5_.m_linearVelocity.y);
                                                                  }
                                                                  §§push(§§pop() + §§pop());
                                                               }
                                                               §§pop().y = §§pop();
                                                               if(_loc7_)
                                                               {
                                                                  addr021c:
                                                                  addr0220:
                                                                  §§push(_loc5_.m_sweep);
                                                                  §§push(_loc5_.m_sweep.a);
                                                                  if(!_loc8_)
                                                                  {
                                                                     addr0228:
                                                                     §§push(param1.dt);
                                                                     if(!(_loc8_ && Boolean(_loc3_)))
                                                                     {
                                                                        §§push(§§pop() * _loc5_.m_angularVelocity);
                                                                     }
                                                                     §§push(§§pop() + §§pop());
                                                                  }
                                                                  §§pop().a = §§pop();
                                                                  _loc5_.SynchronizeTransform();
                                                                  §§goto(addr0247);
                                                               }
                                                               §§goto(addr0249);
                                                            }
                                                            §§goto(addr021c);
                                                         }
                                                         §§goto(addr0249);
                                                      }
                                                      §§goto(addr0210);
                                                   }
                                                   §§goto(addr0208);
                                                }
                                                §§goto(addr020e);
                                             }
                                             §§goto(addr020c);
                                          }
                                          §§goto(addr01be);
                                       }
                                       §§goto(addr01cd);
                                    }
                                    §§goto(addr01ef);
                                 }
                                 §§goto(addr01ed);
                              }
                              §§goto(addr01e9);
                           }
                           §§goto(addr021c);
                        }
                        §§goto(addr01dd);
                     }
                     §§goto(addr0228);
                  }
                  §§goto(addr0220);
               }
               §§goto(addr01e7);
            }
            §§goto(addr0249);
         }
         §§goto(addr01e7);
      }
      
      public function Report(param1:Array) : void
      {
         §§push(false);
         var _loc16_:Boolean = true;
         var _loc17_:* = §§pop();
         var _loc2_:b2Mat22 = null;
         var _loc3_:b2Vec2 = null;
         var _loc5_:b2Contact = null;
         var _loc6_:b2ContactConstraint = null;
         var _loc7_:b2ContactResult = null;
         var _loc8_:b2Body = null;
         var _loc9_:* = 0;
         var _loc10_:Array = null;
         var _loc11_:* = 0;
         var _loc12_:b2Manifold = null;
         var _loc13_:* = 0;
         var _loc14_:b2ManifoldPoint = null;
         var _loc15_:b2ContactConstraintPoint = null;
         loop3:
         while(true)
         {
            if(_loc16_)
            {
               if(this.m_listener == null)
               {
                  if(!_loc17_)
                  {
                     break;
                  }
               }
               var _loc4_:int = 0;
               loop0:
               while(_loc4_ < this.m_contactCount)
               {
                  _loc5_ = this.m_contacts[_loc4_];
                  _loc6_ = param1[_loc4_];
                  _loc7_ = s_reportCR;
                  _loc7_.shape1 = _loc5_.m_shape1;
                  if(!_loc17_)
                  {
                     _loc7_.shape2 = _loc5_.m_shape2;
                  }
                  _loc8_ = _loc7_.shape1.m_body;
                  if(_loc16_)
                  {
                     §§push(_loc5_.m_manifoldCount);
                     if(!(_loc17_ && Boolean(_loc3_)))
                     {
                        §§push(int(§§pop()));
                     }
                     _loc9_ = §§pop();
                  }
                  _loc10_ = _loc5_.GetManifolds();
                  loop4:
                  while(true)
                  {
                     loop5:
                     while(true)
                     {
                        if(_loc16_)
                        {
                           §§push(0);
                           if(!(_loc16_ || Boolean(this)))
                           {
                              break;
                           }
                           _loc11_ = §§pop();
                           if(!(_loc16_ || Boolean(this)))
                           {
                              break loop4;
                           }
                        }
                        while(true)
                        {
                           §§push(_loc11_);
                           break loop5;
                        }
                        break loop3;
                        addr01f6:
                     }
                     if(§§pop() < _loc9_)
                     {
                        _loc12_ = _loc10_[_loc11_];
                        if(_loc16_)
                        {
                           _loc7_.normal.SetV(_loc12_.normal);
                           while(true)
                           {
                              if(!_loc17_)
                              {
                                 addr013b:
                                 §§push(0);
                                 if(_loc16_ || Boolean(_loc2_))
                                 {
                                    _loc13_ = §§pop();
                                    if(!(_loc17_ && Boolean(_loc2_)))
                                    {
                                       loop2:
                                       while(true)
                                       {
                                          addr01e5:
                                          if(_loc13_ >= _loc12_.pointCount)
                                          {
                                             if(_loc16_)
                                             {
                                                addr01f4:
                                                _loc11_++;
                                             }
                                             §§goto(addr01f6);
                                          }
                                          _loc14_ = _loc12_.points[_loc13_];
                                          _loc15_ = _loc6_.points[_loc13_];
                                          _loc7_.position = _loc8_.GetWorldPoint(_loc14_.localPoint1);
                                          while(true)
                                          {
                                             if(_loc16_ || Boolean(_loc3_))
                                             {
                                                _loc7_.normalImpulse = _loc15_.normalImpulse;
                                                _loc7_.tangentImpulse = _loc15_.tangentImpulse;
                                                if(_loc17_ && Boolean(param1))
                                                {
                                                   break;
                                                }
                                                _loc7_.id.key = _loc14_.id.key;
                                                if(_loc17_)
                                                {
                                                   continue loop2;
                                                }
                                             }
                                             this.m_listener.Result(_loc7_);
                                             if(_loc16_)
                                             {
                                                break;
                                             }
                                             continue loop2;
                                          }
                                          _loc13_++;
                                       }
                                       break loop3;
                                    }
                                    §§goto(addr01f4);
                                 }
                                 §§goto(addr01e5);
                              }
                              §§goto(addr01f4);
                           }
                           addr0209:
                           if(!_loc17_)
                           {
                              break;
                           }
                           continue loop0;
                        }
                        §§goto(addr013b);
                     }
                     §§goto(addr0209);
                  }
                  _loc4_++;
               }
               return;
            }
            break;
         }
      }
      
      public function AddBody(param1:b2Body) : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         §§push(this.m_bodies);
         var _loc3_:b2Island;
         §§push((_loc3_ = this).m_bodyCount);
         if(_loc6_ || Boolean(_loc3_))
         {
            var _temp_4:* = §§pop();
            §§push(_temp_4);
            §§push(_temp_4);
            if(!_loc5_)
            {
               §§push(§§pop() + 1);
            }
            var _loc4_:* = §§pop();
            if(!_loc5_)
            {
               _loc3_.m_bodyCount = _loc4_;
            }
         }
         var _loc2_:* = §§pop();
         §§pop()[_loc2_] = param1;
      }
      
      public function AddContact(param1:b2Contact) : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         §§push(this.m_contacts);
         var _loc3_:b2Island;
         §§push((_loc3_ = this).m_contactCount);
         if(_loc6_)
         {
            var _temp_3:* = §§pop();
            §§push(_temp_3);
            §§push(_temp_3);
            if(!(_loc5_ && Boolean(_loc2_)))
            {
               §§push(§§pop() + 1);
            }
            var _loc4_:* = §§pop();
            if(_loc6_ || Boolean(this))
            {
               _loc3_.m_contactCount = _loc4_;
            }
         }
         var _loc2_:* = §§pop();
         §§pop()[_loc2_] = param1;
      }
      
      public function AddJoint(param1:b2Joint) : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         §§push(this.m_joints);
         var _loc3_:b2Island;
         §§push((_loc3_ = this).m_jointCount);
         if(!(_loc5_ && Boolean(param1)))
         {
            var _temp_4:* = §§pop();
            §§push(_temp_4);
            §§push(_temp_4);
            if(_loc6_ || Boolean(_loc2_))
            {
               §§push(§§pop() + 1);
            }
            var _loc4_:* = §§pop();
            if(_loc6_ || Boolean(this))
            {
               _loc3_.m_jointCount = _loc4_;
            }
         }
         var _loc2_:* = §§pop();
         §§pop()[_loc2_] = param1;
      }
   }
}

