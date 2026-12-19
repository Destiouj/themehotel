package Box2D.Collision
{
   import Box2D.Collision.Shapes.*;
   import Box2D.Common.*;
   import Box2D.Common.Math.*;
   
   public class b2Distance
   {
      
      private static var s_p1s:Array;
      
      private static var s_p2s:Array;
      
      private static var s_points:Array;
      
      private static var gPoint:b2Point;
      
      public static var g_GJK_Iterations:int = 0;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      if(_loc1_)
      {
         s_p1s = [new b2Vec2(),new b2Vec2(),new b2Vec2()];
         loop0:
         while(true)
         {
            if(!_loc2_)
            {
               s_p2s = [new b2Vec2(),new b2Vec2(),new b2Vec2()];
               if(!(_loc1_ || Boolean(b2Distance)))
               {
                  break;
               }
            }
            s_points = [new b2Vec2(),new b2Vec2(),new b2Vec2()];
            while(true)
            {
               if(!_loc2_)
               {
                  break loop0;
               }
               addr009f:
               g_GJK_Iterations = 0;
               break;
            }
         }
         gPoint = new b2Point();
         if(!(_loc2_ && Boolean(_loc2_)))
         {
            §§goto(addr009f);
         }
      }
      
      public function b2Distance()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!_loc2_)
         {
            super();
         }
      }
      
      public static function ProcessTwo(param1:b2Vec2, param2:b2Vec2, param3:Array, param4:Array, param5:Array) : int
      {
         var _temp_1:* = true;
         var _loc18_:Boolean = false;
         var _loc19_:Boolean = _temp_1;
         var _loc9_:b2Vec2 = null;
         var _loc10_:b2Vec2 = null;
         var _loc11_:b2Vec2 = null;
         var _loc17_:* = NaN;
         var _loc6_:b2Vec2 = param5[0];
         var _loc7_:b2Vec2 = param5[1];
         var _loc8_:b2Vec2 = param3[0];
         _loc9_ = param3[1];
         _loc10_ = param4[0];
         _loc11_ = param4[1];
         §§push(_loc7_.x);
         if(_loc19_)
         {
            §§push(-§§pop());
            if(!_loc18_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc12_:* = §§pop();
         while(true)
         {
            §§push(_loc7_.y);
            if(!(_loc18_ && Boolean(param2)))
            {
               §§push(-§§pop());
               if(!_loc19_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc13_:* = §§pop();
         §§push(_loc6_.x);
         if(!_loc18_)
         {
            §§push(§§pop() - _loc7_.x);
            if(_loc19_ || Boolean(b2Distance))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc14_:* = §§pop();
         §§push(_loc6_.y);
         if(!(_loc18_ && Boolean(param3)))
         {
            §§push(§§pop() - _loc7_.y);
            if(_loc19_ || Boolean(param1))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc15_:* = §§pop();
         var _loc16_:Number = Math.sqrt(_loc14_ * _loc14_ + _loc15_ * _loc15_);
         loop1:
         while(true)
         {
            while(true)
            {
               §§push(_loc14_);
               if(!(_loc18_ && Boolean(param1)))
               {
                  _loc14_ = §§pop() / _loc16_;
                  if(_loc18_)
                  {
                     break;
                  }
                  §§push(_loc15_);
                  if(_loc18_ && Boolean(param1))
                  {
                     break loop1;
                  }
                  §§push(§§pop() / _loc16_);
               }
               _loc15_ = §§pop();
               §§push(_loc12_ * _loc14_ + _loc13_ * _loc15_);
               if(!(_loc18_ && Boolean(param1)))
               {
                  while(true)
                  {
                     while(true)
                     {
                        §§push(Number(§§pop()));
                        if(_loc19_ || Boolean(param1))
                        {
                           var _temp_15:* = §§pop();
                           §§push(_temp_15);
                           §§push(_temp_15);
                           if(_loc18_ && Boolean(b2Distance))
                           {
                              break;
                           }
                           _loc17_ = §§pop();
                           §§push(§§pop() <= 0);
                           if(!(_loc18_ && Boolean(param1)))
                           {
                              var _temp_18:* = §§pop();
                              §§push(_temp_18);
                              if(_temp_18)
                              {
                                 continue loop6;
                              }
                              if(!(_loc19_ || Boolean(param3)))
                              {
                                 continue loop6;
                              }
                           }
                           §§pop();
                           §§push(_loc16_);
                        }
                        §§push(§§pop() < Number.MIN_VALUE);
                        continue loop6;
                     }
                     §§push(§§pop() / §§pop());
                     break loop1;
                  }
                  loop6:
                  while(true)
                  {
                     while(true)
                     {
                        if(§§pop())
                        {
                           if(!_loc19_)
                           {
                              break;
                           }
                           param1.SetV(_loc9_);
                           if(!_loc19_)
                           {
                              break loop6;
                           }
                           param2.SetV(_loc11_);
                           _loc8_.SetV(_loc9_);
                           _loc10_.SetV(_loc11_);
                           _loc6_.SetV(_loc7_);
                           if(!_loc18_)
                           {
                              §§push(1);
                              if(_loc19_)
                              {
                                 return §§pop();
                              }
                              §§goto(addr02d9);
                           }
                        }
                        §§push(_loc17_);
                        §§push(_loc16_);
                        break loop5;
                     }
                     §§goto(addr01ee);
                  }
                  §§goto(addr02d7);
               }
               §§goto(addr01de);
            }
            §§push(param1);
            §§push(_loc9_.y);
            if(_loc19_ || Boolean(param1))
            {
               §§push(_loc17_);
               if(_loc19_ || Boolean(param2))
               {
                  §§push(_loc8_.y);
                  if(_loc19_ || Boolean(param1))
                  {
                     §§push(§§pop() - _loc9_.y);
                  }
                  §§push(§§pop() * §§pop());
               }
               §§push(§§pop() + §§pop());
            }
            §§pop().y = §§pop();
            if(!_loc18_)
            {
               §§goto(addr026e);
            }
            §§goto(addr029c);
         }
         addr01de:
         _loc17_ = Number(§§pop());
         if(!(_loc18_ && Boolean(param1)))
         {
            addr01ee:
            §§push(param1);
            §§push(_loc9_.x);
            if(_loc19_ || Boolean(param3))
            {
               §§push(_loc17_);
               if(_loc19_ || Boolean(param3))
               {
                  §§push(_loc8_.x);
                  if(_loc19_)
                  {
                     §§push(§§pop() - _loc9_.x);
                  }
                  §§push(§§pop() * §§pop());
               }
               §§push(§§pop() + §§pop());
            }
            §§pop().x = §§pop();
            while(true)
            {
               if(!_loc18_)
               {
                  break loop2;
               }
               addr026e:
               §§push(param2);
               §§push(_loc11_.x);
               if(_loc19_)
               {
                  §§push(_loc17_);
                  if(_loc19_ || Boolean(param2))
                  {
                     §§push(_loc10_.x);
                     if(_loc19_)
                     {
                        §§push(§§pop() - _loc11_.x);
                     }
                     §§push(§§pop() * §§pop());
                  }
                  §§push(§§pop() + §§pop());
               }
               §§pop().x = §§pop();
               break;
            }
         }
         addr029c:
         §§push(param2);
         §§push(_loc11_.y);
         if(_loc19_ || Boolean(param2))
         {
            §§push(_loc17_);
            if(_loc19_)
            {
               §§push(_loc10_.y);
               if(_loc19_)
               {
                  §§push(§§pop() - _loc11_.y);
               }
               §§push(§§pop() * §§pop());
            }
            §§push(§§pop() + §§pop());
         }
         §§pop().y = §§pop();
         addr02d9:
         return 2;
         addr02d7:
      }
      
      public static function ProcessThree(param1:b2Vec2, param2:b2Vec2, param3:Array, param4:Array, param5:Array) : int
      {
         §§push(false);
         var _loc42_:Boolean = true;
         var _loc43_:* = §§pop();
         var _loc6_:b2Vec2 = null;
         var _loc7_:b2Vec2 = null;
         var _loc8_:b2Vec2 = null;
         var _loc9_:b2Vec2 = null;
         var _loc10_:b2Vec2 = null;
         var _loc11_:b2Vec2 = null;
         var _loc12_:b2Vec2 = null;
         var _loc13_:b2Vec2 = null;
         var _loc35_:* = NaN;
         _loc6_ = param5[0];
         _loc7_ = param5[1];
         _loc8_ = param5[2];
         _loc9_ = param3[0];
         _loc10_ = param3[1];
         _loc11_ = param3[2];
         _loc12_ = param4[0];
         _loc13_ = param4[1];
         var _loc14_:b2Vec2 = param4[2];
         §§push(_loc6_.x);
         if(!(_loc43_ && Boolean(param3)))
         {
            §§push(Number(§§pop()));
         }
         var _loc15_:* = §§pop();
         §§push(_loc6_.y);
         if(_loc42_ || Boolean(param3))
         {
            §§push(Number(§§pop()));
         }
         var _loc16_:* = §§pop();
         §§push(_loc7_.x);
         if(_loc42_ || Boolean(param3))
         {
            §§push(Number(§§pop()));
         }
         var _loc17_:* = §§pop();
         §§push(_loc7_.y);
         if(_loc42_)
         {
            §§push(Number(§§pop()));
         }
         var _loc18_:* = §§pop();
         §§push(_loc8_.x);
         if(_loc42_ || Boolean(param1))
         {
            §§push(Number(§§pop()));
         }
         var _loc19_:* = §§pop();
         §§push(_loc8_.y);
         if(!(_loc43_ && Boolean(param2)))
         {
            §§push(Number(§§pop()));
         }
         var _loc20_:* = §§pop();
         §§push(_loc17_);
         if(_loc42_ || Boolean(param2))
         {
            §§push(§§pop() - _loc15_);
            if(!(_loc43_ && Boolean(param2)))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc21_:* = §§pop();
         §§push(_loc18_);
         if(_loc42_ || Boolean(b2Distance))
         {
            §§push(§§pop() - _loc16_);
            if(!(_loc43_ && Boolean(param2)))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc22_:* = §§pop();
         §§push(_loc19_);
         if(_loc42_)
         {
            §§push(§§pop() - _loc15_);
            if(!(_loc43_ && Boolean(b2Distance)))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc23_:* = §§pop();
         §§push(_loc20_);
         if(_loc42_ || Boolean(param2))
         {
            §§push(§§pop() - _loc16_);
            if(!(_loc43_ && Boolean(param3)))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc24_:* = §§pop();
         §§push(_loc19_);
         if(_loc42_)
         {
            §§push(§§pop() - _loc17_);
            if(!(_loc43_ && Boolean(param1)))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc25_:* = §§pop();
         §§push(_loc20_);
         if(!(_loc43_ && Boolean(param1)))
         {
            §§push(§§pop() - _loc18_);
            if(_loc42_ || Boolean(param3))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc26_:* = §§pop();
         §§push(_loc15_);
         if(_loc42_ || Boolean(param2))
         {
            while(true)
            {
               §§push(_loc21_);
               if(_loc42_ || Boolean(param1))
               {
                  §§push(§§pop() * §§pop());
                  if(!(_loc42_ || Boolean(param1)))
                  {
                     break;
                  }
                  §§push(_loc16_);
                  if(_loc42_ || Boolean(b2Distance))
                  {
                     §§push(§§pop() * _loc22_);
                  }
               }
               §§push(§§pop() + §§pop());
               if(!_loc43_)
               {
                  §§push(-§§pop());
                  if(!(_loc43_ && Boolean(param2)))
                  {
                     §§push(Number(§§pop()));
                  }
               }
               break;
            }
         }
         var _loc27_:* = §§pop();
         §§push(_loc17_);
         if(!_loc43_)
         {
            while(true)
            {
               §§push(_loc21_);
               if(_loc42_)
               {
                  §§push(§§pop() * §§pop());
                  if(!(_loc42_ || Boolean(b2Distance)))
                  {
                     break;
                  }
                  §§push(_loc18_);
                  if(!(_loc43_ && Boolean(param1)))
                  {
                     §§push(§§pop() * _loc22_);
                  }
               }
               §§push(§§pop() + §§pop());
               if(_loc42_)
               {
                  break;
               }
            }
         }
         var _loc28_:* = §§pop();
         §§push(_loc15_);
         if(_loc42_)
         {
            loop2:
            while(true)
            {
               while(true)
               {
                  §§push(_loc23_);
                  if(_loc42_ || Boolean(param1))
                  {
                     §§push(§§pop() * §§pop());
                     if(_loc43_)
                     {
                        break;
                     }
                     §§push(_loc16_);
                     if(_loc43_)
                     {
                        break loop2;
                     }
                  }
                  §§push(§§pop() * _loc24_);
                  break loop2;
               }
            }
            §§push(§§pop() + §§pop());
            if(!_loc43_)
            {
               §§push(-§§pop());
               if(!(_loc43_ && Boolean(param3)))
               {
                  break loop3;
               }
            }
         }
         var _loc29_:* = §§pop();
         loop4:
         while(true)
         {
            while(true)
            {
               §§push(_loc19_);
               if(_loc42_)
               {
                  §§push(_loc23_);
                  if(!(_loc42_ || Boolean(param1)))
                  {
                     break;
                  }
                  §§push(§§pop() * §§pop());
                  if(_loc43_ && Boolean(param1))
                  {
                     break loop4;
                  }
               }
               §§push(_loc20_);
               if(_loc42_ || Boolean(b2Distance))
               {
                  break;
               }
               addr02f2:
               §§push(§§pop() + §§pop());
               if(_loc42_ || Boolean(b2Distance))
               {
                  break loop4;
               }
               §§goto(addr0302);
            }
            §§goto(addr02f2);
         }
         addr0302:
         var _loc30_:Number = §§pop();
         §§push(_loc17_);
         if(_loc42_)
         {
            loop6:
            while(true)
            {
               while(true)
               {
                  §§push(_loc25_);
                  if(_loc42_ || Boolean(b2Distance))
                  {
                     §§push(§§pop() * §§pop());
                     if(_loc43_ && Boolean(param1))
                     {
                        break;
                     }
                     §§push(_loc18_);
                     if(!_loc42_)
                     {
                        break loop6;
                     }
                  }
                  §§push(§§pop() * _loc26_);
                  break loop6;
               }
               §§push(-§§pop());
               if(!_loc43_)
               {
                  §§goto(addr0344);
               }
            }
            §§push(§§pop() + §§pop());
            if(!_loc43_)
            {
               break loop7;
            }
            addr0344:
         }
         var _loc31_:* = §§pop();
         loop8:
         while(true)
         {
            §§push(_loc19_);
            if(!_loc43_)
            {
               while(true)
               {
                  §§push(_loc25_);
                  if(_loc42_ || Boolean(b2Distance))
                  {
                     §§push(§§pop() * §§pop());
                     if(_loc43_)
                     {
                        break loop8;
                     }
                     §§push(_loc20_);
                     if(!(_loc42_ || Boolean(param1)))
                     {
                        break;
                     }
                  }
                  §§push(§§pop() * _loc26_);
                  break;
               }
               §§push(§§pop() + §§pop());
               if(_loc43_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc32_:* = §§pop();
         loop10:
         while(true)
         {
            loop11:
            while(true)
            {
               while(true)
               {
                  if(_loc42_)
                  {
                     §§push(_loc30_);
                     if(!(_loc42_ || Boolean(param1)))
                     {
                        break loop11;
                     }
                     §§push(0);
                     if(!(_loc42_ || Boolean(param1)))
                     {
                        break;
                     }
                     while(true)
                     {
                        §§push(§§pop() <= §§pop());
                        if(!(_loc43_ && Boolean(param3)))
                        {
                           var _temp_33:* = §§pop();
                           §§push(_temp_33);
                           if(!_temp_33)
                           {
                              break;
                           }
                           if(!_loc42_)
                           {
                              break;
                           }
                        }
                        §§pop();
                        §§push(_loc32_);
                        if(!(_loc43_ && Boolean(param1)))
                        {
                           §§push(0);
                           if(_loc42_)
                           {
                              §§push(§§pop() <= §§pop());
                              break;
                           }
                           break loop10;
                        }
                        break loop11;
                     }
                     if(§§pop())
                     {
                        while(true)
                        {
                           if(!(_loc43_ && Boolean(param3)))
                           {
                              param1.SetV(_loc11_);
                              param2.SetV(_loc14_);
                              if(_loc43_)
                              {
                                 break;
                              }
                           }
                           _loc9_.SetV(_loc11_);
                           if(_loc42_ || Boolean(param1))
                           {
                              _loc12_.SetV(_loc14_);
                           }
                           break;
                        }
                        _loc6_.SetV(_loc8_);
                        return 1;
                     }
                  }
                  §§push(_loc21_);
                  if(!(_loc43_ && Boolean(param2)))
                  {
                     §§push(_loc24_);
                     if(_loc42_)
                     {
                        §§push(§§pop() * §§pop());
                        if(_loc42_)
                        {
                           §§push(_loc22_);
                           if(_loc42_)
                           {
                              §§push(§§pop() * _loc23_);
                              if(_loc42_ || Boolean(b2Distance))
                              {
                                 break loop10;
                              }
                           }
                           break;
                        }
                        break loop11;
                     }
                     break loop10;
                  }
                  §§goto(addr0466);
               }
               var _loc33_:* = §§pop();
               while(true)
               {
                  if(_loc42_)
                  {
                     loop16:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(_loc15_);
                           if(_loc42_ || Boolean(param2))
                           {
                              §§push(_loc18_);
                              if(_loc43_)
                              {
                                 break;
                              }
                              §§push(§§pop() * §§pop());
                              if(!_loc42_)
                              {
                                 break loop16;
                              }
                           }
                           §§push(_loc16_);
                           if(!(_loc43_ && Boolean(param3)))
                           {
                              §§push(§§pop() * _loc17_);
                           }
                           break;
                        }
                        §§push(§§pop() - §§pop());
                        break;
                     }
                     §§push(§§pop() * §§pop());
                     if(_loc43_)
                     {
                        break;
                     }
                  }
                  §§push(Number(§§pop()));
                  break;
               }
               var _loc34_:* = §§pop();
               while(true)
               {
                  §§push(_loc33_);
                  if(!_loc43_)
                  {
                     §§push(_loc17_);
                     if(_loc43_)
                     {
                        break;
                     }
                     §§push(_loc20_);
                     if(!_loc43_)
                     {
                        §§push(§§pop() * §§pop());
                        if(!_loc42_)
                        {
                           break;
                        }
                        §§push(_loc18_);
                        if(_loc42_)
                        {
                           §§push(§§pop() * _loc19_);
                        }
                     }
                     §§push(§§pop() - §§pop());
                     if(_loc43_ && Boolean(param1))
                     {
                        break;
                     }
                     §§push(§§pop() * §§pop());
                     if(!(_loc43_ && Boolean(param3)))
                     {
                        §§push(Number(§§pop()));
                     }
                  }
                  var _temp_43:* = §§pop();
                  §§push(_temp_43);
                  §§push(_temp_43);
                  break;
               }
               var _loc36_:* = §§pop();
               loop19:
               while(true)
               {
                  loop20:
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
                                    §§push(0);
                                    if(_loc42_ || Boolean(b2Distance))
                                    {
                                       var _temp_80:* = §§pop() <= §§pop();
                                       loop46:
                                       while(true)
                                       {
                                          §§push(_temp_80);
                                          §§push(_temp_80);
                                          if(_loc42_ || Boolean(param3))
                                          {
                                             while(true)
                                             {
                                                if(§§pop())
                                                {
                                                   if(_loc43_)
                                                   {
                                                      break;
                                                   }
                                                   §§pop();
                                                   if(!_loc42_)
                                                   {
                                                      break loop44;
                                                   }
                                                   §§push(_loc31_);
                                                   if(_loc43_)
                                                   {
                                                      break loop43;
                                                   }
                                                   §§push(0);
                                                   if(_loc43_)
                                                   {
                                                      break loop46;
                                                   }
                                                   §§push(§§pop() >= §§pop());
                                                   if(!(_loc42_ || Boolean(param1)))
                                                   {
                                                      break;
                                                   }
                                                }
                                                var _temp_83:* = §§pop();
                                                §§push(_temp_83);
                                                §§push(_temp_83);
                                                if(_loc42_ || Boolean(param2))
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(_loc42_ || Boolean(param1))
                                                      {
                                                         §§pop();
                                                         §§push(_loc32_);
                                                         if(_loc42_)
                                                         {
                                                            §§push(§§pop() >= 0);
                                                            break;
                                                         }
                                                         break loop45;
                                                      }
                                                   }
                                                   break;
                                                }
                                             }
                                             var _temp_86:* = §§pop();
                                          }
                                          addr059d:
                                          if(§§pop())
                                          {
                                             if(!_loc43_)
                                             {
                                                §§pop();
                                                §§push(_loc31_);
                                                §§push(_loc32_);
                                                break;
                                             }
                                          }
                                          if(!§§pop())
                                          {
                                             break loop41;
                                          }
                                          if(!_loc42_)
                                          {
                                             break loop20;
                                          }
                                          §§push(_loc31_);
                                          §§push(_loc31_);
                                          §§push(_loc32_);
                                          if(_loc43_ && Boolean(b2Distance))
                                          {
                                             break loop19;
                                          }
                                          §§push(§§pop() + §§pop());
                                       }
                                       §§push(§§pop() + §§pop());
                                       §§push(0);
                                       if(!_loc42_)
                                       {
                                          break loop42;
                                       }
                                       §§goto(addr059d);
                                       §§push(§§pop() > §§pop());
                                    }
                                    §§push(§§pop() / §§pop());
                                    break;
                                 }
                                 _loc35_ = §§pop();
                                 §§push(param1);
                                 §§push(_loc10_.x);
                                 if(!_loc43_)
                                 {
                                    §§push(_loc35_);
                                    if(_loc42_)
                                    {
                                       §§push(_loc11_.x);
                                       if(_loc42_)
                                       {
                                          §§push(§§pop() - _loc10_.x);
                                       }
                                       §§push(§§pop() * §§pop());
                                    }
                                    §§push(§§pop() + §§pop());
                                 }
                                 §§pop().x = §§pop();
                                 §§push(param1);
                                 §§push(_loc10_.y);
                                 if(_loc42_)
                                 {
                                    §§push(_loc35_);
                                    if(_loc42_)
                                    {
                                       §§push(_loc11_.y);
                                       if(_loc42_ || Boolean(param2))
                                       {
                                          §§push(§§pop() - _loc10_.y);
                                       }
                                       §§push(§§pop() * §§pop());
                                    }
                                    §§push(§§pop() + §§pop());
                                 }
                                 §§pop().y = §§pop();
                                 if(_loc42_)
                                 {
                                    §§push(param2);
                                    §§push(_loc13_.x);
                                    if(_loc42_ || Boolean(param2))
                                    {
                                       §§push(_loc35_);
                                       if(!_loc43_)
                                       {
                                          §§push(_loc14_.x);
                                          if(!(_loc43_ && Boolean(param3)))
                                          {
                                             §§push(§§pop() - _loc13_.x);
                                          }
                                          §§push(§§pop() * §§pop());
                                       }
                                       §§push(§§pop() + §§pop());
                                    }
                                    §§pop().x = §§pop();
                                    §§push(param2);
                                    §§push(_loc13_.y);
                                    if(!(_loc43_ && Boolean(param1)))
                                    {
                                       §§push(_loc35_);
                                       if(!(_loc43_ && Boolean(b2Distance)))
                                       {
                                          §§push(_loc14_.y);
                                          if(_loc42_)
                                          {
                                             §§push(§§pop() - _loc13_.y);
                                          }
                                          §§push(§§pop() * §§pop());
                                       }
                                       §§push(§§pop() + §§pop());
                                    }
                                    §§pop().y = §§pop();
                                    break loop20;
                                 }
                                 break;
                              }
                              §§goto(addr0693);
                           }
                           §§goto(addr06db);
                        }
                        §§goto(addr06d3);
                     }
                     §§push(_loc33_);
                     §§push(_loc19_);
                     §§push(_loc16_);
                     if(_loc42_)
                     {
                        §§push(§§pop() * §§pop());
                        §§push(_loc20_);
                        if(!(_loc43_ && Boolean(param1)))
                        {
                           break loop19;
                        }
                     }
                     §§goto(addr06d2);
                  }
                  _loc9_.SetV(_loc11_);
                  if(!_loc43_)
                  {
                     addr0693:
                     _loc12_.SetV(_loc14_);
                  }
                  _loc6_.SetV(_loc8_);
                  if(!(_loc43_ && Boolean(param3)))
                  {
                     return 2;
                  }
                  break loop41;
               }
               addr06d2:
               addr06d3:
               addr06db:
               §§push(§§pop() * (§§pop() - §§pop() * _loc15_));
               if(_loc42_)
               {
                  §§push(Number(§§pop()));
               }
               loop21:
               while(true)
               {
                  var _loc37_:* = §§pop();
                  §§push(_loc37_);
                  §§push(0);
                  if(!_loc43_)
                  {
                     var _temp_46:* = §§pop() <= §§pop();
                     while(true)
                     {
                        while(true)
                        {
                           §§push(_temp_46);
                           §§push(_temp_46);
                           if(!_loc43_)
                           {
                              if(§§pop())
                              {
                                 if(_loc43_ && Boolean(param2))
                                 {
                                    break;
                                 }
                                 §§pop();
                                 §§push(_loc29_ >= 0);
                              }
                              var _temp_53:* = §§pop();
                              §§push(_temp_53);
                              §§push(_temp_53);
                              if(!(_loc42_ || Boolean(param3)))
                              {
                                 continue loop24;
                              }
                           }
                           if(§§pop())
                           {
                              if(!(_loc43_ && Boolean(b2Distance)))
                              {
                                 break;
                              }
                              §§goto(addr0732);
                           }
                           addr072d:
                           var _temp_56:* = §§pop();
                           §§push(_temp_56);
                           §§push(_temp_56);
                           continue loop24;
                        }
                        §§pop();
                        §§goto(addr072d);
                     }
                     loop24:
                     while(true)
                     {
                        while(true)
                        {
                           if(§§pop())
                           {
                              addr0732:
                              §§pop();
                              §§push(_loc29_);
                              if(!_loc42_)
                              {
                                 break;
                              }
                              §§push(§§pop() + _loc30_);
                              if(_loc43_ && Boolean(param1))
                              {
                                 break loop24;
                              }
                              §§push(§§pop() > 0);
                           }
                           if(!§§pop())
                           {
                              §§push(_loc36_);
                              break;
                           }
                           §§push(_loc29_);
                           §§push(_loc29_);
                           if(_loc42_)
                           {
                              §§push(§§pop() / (§§pop() + _loc30_));
                              break loop24;
                           }
                        }
                        §§push(_loc37_);
                        if(_loc43_ && Boolean(param3))
                        {
                           break loop21;
                        }
                     }
                     _loc35_ = §§pop();
                     while(true)
                     {
                        if(!_loc43_)
                        {
                           §§push(param1);
                           §§push(_loc9_.x);
                           if(_loc42_ || Boolean(param2))
                           {
                              §§push(_loc35_);
                              if(!_loc43_)
                              {
                                 §§push(_loc11_.x);
                                 if(!_loc43_)
                                 {
                                    §§push(§§pop() - _loc9_.x);
                                 }
                                 §§push(§§pop() * §§pop());
                              }
                              §§push(§§pop() + §§pop());
                           }
                           §§pop().x = §§pop();
                           §§push(param1);
                           §§push(_loc9_.y);
                           if(_loc42_)
                           {
                              §§push(_loc35_);
                              if(_loc42_)
                              {
                                 §§push(_loc11_.y);
                                 if(_loc42_)
                                 {
                                    §§push(§§pop() - _loc9_.y);
                                 }
                                 §§push(§§pop() * §§pop());
                              }
                              §§push(§§pop() + §§pop());
                           }
                           §§pop().y = §§pop();
                           if(_loc43_ && Boolean(param1))
                           {
                              break;
                           }
                           §§push(param2);
                           §§push(_loc12_.x);
                           if(_loc42_)
                           {
                              §§push(_loc35_);
                              if(_loc42_)
                              {
                                 §§push(_loc14_.x);
                                 if(_loc42_)
                                 {
                                    §§push(§§pop() - _loc12_.x);
                                 }
                                 §§push(§§pop() * §§pop());
                              }
                              §§push(§§pop() + §§pop());
                           }
                           §§pop().x = §§pop();
                           §§push(param2);
                           §§push(_loc12_.y);
                           if(!(_loc43_ && Boolean(param3)))
                           {
                              §§push(_loc35_);
                              if(!_loc43_)
                              {
                                 §§push(_loc14_.y);
                                 if(_loc42_)
                                 {
                                    §§push(§§pop() - _loc12_.y);
                                 }
                                 §§push(§§pop() * §§pop());
                              }
                              §§push(§§pop() + §§pop());
                           }
                           §§pop().y = §§pop();
                        }
                        _loc10_.SetV(_loc11_);
                        break;
                     }
                     _loc13_.SetV(_loc14_);
                     _loc7_.SetV(_loc8_);
                     return 2;
                  }
                  while(true)
                  {
                     addr086a:
                     §§push(§§pop() + §§pop());
                     if(!(_loc43_ && Boolean(b2Distance)))
                     {
                        §§push(_loc34_);
                        break loop21;
                     }
                     §§push(Number(§§pop()));
                     break;
                  }
                  var _loc38_:* = §§pop();
                  loop28:
                  while(true)
                  {
                     while(true)
                     {
                        if(!_loc43_)
                        {
                           §§push(1 / _loc38_);
                           if(!_loc42_)
                           {
                              break;
                           }
                           §§push(Number(§§pop()));
                           if(!_loc42_)
                           {
                              break loop28;
                           }
                           _loc38_ = §§pop();
                        }
                        §§push(_loc36_);
                        if(_loc42_ || Boolean(param3))
                        {
                           §§push(§§pop() * _loc38_);
                           if(_loc42_)
                           {
                              break;
                           }
                        }
                        break loop28;
                     }
                     §§push(Number(§§pop()));
                     break;
                  }
                  var _loc39_:* = §§pop();
                  §§push(_loc37_);
                  if(!(_loc43_ && Boolean(b2Distance)))
                  {
                     §§push(§§pop() * _loc38_);
                     if(_loc42_ || Boolean(b2Distance))
                     {
                        §§push(Number(§§pop()));
                     }
                  }
                  var _loc40_:* = §§pop();
                  while(true)
                  {
                     §§push(1 - _loc39_);
                     if(!_loc43_)
                     {
                        §§push(§§pop() - _loc40_);
                        if(!(_loc42_ || Boolean(param3)))
                        {
                           break;
                        }
                     }
                     §§push(Number(§§pop()));
                     break;
                  }
                  var _loc41_:* = §§pop();
                  loop31:
                  while(true)
                  {
                     if(_loc42_)
                     {
                        loop32:
                        while(true)
                        {
                           while(true)
                           {
                              §§push(param1);
                              §§push(_loc39_);
                              if(!(_loc43_ && Boolean(b2Distance)))
                              {
                                 §§push(_loc9_.x);
                                 if(!(_loc42_ || Boolean(param3)))
                                 {
                                    break;
                                 }
                                 §§push(§§pop() * §§pop());
                                 if(_loc43_)
                                 {
                                    break loop32;
                                 }
                              }
                              §§push(_loc40_);
                              if(_loc42_)
                              {
                                 addr095a:
                                 §§push(_loc10_.x);
                                 if(!(_loc43_ && Boolean(b2Distance)))
                                 {
                                    §§push(§§pop() * §§pop());
                                    if(_loc42_)
                                    {
                                       §§push(§§pop() + §§pop());
                                       if(!(_loc42_ || Boolean(param2)))
                                       {
                                          break loop32;
                                       }
                                       §§push(_loc41_);
                                       if(!(_loc43_ && Boolean(param3)))
                                       {
                                          break;
                                       }
                                    }
                                    addr095b:
                                    §§push(§§pop() + §§pop());
                                    break loop32;
                                 }
                                 §§push(§§pop() * §§pop());
                              }
                              §§goto(addr095b);
                           }
                           §§goto(addr095a);
                        }
                        §§pop().x = §§pop();
                        if(!_loc43_)
                        {
                           loop34:
                           while(true)
                           {
                              while(true)
                              {
                                 §§push(param1);
                                 §§push(_loc39_);
                                 if(_loc42_ || Boolean(param1))
                                 {
                                    §§push(_loc9_.y);
                                    if(_loc43_)
                                    {
                                       break;
                                    }
                                    §§push(§§pop() * §§pop());
                                    if(!_loc42_)
                                    {
                                       break loop34;
                                    }
                                 }
                                 §§push(_loc40_);
                                 if(_loc42_)
                                 {
                                    break;
                                 }
                                 §§goto(addr09b3);
                              }
                              §§push(_loc10_.y);
                              if(_loc42_)
                              {
                                 §§push(§§pop() * §§pop());
                                 if(!_loc43_)
                                 {
                                    §§push(§§pop() + §§pop());
                                    if(_loc42_)
                                    {
                                       break;
                                    }
                                    §§goto(addr09b4);
                                 }
                                 §§goto(addr09ae);
                              }
                              §§goto(addr09b2);
                           }
                           addr09b3:
                           addr09b4:
                           §§push(_loc41_);
                           if(!_loc43_)
                           {
                              addr09ae:
                              addr09b2:
                              §§push(§§pop() * _loc11_.y);
                           }
                           §§pop().y = §§pop() + §§pop();
                           if(!(_loc43_ && Boolean(b2Distance)))
                           {
                              loop36:
                              while(true)
                              {
                                 loop37:
                                 while(true)
                                 {
                                    §§push(param2);
                                    §§push(_loc39_);
                                    if(!_loc43_)
                                    {
                                       §§push(_loc12_.x);
                                       if(_loc43_ && Boolean(b2Distance))
                                       {
                                          break;
                                       }
                                       §§push(§§pop() * §§pop());
                                       if(_loc43_ && Boolean(b2Distance))
                                       {
                                          break loop36;
                                       }
                                    }
                                    while(true)
                                    {
                                       §§push(_loc40_);
                                       if(!(_loc43_ && Boolean(param3)))
                                       {
                                          break loop37;
                                       }
                                       addr0a17:
                                       §§push(§§pop() + §§pop());
                                       if(_loc42_)
                                       {
                                          break loop36;
                                       }
                                       §§goto(addr0a2c);
                                    }
                                    §§goto(addr0a26);
                                 }
                                 §§push(_loc13_.x);
                                 if(!_loc43_)
                                 {
                                    §§push(§§pop() * §§pop());
                                    if(_loc42_ || Boolean(b2Distance))
                                    {
                                       §§goto(addr0a17);
                                    }
                                    §§goto(addr0a26);
                                 }
                                 §§goto(addr0a2a);
                              }
                              addr0a2c:
                              §§push(_loc41_);
                              if(_loc42_)
                              {
                                 addr0a26:
                                 addr0a2a:
                                 §§push(§§pop() * _loc14_.x);
                              }
                              §§pop().x = §§pop() + §§pop();
                              if(_loc43_)
                              {
                                 break;
                              }
                           }
                        }
                     }
                     §§push(param2);
                     §§push(_loc39_);
                     if(!(_loc43_ && Boolean(b2Distance)))
                     {
                        loop39:
                        while(true)
                        {
                           while(true)
                           {
                              §§push(_loc12_.y);
                              if(!_loc43_)
                              {
                                 §§push(§§pop() * §§pop());
                                 if(_loc43_ && Boolean(b2Distance))
                                 {
                                    break;
                                 }
                                 §§push(_loc40_);
                                 if(_loc43_)
                                 {
                                    break loop39;
                                 }
                              }
                              §§push(_loc13_.y);
                              if(_loc42_ || Boolean(param1))
                              {
                                 §§push(§§pop() * §§pop());
                                 if(!_loc43_)
                                 {
                                    §§push(§§pop() + §§pop());
                                    if(_loc42_ || Boolean(param2))
                                    {
                                       break;
                                    }
                                    addr0aaa:
                                    §§pop().y = §§pop();
                                    break loop31;
                                 }
                                 addr0aa4:
                                 §§push(_loc14_.y);
                              }
                              §§push(§§pop() * §§pop());
                              break loop39;
                           }
                           §§push(_loc41_);
                           if(!_loc42_)
                           {
                              break;
                           }
                           §§goto(addr0aa4);
                        }
                     }
                     §§goto(addr0aaa);
                  }
                  return 3;
               }
               §§push(§§pop() + §§pop());
               if(!(_loc42_ || Boolean(b2Distance)))
               {
                  continue loop28;
               }
               §§goto(addr086a);
            }
            var _temp_29:* = §§pop();
            §§push(_temp_29);
            §§push(_temp_29);
            break loop12;
         }
         §§push(§§pop() - §§pop());
         if(_loc42_)
         {
            addr0466:
            §§push(Number(§§pop()));
         }
         break loop11;
      }
      
      public static function InPoints(param1:b2Vec2, param2:Array, param3:int) : Boolean
      {
         §§push(false);
         var _loc11_:Boolean = true;
         var _loc12_:* = §§pop();
         var _loc6_:b2Vec2 = null;
         var _loc7_:* = NaN;
         var _loc8_:* = NaN;
         var _loc9_:* = NaN;
         var _loc10_:* = NaN;
         §§push(100 * Number.MIN_VALUE);
         if(!(_loc12_ && Boolean(param2)))
         {
            §§push(Number(§§pop()));
         }
         var _loc4_:* = §§pop();
         var _loc5_:int = 0;
         loop0:
         while(true)
         {
            if(_loc5_ >= param3)
            {
               return false;
            }
            _loc6_ = param2[_loc5_];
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
                           §§push(Math.abs(param1.x - _loc6_.x));
                           if(!(_loc12_ && Boolean(param3)))
                           {
                              _loc7_ = §§pop();
                              loop6:
                              while(true)
                              {
                                 if(_loc11_ || Boolean(b2Distance))
                                 {
                                    §§push(Math.abs(param1.y - _loc6_.y));
                                    if(_loc12_ && Boolean(param2))
                                    {
                                       break;
                                    }
                                    _loc8_ = §§pop();
                                    while(true)
                                    {
                                       if(!_loc12_)
                                       {
                                          §§push(Math.max(Math.abs(param1.x),Math.abs(_loc6_.x)));
                                          if(_loc12_)
                                          {
                                             break;
                                          }
                                          _loc9_ = §§pop();
                                       }
                                       §§push(Math.max(Math.abs(param1.y),Math.abs(_loc6_.y)));
                                       if(_loc12_ && Boolean(b2Distance))
                                       {
                                          break;
                                       }
                                       _loc10_ = §§pop();
                                       if(!(_loc12_ && Boolean(b2Distance)))
                                       {
                                          §§push(_loc7_);
                                          if(_loc11_)
                                          {
                                             break;
                                          }
                                          break loop6;
                                       }
                                       continue loop0;
                                    }
                                    §§push(_loc4_);
                                    if(!_loc11_)
                                    {
                                       break loop5;
                                    }
                                    §§push(_loc9_);
                                    if(!(_loc12_ && Boolean(param1)))
                                    {
                                       §§push(1);
                                       if(_loc12_)
                                       {
                                          break loop4;
                                       }
                                       §§push(§§pop() + §§pop());
                                       if(_loc12_ && Boolean(param3))
                                       {
                                          break loop3;
                                       }
                                    }
                                    §§push(§§pop() * §§pop());
                                    if(!_loc11_)
                                    {
                                       break loop2;
                                    }
                                    §§push(§§pop() < §§pop());
                                    if(_loc11_)
                                    {
                                       var _temp_11:* = §§pop();
                                       §§push(_temp_11);
                                       if(!_temp_11)
                                       {
                                          break loop1;
                                       }
                                       if(_loc12_ && Boolean(param1))
                                       {
                                          break loop0;
                                       }
                                    }
                                    §§pop();
                                 }
                                 §§push(_loc8_);
                                 break;
                              }
                           }
                           §§push(_loc4_);
                           if(!(_loc12_ && Boolean(param2)))
                           {
                              break loop2;
                           }
                           break;
                        }
                        §§goto(addr0184);
                     }
                     §§goto(addr0183);
                  }
                  §§push(1);
                  break loop4;
               }
               §§push(_loc10_);
               if(_loc11_)
               {
                  break loop3;
               }
               addr0183:
               addr0184:
               §§push(§§pop() < §§pop() * §§pop());
               if(!(_loc12_ && Boolean(param2)))
               {
                  break;
               }
               break loop0;
            }
            if(§§pop())
            {
               if(!(_loc12_ && Boolean(param2)))
               {
                  §§push(true);
                  break;
               }
            }
            _loc5_++;
         }
         return §§pop();
      }
      
      public static function DistanceGeneric(param1:b2Vec2, param2:b2Vec2, param3:*, param4:b2XForm, param5:*, param6:b2XForm) : Number
      {
         §§push(false);
         var _loc25_:Boolean = true;
         var _loc26_:* = §§pop();
         var _loc7_:b2Vec2 = null;
         var _loc15_:* = NaN;
         var _loc16_:* = NaN;
         var _loc17_:b2Vec2 = null;
         var _loc18_:b2Vec2 = null;
         var _loc19_:Number = NaN;
         var _loc20_:Number = NaN;
         var _loc21_:Number = NaN;
         var _loc22_:* = NaN;
         var _loc23_:* = 0;
         var _loc8_:Array = s_p1s;
         var _loc9_:Array = s_p2s;
         var _loc10_:Array = s_points;
         var _loc11_:* = 0;
         if(!(_loc26_ && Boolean(param3)))
         {
            param1.SetV(param3.GetFirstVertex(param4));
            if(_loc25_)
            {
               param2.SetV(param5.GetFirstVertex(param6));
            }
         }
         §§push(0);
         if(!_loc26_)
         {
            §§push(Number(§§pop()));
         }
         var _loc12_:* = §§pop();
         var _loc13_:int = 20;
         var _loc14_:int = 0;
         loop0:
         while(true)
         {
            if(_loc14_ >= _loc13_)
            {
               if(_loc25_)
               {
                  break;
               }
               §§goto(addr064e);
            }
            §§push(param2.x);
            if(!(_loc26_ && Boolean(param2)))
            {
               while(true)
               {
                  §§push(param1.x);
                  if(!(_loc26_ && Boolean(param2)))
                  {
                     §§push(§§pop() - §§pop());
                     if(_loc25_ || Boolean(param2))
                     {
                        §§push(Number(§§pop()));
                        if(_loc26_)
                        {
                           break;
                        }
                        _loc15_ = §§pop();
                        if(!(_loc25_ || Boolean(param1)))
                        {
                           break loop0;
                        }
                        §§push(param2.y);
                        if(!(_loc25_ || Boolean(param1)))
                        {
                           break;
                        }
                     }
                     §§push(param1.y);
                  }
                  §§push(§§pop() - §§pop());
                  if(!_loc26_)
                  {
                     §§push(Number(§§pop()));
                  }
                  break;
               }
            }
            _loc16_ = §§pop();
            if(_loc26_)
            {
               break;
            }
            _loc17_ = param3.Support(param4,_loc15_,_loc16_);
            _loc18_ = param5.Support(param6,-_loc15_,-_loc16_);
            loop3:
            while(true)
            {
               while(true)
               {
                  loop22:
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
                                 if(!_loc26_)
                                 {
                                    §§push(_loc15_);
                                    if(_loc26_ && Boolean(param3))
                                    {
                                       break;
                                    }
                                    §§push(§§pop() * _loc15_);
                                    if(!(_loc25_ || Boolean(param3)))
                                    {
                                       break loop29;
                                    }
                                    §§push(_loc16_);
                                    §§push(_loc16_);
                                    if(!(_loc26_ && Boolean(b2Distance)))
                                    {
                                       §§push(§§pop() * §§pop());
                                       if(!(_loc25_ || Boolean(param2)))
                                       {
                                          break loop22;
                                       }
                                       §§push(§§pop() + §§pop());
                                       if(!_loc25_)
                                       {
                                          continue loop24;
                                       }
                                       _loc12_ = §§pop();
                                       if(!(_loc25_ || Boolean(b2Distance)))
                                       {
                                          break loop3;
                                       }
                                    }
                                    else
                                    {
                                       §§goto(addr01e1);
                                    }
                                 }
                                 §§push(_loc18_.x - _loc17_.x);
                                 if(!(_loc25_ || Boolean(b2Distance)))
                                 {
                                    break loop27;
                                 }
                                 _loc19_ = §§pop();
                                 if(!_loc26_)
                                 {
                                    §§push(_loc18_.y);
                                    break;
                                 }
                                 §§goto(addr026b);
                              }
                              _loc20_ = §§pop() - _loc17_.y;
                              §§push(_loc15_);
                              §§push(_loc19_);
                              if(!(_loc25_ || Boolean(param2)))
                              {
                                 break loop28;
                              }
                              §§push(§§pop() * §§pop());
                              if(_loc26_ && Boolean(param3))
                              {
                                 break;
                              }
                              continue loop24;
                           }
                           §§goto(addr01f8);
                        }
                        §§goto(addr01e8);
                     }
                     §§goto(addr0218);
                  }
                  §§push(_loc12_);
                  break loop23;
               }
               loop23:
               while(true)
               {
                  loop24:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(_loc16_);
                        if(!_loc26_)
                        {
                           §§push(_loc20_);
                           if(_loc26_)
                           {
                              break loop23;
                           }
                           §§push(§§pop() * §§pop());
                           if(_loc25_)
                           {
                              addr01e8:
                              §§push(§§pop() + §§pop());
                              if(!(_loc26_ && Boolean(param1)))
                              {
                                 addr01f8:
                                 _loc21_ = §§pop();
                                 if(!(_loc25_ || Boolean(b2Distance)))
                                 {
                                    break;
                                 }
                                 §§push(_loc12_);
                                 if(_loc26_ && Boolean(b2Distance))
                                 {
                                    break loop24;
                                 }
                              }
                              addr0218:
                              §§push(_loc21_);
                           }
                        }
                        §§push(§§pop() - §§pop());
                        break loop24;
                     }
                     §§goto(addr0262);
                  }
                  §§push(0.01);
                  break loop22;
               }
               if(§§pop() <= §§pop() * §§pop())
               {
                  while(true)
                  {
                     if(_loc25_ || Boolean(param3))
                     {
                        break loop3;
                     }
                     §§goto(addr0248);
                  }
                  §§goto(addr0254);
               }
               else
               {
                  §§push(_loc11_);
                  if(_loc25_)
                  {
                     §§goto(addr03e4);
                  }
                  §§goto(addr044a);
                  addr026b:
               }
               §§goto(addr045b);
            }
            loop5:
            while(true)
            {
               §§push(_loc11_);
               if(_loc26_ && Boolean(param1))
               {
                  addr03e4:
                  var _loc24_:* = §§pop();
                  loop6:
                  while(true)
                  {
                     if(!(_loc26_ && Boolean(param3)))
                     {
                        loop7:
                        while(true)
                        {
                           while(true)
                           {
                              §§push(0);
                              §§push(_loc24_);
                              if(!_loc26_)
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(!_loc26_)
                                    {
                                       addr0408:
                                       §§push(0);
                                       break loop6;
                                    }
                                    break;
                                 }
                                 §§push(1);
                                 §§push(_loc24_);
                                 if(!_loc25_)
                                 {
                                    break loop7;
                                 }
                              }
                              if(§§pop() === §§pop())
                              {
                                 if(!_loc26_)
                                 {
                                    §§push(1);
                                    break loop6;
                                 }
                                 break;
                              }
                              §§push(2);
                              §§push(_loc24_);
                              break loop7;
                           }
                           §§push(2);
                           if(_loc25_)
                           {
                           }
                           break loop6;
                        }
                        if(§§pop() === §§pop())
                        {
                           break loop8;
                        }
                        §§push(3);
                        break;
                     }
                     §§goto(addr0408);
                  }
                  addr044a:
                  switch(§§pop())
                  {
                     case 0:
                        _loc7_ = _loc8_[0];
                        _loc7_.SetV(_loc17_);
                        _loc7_ = _loc9_[0];
                        _loc7_.SetV(_loc18_);
                        _loc7_ = _loc10_[0];
                        _loc7_.x = _loc19_;
                        if(_loc25_ || Boolean(b2Distance))
                        {
                           _loc7_.y = _loc20_;
                           param1.SetV(_loc8_[0]);
                           param2.SetV(_loc9_[0]);
                           _loc11_++;
                        }
                        continue loop0;
                        if(!(_loc25_ || Boolean(param1)))
                        {
                           break loop5;
                        }
                        break;
                     case 1:
                        _loc7_ = _loc8_[1];
                        _loc7_.SetV(_loc17_);
                        _loc7_ = _loc9_[1];
                        _loc7_.SetV(_loc18_);
                        _loc7_ = _loc10_[1];
                        _loc7_.x = _loc19_;
                        if(_loc25_ || Boolean(param3))
                        {
                           _loc7_.y = _loc20_;
                           if(!(_loc26_ && Boolean(b2Distance)))
                           {
                              §§push(ProcessTwo(param1,param2,_loc8_,_loc9_,_loc10_));
                              if(_loc25_ || Boolean(b2Distance))
                              {
                                 §§push(int(§§pop()));
                              }
                              _loc11_ = §§pop();
                           }
                        }
                        break;
                     case 2:
                        _loc7_ = _loc8_[2];
                        _loc7_.SetV(_loc17_);
                        _loc7_ = _loc9_[2];
                        _loc7_.SetV(_loc18_);
                        _loc7_ = _loc10_[2];
                        _loc7_.x = _loc19_;
                        if(!_loc26_)
                        {
                           _loc7_.y = _loc20_;
                           if(_loc25_ || Boolean(param2))
                           {
                              §§push(ProcessThree(param1,param2,_loc8_,_loc9_,_loc10_));
                              if(_loc25_ || Boolean(b2Distance))
                              {
                                 §§push(int(§§pop()));
                              }
                              _loc11_ = §§pop();
                           }
                        }
                  }
                  break loop0;
               }
               if(§§pop() == 0)
               {
                  addr0248:
                  param1.SetV(_loc17_);
                  param2.SetV(_loc18_);
               }
               g_GJK_Iterations = _loc14_;
               if(_loc25_)
               {
                  addr0262:
                  return Math.sqrt(_loc12_);
               }
               addr045b:
               loop10:
               while(true)
               {
                  while(true)
                  {
                     loop16:
                     while(true)
                     {
                        §§push(_loc11_);
                        if(_loc25_ || Boolean(param2))
                        {
                           §§push(3);
                           if(!_loc25_)
                           {
                              break;
                           }
                           if(§§pop() == §§pop())
                           {
                              if(_loc25_ || Boolean(param2))
                              {
                                 break loop5;
                              }
                              continue loop0;
                           }
                           §§push(-Number.MAX_VALUE);
                           if(_loc26_)
                           {
                              break loop17;
                           }
                           _loc22_ = §§pop();
                           if(_loc26_)
                           {
                              continue loop17;
                           }
                           §§push(0);
                           if(!(_loc25_ || Boolean(param3)))
                           {
                              break loop10;
                           }
                        }
                        _loc23_ = §§pop();
                        while(true)
                        {
                           §§push(_loc23_);
                           if(_loc26_)
                           {
                              break loop10;
                           }
                           §§push(_loc11_);
                           if(_loc25_)
                           {
                              break loop16;
                           }
                           §§goto(addr0565);
                        }
                        break loop0;
                        addr054d:
                     }
                     if(§§pop() < §§pop())
                     {
                        _loc7_ = _loc10_[_loc23_];
                        if(!_loc26_)
                        {
                           §§push(b2Math);
                           §§push(_loc22_);
                           §§push(_loc7_.x);
                           if(_loc25_)
                           {
                              §§push(_loc7_.x);
                              if(_loc25_ || Boolean(b2Distance))
                              {
                                 addr0509:
                                 while(true)
                                 {
                                    while(true)
                                    {
                                       while(true)
                                       {
                                          addr0530:
                                          §§push(§§pop() * §§pop());
                                          if(!(_loc26_ && Boolean(param1)))
                                          {
                                             §§push(_loc7_.y);
                                             if(!(_loc26_ && Boolean(param1)))
                                             {
                                                addr052a:
                                                §§push(§§pop() * _loc7_.y);
                                             }
                                             §§push(§§pop() + §§pop());
                                          }
                                          §§push(§§pop().b2Max(§§pop(),§§pop()));
                                          if(_loc25_ || Boolean(b2Distance))
                                          {
                                             §§push(Number(§§pop()));
                                          }
                                          _loc22_ = §§pop();
                                          if(!_loc26_)
                                          {
                                             _loc23_++;
                                          }
                                          §§goto(addr054d);
                                       }
                                       §§goto(addr0565);
                                    }
                                    §§goto(addr0509);
                                 }
                                 §§push(_loc11_);
                                 break loop10;
                              }
                              §§goto(addr052a);
                           }
                           §§goto(addr0530);
                        }
                        §§goto(addr054d);
                     }
                     break loop19;
                  }
                  while(true)
                  {
                     while(true)
                     {
                        §§push(_loc15_);
                        if(_loc25_)
                        {
                           §§goto(addr0600);
                        }
                        §§goto(addr0617);
                     }
                     §§goto(addr061c);
                  }
                  §§goto(addr061d);
               }
               addr0565:
               loop12:
               while(true)
               {
                  loop13:
                  while(true)
                  {
                     §§push(§§pop() == 3);
                     if(!(_loc26_ && Boolean(param3)))
                     {
                        var _temp_27:* = §§pop();
                        §§push(_temp_27);
                        if(!_temp_27)
                        {
                           if(!_loc26_)
                           {
                              §§pop();
                              §§push(_loc12_);
                              §§push(100 * Number.MIN_VALUE);
                              if(!(_loc25_ || Boolean(b2Distance)))
                              {
                                 break;
                              }
                              §§push(_loc22_);
                              if(!_loc25_)
                              {
                                 break loop12;
                              }
                              §§push(§§pop() <= §§pop() * §§pop());
                           }
                        }
                     }
                     if(!§§pop())
                     {
                        continue loop0;
                     }
                     g_GJK_Iterations = _loc14_;
                     loop14:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(param2.x - param1.x);
                           if(!_loc26_)
                           {
                              addr05bc:
                              _loc15_ = §§pop();
                              if(_loc26_ && Boolean(b2Distance))
                              {
                                 continue loop0;
                              }
                              §§push(param2.y);
                              if(!(_loc26_ && Boolean(param2)))
                              {
                                 §§push(§§pop() - param1.y);
                                 if(_loc26_)
                                 {
                                    break;
                                 }
                              }
                              §§push(Number(§§pop()));
                              if(_loc26_ && Boolean(param2))
                              {
                                 break loop14;
                              }
                           }
                           _loc16_ = §§pop();
                           break loop11;
                        }
                        addr0600:
                        §§push(_loc15_);
                        if(!(_loc26_ && Boolean(param3)))
                        {
                           §§push(§§pop() * §§pop());
                           if(_loc25_)
                           {
                              addr0617:
                              §§push(_loc16_);
                              break loop13;
                           }
                           §§goto(addr061d);
                        }
                        §§goto(addr061c);
                     }
                     §§goto(addr061e);
                  }
                  §§push(_loc16_);
                  break;
               }
               addr061e:
               _loc12_ = §§pop() + §§pop() * §§pop();
               return Math.sqrt(_loc12_);
               addr061d:
               addr061c:
            }
            g_GJK_Iterations = _loc14_;
            §§push(0);
            if(_loc25_ || Boolean(param1))
            {
               return §§pop();
            }
            §§goto(addr05bc);
            _loc14_++;
         }
         g_GJK_Iterations = _loc13_;
         addr064e:
         return Math.sqrt(_loc12_);
      }
      
      public static function DistanceCC(param1:b2Vec2, param2:b2Vec2, param3:b2CircleShape, param4:b2XForm, param5:b2CircleShape, param6:b2XForm) : Number
      {
         §§push(false);
         var _loc21_:Boolean = true;
         var _loc22_:* = §§pop();
         var _loc7_:b2Mat22 = null;
         var _loc8_:b2Vec2 = null;
         var _loc19_:* = NaN;
         var _loc20_:* = NaN;
         _loc7_ = param4.R;
         _loc8_ = param3.m_localPosition;
         §§push(param4.position.x);
         if(_loc21_)
         {
            loop0:
            while(true)
            {
               while(true)
               {
                  §§push(_loc7_.col1.x);
                  if(_loc21_)
                  {
                     §§push(_loc8_.x);
                     if(_loc22_ && Boolean(b2Distance))
                     {
                        break;
                     }
                     §§push(§§pop() * §§pop());
                     if(_loc22_ && Boolean(param2))
                     {
                        break loop0;
                     }
                  }
                  §§push(_loc7_.col2.x);
                  if(!_loc22_)
                  {
                     break;
                  }
                  addr007d:
                  §§push(§§pop() + §§pop());
                  break loop0;
               }
               §§goto(addr007d);
            }
            §§push(§§pop() + §§pop());
            if(_loc21_ || Boolean(b2Distance))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc9_:* = §§pop();
         while(true)
         {
            §§push(param4.position.y);
            if(_loc21_)
            {
               §§push(_loc7_.col1.y);
               if(!(_loc22_ && Boolean(b2Distance)))
               {
                  while(true)
                  {
                     §§push(_loc8_.x);
                     if(_loc21_)
                     {
                        §§push(§§pop() * §§pop());
                        if(!(_loc21_ || Boolean(b2Distance)))
                        {
                           break;
                        }
                        §§push(_loc7_.col2.y);
                        if(!_loc22_)
                        {
                           §§push(§§pop() * _loc8_.y);
                        }
                     }
                     §§push(§§pop() + §§pop());
                     break;
                  }
               }
               §§push(§§pop() + §§pop());
               if(_loc22_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc10_:* = §§pop();
         _loc7_ = param6.R;
         _loc8_ = param5.m_localPosition;
         §§push(param6.position.x);
         if(_loc21_ || Boolean(param3))
         {
            loop4:
            while(true)
            {
               while(true)
               {
                  §§push(_loc7_.col1.x);
                  if(!_loc22_)
                  {
                     §§push(_loc8_.x);
                     if(_loc22_)
                     {
                        break;
                     }
                     §§push(§§pop() * §§pop());
                     if(!(_loc21_ || Boolean(b2Distance)))
                     {
                        break loop4;
                     }
                  }
                  §§push(_loc7_.col2.x);
                  if(_loc21_ || Boolean(param3))
                  {
                     break;
                  }
                  addr0148:
                  §§push(§§pop() + §§pop());
                  break loop4;
               }
               §§goto(addr0148);
            }
            §§push(§§pop() + §§pop());
            if(_loc21_ || Boolean(b2Distance))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc11_:* = §§pop();
         §§push(param6.position.y);
         if(_loc21_ || Boolean(param2))
         {
            loop6:
            while(true)
            {
               while(true)
               {
                  §§push(_loc7_.col1.y);
                  if(_loc21_)
                  {
                     §§push(_loc8_.x);
                     if(!(_loc21_ || Boolean(param2)))
                     {
                        break;
                     }
                     §§push(§§pop() * §§pop());
                     if(_loc22_ && Boolean(param2))
                     {
                        break loop6;
                     }
                  }
                  §§push(_loc7_.col2.y);
                  if(!(_loc22_ && Boolean(b2Distance)))
                  {
                     break;
                  }
                  addr01b5:
                  §§push(§§pop() + §§pop());
                  break loop6;
               }
               §§goto(addr01b5);
            }
            §§push(§§pop() + §§pop());
            if(!(_loc22_ && Boolean(param3)))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc12_:* = §§pop();
         while(true)
         {
            §§push(_loc11_);
            if(_loc21_)
            {
               §§push(§§pop() - _loc9_);
               if(_loc22_ && Boolean(param3))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc13_:* = §§pop();
         while(true)
         {
            §§push(_loc12_);
            if(_loc21_ || Boolean(param2))
            {
               §§push(§§pop() - _loc10_);
               if(_loc22_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc14_:* = §§pop();
         loop10:
         while(true)
         {
            §§push(_loc13_);
            if(!_loc22_)
            {
               while(true)
               {
                  §§push(_loc13_);
                  if(_loc21_)
                  {
                     §§push(§§pop() * §§pop());
                     if(_loc22_)
                     {
                        break;
                     }
                     §§push(_loc14_);
                     if(!_loc22_)
                     {
                        §§push(§§pop() * _loc14_);
                     }
                  }
                  §§push(§§pop() + §§pop());
                  if(_loc21_)
                  {
                     break;
                  }
                  break loop10;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc15_:* = §§pop();
         §§push(param3.m_radius);
         if(_loc21_)
         {
            §§push(§§pop() - b2Settings.b2_toiSlop);
            if(_loc21_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc16_:* = §§pop();
         §§push(param5.m_radius);
         if(_loc21_ || Boolean(param3))
         {
            §§push(§§pop() - b2Settings.b2_toiSlop);
            if(!_loc22_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc17_:* = §§pop();
         §§push(_loc16_);
         if(_loc21_)
         {
            §§push(§§pop() + _loc17_);
            if(!_loc22_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc18_:* = §§pop();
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
                     while(true)
                     {
                        while(true)
                        {
                           §§push(_loc15_);
                           if(_loc21_)
                           {
                              if(§§pop() > _loc18_ * _loc18_)
                              {
                                 if(!_loc21_)
                                 {
                                    break loop14;
                                 }
                                 §§push(Math.sqrt(_loc15_));
                                 if(!(_loc21_ || Boolean(b2Distance)))
                                 {
                                    break loop13;
                                 }
                                 _loc19_ = §§pop();
                                 §§push(_loc13_);
                                 if(_loc22_)
                                 {
                                    break loop12;
                                 }
                                 §§push(§§pop() / _loc19_);
                              }
                              else
                              {
                                 §§push(_loc15_);
                                 if(_loc22_)
                                 {
                                    break loop12;
                                 }
                                 if(§§pop() > Number.MIN_VALUE * Number.MIN_VALUE)
                                 {
                                    _loc19_ = Math.sqrt(_loc15_);
                                    if(_loc22_)
                                    {
                                       break;
                                    }
                                    §§goto(addr03f7);
                                    §§push(_loc13_);
                                    §§push(_loc19_);
                                 }
                                 §§goto(addr0472);
                              }
                           }
                           _loc13_ = §§pop();
                           if(!_loc22_)
                           {
                              §§push(_loc14_);
                              if(!(_loc21_ || Boolean(param3)))
                              {
                                 break loop15;
                              }
                              while(true)
                              {
                                 §§push(_loc19_);
                                 if(!(_loc22_ && Boolean(b2Distance)))
                                 {
                                    §§push(§§pop() / §§pop());
                                    if(!(_loc22_ && Boolean(param3)))
                                    {
                                       break loop13;
                                    }
                                    §§goto(addr03ca);
                                 }
                                 §§goto(addr031e);
                              }
                              §§goto(addr0407);
                           }
                           §§goto(addr0336);
                        }
                        §§goto(addr045d);
                     }
                     §§goto(addr0497);
                  }
                  §§goto(addr03f9);
               }
               §§push(_loc14_ / _loc19_);
               if(!_loc22_)
               {
                  break loop12;
               }
               §§goto(addr0499);
            }
            _loc14_ = §§pop();
            if(!_loc22_)
            {
               §§push(_loc19_);
               if(_loc21_)
               {
                  §§push(_loc18_);
                  if(!(_loc21_ || Boolean(b2Distance)))
                  {
                     addr03f9:
                     _loc13_ = §§pop() / §§pop();
                     addr03f7:
                     break loop14;
                  }
                  addr031e:
                  §§push(§§pop() - §§pop());
                  if(!_loc21_)
                  {
                     break;
                  }
                  §§push(Number(§§pop()));
                  if(!(_loc22_ && Boolean(param2)))
                  {
                     _loc20_ = §§pop();
                     addr0336:
                     §§push(param1);
                     §§push(_loc9_);
                     if(!(_loc22_ && Boolean(param3)))
                     {
                        §§push(_loc16_);
                        if(_loc21_ || Boolean(b2Distance))
                        {
                           §§push(§§pop() * _loc13_);
                        }
                        §§push(§§pop() + §§pop());
                     }
                     §§pop().x = §§pop();
                     §§goto(addr035d);
                  }
               }
               §§goto(addr0407);
            }
            addr035d:
            §§push(param1);
            §§push(_loc10_);
            if(_loc21_ || Boolean(param1))
            {
               §§push(_loc16_);
               if(!_loc22_)
               {
                  §§push(§§pop() * _loc14_);
               }
               §§push(§§pop() + §§pop());
            }
            §§pop().y = §§pop();
            if(_loc21_)
            {
               §§push(param2);
               §§push(_loc11_);
               if(!(_loc22_ && Boolean(param3)))
               {
                  §§push(_loc17_);
                  if(_loc21_)
                  {
                     §§push(§§pop() * _loc13_);
                  }
                  §§push(§§pop() - §§pop());
               }
               §§pop().x = §§pop();
               §§push(param2);
               §§push(_loc12_);
               if(!(_loc22_ && Boolean(b2Distance)))
               {
                  §§push(_loc17_);
                  if(_loc21_ || Boolean(param1))
                  {
                     §§push(§§pop() * _loc14_);
                  }
                  §§push(§§pop() - §§pop());
               }
               §§pop().y = §§pop();
            }
            addr03ca:
            return _loc20_;
         }
         addr0407:
         _loc14_ = Number(§§pop());
         §§push(param1);
         §§push(_loc9_);
         if(_loc21_ || Boolean(param3))
         {
            §§push(_loc16_);
            if(_loc21_ || Boolean(param1))
            {
               §§push(§§pop() * _loc13_);
            }
            §§push(§§pop() + §§pop());
         }
         §§pop().x = §§pop();
         §§push(param1);
         §§push(_loc10_);
         if(!_loc22_)
         {
            §§push(_loc16_);
            if(_loc21_ || Boolean(param1))
            {
               §§push(§§pop() * _loc14_);
            }
            §§push(§§pop() + §§pop());
         }
         §§pop().y = §§pop();
         if(!(_loc22_ && Boolean(b2Distance)))
         {
            addr045d:
            param2.x = param1.x;
            if(_loc21_)
            {
               param2.y = param1.y;
               return 0;
            }
            addr0472:
            param1.x = _loc9_;
            param1.y = _loc10_;
            param2.x = param1.x;
            param2.y = param1.y;
         }
         addr0499:
         return 0;
         addr0497:
      }
      
      public static function DistancePC(param1:b2Vec2, param2:b2Vec2, param3:b2PolygonShape, param4:b2XForm, param5:b2CircleShape, param6:b2XForm) : Number
      {
         var _temp_1:* = true;
         var _loc15_:Boolean = false;
         var _loc16_:Boolean = _temp_1;
         var _loc7_:b2Mat22 = null;
         var _loc8_:b2Vec2 = null;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc9_:b2Point = gPoint;
         _loc8_ = param5.m_localPosition;
         _loc7_ = param6.R;
         if(_loc16_)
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
                                             §§push(_loc9_.p);
                                             if(_loc16_)
                                             {
                                                §§push(param6.position);
                                                if(_loc15_ && Boolean(param3))
                                                {
                                                   break;
                                                }
                                                §§push(§§pop().x);
                                                if(_loc15_ && Boolean(b2Distance))
                                                {
                                                   break loop9;
                                                }
                                                §§push(_loc7_.col1);
                                                if(!_loc16_)
                                                {
                                                   break loop8;
                                                }
                                                §§push(§§pop().x);
                                                if(!(_loc15_ && Boolean(param1)))
                                                {
                                                   §§push(_loc8_.x);
                                                   if(_loc16_)
                                                   {
                                                      §§push(§§pop() * §§pop());
                                                      if(!(_loc16_ || Boolean(param2)))
                                                      {
                                                         break loop7;
                                                      }
                                                      §§push(_loc7_.col2);
                                                      if(!_loc16_)
                                                      {
                                                         break loop6;
                                                      }
                                                      §§push(§§pop().x);
                                                      if(_loc15_ && Boolean(b2Distance))
                                                      {
                                                         break loop5;
                                                      }
                                                      §§push(_loc8_.y);
                                                      if(!_loc16_)
                                                      {
                                                         break loop4;
                                                      }
                                                      §§push(§§pop() * §§pop());
                                                      if(!_loc16_)
                                                      {
                                                         break loop3;
                                                      }
                                                   }
                                                   §§push(§§pop() + §§pop());
                                                   if(_loc15_ && Boolean(param1))
                                                   {
                                                      break loop2;
                                                   }
                                                }
                                                §§push(§§pop() + §§pop());
                                                if(!_loc16_)
                                                {
                                                   break loop1;
                                                }
                                                §§pop().x = §§pop();
                                                if(!_loc16_)
                                                {
                                                   break loop0;
                                                }
                                                §§push(_loc9_.p);
                                             }
                                             §§push(param6.position);
                                             break;
                                          }
                                          §§push(§§pop().y);
                                          if(!_loc15_)
                                          {
                                             break;
                                          }
                                          break loop1;
                                       }
                                       §§push(_loc7_.col1);
                                       break;
                                    }
                                    §§push(§§pop().y);
                                    if(!(_loc16_ || Boolean(b2Distance)))
                                    {
                                       break loop2;
                                    }
                                    §§push(_loc8_.x);
                                    if(!_loc15_)
                                    {
                                       break loop5;
                                    }
                                    §§goto(addr0140);
                                 }
                                 §§goto(addr0127);
                              }
                              §§push(§§pop().y);
                              if(!(_loc15_ && Boolean(param1)))
                              {
                                 break loop3;
                              }
                              §§goto(addr0140);
                           }
                           §§push(§§pop() * §§pop());
                           if(!_loc15_)
                           {
                              addr0127:
                              §§push(_loc7_.col2);
                              break loop6;
                           }
                           break loop2;
                        }
                        addr0140:
                        §§push(§§pop() + §§pop() * §§pop());
                        break loop2;
                     }
                     §§push(_loc8_.y);
                     break loop4;
                  }
                  §§push(§§pop() + §§pop());
                  break;
               }
               §§pop().y = §§pop();
               break;
            }
         }
         break loop0;
      }
      
      public static function Distance(param1:b2Vec2, param2:b2Vec2, param3:b2Shape, param4:b2XForm, param5:b2Shape, param6:b2XForm) : Number
      {
         §§push(false);
         var _loc9_:Boolean = true;
         var _loc10_:* = §§pop();
         §§push(param3.m_type);
         if(!_loc10_)
         {
            §§push(int(§§pop()));
         }
         var _loc7_:* = §§pop();
         §§push(param5.m_type);
         if(!_loc10_)
         {
            §§push(int(§§pop()));
         }
         var _loc8_:* = §§pop();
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
                     loop4:
                     while(true)
                     {
                        loop7:
                        while(true)
                        {
                           loop8:
                           while(true)
                           {
                              §§push(_loc7_);
                              if(_loc9_ || Boolean(param3))
                              {
                                 var _temp_7:* = §§pop() == b2Shape.e_circleShape;
                                 §§push(_temp_7);
                                 §§push(_temp_7);
                                 if(!_loc9_)
                                 {
                                    break loop7;
                                 }
                                 while(true)
                                 {
                                    if(§§pop())
                                    {
                                       §§pop();
                                       if(_loc10_)
                                       {
                                          break;
                                       }
                                       §§push(_loc8_);
                                       §§push(b2Shape.e_circleShape);
                                       if(_loc10_ && Boolean(param3))
                                       {
                                          break loop8;
                                       }
                                       §§push(§§pop() == §§pop());
                                    }
                                    if(§§pop())
                                    {
                                       §§push(DistanceCC(param1,param2,param3 as b2CircleShape,param4,param5 as b2CircleShape,param6));
                                       if(!(_loc10_ && Boolean(param1)))
                                       {
                                          return §§pop();
                                       }
                                       §§goto(addr0117);
                                    }
                                    break;
                                 }
                                 §§push(_loc7_);
                                 if(!_loc9_)
                                 {
                                    break loop4;
                                 }
                                 while(true)
                                 {
                                    §§push(§§pop() == b2Shape.e_polygonShape);
                                    if(!(_loc10_ && Boolean(param2)))
                                    {
                                       var _temp_11:* = §§pop();
                                       §§push(_temp_11);
                                       §§push(_temp_11);
                                       if(!(_loc9_ || Boolean(param1)))
                                       {
                                          continue loop5;
                                       }
                                       if(!§§pop())
                                       {
                                          break;
                                       }
                                    }
                                    §§pop();
                                    if(!_loc10_)
                                    {
                                       §§push(_loc8_);
                                       §§push(b2Shape.e_circleShape);
                                       if(_loc9_ || Boolean(param3))
                                       {
                                          §§push(§§pop() == §§pop());
                                          break;
                                       }
                                       break loop1;
                                    }
                                    break loop2;
                                 }
                                 if(§§pop())
                                 {
                                    §§push(DistancePC(param1,param2,param3 as b2PolygonShape,param4,param5 as b2CircleShape,param6));
                                    if(_loc10_)
                                    {
                                       break loop0;
                                    }
                                    addr0117:
                                    return §§pop();
                                 }
                                 §§push(_loc7_);
                              }
                              §§push(b2Shape.e_circleShape);
                              break;
                           }
                           §§push(§§pop() == §§pop());
                           if(_loc9_ || Boolean(param3))
                           {
                              var _temp_15:* = §§pop();
                              §§push(_temp_15);
                              §§push(_temp_15);
                              if(!_loc9_)
                              {
                                 break;
                              }
                              continue loop5;
                           }
                           §§goto(addr01be);
                        }
                        §§goto(addr01ab);
                     }
                     §§goto(addr01b8);
                  }
                  loop5:
                  while(true)
                  {
                     while(true)
                     {
                        if(§§pop())
                        {
                           §§pop();
                           if(!(_loc9_ || Boolean(param3)))
                           {
                              break;
                           }
                           §§push(_loc8_);
                           if(_loc10_ && Boolean(param3))
                           {
                              break loop5;
                           }
                           §§push(b2Shape.e_polygonShape);
                           if(_loc10_)
                           {
                              break loop1;
                           }
                           §§push(§§pop() == §§pop());
                        }
                        if(!§§pop())
                        {
                           §§push(_loc7_);
                           if(_loc9_)
                           {
                              break loop5;
                           }
                           break loop4;
                        }
                        §§push(DistancePC(param2,param1,param5 as b2PolygonShape,param6,param3 as b2CircleShape,param4));
                        if(!(_loc10_ && Boolean(param1)))
                        {
                           return §§pop();
                        }
                        §§goto(addr01ef);
                     }
                     §§goto(addr01c2);
                  }
                  §§push(b2Shape.e_polygonShape);
                  if(_loc9_ || Boolean(param2))
                  {
                     break loop1;
                  }
                  §§goto(addr01bd);
               }
               §§goto(addr01ef);
            }
            var _temp_2:* = §§pop() == §§pop();
            addr01ab:
            addr01be:
            §§push(_temp_2);
            if(_temp_2)
            {
               if(!_loc10_)
               {
                  §§pop();
                  addr01bd:
                  addr01b8:
                  §§push(_loc8_ == b2Shape.e_polygonShape);
               }
            }
            if(§§pop())
            {
               addr01c2:
               §§push(DistanceGeneric(param1,param2,param3 as b2PolygonShape,param4,param5 as b2PolygonShape,param6));
               if(_loc9_)
               {
                  break;
               }
               addr01ef:
               return §§pop();
            }
            break loop2;
         }
         return §§pop();
      }
   }
}

