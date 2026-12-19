package com.touchmypixel.geom
{
   public class Polygon
   {
      
      public var nVertices:int;
      
      public var x:Array;
      
      public var y:Array;
      
      public function Polygon(param1:Array, param2:Array = null)
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         while(true)
         {
            if(!_loc5_)
            {
               this.x = new Array();
               if(!_loc5_)
               {
                  this.y = new Array();
                  if(!_loc5_)
                  {
                     super();
                     if(_loc5_ && Boolean(this))
                     {
                        break;
                     }
                  }
               }
            }
            §§push(param2);
            if(_loc4_ || Boolean(_loc3_))
            {
               if(§§pop() == null)
               {
                  if(!_loc5_)
                  {
                     break;
                  }
                  var _loc3_:int = 0;
                  §§goto(addr0076);
               }
               §§goto(addr006f);
            }
            §§goto(addr0062);
         }
         addr0062:
         param2 = §§pop().y;
         param1 = param1.x;
         addr006f:
         this.nVertices = param1.length;
         addr0076:
         loop0:
         while(_loc3_ < this.nVertices)
         {
            loop2:
            while(true)
            {
               loop3:
               while(true)
               {
                  while(true)
                  {
                     §§push(this.x);
                     if(!(_loc5_ && Boolean(param1)))
                     {
                        §§push(_loc3_);
                        if(_loc5_)
                        {
                           break;
                        }
                        §§push(param1);
                        if(_loc5_ && Boolean(this))
                        {
                           break loop3;
                        }
                        §§push(_loc3_);
                        if(!(_loc4_ || Boolean(this)))
                        {
                           break loop2;
                        }
                        §§pop()[§§pop()] = §§pop()[§§pop()];
                        if(_loc5_)
                        {
                           break loop0;
                        }
                        §§push(this.y);
                     }
                     §§push(_loc3_);
                     break;
                  }
                  §§push(param2);
                  break;
               }
               §§push(_loc3_);
               break;
            }
            §§pop()[§§pop()] = §§pop()[§§pop()];
            if(_loc4_ || Boolean(param1))
            {
               _loc3_++;
               if(!(_loc4_ || Boolean(this)))
               {
                  break;
               }
            }
         }
      }
      
      public function set(param1:Polygon) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               this.nVertices = param1.nVertices;
               if(!(_loc4_ || Boolean(this)))
               {
                  break;
               }
            }
            this.x = new Array();
            if(!_loc3_)
            {
               this.y = new Array();
            }
            break;
         }
         var _loc2_:int = 0;
         loop0:
         while(_loc2_ < this.nVertices)
         {
            loop2:
            while(true)
            {
               loop3:
               while(true)
               {
                  while(true)
                  {
                     §§push(this.x);
                     if(_loc4_ || Boolean(this))
                     {
                        §§push(_loc2_);
                        if(_loc3_)
                        {
                           break;
                        }
                        §§push(param1.x);
                        if(_loc3_)
                        {
                           break loop3;
                        }
                        §§push(_loc2_);
                        if(_loc3_ && Boolean(param1))
                        {
                           break loop2;
                        }
                        §§pop()[§§pop()] = §§pop()[§§pop()];
                        if(_loc3_)
                        {
                           break loop0;
                        }
                        §§push(this.y);
                     }
                     §§push(_loc2_);
                     break;
                  }
                  §§push(param1.y);
                  break;
               }
               §§push(_loc2_);
               break;
            }
            §§pop()[§§pop()] = §§pop()[§§pop()];
            if(!_loc3_)
            {
               _loc2_++;
               if(!(_loc4_ || _loc3_))
               {
                  break;
               }
            }
         }
      }
      
      public function isConvex() : Boolean
      {
         §§push(false);
         var _loc12_:Boolean = true;
         var _loc13_:* = §§pop();
         var _loc3_:* = 0;
         var _loc4_:* = 0;
         var _loc5_:* = 0;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:* = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:* = NaN;
         var _loc11_:Boolean = false;
         var _loc1_:* = false;
         var _loc2_:int = 0;
         loop0:
         while(true)
         {
            §§push(_loc2_);
            loop1:
            while(true)
            {
               §§push(this.nVertices);
               loop2:
               while(true)
               {
                  if(§§pop() >= §§pop())
                  {
                     break loop0;
                  }
                  loop3:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(_loc2_);
                        if(!_loc13_)
                        {
                           §§push(0);
                           if(_loc13_ && Boolean(_loc1_))
                           {
                              break loop1;
                           }
                           while(true)
                           {
                              if(§§pop() == §§pop())
                              {
                                 §§push(int(this.nVertices - 1));
                                 if(_loc13_ && Boolean(_loc1_))
                                 {
                                    break;
                                 }
                              }
                              else
                              {
                                 §§push(int(_loc2_ - 1));
                              }
                              §§push(int(§§pop()));
                              if(_loc12_ || Boolean(_loc1_))
                              {
                                 _loc3_ = §§pop();
                                 §§push(_loc2_);
                                 break;
                              }
                              break loop2;
                           }
                           _loc4_ = §§pop();
                           §§push(_loc2_);
                           if(_loc12_ || Boolean(_loc1_))
                           {
                              §§push(this.nVertices);
                              if(!(_loc12_ || Boolean(this)))
                              {
                                 continue loop2;
                              }
                              if(§§pop() == §§pop() - 1)
                              {
                                 §§push(0);
                                 break;
                              }
                              §§push(_loc2_);
                              if(!(_loc12_ || Boolean(_loc1_)))
                              {
                                 break loop3;
                              }
                           }
                        }
                        §§push(1);
                        if(_loc12_)
                        {
                           §§push(int(§§pop() + §§pop()));
                           break;
                        }
                        break loop1;
                     }
                     §§push(int(§§pop()));
                     if(_loc12_ || Boolean(this))
                     {
                        break;
                     }
                     break loop2;
                  }
                  _loc5_ = §§pop();
                  if(!(_loc13_ && Boolean(this)))
                  {
                     loop5:
                     while(true)
                     {
                        loop6:
                        while(true)
                        {
                           loop10:
                           while(true)
                           {
                              §§push(this.x);
                              if(_loc12_ || Boolean(_loc3_))
                              {
                                 while(true)
                                 {
                                    §§push(_loc4_);
                                    if(_loc12_)
                                    {
                                       _loc6_ = §§pop()[§§pop()] - this.x[_loc3_];
                                       if(_loc13_)
                                       {
                                          break;
                                       }
                                       §§push(this.y);
                                       if(!(_loc12_ || Boolean(this)))
                                       {
                                          break loop5;
                                       }
                                       §§push(_loc4_);
                                       if(_loc13_)
                                       {
                                          break loop10;
                                       }
                                    }
                                    §§push(§§pop()[§§pop()] - this.y[_loc3_]);
                                    if(_loc12_ || Boolean(_loc2_))
                                    {
                                       _loc7_ = §§pop();
                                       if(_loc12_)
                                       {
                                          break;
                                       }
                                       break loop0;
                                    }
                                    break loop6;
                                 }
                                 §§push(this.x);
                                 if(!(_loc12_ || Boolean(_loc1_)))
                                 {
                                    break loop5;
                                 }
                              }
                              §§push(_loc5_);
                              if(_loc12_ || Boolean(_loc1_))
                              {
                                 break;
                              }
                              §§goto(addr019e);
                           }
                           §§push(§§pop()[§§pop()] - this.x[_loc4_]);
                           if(!_loc13_)
                           {
                              break;
                           }
                           break loop7;
                        }
                        _loc8_ = §§pop();
                        if(!_loc13_)
                        {
                           §§push(this.y);
                           break;
                        }
                        §§goto(addr01f6);
                     }
                     addr019e:
                     _loc9_ = §§pop()[_loc5_] - this.y[_loc4_];
                     loop7:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(_loc6_);
                           if(_loc12_ || Boolean(_loc3_))
                           {
                              §§push(_loc9_);
                              if(_loc12_)
                              {
                                 §§push(§§pop() * §§pop());
                                 if(!_loc12_)
                                 {
                                    break loop7;
                                 }
                                 §§push(_loc8_);
                                 if(_loc12_)
                                 {
                                    §§push(§§pop() * _loc7_);
                                    if(!_loc12_)
                                    {
                                       break;
                                    }
                                 }
                              }
                              §§push(§§pop() - §§pop());
                              if(_loc13_ && Boolean(_loc2_))
                              {
                                 break loop7;
                              }
                           }
                           §§push(Number(§§pop()));
                           break loop7;
                        }
                        _loc10_ = §§pop();
                        while(true)
                        {
                           if(§§pop() > 0)
                           {
                              addr01f6:
                              §§push(true);
                           }
                           else
                           {
                              §§push(false);
                              if(_loc13_ && Boolean(_loc3_))
                              {
                                 break;
                              }
                           }
                           _loc11_ = §§pop();
                           §§push(_loc2_);
                           §§push(0);
                           if(!(_loc13_ && Boolean(_loc3_)))
                           {
                              break loop1;
                           }
                           continue loop2;
                        }
                        §§goto(addr0289);
                     }
                     var _temp_4:* = §§pop();
                     §§push(_temp_4);
                     §§push(_temp_4);
                     break loop8;
                  }
                  continue loop0;
               }
            }
            if(§§pop() != §§pop())
            {
               §§push(_loc1_);
               if(_loc12_ || Boolean(_loc1_))
               {
                  if(§§pop() == _loc11_)
                  {
                     continue;
                  }
                  §§push(false);
                  if(!_loc12_)
                  {
                     §§goto(addr0289);
                  }
               }
               return §§pop();
            }
            if(_loc13_ && Boolean(_loc3_))
            {
               break;
            }
            §§push(_loc11_);
            if(!(_loc13_ && Boolean(_loc3_)))
            {
               _loc1_ = §§pop();
               continue;
            }
            addr0289:
            return §§pop();
            _loc2_++;
         }
         §§goto(addr0289);
         §§push(true);
      }
      
      public function add(param1:Triangle) : Polygon
      {
         §§push(false);
         var _loc11_:Boolean = true;
         var _loc12_:* = §§pop();
         var _loc2_:* = -1;
         var _loc3_:* = -1;
         var _loc4_:* = -1;
         var _loc5_:* = -1;
         var _loc6_:* = 0;
         if(!(_loc12_ && Boolean(this)))
         {
            _loc6_ = 0;
         }
         loop0:
         while(true)
         {
            §§push(_loc6_);
            loop1:
            while(true)
            {
               loop5:
               while(true)
               {
                  §§push(this.nVertices);
                  if(!_loc12_)
                  {
                     loop6:
                     while(true)
                     {
                        while(true)
                        {
                           if(§§pop() >= §§pop())
                           {
                              §§push(_loc2_);
                              if(!_loc12_)
                              {
                                 §§push(0);
                                 if(_loc11_)
                                 {
                                    break loop0;
                                 }
                                 var _loc7_:* = §§pop();
                                 loop8:
                                 while(true)
                                 {
                                    loop9:
                                    while(true)
                                    {
                                       loop11:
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
                                                   if(_loc11_)
                                                   {
                                                      loop16:
                                                      while(true)
                                                      {
                                                         while(true)
                                                         {
                                                            §§push(_loc3_);
                                                            if(_loc11_ || Boolean(param1))
                                                            {
                                                               §§push(§§pop() == §§pop());
                                                               if(!(_loc11_ || Boolean(param1)))
                                                               {
                                                                  break;
                                                               }
                                                               var _temp_11:* = §§pop();
                                                               §§push(_temp_11);
                                                               §§push(_temp_11);
                                                               if(!_loc11_)
                                                               {
                                                                  break loop13;
                                                               }
                                                               if(§§pop())
                                                               {
                                                                  break;
                                                               }
                                                               if(_loc12_)
                                                               {
                                                                  break loop11;
                                                               }
                                                               §§pop();
                                                               if(_loc12_)
                                                               {
                                                                  break loop16;
                                                               }
                                                               §§push(_loc7_);
                                                               if(_loc12_ && Boolean(_loc2_))
                                                               {
                                                                  break loop15;
                                                               }
                                                               §§push(_loc5_);
                                                               if(_loc12_ && Boolean(param1))
                                                               {
                                                                  break loop14;
                                                               }
                                                            }
                                                            §§push(§§pop() == §§pop());
                                                            if(!(_loc12_ && Boolean(this)))
                                                            {
                                                               break;
                                                            }
                                                            break loop11;
                                                         }
                                                         if(§§pop())
                                                         {
                                                            if(_loc11_ || Boolean(_loc3_))
                                                            {
                                                               break;
                                                            }
                                                         }
                                                         break loop9;
                                                      }
                                                      §§push(1);
                                                      if(_loc12_)
                                                      {
                                                         break loop8;
                                                      }
                                                   }
                                                   _loc7_ = §§pop();
                                                   if(!(_loc12_ && Boolean(this)))
                                                   {
                                                      break loop9;
                                                   }
                                                   §§goto(addr042a);
                                                }
                                                §§goto(addr03d9);
                                             }
                                             §§goto(addr0413);
                                          }
                                          §§goto(addr03f0);
                                       }
                                       §§goto(addr0414);
                                    }
                                    §§push(_loc7_);
                                    if(_loc12_)
                                    {
                                       break;
                                    }
                                    addr03d9:
                                    §§push(_loc3_);
                                    if(_loc11_)
                                    {
                                       §§push(§§pop() == §§pop());
                                       if(_loc11_ || Boolean(param1))
                                       {
                                          var _temp_7:* = §§pop();
                                          addr03f0:
                                          §§push(_temp_7);
                                          if(_temp_7)
                                          {
                                             break loop11;
                                          }
                                          if(_loc12_ && Boolean(_loc2_))
                                          {
                                             break loop11;
                                          }
                                       }
                                       §§pop();
                                       while(true)
                                       {
                                          if(_loc11_)
                                          {
                                             §§push(_loc7_);
                                             if(_loc11_)
                                             {
                                                break loop8;
                                             }
                                             §§goto(addr0428);
                                          }
                                          §§goto(addr0426);
                                       }
                                       §§goto(addr042a);
                                    }
                                    §§goto(addr0413);
                                 }
                                 addr0413:
                                 addr0414:
                                 if(§§pop() == _loc5_)
                                 {
                                    if(_loc11_ || Boolean(param1))
                                    {
                                       addr0428:
                                       _loc7_ = 2;
                                       addr0426:
                                    }
                                 }
                                 addr042a:
                                 var _loc8_:Array = new Array();
                                 var _loc9_:Array = new Array();
                                 var _loc10_:int = 0;
                                 loop10:
                                 while(true)
                                 {
                                    if(_loc11_)
                                    {
                                       §§push(0);
                                       if(_loc11_ || Boolean(this))
                                       {
                                          _loc6_ = §§pop();
                                          if(!_loc12_)
                                          {
                                             loop2:
                                             while(true)
                                             {
                                                §§push(_loc6_);
                                                addr04c5:
                                                while(true)
                                                {
                                                   §§push(this.nVertices);
                                                   while(true)
                                                   {
                                                      if(§§pop() >= §§pop())
                                                      {
                                                         break loop10;
                                                      }
                                                      _loc8_[_loc10_] = this.x[_loc6_];
                                                      _loc9_[_loc10_] = this.y[_loc6_];
                                                      §§push(_loc6_);
                                                      if(_loc12_)
                                                      {
                                                         break;
                                                      }
                                                      §§push(_loc2_);
                                                      if(_loc11_)
                                                      {
                                                         if(§§pop() == §§pop())
                                                         {
                                                            _loc10_++;
                                                            _loc8_[_loc10_] = param1.x[_loc7_];
                                                            addr04a5:
                                                            _loc9_[_loc10_] = param1.y[_loc7_];
                                                         }
                                                         _loc10_++;
                                                         continue loop2;
                                                      }
                                                   }
                                                }
                                                break loop10;
                                             }
                                             break loop5;
                                             addr04c3:
                                          }
                                          _loc6_++;
                                          §§goto(addr04c3);
                                       }
                                       §§goto(addr04c5);
                                    }
                                    §§goto(addr04a5);
                                 }
                                 return new Polygon(_loc8_,_loc9_);
                              }
                           }
                           else
                           {
                              loop18:
                              while(true)
                              {
                                 loop19:
                                 while(true)
                                 {
                                    loop21:
                                    while(true)
                                    {
                                       while(true)
                                       {
                                          §§push(param1.x);
                                          if(!_loc12_)
                                          {
                                             loop24:
                                             while(true)
                                             {
                                                loop25:
                                                while(true)
                                                {
                                                   while(true)
                                                   {
                                                      while(true)
                                                      {
                                                         §§push(0);
                                                         if(!_loc12_)
                                                         {
                                                            var _temp_41:* = §§pop()[§§pop()] == this.x[_loc6_];
                                                            §§push(_temp_41);
                                                            §§push(_temp_41);
                                                            if(_loc12_ && Boolean(this))
                                                            {
                                                               break;
                                                            }
                                                            if(!§§pop())
                                                            {
                                                               continue loop30;
                                                            }
                                                            §§pop();
                                                            §§push(param1.y);
                                                            if(!(_loc11_ || Boolean(_loc3_)))
                                                            {
                                                               break loop25;
                                                            }
                                                            §§push(0);
                                                            if(!_loc11_)
                                                            {
                                                               break loop24;
                                                            }
                                                         }
                                                         §§push(§§pop()[§§pop()] == this.y[_loc6_]);
                                                         if(_loc11_)
                                                         {
                                                            continue loop30;
                                                         }
                                                         §§goto(addr0138);
                                                      }
                                                      §§goto(addr01fd);
                                                   }
                                                   while(true)
                                                   {
                                                      while(true)
                                                      {
                                                         while(true)
                                                         {
                                                            while(true)
                                                            {
                                                               if(!§§pop())
                                                               {
                                                                  while(true)
                                                                  {
                                                                     §§push(param1.x);
                                                                     if(!(_loc12_ && Boolean(_loc3_)))
                                                                     {
                                                                        §§push(1);
                                                                        if(_loc12_ && Boolean(this))
                                                                        {
                                                                           break loop18;
                                                                        }
                                                                        while(true)
                                                                        {
                                                                           §§push(§§pop()[§§pop()] == this.x[_loc6_]);
                                                                           if(_loc11_)
                                                                           {
                                                                              var _temp_38:* = §§pop();
                                                                              §§push(_temp_38);
                                                                              §§push(_temp_38);
                                                                              if(_loc12_ && Boolean(param1))
                                                                              {
                                                                                 break loop27;
                                                                              }
                                                                              if(!§§pop())
                                                                              {
                                                                                 break;
                                                                              }
                                                                           }
                                                                           addr0138:
                                                                           §§pop();
                                                                           §§push(param1.y);
                                                                           if(!(_loc12_ && Boolean(_loc3_)))
                                                                           {
                                                                              break loop25;
                                                                           }
                                                                        }
                                                                        §§goto(addr015e);
                                                                     }
                                                                     §§goto(addr01d4);
                                                                  }
                                                                  addr0213:
                                                                  §§push(2);
                                                                  break loop18;
                                                               }
                                                               §§push(_loc2_);
                                                               if(_loc12_ && Boolean(_loc2_))
                                                               {
                                                                  break loop1;
                                                               }
                                                               §§push(-1);
                                                               if(!_loc12_)
                                                               {
                                                                  if(§§pop() == §§pop())
                                                                  {
                                                                     _loc2_ = int(_loc6_);
                                                                     if(_loc12_ && Boolean(this))
                                                                     {
                                                                        break loop5;
                                                                     }
                                                                     §§push(0);
                                                                     if(!(_loc12_ && Boolean(this)))
                                                                     {
                                                                        break loop1;
                                                                     }
                                                                     §§goto(addr0234);
                                                                  }
                                                                  else
                                                                  {
                                                                     _loc4_ = int(_loc6_);
                                                                     §§push(0);
                                                                     if(!_loc12_)
                                                                     {
                                                                        _loc5_ = §§pop();
                                                                        §§goto(addr00ee);
                                                                     }
                                                                     else
                                                                     {
                                                                        §§goto(addr0306);
                                                                     }
                                                                  }
                                                               }
                                                               §§goto(addr0179);
                                                            }
                                                            §§goto(addr030d);
                                                         }
                                                         §§goto(addr0268);
                                                      }
                                                      §§goto(addr02e6);
                                                   }
                                                   §§goto(addr0283);
                                                }
                                                §§push(1);
                                                if(_loc12_)
                                                {
                                                   break loop18;
                                                }
                                                addr015e:
                                                if(§§pop()[§§pop()] == this.y[_loc6_])
                                                {
                                                   if(_loc11_)
                                                   {
                                                      §§push(_loc2_);
                                                      §§push(-1);
                                                      if(_loc12_ && Boolean(_loc2_))
                                                      {
                                                         break loop0;
                                                      }
                                                      addr0179:
                                                      if(§§pop() == §§pop())
                                                      {
                                                         §§push(int(_loc6_));
                                                         if(_loc11_ || Boolean(param1))
                                                         {
                                                            _loc2_ = §§pop();
                                                            if(!_loc12_)
                                                            {
                                                               _loc3_ = 1;
                                                               if(!_loc11_)
                                                               {
                                                                  §§goto(addr030d);
                                                               }
                                                            }
                                                            else
                                                            {
                                                               addr01b5:
                                                               §§push(1);
                                                               if(!(_loc12_ && Boolean(_loc2_)))
                                                               {
                                                                  _loc5_ = §§pop();
                                                               }
                                                               else
                                                               {
                                                                  §§goto(addr02e2);
                                                               }
                                                            }
                                                            continue loop0;
                                                         }
                                                         §§goto(addr0268);
                                                      }
                                                      else
                                                      {
                                                         §§push(_loc6_);
                                                         if(!(_loc12_ && Boolean(_loc3_)))
                                                         {
                                                            _loc4_ = int(§§pop());
                                                            §§goto(addr01b5);
                                                         }
                                                         else
                                                         {
                                                            §§goto(addr0283);
                                                         }
                                                      }
                                                      §§goto(addr0321);
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr0210);
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(param1.x);
                                                   if(!_loc12_)
                                                   {
                                                      addr01d4:
                                                      §§push(2);
                                                      if(!_loc12_)
                                                      {
                                                         break;
                                                      }
                                                      break loop18;
                                                   }
                                                }
                                             }
                                             §§push(§§pop()[§§pop()] == this.x[_loc6_]);
                                             if(!(_loc11_ || Boolean(param1)))
                                             {
                                                break loop19;
                                             }
                                             var _temp_27:* = §§pop();
                                             §§push(_temp_27);
                                             §§push(_temp_27);
                                             if(_loc12_)
                                             {
                                                break;
                                             }
                                             addr01fd:
                                             if(!§§pop())
                                             {
                                                break loop21;
                                             }
                                             if(!(_loc11_ || Boolean(_loc3_)))
                                             {
                                                break loop19;
                                             }
                                             §§pop();
                                             addr0210:
                                             §§push(param1.y);
                                          }
                                          §§goto(addr0213);
                                       }
                                       §§goto(addr02c1);
                                    }
                                    §§goto(addr022f);
                                 }
                                 while(true)
                                 {
                                    if(§§pop())
                                    {
                                       §§goto(addr02ec);
                                    }
                                    §§goto(addr031f);
                                 }
                              }
                              §§push(§§pop()[§§pop()] == this.y[_loc6_]);
                              if(_loc11_ || Boolean(this))
                              {
                                 addr022f:
                                 if(!§§pop())
                                 {
                                    continue loop0;
                                 }
                                 addr0234:
                                 §§push(_loc2_);
                                 §§push(-1);
                                 if(_loc12_)
                                 {
                                    addr02e6:
                                    §§push(§§pop() == §§pop() - 1);
                                    break loop19;
                                 }
                                 if(§§pop() == §§pop())
                                 {
                                    §§push(_loc6_);
                                    if(_loc11_)
                                    {
                                       _loc2_ = int(§§pop());
                                       §§push(2);
                                       if(!(_loc12_ && Boolean(_loc2_)))
                                       {
                                          addr0268:
                                          _loc3_ = §§pop();
                                          if(!_loc12_)
                                          {
                                             continue loop0;
                                          }
                                          addr028c:
                                          §§push(2);
                                          if(!(_loc12_ && Boolean(this)))
                                          {
                                             addr029c:
                                             _loc5_ = §§pop();
                                             continue loop0;
                                          }
                                          continue loop5;
                                       }
                                    }
                                    addr0321:
                                    §§push(-1);
                                    if(!(_loc12_ && Boolean(_loc3_)))
                                    {
                                       if(§§pop() == §§pop())
                                       {
                                          break loop5;
                                       }
                                       break;
                                    }
                                    continue loop14;
                                 }
                                 §§push(_loc6_);
                                 if(_loc11_ || Boolean(param1))
                                 {
                                    addr0283:
                                    §§push(int(§§pop()));
                                    if(_loc11_)
                                    {
                                       _loc4_ = §§pop();
                                       §§goto(addr028c);
                                    }
                                    else
                                    {
                                       §§goto(addr0321);
                                    }
                                 }
                                 §§goto(addr029c);
                              }
                              else
                              {
                                 addr02c0:
                                 var _temp_22:* = §§pop();
                                 addr02c1:
                                 §§push(_temp_22);
                                 if(!_temp_22)
                                 {
                                    break loop19;
                                 }
                                 if(!_loc11_)
                                 {
                                    break loop19;
                                 }
                                 §§pop();
                                 if(_loc11_ || Boolean(this))
                                 {
                                    while(true)
                                    {
                                       addr030f:
                                       §§push(_loc4_);
                                       if(_loc11_)
                                       {
                                          addr02e2:
                                          §§goto(addr02e6);
                                          §§push(this.nVertices);
                                       }
                                       _loc4_ = §§pop();
                                       if(_loc11_ || Boolean(this))
                                       {
                                          addr031f:
                                          §§push(_loc4_);
                                          break;
                                       }
                                       break loop5;
                                    }
                                    §§goto(addr0321);
                                 }
                                 addr02ec:
                                 §§push(this.nVertices);
                                 if(_loc12_)
                                 {
                                    break loop6;
                                 }
                                 §§push(int(§§pop() - 1));
                                 if(!(_loc12_ && Boolean(_loc2_)))
                                 {
                                    addr0306:
                                    _loc2_ = §§pop();
                                    if(_loc12_)
                                    {
                                       break;
                                    }
                                    addr030d:
                                    §§goto(addr030f);
                                    §§push(0);
                                 }
                              }
                           }
                           §§goto(addr0321);
                        }
                        §§push(0);
                        break;
                     }
                     var _temp_3:* = §§pop();
                  }
                  continue loop14;
               }
               return null;
            }
            _loc3_ = §§pop();
            addr00ee:
            _loc6_++;
         }
         §§goto(addr02c0);
         §§push(§§pop() == §§pop());
      }
   }
}

