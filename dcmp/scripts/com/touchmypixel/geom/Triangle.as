package com.touchmypixel.geom
{
   public class Triangle
   {
      
      public var x:Array;
      
      public var y:Array;
      
      public function Triangle(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number, param6:Number)
      {
         var _temp_1:* = true;
         var _loc13_:Boolean = false;
         var _loc14_:Boolean = _temp_1;
         if(!(_loc13_ && Boolean(param3)))
         {
            this.x = new Array();
            while(true)
            {
               if(_loc14_)
               {
                  this.y = new Array();
                  if(_loc13_ && Boolean(param2))
                  {
                     break;
                  }
               }
               super();
               break;
            }
         }
         while(true)
         {
            §§push(param3);
            if(_loc14_ || Boolean(param3))
            {
               §§push(§§pop() - param1);
               if(!(_loc14_ || Boolean(param1)))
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
            §§push(param5);
            if(_loc14_ || Boolean(this))
            {
               §§push(§§pop() - param1);
               if(_loc13_ && Boolean(param3))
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
            §§push(param4);
            if(_loc14_)
            {
               §§push(§§pop() - param2);
               if(!_loc14_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc9_:* = §§pop();
         §§push(param6);
         if(!_loc13_)
         {
            §§push(§§pop() - param2);
            if(!(_loc13_ && Boolean(param3)))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc10_:* = §§pop();
         loop4:
         while(true)
         {
            while(true)
            {
               §§push(_loc7_);
               if(_loc14_)
               {
                  §§push(_loc10_);
                  if(_loc13_)
                  {
                     break;
                  }
                  §§push(§§pop() * §§pop());
                  if(!(_loc14_ || Boolean(param2)))
                  {
                     break loop4;
                  }
               }
               §§push(_loc8_);
               if(!(_loc13_ && Boolean(param1)))
               {
                  §§push(§§pop() * _loc9_);
                  if(!_loc13_)
                  {
                     break;
                  }
               }
               continue loop12;
            }
            §§push(§§pop() - §§pop());
            if(!_loc13_)
            {
               break;
            }
            §§goto(addr00ff);
         }
         addr00ff:
         var _temp_9:* = Number(§§pop());
         loop6:
         while(true)
         {
            loop7:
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
                        var _loc11_:Number = §§pop();
                        var _loc12_:Boolean = _loc11_ > 0;
                        if(_loc12_)
                        {
                           §§push(this.x);
                           if(_loc14_)
                           {
                              §§pop()[0] = param1;
                              §§push(this.x);
                              if(_loc13_ && Boolean(param3))
                              {
                                 break;
                              }
                              §§pop()[1] = param3;
                              if(!(_loc14_ || Boolean(param3)))
                              {
                                 break loop12;
                              }
                              §§push(this.x);
                              if(_loc13_)
                              {
                                 addr01b4:
                                 §§push(0);
                                 if(_loc14_)
                                 {
                                    §§push(param1);
                                    if(!(_loc13_ && Boolean(param3)))
                                    {
                                       break loop11;
                                    }
                                    break loop7;
                                 }
                                 break loop6;
                              }
                           }
                           §§push(2);
                           §§push(param5);
                           if(!(_loc14_ || Boolean(this)))
                           {
                              continue loop9;
                           }
                           §§pop()[§§pop()] = §§pop();
                           this.y[0] = param2;
                           §§push(this.y);
                           if(_loc14_)
                           {
                              while(true)
                              {
                                 §§push(1);
                                 if(_loc14_ || Boolean(param3))
                                 {
                                    §§push(param4);
                                    if(!_loc14_)
                                    {
                                       continue loop9;
                                    }
                                    §§pop()[§§pop()] = §§pop();
                                    §§push(this.y);
                                    if(_loc13_)
                                    {
                                       break;
                                    }
                                    §§push(2);
                                 }
                                 §§push(param6);
                                 if(!_loc13_)
                                 {
                                    §§pop()[§§pop()] = §§pop();
                                    break loop8;
                                 }
                                 break loop11;
                              }
                              §§goto(addr0205);
                           }
                           else
                           {
                              §§goto(addr0214);
                           }
                        }
                        else
                        {
                           §§push(this.x);
                        }
                        §§goto(addr01b4);
                     }
                     §§goto(addr024e);
                  }
                  §§goto(addr01f4);
               }
               §§pop()[§§pop()] = §§pop();
               §§push(this.x);
               §§push(1);
               §§push(param5);
               if(!(_loc13_ && Boolean(param1)))
               {
                  break;
               }
               §§goto(addr0217);
            }
            §§pop()[§§pop()] = §§pop();
            if(!(_loc13_ && Boolean(param1)))
            {
               addr01f4:
               §§push(this.x);
               if(_loc14_ || Boolean(param2))
               {
                  addr0205:
                  §§push(2);
                  break;
               }
               §§goto(addr0223);
            }
            §§goto(addr024b);
         }
         §§pop()[§§pop()] = param3;
         loop8:
         while(true)
         {
            loop9:
            while(true)
            {
               while(true)
               {
                  if(_loc14_)
                  {
                     addr0217:
                     this.y[0] = param2;
                     addr0214:
                     §§push(this.y);
                     if(!_loc14_)
                     {
                        break;
                     }
                     §§push(1);
                     if(!_loc14_)
                     {
                        break loop9;
                     }
                     §§pop()[§§pop()] = param6;
                     if(!(_loc14_ || Boolean(param1)))
                     {
                        break loop8;
                     }
                  }
                  addr024b:
                  §§push(this.y);
                  break;
               }
               addr024e:
               §§push(2);
               break;
            }
            §§pop()[§§pop()] = param4;
            break;
         }
      }
      
      public function isInside(param1:Number, param2:Number) : Boolean
      {
         var _temp_1:* = true;
         var _loc17_:Boolean = false;
         var _loc18_:Boolean = _temp_1;
         §§push(param1);
         if(!_loc17_)
         {
            §§push(§§pop() - this.x[0]);
            if(!(_loc17_ && Boolean(param1)))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc3_:* = §§pop();
         while(true)
         {
            §§push(param2);
            if(_loc18_)
            {
               §§push(§§pop() - this.y[0]);
               if(!_loc18_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc4_:* = §§pop();
         §§push(this.x[1] - this.x[0]);
         if(_loc18_)
         {
            §§push(Number(§§pop()));
         }
         var _loc5_:* = §§pop();
         §§push(this.y[1] - this.y[0]);
         if(!_loc17_)
         {
            §§push(Number(§§pop()));
         }
         var _loc6_:* = §§pop();
         §§push(this.x[2] - this.x[0]);
         if(!(_loc17_ && Boolean(this)))
         {
            §§push(Number(§§pop()));
         }
         var _loc7_:* = §§pop();
         §§push(this.y[2] - this.y[0]);
         if(!(_loc17_ && Boolean(this)))
         {
            §§push(Number(§§pop()));
         }
         var _loc8_:* = §§pop();
         loop1:
         while(true)
         {
            while(true)
            {
               §§push(_loc7_);
               if(!(_loc17_ && Boolean(_loc3_)))
               {
                  §§push(_loc7_);
                  if(_loc17_ && Boolean(param2))
                  {
                     break;
                  }
                  §§push(§§pop() * §§pop());
                  if(_loc17_)
                  {
                     break loop1;
                  }
               }
               §§push(_loc8_);
               if(!_loc17_)
               {
                  §§push(§§pop() * _loc8_);
               }
               break;
            }
            §§push(§§pop() + §§pop());
            if(_loc18_)
            {
               §§push(Number(§§pop()));
            }
            break;
         }
         var _loc9_:* = §§pop();
         §§push(_loc7_);
         if(!(_loc17_ && Boolean(param2)))
         {
            loop3:
            while(true)
            {
               while(true)
               {
                  §§push(_loc5_);
                  if(!(_loc17_ && Boolean(this)))
                  {
                     §§push(§§pop() * §§pop());
                     if(_loc17_ && Boolean(_loc3_))
                     {
                        break;
                     }
                     §§push(_loc8_);
                     if(!_loc18_)
                     {
                        break loop3;
                     }
                  }
                  §§push(§§pop() * _loc6_);
                  break loop3;
               }
            }
            §§push(§§pop() + §§pop());
            if(!(_loc17_ && Boolean(this)))
            {
               §§push(Number(§§pop()));
            }
            break loop4;
         }
         var _loc10_:* = §§pop();
         §§push(_loc7_);
         if(_loc18_ || Boolean(param1))
         {
            while(true)
            {
               §§push(_loc3_);
               if(_loc18_)
               {
                  §§push(§§pop() * §§pop());
                  if(!(_loc18_ || Boolean(this)))
                  {
                     break;
                  }
                  §§push(_loc8_);
                  if(_loc18_)
                  {
                     §§push(§§pop() * _loc4_);
                  }
               }
               §§push(§§pop() + §§pop());
               if(!(_loc17_ && Boolean(this)))
               {
                  §§push(Number(§§pop()));
               }
               break;
            }
         }
         var _loc11_:* = §§pop();
         loop6:
         while(true)
         {
            while(true)
            {
               §§push(_loc5_);
               if(!_loc17_)
               {
                  §§push(_loc5_);
                  if(_loc17_)
                  {
                     break;
                  }
                  §§push(§§pop() * §§pop());
                  if(_loc17_)
                  {
                     break loop6;
                  }
               }
               §§push(_loc6_);
               if(!(_loc17_ && Boolean(this)))
               {
                  break;
               }
               addr01c6:
               §§push(§§pop() + §§pop());
               if(_loc18_)
               {
                  §§push(Number(§§pop()));
               }
               break loop6;
            }
            §§goto(addr01c6);
         }
         var _loc12_:* = §§pop();
         loop8:
         while(true)
         {
            §§push(_loc5_);
            if(_loc18_)
            {
               while(true)
               {
                  §§push(_loc3_);
                  if(_loc18_)
                  {
                     §§push(§§pop() * §§pop());
                     if(_loc17_ && Boolean(param2))
                     {
                        break loop8;
                     }
                     §§push(_loc6_);
                     if(_loc17_)
                     {
                        break;
                     }
                  }
                  §§push(§§pop() * _loc4_);
                  break;
               }
               §§push(§§pop() + §§pop());
               if(_loc17_ && Boolean(this))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc13_:* = §§pop();
         §§push(1);
         §§push(_loc9_);
         if(!(_loc17_ && Boolean(param2)))
         {
            while(true)
            {
               §§push(_loc12_);
               if(!(_loc17_ && Boolean(_loc3_)))
               {
                  §§push(§§pop() * §§pop());
                  if(_loc17_)
                  {
                     break;
                  }
                  §§push(_loc10_);
                  if(!_loc17_)
                  {
                     §§push(§§pop() * _loc10_);
                  }
               }
               §§push(§§pop() - §§pop());
               break;
            }
         }
         §§push(§§pop() / §§pop());
         if(_loc18_)
         {
            §§push(Number(§§pop()));
         }
         var _loc14_:* = §§pop();
         §§push(_loc12_);
         if(!(_loc17_ && Boolean(this)))
         {
            loop11:
            while(true)
            {
               while(true)
               {
                  §§push(_loc11_);
                  if(!_loc17_)
                  {
                     §§push(§§pop() * §§pop());
                     if(!(_loc18_ || Boolean(this)))
                     {
                        break;
                     }
                     §§push(_loc10_);
                     if(!_loc17_)
                     {
                        §§push(§§pop() * _loc13_);
                        if(!(_loc18_ || Boolean(param1)))
                        {
                           break loop11;
                        }
                     }
                  }
                  §§push(§§pop() - §§pop());
                  if(!_loc17_)
                  {
                     break;
                  }
               }
               §§push(_loc14_);
               break;
            }
            §§push(§§pop() * §§pop());
            if(!(_loc17_ && Boolean(this)))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc15_:* = §§pop();
         §§push(_loc9_);
         if(_loc18_)
         {
            loop13:
            while(true)
            {
               loop14:
               while(true)
               {
                  §§push(_loc13_);
                  if(_loc18_)
                  {
                     §§push(§§pop() * §§pop());
                     if(_loc17_)
                     {
                        break;
                     }
                     §§push(_loc10_);
                     if(!(_loc18_ || Boolean(_loc3_)))
                     {
                        break loop13;
                     }
                     §§push(§§pop() * _loc11_);
                     if(!(_loc18_ || Boolean(param1)))
                     {
                        break loop13;
                     }
                  }
                  while(true)
                  {
                     §§push(§§pop() - §§pop());
                     if(_loc18_)
                     {
                        break loop14;
                     }
                     §§goto(addr02f5);
                  }
               }
               §§push(_loc14_);
               break;
            }
            §§push(§§pop() * §§pop());
            if(!(_loc17_ && Boolean(param1)))
            {
               addr02f5:
               §§push(Number(§§pop()));
            }
         }
         var _loc16_:* = §§pop();
         loop16:
         while(true)
         {
            loop17:
            while(true)
            {
               loop18:
               while(true)
               {
                  if(!(_loc17_ && Boolean(this)))
                  {
                     §§push(_loc15_);
                     if(!(_loc17_ && Boolean(param2)))
                     {
                        §§push(0);
                        if(!_loc17_)
                        {
                           §§push(§§pop() >= §§pop());
                           if(!_loc17_)
                           {
                              var _temp_26:* = §§pop();
                              loop19:
                              while(true)
                              {
                                 while(true)
                                 {
                                    §§push(_temp_26);
                                    §§push(_temp_26);
                                    if(!_loc17_)
                                    {
                                       if(§§pop())
                                       {
                                          if(_loc18_)
                                          {
                                             §§pop();
                                             if(_loc17_)
                                             {
                                                break;
                                             }
                                             §§push(_loc16_);
                                             if(!_loc18_)
                                             {
                                                break loop18;
                                             }
                                             §§push(0);
                                             if(!(_loc18_ || Boolean(param2)))
                                             {
                                                break loop17;
                                             }
                                             §§push(§§pop() >= §§pop());
                                             if(!(_loc18_ || Boolean(_loc3_)))
                                             {
                                                break loop19;
                                             }
                                          }
                                       }
                                       var _temp_29:* = §§pop();
                                       §§push(_temp_29);
                                       §§push(_temp_29);
                                    }
                                    if(§§pop())
                                    {
                                       if(_loc18_)
                                       {
                                          break loop19;
                                       }
                                    }
                                    break loop16;
                                 }
                              }
                              §§pop();
                              break loop20;
                           }
                           break loop16;
                        }
                        break loop17;
                     }
                     break;
                  }
                  §§push(_loc15_);
                  if(!_loc17_)
                  {
                     §§push(§§pop() + _loc16_);
                  }
                  break;
               }
               §§push(1);
               break;
            }
            return §§pop() <= §§pop();
         }
         return §§pop();
      }
   }
}

