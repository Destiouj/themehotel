package Box2D.Common.Math
{
   public class b2Sweep
   {
      
      public var localCenter:b2Vec2;
      
      public var c0:b2Vec2;
      
      public var c:b2Vec2;
      
      public var a0:Number;
      
      public var a:Number;
      
      public var t0:Number;
      
      public function b2Sweep()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!(_loc1_ && _loc1_))
         {
            this.localCenter = new b2Vec2();
            if(!(_loc1_ && Boolean(this)))
            {
               this.c0 = new b2Vec2();
               while(true)
               {
                  if(!(_loc1_ && _loc1_))
                  {
                     this.c = new b2Vec2();
                     if(_loc1_ && _loc2_)
                     {
                        break;
                     }
                  }
                  super();
                  break;
               }
            }
         }
      }
      
      public function GetXForm(param1:b2XForm, param2:Number) : void
      {
         §§push(false);
         var _loc6_:Boolean = true;
         var _loc7_:* = §§pop();
         var _loc4_:* = NaN;
         var _loc5_:* = NaN;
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
                     loop16:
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
                                    while(true)
                                    {
                                       §§push(1);
                                       if(_loc6_ || Boolean(param2))
                                       {
                                          §§push(this.t0);
                                          if(_loc7_ && Boolean(this))
                                          {
                                             break;
                                          }
                                          if(§§pop() - §§pop() > Number.MIN_VALUE)
                                          {
                                             if(_loc6_ || Boolean(_loc3_))
                                             {
                                                §§push(param2);
                                                if(_loc7_ && Boolean(this))
                                                {
                                                   break loop21;
                                                }
                                                §§push(this.t0);
                                                if(_loc7_)
                                                {
                                                   break loop20;
                                                }
                                                §§push(§§pop() - §§pop());
                                                §§push(1 - this.t0);
                                                if(!(_loc6_ || Boolean(_loc3_)))
                                                {
                                                   break loop19;
                                                }
                                                §§push(§§pop() / §§pop());
                                                if(_loc7_)
                                                {
                                                   break loop17;
                                                }
                                                §§push(Number(§§pop()));
                                                if(_loc7_)
                                                {
                                                   break loop16;
                                                }
                                                _loc4_ = §§pop();
                                                if(!(_loc6_ || Boolean(this)))
                                                {
                                                   break loop1;
                                                }
                                                §§push(param1.position);
                                                if(!(_loc7_ && Boolean(this)))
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
                                                                     while(true)
                                                                     {
                                                                        §§push(1);
                                                                        if(!_loc7_)
                                                                        {
                                                                           §§push(_loc4_);
                                                                           if(!_loc6_)
                                                                           {
                                                                              break;
                                                                           }
                                                                           §§push(§§pop() - §§pop());
                                                                           if(_loc6_)
                                                                           {
                                                                              §§push(this.c0);
                                                                              if(_loc7_ && Boolean(this))
                                                                              {
                                                                                 break loop28;
                                                                              }
                                                                              §§push(§§pop().x);
                                                                              if(!(_loc7_ && Boolean(param2)))
                                                                              {
                                                                                 §§push(§§pop() * §§pop());
                                                                                 if(_loc7_ && Boolean(_loc3_))
                                                                                 {
                                                                                    break loop27;
                                                                                 }
                                                                                 §§push(_loc4_);
                                                                                 if(_loc7_ && Boolean(param2))
                                                                                 {
                                                                                    break loop24;
                                                                                 }
                                                                              }
                                                                              §§push(this.c);
                                                                              if(!_loc6_)
                                                                              {
                                                                                 break loop26;
                                                                              }
                                                                              §§push(§§pop().x);
                                                                              if(!_loc6_)
                                                                              {
                                                                                 break loop25;
                                                                              }
                                                                              §§push(§§pop() * §§pop());
                                                                              if(_loc7_)
                                                                              {
                                                                                 break loop24;
                                                                              }
                                                                              §§push(§§pop() + §§pop());
                                                                              if(!(_loc6_ || Boolean(_loc3_)))
                                                                              {
                                                                                 break loop23;
                                                                              }
                                                                           }
                                                                           §§pop().x = §§pop();
                                                                           §§push(param1.position);
                                                                           if(!_loc6_)
                                                                           {
                                                                              addr01f2:
                                                                              §§pop().SetV(this.c);
                                                                              if(!_loc7_)
                                                                              {
                                                                                 §§push(param1.R);
                                                                                 if(!(_loc7_ && Boolean(this)))
                                                                                 {
                                                                                    §§push(this.a);
                                                                                    break loop3;
                                                                                 }
                                                                                 break loop2;
                                                                              }
                                                                              break loop1;
                                                                           }
                                                                           §§push(1);
                                                                        }
                                                                        §§push(_loc4_);
                                                                        break;
                                                                     }
                                                                     §§push(§§pop() - §§pop());
                                                                     if(!_loc7_)
                                                                     {
                                                                        break loop27;
                                                                     }
                                                                     break loop23;
                                                                  }
                                                                  §§push(§§pop().y);
                                                                  if(_loc7_ && Boolean(param2))
                                                                  {
                                                                     break loop24;
                                                                  }
                                                                  §§push(§§pop() * §§pop());
                                                                  if(!(_loc7_ && Boolean(param2)))
                                                                  {
                                                                     break loop23;
                                                                  }
                                                                  §§goto(addr017a);
                                                               }
                                                               §§push(this.c0);
                                                               break loop28;
                                                            }
                                                            §§goto(addr0176);
                                                         }
                                                         §§goto(addr0179);
                                                      }
                                                      addr0176:
                                                      §§push(this.c.y);
                                                      break loop25;
                                                   }
                                                   §§push(_loc4_);
                                                   if(_loc6_)
                                                   {
                                                      break loop24;
                                                   }
                                                   addr017a:
                                                   §§pop().y = §§pop() + §§pop();
                                                   addr0179:
                                                   if(!_loc7_)
                                                   {
                                                      addr0182:
                                                      addr0184:
                                                      §§push(1);
                                                      §§push(_loc4_);
                                                      break;
                                                   }
                                                   break loop0;
                                                }
                                                §§goto(addr01f2);
                                             }
                                             §§goto(addr0182);
                                          }
                                          else
                                          {
                                             §§push(param1.position);
                                          }
                                          §§goto(addr01f2);
                                       }
                                       §§goto(addr0184);
                                    }
                                    §§push(§§pop() - §§pop());
                                    if(!(_loc7_ && Boolean(this)))
                                    {
                                       break loop16;
                                    }
                                    break;
                                 }
                                 §§goto(addr01b9);
                              }
                              §§goto(addr01c1);
                           }
                           §§goto(addr01c5);
                        }
                        §§goto(addr01c7);
                     }
                     while(true)
                     {
                        §§push(this.a0);
                        if(!_loc7_)
                        {
                           §§push(§§pop() * §§pop());
                           if(!(_loc6_ || Boolean(param2)))
                           {
                              break;
                           }
                           §§push(_loc4_);
                           if(!_loc7_)
                           {
                              addr01c1:
                              §§push(§§pop() * this.a);
                           }
                        }
                        addr01c5:
                        §§push(§§pop() + §§pop());
                        break loop17;
                     }
                     addr01c7:
                     _loc5_ = §§pop();
                     if(_loc6_)
                     {
                        §§push(param1.R);
                        if(!(_loc7_ && Boolean(param2)))
                        {
                           §§push(_loc5_);
                           if(_loc6_)
                           {
                              §§pop().Set(§§pop());
                              break loop0;
                           }
                           break;
                        }
                        break loop2;
                     }
                     break loop1;
                  }
                  §§pop().Set(§§pop());
                  break loop1;
               }
               var _loc3_:b2Mat22 = §§pop();
               if(_loc6_ || Boolean(param1))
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
                           while(true)
                           {
                              loop8:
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
                                             §§push(param1.position);
                                             if(_loc6_)
                                             {
                                                §§push(param1.position);
                                                if(!_loc6_)
                                                {
                                                   break loop11;
                                                }
                                                §§push(§§pop().x);
                                                if(!_loc6_)
                                                {
                                                   break loop5;
                                                }
                                                §§push(_loc3_.col1);
                                                if(_loc7_)
                                                {
                                                   break loop8;
                                                }
                                                §§push(§§pop().x);
                                                if(_loc7_ && Boolean(param2))
                                                {
                                                   break loop6;
                                                }
                                                §§push(this.localCenter);
                                                if(_loc7_ && Boolean(this))
                                                {
                                                   continue loop9;
                                                }
                                                while(true)
                                                {
                                                   §§push(§§pop().x);
                                                   if(_loc6_ || Boolean(param1))
                                                   {
                                                      §§push(§§pop() * §§pop());
                                                      if(!_loc6_)
                                                      {
                                                         break;
                                                      }
                                                      §§push(_loc3_.col2);
                                                      if(!_loc6_)
                                                      {
                                                         break loop14;
                                                      }
                                                      §§push(§§pop().x);
                                                      if(!(_loc7_ && Boolean(this)))
                                                      {
                                                         §§push(this.localCenter);
                                                         if(!(_loc6_ || Boolean(this)))
                                                         {
                                                            break loop13;
                                                         }
                                                         §§push(§§pop().y);
                                                         if(!(_loc6_ || Boolean(_loc3_)))
                                                         {
                                                            break loop12;
                                                         }
                                                         §§push(§§pop() * §§pop());
                                                         if(_loc6_)
                                                         {
                                                            addr02c5:
                                                            §§push(§§pop() + §§pop());
                                                            if(_loc6_)
                                                            {
                                                               break;
                                                            }
                                                            break loop6;
                                                         }
                                                      }
                                                      §§goto(addr031f);
                                                   }
                                                   §§goto(addr02c5);
                                                }
                                                §§push(§§pop() - §§pop());
                                                if(!(_loc6_ || Boolean(param2)))
                                                {
                                                   break loop5;
                                                }
                                                §§pop().x = §§pop();
                                                if(_loc7_ && Boolean(_loc3_))
                                                {
                                                   break loop4;
                                                }
                                                §§push(param1.position);
                                             }
                                             §§push(param1.position);
                                             break loop11;
                                          }
                                          §§goto(addr0329);
                                       }
                                       §§goto(addr0349);
                                    }
                                    §§goto(addr034b);
                                 }
                                 §§push(§§pop().y);
                                 if(_loc6_ || Boolean(_loc3_))
                                 {
                                    §§push(_loc3_.col1);
                                    break;
                                 }
                                 break loop5;
                              }
                              §§push(§§pop().y);
                              if(_loc6_ || Boolean(this))
                              {
                                 break loop6;
                              }
                              §§goto(addr0326);
                           }
                           loop9:
                           while(true)
                           {
                              while(true)
                              {
                                 §§push(§§pop().x);
                                 if(!_loc7_)
                                 {
                                    addr031f:
                                    §§push(§§pop() * §§pop());
                                    if(!_loc6_)
                                    {
                                       break;
                                    }
                                    §§push(_loc3_.col2.y);
                                    if(!(_loc6_ || Boolean(this)))
                                    {
                                       break loop9;
                                    }
                                 }
                                 addr034b:
                                 addr0349:
                                 §§push(§§pop() * this.localCenter.y);
                                 break loop9;
                              }
                              §§push(§§pop() - §§pop());
                              break loop5;
                           }
                           §§push(§§pop() + §§pop());
                           break loop10;
                        }
                        §§push(this.localCenter);
                        break loop7;
                     }
                     §§pop().y = §§pop();
                     break;
                  }
               }
               break loop4;
            }
            §§push(param1.R);
            break loop2;
         }
         break loop1;
      }
      
      public function Advance(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:* = NaN;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  §§push(this.t0);
                  if(!(_loc3_ && _loc3_))
                  {
                     §§push(param1);
                     if(!_loc4_)
                     {
                        break;
                     }
                     §§push(§§pop() < §§pop());
                     if(!_loc4_)
                     {
                        break loop1;
                     }
                     var _temp_14:* = §§pop();
                     §§push(_temp_14);
                     if(!_temp_14)
                     {
                        break loop1;
                     }
                     if(_loc3_)
                     {
                        break loop1;
                     }
                     §§pop();
                     §§push(1 - this.t0);
                     if(!_loc4_)
                     {
                        break loop0;
                     }
                  }
                  §§push(§§pop() > Number.MIN_VALUE);
                  break loop1;
               }
               §§goto(addr007e);
            }
            if(!§§pop())
            {
               break loop2;
            }
            §§push(param1);
            if(!(_loc3_ && Boolean(this)))
            {
               §§push(this.t0);
               if(!_loc4_)
               {
                  break loop14;
               }
               §§push(§§pop() - §§pop());
               if(_loc4_)
               {
                  break;
               }
            }
            continue loop12;
         }
         addr007e:
         §§push(§§pop() / (1 - this.t0));
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            §§push(Number(§§pop()));
         }
         _loc2_ = §§pop();
         loop2:
         while(true)
         {
            loop3:
            while(true)
            {
               loop4:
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
                                    while(true)
                                    {
                                       §§push(this.c0);
                                       if(!_loc3_)
                                       {
                                          §§push(1);
                                          if(_loc3_)
                                          {
                                             break;
                                          }
                                          §§push(_loc2_);
                                          if(!_loc4_)
                                          {
                                             break loop12;
                                          }
                                          §§push(§§pop() - §§pop());
                                          if(!(_loc3_ && _loc3_))
                                          {
                                             §§push(this.c0);
                                             if(!_loc4_)
                                             {
                                                break loop11;
                                             }
                                             §§push(§§pop().x);
                                             if(_loc3_ && Boolean(_loc2_))
                                             {
                                                break loop10;
                                             }
                                             §§push(§§pop() * §§pop());
                                             if(!(_loc4_ || Boolean(param1)))
                                             {
                                                break loop9;
                                             }
                                             §§push(_loc2_);
                                             if(_loc4_ || Boolean(param1))
                                             {
                                                §§push(this.c);
                                                if(!_loc4_)
                                                {
                                                   break loop8;
                                                }
                                                §§push(§§pop().x);
                                                if(!_loc4_)
                                                {
                                                   break loop7;
                                                }
                                                §§push(§§pop() * §§pop());
                                                if(!_loc4_)
                                                {
                                                   break loop4;
                                                }
                                             }
                                             §§push(§§pop() + §§pop());
                                             if(_loc3_)
                                             {
                                                break loop3;
                                             }
                                          }
                                          §§pop().x = §§pop();
                                          if(!(_loc4_ || Boolean(param1)))
                                          {
                                             break loop2;
                                          }
                                          §§push(this.c0);
                                       }
                                       §§push(1);
                                       break;
                                    }
                                    §§push(_loc2_);
                                    break;
                                 }
                                 §§push(§§pop() - §§pop());
                                 if(!(_loc3_ && Boolean(param1)))
                                 {
                                    break loop9;
                                 }
                                 break loop3;
                              }
                              §§goto(addr013d);
                           }
                           §§push(§§pop() * §§pop());
                           if(_loc3_)
                           {
                              break loop3;
                           }
                           §§push(_loc2_);
                           if(!_loc3_)
                           {
                              break loop4;
                           }
                           §§goto(addr0157);
                        }
                        addr013d:
                        §§push(this.c0.y);
                        if(_loc4_)
                        {
                           break loop10;
                        }
                        break loop4;
                     }
                     §§goto(addr0154);
                  }
                  addr0157:
                  §§push(§§pop() + §§pop() * §§pop());
                  break loop3;
               }
               addr0154:
               §§push(this.c.y);
               break loop7;
            }
            §§pop().y = §§pop();
            if(!_loc3_)
            {
               loop5:
               while(true)
               {
                  while(true)
                  {
                     §§push(this);
                     §§push(1 - _loc2_);
                     if(!(_loc3_ && _loc3_))
                     {
                        §§push(this.a0);
                        if(_loc3_)
                        {
                           break;
                        }
                        §§push(§§pop() * §§pop());
                        if(!(_loc4_ || _loc3_))
                        {
                           break loop5;
                        }
                     }
                     §§push(_loc2_);
                     if(!(_loc3_ && Boolean(param1)))
                     {
                        §§push(§§pop() * this.a);
                     }
                     break;
                  }
                  §§push(§§pop() + §§pop());
                  break;
               }
               §§pop().a0 = §§pop();
            }
            this.t0 = param1;
            break;
         }
      }
   }
}

