package com.touchmypixel.geom
{
   import Box2D.Common.b2Settings;
   import flash.geom.Point;
   
   public class Triangulator
   {
      
      public function Triangulator()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!(_loc1_ && _loc1_))
         {
            super();
         }
      }
      
      public static function triangulatePolygon(param1:Array) : Array
      {
         var _temp_1:* = true;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = _temp_1;
         var _loc4_:Point = null;
         var _loc2_:Array = new Array();
         var _loc3_:Array = new Array();
         for each(_loc4_ in param1)
         {
            if(_loc8_)
            {
               _loc2_.push(_loc4_.x);
               if(!_loc8_)
               {
                  continue;
               }
            }
            _loc3_.push(_loc4_.y);
         }
         return triangulatePolygonFromFlatArray(_loc2_,_loc3_);
      }
      
      public static function triangulatePolygonFromFlatArray(param1:Array, param2:Array) : Array
      {
         §§push(false);
         var _loc18_:Boolean = true;
         var _loc19_:* = §§pop();
         var _loc11_:* = 0;
         var _loc12_:Array = null;
         var _loc13_:Array = null;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc16_:int = 0;
         var _loc17_:Triangle = null;
         loop6:
         while(true)
         {
            loop7:
            while(true)
            {
               loop8:
               while(true)
               {
                  loop22:
                  while(true)
                  {
                     if(_loc18_)
                     {
                        §§push(param1);
                        if(!_loc19_)
                        {
                           loop23:
                           while(true)
                           {
                              while(true)
                              {
                                 §§push(§§pop().length < 3);
                                 if(!(_loc19_ && Boolean(Triangulator)))
                                 {
                                    var _temp_30:* = §§pop();
                                    §§push(_temp_30);
                                    §§push(_temp_30);
                                    if(_loc19_)
                                    {
                                       break;
                                    }
                                    if(§§pop())
                                    {
                                       break loop23;
                                    }
                                    if(!(_loc18_ || Boolean(Triangulator)))
                                    {
                                       break loop23;
                                    }
                                 }
                                 §§pop();
                                 if(!(_loc19_ && Boolean(Triangulator)))
                                 {
                                    §§push(param2);
                                    if(!_loc19_)
                                    {
                                       §§push(§§pop().length < 3);
                                       if(!(_loc19_ && Boolean(_loc3_)))
                                       {
                                          break loop23;
                                       }
                                       break loop7;
                                    }
                                    break loop8;
                                 }
                                 break loop22;
                              }
                              if(§§pop())
                              {
                                 break loop7;
                              }
                              if(!(_loc18_ || Boolean(Triangulator)))
                              {
                                 break loop7;
                              }
                              §§pop();
                              if(_loc19_)
                              {
                                 break loop6;
                              }
                           }
                           var _temp_29:* = §§pop();
                           §§push(_temp_29);
                           §§push(_temp_29);
                           break loop24;
                        }
                        break loop8;
                     }
                     §§push(param2);
                     break loop8;
                  }
                  §§goto(addr00da);
               }
               §§push(§§pop().length == param1.length);
               if(_loc18_ || Boolean(_loc3_))
               {
                  §§push(!§§pop());
               }
               break;
            }
            if(§§pop())
            {
               if(_loc18_ || Boolean(param2))
               {
                  break;
               }
            }
            addr00da:
            var _loc3_:* = 0;
            var _loc4_:* = int(param1.length);
            var _loc5_:Array = new Array();
            var _loc6_:int = 0;
            var _loc7_:Array = new Array();
            var _loc8_:Array = new Array();
            if(!_loc19_)
            {
               _loc3_ = 0;
            }
            loop0:
            while(true)
            {
               §§push(_loc3_);
               §§push(_loc4_);
               if(!_loc18_)
               {
                  break;
               }
               if(§§pop() < §§pop())
               {
                  _loc7_[_loc3_] = param1[_loc3_];
                  _loc8_[_loc3_] = param2[_loc3_];
                  if(_loc19_)
                  {
                     loop9:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(_loc3_);
                           if(!_loc19_)
                           {
                              §§push(int(§§pop()));
                              if(_loc18_)
                              {
                                 _loc11_ = §§pop();
                                 if(!_loc18_)
                                 {
                                    break;
                                 }
                                 §§push(_loc11_);
                                 §§push(-1);
                                 if(!_loc18_)
                                 {
                                    break loop0;
                                 }
                                 if(§§pop() == §§pop())
                                 {
                                    break loop9;
                                 }
                                 §§push(_loc4_);
                              }
                              §§push(§§pop() - 1);
                           }
                           _loc4_ = §§pop();
                           _loc12_ = new Array();
                           _loc13_ = new Array();
                           if(_loc18_ || Boolean(Triangulator))
                           {
                              _loc14_ = 0;
                              §§push(0);
                              if(_loc18_ || Boolean(_loc3_))
                              {
                                 _loc3_ = §§pop();
                                 if(!(_loc19_ && Boolean(_loc3_)))
                                 {
                                    addr0217:
                                    loop5:
                                    while(true)
                                    {
                                       while(true)
                                       {
                                          §§push(_loc3_);
                                          §§push(_loc4_);
                                          if(!(_loc19_ && Boolean(param2)))
                                          {
                                             if(§§pop() >= §§pop())
                                             {
                                                §§push(_loc11_);
                                                §§push(0);
                                                if(_loc18_)
                                                {
                                                   if(§§pop() == §§pop())
                                                   {
                                                      if(_loc18_ || Boolean(Triangulator))
                                                      {
                                                         addr02a5:
                                                         §§push(_loc7_.length - 1);
                                                         if(_loc18_)
                                                         {
                                                            §§push(int(§§pop()));
                                                            if(!_loc19_)
                                                            {
                                                               addr02cb:
                                                               _loc15_ = §§pop();
                                                               addr02ce:
                                                               if(_loc11_ == _loc7_.length - 1)
                                                               {
                                                                  if(_loc18_)
                                                                  {
                                                                     addr02fa:
                                                                     _loc16_ = 0;
                                                                     addr02f9:
                                                                  }
                                                                  addr02fc:
                                                                  _loc17_ = new Triangle(_loc7_[_loc11_],_loc8_[_loc11_],_loc7_[_loc16_],_loc8_[_loc16_],_loc7_[_loc15_],_loc8_[_loc15_]);
                                                                  if(_loc18_)
                                                                  {
                                                                     _loc5_[_loc6_] = _loc17_;
                                                                     if(!_loc19_)
                                                                     {
                                                                        addr0340:
                                                                        _loc6_++;
                                                                     }
                                                                     _loc7_ = _loc12_;
                                                                     _loc8_ = _loc13_;
                                                                     while(true)
                                                                     {
                                                                        §§push(_loc4_);
                                                                        §§push(3);
                                                                        break loop0;
                                                                        _loc7_ = _loc12_;
                                                                        _loc8_ = _loc13_;
                                                                     }
                                                                     break loop6;
                                                                     addr034e:
                                                                  }
                                                                  §§goto(addr0340);
                                                               }
                                                               addr02ea:
                                                               addr02e7:
                                                               addr02e9:
                                                               §§push(int(_loc11_ + 1));
                                                               if(_loc18_ || Boolean(_loc3_))
                                                               {
                                                                  §§goto(addr02f9);
                                                               }
                                                               addr02b7:
                                                            }
                                                            §§goto(addr02fa);
                                                         }
                                                         §§goto(addr02ea);
                                                      }
                                                      §§goto(addr02ce);
                                                   }
                                                   else
                                                   {
                                                      §§push(_loc11_);
                                                      if(_loc18_)
                                                      {
                                                         §§push(§§pop() - 1);
                                                         if(!_loc19_)
                                                         {
                                                            §§goto(addr02cb);
                                                            §§push(int(§§pop()));
                                                         }
                                                         §§goto(addr02ea);
                                                      }
                                                   }
                                                   §§goto(addr02e7);
                                                }
                                                §§goto(addr02e9);
                                             }
                                             else
                                             {
                                                §§push(_loc14_);
                                                if(_loc18_)
                                                {
                                                   addr0224:
                                                   §§push(_loc11_);
                                                   if(_loc18_ || Boolean(Triangulator))
                                                   {
                                                      if(§§pop() == §§pop())
                                                      {
                                                         if(!_loc18_)
                                                         {
                                                            continue loop5;
                                                         }
                                                         _loc14_++;
                                                      }
                                                      addr0240:
                                                      _loc12_[_loc3_] = _loc7_[_loc14_];
                                                      if(!_loc18_)
                                                      {
                                                         continue loop5;
                                                      }
                                                      _loc13_[_loc3_] = _loc8_[_loc14_];
                                                      _loc14_++;
                                                      if(_loc18_ || Boolean(param2))
                                                      {
                                                         _loc3_++;
                                                         if(_loc18_)
                                                         {
                                                            continue loop5;
                                                         }
                                                         §§goto(addr02fc);
                                                      }
                                                      §§goto(addr02a5);
                                                   }
                                                   §§goto(addr02e9);
                                                }
                                             }
                                             §§goto(addr02b7);
                                          }
                                          §§goto(addr02e9);
                                       }
                                       §§goto(addr0217);
                                    }
                                    break;
                                 }
                                 §§goto(addr023e);
                              }
                              §§goto(addr0224);
                           }
                           §§goto(addr0240);
                        }
                        §§goto(addr0356);
                     }
                     return null;
                  }
                  continue;
               }
               §§goto(addr034e);
               _loc3_++;
            }
            while(§§pop() > §§pop())
            {
               _loc11_ = -1;
               if(_loc19_ && Boolean(Triangulator))
               {
                  break;
               }
               loop21:
               while(true)
               {
                  §§push(0);
                  if(_loc18_)
                  {
                     _loc3_ = §§pop();
                     if(_loc18_)
                     {
                        while(true)
                        {
                           §§push(_loc3_);
                           §§push(_loc4_);
                           if(_loc19_ && Boolean(Triangulator))
                           {
                              break loop21;
                           }
                           if(§§pop() >= §§pop())
                           {
                              break;
                           }
                           if(isEar(_loc3_,_loc7_,_loc8_))
                           {
                              continue loop9;
                           }
                           _loc3_++;
                           if(_loc18_ || Boolean(param1))
                           {
                              continue;
                           }
                           §§goto(addr01c1);
                        }
                     }
                     §§goto(addr01b1);
                  }
                  §§goto(addr01b3);
               }
               §§goto(addr01bb);
               addr01b3:
            }
            addr0356:
            var _loc9_:Triangle = new Triangle(_loc7_[1],_loc8_[1],_loc7_[2],_loc8_[2],_loc7_[0],_loc8_[0]);
            while(true)
            {
               if(!_loc19_)
               {
                  _loc5_[_loc6_] = _loc9_;
                  if(!_loc18_)
                  {
                     break;
                  }
               }
               _loc6_++;
               break;
            }
            var _loc10_:Array = new Array();
            loop13:
            while(true)
            {
               if(!(_loc19_ && Boolean(param2)))
               {
                  §§push(0);
                  if(!(_loc19_ && Boolean(Triangulator)))
                  {
                     _loc3_ = §§pop();
                     if(!(_loc19_ && Boolean(Triangulator)))
                     {
                        while(true)
                        {
                           addr0405:
                           if(_loc3_ >= _loc6_)
                           {
                              break loop13;
                           }
                           _loc10_[_loc3_] = _loc5_[_loc3_];
                           if(_loc19_)
                           {
                              break loop13;
                           }
                        }
                        break loop6;
                        addr0404:
                     }
                     addr03e7:
                     _loc3_++;
                     if(!(_loc18_ || Boolean(Triangulator)))
                     {
                        break;
                     }
                     §§goto(addr0404);
                  }
                  §§goto(addr0405);
               }
               §§goto(addr03e7);
            }
            return _loc10_;
         }
         return null;
      }
      
      public static function polygonizeTriangles(param1:Array) : Array
      {
         var _temp_1:* = true;
         var _loc11_:Boolean = false;
         var _loc12_:Boolean = _temp_1;
         var _loc2_:Array = null;
         var _loc6_:Array = null;
         var _loc7_:* = false;
         var _loc8_:* = 0;
         var _loc9_:Polygon = null;
         var _loc10_:Polygon = null;
         var _loc3_:int = 0;
         var _loc4_:* = 0;
         loop7:
         while(true)
         {
            if(_loc12_ || Boolean(param1))
            {
               if(param1 == null)
               {
                  if(!(_loc11_ && Boolean(Triangulator)))
                  {
                     break;
                  }
               }
               _loc2_ = new Array();
               _loc6_ = new Array();
               if(!_loc11_)
               {
                  _loc4_ = 0;
               }
               loop0:
               while(true)
               {
                  §§push(_loc4_);
                  §§push(param1);
                  if(_loc11_ && Boolean(param1))
                  {
                     break;
                  }
                  if(§§pop() >= §§pop().length)
                  {
                     §§push(true);
                     if(_loc12_)
                     {
                        _loc7_ = §§pop();
                        while(true)
                        {
                           §§push(_loc7_);
                        }
                        break loop7;
                     }
                     loop2:
                     while(§§pop())
                     {
                        _loc8_ = -1;
                        loop8:
                        while(true)
                        {
                           if(!(_loc11_ && Boolean(Triangulator)))
                           {
                              §§push(0);
                              if(_loc12_ || Boolean(_loc3_))
                              {
                                 _loc4_ = §§pop();
                                 if(_loc11_)
                                 {
                                    break;
                                 }
                                 while(true)
                                 {
                                    §§push(_loc4_);
                                    _loc4_++;
                                 }
                                 break loop2;
                                 addr010c:
                              }
                              while(true)
                              {
                                 §§push(param1);
                                 break loop0;
                              }
                              addr0115:
                              while(true)
                              {
                                 if(_loc12_)
                                 {
                                    break loop8;
                                 }
                                 addr012c:
                                 break;
                              }
                              §§goto(addr023f);
                              addr010e:
                           }
                           _loc4_++;
                           §§goto(addr010c);
                           addr00f1:
                        }
                        if(_loc8_ == -1)
                        {
                           §§push(false);
                           if(_loc11_)
                           {
                              continue;
                           }
                           _loc7_ = §§pop();
                           §§goto(addr012c);
                        }
                        else
                        {
                           _loc9_ = new Polygon(param1[_loc8_].x,param1[_loc8_].y);
                           loop10:
                           while(true)
                           {
                              loop11:
                              while(true)
                              {
                                 if(!(_loc11_ && Boolean(_loc2_)))
                                 {
                                    _loc6_[_loc8_] = true;
                                    if(!_loc11_)
                                    {
                                       §§push(0);
                                       if(_loc11_ && Boolean(_loc2_))
                                       {
                                          break;
                                       }
                                       _loc4_ = §§pop();
                                       if(_loc11_ && Boolean(param1))
                                       {
                                          break loop10;
                                       }
                                    }
                                 }
                                 addr0193:
                                 while(true)
                                 {
                                    §§push(_loc4_);
                                    break loop11;
                                 }
                                 §§goto(addr0193);
                                 addr0220:
                              }
                              if(§§pop() >= param1.length)
                              {
                                 break;
                              }
                              if(_loc6_[_loc4_])
                              {
                                 if(!(_loc11_ && Boolean(Triangulator)))
                                 {
                                    addr0218:
                                    _loc4_++;
                                    if(_loc11_)
                                    {
                                       break;
                                    }
                                 }
                                 §§goto(addr0220);
                              }
                              _loc10_ = _loc9_.add(param1[_loc4_]);
                              if(_loc10_ == null)
                              {
                                 while(true)
                                 {
                                    if(!(_loc11_ && Boolean(_loc3_)))
                                    {
                                       §§goto(addr0218);
                                    }
                                    §§goto(addr023d);
                                 }
                                 §§goto(addr023f);
                              }
                              while(true)
                              {
                                 if(_loc10_.isConvex())
                                 {
                                    if(!_loc12_)
                                    {
                                       break;
                                    }
                                    _loc9_ = _loc10_;
                                    if(!_loc11_)
                                    {
                                       _loc6_[_loc4_] = true;
                                    }
                                 }
                                 if(_loc9_.nVertices >= b2Settings.b2_maxPolygonVertices)
                                 {
                                    if(_loc12_)
                                    {
                                       break loop10;
                                    }
                                 }
                                 else
                                 {
                                    §§goto(addr0218);
                                 }
                                 §§goto(addr023d);
                              }
                           }
                           _loc2_[_loc3_] = _loc9_;
                           if(!(_loc11_ && Boolean(_loc3_)))
                           {
                              addr023d:
                              _loc3_++;
                           }
                        }
                        §§goto(addr023f);
                     }
                     §§goto(addr0245);
                  }
                  _loc6_[_loc4_] = false;
                  _loc4_++;
               }
               if(§§pop() >= §§pop().length)
               {
                  §§goto(addr0115);
               }
               if(_loc6_[_loc4_])
               {
                  addr00e3:
                  while(true)
                  {
                     while(true)
                     {
                        if(!(_loc11_ && Boolean(Triangulator)))
                        {
                           §§goto(addr00f1);
                        }
                        §§goto(addr011b);
                     }
                     §§goto(addr00e3);
                  }
                  addr0245:
                  var _loc5_:Array = new Array();
                  loop14:
                  while(true)
                  {
                     if(!_loc11_)
                     {
                        §§push(0);
                        if(!_loc11_)
                        {
                           _loc4_ = §§pop();
                           if(!(_loc11_ && Boolean(_loc3_)))
                           {
                              while(true)
                              {
                                 addr029f:
                                 if(_loc4_ >= _loc3_)
                                 {
                                    break loop14;
                                 }
                                 _loc5_[_loc4_] = _loc2_[_loc4_];
                                 if(_loc11_ && Boolean(param1))
                                 {
                                    break loop14;
                                 }
                              }
                              break loop7;
                              addr029d:
                           }
                           addr0295:
                           _loc4_++;
                           if(_loc11_)
                           {
                              break;
                           }
                           §§goto(addr029d);
                        }
                        §§goto(addr029f);
                     }
                     §§goto(addr0295);
                  }
                  return _loc5_;
               }
               §§push(_loc4_);
               if(_loc12_)
               {
                  §§push(int(§§pop()));
                  if(_loc12_)
                  {
                     _loc8_ = §§pop();
                     §§goto(addr011b);
                  }
                  §§goto(addr010e);
               }
               §§goto(addr011d);
            }
            break;
         }
         return null;
      }
      
      public static function isEar(param1:int, param2:Array, param3:Array) : Boolean
      {
         var _temp_1:* = true;
         var _loc14_:Boolean = false;
         var _loc15_:Boolean = _temp_1;
         var _loc4_:* = NaN;
         var _loc5_:* = NaN;
         var _loc6_:* = NaN;
         var _loc7_:* = NaN;
         loop2:
         while(true)
         {
            loop3:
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
                                 while(true)
                                 {
                                    if(_loc15_ || Boolean(param3))
                                    {
                                       §§push(0);
                                       §§push(0);
                                       if(_loc15_)
                                       {
                                          var _loc13_:* = §§pop();
                                          loop32:
                                          while(true)
                                          {
                                             loop33:
                                             while(true)
                                             {
                                                loop34:
                                                while(true)
                                                {
                                                   if(_loc15_)
                                                   {
                                                      §§push(Number(§§pop()));
                                                      if(!(_loc15_ || Boolean(param1)))
                                                      {
                                                         break;
                                                      }
                                                      _loc7_ = §§pop();
                                                      if(!(_loc15_ || Boolean(param2)))
                                                      {
                                                         break loop33;
                                                      }
                                                      §§push(_loc13_);
                                                      if(_loc14_ && Boolean(Triangulator))
                                                      {
                                                         break loop32;
                                                      }
                                                   }
                                                   while(true)
                                                   {
                                                      if(_loc15_ || Boolean(param3))
                                                      {
                                                         var _temp_44:* = §§pop();
                                                         §§push(_temp_44);
                                                         §§push(_temp_44);
                                                         if(_loc14_)
                                                         {
                                                            break;
                                                         }
                                                         _loc13_ = §§pop();
                                                         if(_loc15_ || Boolean(param2))
                                                         {
                                                            §§push(Number(§§pop()));
                                                            if(_loc14_)
                                                            {
                                                               break loop34;
                                                            }
                                                            _loc6_ = §§pop();
                                                            if(!_loc15_)
                                                            {
                                                               break loop33;
                                                            }
                                                            §§push(_loc13_);
                                                            if(!(_loc15_ || Boolean(param3)))
                                                            {
                                                               break loop32;
                                                            }
                                                         }
                                                         if(_loc14_)
                                                         {
                                                            break loop30;
                                                         }
                                                      }
                                                      var _temp_47:* = §§pop();
                                                      §§push(_temp_47);
                                                      §§push(_temp_47);
                                                      if(_loc15_ || Boolean(param2))
                                                      {
                                                         break;
                                                      }
                                                      break loop29;
                                                   }
                                                   _loc13_ = §§pop();
                                                   if(!(_loc14_ && Boolean(param3)))
                                                   {
                                                      break loop32;
                                                   }
                                                   §§goto(addr00e1);
                                                }
                                                §§goto(addr00dd);
                                             }
                                             addr00e1:
                                             §§push(Number(_loc13_));
                                             if(_loc14_)
                                             {
                                                break loop28;
                                             }
                                             _loc4_ = §§pop();
                                             if(_loc14_ && Boolean(param3))
                                             {
                                                break loop27;
                                             }
                                             §§push(param1 >= param2.length);
                                             if(!_loc15_)
                                             {
                                                break loop25;
                                             }
                                             var _temp_37:* = §§pop();
                                             §§push(_temp_37);
                                             §§push(_temp_37);
                                             if(!(_loc15_ || Boolean(param3)))
                                             {
                                                break loop26;
                                             }
                                             if(§§pop())
                                             {
                                                break loop25;
                                             }
                                             if(_loc14_)
                                             {
                                                break loop3;
                                             }
                                             §§pop();
                                             if(_loc14_ && Boolean(param3))
                                             {
                                                break loop2;
                                             }
                                          }
                                          addr00dd:
                                          _loc5_ = Number(§§pop());
                                          break loop33;
                                       }
                                       break;
                                    }
                                    §§push(param1);
                                    if(!(_loc14_ && Boolean(param3)))
                                    {
                                       §§push(0);
                                       if(_loc15_ || Boolean(param3))
                                       {
                                          break loop29;
                                       }
                                       break;
                                    }
                                    §§goto(addr019a);
                                 }
                                 §§goto(addr0198);
                              }
                              §§goto(addr0196);
                           }
                           §§push(§§pop() < §§pop());
                           if(!_loc14_)
                           {
                              break loop25;
                           }
                           §§goto(addr0166);
                        }
                        §§goto(addr0199);
                     }
                     §§goto(addr0195);
                  }
                  if(!§§pop())
                  {
                     if(_loc14_ && Boolean(param2))
                     {
                        break loop3;
                     }
                     addr0166:
                     §§pop();
                     if(!_loc14_)
                     {
                        break loop2;
                     }
                     §§goto(addr0193);
                  }
                  §§goto(addr0181);
               }
               var _temp_34:* = §§pop();
               §§push(_temp_34);
               return _temp_34;
            }
            return §§pop();
         }
         §§push(param2.length < 3);
         if(_loc15_ || Boolean(Triangulator))
         {
            addr0181:
            addr0195:
            addr0199:
            addr0196:
            addr019a:
            addr0198:
            if(§§pop())
            {
               if(_loc15_ || Boolean(Triangulator))
               {
                  addr0193:
                  §§push(false);
                  break loop3;
               }
            }
            var _loc8_:* = int(param1 + 1);
            §§push(param1);
            if(_loc15_ || Boolean(param1))
            {
               §§push(int(§§pop() - 1));
            }
            var _loc9_:* = §§pop();
            loop4:
            while(true)
            {
               while(true)
               {
                  while(true)
                  {
                     §§push(param1);
                     if(!(_loc14_ && Boolean(param1)))
                     {
                        if(§§pop() == 0)
                        {
                           if(!_loc15_)
                           {
                              continue loop15;
                           }
                           loop20:
                           while(true)
                           {
                              loop21:
                              while(true)
                              {
                                 §§push(param2);
                                 if(_loc15_ || Boolean(param2))
                                 {
                                    §§push(§§pop()[0] - param2[param2.length - 1]);
                                    if(!_loc15_)
                                    {
                                       break;
                                    }
                                    _loc4_ = §§pop();
                                    while(true)
                                    {
                                       loop23:
                                       while(true)
                                       {
                                          while(true)
                                          {
                                             §§push(param3);
                                             §§push(0);
                                             if(_loc15_ || Boolean(Triangulator))
                                             {
                                                _loc5_ = §§pop()[§§pop()] - param3[param3.length - 1];
                                                §§push(param2[1] - param2[0]);
                                                if(_loc14_ && Boolean(param1))
                                                {
                                                   break loop21;
                                                }
                                                §§push(Number(§§pop()));
                                                if(_loc15_ || Boolean(param2))
                                                {
                                                   _loc6_ = §§pop();
                                                   §§push(param3);
                                                   §§push(1);
                                                   if(!_loc15_)
                                                   {
                                                      break loop20;
                                                   }
                                                   §§push(§§pop()[§§pop()] - param3[0]);
                                                   if(_loc15_ || Boolean(param3))
                                                   {
                                                      _loc7_ = Number(§§pop());
                                                      §§push(param2);
                                                      if(_loc14_ && Boolean(param1))
                                                      {
                                                         break loop23;
                                                      }
                                                      §§push(int(§§pop().length - 1));
                                                      if(!(_loc15_ || Boolean(param3)))
                                                      {
                                                         break loop4;
                                                      }
                                                      _loc9_ = §§pop();
                                                      §§goto(addr03cb);
                                                   }
                                                }
                                                else
                                                {
                                                   §§goto(addr02eb);
                                                }
                                             }
                                             else
                                             {
                                                §§goto(addr02bc);
                                             }
                                             §§goto(addr02f2);
                                          }
                                          §§goto(addr02fa);
                                       }
                                    }
                                    §§goto(addr035a);
                                 }
                                 break loop23;
                              }
                              §§goto(addr03e4);
                           }
                           §§goto(addr02fd);
                        }
                        else
                        {
                           §§push(param1);
                           if(_loc14_)
                           {
                              break loop4;
                           }
                        }
                     }
                     if(§§pop() != param2.length - 1)
                     {
                        §§push(param2);
                        break;
                     }
                     continue loop15;
                  }
                  §§push(param1);
                  if(!(_loc14_ && Boolean(param2)))
                  {
                     §§push(§§pop()[§§pop()] - param2[param1 - 1]);
                     if(!_loc15_)
                     {
                        break loop15;
                     }
                     §§push(Number(§§pop()));
                     if(!(_loc15_ || Boolean(param3)))
                     {
                        break loop14;
                     }
                     §§goto(addr0358);
                  }
                  §§goto(addr03b2);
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
                        while(true)
                        {
                           while(true)
                           {
                              §§push(param2);
                              §§push(param1);
                              if(!_loc14_)
                              {
                                 loop18:
                                 while(true)
                                 {
                                    §§push(§§pop()[§§pop()] - param2[param1 - 1]);
                                    if(!_loc14_)
                                    {
                                       _loc4_ = §§pop();
                                       §§push(param3);
                                       §§push(param1);
                                       if(_loc15_)
                                       {
                                          addr02bc:
                                          while(true)
                                          {
                                             §§push(§§pop()[§§pop()] - param3[param1 - 1]);
                                             if(!_loc14_)
                                             {
                                                _loc5_ = §§pop();
                                                if(_loc14_)
                                                {
                                                   break;
                                                }
                                                §§push(param2);
                                                if(_loc14_ && Boolean(param1))
                                                {
                                                   break loop11;
                                                }
                                                §§push(§§pop()[0] - param2[param1]);
                                                if(!_loc15_)
                                                {
                                                   addr0358:
                                                   _loc4_ = §§pop();
                                                   break loop18;
                                                }
                                             }
                                             addr02f2:
                                             _loc6_ = §§pop();
                                             if(!_loc14_)
                                             {
                                                break;
                                             }
                                             break loop18;
                                          }
                                          addr02fa:
                                       }
                                       addr02fd:
                                       _loc7_ = §§pop()[§§pop()] - param3[param1];
                                       if(!(_loc14_ && Boolean(param2)))
                                       {
                                          §§push(0);
                                          break loop4;
                                       }
                                       break loop13;
                                    }
                                    §§goto(addr0358);
                                 }
                                 addr035a:
                              }
                              §§push(§§pop()[§§pop()] - param3[param1 - 1]);
                              if(_loc15_)
                              {
                                 §§push(Number(§§pop()));
                                 break loop14;
                              }
                              break loop12;
                           }
                           §§goto(addr03b2);
                        }
                        §§goto(addr03c9);
                     }
                     _loc5_ = §§pop();
                     if(!_loc15_)
                     {
                        break;
                     }
                     §§push(param2);
                     if(!_loc14_)
                     {
                        §§push(param1);
                        §§push(1);
                        if(!_loc14_)
                        {
                           §§push(§§pop() + §§pop());
                           if(!(_loc14_ && Boolean(param1)))
                           {
                              while(true)
                              {
                                 §§push(§§pop()[§§pop()] - param2[param1]);
                                 if(!(_loc14_ && Boolean(Triangulator)))
                                 {
                                    _loc6_ = §§pop();
                                    if(_loc15_)
                                    {
                                       break loop13;
                                    }
                                    §§goto(addr03cb);
                                 }
                                 §§goto(addr03db);
                              }
                              §§goto(addr03e4);
                           }
                           §§goto(addr03b5);
                        }
                        §§goto(addr03b4);
                     }
                     §§goto(addr03b1);
                  }
                  §§goto(addr03b0);
               }
               §§goto(addr0415);
            }
            _loc8_ = §§pop();
            while(true)
            {
               if(!(_loc14_ && Boolean(param1)))
               {
                  addr03cb:
                  while(true)
                  {
                     §§push(_loc4_);
                     if(_loc15_ || Boolean(param2))
                     {
                        addr03db:
                        §§push(_loc7_);
                        if(!_loc15_)
                        {
                           break;
                        }
                        §§push(§§pop() * §§pop());
                     }
                     addr03e4:
                     §§push(_loc6_);
                     if(_loc15_ || Boolean(param1))
                     {
                        break;
                     }
                     addr0405:
                     §§push(§§pop() - §§pop());
                     if(!(_loc14_ && Boolean(param3)))
                     {
                        §§push(Number(§§pop()));
                     }
                  }
                  addr03f4:
                  §§push(§§pop() * _loc5_);
                  if(_loc14_ && Boolean(param3))
                  {
                     break;
                  }
                  §§goto(addr0405);
               }
               else
               {
                  addr03b0:
                  addr03b5:
                  addr03b4:
                  addr03b1:
                  addr03b2:
                  §§push(param3[param1 + 1] - param3[param1]);
                  if(_loc15_)
                  {
                     while(true)
                     {
                        §§push(Number(§§pop()));
                        if(!_loc14_)
                        {
                           addr03c9:
                           _loc7_ = §§pop();
                           §§goto(addr03cb);
                        }
                        §§goto(addr03e4);
                     }
                     §§goto(addr03f4);
                  }
               }
               addr0415:
               var _temp_12:* = §§pop();
               §§push(_temp_12);
               §§push(_temp_12);
               break;
            }
            var _loc10_:* = §§pop();
            if(§§pop() < 0)
            {
               if(!(_loc14_ && Boolean(param1)))
               {
                  return false;
               }
            }
            var _loc11_:Triangle = new Triangle(param2[param1],param3[param1],param2[_loc8_],param3[_loc8_],param2[_loc9_],param3[_loc9_]);
            var _loc12_:int = 0;
            loop0:
            while(true)
            {
               §§push(_loc12_);
               loop1:
               while(true)
               {
                  if(§§pop() < param2.length)
                  {
                     loop9:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(_loc12_);
                           if(_loc15_ || Boolean(param3))
                           {
                              §§push(param1);
                              if(_loc14_ && Boolean(param1))
                              {
                                 break loop1;
                              }
                              var _temp_17:* = §§pop() == §§pop();
                              §§push(_temp_17);
                              §§push(_temp_17);
                              if(!(_loc15_ || Boolean(param2)))
                              {
                                 break;
                              }
                              if(§§pop())
                              {
                                 break loop9;
                              }
                              §§pop();
                              if(_loc14_)
                              {
                                 continue loop0;
                              }
                              §§push(_loc12_);
                              if(!_loc15_)
                              {
                                 continue loop1;
                              }
                           }
                           §§push(_loc9_);
                           if(!(_loc14_ && Boolean(param1)))
                           {
                              §§push(§§pop() == §§pop());
                              break loop9;
                           }
                           break loop1;
                        }
                        if(!§§pop())
                        {
                           if(_loc14_)
                           {
                              break loop0;
                           }
                           §§pop();
                           §§push(_loc12_);
                           if(_loc15_ || Boolean(param3))
                           {
                              §§push(_loc8_);
                              break loop1;
                           }
                           continue loop1;
                        }
                        addr04d1:
                        if(§§pop())
                        {
                           continue loop0;
                        }
                        §§push(_loc11_.isInside(param2[_loc12_],param3[_loc12_]));
                        if(!_loc15_)
                        {
                           break loop0;
                        }
                        if(!§§pop())
                        {
                           continue loop0;
                        }
                        §§push(false);
                        if(_loc15_)
                        {
                           break loop0;
                        }
                     }
                     var _temp_15:* = §§pop();
                     §§push(_temp_15);
                     §§push(_temp_15);
                     break loop10;
                  }
                  §§push(true);
                  return §§pop();
               }
               §§goto(addr04d1);
               _loc12_++;
            }
            return §§pop();
         }
         break loop3;
      }
   }
}

