package Box2D.Common.Math
{
   public class b2Mat22
   {
      
      public var col1:b2Vec2;
      
      public var col2:b2Vec2;
      
      public function b2Mat22(param1:Number = 0, param2:b2Vec2 = null, param3:b2Vec2 = null)
      {
         §§push(false);
         var _loc6_:Boolean = true;
         var _loc7_:* = §§pop();
         var _loc4_:* = NaN;
         var _loc5_:* = NaN;
         if(!(_loc7_ && Boolean(param1)))
         {
            this.col1 = new b2Vec2();
         }
         this.col2 = new b2Vec2();
         super();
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
                     if(_loc6_ || Boolean(this))
                     {
                        §§push(param2 == null);
                        if(!(_loc7_ && Boolean(this)))
                        {
                           loop4:
                           while(true)
                           {
                              while(true)
                              {
                                 §§push(!§§pop());
                                 if(!(_loc7_ && Boolean(this)))
                                 {
                                    var _temp_6:* = §§pop();
                                    §§push(_temp_6);
                                    if(!_temp_6)
                                    {
                                       break;
                                    }
                                    if(!(_loc6_ || Boolean(param3)))
                                    {
                                       break loop4;
                                    }
                                 }
                                 §§pop();
                                 §§push(param3 == null);
                                 if(_loc6_ || Boolean(param1))
                                 {
                                    break loop4;
                                 }
                                 break;
                              }
                           }
                           §§push(!§§pop());
                           break loop5;
                        }
                        while(true)
                        {
                           if(§§pop())
                           {
                              if(_loc7_ && Boolean(param2))
                              {
                                 break;
                              }
                              §§push(this.col1);
                              if(!_loc6_)
                              {
                                 break loop1;
                              }
                              §§pop().SetV(param2);
                              §§push(this.col2);
                              if(_loc7_)
                              {
                                 break loop3;
                              }
                              §§pop().SetV(param3);
                              if(!(_loc7_ && Boolean(param1)))
                              {
                                 break loop2;
                              }
                              addr00f5:
                              §§push(Math.sin(param1));
                           }
                           else
                           {
                              §§push(Math.cos(param1));
                              if(!(_loc7_ && Boolean(this)))
                              {
                                 _loc4_ = §§pop();
                                 §§goto(addr00f5);
                              }
                           }
                           _loc5_ = §§pop();
                           §§push(this.col1);
                           if(!(_loc7_ && Boolean(param1)))
                           {
                              §§push(_loc4_);
                              if(!_loc7_)
                              {
                                 §§pop().x = §§pop();
                                 break;
                              }
                              break loop0;
                           }
                           break loop1;
                        }
                     }
                     §§push(this.col2);
                     if(!_loc6_)
                     {
                        break;
                     }
                     §§push(_loc5_);
                     if(!_loc7_)
                     {
                        §§push(-§§pop());
                        if(_loc6_)
                        {
                           §§pop().x = §§pop();
                           if(!(_loc7_ && Boolean(param1)))
                           {
                              §§push(this.col1);
                              break loop1;
                           }
                           break loop2;
                        }
                     }
                     §§goto(addr016b);
                  }
                  §§goto(addr0169);
               }
               §§goto(addr016d);
            }
            §§push(_loc5_);
            break;
         }
         §§pop().y = §§pop();
         if(_loc6_ || Boolean(param3))
         {
            addr016b:
            this.col2.y = _loc4_;
            addr0169:
         }
         addr016d:
      }
      
      public function Set(param1:Number) : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         var _loc2_:* = NaN;
         while(true)
         {
            if(!(_loc5_ && Boolean(_loc3_)))
            {
               §§push(Math.cos(param1));
               if(!(_loc4_ || Boolean(_loc3_)))
               {
                  break;
               }
               _loc2_ = §§pop();
            }
            §§push(Math.sin(param1));
            break;
         }
         var _loc3_:* = §§pop();
         loop1:
         while(true)
         {
            loop2:
            while(true)
            {
               loop3:
               while(true)
               {
                  if(!_loc5_)
                  {
                     while(true)
                     {
                        §§push(this.col1);
                        if(_loc4_ || Boolean(this))
                        {
                           §§push(_loc2_);
                           if(_loc5_ && Boolean(_loc2_))
                           {
                              break;
                           }
                           §§pop().x = §§pop();
                           if(!_loc5_)
                           {
                              §§push(this.col2);
                              if(_loc5_ && Boolean(_loc2_))
                              {
                                 break loop3;
                              }
                              §§push(_loc3_);
                              if(_loc5_ && Boolean(param1))
                              {
                                 break loop2;
                              }
                              §§push(-§§pop());
                              if(_loc5_)
                              {
                                 break loop2;
                              }
                              §§pop().x = §§pop();
                              if(_loc5_ && Boolean(_loc3_))
                              {
                                 break loop1;
                              }
                           }
                           §§push(this.col1);
                        }
                        §§push(_loc3_);
                        break;
                     }
                     §§pop().y = §§pop();
                     if(_loc5_ && Boolean(_loc2_))
                     {
                        break loop1;
                     }
                  }
                  §§push(this.col2);
                  break;
               }
               §§push(_loc2_);
               break;
            }
            §§pop().y = §§pop();
            break;
         }
      }
      
      public function SetVV(param1:b2Vec2, param2:b2Vec2) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         while(true)
         {
            if(_loc4_ || Boolean(param2))
            {
               this.col1.SetV(param1);
               if(!_loc4_)
               {
                  break;
               }
            }
            this.col2.SetV(param2);
            break;
         }
      }
      
      public function Copy() : b2Mat22
      {
         return new b2Mat22(0,this.col1,this.col2);
      }
      
      public function SetM(param1:b2Mat22) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(!_loc2_)
            {
               this.col1.SetV(param1.col1);
               if(_loc2_)
               {
                  break;
               }
            }
            this.col2.SetV(param1.col2);
            break;
         }
      }
      
      public function AddM(param1:b2Mat22) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            loop1:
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
                           while(true)
                           {
                              if(!(_loc2_ && Boolean(this)))
                              {
                                 §§push(this.col1);
                                 if(_loc2_ && Boolean(param1))
                                 {
                                    break;
                                 }
                                 §§push(this.col1);
                                 if(!(_loc3_ || Boolean(this)))
                                 {
                                    break loop11;
                                 }
                                 §§push(§§pop().x);
                                 if(_loc2_ && Boolean(this))
                                 {
                                    break loop10;
                                 }
                                 §§push(param1.col1);
                                 if(_loc2_ && Boolean(param1))
                                 {
                                    break loop9;
                                 }
                                 §§push(§§pop().x);
                                 if(_loc2_)
                                 {
                                    break loop8;
                                 }
                                 §§push(§§pop() + §§pop());
                                 if(_loc2_)
                                 {
                                    break loop1;
                                 }
                                 §§pop().x = §§pop();
                                 if(!_loc3_)
                                 {
                                    continue loop6;
                                 }
                              }
                              §§push(this.col1);
                              break;
                           }
                           §§push(this.col1);
                           break;
                        }
                        §§push(§§pop().y);
                        if(!_loc2_)
                        {
                           break loop1;
                        }
                        break;
                     }
                     §§goto(addr0093);
                  }
                  §§goto(addr0090);
               }
               addr0093:
               §§pop().y = §§pop() + §§pop();
               if(!_loc2_)
               {
                  continue loop6;
               }
               §§goto(addr00d5);
            }
            addr0090:
            §§push(param1.col1.y);
            break loop8;
         }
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
                     loop6:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(this.col2);
                           if(!_loc2_)
                           {
                              §§push(this.col2);
                              if(!_loc3_)
                              {
                                 break;
                              }
                              §§push(§§pop().x);
                              if(_loc2_)
                              {
                                 break loop6;
                              }
                              §§push(param1.col2);
                              if(_loc2_ && _loc2_)
                              {
                                 break loop5;
                              }
                              §§push(§§pop().x);
                              if(!_loc3_)
                              {
                                 break loop4;
                              }
                              §§push(§§pop() + §§pop());
                              if(!_loc3_)
                              {
                                 break loop3;
                              }
                              §§pop().x = §§pop();
                              if(_loc2_)
                              {
                                 break loop2;
                              }
                              §§push(this.col2);
                           }
                           §§push(this.col2);
                           break;
                        }
                        §§push(§§pop().y);
                        if(_loc3_ || _loc2_)
                        {
                           break;
                        }
                        break loop3;
                     }
                     §§push(param1.col2);
                     break;
                  }
                  §§push(§§pop().y);
                  break;
               }
               §§push(§§pop() + §§pop());
               break;
            }
            §§pop().y = §§pop();
            break;
         }
      }
      
      public function SetIdentity() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(!(_loc1_ && _loc2_))
               {
                  §§push(this.col1);
                  if(_loc1_)
                  {
                     break;
                  }
                  §§pop().x = 1;
                  if(_loc1_ && _loc2_)
                  {
                     break loop0;
                  }
               }
               §§push(this.col2);
               if(_loc2_ || _loc2_)
               {
                  §§pop().x = 0;
                  if(_loc2_)
                  {
                     §§push(this.col1);
                     break;
                  }
                  break loop0;
               }
               §§goto(addr0073);
            }
            §§pop().y = 0;
            if(_loc2_)
            {
               break;
            }
            §§goto(addr0077);
         }
         addr0073:
         this.col2.y = 1;
         addr0077:
      }
      
      public function SetZero() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!_loc1_)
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
                     while(true)
                     {
                        §§push(this.col1);
                        if(_loc2_)
                        {
                           §§push(0);
                           if(!(_loc2_ || _loc2_))
                           {
                              break;
                           }
                           §§pop().x = §§pop();
                           if(_loc2_ || _loc1_)
                           {
                              §§push(this.col2);
                              if(_loc1_ && Boolean(this))
                              {
                                 break loop2;
                              }
                              §§push(0);
                              if(_loc1_ && Boolean(this))
                              {
                                 break loop1;
                              }
                              §§pop().x = §§pop();
                              if(_loc1_ && Boolean(this))
                              {
                                 break loop0;
                              }
                           }
                           §§push(this.col1);
                        }
                        §§push(0);
                        break;
                     }
                     §§pop().y = §§pop();
                     if(_loc2_ || _loc2_)
                     {
                        §§push(this.col2);
                        break;
                     }
                     break loop0;
                  }
                  §§push(0);
                  break;
               }
               §§pop().y = §§pop();
               break;
            }
         }
         break loop0;
      }
      
      public function GetAngle() : Number
      {
         return Math.atan2(this.col1.y,this.col1.x);
      }
      
      public function Invert(param1:b2Mat22) : b2Mat22
      {
         var _temp_1:* = true;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = _temp_1;
         var _loc2_:* = NaN;
         var _loc4_:* = NaN;
         var _loc6_:* = NaN;
         while(true)
         {
            if(!_loc7_)
            {
               §§push(this.col1.x);
               if(_loc8_ || Boolean(_loc2_))
               {
                  §§push(Number(§§pop()));
                  if(!(_loc8_ || Boolean(this)))
                  {
                     break;
                  }
               }
               _loc2_ = §§pop();
            }
            §§push(this.col2.x);
            if(!(_loc7_ && Boolean(_loc2_)))
            {
               break;
            }
            addr005c:
            var _loc3_:* = §§pop();
            while(true)
            {
               if(_loc8_ || Boolean(_loc2_))
               {
                  §§push(this.col1.y);
                  if(_loc8_)
                  {
                     §§push(Number(§§pop()));
                     if(_loc7_ && Boolean(_loc3_))
                     {
                        break;
                     }
                  }
                  _loc4_ = §§pop();
               }
               §§push(this.col2.y);
               if(!(_loc7_ && Boolean(_loc2_)))
               {
                  §§push(Number(§§pop()));
               }
               break;
            }
            var _loc5_:* = §§pop();
            loop2:
            while(true)
            {
               while(true)
               {
                  §§push(_loc2_);
                  if(_loc8_)
                  {
                     §§push(_loc5_);
                     if(_loc7_ && Boolean(_loc3_))
                     {
                        break;
                     }
                     §§push(§§pop() * §§pop());
                     if(!_loc8_)
                     {
                        break loop2;
                     }
                  }
                  §§push(_loc3_);
                  if(_loc8_)
                  {
                     §§push(§§pop() * _loc4_);
                  }
                  break;
               }
               while(true)
               {
                  §§push(§§pop() - §§pop());
                  if(!_loc7_)
                  {
                     break loop2;
                  }
                  §§goto(addr00e6);
               }
               §§goto(addr00fc);
            }
            addr00fc:
            §§push(Number(§§pop()));
            if(_loc8_ || Boolean(param1))
            {
               addr00e6:
               _loc6_ = §§pop();
               §§push(1 / _loc6_);
               if(_loc8_ || Boolean(this))
               {
                  §§push(Number(§§pop()));
               }
            }
            _loc6_ = §§pop();
            if(_loc8_ || Boolean(this))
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
                                    §§push(param1.col1);
                                    if(_loc8_)
                                    {
                                       §§push(_loc6_);
                                       if(_loc7_)
                                       {
                                          break;
                                       }
                                       §§push(_loc5_);
                                       if(_loc7_ && Boolean(param1))
                                       {
                                          break loop9;
                                       }
                                       §§push(§§pop() * §§pop());
                                       if(_loc7_ && Boolean(_loc3_))
                                       {
                                          break loop8;
                                       }
                                       §§pop().x = §§pop();
                                       §§push(param1.col2);
                                       if(_loc7_)
                                       {
                                          break loop7;
                                       }
                                       §§push(_loc6_);
                                       if(!_loc8_)
                                       {
                                          break loop5;
                                       }
                                       §§push(-§§pop());
                                       if(_loc7_ && Boolean(param1))
                                       {
                                          break loop5;
                                       }
                                       §§push(_loc3_);
                                       if(_loc7_)
                                       {
                                          break loop6;
                                       }
                                       §§push(§§pop() * §§pop());
                                       if(_loc7_ && Boolean(this))
                                       {
                                          break loop5;
                                       }
                                       §§pop().x = §§pop();
                                       if(_loc7_ && Boolean(this))
                                       {
                                          break loop4;
                                       }
                                       §§push(param1.col1);
                                    }
                                    §§push(_loc6_);
                                    if(!(_loc7_ && Boolean(_loc2_)))
                                    {
                                       §§push(-§§pop());
                                       if(!_loc7_)
                                       {
                                          break loop8;
                                       }
                                       break;
                                    }
                                    break loop8;
                                 }
                                 §§pop().y = §§pop();
                                 if(!_loc7_)
                                 {
                                    §§push(param1.col2);
                                    break loop7;
                                 }
                                 break loop4;
                              }
                              §§push(§§pop() * §§pop());
                              break loop10;
                           }
                           §§push(_loc4_);
                           break loop9;
                        }
                        §§push(_loc6_);
                        if(!(_loc7_ && Boolean(_loc3_)))
                        {
                           §§push(_loc2_);
                           break;
                        }
                        break loop5;
                     }
                     §§push(§§pop() * §§pop());
                     break;
                  }
                  §§pop().y = §§pop();
                  break;
               }
            }
            break loop4;
         }
         §§goto(addr005c);
      }
      
      public function Solve(param1:b2Vec2, param2:Number, param3:Number) : b2Vec2
      {
         var _temp_1:* = true;
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = _temp_1;
         §§push(this.col1.x);
         if(_loc10_ || Boolean(param3))
         {
            §§push(Number(§§pop()));
         }
         var _loc4_:* = §§pop();
         §§push(this.col2.x);
         if(!(_loc9_ && Boolean(param1)))
         {
            §§push(Number(§§pop()));
         }
         var _loc5_:* = §§pop();
         §§push(this.col1.y);
         if(!(_loc9_ && Boolean(param1)))
         {
            §§push(Number(§§pop()));
         }
         var _loc6_:* = §§pop();
         §§push(this.col2.y);
         if(!(_loc9_ && Boolean(param3)))
         {
            §§push(Number(§§pop()));
         }
         var _loc7_:* = §§pop();
         §§push(_loc4_);
         if(!_loc9_)
         {
            loop0:
            while(true)
            {
               while(true)
               {
                  §§push(_loc7_);
                  if(!(_loc9_ && Boolean(param1)))
                  {
                     §§push(§§pop() * §§pop());
                     if(_loc9_ && Boolean(param1))
                     {
                        break;
                     }
                     §§push(_loc5_);
                     if(_loc9_)
                     {
                        break loop0;
                     }
                  }
                  §§push(§§pop() * _loc6_);
                  break loop0;
               }
            }
            §§push(§§pop() - §§pop());
            if(_loc10_)
            {
               §§push(Number(§§pop()));
            }
            break loop1;
         }
         var _loc8_:* = §§pop();
         while(true)
         {
            if(!_loc9_)
            {
               §§push(1 / _loc8_);
               if(_loc10_)
               {
                  §§push(Number(§§pop()));
               }
               _loc8_ = §§pop();
               if(_loc10_)
               {
                  §§push(param1);
                  §§push(_loc8_);
                  if(!(_loc9_ && Boolean(this)))
                  {
                     loop3:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(_loc7_);
                           if(!_loc9_)
                           {
                              §§push(param2);
                              if(_loc9_)
                              {
                                 break;
                              }
                              §§push(§§pop() * §§pop());
                              if(_loc9_ && Boolean(this))
                              {
                                 break loop3;
                              }
                           }
                           §§push(_loc5_);
                           if(!(_loc9_ && Boolean(param1)))
                           {
                              §§push(§§pop() * param3);
                           }
                           break;
                        }
                        §§push(§§pop() - §§pop());
                        break;
                     }
                  }
                  §§pop().x = §§pop();
                  if(_loc9_)
                  {
                     break;
                  }
               }
            }
            §§push(param1);
            §§push(_loc8_);
            if(_loc10_)
            {
               loop5:
               while(true)
               {
                  while(true)
                  {
                     §§push(_loc4_);
                     if(!(_loc9_ && Boolean(this)))
                     {
                        §§push(param3);
                        if(_loc9_ && Boolean(this))
                        {
                           break;
                        }
                        §§push(§§pop() * §§pop());
                        if(!(_loc10_ || Boolean(param1)))
                        {
                           break loop5;
                        }
                     }
                     §§push(_loc6_);
                     if(_loc10_)
                     {
                        §§push(§§pop() * param2);
                     }
                     break;
                  }
                  §§push(§§pop() - §§pop());
                  break;
               }
            }
            §§pop().y = §§pop();
            break;
         }
         return param1;
      }
      
      public function Abs() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(!(_loc2_ && _loc1_))
            {
               this.col1.Abs();
               if(_loc2_ && _loc1_)
               {
                  break;
               }
            }
            this.col2.Abs();
            break;
         }
      }
   }
}

