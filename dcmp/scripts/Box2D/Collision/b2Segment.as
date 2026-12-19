package Box2D.Collision
{
   import Box2D.Common.*;
   import Box2D.Common.Math.*;
   
   public class b2Segment
   {
      
      public var p1:b2Vec2;
      
      public var p2:b2Vec2;
      
      public function b2Segment()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(_loc2_ || Boolean(this))
            {
               this.p1 = new b2Vec2();
               if(_loc2_)
               {
                  this.p2 = new b2Vec2();
                  if(_loc1_ && _loc1_)
                  {
                     break;
                  }
               }
            }
            super();
            break;
         }
      }
      
      public function TestSegment(param1:Array, param2:b2Vec2, param3:b2Segment, param4:Number) : Boolean
      {
         §§push(false);
         var _loc19_:Boolean = true;
         var _loc20_:* = §§pop();
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc16_:* = NaN;
         var _loc17_:* = NaN;
         var _loc18_:Number = NaN;
         var _loc5_:b2Vec2 = param3.p1;
         §§push(param3.p2.x);
         if(!(_loc20_ && Boolean(param1)))
         {
            §§push(§§pop() - _loc5_.x);
            if(!(_loc20_ && Boolean(param2)))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc6_:* = §§pop();
         §§push(param3.p2.y);
         if(!_loc20_)
         {
            §§push(§§pop() - _loc5_.y);
            if(_loc19_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc7_:* = §§pop();
         while(true)
         {
            §§push(this.p2.x);
            if(_loc19_ || Boolean(param3))
            {
               §§push(§§pop() - this.p1.x);
               if(!_loc19_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc8_:* = §§pop();
         loop1:
         while(true)
         {
            while(true)
            {
               §§push(this.p2.y);
               if(!(_loc20_ && Boolean(param2)))
               {
                  §§push(this.p1.y);
                  if(_loc20_)
                  {
                     break;
                  }
                  §§push(§§pop() - §§pop());
                  if(!_loc19_)
                  {
                     break loop1;
                  }
               }
               §§push(Number(§§pop()));
               break loop1;
            }
            var _loc9_:* = §§pop();
            if(!(_loc20_ && Boolean(param3)))
            {
               §§push(Number(§§pop()));
            }
            var _loc10_:* = §§pop();
            §§push(_loc8_);
            if(!(_loc20_ && Boolean(this)))
            {
               §§push(-§§pop());
               if(!(_loc20_ && Boolean(this)))
               {
                  §§push(Number(§§pop()));
               }
            }
            var _loc11_:* = §§pop();
            §§push(100 * Number.MIN_VALUE);
            if(_loc19_)
            {
               §§push(Number(§§pop()));
            }
            var _loc12_:* = §§pop();
            while(true)
            {
               §§push(_loc6_);
               if(_loc19_)
               {
                  §§push(_loc10_);
                  if(!(_loc19_ || Boolean(this)))
                  {
                     break;
                  }
                  §§push(§§pop() * §§pop());
                  if(_loc19_ || Boolean(param2))
                  {
                     §§push(_loc7_);
                     if(_loc19_ || Boolean(param2))
                     {
                        §§push(§§pop() * _loc11_);
                        if(_loc20_)
                        {
                           break;
                        }
                     }
                     §§push(§§pop() + §§pop());
                     if(_loc19_ || Boolean(param1))
                     {
                        §§push(-§§pop());
                        if(_loc19_)
                        {
                           §§push(Number(§§pop()));
                        }
                     }
                  }
               }
               var _temp_13:* = §§pop();
               §§push(_temp_13);
               §§push(_temp_13);
               break;
            }
            var _loc13_:* = §§pop();
            loop4:
            while(true)
            {
               loop5:
               while(true)
               {
                  while(true)
                  {
                     if(_loc19_)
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
                                    §§push(_loc12_);
                                    if(_loc19_ || Boolean(param3))
                                    {
                                       if(§§pop() > §§pop())
                                       {
                                          loop11:
                                          while(true)
                                          {
                                             §§push(_loc5_.x);
                                             §§push(this.p1);
                                             if(!_loc20_)
                                             {
                                                _loc14_ = §§pop() - §§pop().x;
                                                if(!(_loc19_ || Boolean(this)))
                                                {
                                                   break;
                                                }
                                                §§push(_loc5_.y);
                                                §§push(this.p1);
                                             }
                                             loop12:
                                             while(true)
                                             {
                                                loop13:
                                                while(true)
                                                {
                                                   loop14:
                                                   while(true)
                                                   {
                                                      loop16:
                                                      while(true)
                                                      {
                                                         loop17:
                                                         while(true)
                                                         {
                                                            §§push(§§pop().y);
                                                            if(_loc19_)
                                                            {
                                                               §§push(§§pop() - §§pop());
                                                               if(_loc20_ && Boolean(this))
                                                               {
                                                                  break;
                                                               }
                                                               _loc15_ = §§pop();
                                                               §§push(_loc14_);
                                                               if(_loc20_)
                                                               {
                                                                  break loop16;
                                                               }
                                                               §§push(§§pop() * _loc10_);
                                                               §§push(_loc15_);
                                                               §§push(_loc11_);
                                                               if(!(_loc19_ || Boolean(param1)))
                                                               {
                                                                  break loop14;
                                                               }
                                                               §§push(§§pop() * §§pop());
                                                               if(!(_loc19_ || Boolean(param3)))
                                                               {
                                                                  break loop13;
                                                               }
                                                               §§push(§§pop() + §§pop());
                                                               if(_loc19_)
                                                               {
                                                                  _loc16_ = Number(§§pop());
                                                                  if(!_loc19_)
                                                                  {
                                                                     break loop12;
                                                                  }
                                                                  §§push(0);
                                                                  if(!_loc19_)
                                                                  {
                                                                     break loop9;
                                                                  }
                                                               }
                                                               §§push(_loc16_);
                                                            }
                                                            var _temp_23:* = §§pop() <= §§pop();
                                                            while(true)
                                                            {
                                                               §§push(_temp_23);
                                                               §§push(_temp_23);
                                                               if(!_loc20_)
                                                               {
                                                                  loop19:
                                                                  while(true)
                                                                  {
                                                                     loop20:
                                                                     while(true)
                                                                     {
                                                                        while(true)
                                                                        {
                                                                           if(§§pop())
                                                                           {
                                                                              if(_loc20_)
                                                                              {
                                                                                 break;
                                                                              }
                                                                              §§pop();
                                                                              §§push(_loc16_);
                                                                              §§push(param4);
                                                                              §§push(_loc13_);
                                                                              if(_loc20_ && Boolean(this))
                                                                              {
                                                                                 break loop20;
                                                                              }
                                                                              §§push(§§pop() * §§pop());
                                                                              if(!_loc19_)
                                                                              {
                                                                                 break loop19;
                                                                              }
                                                                              §§push(§§pop() <= §§pop());
                                                                           }
                                                                           if(§§pop())
                                                                           {
                                                                              if(_loc20_)
                                                                              {
                                                                                 break loop5;
                                                                              }
                                                                              §§push(_loc6_);
                                                                              if(_loc19_ || Boolean(param2))
                                                                              {
                                                                                 while(true)
                                                                                 {
                                                                                    §§push(-§§pop());
                                                                                    §§push(_loc15_);
                                                                                    if(!(_loc20_ && Boolean(param1)))
                                                                                    {
                                                                                       §§push(§§pop() * §§pop());
                                                                                       if(_loc20_ && Boolean(this))
                                                                                       {
                                                                                          break loop8;
                                                                                       }
                                                                                       §§push(_loc7_);
                                                                                       if(!_loc19_)
                                                                                       {
                                                                                          break;
                                                                                       }
                                                                                    }
                                                                                    §§push(_loc14_);
                                                                                    if(!_loc20_)
                                                                                    {
                                                                                       break loop20;
                                                                                    }
                                                                                    break loop14;
                                                                                 }
                                                                                 §§goto(addr02aa);
                                                                              }
                                                                              §§goto(addr02a8);
                                                                           }
                                                                           §§goto(addr0358);
                                                                        }
                                                                        §§goto(addr02c2);
                                                                     }
                                                                     §§push(§§pop() + §§pop() * §§pop());
                                                                     if(!_loc20_)
                                                                     {
                                                                        _loc17_ = §§pop();
                                                                        if(!(_loc19_ || Boolean(param2)))
                                                                        {
                                                                           break loop12;
                                                                        }
                                                                        §§push(_loc12_);
                                                                        if(_loc20_)
                                                                        {
                                                                           break loop4;
                                                                        }
                                                                     }
                                                                     addr02aa:
                                                                     addr02a8:
                                                                     §§push(-§§pop() * _loc13_);
                                                                     if(_loc19_)
                                                                     {
                                                                        break loop17;
                                                                     }
                                                                     break loop10;
                                                                  }
                                                                  §§push(1 + _loc12_);
                                                                  break loop14;
                                                               }
                                                               §§goto(addr02c3);
                                                            }
                                                            §§goto(addr02c7);
                                                         }
                                                         §§push(_loc17_);
                                                         break loop13;
                                                      }
                                                      §§goto(addr02e7);
                                                   }
                                                   §§goto(addr02d3);
                                                }
                                                while(true)
                                                {
                                                   §§push(§§pop() <= §§pop());
                                                   if(!(_loc20_ && Boolean(param3)))
                                                   {
                                                      addr02c2:
                                                      var _temp_19:* = §§pop();
                                                      addr02c3:
                                                      §§push(_temp_19);
                                                      if(!_temp_19)
                                                      {
                                                         break;
                                                      }
                                                   }
                                                   addr02c7:
                                                   §§pop();
                                                   break loop11;
                                                }
                                                addr02d3:
                                                if(§§pop())
                                                {
                                                   break;
                                                }
                                             }
                                             §§push(_loc16_);
                                             if(_loc19_ || Boolean(param1))
                                             {
                                                addr02e7:
                                                addr02e9:
                                                §§push(§§pop() / _loc13_);
                                                break loop10;
                                             }
                                             break loop7;
                                          }
                                          §§push(_loc17_);
                                          §§push(_loc13_);
                                          break loop19;
                                       }
                                       addr0358:
                                       return false;
                                    }
                                    §§goto(addr02e9);
                                 }
                                 §§push(Number(§§pop()));
                                 break loop7;
                              }
                              §§goto(addr030d);
                           }
                        }
                        _loc16_ = §§pop();
                        if(_loc19_ || Boolean(param1))
                        {
                           addr030d:
                           _loc18_ = Math.sqrt(_loc10_ * _loc10_ + _loc11_ * _loc11_);
                           §§push(_loc10_);
                           if(_loc19_)
                           {
                              §§push(§§pop() / _loc18_);
                              if(!_loc20_)
                              {
                                 break loop8;
                              }
                              break loop4;
                           }
                           break;
                        }
                        break loop5;
                     }
                     break loop8;
                  }
                  §§goto(addr0337);
               }
               §§push(_loc11_);
               break;
            }
            addr0337:
            _loc11_ = §§pop() / _loc18_;
            param1[0] = _loc16_;
            param2.Set(_loc10_,_loc11_);
            return true;
         }
         var _temp_5:* = §§pop();
         §§push(_temp_5);
         §§push(_temp_5);
         break loop2;
      }
   }
}

