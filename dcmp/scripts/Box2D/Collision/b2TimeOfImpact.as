package Box2D.Collision
{
   import Box2D.Collision.Shapes.b2Shape;
   import Box2D.Common.Math.b2Sweep;
   import Box2D.Common.Math.b2Vec2;
   import Box2D.Common.Math.b2XForm;
   import Box2D.Common.b2Settings;
   
   public class b2TimeOfImpact
   {
      
      public static var s_p1:b2Vec2;
      
      public static var s_p2:b2Vec2;
      
      public static var s_xf2:b2XForm;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      loop0:
      while(true)
      {
         if(!(_loc1_ && _loc1_))
         {
            s_p1 = new b2Vec2();
            if(_loc1_)
            {
               break;
            }
         }
         s_p2 = new b2Vec2();
         while(true)
         {
            if(!_loc1_)
            {
               break loop0;
            }
            addr0062:
            s_xf2 = new b2XForm();
            break;
         }
         §§goto(addr006d);
      }
      
      public static var s_xf1:b2XForm = new b2XForm();
      
      if(!_loc1_)
      {
         §§goto(addr0062);
      }
      addr006d:
      
      public function b2TimeOfImpact()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_ || _loc1_)
         {
            super();
         }
      }
      
      public static function TimeOfImpact(param1:b2Shape, param2:b2Sweep, param3:b2Shape, param4:b2Sweep) : Number
      {
         §§push(false);
         var _loc32_:Boolean = true;
         var _loc33_:* = §§pop();
         var _loc5_:* = NaN;
         var _loc6_:Number = NaN;
         var _loc25_:* = NaN;
         var _loc26_:b2XForm = null;
         var _loc27_:b2XForm = null;
         var _loc28_:* = NaN;
         var _loc29_:* = NaN;
         var _loc30_:* = NaN;
         var _loc31_:* = NaN;
         §§push(param1.m_sweepRadius);
         if(!_loc33_)
         {
            §§push(Number(§§pop()));
         }
         var _loc7_:* = §§pop();
         §§push(param3.m_sweepRadius);
         if(_loc32_)
         {
            §§push(Number(§§pop()));
         }
         var _loc8_:* = §§pop();
         §§push(param2.t0);
         if(!_loc33_)
         {
            §§push(Number(§§pop()));
         }
         var _loc9_:* = §§pop();
         while(true)
         {
            §§push(param2.c.x);
            if(!(_loc33_ && Boolean(param3)))
            {
               §§push(§§pop() - param2.c0.x);
               if(!_loc32_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc10_:* = §§pop();
         §§push(param2.c.y);
         if(!_loc33_)
         {
            §§push(§§pop() - param2.c0.y);
            if(!(_loc33_ && Boolean(param1)))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc11_:* = §§pop();
         §§push(param4.c.x);
         if(!_loc33_)
         {
            §§push(§§pop() - param4.c0.x);
            if(!_loc33_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc12_:* = §§pop();
         §§push(param4.c.y);
         if(_loc32_)
         {
            §§push(§§pop() - param4.c0.y);
            if(_loc32_ || Boolean(param1))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc13_:* = §§pop();
         while(true)
         {
            §§push(param2.a);
            if(!_loc33_)
            {
               §§push(§§pop() - param2.a0);
               if(!_loc32_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc14_:* = §§pop();
         §§push(param4.a);
         if(!_loc33_)
         {
            §§push(§§pop() - param4.a0);
            if(!_loc33_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc15_:* = §§pop();
         §§push(0);
         if(!(_loc33_ && Boolean(b2TimeOfImpact)))
         {
            §§push(Number(§§pop()));
         }
         var _loc16_:* = §§pop();
         var _loc17_:b2Vec2 = s_p1;
         var _loc18_:b2Vec2 = s_p2;
         var _loc19_:int = 20;
         var _loc20_:int = 0;
         §§push(0);
         if(!_loc33_)
         {
            §§push(Number(§§pop()));
         }
         var _loc21_:* = §§pop();
         §§push(0);
         if(_loc32_ || Boolean(param2))
         {
            §§push(Number(§§pop()));
         }
         var _loc22_:* = §§pop();
         §§push(0);
         if(!(_loc33_ && Boolean(param2)))
         {
            §§push(Number(§§pop()));
         }
         var _loc23_:* = §§pop();
         §§push(0);
         if(!(_loc33_ && Boolean(b2TimeOfImpact)))
         {
            §§push(Number(§§pop()));
         }
         var _loc24_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               §§push(1 - _loc16_);
               if(_loc32_)
               {
                  §§push(_loc9_);
                  if(_loc32_)
                  {
                     §§push(§§pop() * §§pop());
                     if(!_loc32_)
                     {
                        break;
                     }
                     §§push(_loc16_);
                  }
                  §§push(§§pop() + §§pop());
                  if(!(_loc32_ || Boolean(param1)))
                  {
                     break;
                  }
               }
               §§push(Number(§§pop()));
               break;
            }
            _loc25_ = §§pop();
            _loc26_ = s_xf1;
            _loc27_ = s_xf2;
            loop4:
            while(true)
            {
               loop5:
               while(true)
               {
                  loop25:
                  while(true)
                  {
                     loop26:
                     while(true)
                     {
                        while(true)
                        {
                           if(!(_loc33_ && Boolean(param1)))
                           {
                              param2.GetXForm(_loc26_,_loc25_);
                              param4.GetXForm(_loc27_,_loc25_);
                              if(_loc32_ || Boolean(b2TimeOfImpact))
                              {
                                 §§push(b2Distance.Distance(_loc17_,_loc18_,param1,_loc26_,param3,_loc27_));
                                 if(_loc33_ && Boolean(param2))
                                 {
                                    break;
                                 }
                                 _loc23_ = §§pop();
                                 §§push(_loc20_);
                                 if(!_loc32_)
                                 {
                                    break loop0;
                                 }
                                 while(true)
                                 {
                                    while(true)
                                    {
                                       loop33:
                                       while(true)
                                       {
                                          loop34:
                                          while(true)
                                          {
                                             while(true)
                                             {
                                                §§push(0);
                                                if(_loc32_ || Boolean(b2TimeOfImpact))
                                                {
                                                   if(§§pop() == §§pop())
                                                   {
                                                      §§push(_loc23_);
                                                      §§push(2);
                                                      if(!(_loc33_ && Boolean(param3)))
                                                      {
                                                         §§push(b2Settings.b2_toiSlop);
                                                         if(_loc32_)
                                                         {
                                                            if(§§pop() > §§pop() * §§pop())
                                                            {
                                                               if(_loc32_)
                                                               {
                                                                  §§push(1.5 * b2Settings.b2_toiSlop);
                                                                  if(!(_loc33_ && Boolean(param2)))
                                                                  {
                                                                     _loc24_ = §§pop();
                                                                     addr0270:
                                                                     break loop25;
                                                                  }
                                                                  break loop4;
                                                               }
                                                               break loop5;
                                                            }
                                                            loop36:
                                                            while(true)
                                                            {
                                                               while(true)
                                                               {
                                                                  §§push(0.05 * b2Settings.b2_toiSlop);
                                                                  if(_loc32_)
                                                                  {
                                                                     _loc5_ = §§pop();
                                                                     §§push(_loc23_);
                                                                     if(_loc33_ && Boolean(param2))
                                                                     {
                                                                        break loop34;
                                                                     }
                                                                     §§push(0.5);
                                                                     if(_loc33_ && Boolean(param1))
                                                                     {
                                                                        break loop33;
                                                                     }
                                                                     §§push(b2Settings.b2_toiSlop);
                                                                     if(!_loc33_)
                                                                     {
                                                                        §§push(§§pop() - §§pop() * §§pop());
                                                                        if(!(_loc32_ || Boolean(b2TimeOfImpact)))
                                                                        {
                                                                           break;
                                                                        }
                                                                        _loc6_ = §§pop();
                                                                        §§push(_loc5_);
                                                                        if(_loc33_)
                                                                        {
                                                                           break loop34;
                                                                        }
                                                                        if(§§pop() > _loc6_)
                                                                        {
                                                                           §§push(_loc5_);
                                                                        }
                                                                        else
                                                                        {
                                                                           §§push(_loc6_);
                                                                           if(_loc32_)
                                                                           {
                                                                              §§push(Number(§§pop()));
                                                                              break loop36;
                                                                           }
                                                                           §§goto(addr03d1);
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        §§goto(addr030c);
                                                                     }
                                                                  }
                                                                  §§push(Number(§§pop()));
                                                                  break loop36;
                                                               }
                                                               §§goto(addr0588);
                                                            }
                                                            _loc24_ = Number(§§pop());
                                                            break loop25;
                                                         }
                                                         break loop26;
                                                      }
                                                      break;
                                                   }
                                                   break loop25;
                                                }
                                                §§goto(addr0348);
                                             }
                                             §§goto(addr04b6);
                                          }
                                          §§goto(addr03ff);
                                       }
                                       §§goto(addr040f);
                                    }
                                    §§goto(addr04ef);
                                 }
                                 §§goto(addr0349);
                              }
                              else
                              {
                                 §§goto(addr0391);
                              }
                           }
                           §§goto(addr0270);
                        }
                        §§goto(addr0556);
                     }
                     §§goto(addr056e);
                  }
                  while(true)
                  {
                     §§push(_loc23_ - _loc24_);
                     if(!_loc33_)
                     {
                        loop28:
                        while(true)
                        {
                           while(true)
                           {
                              §§push(0.05);
                              §§push(b2Settings.b2_toiSlop);
                              if(!_loc33_)
                              {
                                 addr030c:
                                 §§push(§§pop() * §§pop());
                                 if(_loc33_ && Boolean(param2))
                                 {
                                    break;
                                 }
                                 §§push(§§pop() < §§pop());
                                 if(!_loc33_)
                                 {
                                    var _temp_29:* = §§pop();
                                    §§push(_temp_29);
                                    §§push(_temp_29);
                                    if(_loc33_ && Boolean(param1))
                                    {
                                       break loop28;
                                    }
                                    if(!§§pop())
                                    {
                                       §§pop();
                                       §§push(_loc20_);
                                       if(!(_loc32_ || Boolean(param2)))
                                       {
                                          break loop6;
                                       }
                                       §§push(§§pop() == _loc19_);
                                    }
                                 }
                                 if(!§§pop())
                                 {
                                    §§push(_loc18_.x);
                                    break loop4;
                                 }
                                 if(!(_loc33_ && Boolean(param2)))
                                 {
                                    §§goto(addr0591);
                                 }
                                 else
                                 {
                                    §§goto(addr03cf);
                                 }
                              }
                              §§goto(addr0430);
                           }
                           §§goto(addr04ef);
                        }
                        §§goto(addr0531);
                     }
                     §§goto(addr04f0);
                  }
                  §§goto(addr0566);
               }
               §§goto(addr0555);
            }
            loop6:
            while(true)
            {
               loop7:
               while(true)
               {
                  loop8:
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
                                          §§push(§§pop() - _loc17_.x);
                                          if(!(_loc33_ && Boolean(param3)))
                                          {
                                             _loc21_ = Number(§§pop());
                                             while(true)
                                             {
                                                if(_loc32_)
                                                {
                                                   §§push(_loc18_.y - _loc17_.y);
                                                   if(!_loc32_)
                                                   {
                                                      break;
                                                   }
                                                   _loc22_ = Number(§§pop());
                                                }
                                                addr0391:
                                                §§push(Math.sqrt(_loc21_ * _loc21_ + _loc22_ * _loc22_));
                                                if(_loc32_ || Boolean(param3))
                                                {
                                                   _loc28_ = §§pop();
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
                                                               loop22:
                                                               while(true)
                                                               {
                                                                  loop23:
                                                                  while(true)
                                                                  {
                                                                     while(true)
                                                                     {
                                                                        §§push(_loc21_);
                                                                        §§push(_loc28_);
                                                                        if(!(_loc33_ && Boolean(param3)))
                                                                        {
                                                                           _loc21_ = §§pop() / §§pop();
                                                                           if(_loc33_)
                                                                           {
                                                                              break;
                                                                           }
                                                                           §§push(_loc22_ / _loc28_);
                                                                           if(_loc33_)
                                                                           {
                                                                              break loop23;
                                                                           }
                                                                           _loc22_ = §§pop();
                                                                           §§push(_loc21_);
                                                                           if(_loc33_)
                                                                           {
                                                                              break loop22;
                                                                           }
                                                                           §§push(_loc10_);
                                                                           if(_loc33_ && Boolean(b2TimeOfImpact))
                                                                           {
                                                                              break loop12;
                                                                           }
                                                                           §§push(_loc12_);
                                                                           if(!_loc33_)
                                                                           {
                                                                              addr03ff:
                                                                              §§push(§§pop() * (§§pop() - §§pop()));
                                                                              §§push(_loc22_);
                                                                              if(!(_loc32_ || Boolean(param1)))
                                                                              {
                                                                                 break loop21;
                                                                              }
                                                                              §§push(_loc11_);
                                                                              if(!(_loc33_ && Boolean(param2)))
                                                                              {
                                                                                 §§push(§§pop() - _loc13_);
                                                                                 if(_loc33_ && Boolean(param2))
                                                                                 {
                                                                                    break loop14;
                                                                                 }
                                                                              }
                                                                           }
                                                                           §§push(§§pop() + §§pop() * §§pop());
                                                                           §§push(_loc14_);
                                                                           §§push(0);
                                                                           if(_loc33_ && Boolean(param2))
                                                                           {
                                                                              break loop20;
                                                                           }
                                                                           §§push(§§pop() < §§pop());
                                                                           if(_loc33_)
                                                                           {
                                                                              break loop19;
                                                                           }
                                                                           if(§§pop())
                                                                           {
                                                                              if(!_loc32_)
                                                                              {
                                                                                 break loop13;
                                                                              }
                                                                              §§push(_loc14_);
                                                                              if(!_loc32_)
                                                                              {
                                                                                 break loop12;
                                                                              }
                                                                              §§push(-§§pop());
                                                                           }
                                                                           else
                                                                           {
                                                                              §§push(_loc14_);
                                                                           }
                                                                           §§push(§§pop() * _loc7_);
                                                                           if(_loc33_)
                                                                           {
                                                                              break loop18;
                                                                           }
                                                                           §§push(§§pop() + §§pop());
                                                                           §§push(_loc15_);
                                                                           if(!(_loc32_ || Boolean(param1)))
                                                                           {
                                                                              break loop12;
                                                                           }
                                                                        }
                                                                        §§push(0);
                                                                        break loop20;
                                                                     }
                                                                     §§goto(addr04c0);
                                                                  }
                                                                  §§goto(addr04a6);
                                                               }
                                                            }
                                                            §§goto(addr048a);
                                                         }
                                                         §§push(§§pop() < §§pop());
                                                         break;
                                                      }
                                                      if(§§pop())
                                                      {
                                                         §§push(_loc15_);
                                                         break;
                                                      }
                                                      §§goto(addr0492);
                                                      §§push(_loc15_);
                                                   }
                                                   addr0492:
                                                   addr048a:
                                                   §§push(-§§pop() * _loc8_);
                                                   if(_loc32_)
                                                   {
                                                      §§push(§§pop() + §§pop());
                                                      if(_loc32_)
                                                      {
                                                         addr04a6:
                                                         _loc29_ = §§pop();
                                                         §§push(_loc29_);
                                                         §§push(0);
                                                         if(_loc33_ && Boolean(param3))
                                                         {
                                                            break loop16;
                                                         }
                                                         if(§§pop() == §§pop())
                                                         {
                                                            if(!_loc33_)
                                                            {
                                                               addr04c0:
                                                               §§push(1);
                                                               if(!_loc33_)
                                                               {
                                                                  break loop0;
                                                               }
                                                               break loop6;
                                                            }
                                                            §§goto(addr0558);
                                                         }
                                                         else
                                                         {
                                                            §§push(_loc23_);
                                                            if(!(_loc32_ || Boolean(param3)))
                                                            {
                                                               break loop15;
                                                            }
                                                            §§push(_loc24_);
                                                            if(!(_loc32_ || Boolean(param3)))
                                                            {
                                                               break loop11;
                                                            }
                                                            §§push(§§pop() - §§pop());
                                                         }
                                                      }
                                                      addr04f0:
                                                      §§push(_loc29_);
                                                      if(_loc32_ || Boolean(param1))
                                                      {
                                                         §§push(§§pop() / §§pop());
                                                         if(_loc32_)
                                                         {
                                                            §§push(Number(§§pop()));
                                                            break;
                                                         }
                                                         break loop8;
                                                      }
                                                      break loop10;
                                                   }
                                                   break loop11;
                                                }
                                                break loop7;
                                             }
                                             _loc30_ = §§pop();
                                             §§push(_loc16_);
                                          }
                                          break loop22;
                                       }
                                       §§goto(addr0566);
                                    }
                                    §§goto(addr0593);
                                 }
                                 §§goto(addr057d);
                              }
                              §§goto(addr0515);
                           }
                           _loc31_ = §§pop();
                           break loop7;
                        }
                        addr0515:
                        var _temp_14:* = §§pop() + §§pop();
                        §§push(_temp_14);
                        §§push(_temp_14);
                        if(_loc32_)
                        {
                           break loop12;
                        }
                        §§goto(addr056f);
                     }
                     §§goto(addr057e);
                  }
                  §§goto(addr0564);
               }
               while(true)
               {
                  §§push(§§pop() < 0);
                  if(!(_loc33_ && Boolean(param3)))
                  {
                     var _temp_12:* = §§pop();
                     addr0531:
                     §§push(_temp_12);
                     if(_temp_12)
                     {
                        break;
                     }
                  }
                  §§pop();
                  §§push(1);
                  if(!(_loc33_ && Boolean(param2)))
                  {
                     break loop6;
                  }
                  addr0556:
                  _loc16_ = Number(§§pop());
                  addr0558:
                  §§goto(addr0591);
                  addr0555:
               }
               §§goto(addr0549);
            }
            addr0549:
            if(§§pop() < _loc31_)
            {
               if(!_loc33_)
               {
                  break loop5;
               }
            }
            else
            {
               addr0588:
               §§push(_loc31_);
               if(!_loc33_)
               {
                  addr0564:
                  addr057e:
                  addr056f:
                  addr057d:
                  addr0566:
                  addr056e:
                  if(§§pop() < (1 + 100 * Number.MIN_VALUE) * _loc16_)
                  {
                     addr0593:
                     return _loc16_;
                     addr0591:
                  }
                  else
                  {
                     §§push(_loc31_);
                  }
               }
               _loc16_ = Number(§§pop());
               _loc20_++;
            }
         }
         _loc16_ = Number(§§pop());
         §§goto(addr0591);
      }
   }
}

