package Box2D.Collision
{
   import Box2D.Collision.Shapes.*;
   import Box2D.Common.*;
   import Box2D.Common.Math.*;
   
   public class b2Collision
   {
      
      public static const b2_nullFeature:uint = 255;
      
      private static var b2CollidePolyTempVec:b2Vec2;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      if(_loc1_)
      {
         b2_nullFeature = 255;
         if(_loc1_ || Boolean(b2Collision))
         {
            b2CollidePolyTempVec = new b2Vec2();
         }
      }
      
      public function b2Collision()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!_loc1_)
         {
            super();
         }
      }
      
      public static function ClipSegmentToLine(param1:Array, param2:Array, param3:b2Vec2, param4:Number) : int
      {
         §§push(false);
         var _loc15_:Boolean = true;
         var _loc16_:* = §§pop();
         var _loc5_:ClipVertex = null;
         var _loc6_:* = 0;
         var _loc7_:b2Vec2 = null;
         var _loc8_:b2Vec2 = null;
         var _loc9_:* = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:b2Vec2 = null;
         var _loc13_:ClipVertex = null;
         if(_loc15_)
         {
            _loc6_ = 0;
         }
         _loc5_ = param2[0];
         _loc7_ = _loc5_.v;
         _loc5_ = param2[1];
         _loc8_ = _loc5_.v;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop15:
               while(true)
               {
                  while(true)
                  {
                     if(_loc15_)
                     {
                        §§push(b2Math.b2Dot(param3,_loc7_));
                        if(!(_loc15_ || Boolean(param1)))
                        {
                           break;
                        }
                        §§push(param4);
                        if(_loc16_ && Boolean(param2))
                        {
                           break loop15;
                        }
                        §§push(§§pop() - §§pop());
                        if(_loc16_)
                        {
                           break loop1;
                        }
                        §§push(Number(§§pop()));
                        if(_loc16_ && Boolean(param1))
                        {
                           break loop0;
                        }
                        _loc9_ = §§pop();
                     }
                     §§push(b2Math.b2Dot(param3,_loc8_));
                     if(!(_loc16_ && Boolean(param2)))
                     {
                        break;
                     }
                     break loop1;
                  }
                  §§push(param4);
                  break;
               }
               §§push(§§pop() - §§pop());
               if(!(_loc16_ && Boolean(param3)))
               {
                  break;
               }
               break loop0;
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc10_:* = §§pop();
         loop2:
         while(true)
         {
            while(true)
            {
               if(_loc15_ || Boolean(param1))
               {
                  §§push(_loc9_);
                  §§push(0);
                  if(_loc16_ && Boolean(param3))
                  {
                     break;
                  }
                  if(§§pop() > §§pop())
                  {
                     break loop2;
                  }
               }
               loop10:
               while(true)
               {
                  loop11:
                  while(true)
                  {
                     §§push(param1);
                     if(!(_loc16_ && Boolean(param2)))
                     {
                        §§push(_loc6_);
                        if(!_loc16_)
                        {
                           var _temp_20:* = §§pop();
                           §§push(_temp_20);
                           §§push(_temp_20);
                           if(!_loc15_)
                           {
                              break;
                           }
                           while(true)
                           {
                              §§push(§§pop() + 1);
                              if(_loc15_ || Boolean(param1))
                              {
                                 _loc6_ = §§pop();
                                 if(!(_loc16_ && Boolean(b2Collision)))
                                 {
                                    var _temp_23:* = §§pop();
                                    §§push(_temp_23);
                                    §§push(_temp_23);
                                    if(_loc16_)
                                    {
                                       break loop11;
                                    }
                                    addr0142:
                                    var _loc14_:* = §§pop();
                                    if(!_loc15_)
                                    {
                                       break;
                                    }
                                    while(true)
                                    {
                                       §§push(param2);
                                       if(!(_loc16_ && Boolean(param2)))
                                       {
                                          §§push(0);
                                          if(!_loc16_)
                                          {
                                             §§pop()[§§pop()] = §§pop()[§§pop()];
                                             if(!_loc16_)
                                             {
                                                break loop2;
                                             }
                                             break;
                                          }
                                       }
                                       else
                                       {
                                          §§goto(addr01d2);
                                       }
                                       §§goto(addr01d4);
                                    }
                                    §§goto(addr01da);
                                 }
                                 §§goto(addr01ce);
                              }
                              §§goto(addr0142);
                           }
                           §§goto(addr01d1);
                        }
                     }
                     else
                     {
                        addr0198:
                        §§push(_loc6_);
                        if(!(_loc15_ || Boolean(param2)))
                        {
                           break loop6;
                        }
                     }
                     var _temp_26:* = §§pop();
                     §§push(_temp_26);
                     §§push(_temp_26);
                     if(_loc15_ || Boolean(param1))
                     {
                        break;
                     }
                     break loop10;
                  }
                  §§push(§§pop() + 1);
                  if(!_loc16_)
                  {
                     break;
                  }
                  §§goto(addr01cf);
               }
               _loc6_ = §§pop();
               if(!(_loc15_ || Boolean(param2)))
               {
                  break loop6;
               }
               addr01ce:
               var _temp_17:* = §§pop();
               addr01d4:
               _loc14_ = §§pop();
               §§pop()[_loc14_] = param2[1];
               addr01da:
               if(!(_loc15_ || Boolean(param3)))
               {
                  break loop5;
               }
               §§push(_loc9_);
               §§push(_loc10_);
               if(!(_loc15_ || Boolean(param2)))
               {
                  break loop4;
               }
               §§goto(addr01fc);
               addr01d2:
               addr01d1:
               addr01cf:
            }
            while(true)
            {
               if(§§pop() <= §§pop())
               {
                  §§push(param1);
                  if(!_loc15_)
                  {
                     break;
                  }
                  §§goto(addr0198);
               }
               §§goto(addr01ea);
            }
            §§goto(addr0223);
         }
         loop4:
         while(true)
         {
            while(true)
            {
               while(true)
               {
                  while(true)
                  {
                     §§push(_loc10_);
                     §§push(0);
                     if(!(_loc16_ && Boolean(b2Collision)))
                     {
                        break loop3;
                     }
                     addr01fc:
                     §§push(§§pop() * §§pop());
                     §§push(0);
                     if(!(_loc16_ && Boolean(param2)))
                     {
                        break loop4;
                     }
                     §§goto(addr021e);
                  }
                  §§goto(addr0223);
               }
               _loc5_ = §§pop()[§§pop()];
               _loc12_ = _loc5_.v;
               §§push(_loc12_);
               §§push(_loc7_.x);
               if(_loc15_)
               {
                  §§push(_loc11_);
                  if(!(_loc16_ && Boolean(b2Collision)))
                  {
                     §§push(_loc8_.x);
                     if(_loc15_)
                     {
                        §§push(§§pop() - _loc7_.x);
                     }
                     §§push(§§pop() * §§pop());
                  }
                  §§push(§§pop() + §§pop());
               }
               §§pop().x = §§pop();
               if(_loc15_)
               {
                  §§push(_loc12_);
                  §§push(_loc7_.y);
                  if(_loc15_ || Boolean(b2Collision))
                  {
                     §§push(_loc11_);
                     if(!_loc16_)
                     {
                        §§push(_loc8_.y);
                        if(!(_loc16_ && Boolean(b2Collision)))
                        {
                           §§push(§§pop() - _loc7_.y);
                        }
                        §§push(§§pop() * §§pop());
                     }
                     §§push(§§pop() + §§pop());
                  }
                  §§pop().y = §§pop();
               }
               _loc5_ = param1[_loc6_];
               while(true)
               {
                  if(_loc15_)
                  {
                     if(_loc9_ <= 0)
                     {
                        §§push(param2);
                        break;
                     }
                  }
                  §§push(param2);
                  if(_loc16_)
                  {
                     break;
                  }
                  while(true)
                  {
                     §§push(0);
                     if(!(_loc16_ && Boolean(param2)))
                     {
                        _loc13_ = §§pop()[§§pop()];
                        if(_loc16_ && Boolean(param1))
                        {
                           break;
                        }
                        _loc5_.id = _loc13_.id;
                        if(!_loc15_)
                        {
                           break;
                        }
                     }
                     else
                     {
                        addr02fb:
                        _loc13_ = §§pop()[§§pop()];
                        if(!(_loc16_ && Boolean(param2)))
                        {
                           _loc5_.id = _loc13_.id;
                        }
                     }
                     _loc6_++;
                     break;
                  }
                  §§goto(addr0327);
               }
               §§goto(addr02fb);
            }
            addr0223:
            §§push(param1);
            §§push(_loc6_);
            break loop6;
         }
         if(§§pop() < §§pop())
         {
            addr021e:
            §§push(_loc9_);
            §§push(_loc9_);
            if(_loc15_)
            {
               §§push(§§pop() - _loc10_);
            }
            _loc11_ = §§pop() / §§pop();
            break loop5;
         }
         addr0327:
         return _loc6_;
      }
      
      public static function EdgeSeparation(param1:b2PolygonShape, param2:b2XForm, param3:int, param4:b2PolygonShape, param5:b2XForm) : Number
      {
         var _temp_1:* = true;
         var _loc26_:Boolean = false;
         var _loc27_:Boolean = _temp_1;
         var _loc11_:b2Mat22 = null;
         var _loc12_:b2Vec2 = null;
         var _loc25_:* = NaN;
         §§push(param1.m_vertexCount);
         if(_loc27_)
         {
            §§push(int(§§pop()));
         }
         var _loc6_:* = §§pop();
         var _loc7_:Array = param1.m_vertices;
         var _loc8_:Array = param1.m_normals;
         §§push(param4.m_vertexCount);
         if(!_loc26_)
         {
            §§push(int(§§pop()));
         }
         var _loc9_:* = §§pop();
         var _loc10_:Array = param4.m_vertices;
         _loc11_ = param2.R;
         _loc12_ = _loc8_[param3];
         loop1:
         while(true)
         {
            while(true)
            {
               §§push(_loc11_.col1.x);
               if(!_loc26_)
               {
                  §§push(_loc12_.x);
                  if(_loc26_ && Boolean(b2Collision))
                  {
                     break;
                  }
                  §§push(§§pop() * §§pop());
                  if(!(_loc27_ || Boolean(param3)))
                  {
                     break loop1;
                  }
               }
               §§push(_loc11_.col2.x);
               if(_loc27_ || Boolean(param2))
               {
                  break;
               }
               addr00ae:
               §§push(§§pop() + §§pop());
               if(!(_loc26_ && Boolean(param1)))
               {
                  §§push(Number(§§pop()));
               }
               break loop1;
            }
            §§goto(addr00ae);
         }
         var _loc13_:* = §§pop();
         §§push(_loc11_.col1.y);
         if(!(_loc26_ && Boolean(param2)))
         {
            loop3:
            while(true)
            {
               while(true)
               {
                  §§push(_loc12_.x);
                  if(_loc27_ || Boolean(param3))
                  {
                     §§push(§§pop() * §§pop());
                     if(!_loc27_)
                     {
                        break;
                     }
                     §§push(_loc11_.col2.y);
                     if(!_loc27_)
                     {
                        break loop3;
                     }
                  }
                  §§push(§§pop() * _loc12_.y);
                  break loop3;
               }
            }
            §§push(§§pop() + §§pop());
            if(!_loc26_)
            {
               break loop4;
            }
         }
         var _loc14_:* = §§pop();
         loop5:
         while(true)
         {
            while(true)
            {
               _loc11_ = param5.R;
               §§push(_loc11_.col1.x);
               if(_loc27_)
               {
                  §§push(_loc13_);
                  if(_loc26_)
                  {
                     break;
                  }
                  §§push(§§pop() * §§pop());
                  if(!_loc27_)
                  {
                     break loop5;
                  }
               }
               §§push(_loc11_.col1.y);
               if(_loc27_ || Boolean(param2))
               {
                  §§push(§§pop() * _loc14_);
               }
               break;
            }
            §§push(§§pop() + §§pop());
            if(_loc27_ || Boolean(param1))
            {
               §§push(Number(§§pop()));
            }
            break;
         }
         var _loc15_:* = §§pop();
         loop7:
         while(true)
         {
            while(true)
            {
               §§push(_loc11_.col2.x);
               if(_loc27_ || Boolean(param1))
               {
                  §§push(_loc13_);
                  if(!_loc27_)
                  {
                     break;
                  }
                  §§push(§§pop() * §§pop());
                  if(_loc26_)
                  {
                     break loop7;
                  }
               }
               §§push(_loc11_.col2.y);
               if(!_loc26_)
               {
                  break;
               }
               addr0185:
               §§push(§§pop() + §§pop());
               if(_loc27_ || Boolean(b2Collision))
               {
                  §§push(Number(§§pop()));
               }
               break loop7;
            }
            §§goto(addr0185);
         }
         var _loc16_:* = §§pop();
         var _loc17_:* = 0;
         var _loc18_:* = Number.MAX_VALUE;
         var _loc19_:int = 0;
         loop0:
         while(_loc19_ < _loc9_)
         {
            loop9:
            while(true)
            {
               loop10:
               while(true)
               {
                  _loc12_ = _loc10_[_loc19_];
                  §§push(_loc12_.x);
                  if(_loc27_)
                  {
                     loop11:
                     while(true)
                     {
                        §§push(_loc15_);
                        if(_loc27_ || Boolean(param1))
                        {
                           while(true)
                           {
                              §§push(§§pop() * §§pop());
                              §§push(_loc12_.y);
                              if(!(_loc26_ && Boolean(param1)))
                              {
                                 §§push(§§pop() * _loc16_);
                                 if(!(_loc27_ || Boolean(b2Collision)))
                                 {
                                    break;
                                 }
                              }
                              §§push(§§pop() + §§pop());
                              if(_loc26_ && Boolean(param2))
                              {
                                 break loop11;
                              }
                              var _temp_12:* = Number(§§pop());
                              §§push(_temp_12);
                              §§push(_temp_12);
                              if(!(_loc26_ && Boolean(param3)))
                              {
                                 break;
                              }
                           }
                           _loc25_ = §§pop();
                        }
                        if(§§pop() < §§pop())
                        {
                           if(!_loc26_)
                           {
                              §§push(_loc25_);
                              if(_loc27_)
                              {
                                 break;
                              }
                              break loop9;
                           }
                        }
                        break loop10;
                     }
                  }
                  §§push(Number(§§pop()));
                  break loop9;
               }
               _loc19_++;
               continue loop0;
            }
            _loc18_ = §§pop();
            if(!(_loc26_ && Boolean(b2Collision)))
            {
               §§push(_loc19_);
               if(_loc27_)
               {
                  §§push(int(§§pop()));
               }
               _loc17_ = §§pop();
               if(!_loc26_)
               {
                  break loop10;
               }
            }
         }
         _loc12_ = _loc7_[param3];
         _loc11_ = param2.R;
         while(true)
         {
            §§push(param2.position.x);
            if(_loc27_ || Boolean(param2))
            {
               §§push(_loc11_.col1.x);
               if(!(_loc26_ && Boolean(param2)))
               {
                  loop14:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(_loc12_.x);
                        if(_loc27_)
                        {
                           §§push(§§pop() * §§pop());
                           if(!(_loc27_ || Boolean(param2)))
                           {
                              break;
                           }
                           §§push(_loc11_.col2.x);
                           if(!_loc27_)
                           {
                              break loop14;
                           }
                        }
                        §§push(§§pop() * _loc12_.y);
                        break loop14;
                     }
                  }
                  §§push(§§pop() + §§pop());
                  break loop15;
               }
               §§push(§§pop() + §§pop());
               if(!(_loc27_ || Boolean(param1)))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc20_:* = §§pop();
         while(true)
         {
            §§push(param2.position.y);
            if(_loc27_ || Boolean(b2Collision))
            {
               loop17:
               while(true)
               {
                  while(true)
                  {
                     §§push(_loc11_.col1.y);
                     if(_loc27_)
                     {
                        §§push(_loc12_.x);
                        if(!(_loc27_ || Boolean(param3)))
                        {
                           break;
                        }
                        §§push(§§pop() * §§pop());
                        if(!(_loc27_ || Boolean(param3)))
                        {
                           break loop17;
                        }
                     }
                     §§push(_loc11_.col2.y);
                     if(_loc27_)
                     {
                        §§push(§§pop() * _loc12_.y);
                     }
                     break;
                  }
                  §§push(§§pop() + §§pop());
                  break;
               }
               §§push(§§pop() + §§pop());
               if(!_loc27_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc21_:* = §§pop();
         _loc12_ = _loc10_[_loc17_];
         _loc11_ = param5.R;
         §§push(param5.position.x);
         if(!(_loc26_ && Boolean(param3)))
         {
            §§push(_loc11_.col1.x);
            if(!(_loc26_ && Boolean(param3)))
            {
               while(true)
               {
                  §§push(_loc12_.x);
                  if(!(_loc26_ && Boolean(b2Collision)))
                  {
                     §§push(§§pop() * §§pop());
                     if(!_loc27_)
                     {
                        break;
                     }
                     §§push(_loc11_.col2.x);
                     if(!_loc26_)
                     {
                        §§push(§§pop() * _loc12_.y);
                     }
                  }
                  §§push(§§pop() + §§pop());
                  break;
               }
            }
            §§push(§§pop() + §§pop());
            if(_loc27_ || Boolean(b2Collision))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc22_:* = §§pop();
         §§push(param5.position.y);
         if(!_loc26_)
         {
            loop20:
            while(true)
            {
               while(true)
               {
                  §§push(_loc11_.col1.y);
                  if(_loc27_ || Boolean(param1))
                  {
                     §§push(_loc12_.x);
                     if(_loc26_ && Boolean(param1))
                     {
                        break;
                     }
                     §§push(§§pop() * §§pop());
                     if(_loc26_)
                     {
                        break loop20;
                     }
                  }
                  §§push(_loc11_.col2.y);
                  if(_loc27_ || Boolean(param2))
                  {
                     break;
                  }
                  addr03fb:
                  §§push(§§pop() + §§pop());
                  break loop20;
               }
               §§goto(addr03fb);
            }
            §§push(§§pop() + §§pop());
            if(_loc27_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc23_:* = §§pop();
         loop22:
         while(true)
         {
            while(true)
            {
               if(!_loc26_)
               {
                  §§push(_loc22_);
                  §§push(_loc20_);
                  if(!_loc27_)
                  {
                     break loop22;
                  }
                  §§push(§§pop() - §§pop());
                  if(_loc26_)
                  {
                     break;
                  }
                  _loc22_ = §§pop();
                  if(!_loc26_)
                  {
                     §§push(_loc23_);
                     §§push(_loc21_);
                     if(_loc26_)
                     {
                        break loop22;
                     }
                     _loc23_ = §§pop() - §§pop();
                  }
               }
               §§push(_loc22_);
               break;
            }
            §§push(_loc13_);
            if(!(_loc26_ && Boolean(b2Collision)))
            {
               §§push(§§pop() * §§pop());
               §§push(_loc23_);
               if(!_loc26_)
               {
                  break;
               }
            }
            §§goto(addr0469);
         }
         addr0469:
         §§push(§§pop() * _loc14_);
         if(_loc27_)
         {
            var _temp_28:* = §§pop() + §§pop();
            §§push(_temp_28);
            §§push(_temp_28);
         }
         var _loc24_:* = §§pop();
         return §§pop();
      }
      
      public static function FindMaxSeparation(param1:Array, param2:b2PolygonShape, param3:b2XForm, param4:b2PolygonShape, param5:b2XForm) : Number
      {
         var _temp_1:* = true;
         var _loc26_:Boolean = false;
         var _loc27_:Boolean = _temp_1;
         var _loc8_:b2Vec2 = null;
         var _loc9_:b2Mat22 = null;
         var _loc22_:* = 0;
         var _loc23_:* = NaN;
         var _loc24_:* = 0;
         var _loc25_:* = NaN;
         §§push(param2.m_vertexCount);
         if(_loc27_ || Boolean(param2))
         {
            §§push(int(§§pop()));
         }
         var _loc6_:* = §§pop();
         var _loc7_:Array = param2.m_normals;
         _loc9_ = param5.R;
         _loc8_ = param4.m_centroid;
         while(true)
         {
            §§push(param5.position.x);
            if(!(_loc26_ && Boolean(param2)))
            {
               loop3:
               while(true)
               {
                  while(true)
                  {
                     §§push(_loc9_.col1.x);
                     if(_loc27_ || Boolean(param3))
                     {
                        §§push(_loc8_.x);
                        if(_loc26_ && Boolean(param3))
                        {
                           break;
                        }
                        §§push(§§pop() * §§pop());
                        if(!_loc27_)
                        {
                           break loop3;
                        }
                     }
                     §§push(_loc9_.col2.x);
                     if(_loc27_ || Boolean(param3))
                     {
                        §§push(§§pop() * _loc8_.y);
                     }
                     break;
                  }
                  §§push(§§pop() + §§pop());
                  break;
               }
               §§push(§§pop() + §§pop());
               if(_loc26_ && Boolean(param3))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc10_:* = §§pop();
         §§push(param5.position.y);
         if(!(_loc26_ && Boolean(param3)))
         {
            §§push(_loc9_.col1.y);
            if(!(_loc26_ && Boolean(param3)))
            {
               loop5:
               while(true)
               {
                  while(true)
                  {
                     §§push(_loc8_.x);
                     if(_loc27_)
                     {
                        §§push(§§pop() * §§pop());
                        if(!(_loc27_ || Boolean(param1)))
                        {
                           break;
                        }
                        §§push(_loc9_.col2.y);
                        if(!(_loc27_ || Boolean(param2)))
                        {
                           break loop5;
                        }
                     }
                     §§push(§§pop() * _loc8_.y);
                     break loop5;
                  }
               }
               §§push(§§pop() + §§pop());
               break loop6;
            }
            §§push(§§pop() + §§pop());
            if(!(_loc26_ && Boolean(param1)))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc11_:* = §§pop();
         _loc9_ = param3.R;
         _loc8_ = param2.m_centroid;
         loop7:
         while(true)
         {
            loop8:
            while(true)
            {
               loop38:
               while(true)
               {
                  loop39:
                  while(true)
                  {
                     loop40:
                     while(true)
                     {
                        if(_loc27_ || Boolean(param2))
                        {
                           loop41:
                           while(true)
                           {
                              §§push(_loc10_);
                              if(_loc27_ || Boolean(b2Collision))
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
                                                while(true)
                                                {
                                                   §§push(param3.position);
                                                   if(!(_loc26_ && Boolean(param2)))
                                                   {
                                                      §§push(§§pop().x);
                                                      §§push(_loc9_.col1);
                                                      if(_loc26_)
                                                      {
                                                         break;
                                                      }
                                                      §§push(§§pop().x);
                                                      §§push(_loc8_.x);
                                                      if(!_loc27_)
                                                      {
                                                         break loop44;
                                                      }
                                                      §§push(§§pop() * §§pop());
                                                      §§push(_loc9_.col2);
                                                      if(!_loc27_)
                                                      {
                                                         break loop46;
                                                      }
                                                      §§push(§§pop().x);
                                                      if(!_loc27_)
                                                      {
                                                         break loop44;
                                                      }
                                                      §§push(_loc8_.y);
                                                      if(_loc26_)
                                                      {
                                                         break loop45;
                                                      }
                                                      §§push(§§pop() * §§pop());
                                                      if(_loc26_ && Boolean(param3))
                                                      {
                                                         break loop44;
                                                      }
                                                      §§push(§§pop() + (§§pop() + §§pop()));
                                                      if(_loc26_ && Boolean(param1))
                                                      {
                                                         break loop43;
                                                      }
                                                      §§push(§§pop() - §§pop());
                                                      if(!_loc27_)
                                                      {
                                                         break loop42;
                                                      }
                                                      _loc10_ = Number(§§pop());
                                                      if(!(_loc27_ || Boolean(param3)))
                                                      {
                                                         break loop41;
                                                      }
                                                      §§push(_loc11_);
                                                      §§push(param3.position);
                                                   }
                                                   §§push(§§pop().y);
                                                   if(_loc27_ || Boolean(param1))
                                                   {
                                                      break loop43;
                                                   }
                                                   break loop40;
                                                }
                                                §§goto(addr01fe);
                                             }
                                             §§goto(addr022b);
                                          }
                                          §§goto(addr023f);
                                       }
                                       §§push(§§pop() + (§§pop() + §§pop()));
                                       if(_loc27_)
                                       {
                                          §§push(§§pop() - §§pop());
                                          break loop42;
                                       }
                                       break loop8;
                                    }
                                    §§push(_loc9_.col1);
                                    if(_loc27_)
                                    {
                                       addr01fe:
                                       §§push(§§pop().y);
                                       if(!(_loc26_ && Boolean(b2Collision)))
                                       {
                                          §§push(_loc8_.x);
                                          if(!_loc27_)
                                          {
                                             break loop44;
                                          }
                                          §§push(§§pop() * §§pop());
                                          if(_loc26_ && Boolean(param3))
                                          {
                                             break loop38;
                                          }
                                       }
                                       addr022b:
                                       §§push(_loc9_.col2.y);
                                       if(_loc27_ || Boolean(param1))
                                       {
                                          addr023f:
                                          §§push(§§pop() * _loc8_.y);
                                       }
                                       break loop44;
                                    }
                                    break loop39;
                                 }
                                 §§push(Number(§§pop()));
                                 if(_loc26_)
                                 {
                                    break loop7;
                                 }
                              }
                              _loc11_ = §§pop();
                              break;
                           }
                        }
                        §§push(_loc10_);
                        if(_loc27_)
                        {
                           break loop7;
                        }
                        §§goto(addr027a);
                     }
                     §§goto(addr0267);
                  }
                  §§goto(addr0275);
               }
               §§goto(addr0277);
            }
            §§goto(addr027a);
         }
         while(true)
         {
            §§push(param3.R.col1.x);
            if(_loc27_)
            {
               addr0267:
               §§push(§§pop() * §§pop());
               if(!_loc27_)
               {
                  break;
               }
               §§push(_loc11_);
            }
            addr0277:
            addr0275:
            §§push(§§pop() * param3.R.col1.y);
            break loop8;
         }
         addr027a:
         var _loc12_:* = §§pop();
         loop10:
         while(true)
         {
            §§push(_loc10_);
            if(_loc27_)
            {
               while(true)
               {
                  §§push(param3.R.col2.x);
                  if(_loc27_)
                  {
                     §§push(§§pop() * §§pop());
                     if(_loc26_)
                     {
                        break loop10;
                     }
                     §§push(_loc11_);
                     if(_loc26_ && Boolean(param1))
                     {
                        break;
                     }
                  }
                  §§push(§§pop() * param3.R.col2.y);
                  break;
               }
               §§push(§§pop() + §§pop());
               if(!(_loc27_ || Boolean(b2Collision)))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc13_:* = §§pop();
         var _loc14_:* = 0;
         §§push(-Number.MAX_VALUE);
         if(_loc27_)
         {
            §§push(Number(§§pop()));
         }
         var _loc15_:* = §§pop();
         var _loc16_:int = 0;
         loop0:
         while(_loc16_ < _loc6_)
         {
            while(true)
            {
               _loc8_ = _loc7_[_loc16_];
               §§push(_loc8_.x);
               if(!_loc26_)
               {
                  while(true)
                  {
                     §§push(_loc12_);
                     if(_loc27_ || Boolean(b2Collision))
                     {
                        §§push(§§pop() * §§pop());
                        §§push(_loc8_.y);
                        if(!(_loc26_ && Boolean(param2)))
                        {
                           §§push(§§pop() * _loc13_);
                           if(!(_loc27_ || Boolean(param2)))
                           {
                              break;
                           }
                        }
                        var _temp_20:* = §§pop() + §§pop();
                        §§push(_temp_20);
                        §§push(_temp_20);
                        if(_loc26_ && Boolean(b2Collision))
                        {
                           break;
                        }
                     }
                     _loc25_ = §§pop();
                     §§push(_loc15_);
                     break;
                  }
                  if(§§pop() <= §§pop())
                  {
                     break;
                  }
                  if(!(_loc27_ || Boolean(param3)))
                  {
                     continue loop0;
                  }
                  §§push(_loc25_);
                  if(_loc27_)
                  {
                     §§push(Number(§§pop()));
                  }
               }
               _loc15_ = §§pop();
               if(_loc26_)
               {
                  break;
               }
               §§push(_loc16_);
               if(!_loc26_)
               {
                  §§push(int(§§pop()));
               }
               _loc14_ = §§pop();
               if(_loc27_ || Boolean(param1))
               {
                  break;
               }
               continue loop0;
            }
            _loc16_++;
         }
         §§push(EdgeSeparation(param2,param3,_loc14_,param4,param5));
         if(_loc27_)
         {
            §§push(Number(§§pop()));
         }
         loop14:
         while(true)
         {
            loop15:
            while(true)
            {
               while(true)
               {
                  var _loc17_:* = §§pop();
                  §§push(_loc17_);
                  if(_loc27_ || Boolean(b2Collision))
                  {
                     if(§§pop() > 0)
                     {
                        if(!_loc26_)
                        {
                           §§push(_loc17_);
                           if(!(_loc26_ && Boolean(b2Collision)))
                           {
                              return §§pop();
                           }
                           break loop14;
                        }
                        break;
                     }
                     §§push(_loc14_);
                     if(_loc26_)
                     {
                        break loop15;
                     }
                     §§push(§§pop() - 1);
                     if(_loc26_ && Boolean(param3))
                     {
                        break loop14;
                     }
                  }
                  if(§§pop() >= 0)
                  {
                     break;
                  }
                  while(true)
                  {
                     §§push(_loc6_);
                     if(!_loc26_)
                     {
                        §§goto(addr0428);
                     }
                     §§goto(addr0438);
                  }
                  §§goto(addr0439);
               }
               §§push(_loc14_);
               if(!(_loc26_ && Boolean(param1)))
               {
                  break;
               }
               §§goto(addr041c);
            }
            §§push(§§pop() - 1);
            if(!_loc26_)
            {
               break;
            }
            §§goto(addr0429);
         }
         §§push(int(§§pop()));
         if(!_loc26_)
         {
            addr0438:
            §§push(int(§§pop()));
            addr041c:
         }
         else
         {
            addr0429:
            addr0428:
            §§push(int(§§pop() - 1));
            if(!(_loc26_ && Boolean(param2)))
            {
               §§goto(addr0438);
            }
         }
         addr0439:
         var _loc18_:* = §§pop();
         §§push(EdgeSeparation(param2,param3,_loc18_,param4,param5));
         if(!_loc26_)
         {
            §§push(Number(§§pop()));
         }
         loop16:
         while(true)
         {
            loop17:
            while(true)
            {
               var _loc19_:* = §§pop();
               §§push(_loc19_);
               if(!_loc26_)
               {
                  while(true)
                  {
                     if(§§pop() > 0)
                     {
                        if(_loc27_)
                        {
                           §§push(_loc19_);
                           if(_loc27_ || Boolean(param2))
                           {
                              return §§pop();
                           }
                           addr04a4:
                           if(§§pop() >= _loc6_)
                           {
                              §§push(0);
                              if(!_loc26_)
                              {
                                 break loop16;
                              }
                              break loop17;
                           }
                        }
                        §§push(_loc14_);
                        if(!_loc27_)
                        {
                           break loop16;
                        }
                        §§push(1);
                     }
                     else
                     {
                        §§push(_loc14_);
                        if(!_loc27_)
                        {
                           break loop16;
                        }
                        §§push(1);
                        if(_loc27_ || Boolean(b2Collision))
                        {
                           §§push(§§pop() + §§pop());
                           if(_loc26_)
                           {
                              break;
                           }
                           §§goto(addr04a4);
                        }
                     }
                     §§push(§§pop() + §§pop());
                     break;
                  }
               }
               §§push(int(§§pop()));
               if(!_loc26_)
               {
                  break loop16;
               }
               break;
            }
            var _loc20_:* = §§pop();
            §§push(EdgeSeparation(param2,param3,_loc20_,param4,param5));
            if(_loc27_ || Boolean(param1))
            {
               §§push(Number(§§pop()));
            }
            loop19:
            while(true)
            {
               loop20:
               while(true)
               {
                  loop21:
                  while(true)
                  {
                     loop30:
                     while(true)
                     {
                        loop31:
                        while(true)
                        {
                           var _loc21_:* = §§pop();
                           §§push(_loc21_);
                           if(!(_loc26_ && Boolean(b2Collision)))
                           {
                              loop32:
                              while(true)
                              {
                                 loop33:
                                 while(true)
                                 {
                                    §§push(0);
                                    if(!_loc26_)
                                    {
                                       if(§§pop() > §§pop())
                                       {
                                          §§push(_loc21_);
                                          if(_loc27_)
                                          {
                                             return §§pop();
                                          }
                                          break;
                                       }
                                       §§push(_loc19_);
                                       §§push(_loc17_);
                                       if(_loc26_)
                                       {
                                          break loop32;
                                       }
                                    }
                                    §§push(§§pop() > §§pop());
                                    if(_loc27_ || Boolean(b2Collision))
                                    {
                                       var _temp_42:* = §§pop();
                                       §§push(_temp_42);
                                       if(_temp_42)
                                       {
                                          if(_loc26_ && Boolean(param3))
                                          {
                                             break loop25;
                                          }
                                          §§pop();
                                          §§push(_loc19_ > _loc21_);
                                          if(!(_loc27_ || Boolean(param1)))
                                          {
                                             continue loop28;
                                          }
                                       }
                                    }
                                    loop34:
                                    while(true)
                                    {
                                       while(true)
                                       {
                                          if(§§pop())
                                          {
                                             _loc24_ = -1;
                                             if(_loc26_ && Boolean(param1))
                                             {
                                                break loop24;
                                             }
                                             §§push(_loc18_);
                                             if(!(_loc26_ && Boolean(param2)))
                                             {
                                                §§push(int(§§pop()));
                                                if(!_loc26_)
                                                {
                                                   _loc22_ = §§pop();
                                                   §§push(_loc19_);
                                                   if(_loc26_ && Boolean(b2Collision))
                                                   {
                                                      break;
                                                   }
                                                   §§push(Number(§§pop()));
                                                   if(!(_loc26_ && Boolean(param3)))
                                                   {
                                                      _loc23_ = §§pop();
                                                      break loop30;
                                                   }
                                                }
                                                else
                                                {
                                                   §§goto(addr06ae);
                                                }
                                             }
                                             else
                                             {
                                                §§goto(addr06b7);
                                             }
                                          }
                                          else
                                          {
                                             §§push(_loc21_);
                                             if(_loc26_ && Boolean(b2Collision))
                                             {
                                                break loop34;
                                             }
                                          }
                                          if(§§pop() > _loc17_)
                                          {
                                             if(_loc27_ || Boolean(param3))
                                             {
                                                §§push(1);
                                                if(_loc27_)
                                                {
                                                   _loc24_ = §§pop();
                                                   §§push(_loc20_);
                                                   if(!_loc26_)
                                                   {
                                                      §§push(int(§§pop()));
                                                      if(_loc27_)
                                                      {
                                                         _loc22_ = §§pop();
                                                         §§push(_loc21_);
                                                         if(!(_loc26_ && Boolean(b2Collision)))
                                                         {
                                                            §§push(Number(§§pop()));
                                                            break loop31;
                                                         }
                                                         break loop19;
                                                      }
                                                      break loop20;
                                                   }
                                                   break loop21;
                                                }
                                                §§goto(addr06e1);
                                             }
                                             §§goto(addr0726);
                                          }
                                          else
                                          {
                                             §§push(param1);
                                             if(_loc27_ || Boolean(b2Collision))
                                             {
                                                §§push(0);
                                                if(_loc27_)
                                                {
                                                   §§push(_loc14_);
                                                   if(!(_loc26_ && Boolean(param3)))
                                                   {
                                                      §§pop()[§§pop()] = §§pop();
                                                      if(!_loc26_)
                                                      {
                                                         §§push(_loc17_);
                                                         break loop33;
                                                      }
                                                      §§goto(addr06c7);
                                                   }
                                                   §§goto(addr076b);
                                                }
                                                §§goto(addr0769);
                                             }
                                          }
                                          §§goto(addr0767);
                                       }
                                       §§goto(addr06d2);
                                    }
                                    §§goto(addr070c);
                                 }
                                 return §§pop();
                              }
                              §§goto(addr071f);
                           }
                           break;
                        }
                        §§goto(addr05f4);
                     }
                     §§goto(addr063b);
                  }
                  §§push(int(§§pop()));
                  if(!_loc27_)
                  {
                     break;
                  }
                  §§goto(addr06ee);
               }
               addr0737:
               _loc22_ = §§pop();
               if(_loc27_ || Boolean(param3))
               {
                  _loc23_ = Number(_loc17_);
                  loop1:
                  while(true)
                  {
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
                                 loop26:
                                 while(true)
                                 {
                                    while(true)
                                    {
                                       §§push(_loc24_);
                                       §§push(-1);
                                       if(_loc27_)
                                       {
                                          if(§§pop() == §§pop())
                                          {
                                             §§push(_loc22_);
                                             if(!_loc26_)
                                             {
                                                §§push(§§pop() - 1);
                                                if(_loc27_)
                                                {
                                                   §§push(0);
                                                   if(!(_loc26_ && Boolean(param1)))
                                                   {
                                                      §§push(§§pop() >= §§pop());
                                                      if(_loc27_)
                                                      {
                                                         loop28:
                                                         while(true)
                                                         {
                                                            while(true)
                                                            {
                                                               if(§§pop())
                                                               {
                                                                  §§push(_loc22_);
                                                                  if(_loc27_ || Boolean(param1))
                                                                  {
                                                                     §§push(int(§§pop() - 1));
                                                                     break;
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  §§push(_loc6_);
                                                                  if(!(_loc27_ || Boolean(b2Collision)))
                                                                  {
                                                                     addr06b7:
                                                                     §§push(1);
                                                                     if(!_loc26_)
                                                                     {
                                                                        addr06bf:
                                                                        §§push(§§pop() + §§pop());
                                                                        §§push(_loc6_);
                                                                        break loop26;
                                                                     }
                                                                     break loop22;
                                                                  }
                                                               }
                                                               §§push(int(§§pop() - 1));
                                                               if(!(_loc26_ && Boolean(b2Collision)))
                                                               {
                                                                  break;
                                                               }
                                                               break loop28;
                                                            }
                                                            addr06ae:
                                                            §§push(int(§§pop()));
                                                            break;
                                                         }
                                                         _loc14_ = §§pop();
                                                         break loop24;
                                                      }
                                                      break loop25;
                                                   }
                                                   break loop26;
                                                }
                                                break;
                                             }
                                             break loop21;
                                          }
                                          §§push(_loc22_);
                                          §§goto(addr06b7);
                                       }
                                       §§goto(addr06bf);
                                    }
                                    §§goto(addr070c);
                                 }
                                 §§push(§§pop() < §§pop());
                                 break;
                              }
                              if(§§pop())
                              {
                                 addr06ee:
                                 addr06c7:
                                 §§push(_loc22_);
                                 if(!_loc26_)
                                 {
                                    §§push(1);
                                    break loop22;
                                 }
                                 _loc14_ = §§pop();
                                 if(!_loc26_)
                                 {
                                    break;
                                 }
                                 break loop23;
                              }
                              §§push(0);
                              break loop21;
                           }
                           §§push(EdgeSeparation(param2,param3,_loc14_,param4,param5));
                           if(!_loc26_)
                           {
                              addr070c:
                              _loc17_ = §§pop();
                              §§push(_loc17_);
                              if(!(_loc27_ || Boolean(b2Collision)))
                              {
                                 break loop19;
                              }
                           }
                           addr071f:
                           if(§§pop() > 0)
                           {
                              §§push(_loc17_);
                              break loop19;
                           }
                           addr0726:
                           if(_loc17_ > _loc23_)
                           {
                              if(_loc27_)
                              {
                                 break;
                              }
                              continue loop1;
                           }
                           addr076b:
                           addr0769:
                           addr0767:
                           param1[0] = _loc22_;
                        }
                        §§goto(addr0737);
                     }
                     addr06d2:
                     §§push(int(§§pop() + §§pop()));
                     if(_loc27_ || Boolean(param1))
                     {
                        addr06e1:
                        break loop21;
                     }
                     §§goto(addr0737);
                  }
                  addr05f4:
                  _loc23_ = §§pop();
                  addr0762:
                  §§goto(addr0762);
                  addr063b:
               }
               return _loc23_;
            }
            return §§pop();
         }
         §§push(int(§§pop()));
         break loop17;
      }
      
      public static function FindIncidentEdge(param1:Array, param2:b2PolygonShape, param3:b2XForm, param4:int, param5:b2PolygonShape, param6:b2XForm) : void
      {
         §§push(false);
         var _loc24_:Boolean = true;
         var _loc25_:* = §§pop();
         var _loc12_:b2Mat22 = null;
         var _loc13_:b2Vec2 = null;
         var _loc20_:ClipVertex = null;
         var _loc23_:* = NaN;
         §§push(param2.m_vertexCount);
         if(_loc24_)
         {
            §§push(int(§§pop()));
         }
         var _loc7_:* = §§pop();
         var _loc8_:Array = param2.m_normals;
         §§push(param5.m_vertexCount);
         if(_loc24_)
         {
            §§push(int(§§pop()));
         }
         var _loc9_:* = §§pop();
         var _loc10_:Array = param5.m_vertices;
         var _loc11_:Array = param5.m_normals;
         _loc12_ = param3.R;
         _loc13_ = _loc8_[param4];
         loop1:
         while(true)
         {
            §§push(_loc12_.col1.x);
            if(_loc24_ || Boolean(param3))
            {
               while(true)
               {
                  §§push(_loc13_.x);
                  if(_loc24_ || Boolean(param2))
                  {
                     §§push(§§pop() * §§pop());
                     if(_loc25_)
                     {
                        break;
                     }
                     §§push(_loc12_.col2.x);
                     if(!_loc25_)
                     {
                        §§push(§§pop() * _loc13_.y);
                     }
                  }
                  §§push(§§pop() + §§pop());
                  if(!_loc25_)
                  {
                     break;
                  }
                  break loop1;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc14_:* = §§pop();
         §§push(_loc12_.col1.y);
         if(!_loc25_)
         {
            loop3:
            while(true)
            {
               while(true)
               {
                  §§push(_loc13_.x);
                  if(!_loc25_)
                  {
                     §§push(§§pop() * §§pop());
                     if(!_loc24_)
                     {
                        break;
                     }
                     §§push(_loc12_.col2.y);
                     if(!_loc24_)
                     {
                        break loop3;
                     }
                  }
                  §§push(§§pop() * _loc13_.y);
                  break loop3;
               }
            }
            §§push(§§pop() + §§pop());
            if(!_loc25_)
            {
               break loop4;
            }
         }
         var _loc15_:* = §§pop();
         _loc12_ = param6.R;
         §§push(_loc12_.col1.x);
         if(!(_loc25_ && Boolean(param2)))
         {
            while(true)
            {
               §§push(_loc14_);
               if(!(_loc25_ && Boolean(param2)))
               {
                  §§push(§§pop() * §§pop());
                  if(_loc25_)
                  {
                     break;
                  }
                  §§push(_loc12_.col1.y);
                  if(!_loc25_)
                  {
                     §§push(§§pop() * _loc15_);
                  }
               }
               §§push(§§pop() + §§pop());
               if(!(_loc25_ && Boolean(param2)))
               {
                  break;
               }
            }
         }
         var _loc16_:* = §§pop();
         if(!_loc25_)
         {
            loop6:
            while(true)
            {
               §§push(_loc12_.col2.x);
               if(_loc24_)
               {
                  loop7:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(_loc14_);
                        if(!(_loc25_ && Boolean(param3)))
                        {
                           §§push(§§pop() * §§pop());
                           if(!_loc24_)
                           {
                              break;
                           }
                           §§push(_loc12_.col2.y);
                           if(!(_loc24_ || Boolean(param1)))
                           {
                              break loop7;
                           }
                        }
                        §§push(§§pop() * _loc15_);
                        break loop7;
                     }
                     §§push(Number(§§pop()));
                     if(!(_loc24_ || Boolean(param1)))
                     {
                        break loop6;
                     }
                  }
                  §§push(§§pop() + §§pop());
                  if(!(_loc25_ && Boolean(param2)))
                  {
                     break loop8;
                  }
                  break;
               }
               _loc15_ = §§pop();
               if(!_loc25_)
               {
                  §§push(_loc16_);
                  if(!_loc25_)
                  {
                     §§push(Number(§§pop()));
                  }
                  break;
               }
            }
            _loc14_ = §§pop();
         }
         var _loc17_:* = 0;
         var _loc18_:* = Number.MAX_VALUE;
         var _loc19_:int = 0;
         loop0:
         while(true)
         {
            §§push(_loc19_);
            if(_loc25_ && Boolean(param3))
            {
               break;
            }
            §§push(_loc9_);
            if(!(_loc25_ && Boolean(param1)))
            {
               if(§§pop() >= §§pop())
               {
                  §§push(_loc17_);
                  if(_loc24_ || Boolean(param3))
                  {
                     §§push(int(§§pop()));
                  }
                  break;
               }
               _loc13_ = _loc11_[_loc19_];
               loop9:
               while(true)
               {
                  loop10:
                  while(true)
                  {
                     if(!(_loc25_ && Boolean(param3)))
                     {
                        while(true)
                        {
                           §§push(_loc14_);
                           §§push(_loc13_.x);
                           if(!(_loc25_ && Boolean(param3)))
                           {
                              §§push(§§pop() * §§pop());
                              §§push(_loc15_);
                              if(_loc25_ && Boolean(param1))
                              {
                                 break;
                              }
                           }
                           §§push(§§pop() * _loc13_.y);
                           if(_loc24_)
                           {
                              §§push(§§pop() + §§pop());
                              if(!(_loc24_ || Boolean(param3)))
                              {
                                 break loop10;
                              }
                              var _temp_18:* = Number(§§pop());
                              §§push(_temp_18);
                              §§push(_temp_18);
                              if(!_loc25_)
                              {
                                 break;
                              }
                           }
                           addr0239:
                           if(§§pop() >= §§pop())
                           {
                              break loop9;
                           }
                           if(!(_loc24_ || Boolean(param2)))
                           {
                              continue loop0;
                           }
                        }
                        _loc23_ = §§pop();
                        if(_loc25_ && Boolean(param3))
                        {
                           break;
                        }
                        §§goto(addr0239);
                        §§push(_loc18_);
                     }
                     §§push(Number(_loc23_));
                     break;
                  }
                  _loc18_ = §§pop();
                  if(!_loc25_)
                  {
                     §§push(_loc19_);
                     if(_loc24_)
                     {
                        §§push(int(§§pop()));
                     }
                     _loc17_ = §§pop();
                     if(_loc24_)
                     {
                        break;
                     }
                  }
                  continue loop0;
               }
               _loc19_++;
               continue;
            }
            var _loc21_:* = §§pop();
            loop12:
            while(true)
            {
               loop13:
               while(true)
               {
                  loop43:
                  while(true)
                  {
                     while(true)
                     {
                        if(_loc24_ || Boolean(param1))
                        {
                           §§push(1);
                           if(_loc25_)
                           {
                              break;
                           }
                           §§push(§§pop() + §§pop());
                           if(!_loc24_)
                           {
                              break loop43;
                           }
                           if(§§pop() >= _loc9_)
                           {
                              §§push(0);
                              if(!_loc25_)
                              {
                                 break loop13;
                              }
                              break loop12;
                           }
                           §§push(_loc21_);
                           if(!(_loc24_ || Boolean(param2)))
                           {
                              break loop12;
                           }
                        }
                        §§push(1);
                        break;
                     }
                     §§push(§§pop() + §§pop());
                     break;
                  }
                  §§push(int(§§pop()));
                  if(_loc25_ && Boolean(param1))
                  {
                  }
                  break;
               }
               §§push(int(§§pop()));
               break;
            }
            var _loc22_:* = §§pop();
            _loc20_ = param1[0];
            _loc13_ = _loc10_[_loc21_];
            _loc12_ = param6.R;
            loop14:
            while(true)
            {
               loop15:
               while(true)
               {
                  loop31:
                  while(true)
                  {
                     loop32:
                     while(true)
                     {
                        while(true)
                        {
                           if(!_loc25_)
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
                                       loop37:
                                       while(true)
                                       {
                                          loop38:
                                          while(true)
                                          {
                                             loop39:
                                             while(true)
                                             {
                                                loop40:
                                                while(true)
                                                {
                                                   while(true)
                                                   {
                                                      §§push(_loc20_.v);
                                                      if(_loc24_)
                                                      {
                                                         §§push(param6.position);
                                                         if(_loc25_ && Boolean(b2Collision))
                                                         {
                                                            break;
                                                         }
                                                         §§push(§§pop().x);
                                                         if(!(_loc24_ || Boolean(param2)))
                                                         {
                                                            break loop34;
                                                         }
                                                         §§push(_loc12_.col1);
                                                         if(!(_loc24_ || Boolean(param3)))
                                                         {
                                                            break loop40;
                                                         }
                                                         §§push(§§pop().x);
                                                         if(_loc24_ || Boolean(param2))
                                                         {
                                                            §§push(_loc13_.x);
                                                            if(_loc25_)
                                                            {
                                                               break loop38;
                                                            }
                                                            §§push(§§pop() * §§pop());
                                                            if(_loc25_ && Boolean(param1))
                                                            {
                                                               break loop35;
                                                            }
                                                         }
                                                         §§push(_loc12_.col2);
                                                         if(_loc25_)
                                                         {
                                                            break loop39;
                                                         }
                                                         §§push(§§pop().x);
                                                         if(_loc25_ && Boolean(param1))
                                                         {
                                                            break loop38;
                                                         }
                                                         §§push(_loc13_.y);
                                                         if(_loc25_)
                                                         {
                                                            break loop37;
                                                         }
                                                         §§push(§§pop() * §§pop());
                                                         if(_loc25_ && Boolean(b2Collision))
                                                         {
                                                            break loop36;
                                                         }
                                                         §§push(§§pop() + §§pop());
                                                         if(_loc25_ && Boolean(param2))
                                                         {
                                                            break loop35;
                                                         }
                                                         §§push(§§pop() + §§pop());
                                                         if(!_loc24_)
                                                         {
                                                            break loop34;
                                                         }
                                                         §§pop().x = §§pop();
                                                         if(_loc25_ && Boolean(b2Collision))
                                                         {
                                                            break loop14;
                                                         }
                                                         §§push(_loc20_.v);
                                                      }
                                                      §§push(param6.position);
                                                      break;
                                                   }
                                                   §§push(§§pop().y);
                                                   if(_loc24_)
                                                   {
                                                      §§push(_loc12_.col1);
                                                      break;
                                                   }
                                                   break loop34;
                                                }
                                                while(true)
                                                {
                                                   §§push(§§pop().y);
                                                   if(!(_loc25_ && Boolean(param1)))
                                                   {
                                                      break loop35;
                                                   }
                                                   §§goto(addr041d);
                                                }
                                                §§goto(addr0437);
                                             }
                                             §§goto(addr0421);
                                          }
                                          §§goto(addr0436);
                                       }
                                       §§push(§§pop() * §§pop());
                                       break loop38;
                                    }
                                    §§push(_loc13_.y);
                                    break loop37;
                                 }
                                 §§push(_loc13_.x);
                                 if(!_loc25_)
                                 {
                                    addr0437:
                                    §§push(§§pop() * §§pop());
                                    if(_loc24_)
                                    {
                                       addr0421:
                                       addr041d:
                                       §§push(_loc12_.col2.y);
                                       if(_loc24_ || Boolean(param1))
                                       {
                                          break loop36;
                                       }
                                       addr0436:
                                       §§push(§§pop() + §§pop());
                                    }
                                    §§push(§§pop() + §§pop());
                                    break;
                                 }
                                 break loop36;
                              }
                              §§pop().y = §§pop();
                              if(!_loc24_)
                              {
                                 break;
                              }
                              §§push(_loc20_.id);
                              if(_loc25_)
                              {
                                 break loop32;
                              }
                              §§push(§§pop().features);
                              if(!_loc24_)
                              {
                                 break loop31;
                              }
                              §§push(param4);
                              if(_loc25_ && Boolean(param1))
                              {
                                 break loop15;
                              }
                              §§pop().referenceEdge = §§pop();
                              if(_loc25_ && Boolean(b2Collision))
                              {
                                 break loop14;
                              }
                           }
                           §§push(_loc20_.id);
                           if(_loc24_ || Boolean(param1))
                           {
                              break loop32;
                           }
                           §§goto(addr04bc);
                        }
                        §§goto(addr04c4);
                     }
                     §§push(§§pop().features);
                     if(_loc25_ && Boolean(param3))
                     {
                        break;
                     }
                     §§push(_loc21_);
                     if(!(_loc25_ && Boolean(b2Collision)))
                     {
                        break loop15;
                     }
                     §§goto(addr04c1);
                  }
                  §§goto(addr04bf);
               }
               §§pop().incidentEdge = §§pop();
               if(!(_loc25_ && Boolean(b2Collision)))
               {
                  break;
               }
               §§goto(addr04c4);
            }
            addr04c1:
            _loc20_.id.features.incidentVertex = 0;
            addr04c4:
            _loc20_ = param1[1];
            _loc13_ = _loc10_[_loc22_];
            _loc12_ = param6.R;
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
                        if(_loc24_ || Boolean(b2Collision))
                        {
                           loop20:
                           while(true)
                           {
                              loop21:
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
                                                      while(true)
                                                      {
                                                         §§push(_loc20_.v);
                                                         if(_loc24_)
                                                         {
                                                            §§push(param6.position);
                                                            if(!(_loc24_ || Boolean(param3)))
                                                            {
                                                               break;
                                                            }
                                                            §§push(§§pop().x);
                                                            if(!_loc25_)
                                                            {
                                                               §§push(_loc12_.col1);
                                                               if(!_loc24_)
                                                               {
                                                                  break loop29;
                                                               }
                                                               §§push(§§pop().x);
                                                               if(_loc25_)
                                                               {
                                                                  break loop28;
                                                               }
                                                               §§push(_loc13_.x);
                                                               if(!_loc24_)
                                                               {
                                                                  break loop25;
                                                               }
                                                               §§push(§§pop() * §§pop());
                                                               if(!_loc24_)
                                                               {
                                                                  break loop27;
                                                               }
                                                               §§push(_loc12_.col2);
                                                               if(!_loc24_)
                                                               {
                                                                  break loop26;
                                                               }
                                                               §§push(§§pop().x);
                                                               if(!(_loc24_ || Boolean(param2)))
                                                               {
                                                                  break loop25;
                                                               }
                                                               §§push(_loc13_.y);
                                                               if(!(_loc24_ || Boolean(param3)))
                                                               {
                                                                  break loop24;
                                                               }
                                                               §§push(§§pop() * §§pop());
                                                               if(!_loc24_)
                                                               {
                                                                  break loop23;
                                                               }
                                                               §§push(§§pop() + §§pop());
                                                               if(!_loc24_)
                                                               {
                                                                  break loop21;
                                                               }
                                                               §§push(§§pop() + §§pop());
                                                               if(!(_loc24_ || Boolean(b2Collision)))
                                                               {
                                                                  break loop20;
                                                               }
                                                            }
                                                            §§pop().x = §§pop();
                                                            if(_loc25_)
                                                            {
                                                               break loop16;
                                                            }
                                                            §§push(_loc20_.v);
                                                         }
                                                         §§push(param6.position);
                                                         break;
                                                      }
                                                      §§push(§§pop().y);
                                                      if(!_loc25_)
                                                      {
                                                         §§push(_loc12_.col1);
                                                         break;
                                                      }
                                                      break loop20;
                                                   }
                                                   §§push(§§pop().y);
                                                   if(!(_loc25_ && Boolean(param3)))
                                                   {
                                                      break loop27;
                                                   }
                                                   break;
                                                }
                                                §§goto(addr05d9);
                                             }
                                             §§push(_loc13_.x);
                                             if(!(_loc25_ && Boolean(param2)))
                                             {
                                                break loop25;
                                             }
                                             break loop23;
                                          }
                                          §§goto(addr05cb);
                                       }
                                       §§push(§§pop() * §§pop());
                                       if(!_loc25_)
                                       {
                                          break loop21;
                                       }
                                       §§goto(addr05d9);
                                    }
                                    §§goto(addr05d8);
                                 }
                                 §§push(_loc13_.y);
                                 break loop24;
                              }
                              addr05cb:
                              §§push(_loc12_.col2.y);
                              if(_loc24_)
                              {
                                 break loop23;
                              }
                              addr05d8:
                              addr05d9:
                              §§push(§§pop() + (§§pop() + §§pop()));
                              break;
                           }
                           §§pop().y = §§pop();
                           if(!_loc25_)
                           {
                              while(true)
                              {
                                 §§push(_loc20_.id);
                                 if(_loc24_)
                                 {
                                    §§push(§§pop().features);
                                    if(_loc25_ && Boolean(param3))
                                    {
                                       break loop18;
                                    }
                                    §§push(param4);
                                    if(_loc25_)
                                    {
                                       break loop17;
                                    }
                                    §§pop().referenceEdge = §§pop();
                                    if(_loc25_)
                                    {
                                       break;
                                    }
                                    §§push(_loc20_.id);
                                    if(_loc25_ && Boolean(b2Collision))
                                    {
                                       break loop19;
                                    }
                                 }
                                 §§push(§§pop().features);
                                 if(!(_loc25_ && Boolean(param2)))
                                 {
                                    §§push(_loc22_);
                                    if(_loc24_ || Boolean(param2))
                                    {
                                       §§pop().incidentEdge = §§pop();
                                       if(_loc24_ || Boolean(param1))
                                       {
                                          break;
                                       }
                                       break loop16;
                                    }
                                    break loop17;
                                 }
                                 break loop18;
                              }
                           }
                        }
                        §§push(_loc20_.id);
                        break;
                     }
                     §§push(§§pop().features);
                     break;
                  }
                  §§push(1);
                  break;
               }
               §§pop().incidentVertex = §§pop();
               break;
            }
            return;
            addr04bf:
            addr04bc:
         }
         var _temp_53:* = §§pop();
         §§goto(addr029f);
      }
      
      public static function b2CollidePolygons(param1:b2Manifold, param2:b2PolygonShape, param3:b2XForm, param4:b2PolygonShape, param5:b2XForm) : void
      {
         §§push(false);
         var _loc40_:Boolean = true;
         var _loc41_:* = §§pop();
         var _loc6_:ClipVertex = null;
         var _loc13_:b2PolygonShape = null;
         var _loc14_:b2PolygonShape = null;
         var _loc17_:* = 0;
         var _loc18_:uint = 0;
         var _loc34_:* = 0;
         var _loc37_:b2Vec2 = null;
         var _loc38_:* = NaN;
         var _loc39_:b2ManifoldPoint = null;
         if(_loc40_ || Boolean(param2))
         {
            param1.pointCount = 0;
         }
         var _loc7_:* = 0;
         var _loc8_:Array = [_loc7_];
         §§push(FindMaxSeparation(_loc8_,param2,param3,param4,param5));
         if(_loc40_)
         {
            §§push(Number(§§pop()));
         }
         var _loc9_:* = §§pop();
         while(true)
         {
            if(_loc40_)
            {
               §§push(int(_loc8_[0]));
               if(!(_loc40_ || Boolean(param3)))
               {
                  break;
               }
               _loc7_ = §§pop();
               if(_loc40_)
               {
                  if(_loc9_ > 0)
                  {
                     if(!_loc41_)
                     {
                        §§goto(addr00a9);
                     }
                  }
                  addr00aa:
                  §§push(0);
                  break;
               }
               addr00a9:
               return;
            }
            §§goto(addr00aa);
         }
         var _loc10_:* = §§pop();
         var _loc11_:Array = [_loc10_];
         §§push(FindMaxSeparation(_loc11_,param4,param5,param2,param3));
         if(!(_loc41_ && Boolean(param2)))
         {
            §§push(Number(§§pop()));
         }
         var _loc12_:* = §§pop();
         while(true)
         {
            if(!(_loc41_ && Boolean(b2Collision)))
            {
               _loc10_ = int(_loc11_[0]);
               if(!(_loc40_ || Boolean(b2Collision)))
               {
                  break;
               }
            }
            if(_loc12_ > 0)
            {
               if(_loc40_)
               {
                  break;
               }
            }
            var _loc15_:b2XForm = new b2XForm();
            var _loc16_:b2XForm = new b2XForm();
            §§push(0.98);
            if(_loc40_)
            {
               §§push(Number(§§pop()));
            }
            var _loc19_:* = §§pop();
            §§push(0.001);
            if(!(_loc41_ && Boolean(param3)))
            {
               §§push(Number(§§pop()));
            }
            var _loc20_:* = §§pop();
            loop3:
            while(true)
            {
               if(_loc40_ || Boolean(param3))
               {
                  §§push(_loc12_);
                  §§push(_loc19_);
                  if(_loc40_)
                  {
                     while(true)
                     {
                        §§push(_loc9_);
                        if(_loc40_ || Boolean(param3))
                        {
                           §§push(§§pop() * §§pop());
                           if(!_loc40_)
                           {
                              break;
                           }
                           §§push(_loc20_);
                        }
                        §§push(§§pop() + §§pop());
                        break;
                     }
                  }
                  if(§§pop() <= §§pop())
                  {
                     _loc13_ = param2;
                     _loc14_ = param4;
                     if(_loc40_)
                     {
                        _loc15_.Set(param3);
                        if(!(_loc41_ && Boolean(param1)))
                        {
                           _loc16_.Set(param5);
                           if(_loc41_)
                           {
                              break;
                           }
                        }
                     }
                     §§push(_loc7_);
                     if(!_loc41_)
                     {
                        §§push(int(§§pop()));
                        if(_loc40_)
                        {
                           _loc17_ = §§pop();
                           if(_loc41_ && Boolean(b2Collision))
                           {
                              break;
                           }
                           §§push(0);
                        }
                     }
                     _loc18_ = §§pop();
                     break;
                  }
               }
               _loc13_ = param4;
               _loc14_ = param2;
               while(true)
               {
                  if(_loc40_)
                  {
                     _loc15_.Set(param5);
                     if(!(_loc41_ && Boolean(b2Collision)))
                     {
                        _loc16_.Set(param3);
                        if(_loc41_)
                        {
                           break;
                        }
                     }
                  }
                  §§push(_loc10_);
                  if(_loc40_)
                  {
                     §§push(int(§§pop()));
                     if(!(_loc41_ && Boolean(param2)))
                     {
                        _loc17_ = §§pop();
                        if(_loc40_ || Boolean(param1))
                        {
                           break;
                        }
                        addr01ce:
                        break loop3;
                     }
                  }
                  addr01cb:
                  _loc18_ = §§pop();
                  §§goto(addr01ce);
               }
               §§goto(addr01cb);
            }
            var _loc21_:Array = [new ClipVertex(),new ClipVertex()];
            if(_loc40_)
            {
               FindIncidentEdge(_loc21_,_loc13_,_loc15_,_loc17_,_loc14_,_loc16_);
            }
            §§push(_loc13_.m_vertexCount);
            if(!_loc41_)
            {
               §§push(int(§§pop()));
            }
            var _loc22_:* = §§pop();
            var _loc23_:Array = _loc13_.m_vertices;
            var _loc24_:b2Vec2 = _loc23_[_loc17_];
            var _loc25_:b2Vec2 = _loc24_.Copy();
            while(true)
            {
               if(_loc40_ || Boolean(param2))
               {
                  if(_loc17_ + 1 >= _loc22_)
                  {
                     _loc24_ = _loc23_[0];
                     _loc37_ = _loc24_.Copy();
                     break;
                  }
               }
               var _temp_19:* = _loc23_[int(_loc17_ + 1)];
               _loc24_ = _loc23_[int(_loc17_ + 1)];
               _loc37_ = _loc24_.Copy();
               break;
            }
            var _loc26_:b2Vec2 = b2Math.SubtractVV(_loc37_,_loc25_);
            var _loc27_:b2Vec2 = b2Math.b2MulMV(_loc15_.R,b2Math.SubtractVV(_loc37_,_loc25_));
            _loc27_.Normalize();
            var _loc28_:b2Vec2 = b2Math.b2CrossVF(_loc27_,1);
            _loc25_ = b2Math.b2MulX(_loc15_,_loc25_);
            _loc37_ = b2Math.b2MulX(_loc15_,_loc37_);
            §§push(b2Math.b2Dot(_loc28_,_loc25_));
            if(!_loc41_)
            {
               §§push(Number(§§pop()));
            }
            var _loc29_:* = §§pop();
            §§push(b2Math.b2Dot(_loc27_,_loc25_));
            if(_loc40_ || Boolean(b2Collision))
            {
               §§push(-§§pop());
               if(!_loc41_)
               {
                  §§push(Number(§§pop()));
               }
            }
            var _loc30_:* = §§pop();
            §§push(b2Math.b2Dot(_loc27_,_loc37_));
            if(_loc40_ || Boolean(param1))
            {
               §§push(Number(§§pop()));
            }
            var _loc31_:* = §§pop();
            var _loc32_:Array = [new ClipVertex(),new ClipVertex()];
            var _loc33_:Array = [new ClipVertex(),new ClipVertex()];
            if(_loc40_)
            {
               loop7:
               while(true)
               {
                  loop8:
                  while(true)
                  {
                     §§push(ClipSegmentToLine(_loc32_,_loc21_,_loc27_.Negative(),_loc30_));
                     if(_loc40_ || Boolean(param1))
                     {
                        while(true)
                        {
                           §§push(int(§§pop()));
                           if(!_loc41_)
                           {
                              var _temp_35:* = §§pop();
                              §§push(_temp_35);
                              §§push(_temp_35);
                              if(!_loc40_)
                              {
                                 break loop8;
                              }
                              _loc34_ = §§pop();
                              §§push(2);
                              if(!(_loc40_ || Boolean(param1)))
                              {
                                 break;
                              }
                              if(§§pop() < §§pop())
                              {
                                 if(!_loc41_)
                                 {
                                    §§goto(addr03f8);
                                 }
                                 addr0470:
                                 §§push(0);
                                 break loop7;
                              }
                              §§push(ClipSegmentToLine(_loc33_,_loc32_,_loc27_,_loc31_));
                              if(_loc40_ || Boolean(b2Collision))
                              {
                                 §§push(int(§§pop()));
                                 if(_loc41_)
                                 {
                                    break loop7;
                                 }
                              }
                           }
                           var _temp_38:* = §§pop();
                           §§push(_temp_38);
                           §§push(_temp_38);
                           if(_loc40_)
                           {
                              break;
                           }
                           break loop8;
                        }
                        _loc34_ = §§pop();
                        if(_loc41_ && Boolean(param3))
                        {
                           break loop7;
                        }
                     }
                     §§push(2);
                     break;
                  }
                  if(§§pop() < §§pop())
                  {
                     if(!_loc41_)
                     {
                        return;
                     }
                  }
                  while(true)
                  {
                     §§push(param1);
                     if(_loc40_)
                     {
                        if(!_loc18_)
                        {
                           §§push(_loc28_.Copy());
                           break;
                        }
                     }
                     §§push(_loc28_.Negative());
                     break;
                  }
                  §§pop().normal = §§pop();
                  §§goto(addr0470);
               }
               var _loc35_:* = §§pop();
               var _loc36_:int = 0;
               loop0:
               while(_loc36_ < b2Settings.b2_maxManifoldPoints)
               {
                  _loc6_ = _loc33_[_loc36_];
                  loop9:
                  while(true)
                  {
                     if(_loc40_)
                     {
                        while(true)
                        {
                           §§push(b2Math.b2Dot(_loc28_,_loc6_.v));
                           if(_loc40_ || Boolean(b2Collision))
                           {
                              §§push(_loc29_);
                              if(!_loc40_)
                              {
                                 break;
                              }
                              §§push(§§pop() - §§pop());
                              if(!(_loc41_ && Boolean(param1)))
                              {
                                 §§push(Number(§§pop()));
                                 if(_loc40_ || Boolean(param2))
                                 {
                                    var _temp_27:* = §§pop();
                                    §§push(_temp_27);
                                    §§push(_temp_27);
                                    if(!(_loc40_ || Boolean(param1)))
                                    {
                                       break;
                                    }
                                    _loc38_ = §§pop();
                                 }
                              }
                           }
                           §§push(0);
                           break;
                        }
                        if(§§pop() > §§pop())
                        {
                           break;
                        }
                        if(_loc41_)
                        {
                           continue loop0;
                        }
                     }
                     _loc39_ = param1.points[_loc35_];
                     _loc39_.separation = _loc38_;
                     while(true)
                     {
                        if(!(_loc41_ && Boolean(param1)))
                        {
                           _loc39_.localPoint1 = b2Math.b2MulXT(param3,_loc6_.v);
                           if(!(_loc41_ && Boolean(param2)))
                           {
                              _loc39_.localPoint2 = b2Math.b2MulXT(param5,_loc6_.v);
                              if(!(_loc40_ || Boolean(param3)))
                              {
                                 break;
                              }
                           }
                        }
                        §§push(_loc39_.id);
                        if(_loc40_)
                        {
                           §§pop().key = _loc6_.id._key;
                           if(_loc40_)
                           {
                              break;
                           }
                           addr0582:
                           _loc35_++;
                           break loop9;
                        }
                        addr056c:
                        §§pop().features.flip = _loc18_;
                        if(_loc41_ && Boolean(b2Collision))
                        {
                           break loop9;
                        }
                        §§goto(addr0582);
                     }
                     §§goto(addr056c);
                  }
                  _loc36_++;
               }
               if(!(_loc41_ && Boolean(param3)))
               {
                  param1.pointCount = _loc35_;
               }
               return;
            }
            addr03f8:
            return;
         }
      }
      
      public static function b2CollideCircles(param1:b2Manifold, param2:b2CircleShape, param3:b2XForm, param4:b2CircleShape, param5:b2XForm) : void
      {
         §§push(false);
         var _loc26_:Boolean = true;
         var _loc27_:* = §§pop();
         var _loc6_:b2Mat22 = null;
         var _loc7_:b2Vec2 = null;
         var _loc18_:* = NaN;
         var _loc24_:* = NaN;
         var _loc25_:* = NaN;
         if(!(_loc27_ && Boolean(param3)))
         {
            param1.pointCount = 0;
         }
         _loc6_ = param3.R;
         _loc7_ = param2.m_localPosition;
         while(true)
         {
            §§push(param3.position.x);
            if(_loc26_)
            {
               loop1:
               while(true)
               {
                  while(true)
                  {
                     §§push(_loc6_.col1.x);
                     if(!_loc27_)
                     {
                        §§push(_loc7_.x);
                        if(_loc27_ && Boolean(param3))
                        {
                           break;
                        }
                        §§push(§§pop() * §§pop());
                        if(_loc27_)
                        {
                           break loop1;
                        }
                     }
                     §§push(_loc6_.col2.x);
                     if(!_loc27_)
                     {
                        §§push(§§pop() * _loc7_.y);
                     }
                     break;
                  }
                  §§push(§§pop() + §§pop());
                  break;
               }
               §§push(§§pop() + §§pop());
               if(!_loc26_)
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
            §§push(param3.position.y);
            if(!(_loc27_ && Boolean(b2Collision)))
            {
               §§push(_loc6_.col1.y);
               if(_loc26_ || Boolean(param1))
               {
                  while(true)
                  {
                     §§push(_loc7_.x);
                     if(_loc26_)
                     {
                        §§push(§§pop() * §§pop());
                        if(!_loc26_)
                        {
                           break;
                        }
                        §§push(_loc6_.col2.y);
                        if(!(_loc27_ && Boolean(param3)))
                        {
                           §§push(§§pop() * _loc7_.y);
                        }
                     }
                     §§push(§§pop() + §§pop());
                     break;
                  }
               }
               §§push(§§pop() + §§pop());
               if(_loc27_ && Boolean(param2))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc9_:* = §§pop();
         _loc6_ = param5.R;
         _loc7_ = param4.m_localPosition;
         while(true)
         {
            §§push(param5.position.x);
            if(!(_loc27_ && Boolean(param1)))
            {
               loop6:
               while(true)
               {
                  while(true)
                  {
                     §§push(_loc6_.col1.x);
                     if(!_loc27_)
                     {
                        §§push(_loc7_.x);
                        if(!_loc26_)
                        {
                           break;
                        }
                        §§push(§§pop() * §§pop());
                        if(_loc27_)
                        {
                           break loop6;
                        }
                     }
                     §§push(_loc6_.col2.x);
                     if(_loc26_ || Boolean(param2))
                     {
                        break;
                     }
                     addr0158:
                     §§push(§§pop() + §§pop());
                     break loop6;
                  }
                  §§goto(addr0158);
               }
               §§push(§§pop() + §§pop());
               if(_loc27_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc10_:* = §§pop();
         §§push(param5.position.y);
         if(_loc26_)
         {
            §§push(_loc6_.col1.y);
            if(_loc26_)
            {
               loop8:
               while(true)
               {
                  while(true)
                  {
                     §§push(_loc7_.x);
                     if(!_loc27_)
                     {
                        §§push(§§pop() * §§pop());
                        if(!_loc26_)
                        {
                           break;
                        }
                        §§push(_loc6_.col2.y);
                        if(!_loc26_)
                        {
                           break loop8;
                        }
                     }
                     §§push(§§pop() * _loc7_.y);
                     break loop8;
                  }
               }
               §§push(§§pop() + §§pop());
               break loop9;
            }
            §§push(§§pop() + §§pop());
            if(!_loc27_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc11_:* = §§pop();
         §§push(_loc10_);
         if(_loc26_ || Boolean(param1))
         {
            §§push(§§pop() - _loc8_);
            if(_loc26_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc12_:* = §§pop();
         §§push(_loc11_);
         if(!_loc27_)
         {
            §§push(§§pop() - _loc9_);
            if(_loc26_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc13_:* = §§pop();
         loop10:
         while(true)
         {
            while(true)
            {
               §§push(_loc12_);
               if(_loc26_ || Boolean(param2))
               {
                  §§push(_loc12_);
                  if(!(_loc26_ || Boolean(param3)))
                  {
                     break;
                  }
                  §§push(§§pop() * §§pop());
                  if(!_loc26_)
                  {
                     break loop10;
                  }
               }
               §§push(_loc13_);
               if(_loc26_)
               {
                  §§push(§§pop() * _loc13_);
               }
               break;
            }
            §§push(§§pop() + §§pop());
            if(!(_loc27_ && Boolean(param2)))
            {
               §§push(Number(§§pop()));
            }
            break;
         }
         var _loc14_:* = §§pop();
         §§push(param2.m_radius);
         if(!_loc27_)
         {
            §§push(Number(§§pop()));
         }
         var _loc15_:* = §§pop();
         §§push(param4.m_radius);
         if(!_loc27_)
         {
            §§push(Number(§§pop()));
         }
         var _loc16_:* = §§pop();
         while(true)
         {
            §§push(_loc15_);
            if(_loc26_)
            {
               §§push(§§pop() + _loc16_);
               if(!_loc26_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc17_:* = §§pop();
         if(!_loc27_)
         {
            loop13:
            while(true)
            {
               §§push(_loc14_);
               if(!_loc27_)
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
                           while(true)
                           {
                              §§push(_loc17_);
                              if(!_loc27_)
                              {
                                 §§push(§§pop() * _loc17_);
                                 if(_loc27_)
                                 {
                                    break loop14;
                                 }
                                 if(§§pop() > §§pop())
                                 {
                                    if(!_loc27_)
                                    {
                                       return;
                                    }
                                    §§goto(addr030a);
                                 }
                                 else
                                 {
                                    §§push(_loc14_);
                                    if(_loc26_)
                                    {
                                       if(§§pop() < Number.MIN_VALUE)
                                       {
                                          §§push(-_loc17_);
                                          if(!_loc27_)
                                          {
                                             _loc18_ = §§pop();
                                             loop18:
                                             while(true)
                                             {
                                                loop19:
                                                while(true)
                                                {
                                                   while(true)
                                                   {
                                                      §§push(param1.normal);
                                                      if(!(_loc27_ && Boolean(param1)))
                                                      {
                                                         §§push(0);
                                                         if(_loc26_ || Boolean(param2))
                                                         {
                                                            §§pop().Set(§§pop(),1);
                                                            break loop19;
                                                         }
                                                      }
                                                      else
                                                      {
                                                         addr031b:
                                                         §§push(_loc25_);
                                                         if(_loc26_)
                                                         {
                                                            §§push(_loc12_);
                                                            if(_loc27_)
                                                            {
                                                               break;
                                                            }
                                                            §§push(§§pop() * §§pop());
                                                            if(_loc27_)
                                                            {
                                                               break loop18;
                                                            }
                                                         }
                                                      }
                                                      §§pop().x = §§pop();
                                                      if(_loc26_ || Boolean(param3))
                                                      {
                                                         addr0345:
                                                         §§push(param1.normal);
                                                         §§push(_loc25_);
                                                         if(_loc26_)
                                                         {
                                                            §§push(_loc13_);
                                                            break;
                                                         }
                                                         break loop18;
                                                      }
                                                      break loop19;
                                                   }
                                                   addr034f:
                                                   §§push(§§pop() * §§pop());
                                                   break loop18;
                                                }
                                                param1.pointCount = 1;
                                                §§goto(addr035e);
                                             }
                                             §§pop().y = §§pop();
                                             if(!_loc27_)
                                             {
                                                break loop19;
                                             }
                                             §§goto(addr035e);
                                          }
                                          break loop16;
                                       }
                                       §§push(Math.sqrt(_loc14_));
                                       if(!_loc26_)
                                       {
                                          break loop15;
                                       }
                                    }
                                    var _temp_52:* = §§pop();
                                    §§push(_temp_52);
                                    §§push(_temp_52);
                                    if(!_loc26_)
                                    {
                                       break loop14;
                                    }
                                 }
                              }
                              _loc24_ = §§pop();
                              if(_loc26_ || Boolean(param3))
                              {
                                 break loop16;
                              }
                              break;
                           }
                           §§goto(addr030f);
                        }
                        §§push(_loc17_);
                        break loop14;
                     }
                     _loc18_ = Number(§§pop());
                     if(_loc27_ && Boolean(param3))
                     {
                        break loop13;
                     }
                     addr030a:
                     §§goto(addr030f);
                     §§push(1 / _loc24_);
                  }
                  §§push(§§pop() - §§pop());
                  if(_loc26_)
                  {
                     break loop15;
                  }
                  addr030f:
               }
               _loc25_ = §§pop();
               break;
            }
            while(true)
            {
               §§push(param1.normal);
               if(!_loc27_)
               {
                  §§goto(addr031b);
               }
               §§goto(addr0345);
            }
            §§goto(addr034f);
         }
         addr035e:
         var _loc19_:b2ManifoldPoint = param1.points[0];
         _loc19_.id.key = 0;
         loop20:
         while(true)
         {
            loop21:
            while(true)
            {
               loop43:
               while(true)
               {
                  loop44:
                  while(true)
                  {
                     if(!(_loc27_ && Boolean(param3)))
                     {
                        _loc19_.separation = _loc18_;
                        loop45:
                        while(true)
                        {
                           loop46:
                           while(true)
                           {
                              loop47:
                              while(true)
                              {
                                 loop48:
                                 while(true)
                                 {
                                    if(_loc26_ || Boolean(param2))
                                    {
                                       loop49:
                                       while(true)
                                       {
                                          loop50:
                                          while(true)
                                          {
                                             while(true)
                                             {
                                                §§push(_loc8_);
                                                §§push(_loc15_);
                                                §§push(param1.normal);
                                                if(_loc26_ || Boolean(param2))
                                                {
                                                   §§push(§§pop().x);
                                                   if(!(_loc26_ || Boolean(param3)))
                                                   {
                                                      break loop47;
                                                   }
                                                   §§push(§§pop() * §§pop());
                                                   if(_loc27_)
                                                   {
                                                      break;
                                                   }
                                                   §§push(§§pop() + §§pop());
                                                   if(!(_loc27_ && Boolean(param3)))
                                                   {
                                                      _loc8_ = §§pop();
                                                      if(_loc27_ && Boolean(param3))
                                                      {
                                                         break loop45;
                                                      }
                                                      §§push(_loc9_);
                                                   }
                                                   §§push(_loc15_);
                                                   if(!(_loc26_ || Boolean(param3)))
                                                   {
                                                      break loop44;
                                                   }
                                                   §§push(param1.normal);
                                                   if(!(_loc27_ && Boolean(param3)))
                                                   {
                                                      §§push(§§pop().y);
                                                      if(_loc27_ && Boolean(param3))
                                                      {
                                                         break loop50;
                                                      }
                                                      §§push(§§pop() * §§pop());
                                                      if(_loc27_)
                                                      {
                                                         break loop46;
                                                      }
                                                      _loc9_ = §§pop() + §§pop();
                                                      if(_loc27_ && Boolean(b2Collision))
                                                      {
                                                         break loop49;
                                                      }
                                                      §§push(_loc10_);
                                                      §§push(_loc16_);
                                                      if(_loc27_)
                                                      {
                                                         break loop44;
                                                      }
                                                      §§push(param1.normal);
                                                      if(_loc27_ && Boolean(b2Collision))
                                                      {
                                                         break loop48;
                                                      }
                                                   }
                                                }
                                                §§push(§§pop().x);
                                                if(_loc26_ || Boolean(param2))
                                                {
                                                   break loop50;
                                                }
                                                break loop43;
                                             }
                                             §§push(§§pop() - §§pop());
                                             if(_loc26_ || Boolean(b2Collision))
                                             {
                                                §§push(Number(§§pop()));
                                                if(!(_loc26_ || Boolean(param3)))
                                                {
                                                   break loop20;
                                                }
                                             }
                                             _loc10_ = §§pop();
                                             if(_loc26_)
                                             {
                                                break loop49;
                                             }
                                             break loop45;
                                          }
                                          §§push(§§pop() * §§pop());
                                          if(_loc26_ || Boolean(param3))
                                          {
                                             break loop51;
                                          }
                                          break loop21;
                                       }
                                    }
                                    break loop49;
                                 }
                                 §§goto(addr04a2);
                              }
                              §§push(§§pop() - §§pop() * §§pop());
                              if(!(_loc27_ && Boolean(param3)))
                              {
                                 _loc11_ = Number(§§pop());
                                 break loop45;
                              }
                              break loop20;
                           }
                           addr04a2:
                           §§push(param1.normal.y);
                           if(_loc26_)
                           {
                              break loop47;
                           }
                           break loop43;
                        }
                     }
                     break loop45;
                  }
                  §§push(_loc10_);
                  break;
               }
               §§push(§§pop() + §§pop());
               break;
            }
            §§push(§§pop() * §§pop());
            break;
         }
         var _loc20_:* = §§pop();
         while(true)
         {
            §§push(0.5);
            if(_loc26_)
            {
               §§push(_loc9_);
               if(!(_loc27_ && Boolean(param3)))
               {
                  §§push(§§pop() + _loc11_);
               }
               §§push(§§pop() * §§pop());
               if(_loc27_ && Boolean(param2))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc21_:* = §§pop();
         §§push(_loc20_);
         if(!_loc27_)
         {
            §§push(§§pop() - param3.position.x);
            if(_loc26_ || Boolean(param2))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc22_:* = §§pop();
         while(true)
         {
            §§push(_loc21_);
            if(!(_loc27_ && Boolean(param3)))
            {
               §§push(§§pop() - param3.position.y);
               if(_loc27_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc23_:* = §§pop();
         loop24:
         while(true)
         {
            loop25:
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
                        if(_loc26_)
                        {
                           loop36:
                           while(true)
                           {
                              loop37:
                              while(true)
                              {
                                 loop38:
                                 while(true)
                                 {
                                    loop39:
                                    while(true)
                                    {
                                       loop40:
                                       while(true)
                                       {
                                          loop41:
                                          while(true)
                                          {
                                             while(true)
                                             {
                                                §§push(_loc19_.localPoint1);
                                                if(_loc26_)
                                                {
                                                   §§push(_loc22_);
                                                   if(_loc26_ || Boolean(param1))
                                                   {
                                                      §§push(param3.R);
                                                      if(!_loc26_)
                                                      {
                                                         break;
                                                      }
                                                      §§push(§§pop().col1.x);
                                                      if(_loc27_ && Boolean(b2Collision))
                                                      {
                                                         break loop38;
                                                      }
                                                      §§push(§§pop() * §§pop());
                                                      if(_loc27_)
                                                      {
                                                         break loop41;
                                                      }
                                                   }
                                                   §§push(_loc23_);
                                                   if(!_loc26_)
                                                   {
                                                      break loop38;
                                                   }
                                                   §§push(param3.R);
                                                   if(!_loc26_)
                                                   {
                                                      break loop40;
                                                   }
                                                   §§push(§§pop().col1.y);
                                                   if(_loc27_)
                                                   {
                                                      break loop39;
                                                   }
                                                   §§push(§§pop() * §§pop());
                                                   if(!_loc26_)
                                                   {
                                                      break loop38;
                                                   }
                                                   §§push(§§pop() + §§pop());
                                                   if(!_loc26_)
                                                   {
                                                      break loop37;
                                                   }
                                                   §§pop().x = §§pop();
                                                   if(!_loc26_)
                                                   {
                                                      break loop36;
                                                   }
                                                   §§push(_loc19_.localPoint1);
                                                }
                                                §§push(_loc22_);
                                                if(_loc26_)
                                                {
                                                   break loop41;
                                                }
                                                addr05d6:
                                                §§push(_loc23_);
                                                if(_loc26_ || Boolean(param1))
                                                {
                                                   addr05e6:
                                                   §§push(param3.R);
                                                   break loop40;
                                                }
                                                break loop38;
                                             }
                                             §§push(§§pop().col2.x);
                                             if(!_loc27_)
                                             {
                                                §§push(§§pop() * §§pop());
                                                if(_loc27_ && Boolean(param3))
                                                {
                                                   break loop37;
                                                }
                                                §§goto(addr05d6);
                                             }
                                             §§goto(addr05e6);
                                          }
                                          §§push(param3.R);
                                          break loop42;
                                       }
                                       §§push(§§pop().col2.y);
                                       break;
                                    }
                                    §§push(§§pop() * §§pop());
                                    break;
                                 }
                                 §§push(§§pop() + §§pop());
                                 break;
                              }
                              §§pop().y = §§pop();
                              if(!_loc27_)
                              {
                                 §§push(_loc20_);
                                 if(_loc26_ || Boolean(param2))
                                 {
                                    §§push(param5.position);
                                    if(_loc26_)
                                    {
                                       §§push(§§pop().x);
                                       if(_loc26_)
                                       {
                                          §§push(§§pop() - §§pop());
                                          if(_loc26_ || Boolean(param1))
                                          {
                                             §§push(Number(§§pop()));
                                             if(_loc26_ || Boolean(param2))
                                             {
                                                _loc22_ = §§pop();
                                                if(!_loc27_)
                                                {
                                                   break;
                                                }
                                                break loop24;
                                             }
                                             break loop25;
                                          }
                                          break loop33;
                                       }
                                       break loop34;
                                    }
                                    break loop35;
                                 }
                                 break loop33;
                              }
                              break loop24;
                           }
                        }
                        break loop36;
                     }
                     §§goto(addr0653);
                  }
                  §§goto(addr0655);
               }
               §§goto(addr065d);
            }
            addr0655:
            addr0653:
            §§push(§§pop() - param5.position.y);
            if(!_loc27_)
            {
               break loop33;
            }
            addr065d:
            _loc23_ = §§pop();
            break;
         }
         loop26:
         while(true)
         {
            loop27:
            while(true)
            {
               loop29:
               while(true)
               {
                  loop30:
                  while(true)
                  {
                     loop31:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(_loc19_.localPoint2);
                           if(_loc26_ || Boolean(b2Collision))
                           {
                              §§push(_loc22_);
                              if(!_loc26_)
                              {
                                 break loop31;
                              }
                              §§push(param5.R);
                              if(!(_loc26_ || Boolean(b2Collision)))
                              {
                                 break;
                              }
                              §§push(§§pop().col1.x);
                              if(_loc26_)
                              {
                                 §§push(§§pop() * §§pop());
                                 if(_loc27_ && Boolean(param3))
                                 {
                                    break loop31;
                                 }
                                 §§push(_loc23_);
                                 if(!(_loc26_ || Boolean(b2Collision)))
                                 {
                                    break loop27;
                                 }
                              }
                              §§push(param5.R);
                              if(!(_loc26_ || Boolean(b2Collision)))
                              {
                                 break loop30;
                              }
                              §§push(§§pop().col1.y);
                              if(!_loc26_)
                              {
                                 break loop29;
                              }
                              §§push(§§pop() * §§pop());
                              if(!(_loc26_ || Boolean(param3)))
                              {
                                 break loop27;
                              }
                              §§push(§§pop() + §§pop());
                              if(!_loc26_)
                              {
                                 break loop26;
                              }
                              §§pop().x = §§pop();
                              §§push(_loc19_.localPoint2);
                           }
                           §§push(_loc22_);
                           if(_loc26_ || Boolean(param1))
                           {
                              break loop26;
                           }
                           break loop31;
                        }
                        §§goto(addr0702);
                     }
                     §§goto(addr0745);
                  }
                  §§goto(addr073f);
               }
               §§goto(addr0743);
            }
            §§goto(addr0745);
         }
         addr0702:
         while(true)
         {
            §§push(param5.R.col2.x);
            if(!(_loc27_ && Boolean(b2Collision)))
            {
               §§push(§§pop() * §§pop());
               if(_loc27_)
               {
                  break;
               }
               §§push(_loc23_);
               if(_loc27_ && Boolean(b2Collision))
               {
                  break loop27;
               }
            }
            addr0743:
            addr073f:
            §§push(§§pop() * param5.R.col2.y);
            break loop27;
         }
         addr0745:
         §§pop().y = §§pop();
      }
      
      public static function b2CollidePolygonAndCircle(param1:b2Manifold, param2:b2PolygonShape, param3:b2XForm, param4:b2CircleShape, param5:b2XForm) : void
      {
         var _temp_1:* = true;
         var _loc35_:Boolean = false;
         var _loc36_:Boolean = _temp_1;
         var _loc6_:b2ManifoldPoint = null;
         var _loc7_:* = NaN;
         var _loc8_:* = NaN;
         var _loc9_:* = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:b2Vec2 = null;
         var _loc12_:b2Mat22 = null;
         var _loc17_:* = NaN;
         var _loc32_:* = NaN;
         var _loc33_:* = NaN;
         var _loc34_:Number = NaN;
         if(_loc36_)
         {
            param1.pointCount = 0;
         }
         _loc12_ = param5.R;
         _loc11_ = param4.m_localPosition;
         §§push(param5.position.x);
         if(!_loc35_)
         {
            §§push(_loc12_.col1.x);
            if(!(_loc35_ && Boolean(param1)))
            {
               while(true)
               {
                  §§push(_loc11_.x);
                  if(!_loc35_)
                  {
                     §§push(§§pop() * §§pop());
                     if(_loc35_ && Boolean(b2Collision))
                     {
                        break;
                     }
                     §§push(_loc12_.col2.x);
                     if(!_loc35_)
                     {
                        §§push(§§pop() * _loc11_.y);
                     }
                  }
                  §§push(§§pop() + §§pop());
                  break;
               }
            }
            §§push(§§pop() + §§pop());
            if(_loc36_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc13_:* = §§pop();
         while(true)
         {
            §§push(param5.position.y);
            if(_loc36_ || Boolean(b2Collision))
            {
               §§push(_loc12_.col1.y);
               if(!_loc35_)
               {
                  while(true)
                  {
                     §§push(_loc11_.x);
                     if(!(_loc35_ && Boolean(param1)))
                     {
                        §§push(§§pop() * §§pop());
                        if(!(_loc36_ || Boolean(param2)))
                        {
                           break;
                        }
                        §§push(_loc12_.col2.y);
                        if(!(_loc35_ && Boolean(b2Collision)))
                        {
                           §§push(§§pop() * _loc11_.y);
                        }
                     }
                     §§push(§§pop() + §§pop());
                     break;
                  }
               }
               §§push(§§pop() + §§pop());
               if(_loc35_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc14_:* = §§pop();
         if(_loc36_ || Boolean(param2))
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
                     §§push(_loc13_);
                     if(!(_loc35_ && Boolean(param2)))
                     {
                        §§push(param3.position);
                        if(_loc35_ && Boolean(param1))
                        {
                           break;
                        }
                        §§push(§§pop().x);
                        if(!_loc36_)
                        {
                           break loop5;
                        }
                        §§push(§§pop() - §§pop());
                        if(!(_loc36_ || Boolean(b2Collision)))
                        {
                           break loop4;
                        }
                     }
                     loop7:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(Number(§§pop()));
                           if(!(_loc35_ && Boolean(param2)))
                           {
                              _loc7_ = §§pop();
                              if(!_loc36_)
                              {
                                 break;
                              }
                              §§push(_loc14_);
                              if(_loc35_)
                              {
                                 break loop7;
                              }
                           }
                           §§push(param3.position);
                           break loop6;
                        }
                     }
                     §§goto(addr0187);
                  }
                  §§push(§§pop().y);
                  break;
               }
               §§push(§§pop() - §§pop());
               if(_loc36_)
               {
                  addr0187:
                  §§push(Number(§§pop()));
               }
               break;
            }
            _loc8_ = §§pop();
         }
         _loc12_ = param3.R;
         §§push(_loc7_);
         if(!(_loc35_ && Boolean(param1)))
         {
            while(true)
            {
               §§push(_loc12_.col1.x);
               if(_loc36_ || Boolean(b2Collision))
               {
                  §§push(§§pop() * §§pop());
                  if(_loc35_)
                  {
                     break;
                  }
                  §§push(_loc8_);
                  if(!(_loc35_ && Boolean(param2)))
                  {
                     §§push(§§pop() * _loc12_.col1.y);
                  }
               }
               §§push(§§pop() + §§pop());
               if(!(_loc35_ && Boolean(param1)))
               {
                  §§push(Number(§§pop()));
               }
               break;
            }
         }
         var _loc15_:* = §§pop();
         §§push(_loc7_);
         if(!_loc35_)
         {
            loop10:
            while(true)
            {
               while(true)
               {
                  §§push(_loc12_.col2.x);
                  if(!_loc35_)
                  {
                     §§push(§§pop() * §§pop());
                     if(!(_loc36_ || Boolean(param1)))
                     {
                        break;
                     }
                     §§push(_loc8_);
                     if(!(_loc36_ || Boolean(b2Collision)))
                     {
                        break loop10;
                     }
                  }
                  §§push(§§pop() * _loc12_.col2.y);
                  break loop10;
               }
            }
            §§push(§§pop() + §§pop());
            if(!(_loc35_ && Boolean(b2Collision)))
            {
               §§push(Number(§§pop()));
            }
            break loop11;
         }
         var _loc16_:* = §§pop();
         var _loc18_:int = 0;
         §§push(-Number.MAX_VALUE);
         if(_loc36_)
         {
            §§push(Number(§§pop()));
         }
         var _loc19_:* = §§pop();
         §§push(param4.m_radius);
         if(!_loc35_)
         {
            §§push(Number(§§pop()));
         }
         var _loc20_:* = §§pop();
         §§push(param2.m_vertexCount);
         if(_loc36_ || Boolean(param1))
         {
            §§push(int(§§pop()));
         }
         var _loc21_:* = §§pop();
         var _loc22_:Array = param2.m_vertices;
         var _loc23_:Array = param2.m_normals;
         var _loc24_:int = 0;
         while(true)
         {
            §§push(_loc24_);
            if(!_loc35_)
            {
               §§push(_loc21_);
               if(_loc36_)
               {
                  if(§§pop() >= §§pop())
                  {
                     while(true)
                     {
                        if(_loc36_ || Boolean(param2))
                        {
                           if(_loc19_ >= Number.MIN_VALUE)
                           {
                              break;
                           }
                           if(!_loc35_)
                           {
                              param1.pointCount = 1;
                           }
                        }
                        _loc11_ = _loc23_[_loc18_];
                        _loc12_ = param3.R;
                        if(!(_loc35_ && Boolean(b2Collision)))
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
                                       loop17:
                                       while(true)
                                       {
                                          loop18:
                                          while(true)
                                          {
                                             while(true)
                                             {
                                                §§push(param1.normal);
                                                if(_loc36_ || Boolean(param1))
                                                {
                                                   §§push(_loc12_.col1);
                                                   if(!(_loc36_ || Boolean(b2Collision)))
                                                   {
                                                      break;
                                                   }
                                                   §§push(§§pop().x);
                                                   if(_loc36_)
                                                   {
                                                      §§push(_loc11_.x);
                                                      if(_loc35_ && Boolean(b2Collision))
                                                      {
                                                         break loop18;
                                                      }
                                                      §§push(§§pop() * §§pop());
                                                      if(!_loc35_)
                                                      {
                                                         §§push(_loc12_.col2);
                                                         if(!_loc36_)
                                                         {
                                                            break loop17;
                                                         }
                                                         §§push(§§pop().x);
                                                         if(_loc36_)
                                                         {
                                                            §§push(_loc11_.y);
                                                            if(!_loc36_)
                                                            {
                                                               break loop16;
                                                            }
                                                            §§push(§§pop() * §§pop());
                                                            if(!_loc36_)
                                                            {
                                                               break loop15;
                                                            }
                                                         }
                                                         §§push(§§pop() + §§pop());
                                                         if(!(_loc36_ || Boolean(param3)))
                                                         {
                                                            break loop14;
                                                         }
                                                      }
                                                   }
                                                   §§pop().x = §§pop();
                                                   if(_loc35_)
                                                   {
                                                      break loop13;
                                                   }
                                                   §§push(param1.normal);
                                                }
                                                §§push(_loc12_.col1);
                                                break;
                                             }
                                             §§push(§§pop().y);
                                             if(!_loc35_)
                                             {
                                                break loop14;
                                             }
                                             §§goto(addr04ca);
                                          }
                                          §§goto(addr04c9);
                                       }
                                       §§goto(addr04b4);
                                    }
                                    §§goto(addr04c9);
                                 }
                                 §§push(_loc11_.y);
                                 break loop16;
                              }
                              §§push(_loc11_.x);
                              if(!(_loc35_ && Boolean(b2Collision)))
                              {
                                 addr04ca:
                                 §§push(§§pop() * §§pop());
                                 if(_loc36_)
                                 {
                                    addr04b4:
                                    §§push(_loc12_.col2.y);
                                    if(_loc36_ || Boolean(b2Collision))
                                    {
                                       break loop15;
                                    }
                                    addr04c9:
                                    §§push(§§pop() + §§pop());
                                 }
                                 §§pop().y = §§pop();
                                 break;
                              }
                              break loop15;
                           }
                        }
                        break loop13;
                     }
                     §§push(_loc18_);
                     if(_loc36_)
                     {
                        §§push(int(§§pop()));
                     }
                     break;
                  }
                  _loc11_ = _loc22_[_loc24_];
                  if(!_loc35_)
                  {
                     loop20:
                     while(true)
                     {
                        loop21:
                        while(true)
                        {
                           while(true)
                           {
                              §§push(_loc15_);
                              if(!(_loc35_ && Boolean(param2)))
                              {
                                 §§push(_loc11_.x);
                                 if(_loc35_ && Boolean(b2Collision))
                                 {
                                    break;
                                 }
                                 §§push(§§pop() - §§pop());
                                 if(_loc36_ || Boolean(param3))
                                 {
                                    §§push(Number(§§pop()));
                                    if(!_loc36_)
                                    {
                                       break loop20;
                                    }
                                 }
                                 _loc7_ = §§pop();
                                 if(_loc35_)
                                 {
                                    break loop21;
                                 }
                                 §§push(_loc16_);
                                 if(_loc35_)
                                 {
                                    break loop20;
                                 }
                              }
                              §§push(_loc11_.y);
                              break;
                           }
                           §§push(§§pop() - §§pop());
                           if(!(_loc35_ && Boolean(param3)))
                           {
                              §§push(Number(§§pop()));
                           }
                           break loop20;
                        }
                     }
                     _loc8_ = §§pop();
                  }
                  break loop21;
               }
               addr081c:
               var _loc25_:* = §§pop();
               loop23:
               while(true)
               {
                  if(_loc36_)
                  {
                     loop24:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(1);
                           if(!_loc35_)
                           {
                              §§push(§§pop() + §§pop());
                              if(!(_loc36_ || Boolean(param1)))
                              {
                                 break;
                              }
                              if(§§pop() >= _loc21_)
                              {
                                 §§push(0);
                                 if(!_loc35_)
                                 {
                                    break loop24;
                                 }
                                 break loop23;
                              }
                              §§push(_loc25_);
                              if(_loc35_)
                              {
                                 break loop23;
                              }
                              §§push(1);
                           }
                           §§push(§§pop() + §§pop());
                           break;
                        }
                        §§push(int(§§pop()));
                        if(_loc36_ || Boolean(param2))
                        {
                        }
                        break;
                     }
                  }
                  break loop24;
               }
               var _loc26_:* = §§pop();
               _loc11_ = _loc22_[_loc25_];
               while(true)
               {
                  var _loc27_:b2Vec2 = _loc22_[_loc26_];
                  §§push(_loc27_.x);
                  if(!_loc35_)
                  {
                     §§push(§§pop() - _loc11_.x);
                     if(!(_loc36_ || Boolean(param1)))
                     {
                        break;
                     }
                  }
                  §§push(Number(§§pop()));
                  break;
               }
               var _loc28_:* = §§pop();
               §§push(_loc27_.y);
               if(_loc36_)
               {
                  §§push(§§pop() - _loc11_.y);
                  if(_loc36_)
                  {
                     §§push(Number(§§pop()));
                  }
               }
               var _loc29_:* = §§pop();
               var _loc30_:Number = Math.sqrt(_loc28_ * _loc28_ + _loc29_ * _loc29_);
               loop27:
               while(true)
               {
                  loop28:
                  while(true)
                  {
                     loop81:
                     while(true)
                     {
                        loop82:
                        while(true)
                        {
                           if(!(_loc35_ && Boolean(param2)))
                           {
                              §§push(_loc28_);
                              if(_loc35_ && Boolean(b2Collision))
                              {
                                 break;
                              }
                              §§push(_loc30_);
                              if(_loc35_ && Boolean(param1))
                              {
                                 break loop81;
                              }
                              §§push(§§pop() / §§pop());
                              if(!(_loc36_ || Boolean(b2Collision)))
                              {
                                 break loop28;
                              }
                              _loc28_ = §§pop();
                              if(_loc35_ && Boolean(b2Collision))
                              {
                                 break loop27;
                              }
                           }
                           loop84:
                           while(true)
                           {
                              while(true)
                              {
                                 §§push(_loc29_ / _loc30_);
                                 if(_loc36_)
                                 {
                                    _loc29_ = §§pop();
                                    if(!_loc36_)
                                    {
                                       break;
                                    }
                                    §§push(_loc15_);
                                    if(!_loc36_)
                                    {
                                       break loop84;
                                    }
                                 }
                                 §§push(§§pop() - _loc11_.x);
                                 if(!_loc35_)
                                 {
                                    break loop82;
                                 }
                                 §§goto(addr0967);
                              }
                              §§goto(addr095f);
                           }
                           §§goto(addr09a4);
                        }
                        §§push(Number(§§pop()));
                        break loop28;
                     }
                     while(true)
                     {
                        §§push(§§pop() - §§pop());
                        if(_loc36_ || Boolean(param3))
                        {
                           §§push(Number(§§pop()));
                           if(!(_loc35_ && Boolean(b2Collision)))
                           {
                              _loc8_ = §§pop();
                              break loop27;
                           }
                           break;
                        }
                        §§goto(addr099b);
                     }
                     §§goto(addr09a4);
                  }
                  _loc7_ = §§pop();
                  if(!(_loc36_ || Boolean(param2)))
                  {
                     break;
                  }
                  addr095f:
                  §§push(_loc16_);
                  if(_loc36_)
                  {
                     addr0967:
                     §§push(_loc11_.y);
                     break loop81;
                  }
                  §§goto(addr09b9);
               }
               while(true)
               {
                  §§push(_loc7_);
                  if(!(_loc35_ && Boolean(param3)))
                  {
                     addr099b:
                     §§push(_loc28_);
                     if(_loc35_)
                     {
                        break;
                     }
                     §§push(§§pop() * §§pop());
                  }
                  addr09a4:
                  §§push(_loc8_);
                  break;
               }
               addr09b9:
               §§push(§§pop() + §§pop() * _loc29_);
               if(_loc36_ || Boolean(param3))
               {
                  §§push(Number(§§pop()));
               }
               var _loc31_:* = §§pop();
               _loc6_ = param1.points[0];
               if(!_loc35_)
               {
                  loop30:
                  while(true)
                  {
                     while(true)
                     {
                        loop62:
                        while(true)
                        {
                           loop66:
                           while(true)
                           {
                              loop67:
                              while(true)
                              {
                                 §§push(_loc31_);
                                 if(!(_loc35_ && Boolean(param3)))
                                 {
                                    loop68:
                                    while(true)
                                    {
                                       if(§§pop() <= 0)
                                       {
                                          §§push(_loc11_.x);
                                          if(!_loc35_)
                                          {
                                             _loc32_ = §§pop();
                                             while(true)
                                             {
                                                while(true)
                                                {
                                                   while(true)
                                                   {
                                                      §§push(_loc11_.y);
                                                      if(_loc36_)
                                                      {
                                                         _loc33_ = Number(§§pop());
                                                         loop72:
                                                         while(true)
                                                         {
                                                            loop73:
                                                            while(true)
                                                            {
                                                               while(true)
                                                               {
                                                                  while(true)
                                                                  {
                                                                     §§push(_loc6_.id);
                                                                     if(_loc36_ || Boolean(param3))
                                                                     {
                                                                        loop76:
                                                                        while(true)
                                                                        {
                                                                           while(true)
                                                                           {
                                                                              while(true)
                                                                              {
                                                                                 §§push(§§pop().features);
                                                                                 if(_loc36_ || Boolean(param2))
                                                                                 {
                                                                                    §§push(b2_nullFeature);
                                                                                    if(_loc35_ && Boolean(param3))
                                                                                    {
                                                                                       break;
                                                                                    }
                                                                                    §§pop().incidentEdge = §§pop();
                                                                                    if(_loc35_)
                                                                                    {
                                                                                       break loop68;
                                                                                    }
                                                                                    §§push(_loc6_.id);
                                                                                    if(!(_loc35_ && Boolean(b2Collision)))
                                                                                    {
                                                                                       §§push(§§pop().features);
                                                                                       if(_loc36_)
                                                                                       {
                                                                                          while(true)
                                                                                          {
                                                                                             §§push(_loc25_);
                                                                                             if(!_loc35_)
                                                                                             {
                                                                                                §§pop().incidentVertex = §§pop();
                                                                                                if(!_loc36_)
                                                                                                {
                                                                                                   break;
                                                                                                }
                                                                                             }
                                                                                             else
                                                                                             {
                                                                                                §§goto(addr0b0e);
                                                                                             }
                                                                                             §§goto(addr0b94);
                                                                                          }
                                                                                          §§goto(addr0c2a);
                                                                                       }
                                                                                       else
                                                                                       {
                                                                                          §§goto(addr0b7c);
                                                                                       }
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       addr0ac8:
                                                                                       §§push(§§pop().features);
                                                                                       if(_loc35_ && Boolean(param1))
                                                                                       {
                                                                                          break loop73;
                                                                                       }
                                                                                    }
                                                                                 }
                                                                                 §§push(b2_nullFeature);
                                                                                 if(!_loc35_)
                                                                                 {
                                                                                    break;
                                                                                 }
                                                                                 break loop72;
                                                                              }
                                                                              §§pop().incidentEdge = §§pop();
                                                                              if(_loc36_)
                                                                              {
                                                                                 §§push(_loc6_.id);
                                                                                 if(_loc36_)
                                                                                 {
                                                                                    break loop76;
                                                                                 }
                                                                                 break;
                                                                              }
                                                                              break loop34;
                                                                           }
                                                                        }
                                                                        §§push(§§pop().features);
                                                                        if(!(_loc36_ || Boolean(param3)))
                                                                        {
                                                                           break loop73;
                                                                        }
                                                                        §§push(_loc26_);
                                                                        if(!_loc35_)
                                                                        {
                                                                           addr0b0e:
                                                                           §§pop().incidentVertex = §§pop();
                                                                           §§goto(addr0b94);
                                                                        }
                                                                        else
                                                                        {
                                                                           §§goto(addr0b7e);
                                                                        }
                                                                     }
                                                                     break loop77;
                                                                  }
                                                                  §§goto(addr0b9c);
                                                               }
                                                               §§goto(addr0bd7);
                                                            }
                                                            §§goto(addr0b88);
                                                         }
                                                         §§goto(addr0b8b);
                                                      }
                                                      §§goto(addr0bec);
                                                   }
                                                   §§goto(addr0c47);
                                                }
                                                §§goto(addr0bff);
                                             }
                                             §§goto(addr0c12);
                                          }
                                       }
                                       else
                                       {
                                          §§push(_loc31_);
                                          if(!(_loc36_ || Boolean(b2Collision)))
                                          {
                                             break loop67;
                                          }
                                       }
                                       if(§§pop() >= _loc30_)
                                       {
                                          break;
                                       }
                                       §§push(_loc28_);
                                    }
                                    §§push(_loc27_.x);
                                    if(!(_loc35_ && Boolean(param1)))
                                    {
                                       _loc32_ = Number(§§pop());
                                       if(_loc35_)
                                       {
                                          break loop34;
                                       }
                                       §§push(_loc27_.y);
                                       if(_loc35_)
                                       {
                                          break loop74;
                                       }
                                       §§push(Number(§§pop()));
                                       if(_loc35_)
                                       {
                                          break loop62;
                                       }
                                       _loc33_ = §§pop();
                                       if(_loc36_)
                                       {
                                          §§push(_loc6_.id);
                                          if(!(_loc36_ || Boolean(param2)))
                                          {
                                             break loop76;
                                          }
                                          §§goto(addr0ac8);
                                       }
                                       §§goto(addr0c47);
                                    }
                                    §§goto(addr0b9c);
                                 }
                                 while(true)
                                 {
                                    §§push(§§pop() * _loc31_);
                                    §§push(_loc11_.x);
                                    if(!_loc35_)
                                    {
                                       §§push(§§pop() + §§pop());
                                       if(!_loc36_)
                                       {
                                          break;
                                       }
                                       §§push(Number(§§pop()));
                                       if(!_loc36_)
                                       {
                                          break loop66;
                                       }
                                       _loc32_ = §§pop();
                                       §§push(_loc29_);
                                       §§push(_loc31_);
                                    }
                                    §§push(§§pop() * §§pop());
                                    break;
                                 }
                                 §§push(_loc11_.y);
                                 if(!_loc36_)
                                 {
                                    break loop30;
                                 }
                                 §§push(§§pop() + §§pop());
                                 if(_loc36_ || Boolean(param2))
                                 {
                                    break loop62;
                                 }
                                 continue loop63;
                              }
                              §§goto(addr0c22);
                           }
                           §§goto(addr0bce);
                        }
                        §§push(Number(§§pop()));
                        if(_loc36_)
                        {
                           continue loop63;
                        }
                        §§goto(addr0bd8);
                     }
                     _loc33_ = §§pop();
                     while(true)
                     {
                        while(true)
                        {
                           if(!_loc35_)
                           {
                              while(true)
                              {
                                 §§push(_loc6_.id);
                                 if(!(_loc35_ && Boolean(b2Collision)))
                                 {
                                    §§push(§§pop().features);
                                    if(_loc35_)
                                    {
                                       break;
                                    }
                                    §§pop().incidentEdge = _loc18_;
                                    §§push(_loc6_.id);
                                 }
                                 §§push(§§pop().features);
                                 break;
                              }
                              addr0b8b:
                              §§pop().incidentVertex = b2_nullFeature;
                              addr0b88:
                              if(_loc36_)
                              {
                                 addr0b94:
                                 §§push(_loc15_);
                                 if(!_loc35_)
                                 {
                                    addr0b9c:
                                    §§push(_loc32_);
                                    break loop30;
                                 }
                                 §§goto(addr0bff);
                              }
                              else
                              {
                                 §§goto(addr0bbe);
                              }
                           }
                           §§goto(addr0bda);
                        }
                        §§goto(addr0bec);
                     }
                     §§goto(addr0c2e);
                  }
                  loop32:
                  while(true)
                  {
                     while(true)
                     {
                        loop34:
                        while(true)
                        {
                           while(true)
                           {
                              §§push(§§pop() - §§pop());
                              if(_loc36_ || Boolean(b2Collision))
                              {
                                 _loc7_ = §§pop();
                                 if(!(_loc36_ || Boolean(param1)))
                                 {
                                    break loop34;
                                 }
                                 §§push(_loc16_);
                                 if(!(_loc35_ && Boolean(param2)))
                                 {
                                    addr0bce:
                                    §§push(_loc33_);
                                    if(!_loc36_)
                                    {
                                       break;
                                    }
                                    _loc8_ = §§pop() - §§pop();
                                    §§push(Math.sqrt(_loc7_ * _loc7_ + _loc8_ * _loc8_));
                                 }
                                 _loc17_ = §§pop();
                                 if(!_loc36_)
                                 {
                                    continue loop59;
                                 }
                                 §§push(_loc7_);
                                 if(!_loc35_)
                                 {
                                    addr0bff:
                                    §§push(§§pop() / _loc17_);
                                    if(!(_loc36_ || Boolean(param2)))
                                    {
                                       break loop32;
                                    }
                                    _loc7_ = §§pop();
                                    §§push(_loc8_);
                                 }
                              }
                              addr0c12:
                              §§push(_loc17_);
                              if(_loc35_)
                              {
                                 break;
                              }
                              §§push(§§pop() / §§pop());
                              if(!_loc35_)
                              {
                                 §§push(Number(§§pop()));
                              }
                              _loc8_ = §§pop();
                              if(_loc36_)
                              {
                                 addr0c2a:
                                 §§push(_loc17_);
                                 break loop32;
                              }
                              §§goto(addr0c47);
                           }
                           §§goto(addr0c2e);
                        }
                     }
                     _loc12_ = param3.R;
                     loop35:
                     while(true)
                     {
                        loop36:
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
                                    while(true)
                                    {
                                       §§push(param1.normal);
                                       if(_loc36_)
                                       {
                                          §§push(_loc12_.col1);
                                          if(!_loc36_)
                                          {
                                             break;
                                          }
                                          §§push(§§pop().x);
                                          if(_loc35_)
                                          {
                                             break loop59;
                                          }
                                          §§push(_loc7_);
                                          if(!(_loc35_ && Boolean(param1)))
                                          {
                                             §§push(§§pop() * §§pop());
                                             if(!(_loc36_ || Boolean(param1)))
                                             {
                                                break loop59;
                                             }
                                             §§push(_loc12_.col2);
                                             if(_loc35_)
                                             {
                                                break loop58;
                                             }
                                             §§push(§§pop().x);
                                             if(_loc36_ || Boolean(param3))
                                             {
                                                §§push(_loc8_);
                                                if(_loc35_ && Boolean(b2Collision))
                                                {
                                                   break loop57;
                                                }
                                                §§push(§§pop() * §§pop());
                                                if(_loc35_)
                                                {
                                                   break loop36;
                                                }
                                             }
                                          }
                                          §§push(§§pop() + §§pop());
                                          if(_loc35_)
                                          {
                                             break loop35;
                                          }
                                          §§pop().x = §§pop();
                                          §§push(param1.normal);
                                       }
                                       §§push(_loc12_.col1);
                                       break;
                                    }
                                    §§push(§§pop().y);
                                    if(!_loc35_)
                                    {
                                       break loop35;
                                    }
                                    §§goto(addr0d06);
                                 }
                                 §§goto(addr0cee);
                              }
                              §§goto(addr0cf2);
                           }
                           §§goto(addr0d05);
                        }
                        §§push(_loc8_);
                        break loop57;
                     }
                     §§push(_loc7_);
                     if(!(_loc36_ || Boolean(param1)))
                     {
                        break loop36;
                     }
                     addr0d06:
                     §§push(§§pop() * §§pop());
                     if(!_loc35_)
                     {
                        addr0cf2:
                        addr0cee:
                        §§push(_loc12_.col2.y);
                        if(!(_loc35_ && Boolean(param2)))
                        {
                           break loop36;
                        }
                        addr0d05:
                        §§push(§§pop() + §§pop());
                     }
                     §§pop().y = §§pop();
                     if(_loc36_)
                     {
                        §§push(_loc13_);
                        if(_loc36_ || Boolean(b2Collision))
                        {
                           loop37:
                           while(true)
                           {
                              loop38:
                              while(true)
                              {
                                 loop39:
                                 while(true)
                                 {
                                    loop41:
                                    while(true)
                                    {
                                       while(true)
                                       {
                                          §§push(_loc20_);
                                          if(!(_loc35_ && Boolean(b2Collision)))
                                          {
                                             §§push(param1.normal);
                                             if(!_loc36_)
                                             {
                                                break;
                                             }
                                             §§push(§§pop().x);
                                             if(!_loc36_)
                                             {
                                                break loop41;
                                             }
                                             §§push(§§pop() * §§pop());
                                             if(!_loc36_)
                                             {
                                                break loop39;
                                             }
                                             §§push(§§pop() - §§pop());
                                             if(_loc35_)
                                             {
                                                break loop38;
                                             }
                                             _loc9_ = §§pop();
                                             §§push(_loc14_);
                                             §§push(_loc20_);
                                             if(!(_loc36_ || Boolean(param2)))
                                             {
                                                break loop37;
                                             }
                                          }
                                          §§push(param1.normal);
                                          break;
                                       }
                                       §§push(§§pop().y);
                                       break;
                                    }
                                    §§push(§§pop() * §§pop());
                                    if(!(_loc36_ || Boolean(param2)))
                                    {
                                       break;
                                    }
                                    §§push(§§pop() - §§pop());
                                    if(_loc36_ || Boolean(param2))
                                    {
                                       _loc10_ = §§pop();
                                       §§push(_loc9_);
                                       if(_loc36_ || Boolean(param2))
                                       {
                                          break loop38;
                                       }
                                       §§goto(addr0dc4);
                                    }
                                    §§goto(addr0db3);
                                 }
                                 addr0db3:
                                 _loc7_ = §§pop() - §§pop();
                                 §§push(_loc10_);
                                 if(!_loc35_)
                                 {
                                    §§goto(addr0dc0);
                                    §§push(param3.position);
                                 }
                              }
                              while(true)
                              {
                                 §§push(param3.position);
                                 if(!_loc35_)
                                 {
                                    §§push(§§pop().x);
                                    if(!(_loc35_ && Boolean(b2Collision)))
                                    {
                                       break loop39;
                                    }
                                    break loop37;
                                 }
                                 addr0dc0:
                                 §§push(§§pop().y);
                                 break loop37;
                              }
                           }
                        }
                        addr0dc4:
                        _loc8_ = §§pop();
                        §§goto(addr0dc6);
                     }
                     addr0dc6:
                     _loc12_ = param3.R;
                     if(!_loc35_)
                     {
                        loop43:
                        while(true)
                        {
                           loop44:
                           while(true)
                           {
                              loop46:
                              while(true)
                              {
                                 loop55:
                                 while(true)
                                 {
                                    while(true)
                                    {
                                       §§push(_loc6_.localPoint1);
                                       if(_loc36_ || Boolean(param2))
                                       {
                                          §§push(_loc7_);
                                          if(!(_loc36_ || Boolean(param2)))
                                          {
                                             break;
                                          }
                                          §§push(_loc12_.col1.x);
                                          if(_loc35_)
                                          {
                                             break loop46;
                                          }
                                          §§push(§§pop() * §§pop());
                                          if(!(_loc36_ || Boolean(param2)))
                                          {
                                             break;
                                          }
                                          §§push(_loc8_);
                                          if(!(_loc36_ || Boolean(param1)))
                                          {
                                             break loop46;
                                          }
                                          §§push(_loc12_.col1.y);
                                          if(!(_loc36_ || Boolean(param2)))
                                          {
                                             break loop55;
                                          }
                                          §§push(§§pop() * §§pop());
                                          if(!_loc36_)
                                          {
                                             break loop46;
                                          }
                                          §§push(§§pop() + §§pop());
                                          if(!_loc36_)
                                          {
                                             break loop44;
                                          }
                                          §§pop().x = §§pop();
                                          if(_loc35_ && Boolean(b2Collision))
                                          {
                                             break loop43;
                                          }
                                          §§push(_loc6_.localPoint1);
                                       }
                                       §§push(_loc7_);
                                       if(_loc36_ || Boolean(param1))
                                       {
                                          break loop44;
                                       }
                                       break;
                                    }
                                    §§goto(addr0e8b);
                                 }
                                 §§goto(addr0ea2);
                              }
                              §§push(§§pop() * §§pop());
                              if(!(_loc35_ && Boolean(param1)))
                              {
                                 addr0e8b:
                                 §§push(_loc8_);
                                 if(!(_loc35_ && Boolean(param3)))
                                 {
                                    §§push(_loc12_.col2.y);
                                    break loop55;
                                 }
                                 §§goto(addr0ea2);
                              }
                              §§goto(addr0ea3);
                           }
                           while(true)
                           {
                              §§push(_loc12_.col2.x);
                              if(!(_loc35_ && Boolean(param3)))
                              {
                                 break loop46;
                              }
                              addr0ea2:
                              §§push(§§pop() + §§pop());
                              break;
                           }
                           addr0ea3:
                           §§pop().y = §§pop();
                           if(_loc35_)
                           {
                              break;
                           }
                           §§push(_loc9_);
                           if(!_loc35_)
                           {
                              §§push(param5.position);
                              if(!_loc35_)
                              {
                                 §§push(§§pop().x);
                                 if(!(_loc35_ && Boolean(param3)))
                                 {
                                    while(true)
                                    {
                                       §§push(§§pop() - §§pop());
                                       if(_loc36_ || Boolean(param1))
                                       {
                                          §§push(Number(§§pop()));
                                          if(!(_loc36_ || Boolean(param1)))
                                          {
                                             break;
                                          }
                                       }
                                       _loc7_ = §§pop();
                                       if(_loc36_ || Boolean(b2Collision))
                                       {
                                          break loop43;
                                       }
                                       §§goto(addr0f13);
                                    }
                                    §§goto(addr0f10);
                                 }
                                 §§goto(addr0f09);
                              }
                              §§goto(addr0f07);
                           }
                           §§goto(addr0f11);
                        }
                        while(true)
                        {
                           §§push(_loc10_);
                           if(_loc36_)
                           {
                              addr0f09:
                              addr0f07:
                              §§push(§§pop() - param5.position.y);
                              if(_loc35_)
                              {
                                 break;
                              }
                           }
                           addr0f10:
                           §§push(Number(§§pop()));
                           break;
                        }
                        addr0f11:
                        _loc8_ = §§pop();
                     }
                     addr0f13:
                     _loc12_ = param5.R;
                     if(_loc36_ || Boolean(param2))
                     {
                        loop49:
                        while(true)
                        {
                           loop50:
                           while(true)
                           {
                              loop51:
                              while(true)
                              {
                                 loop52:
                                 while(true)
                                 {
                                    loop53:
                                    while(true)
                                    {
                                       while(true)
                                       {
                                          §§push(_loc6_.localPoint2);
                                          if(!_loc35_)
                                          {
                                             §§push(_loc7_);
                                             if(_loc35_ && Boolean(param1))
                                             {
                                                break;
                                             }
                                             §§push(_loc12_.col1.x);
                                             if(_loc36_ || Boolean(b2Collision))
                                             {
                                                §§push(§§pop() * §§pop());
                                                if(_loc35_ && Boolean(param3))
                                                {
                                                   break loop53;
                                                }
                                                §§push(_loc8_);
                                                if(!_loc36_)
                                                {
                                                   break loop51;
                                                }
                                             }
                                             §§push(_loc12_.col1.y);
                                             if(_loc35_ && Boolean(param1))
                                             {
                                                break loop52;
                                             }
                                             §§push(§§pop() * §§pop());
                                             if(!_loc36_)
                                             {
                                                break loop51;
                                             }
                                             §§push(§§pop() + §§pop());
                                             if(!(_loc36_ || Boolean(param2)))
                                             {
                                                break loop50;
                                             }
                                             §§pop().x = §§pop();
                                             if(_loc35_ && Boolean(b2Collision))
                                             {
                                                break loop49;
                                             }
                                             §§push(_loc6_.localPoint2);
                                          }
                                          §§push(_loc7_);
                                          if(_loc36_ || Boolean(param1))
                                          {
                                             break loop53;
                                          }
                                          break loop50;
                                       }
                                       §§goto(addr0fe9);
                                    }
                                    §§push(_loc12_.col2.x);
                                    if(_loc36_)
                                    {
                                       §§push(§§pop() * §§pop());
                                       if(_loc36_ || Boolean(param3))
                                       {
                                          break loop50;
                                       }
                                       break loop54;
                                    }
                                    break loop51;
                                 }
                                 §§goto(addr0fe7);
                              }
                              addr0fe9:
                              §§pop().y = §§pop() + §§pop();
                              if(!(_loc36_ || Boolean(param2)))
                              {
                                 break loop49;
                              }
                              §§push(_loc6_);
                              §§push(_loc17_);
                              if(!(_loc35_ && Boolean(param1)))
                              {
                                 §§push(§§pop() - _loc20_);
                              }
                              §§pop().separation = §§pop();
                              if(_loc35_ && Boolean(b2Collision))
                              {
                                 break loop49;
                              }
                              §§push(_loc6_.id);
                              if(!_loc35_)
                              {
                                 §§push(§§pop().features);
                                 if(_loc36_ || Boolean(b2Collision))
                                 {
                                    §§push(0);
                                    if(_loc36_ || Boolean(param3))
                                    {
                                       §§pop().referenceEdge = §§pop();
                                       if(!_loc35_)
                                       {
                                          break loop49;
                                       }
                                       §§goto(addr106c);
                                    }
                                    §§goto(addr1069);
                                 }
                                 §§goto(addr1067);
                              }
                              §§goto(addr1064);
                           }
                           §§push(_loc8_);
                           if(!_loc35_)
                           {
                              addr0fe7:
                              §§push(§§pop() * _loc12_.col2.y);
                           }
                           break loop51;
                        }
                        addr1069:
                        _loc6_.id.features.flip = 0;
                        addr1067:
                        addr1064:
                     }
                     addr106c:
                     return;
                  }
                  addr0c2e:
                  if(§§pop() > _loc20_)
                  {
                     if(_loc36_)
                     {
                        return;
                     }
                  }
                  addr0c47:
                  param1.pointCount = 1;
                  break loop33;
               }
               break loop34;
            }
            break;
         }
         var _temp_104:* = §§pop();
         §§goto(addr081c);
      }
      
      public static function b2TestOverlap(param1:b2AABB, param2:b2AABB) : Boolean
      {
         var _temp_1:* = true;
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = _temp_1;
         var _loc3_:b2Vec2 = param2.lowerBound;
         var _loc4_:b2Vec2 = param1.upperBound;
         §§push(_loc3_.x);
         if(!(_loc9_ && Boolean(b2Collision)))
         {
            §§push(§§pop() - _loc4_.x);
            if(_loc10_ || Boolean(_loc3_))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc5_:* = §§pop();
         while(true)
         {
            §§push(_loc3_.y);
            if(_loc10_)
            {
               §§push(§§pop() - _loc4_.y);
               if(!(_loc10_ || Boolean(param1)))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc6_:* = §§pop();
         _loc3_ = param1.lowerBound;
         _loc4_ = param2.upperBound;
         §§push(_loc3_.x);
         if(_loc10_ || Boolean(param2))
         {
            §§push(§§pop() - _loc4_.x);
            if(!_loc9_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc7_:* = §§pop();
         while(true)
         {
            §§push(_loc3_.y);
            if(!_loc9_)
            {
               §§push(§§pop() - _loc4_.y);
               if(_loc9_ && Boolean(param1))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc8_:* = §§pop();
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
                     while(true)
                     {
                        if(!(_loc9_ && Boolean(_loc3_)))
                        {
                           §§push(_loc5_);
                           if(_loc9_)
                           {
                              break;
                           }
                           §§push(0);
                           if(!_loc10_)
                           {
                              break loop5;
                           }
                           var _temp_12:* = §§pop() > §§pop();
                           §§push(_temp_12);
                           §§push(_temp_12);
                           if(_loc9_ && Boolean(_loc3_))
                           {
                              break loop4;
                           }
                           if(§§pop())
                           {
                              break loop3;
                           }
                           §§pop();
                           if(_loc9_ && Boolean(param1))
                           {
                              break loop2;
                           }
                        }
                        §§push(_loc6_);
                        if(!_loc9_)
                        {
                           §§push(0);
                           if(_loc10_ || Boolean(param2))
                           {
                              §§push(§§pop() > §§pop());
                              if(_loc10_)
                              {
                                 break loop3;
                              }
                              §§goto(addr0157);
                           }
                           §§goto(addr0161);
                        }
                        §§goto(addr015f);
                     }
                     §§goto(addr0146);
                  }
                  §§goto(addr0156);
               }
               while(true)
               {
                  if(!§§pop())
                  {
                     §§goto(addr015c);
                  }
                  §§goto(addr017e);
               }
               §§goto(addr0185);
            }
            if(§§pop())
            {
               §§push(false);
               if(_loc10_)
               {
                  return §§pop();
               }
               addr015c:
               §§pop();
               §§push(_loc8_);
            }
            else
            {
               §§push(_loc7_);
               if(!(_loc9_ && Boolean(param2)))
               {
                  §§goto(addr0161);
               }
            }
            addr015f:
            addr0161:
            addr0146:
            §§push(0);
            if(_loc10_ || Boolean(param2))
            {
               addr0157:
               var _temp_10:* = §§pop() > §§pop();
               addr0156:
               §§push(_temp_10);
               §§push(_temp_10);
               break loop4;
            }
            §§push(§§pop() > §§pop());
            if(_loc10_ || Boolean(param1))
            {
               addr017e:
               if(§§pop())
               {
                  break;
               }
               §§push(true);
            }
            addr0185:
            return §§pop();
         }
         return false;
      }
   }
}

