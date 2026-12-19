package Box2D.Collision.Shapes
{
   import Box2D.Collision.*;
   import Box2D.Common.*;
   import Box2D.Common.Math.*;
   import Box2D.Dynamics.*;
   
   public class b2PolygonShape extends b2Shape
   {
      
      private static var s_computeMat:b2Mat22;
      
      private static var s_sweptAABB1:b2AABB;
      
      private static var s_sweptAABB2:b2AABB;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      if(!(_loc2_ && _loc1_))
      {
         s_computeMat = new b2Mat22();
         if(_loc1_ || Boolean(_loc2_))
         {
            s_sweptAABB1 = new b2AABB();
            if(!(_loc2_ && Boolean(b2PolygonShape)))
            {
               s_sweptAABB2 = new b2AABB();
            }
         }
      }
      
      private var s_supportVec:b2Vec2;
      
      public var m_centroid:b2Vec2;
      
      public var m_obb:b2OBB;
      
      public var m_vertices:Array;
      
      public var m_normals:Array;
      
      public var m_coreVertices:Array;
      
      public var m_vertexCount:int;
      
      public function b2PolygonShape(param1:b2ShapeDef)
      {
         var _temp_1:* = true;
         var _loc18_:Boolean = false;
         var _loc19_:Boolean = _temp_1;
         var _loc3_:* = 0;
         var _loc6_:Number = NaN;
         var _loc7_:* = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:* = NaN;
         var _loc13_:* = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:* = NaN;
         var _loc16_:* = NaN;
         var _loc17_:* = NaN;
         loop4:
         while(true)
         {
            while(true)
            {
               if(!_loc18_)
               {
                  this.s_supportVec = new b2Vec2();
                  if(!(_loc19_ || Boolean(this)))
                  {
                     break;
                  }
                  this.m_obb = new b2OBB();
                  if(_loc19_ || Boolean(this))
                  {
                     this.m_vertices = new Array(b2Settings.b2_maxPolygonVertices);
                     if(!(_loc19_ || Boolean(_loc3_)))
                     {
                        break loop4;
                     }
                  }
                  this.m_normals = new Array(b2Settings.b2_maxPolygonVertices);
                  if(_loc18_ && Boolean(_loc2_))
                  {
                     break loop4;
                  }
                  this.m_coreVertices = new Array(b2Settings.b2_maxPolygonVertices);
               }
               super(param1);
               if(_loc19_ || Boolean(_loc3_))
               {
                  break loop4;
               }
               break;
            }
            var _loc2_:b2PolygonDef = param1 as b2PolygonDef;
            if(!(_loc18_ && Boolean(_loc3_)))
            {
               this.m_vertexCount = _loc2_.vertexCount;
            }
            §§push(_loc3_);
            if(!_loc18_)
            {
               §§push(int(§§pop()));
            }
            var _loc4_:* = §§pop();
            §§push(_loc3_);
            if(_loc19_ || Boolean(this))
            {
               §§push(int(§§pop()));
            }
            var _loc5_:* = §§pop();
            if(!(_loc18_ && Boolean(_loc3_)))
            {
               _loc3_ = 0;
            }
            loop0:
            while(true)
            {
               §§push(_loc3_);
               §§push(this.m_vertexCount);
               if(_loc18_)
               {
                  break;
               }
               loop13:
               while(true)
               {
                  loop14:
                  while(true)
                  {
                     if(§§pop() >= §§pop())
                     {
                        loop15:
                        while(true)
                        {
                           while(true)
                           {
                              while(true)
                              {
                                 loop20:
                                 while(true)
                                 {
                                    while(true)
                                    {
                                       if(_loc19_)
                                       {
                                          _loc3_ = 0;
                                          while(true)
                                          {
                                             §§push(_loc3_);
                                             §§push(this.m_vertexCount);
                                             if(_loc19_)
                                             {
                                                break loop0;
                                             }
                                             break loop20;
                                          }
                                          addr02cd:
                                          this.m_centroid = ComputeCentroid(_loc2_.vertices,_loc2_.vertexCount);
                                          if(_loc18_)
                                          {
                                             break;
                                          }
                                          ComputeOBB(this.m_obb,this.m_vertices,this.m_vertexCount);
                                          §§push(0);
                                          if(!(_loc19_ || Boolean(_loc3_)))
                                          {
                                             break loop15;
                                          }
                                          §§goto(addr0309);
                                          addr02be:
                                       }
                                       §§goto(addr055f);
                                    }
                                    §§goto(addr0350);
                                 }
                                 §§goto(addr0564);
                              }
                              §§goto(addr0313);
                           }
                           if(§§pop())
                           {
                              §§push(_loc3_);
                              if(_loc19_ || Boolean(param1))
                              {
                                 §§push(§§pop() - 1);
                                 if(_loc19_)
                                 {
                                    §§push(int(§§pop()));
                                    if(_loc19_)
                                    {
                                       addr034d:
                                       _loc4_ = int(§§pop());
                                       addr0350:
                                       §§push(_loc3_);
                                       addr0335:
                                    }
                                    break;
                                 }
                                 §§goto(addr03b0);
                              }
                              addr033d:
                              §§push(§§pop() - 1);
                              if(!(_loc18_ && Boolean(_loc3_)))
                              {
                                 addr034c:
                                 §§goto(addr034d);
                                 §§push(int(§§pop()));
                              }
                              §§goto(addr03b0);
                           }
                           §§goto(addr033d);
                        }
                        _loc5_ = int(§§pop());
                        addr0354:
                        _loc9_ = Number(this.m_normals[_loc4_].x);
                        if(_loc19_)
                        {
                           addr036d:
                           _loc10_ = Number(this.m_normals[_loc4_].y);
                           addr0378:
                           _loc11_ = Number(this.m_normals[_loc5_].x);
                           §§push(this.m_normals);
                           if(_loc19_ || Boolean(param1))
                           {
                              §§push(Number(§§pop()[_loc5_].y));
                              if(!(_loc18_ && Boolean(this)))
                              {
                                 addr03b0:
                                 _loc12_ = §§pop();
                                 while(true)
                                 {
                                    if(!_loc18_)
                                    {
                                       §§push(this.m_vertices[_loc3_].x - this.m_centroid.x);
                                       if(!(_loc18_ && Boolean(param1)))
                                       {
                                          §§push(Number(§§pop()));
                                          if(!(_loc18_ && Boolean(_loc2_)))
                                          {
                                             _loc13_ = §§pop();
                                             §§push(this.m_vertices);
                                             if(!_loc19_)
                                             {
                                                continue loop9;
                                             }
                                             addr0401:
                                             _loc14_ = §§pop()[_loc3_].y - this.m_centroid.y;
                                             §§push(_loc9_ * _loc13_);
                                             §§push(_loc10_);
                                             if(!_loc18_)
                                             {
                                                §§push(_loc14_);
                                                if(_loc19_)
                                                {
                                                   §§push(§§pop() * §§pop());
                                                   if(!_loc18_)
                                                   {
                                                      addr0420:
                                                      §§push(§§pop() + §§pop());
                                                      if(_loc19_)
                                                      {
                                                         §§push(b2Settings.b2_toiSlop);
                                                         if(_loc19_)
                                                         {
                                                            §§push(§§pop() - §§pop());
                                                            if(!_loc18_)
                                                            {
                                                               _loc15_ = §§pop();
                                                               addr0468:
                                                               addr043c:
                                                               §§push(_loc11_);
                                                               if(!_loc18_)
                                                               {
                                                                  addr0444:
                                                                  addr0447:
                                                                  §§push(§§pop() * _loc13_);
                                                                  §§push(_loc12_);
                                                                  if(!_loc18_)
                                                                  {
                                                                     addr044f:
                                                                     addr0451:
                                                                     §§push(§§pop() * _loc14_);
                                                                  }
                                                                  §§push(§§pop() + §§pop());
                                                               }
                                                               §§push(§§pop() - b2Settings.b2_toiSlop);
                                                               if(_loc19_ || Boolean(_loc2_))
                                                               {
                                                                  §§push(Number(§§pop()));
                                                               }
                                                               _loc16_ = §§pop();
                                                               if(_loc19_)
                                                               {
                                                                  addr0470:
                                                                  §§push(1);
                                                                  if(_loc18_ && Boolean(_loc2_))
                                                                  {
                                                                     while(true)
                                                                     {
                                                                        addr0564:
                                                                        if(§§pop() >= this.m_vertexCount)
                                                                        {
                                                                           break loop14;
                                                                        }
                                                                        addr0313:
                                                                        §§push(_loc3_ - 1 >= 0);
                                                                        break loop16;
                                                                     }
                                                                     while(true)
                                                                     {
                                                                        §§goto(addr0560);
                                                                     }
                                                                     addr0560:
                                                                     addr0309:
                                                                     _loc3_ = §§pop();
                                                                     addr055f:
                                                                     §§goto(addr055f);
                                                                  }
                                                                  §§push(_loc9_);
                                                                  if(_loc19_ || Boolean(_loc3_))
                                                                  {
                                                                     while(true)
                                                                     {
                                                                        §§push(_loc12_);
                                                                        if(!_loc18_)
                                                                        {
                                                                           §§push(§§pop() * §§pop());
                                                                           if(_loc18_)
                                                                           {
                                                                              break;
                                                                           }
                                                                           §§push(_loc10_);
                                                                           if(!_loc18_)
                                                                           {
                                                                              §§push(§§pop() * _loc11_);
                                                                           }
                                                                        }
                                                                        §§push(§§pop() - §§pop());
                                                                        break;
                                                                     }
                                                                  }
                                                                  §§push(§§pop() / §§pop());
                                                                  break loop13;
                                                               }
                                                               break;
                                                            }
                                                            break loop13;
                                                         }
                                                         §§goto(addr044f);
                                                      }
                                                      §§goto(addr0444);
                                                   }
                                                   §§goto(addr044f);
                                                }
                                                §§goto(addr0451);
                                             }
                                             §§goto(addr0420);
                                          }
                                          §§goto(addr0468);
                                       }
                                       §§goto(addr0401);
                                    }
                                    §§goto(addr0470);
                                 }
                                 §§goto(addr04af);
                              }
                              §§goto(addr0447);
                           }
                           §§goto(addr03f3);
                        }
                        §§goto(addr043c);
                     }
                     else
                     {
                        this.m_vertices[_loc3_] = _loc2_.vertices[_loc3_].Copy();
                        _loc3_++;
                        if(!(_loc18_ && Boolean(this)))
                        {
                           continue loop0;
                        }
                        addr02b6:
                        _loc3_++;
                        if(_loc19_)
                        {
                           §§goto(addr02be);
                        }
                     }
                     §§goto(addr0387);
                  }
                  §§goto(addr0568);
               }
               _loc17_ = §§pop();
               addr04af:
               §§push(this.m_coreVertices);
               continue loop9;
            }
            if(§§pop() < §§pop())
            {
               _loc4_ = int(_loc3_);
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
                              if(!_loc18_)
                              {
                                 §§push(_loc3_);
                                 §§push(1);
                                 if(_loc18_ && Boolean(_loc2_))
                                 {
                                    break loop20;
                                 }
                                 §§push(§§pop() + §§pop());
                                 §§push(this.m_vertexCount);
                                 if(_loc18_)
                                 {
                                    break loop19;
                                 }
                                 §§push(§§pop() < §§pop());
                                 if(!(_loc19_ || Boolean(_loc2_)))
                                 {
                                    break loop16;
                                 }
                                 while(true)
                                 {
                                    if(§§pop())
                                    {
                                       loop30:
                                       while(true)
                                       {
                                          while(true)
                                          {
                                             if(!_loc18_)
                                             {
                                                §§push(_loc3_);
                                                §§push(1);
                                                if(!_loc19_)
                                                {
                                                   break loop20;
                                                }
                                                §§push(int(§§pop() + §§pop()));
                                                if(_loc18_ && Boolean(this))
                                                {
                                                   break loop28;
                                                }
                                                _loc5_ = int(§§pop());
                                                §§push(this.m_vertices[_loc5_].x - this.m_vertices[_loc4_].x);
                                                if(_loc18_ && Boolean(_loc2_))
                                                {
                                                   break loop13;
                                                }
                                                _loc6_ = §§pop();
                                                if(_loc19_ || Boolean(_loc2_))
                                                {
                                                   §§push(this.m_vertices[_loc5_].y - this.m_vertices[_loc4_].y);
                                                   if(_loc18_)
                                                   {
                                                      break loop27;
                                                   }
                                                   _loc7_ = §§pop();
                                                   if(!_loc19_)
                                                   {
                                                      break loop24;
                                                   }
                                                   _loc8_ = Math.sqrt(_loc6_ * _loc6_ + _loc7_ * _loc7_);
                                                   if(_loc18_ && Boolean(_loc3_))
                                                   {
                                                      addr0542:
                                                      _loc3_++;
                                                      if(!(_loc18_ && Boolean(_loc3_)))
                                                      {
                                                         break loop26;
                                                      }
                                                      break loop25;
                                                   }
                                                   §§push(this.m_normals);
                                                   if(_loc18_ && Boolean(_loc3_))
                                                   {
                                                      break;
                                                   }
                                                   while(true)
                                                   {
                                                      §§push(_loc3_);
                                                      §§push(§§findproperty(b2Vec2));
                                                      §§push(_loc7_);
                                                      if(_loc19_)
                                                      {
                                                         §§push(_loc8_);
                                                         if(_loc18_ && Boolean(this))
                                                         {
                                                            break;
                                                         }
                                                         §§push(§§pop() / §§pop());
                                                      }
                                                      §§push(_loc6_);
                                                      if(_loc19_ || Boolean(_loc2_))
                                                      {
                                                         §§push(-§§pop());
                                                         if(!(_loc18_ && Boolean(this)))
                                                         {
                                                            §§push(§§pop() / _loc8_);
                                                         }
                                                      }
                                                      break;
                                                   }
                                                   §§pop()[§§pop()] = new §§pop().b2Vec2(§§pop(),§§pop());
                                                   if(!_loc19_)
                                                   {
                                                      break loop30;
                                                   }
                                                }
                                             }
                                             §§goto(addr02b6);
                                          }
                                          §§goto(addr036d);
                                       }
                                       §§goto(addr0378);
                                    }
                                    else
                                    {
                                       §§push(0);
                                       if(_loc19_)
                                       {
                                          §§goto(addr01ca);
                                       }
                                    }
                                    §§goto(addr0309);
                                 }
                                 §§goto(addr0350);
                              }
                              §§goto(addr0542);
                           }
                           §§goto(addr0335);
                        }
                        §§goto(addr034c);
                     }
                     §§goto(addr055f);
                  }
                  addr0568:
                  return;
               }
               §§goto(addr0354);
            }
            §§goto(addr02cd);
         }
         m_type = e_polygonShape;
         break loop5;
      }
      
      public static function ComputeCentroid(param1:Array, param2:int) : b2Vec2
      {
         §§push(false);
         var _loc17_:Boolean = true;
         var _loc18_:* = §§pop();
         var _loc3_:b2Vec2 = null;
         var _loc7_:* = NaN;
         var _loc9_:b2Vec2 = null;
         var _loc10_:b2Vec2 = null;
         var _loc11_:* = NaN;
         var _loc12_:* = NaN;
         var _loc13_:* = NaN;
         var _loc14_:* = NaN;
         var _loc15_:Number = NaN;
         var _loc16_:* = NaN;
         _loc3_ = new b2Vec2();
         §§push(0);
         if(!_loc18_)
         {
            §§push(Number(§§pop()));
         }
         var _loc4_:* = §§pop();
         §§push(0);
         if(_loc17_ || Boolean(_loc3_))
         {
            §§push(Number(§§pop()));
         }
         var _loc5_:* = §§pop();
         §§push(0);
         if(!_loc18_)
         {
            §§push(Number(§§pop()));
         }
         var _loc6_:* = §§pop();
         while(true)
         {
            if(_loc17_ || Boolean(b2PolygonShape))
            {
               §§push(1);
               if(!(_loc17_ || Boolean(param2)))
               {
                  break;
               }
               §§push(§§pop() / 3);
               if(_loc17_)
               {
                  §§push(Number(§§pop()));
               }
               _loc7_ = §§pop();
            }
            §§push(0);
            break;
         }
         var _loc8_:* = §§pop();
         loop0:
         while(_loc8_ < param2)
         {
            _loc9_ = param1[_loc8_];
            while(true)
            {
               if(_loc17_ || Boolean(b2PolygonShape))
               {
                  if(_loc8_ + 1 >= param2)
                  {
                     §§push(param1);
                     break;
                  }
               }
               §§push(param1);
               if(!(_loc17_ || Boolean(param2)))
               {
                  break;
               }
               _loc10_ = §§pop()[int(_loc8_ + 1)];
               loop3:
               while(true)
               {
                  loop4:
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
                              §§push(_loc9_.x);
                              if(_loc17_)
                              {
                                 §§push(_loc5_);
                                 if(_loc18_ && Boolean(_loc3_))
                                 {
                                    break loop4;
                                 }
                                 §§push(§§pop() - §§pop());
                                 if(!_loc17_)
                                 {
                                    break loop3;
                                 }
                                 _loc11_ = §§pop();
                                 loop13:
                                 while(true)
                                 {
                                    while(true)
                                    {
                                       §§push(_loc9_.y);
                                       if(_loc17_)
                                       {
                                          §§push(_loc6_);
                                          if(_loc18_ && Boolean(param1))
                                          {
                                             break;
                                          }
                                          §§push(§§pop() - §§pop());
                                          if(_loc18_ && Boolean(param1))
                                          {
                                             break loop13;
                                          }
                                       }
                                       _loc12_ = §§pop();
                                       if(!_loc18_)
                                       {
                                          §§push(_loc10_.x);
                                          §§push(_loc5_);
                                          break;
                                       }
                                       continue loop0;
                                    }
                                    §§push(§§pop() - §§pop());
                                    if(!_loc18_)
                                    {
                                       §§push(Number(§§pop()));
                                       if(_loc17_ || Boolean(param2))
                                       {
                                          _loc13_ = §§pop();
                                          §§push(_loc10_.y - _loc6_);
                                          if(!(_loc17_ || Boolean(b2PolygonShape)))
                                          {
                                             break loop12;
                                          }
                                       }
                                       _loc14_ = §§pop();
                                       if(!_loc17_)
                                       {
                                          break loop11;
                                       }
                                       §§push(_loc11_);
                                    }
                                    §§push(_loc14_);
                                    if(_loc17_)
                                    {
                                       §§push(§§pop() * §§pop());
                                       break;
                                    }
                                    break loop10;
                                 }
                              }
                              break loop13;
                           }
                           §§goto(addr01ab);
                        }
                        §§push(_loc4_);
                        if(!_loc18_)
                        {
                           §§push(_loc16_);
                           break loop4;
                        }
                        §§goto(addr01c9);
                     }
                     §§push(§§pop() - §§pop() * _loc13_);
                     if(_loc17_)
                     {
                        _loc15_ = §§pop();
                        addr01ab:
                        §§push(0.5);
                        §§push(_loc15_);
                        if(_loc17_)
                        {
                           §§push(§§pop() * §§pop());
                           if(_loc17_)
                           {
                              _loc16_ = §§pop();
                              break loop11;
                           }
                           break loop3;
                        }
                        break;
                     }
                     break loop3;
                  }
                  §§push(§§pop() + §§pop());
                  break;
               }
               addr01c9:
               _loc4_ = Number(§§pop());
               §§push(_loc3_);
               §§push(_loc3_.x);
               if(_loc17_)
               {
                  loop5:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(_loc16_);
                        if(_loc17_)
                        {
                           §§push(_loc7_);
                           if(_loc18_ && Boolean(param1))
                           {
                              break;
                           }
                           §§push(§§pop() * §§pop());
                           if(_loc18_)
                           {
                              break loop5;
                           }
                        }
                        §§push(_loc5_);
                        if(_loc17_)
                        {
                           §§push(_loc9_.x);
                           if(_loc17_ || Boolean(param1))
                           {
                              §§push(§§pop() + §§pop());
                              if(_loc18_)
                              {
                                 break;
                              }
                              §§push(_loc10_.x);
                           }
                           §§push(§§pop() + §§pop());
                        }
                        break;
                     }
                     §§push(§§pop() * §§pop());
                     break;
                  }
               }
               §§pop().x = §§pop();
               if(!(_loc18_ && Boolean(_loc3_)))
               {
                  §§push(_loc3_);
                  §§push(_loc3_.y);
                  if(_loc17_)
                  {
                     §§push(_loc16_);
                     if(!_loc18_)
                     {
                        while(true)
                        {
                           §§push(_loc7_);
                           if(_loc17_ || Boolean(b2PolygonShape))
                           {
                              §§push(§§pop() * §§pop());
                              if(_loc18_)
                              {
                                 break;
                              }
                              loop8:
                              while(true)
                              {
                                 while(true)
                                 {
                                    §§push(_loc6_);
                                    if(_loc17_ || Boolean(param1))
                                    {
                                       §§push(_loc9_.y);
                                       if(_loc18_)
                                       {
                                          break;
                                       }
                                       §§push(§§pop() + §§pop());
                                       if(!(_loc17_ || Boolean(param1)))
                                       {
                                          break loop8;
                                       }
                                    }
                                    §§push(_loc10_.y);
                                    break;
                                 }
                                 §§push(§§pop() + §§pop());
                                 break;
                              }
                           }
                           break loop8;
                        }
                     }
                     §§push(§§pop() + §§pop());
                  }
                  §§pop().y = §§pop();
               }
               _loc8_++;
               continue loop0;
            }
            §§push(§§pop()[0]);
            continue loop11;
         }
         while(true)
         {
            if(!(_loc18_ && Boolean(b2PolygonShape)))
            {
               §§push(_loc3_);
               §§push(_loc3_.x);
               if(_loc17_)
               {
                  §§push(§§pop() * (1 / _loc4_));
               }
               §§pop().x = §§pop();
               if(_loc18_)
               {
                  break;
               }
            }
            §§push(_loc3_);
            §§push(_loc3_.y);
            if(!(_loc18_ && Boolean(b2PolygonShape)))
            {
               §§push(§§pop() * (1 / _loc4_));
            }
            §§pop().y = §§pop();
            break;
         }
         return _loc3_;
      }
      
      public static function ComputeOBB(param1:b2OBB, param2:Array, param3:int) : void
      {
         var _temp_1:* = true;
         var _loc26_:Boolean = false;
         var _loc27_:Boolean = _temp_1;
         var _loc4_:* = 0;
         var _loc7_:b2Vec2 = null;
         var _loc8_:* = NaN;
         var _loc9_:* = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:* = NaN;
         var _loc13_:* = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:* = NaN;
         var _loc16_:* = NaN;
         var _loc17_:* = 0;
         var _loc18_:* = NaN;
         var _loc19_:Number = NaN;
         var _loc20_:Number = NaN;
         var _loc21_:* = NaN;
         var _loc22_:Number = NaN;
         var _loc23_:* = NaN;
         var _loc24_:Number = NaN;
         var _loc25_:b2Mat22 = null;
         var _loc5_:Array = new Array(b2Settings.b2_maxPolygonVertices + 1);
         if(!(_loc26_ && Boolean(b2PolygonShape)))
         {
            _loc4_ = 0;
         }
         do
         {
            if(_loc4_ >= param3)
            {
               if(_loc27_)
               {
                  break;
               }
               var _loc6_:Number = Number.MAX_VALUE;
               loop3:
               while(true)
               {
                  loop4:
                  while(true)
                  {
                     if(_loc27_)
                     {
                        §§push(1);
                        if(!(_loc27_ || Boolean(b2PolygonShape)))
                        {
                           break;
                        }
                        _loc4_ = §§pop();
                        if(_loc26_)
                        {
                           break loop3;
                        }
                     }
                     addr00e5:
                     while(true)
                     {
                        §§push(_loc4_);
                        break loop4;
                     }
                     §§goto(addr00e5);
                     addr061f:
                  }
                  if(§§pop() > param3)
                  {
                     break;
                  }
                  _loc7_ = _loc5_[int(_loc4_ - 1)];
                  §§push(_loc5_[_loc4_].x - _loc7_.x);
                  if(_loc27_)
                  {
                     _loc8_ = §§pop();
                     _loc9_ = _loc5_[_loc4_].y - _loc7_.y;
                     if(!(_loc26_ && Boolean(param1)))
                     {
                        _loc10_ = Math.sqrt(_loc8_ * _loc8_ + _loc9_ * _loc9_);
                        §§push(_loc8_);
                        if(_loc27_)
                        {
                           _loc8_ = §§pop() / _loc10_;
                           if(_loc27_)
                           {
                              §§push(_loc9_);
                              if(!(_loc26_ && Boolean(b2PolygonShape)))
                              {
                                 §§push(§§pop() / _loc10_);
                                 if(_loc27_)
                                 {
                                    var _temp_7:* = Number(§§pop());
                                    §§push(_temp_7);
                                    §§push(_temp_7);
                                    if(_loc27_ || Boolean(param3))
                                    {
                                       _loc9_ = §§pop();
                                       if(_loc27_ || Boolean(param3))
                                       {
                                          _loc11_ = -§§pop();
                                          §§push(_loc8_);
                                          if(!(_loc26_ && Boolean(param1)))
                                          {
                                             §§push(Number(§§pop()));
                                             if(_loc27_ || Boolean(param1))
                                             {
                                                _loc12_ = §§pop();
                                                if(!(_loc26_ && Boolean(param3)))
                                                {
                                                   _loc13_ = Number.MAX_VALUE;
                                                   if(!_loc26_)
                                                   {
                                                      _loc14_ = Number.MAX_VALUE;
                                                      §§push(-Number.MAX_VALUE);
                                                      if(_loc27_ || Boolean(param3))
                                                      {
                                                         addr01f2:
                                                         _loc15_ = §§pop();
                                                         _loc16_ = -Number.MAX_VALUE;
                                                         if(!(_loc26_ && Boolean(param1)))
                                                         {
                                                            §§push(0);
                                                            if(!_loc26_)
                                                            {
                                                               _loc17_ = §§pop();
                                                               while(true)
                                                               {
                                                                  _loc17_++;
                                                               }
                                                               break;
                                                               addr0383:
                                                            }
                                                            if(§§pop() >= param3)
                                                            {
                                                               if(!_loc26_)
                                                               {
                                                                  addr03a5:
                                                                  §§push(_loc15_);
                                                                  §§push(_loc13_);
                                                                  if(!(_loc26_ && Boolean(b2PolygonShape)))
                                                                  {
                                                                     addr03a3:
                                                                     addr03a2:
                                                                     §§push(§§pop() - §§pop());
                                                                     §§push(_loc16_);
                                                                  }
                                                                  §§push(_loc14_);
                                                                  if(_loc27_)
                                                                  {
                                                                     addr03af:
                                                                     var _temp_16:* = §§pop() * (§§pop() - §§pop());
                                                                     §§push(_temp_16);
                                                                     §§push(_temp_16);
                                                                     if(!_loc26_)
                                                                     {
                                                                        addr03b7:
                                                                        _loc18_ = §§pop();
                                                                        addr03b9:
                                                                        §§push(0.95);
                                                                        if(!_loc26_)
                                                                        {
                                                                           addr03c1:
                                                                           §§push(_loc6_);
                                                                           if(!_loc26_)
                                                                           {
                                                                              addr03ca:
                                                                              addr03c9:
                                                                              if(§§pop() < §§pop() * §§pop())
                                                                              {
                                                                                 addr03d0:
                                                                                 _loc6_ = _loc18_;
                                                                                 addr03ce:
                                                                                 if(_loc27_)
                                                                                 {
                                                                                    §§push(param1.R);
                                                                                    if(!(_loc26_ && Boolean(param2)))
                                                                                    {
                                                                                       §§push(§§pop().col1);
                                                                                       if(!(_loc26_ && Boolean(param2)))
                                                                                       {
                                                                                          §§push(_loc8_);
                                                                                          if(_loc27_)
                                                                                          {
                                                                                             §§pop().x = §§pop();
                                                                                             addr0404:
                                                                                             §§push(param1.R);
                                                                                             if(_loc27_)
                                                                                             {
                                                                                                addr0411:
                                                                                                §§pop().col1.y = _loc9_;
                                                                                                addr0413:
                                                                                                §§push(param1.R);
                                                                                                if(!_loc26_)
                                                                                                {
                                                                                                   §§push(§§pop().col2);
                                                                                                   if(_loc27_)
                                                                                                   {
                                                                                                      §§push(_loc11_);
                                                                                                      if(_loc27_)
                                                                                                      {
                                                                                                         §§pop().x = §§pop();
                                                                                                         addr042e:
                                                                                                         §§push(param1.R);
                                                                                                         if(!_loc26_)
                                                                                                         {
                                                                                                            addr043b:
                                                                                                            §§pop().col2.y = _loc12_;
                                                                                                            addr043d:
                                                                                                            §§push(0.5);
                                                                                                            if(_loc27_ || Boolean(param3))
                                                                                                            {
                                                                                                               §§push(_loc13_);
                                                                                                               if(!_loc26_)
                                                                                                               {
                                                                                                                  addr0494:
                                                                                                                  addr048c:
                                                                                                                  addr048e:
                                                                                                                  addr048f:
                                                                                                                  §§push(_loc15_);
                                                                                                                  if(!(_loc26_ && Boolean(b2PolygonShape)))
                                                                                                                  {
                                                                                                                     addr048a:
                                                                                                                     addr0465:
                                                                                                                     §§push(§§pop() + §§pop());
                                                                                                                     if(!(_loc26_ && Boolean(b2PolygonShape)))
                                                                                                                     {
                                                                                                                        addr0484:
                                                                                                                        addr0474:
                                                                                                                        addr0488:
                                                                                                                        §§push(§§pop() * §§pop());
                                                                                                                        if(!(_loc26_ && Boolean(param1)))
                                                                                                                        {
                                                                                                                           §§push(Number(§§pop()));
                                                                                                                        }
                                                                                                                        _loc23_ = §§pop();
                                                                                                                        §§push(0.5);
                                                                                                                        §§push(_loc14_);
                                                                                                                     }
                                                                                                                     §§push(_loc16_);
                                                                                                                  }
                                                                                                                  _loc24_ = §§pop() * (§§pop() + §§pop());
                                                                                                                  _loc25_ = param1.R;
                                                                                                                  if(_loc27_ || Boolean(param3))
                                                                                                                  {
                                                                                                                     §§push(param1.center);
                                                                                                                     if(!_loc26_)
                                                                                                                     {
                                                                                                                        §§push(_loc7_.x);
                                                                                                                        if(!(_loc26_ && Boolean(param3)))
                                                                                                                        {
                                                                                                                           §§push(_loc25_.col1);
                                                                                                                           if(!(_loc26_ && Boolean(b2PolygonShape)))
                                                                                                                           {
                                                                                                                              §§push(§§pop().x);
                                                                                                                              if(!_loc26_)
                                                                                                                              {
                                                                                                                                 §§push(_loc23_);
                                                                                                                                 if(_loc27_ || Boolean(param1))
                                                                                                                                 {
                                                                                                                                    §§push(§§pop() * §§pop());
                                                                                                                                    if(_loc27_)
                                                                                                                                    {
                                                                                                                                       §§push(_loc25_.col2);
                                                                                                                                       if(_loc27_ || Boolean(param3))
                                                                                                                                       {
                                                                                                                                          §§push(§§pop().x);
                                                                                                                                          if(!(_loc26_ && Boolean(param1)))
                                                                                                                                          {
                                                                                                                                             §§push(_loc24_);
                                                                                                                                             if(!_loc26_)
                                                                                                                                             {
                                                                                                                                                §§push(§§pop() * §§pop());
                                                                                                                                                if(!(_loc26_ && Boolean(param1)))
                                                                                                                                                {
                                                                                                                                                   §§push(§§pop() + §§pop());
                                                                                                                                                   if(!(_loc26_ && Boolean(param1)))
                                                                                                                                                   {
                                                                                                                                                      addr053b:
                                                                                                                                                      §§push(§§pop() + §§pop());
                                                                                                                                                      if(!(_loc26_ && Boolean(param3)))
                                                                                                                                                      {
                                                                                                                                                         addr054a:
                                                                                                                                                         §§pop().x = §§pop();
                                                                                                                                                         if(!_loc26_)
                                                                                                                                                         {
                                                                                                                                                            addr0556:
                                                                                                                                                            §§push(param1.center);
                                                                                                                                                            §§push(_loc7_.y);
                                                                                                                                                            if(_loc27_ || Boolean(param2))
                                                                                                                                                            {
                                                                                                                                                               addr056c:
                                                                                                                                                               §§push(_loc25_.col1.y);
                                                                                                                                                               if(_loc27_ || Boolean(b2PolygonShape))
                                                                                                                                                               {
                                                                                                                                                                  §§push(_loc23_);
                                                                                                                                                                  if(!_loc26_)
                                                                                                                                                                  {
                                                                                                                                                                     addr059c:
                                                                                                                                                                     addr0584:
                                                                                                                                                                     §§push(§§pop() * §§pop());
                                                                                                                                                                     if(!_loc26_)
                                                                                                                                                                     {
                                                                                                                                                                        addr059a:
                                                                                                                                                                        addr058b:
                                                                                                                                                                        addr058f:
                                                                                                                                                                        §§push(_loc25_.col2.y);
                                                                                                                                                                        if(!_loc26_)
                                                                                                                                                                        {
                                                                                                                                                                           addr0599:
                                                                                                                                                                           §§push(§§pop() * _loc24_);
                                                                                                                                                                        }
                                                                                                                                                                        §§push(§§pop() + §§pop());
                                                                                                                                                                     }
                                                                                                                                                                     §§pop().y = §§pop() + §§pop();
                                                                                                                                                                     if(_loc27_)
                                                                                                                                                                     {
                                                                                                                                                                        addr05a4:
                                                                                                                                                                        §§push(param1.extents);
                                                                                                                                                                        if(_loc27_)
                                                                                                                                                                        {
                                                                                                                                                                           §§push(0.5);
                                                                                                                                                                           if(_loc27_ || Boolean(param2))
                                                                                                                                                                           {
                                                                                                                                                                              §§push(_loc15_);
                                                                                                                                                                              if(_loc27_)
                                                                                                                                                                              {
                                                                                                                                                                                 §§push(_loc13_);
                                                                                                                                                                                 if(!(_loc26_ && Boolean(param3)))
                                                                                                                                                                                 {
                                                                                                                                                                                    §§push(§§pop() - §§pop());
                                                                                                                                                                                    if(!_loc26_)
                                                                                                                                                                                    {
                                                                                                                                                                                       §§push(§§pop() * §§pop());
                                                                                                                                                                                       if(!_loc26_)
                                                                                                                                                                                       {
                                                                                                                                                                                          addr05e4:
                                                                                                                                                                                          §§pop().x = §§pop();
                                                                                                                                                                                          if(!(_loc26_ && Boolean(b2PolygonShape)))
                                                                                                                                                                                          {
                                                                                                                                                                                             addr061b:
                                                                                                                                                                                             addr05f8:
                                                                                                                                                                                             addr05f4:
                                                                                                                                                                                             §§push(param1.extents);
                                                                                                                                                                                             §§push(0.5);
                                                                                                                                                                                             if(_loc27_)
                                                                                                                                                                                             {
                                                                                                                                                                                                addr061a:
                                                                                                                                                                                                §§push(_loc16_);
                                                                                                                                                                                                if(_loc27_)
                                                                                                                                                                                                {
                                                                                                                                                                                                   addr0619:
                                                                                                                                                                                                   §§push(§§pop() - _loc14_);
                                                                                                                                                                                                }
                                                                                                                                                                                                §§push(§§pop() * §§pop());
                                                                                                                                                                                             }
                                                                                                                                                                                             §§pop().y = §§pop();
                                                                                                                                                                                          }
                                                                                                                                                                                          addr061d:
                                                                                                                                                                                          _loc4_++;
                                                                                                                                                                                          §§goto(addr061f);
                                                                                                                                                                                       }
                                                                                                                                                                                       §§goto(addr061b);
                                                                                                                                                                                    }
                                                                                                                                                                                    §§goto(addr061a);
                                                                                                                                                                                 }
                                                                                                                                                                                 §§goto(addr0619);
                                                                                                                                                                              }
                                                                                                                                                                              §§goto(addr061a);
                                                                                                                                                                           }
                                                                                                                                                                           §§goto(addr05e4);
                                                                                                                                                                        }
                                                                                                                                                                        §§goto(addr05f8);
                                                                                                                                                                     }
                                                                                                                                                                     §§goto(addr05f4);
                                                                                                                                                                  }
                                                                                                                                                                  §§goto(addr059a);
                                                                                                                                                               }
                                                                                                                                                               §§goto(addr058b);
                                                                                                                                                            }
                                                                                                                                                            §§goto(addr059c);
                                                                                                                                                         }
                                                                                                                                                         §§goto(addr05a4);
                                                                                                                                                      }
                                                                                                                                                      §§goto(addr059c);
                                                                                                                                                   }
                                                                                                                                                   §§goto(addr058b);
                                                                                                                                                }
                                                                                                                                                §§goto(addr059a);
                                                                                                                                             }
                                                                                                                                             §§goto(addr0599);
                                                                                                                                          }
                                                                                                                                          §§goto(addr0584);
                                                                                                                                       }
                                                                                                                                       §§goto(addr058f);
                                                                                                                                    }
                                                                                                                                    §§goto(addr053b);
                                                                                                                                 }
                                                                                                                                 §§goto(addr0584);
                                                                                                                              }
                                                                                                                              §§goto(addr058b);
                                                                                                                           }
                                                                                                                           §§goto(addr056c);
                                                                                                                        }
                                                                                                                        §§goto(addr054a);
                                                                                                                     }
                                                                                                                     §§goto(addr0556);
                                                                                                                  }
                                                                                                                  §§goto(addr061d);
                                                                                                               }
                                                                                                               §§goto(addr048a);
                                                                                                            }
                                                                                                            §§goto(addr0484);
                                                                                                            addr0439:
                                                                                                            addr0437:
                                                                                                         }
                                                                                                         §§goto(addr0494);
                                                                                                      }
                                                                                                      §§goto(addr043b);
                                                                                                   }
                                                                                                   §§goto(addr0439);
                                                                                                }
                                                                                                §§goto(addr0494);
                                                                                                addr040f:
                                                                                             }
                                                                                             §§goto(addr0437);
                                                                                          }
                                                                                          §§goto(addr0411);
                                                                                       }
                                                                                       §§goto(addr040f);
                                                                                    }
                                                                                    §§goto(addr0494);
                                                                                 }
                                                                                 §§goto(addr061f);
                                                                              }
                                                                              §§goto(addr061d);
                                                                           }
                                                                           §§goto(addr048c);
                                                                        }
                                                                     }
                                                                     §§goto(addr03ca);
                                                                  }
                                                                  §§goto(addr0465);
                                                               }
                                                               §§goto(addr0413);
                                                            }
                                                            addr0229:
                                                            _loc19_ = _loc5_[_loc17_].x - _loc7_.x;
                                                            §§push(_loc5_[_loc17_].y - _loc7_.y);
                                                            if(_loc27_)
                                                            {
                                                               addr0241:
                                                               _loc20_ = §§pop();
                                                               §§push(_loc8_);
                                                               if(!(_loc26_ && Boolean(param3)))
                                                               {
                                                                  addr0254:
                                                                  §§push(_loc19_);
                                                                  if(!_loc26_)
                                                                  {
                                                                     §§push(§§pop() * §§pop());
                                                                     §§push(_loc9_);
                                                                     §§push(_loc20_);
                                                                     if(_loc27_ || Boolean(param3))
                                                                     {
                                                                        §§push(§§pop() * §§pop());
                                                                        if(_loc27_ || Boolean(b2PolygonShape))
                                                                        {
                                                                           §§push(§§pop() + §§pop());
                                                                           if(!_loc26_)
                                                                           {
                                                                              §§push(Number(§§pop()));
                                                                              if(_loc27_ || Boolean(b2PolygonShape))
                                                                              {
                                                                                 _loc21_ = §§pop();
                                                                                 §§push(_loc11_);
                                                                                 if(_loc27_)
                                                                                 {
                                                                                    §§push(§§pop() * _loc19_);
                                                                                    §§push(_loc12_);
                                                                                    if(_loc27_)
                                                                                    {
                                                                                       §§push(_loc20_);
                                                                                       if(_loc27_ || Boolean(param1))
                                                                                       {
                                                                                          addr02b9:
                                                                                          §§push(§§pop() + §§pop() * §§pop());
                                                                                          if(_loc27_)
                                                                                          {
                                                                                             _loc22_ = §§pop();
                                                                                             if(_loc21_ < _loc13_)
                                                                                             {
                                                                                                if(!_loc26_)
                                                                                                {
                                                                                                   addr02d4:
                                                                                                   §§push(Number(_loc21_));
                                                                                                   if(_loc27_ || Boolean(b2PolygonShape))
                                                                                                   {
                                                                                                      addr02e3:
                                                                                                      _loc13_ = §§pop();
                                                                                                      if(_loc27_ || Boolean(b2PolygonShape))
                                                                                                      {
                                                                                                         addr02f3:
                                                                                                         §§push(_loc22_);
                                                                                                         if(!(_loc26_ && Boolean(param2)))
                                                                                                         {
                                                                                                            if(§§pop() < _loc14_)
                                                                                                            {
                                                                                                               addr0316:
                                                                                                               _loc14_ = _loc22_;
                                                                                                               if(!(_loc26_ && Boolean(param3)))
                                                                                                               {
                                                                                                                  addr0329:
                                                                                                                  addr032b:
                                                                                                                  §§push(_loc21_);
                                                                                                                  §§push(_loc15_);
                                                                                                                  if(!(_loc26_ && Boolean(b2PolygonShape)))
                                                                                                                  {
                                                                                                                     addr033b:
                                                                                                                     if(§§pop() > §§pop())
                                                                                                                     {
                                                                                                                        §§push(_loc21_);
                                                                                                                        if(!(_loc26_ && Boolean(param3)))
                                                                                                                        {
                                                                                                                           addr034f:
                                                                                                                           §§push(Number(§§pop()));
                                                                                                                        }
                                                                                                                        _loc15_ = §§pop();
                                                                                                                     }
                                                                                                                     addr0352:
                                                                                                                     §§push(_loc22_);
                                                                                                                     if(_loc27_)
                                                                                                                     {
                                                                                                                        §§push(_loc16_);
                                                                                                                        if(_loc27_ || Boolean(param3))
                                                                                                                        {
                                                                                                                           if(§§pop() > §§pop())
                                                                                                                           {
                                                                                                                              §§push(_loc22_);
                                                                                                                              if(!(_loc26_ && Boolean(b2PolygonShape)))
                                                                                                                              {
                                                                                                                                 _loc16_ = §§pop();
                                                                                                                                 addr0381:
                                                                                                                                 _loc17_++;
                                                                                                                                 §§goto(addr0383);
                                                                                                                              }
                                                                                                                              §§goto(addr03a3);
                                                                                                                           }
                                                                                                                           §§goto(addr0381);
                                                                                                                        }
                                                                                                                        §§goto(addr0474);
                                                                                                                     }
                                                                                                                     §§goto(addr048e);
                                                                                                                  }
                                                                                                                  §§goto(addr03b7);
                                                                                                               }
                                                                                                               §§goto(addr0404);
                                                                                                            }
                                                                                                            §§goto(addr0329);
                                                                                                         }
                                                                                                         §§goto(addr032b);
                                                                                                      }
                                                                                                      §§goto(addr0316);
                                                                                                   }
                                                                                                   §§goto(addr048f);
                                                                                                }
                                                                                                §§goto(addr03ce);
                                                                                             }
                                                                                             §§goto(addr02f3);
                                                                                          }
                                                                                          §§goto(addr034f);
                                                                                       }
                                                                                       §§goto(addr03c9);
                                                                                    }
                                                                                    §§goto(addr03a5);
                                                                                 }
                                                                                 §§goto(addr03af);
                                                                              }
                                                                              §§goto(addr034f);
                                                                           }
                                                                           §§goto(addr032b);
                                                                        }
                                                                        §§goto(addr03c1);
                                                                     }
                                                                     §§goto(addr02b9);
                                                                  }
                                                                  §§goto(addr033b);
                                                               }
                                                               §§goto(addr0488);
                                                            }
                                                            §§goto(addr03b9);
                                                         }
                                                         §§goto(addr0352);
                                                      }
                                                      §§goto(addr02d4);
                                                   }
                                                   §§goto(addr042e);
                                                }
                                                §§goto(addr0352);
                                             }
                                             §§goto(addr02e3);
                                          }
                                          §§goto(addr01f2);
                                       }
                                       §§goto(addr0229);
                                    }
                                    §§goto(addr03a2);
                                 }
                                 §§goto(addr0254);
                              }
                              §§goto(addr0241);
                           }
                           §§goto(addr043d);
                        }
                        §§goto(addr02e3);
                     }
                     §§goto(addr0381);
                  }
                  §§goto(addr03d0);
               }
               return;
            }
            _loc5_[_loc4_] = param2[_loc4_];
            if(!_loc27_)
            {
               break;
            }
            _loc4_++;
         }
         while(_loc27_ || Boolean(param2));
         _loc5_[param3] = _loc5_[0];
         continue loop3;
      }
      
      override public function TestPoint(param1:b2XForm, param2:b2Vec2) : Boolean
      {
         var _temp_1:* = true;
         var _loc11_:Boolean = false;
         var _loc12_:Boolean = _temp_1;
         var _loc3_:b2Vec2 = null;
         var _loc10_:* = NaN;
         var _loc4_:b2Mat22 = param1.R;
         while(true)
         {
            §§push(param2.x);
            if(_loc12_ || Boolean(param1))
            {
               §§push(§§pop() - param1.position.x);
               if(_loc11_ && Boolean(param1))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc5_:* = §§pop();
         §§push(param2.y);
         if(!_loc11_)
         {
            §§push(§§pop() - param1.position.y);
            if(_loc12_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc6_:* = §§pop();
         loop2:
         while(true)
         {
            while(true)
            {
               §§push(_loc5_);
               if(!(_loc11_ && Boolean(param1)))
               {
                  §§push(_loc4_.col1.x);
                  if(_loc11_)
                  {
                     break;
                  }
                  §§push(§§pop() * §§pop());
                  if(!(_loc12_ || Boolean(_loc3_)))
                  {
                     break loop2;
                  }
               }
               §§push(_loc6_);
               if(_loc12_ || Boolean(this))
               {
                  break;
               }
               addr00a5:
               §§push(§§pop() + §§pop());
               if(_loc12_ || Boolean(param1))
               {
                  break loop2;
               }
               §§goto(addr00b5);
            }
            §§goto(addr00a5);
         }
         addr00b5:
         var _loc7_:Number = §§pop();
         loop4:
         while(true)
         {
            while(true)
            {
               §§push(_loc5_);
               if(!(_loc11_ && Boolean(_loc3_)))
               {
                  §§push(_loc4_.col2.x);
                  if(!_loc12_)
                  {
                     break;
                  }
                  §§push(§§pop() * §§pop());
                  if(!(_loc12_ || Boolean(param2)))
                  {
                     break loop4;
                  }
               }
               §§push(_loc6_);
               if(!(_loc11_ && Boolean(this)))
               {
                  §§push(§§pop() * _loc4_.col2.y);
               }
               break;
            }
            §§push(§§pop() + §§pop());
            if(!_loc11_)
            {
               §§push(Number(§§pop()));
            }
            break;
         }
         var _loc8_:* = §§pop();
         var _loc9_:int = 0;
         while(true)
         {
            if(_loc9_ >= this.m_vertexCount)
            {
               return true;
            }
            _loc3_ = this.m_vertices[_loc9_];
            loop6:
            while(true)
            {
               loop7:
               while(true)
               {
                  loop11:
                  while(true)
                  {
                     while(true)
                     {
                        if(!_loc11_)
                        {
                           §§push(_loc7_);
                           if(!_loc12_)
                           {
                              break loop7;
                           }
                           §§push(_loc3_.x);
                           if(!(_loc12_ || Boolean(_loc3_)))
                           {
                              break;
                           }
                           §§push(§§pop() - §§pop());
                           if(!(_loc12_ || Boolean(param1)))
                           {
                              break loop11;
                           }
                           §§push(Number(§§pop()));
                           if(_loc11_ && Boolean(_loc3_))
                           {
                              break loop7;
                           }
                           _loc5_ = §§pop();
                           if(_loc11_)
                           {
                              break loop6;
                           }
                        }
                        §§push(_loc8_);
                        if(_loc12_)
                        {
                           §§push(_loc3_.y);
                           break;
                        }
                        break loop11;
                     }
                     §§push(§§pop() - §§pop());
                     if(!(_loc11_ && Boolean(_loc3_)))
                     {
                        break loop7;
                     }
                     break;
                  }
                  _loc6_ = §§pop();
                  break loop6;
               }
               §§push(Number(§§pop()));
               break loop11;
            }
            _loc3_ = this.m_normals[_loc9_];
            if(!(_loc12_ || Boolean(param2)))
            {
               break;
            }
            loop8:
            while(true)
            {
               §§push(_loc3_.x);
               if(_loc12_)
               {
                  §§push(_loc5_);
                  if(!(_loc12_ || Boolean(param2)))
                  {
                     break;
                  }
                  loop9:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(§§pop() * §§pop());
                        if(_loc12_ || Boolean(param1))
                        {
                           §§push(_loc3_.y);
                           if(!(_loc11_ && Boolean(param2)))
                           {
                              §§push(§§pop() * _loc6_);
                              if(!_loc12_)
                              {
                                 break;
                              }
                           }
                           §§push(§§pop() + §§pop());
                           if(!_loc12_)
                           {
                              break loop9;
                           }
                           §§push(Number(§§pop()));
                           if(_loc11_ && Boolean(param1))
                           {
                              break loop9;
                           }
                        }
                        var _temp_11:* = §§pop();
                        §§push(_temp_11);
                        §§push(_temp_11);
                        if(!_loc11_)
                        {
                           break;
                        }
                        break loop8;
                     }
                     _loc10_ = §§pop();
                     break;
                  }
               }
               break loop9;
            }
            if(§§pop() > §§pop())
            {
               if(!(_loc11_ && Boolean(param2)))
               {
                  break;
               }
            }
            _loc9_++;
         }
         return false;
      }
      
      override public function TestSegment(param1:b2XForm, param2:Array, param3:b2Vec2, param4:b2Segment, param5:Number) : Boolean
      {
         §§push(false);
         var _loc22_:Boolean = true;
         var _loc23_:* = §§pop();
         var _loc8_:* = NaN;
         var _loc9_:* = NaN;
         var _loc10_:b2Mat22 = null;
         var _loc11_:b2Vec2 = null;
         var _loc20_:Number = NaN;
         var _loc21_:Number = NaN;
         §§push(0);
         if(_loc22_)
         {
            §§push(Number(§§pop()));
         }
         var _loc6_:* = §§pop();
         §§push(param5);
         if(_loc22_ || Boolean(this))
         {
            §§push(Number(§§pop()));
         }
         var _loc7_:* = §§pop();
         if(_loc22_)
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
                        while(true)
                        {
                           §§push(param4.p1);
                           if(!(_loc23_ && Boolean(this)))
                           {
                              §§push(§§pop().x);
                              if(_loc23_)
                              {
                                 break;
                              }
                              §§push(param1.position);
                              if(!_loc22_)
                              {
                                 break loop4;
                              }
                              §§push(§§pop().x);
                              if(_loc23_)
                              {
                                 break loop3;
                              }
                              §§push(§§pop() - §§pop());
                              if(_loc23_)
                              {
                                 break loop2;
                              }
                              §§push(Number(§§pop()));
                              if(!_loc22_)
                              {
                                 break loop2;
                              }
                              _loc8_ = §§pop();
                              if(!_loc22_)
                              {
                                 break loop1;
                              }
                              §§push(param4.p1);
                           }
                           §§push(§§pop().y);
                           if(!_loc23_)
                           {
                              break loop2;
                           }
                           §§goto(addr00ab);
                        }
                        §§goto(addr00aa);
                     }
                     §§goto(addr00a1);
                  }
                  addr00ab:
                  §§push(§§pop() - §§pop());
                  if(!_loc23_)
                  {
                     addr00aa:
                     §§push(Number(§§pop()));
                  }
                  _loc9_ = §§pop();
                  break loop1;
               }
               addr00a1:
               §§push(param1.position.y);
               break loop3;
            }
         }
         break loop1;
      }
      
      override public function ComputeAABB(param1:b2AABB, param2:b2XForm) : void
      {
         §§push(false);
         var _loc11_:Boolean = true;
         var _loc12_:* = §§pop();
         var _loc3_:b2Mat22 = null;
         var _loc4_:b2Vec2 = null;
         var _loc5_:b2Mat22 = s_computeMat;
         _loc3_ = param2.R;
         _loc4_ = this.m_obb.R.col1;
         loop0:
         while(true)
         {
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
                                 if(_loc11_)
                                 {
                                    §§push(_loc5_.col1);
                                    if(_loc12_ && Boolean(param1))
                                    {
                                       break;
                                    }
                                    §§push(_loc3_.col1);
                                    if(_loc12_ && Boolean(this))
                                    {
                                       break loop26;
                                    }
                                    §§push(§§pop().x);
                                    if(!(_loc11_ || Boolean(_loc3_)))
                                    {
                                       break loop25;
                                    }
                                    §§push(_loc4_.x);
                                    if(!(_loc11_ || Boolean(this)))
                                    {
                                       break loop22;
                                    }
                                    §§push(§§pop() * §§pop());
                                    if(_loc12_)
                                    {
                                       break loop25;
                                    }
                                    §§push(_loc3_.col2);
                                    if(_loc12_)
                                    {
                                       break loop24;
                                    }
                                    §§push(§§pop().x);
                                    if(_loc12_)
                                    {
                                       break loop22;
                                    }
                                    §§push(_loc4_.y);
                                    if(!(_loc11_ || Boolean(_loc3_)))
                                    {
                                       break loop23;
                                    }
                                    §§push(§§pop() * §§pop());
                                    if(!(_loc11_ || Boolean(this)))
                                    {
                                       break loop22;
                                    }
                                    §§push(§§pop() + §§pop());
                                    if(_loc12_ && Boolean(_loc3_))
                                    {
                                       break loop1;
                                    }
                                    §§pop().x = §§pop();
                                    if(!_loc11_)
                                    {
                                       break loop0;
                                    }
                                 }
                                 §§push(_loc5_.col1);
                                 break;
                              }
                              §§push(_loc3_.col1);
                              break;
                           }
                           §§push(§§pop().y);
                           if(!_loc11_)
                           {
                              break loop1;
                           }
                           §§push(_loc4_.x);
                           if(_loc11_)
                           {
                              §§push(§§pop() * §§pop());
                              if(_loc11_ || Boolean(this))
                              {
                                 break;
                              }
                              break loop1;
                           }
                           §§goto(addr0104);
                        }
                        §§push(_loc3_.col2);
                        break;
                     }
                     §§push(§§pop().y);
                     if(!_loc12_)
                     {
                        addr0104:
                        §§push(_loc4_.y);
                        break;
                     }
                     break loop22;
                  }
                  §§push(§§pop() * §§pop());
                  break;
               }
               §§push(§§pop() + §§pop());
               break;
            }
            §§pop().y = §§pop();
            break;
         }
         _loc4_ = this.m_obb.R.col2;
         loop2:
         while(true)
         {
            loop3:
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
                           loop19:
                           while(true)
                           {
                              loop20:
                              while(true)
                              {
                                 while(true)
                                 {
                                    if(_loc11_ || Boolean(param2))
                                    {
                                       §§push(_loc5_.col2);
                                       if(!(_loc11_ || Boolean(this)))
                                       {
                                          break;
                                       }
                                       §§push(_loc3_.col1);
                                       if(!_loc11_)
                                       {
                                          break loop20;
                                       }
                                       §§push(§§pop().x);
                                       if(_loc12_ && Boolean(param1))
                                       {
                                          break loop19;
                                       }
                                       §§push(_loc4_.x);
                                       if(_loc12_)
                                       {
                                          break loop15;
                                       }
                                       §§push(§§pop() * §§pop());
                                       if(_loc11_ || Boolean(param1))
                                       {
                                          §§push(_loc3_.col2);
                                          if(!(_loc11_ || Boolean(param2)))
                                          {
                                             break loop18;
                                          }
                                          §§push(§§pop().x);
                                          if(!_loc11_)
                                          {
                                             break loop17;
                                          }
                                          §§push(_loc4_.y);
                                          if(_loc12_ && Boolean(param1))
                                          {
                                             break loop16;
                                          }
                                          §§push(§§pop() * §§pop());
                                          if(_loc12_)
                                          {
                                             break loop15;
                                          }
                                          §§push(§§pop() + §§pop());
                                          if(!_loc11_)
                                          {
                                             break loop3;
                                          }
                                       }
                                       §§pop().x = §§pop();
                                       if(!_loc11_)
                                       {
                                          break loop2;
                                       }
                                    }
                                    §§push(_loc5_.col2);
                                    break;
                                 }
                                 §§push(_loc3_.col1);
                                 break;
                              }
                              §§push(§§pop().y);
                              if(_loc11_ || Boolean(param1))
                              {
                                 break;
                              }
                              §§goto(addr01db);
                           }
                           §§push(_loc4_.x);
                           if(_loc11_ || Boolean(_loc3_))
                           {
                              §§push(§§pop() * §§pop());
                              if(_loc11_)
                              {
                                 addr01db:
                                 §§push(_loc3_.col2);
                                 break;
                              }
                              break loop3;
                           }
                           break loop15;
                        }
                        §§push(§§pop().y);
                        if(!_loc12_)
                        {
                           break;
                        }
                        break loop15;
                     }
                     §§push(_loc4_.y);
                     break;
                  }
                  §§push(§§pop() * §§pop());
                  break;
               }
               §§push(§§pop() + §§pop());
               break;
            }
            §§pop().y = §§pop();
            if(_loc11_)
            {
               break;
            }
            §§goto(addr0204);
         }
         _loc5_.Abs();
         addr0204:
         var _loc6_:b2Mat22 = _loc5_;
         _loc4_ = this.m_obb.extents;
         loop4:
         while(true)
         {
            §§push(_loc6_.col1.x);
            if(_loc11_)
            {
               while(true)
               {
                  §§push(_loc4_.x);
                  if(_loc11_ || Boolean(param1))
                  {
                     §§push(§§pop() * §§pop());
                     if(_loc12_ && Boolean(this))
                     {
                        break;
                     }
                     §§push(_loc6_.col2.x);
                     if(_loc11_)
                     {
                        §§push(§§pop() * _loc4_.y);
                     }
                  }
                  §§push(§§pop() + §§pop());
                  if(_loc11_ || Boolean(param1))
                  {
                     break;
                  }
                  break loop4;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc7_:* = §§pop();
         loop6:
         while(true)
         {
            §§push(_loc6_.col1.y);
            if(_loc11_)
            {
               while(true)
               {
                  §§push(_loc4_.x);
                  if(!_loc12_)
                  {
                     §§push(§§pop() * §§pop());
                     if(_loc12_ && Boolean(_loc3_))
                     {
                        break;
                     }
                     §§push(_loc6_.col2.y);
                     if(!(_loc12_ && Boolean(param2)))
                     {
                        §§push(§§pop() * _loc4_.y);
                     }
                  }
                  §§push(§§pop() + §§pop());
                  if(_loc11_)
                  {
                     break;
                  }
                  break loop6;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc8_:* = §§pop();
         _loc3_ = param2.R;
         _loc4_ = this.m_obb.center;
         §§push(param2.position.x);
         if(_loc11_ || Boolean(param1))
         {
            §§push(_loc3_.col1.x);
            if(!(_loc12_ && Boolean(_loc3_)))
            {
               while(true)
               {
                  §§push(_loc4_.x);
                  if(!_loc12_)
                  {
                     §§push(§§pop() * §§pop());
                     if(_loc12_ && Boolean(this))
                     {
                        break;
                     }
                     §§push(_loc3_.col2.x);
                     if(!_loc12_)
                     {
                        §§push(§§pop() * _loc4_.y);
                     }
                  }
                  §§push(§§pop() + §§pop());
                  break;
               }
            }
            §§push(§§pop() + §§pop());
            if(_loc11_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc9_:* = §§pop();
         while(true)
         {
            §§push(param2.position.y);
            if(!_loc12_)
            {
               §§push(_loc3_.col1.y);
               if(!_loc12_)
               {
                  loop10:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(_loc4_.x);
                        if(!_loc12_)
                        {
                           §§push(§§pop() * §§pop());
                           if(!(_loc11_ || Boolean(_loc3_)))
                           {
                              break;
                           }
                           §§push(_loc3_.col2.y);
                           if(_loc12_ && Boolean(param2))
                           {
                              break loop10;
                           }
                        }
                        §§push(§§pop() * _loc4_.y);
                        break loop10;
                     }
                  }
                  §§push(§§pop() + §§pop());
                  break loop11;
               }
               §§push(§§pop() + §§pop());
               if(!(_loc11_ || Boolean(_loc3_)))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc10_:* = §§pop();
         loop12:
         while(true)
         {
            if(!_loc12_)
            {
               while(true)
               {
                  §§push(param1.lowerBound);
                  §§push(_loc9_);
                  if(!_loc12_)
                  {
                     §§push(_loc7_);
                     if(!_loc11_)
                     {
                        break;
                     }
                     §§push(§§pop() - §§pop());
                  }
                  §§push(_loc10_);
                  if(_loc11_)
                  {
                     break;
                  }
                  addr0397:
                  §§pop().Set(§§pop(),§§pop());
                  if(!(_loc11_ || Boolean(param2)))
                  {
                     break loop12;
                  }
               }
               §§goto(addr0397);
            }
            while(true)
            {
               §§push(param1.upperBound);
               §§push(_loc9_);
               if(_loc11_ || Boolean(param1))
               {
                  §§push(_loc7_);
                  if(_loc12_ && Boolean(this))
                  {
                     break;
                  }
                  §§push(§§pop() + §§pop());
               }
               §§push(_loc10_);
               if(_loc11_ || Boolean(this))
               {
                  §§push(§§pop() + _loc8_);
               }
               break;
            }
            §§pop().Set(§§pop(),§§pop());
            break;
         }
      }
      
      override public function ComputeSweptAABB(param1:b2AABB, param2:b2XForm, param3:b2XForm) : void
      {
         §§push(false);
         var _loc6_:Boolean = true;
         var _loc7_:* = §§pop();
         var _loc4_:b2AABB = s_sweptAABB1;
         var _loc5_:b2AABB = s_sweptAABB2;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               if(_loc6_ || Boolean(param2))
               {
                  this.ComputeAABB(_loc4_,param2);
                  if(_loc7_ && Boolean(this))
                  {
                     break;
                  }
                  this.ComputeAABB(_loc5_,param3);
                  if(!(_loc6_ || Boolean(param3)))
                  {
                     break loop0;
                  }
               }
               loop9:
               while(true)
               {
                  loop10:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(param1.lowerBound);
                        if(_loc6_ || Boolean(this))
                        {
                           §§push(_loc4_.lowerBound);
                           if(!(_loc6_ || Boolean(param2)))
                           {
                              break loop9;
                           }
                           §§push(§§pop().x);
                           if(!_loc6_)
                           {
                              break;
                           }
                           §§push(_loc5_.lowerBound);
                           if(!(_loc7_ && Boolean(this)))
                           {
                              §§push(§§pop().x);
                              if(!(_loc6_ || Boolean(param1)))
                              {
                                 break loop10;
                              }
                              if(§§pop() >= §§pop())
                              {
                                 §§push(_loc5_.lowerBound);
                                 break loop9;
                              }
                           }
                           else
                           {
                              §§goto(addr00f7);
                           }
                        }
                        §§push(_loc4_.lowerBound);
                        if(!_loc6_)
                        {
                           break loop9;
                        }
                        §§push(§§pop().x);
                        if(_loc6_ || Boolean(this))
                        {
                           §§push(Number(§§pop()));
                           if(_loc6_)
                           {
                              break;
                           }
                        }
                        continue loop12;
                     }
                     continue loop12;
                  }
                  break loop12;
               }
               loop11:
               while(true)
               {
                  §§push(§§pop().x);
                  if(_loc6_)
                  {
                     §§push(Number(§§pop()));
                     if(!(_loc6_ || Boolean(this)))
                     {
                        break;
                     }
                  }
                  loop12:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(_loc4_.lowerBound);
                        if(!_loc7_)
                        {
                           addr00f7:
                           §§push(§§pop().y);
                           if(_loc7_)
                           {
                              break;
                           }
                           if(§§pop() < _loc5_.lowerBound.y)
                           {
                              break loop11;
                           }
                           §§push(_loc5_.lowerBound);
                        }
                        addr014f:
                        §§push(§§pop().y);
                        if(!(_loc7_ && Boolean(param3)))
                        {
                           break;
                        }
                        break loop12;
                     }
                     addr015f:
                     §§push(Number(§§pop()));
                     break;
                  }
                  §§pop().Set(§§pop(),§§pop());
                  if(_loc6_ || Boolean(param3))
                  {
                     break loop0;
                  }
                  break loop1;
               }
               §§push(_loc4_.lowerBound);
               if(!(_loc7_ && Boolean(this)))
               {
                  §§push(§§pop().y);
                  if(!(_loc6_ || Boolean(param2)))
                  {
                     break loop10;
                  }
                  §§push(Number(§§pop()));
                  if(_loc6_ || Boolean(this))
                  {
                     break loop10;
                  }
               }
               else
               {
                  §§goto(addr014f);
               }
               §§goto(addr015f);
            }
            return;
         }
         while(true)
         {
            loop3:
            while(true)
            {
               loop7:
               while(true)
               {
                  while(true)
                  {
                     §§push(param1.upperBound);
                     if(_loc6_ || Boolean(param2))
                     {
                        §§push(_loc4_.upperBound);
                        if(_loc7_ && Boolean(this))
                        {
                           continue loop5;
                        }
                        §§push(§§pop().x);
                        if(_loc7_)
                        {
                           break;
                        }
                        §§push(_loc5_.upperBound);
                        if(_loc7_ && Boolean(param1))
                        {
                           break loop7;
                        }
                        §§push(§§pop().x);
                        if(_loc7_)
                        {
                           break loop3;
                        }
                        if(§§pop() <= §§pop())
                        {
                           §§push(_loc5_.upperBound);
                           continue loop5;
                        }
                     }
                     §§push(_loc4_.upperBound);
                     if(_loc7_)
                     {
                        continue loop5;
                     }
                     §§push(§§pop().x);
                     if(_loc6_)
                     {
                        §§push(Number(§§pop()));
                        if(_loc7_)
                        {
                           §§goto(addr01e9);
                        }
                     }
                     §§goto(addr01f0);
                  }
                  §§goto(addr020f);
               }
               §§goto(addr01fb);
            }
            §§push(Number(§§pop()));
            break loop5;
         }
         loop4:
         while(true)
         {
            loop5:
            while(true)
            {
               while(true)
               {
                  §§push(§§pop().x);
                  if(!_loc7_)
                  {
                     addr01e9:
                     §§push(Number(§§pop()));
                     if(!_loc7_)
                     {
                        addr01f0:
                        §§push(_loc4_.upperBound);
                        if(_loc7_)
                        {
                           break;
                        }
                        §§push(§§pop().y);
                        if(_loc7_)
                        {
                           break loop5;
                        }
                        if(§§pop() <= _loc5_.upperBound.y)
                        {
                           §§push(_loc5_.upperBound);
                           break loop4;
                        }
                     }
                  }
                  addr020f:
                  §§push(_loc4_.upperBound);
                  if(_loc6_ || Boolean(this))
                  {
                     break;
                  }
                  break loop4;
               }
               §§push(§§pop().y);
               if(_loc6_)
               {
                  §§push(Number(§§pop()));
                  if(!(_loc7_ && Boolean(param3)))
                  {
                     break;
                  }
                  break loop3;
               }
               break;
            }
            §§pop().Set(§§pop(),§§pop());
            break loop1;
         }
         §§push(§§pop().y);
         if(_loc6_ || Boolean(param2))
         {
            break loop3;
         }
         break loop5;
      }
      
      override public function ComputeMass(param1:b2MassData) : void
      {
         §§push(false);
         var _loc26_:Boolean = true;
         var _loc27_:* = §§pop();
         var _loc10_:b2Vec2 = null;
         var _loc11_:b2Vec2 = null;
         var _loc12_:* = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:* = NaN;
         var _loc15_:* = NaN;
         var _loc16_:* = NaN;
         var _loc17_:* = NaN;
         var _loc18_:* = NaN;
         var _loc19_:* = NaN;
         var _loc20_:* = NaN;
         var _loc21_:* = NaN;
         var _loc22_:* = NaN;
         var _loc23_:Number = NaN;
         var _loc24_:Number = NaN;
         var _loc25_:Number = NaN;
         §§push(0);
         if(!_loc27_)
         {
            §§push(Number(§§pop()));
         }
         var _loc2_:* = §§pop();
         §§push(0);
         if(!_loc27_)
         {
            §§push(Number(§§pop()));
         }
         var _loc3_:* = §§pop();
         §§push(0);
         if(_loc26_ || Boolean(_loc2_))
         {
            §§push(Number(§§pop()));
         }
         var _loc4_:* = §§pop();
         §§push(0);
         if(_loc26_ || Boolean(this))
         {
            §§push(Number(§§pop()));
         }
         var _loc5_:* = §§pop();
         §§push(0);
         if(_loc26_)
         {
            §§push(Number(§§pop()));
         }
         var _loc6_:* = §§pop();
         §§push(0);
         if(!(_loc27_ && Boolean(this)))
         {
            §§push(Number(§§pop()));
         }
         var _loc7_:* = §§pop();
         §§push(1 / 3);
         if(_loc26_ || Boolean(_loc3_))
         {
            §§push(Number(§§pop()));
         }
         var _loc8_:* = §§pop();
         var _loc9_:int = 0;
         loop0:
         while(_loc9_ < this.m_vertexCount)
         {
            _loc10_ = this.m_vertices[_loc9_];
            while(true)
            {
               if(!_loc27_)
               {
                  if(_loc9_ + 1 >= this.m_vertexCount)
                  {
                     §§push(this.m_vertices);
                     break;
                  }
               }
               §§push(this.m_vertices);
               if(_loc27_ && Boolean(this))
               {
                  break;
               }
               _loc11_ = §§pop()[int(_loc9_ + 1)];
               loop2:
               while(true)
               {
                  while(true)
                  {
                     §§push(_loc10_.x);
                     if(_loc26_ || Boolean(param1))
                     {
                        §§push(§§pop() - _loc6_);
                        if(!(_loc26_ || Boolean(_loc2_)))
                        {
                           break;
                        }
                        _loc12_ = §§pop();
                        _loc13_ = _loc10_.y - _loc7_;
                        §§push(_loc11_.x - _loc6_);
                        if(!_loc26_)
                        {
                           break loop2;
                        }
                        _loc14_ = §§pop();
                        §§push(_loc11_.y - _loc7_);
                     }
                     §§push(Number(§§pop()));
                     if(!_loc27_)
                     {
                        _loc15_ = §§pop();
                        loop18:
                        while(true)
                        {
                           loop19:
                           while(true)
                           {
                              while(true)
                              {
                                 §§push(_loc12_);
                                 if(!(_loc27_ && Boolean(param1)))
                                 {
                                    §§push(_loc15_);
                                    if(!(_loc26_ || Boolean(param1)))
                                    {
                                       continue loop9;
                                    }
                                    §§push(§§pop() * §§pop());
                                    §§push(_loc13_);
                                    if(_loc27_ && Boolean(_loc2_))
                                    {
                                       break;
                                    }
                                    §§push(_loc14_);
                                    if(_loc27_)
                                    {
                                       break loop19;
                                    }
                                    §§push(§§pop() * §§pop());
                                    if(!_loc26_)
                                    {
                                       break loop18;
                                    }
                                    while(true)
                                    {
                                       §§push(§§pop() - §§pop());
                                       if(_loc26_)
                                       {
                                          _loc16_ = §§pop();
                                          if(!_loc27_)
                                          {
                                             §§push(0.5);
                                             if(!(_loc27_ && Boolean(_loc2_)))
                                             {
                                                §§push(§§pop() * _loc16_);
                                                break loop2;
                                             }
                                             §§goto(addr02c4);
                                          }
                                          §§goto(addr02c6);
                                       }
                                       §§goto(addr02a9);
                                    }
                                    §§goto(addr02b4);
                                 }
                                 §§goto(addr02c3);
                              }
                              §§goto(addr03e3);
                           }
                           §§goto(addr02dd);
                        }
                        §§goto(addr0365);
                     }
                     §§goto(addr028a);
                  }
                  §§goto(addr0287);
               }
               §§push(Number(§§pop()));
               if(_loc26_ || Boolean(param1))
               {
                  _loc17_ = §§pop();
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
                              §§push(_loc4_);
                              §§push(_loc17_);
                              if(!_loc27_)
                              {
                                 _loc4_ = §§pop() + §§pop();
                                 while(true)
                                 {
                                    loop9:
                                    while(true)
                                    {
                                       while(true)
                                       {
                                          §§push(_loc2_);
                                          if(!_loc27_)
                                          {
                                             §§push(_loc17_);
                                             if(_loc26_)
                                             {
                                                §§push(§§pop() * _loc8_);
                                                §§push(_loc6_ + _loc10_.x);
                                                if(!(_loc26_ || Boolean(param1)))
                                                {
                                                   break loop9;
                                                }
                                                §§push(_loc11_.x);
                                                if(!_loc26_)
                                                {
                                                   continue loop11;
                                                }
                                                _loc2_ = §§pop() + §§pop() * (§§pop() + §§pop());
                                                while(true)
                                                {
                                                   if(!(_loc27_ && Boolean(param1)))
                                                   {
                                                      while(true)
                                                      {
                                                         §§push(_loc3_);
                                                         §§push(_loc17_);
                                                         if(!_loc27_)
                                                         {
                                                            §§push(_loc8_);
                                                            if(_loc26_ || Boolean(this))
                                                            {
                                                               §§push(§§pop() * §§pop());
                                                               §§push(_loc7_);
                                                               §§push(_loc10_.y);
                                                               if(_loc27_ && Boolean(_loc2_))
                                                               {
                                                                  continue loop11;
                                                               }
                                                               §§push(§§pop() + §§pop());
                                                               §§push(_loc11_.y);
                                                               if(!(_loc27_ && Boolean(param1)))
                                                               {
                                                                  §§push(§§pop() + §§pop());
                                                                  if(!_loc27_)
                                                                  {
                                                                     §§push(§§pop() + §§pop() * §§pop());
                                                                     if(_loc26_)
                                                                     {
                                                                        break loop3;
                                                                     }
                                                                     §§goto(addr03ca);
                                                                  }
                                                                  §§goto(addr038e);
                                                               }
                                                               §§push(§§pop() * §§pop());
                                                               §§push(_loc22_);
                                                               §§push(_loc20_);
                                                               if(_loc26_ || Boolean(this))
                                                               {
                                                                  §§push(§§pop() + §§pop() * §§pop());
                                                                  §§push(_loc22_);
                                                                  if(_loc26_ || Boolean(_loc2_))
                                                                  {
                                                                     §§push(_loc22_);
                                                                     if(!(_loc26_ || Boolean(param1)))
                                                                     {
                                                                        break loop11;
                                                                     }
                                                                     addr0316:
                                                                     §§push(§§pop() * (§§pop() + §§pop() * §§pop()));
                                                                     §§push(_loc18_);
                                                                     §§push(_loc20_);
                                                                     continue loop11;
                                                                  }
                                                                  §§goto(addr037b);
                                                               }
                                                               §§goto(addr038c);
                                                            }
                                                            §§goto(addr0316);
                                                         }
                                                         §§goto(addr03e3);
                                                      }
                                                      §§goto(addr03e6);
                                                   }
                                                   addr02ab:
                                                   §§push(_loc13_);
                                                   if(_loc26_)
                                                   {
                                                      break;
                                                   }
                                                }
                                                _loc21_ = §§pop();
                                             }
                                             else
                                             {
                                                §§goto(addr0357);
                                             }
                                          }
                                          §§push(Number(§§pop()));
                                          if(_loc27_)
                                          {
                                             break loop5;
                                          }
                                          _loc22_ = §§pop();
                                          _loc23_ = _loc15_;
                                          §§push(_loc8_);
                                          if(!(_loc26_ || Boolean(_loc3_)))
                                          {
                                             break;
                                          }
                                          §§goto(addr02dc);
                                          §§push(0.25);
                                          §§push(_loc20_);
                                          §§push(_loc20_);
                                       }
                                       §§goto(addr0359);
                                    }
                                    §§push(§§pop() + §§pop());
                                    if(!_loc27_)
                                    {
                                       §§push(§§pop() * §§pop());
                                       if(!_loc26_)
                                       {
                                          break loop5;
                                       }
                                       addr03ca:
                                       §§push(0.5);
                                       if(_loc26_)
                                       {
                                          §§push(§§pop() * _loc19_);
                                          if(!(_loc26_ || Boolean(param1)))
                                          {
                                             break loop7;
                                          }
                                          addr03e3:
                                          §§push(§§pop() * _loc19_);
                                       }
                                       addr03e6:
                                       §§push(§§pop() + §§pop());
                                       if(_loc27_ && Boolean(_loc2_))
                                       {
                                          break loop5;
                                       }
                                       _loc25_ = §§pop();
                                       if(!(_loc26_ || Boolean(param1)))
                                       {
                                          continue loop0;
                                       }
                                       §§goto(addr0406);
                                    }
                                 }
                                 loop10:
                                 while(true)
                                 {
                                    loop11:
                                    while(true)
                                    {
                                       while(true)
                                       {
                                          §§push(§§pop() * §§pop());
                                          §§push(_loc18_);
                                          if(!_loc27_)
                                          {
                                             §§push(_loc22_);
                                             if(!(_loc26_ || Boolean(_loc2_)))
                                             {
                                                break loop11;
                                             }
                                             §§push(§§pop() * (§§pop() + (§§pop() + §§pop() * §§pop())));
                                             §§push(0.5);
                                             if(!_loc27_)
                                             {
                                                §§push(§§pop() * _loc18_);
                                             }
                                             §§push(_loc18_);
                                             if(_loc27_ && Boolean(this))
                                             {
                                                break loop10;
                                             }
                                             §§push(§§pop() * §§pop());
                                             if(_loc26_)
                                             {
                                                addr0359:
                                                _loc24_ = §§pop() + §§pop();
                                                addr0357:
                                                if(!_loc26_)
                                                {
                                                   break;
                                                }
                                                §§push(_loc8_);
                                                §§push(0.25);
                                             }
                                             §§push(_loc21_ * _loc21_);
                                             §§push(_loc23_);
                                          }
                                          §§push(_loc21_);
                                          if(_loc27_)
                                          {
                                             break loop11;
                                          }
                                          §§push(§§pop() * §§pop());
                                          if(!_loc27_)
                                          {
                                             addr037b:
                                             §§push(§§pop() + §§pop());
                                             break loop10;
                                          }
                                          §§goto(addr03b2);
                                       }
                                       addr0406:
                                       §§push(_loc5_);
                                       if(_loc27_ && Boolean(param1))
                                       {
                                          break loop6;
                                       }
                                       §§push(_loc16_);
                                    }
                                    §§push(§§pop() * §§pop());
                                    if(!_loc27_)
                                    {
                                       §§push(§§pop() + §§pop());
                                       break loop9;
                                    }
                                    break loop4;
                                 }
                                 while(true)
                                 {
                                    §§push(_loc23_);
                                    if(!_loc27_)
                                    {
                                       §§push(_loc23_);
                                       if(_loc27_)
                                       {
                                          break loop11;
                                       }
                                       §§push(§§pop() * (§§pop() + §§pop() * §§pop()));
                                       §§push(_loc19_);
                                       if(!(_loc26_ || Boolean(_loc2_)))
                                       {
                                          break;
                                       }
                                       §§push(_loc21_);
                                    }
                                    §§push(§§pop() * §§pop());
                                    break;
                                 }
                                 §§push(_loc19_);
                                 if(_loc26_ || Boolean(_loc3_))
                                 {
                                    addr03b2:
                                    §§push(_loc23_);
                                    break loop11;
                                 }
                                 break loop4;
                              }
                              §§push(_loc24_);
                              §§push(_loc25_);
                              break loop4;
                           }
                           §§goto(addr041e);
                        }
                        §§goto(addr0426);
                     }
                     §§push(Number(§§pop()));
                     break loop6;
                  }
                  addr041e:
                  §§push(§§pop() + §§pop() * (§§pop() + §§pop()));
                  if(!_loc27_)
                  {
                     break loop5;
                  }
                  addr0426:
                  _loc5_ = §§pop();
                  if(!_loc27_)
                  {
                     _loc9_++;
                  }
                  continue loop0;
               }
               addr0287:
               _loc3_ = §§pop();
               addr028a:
               while(true)
               {
                  §§push(Number(_loc6_));
                  if(_loc26_ || Boolean(_loc2_))
                  {
                     _loc18_ = §§pop();
                     §§push(Number(_loc7_));
                     if(!_loc26_)
                     {
                        break;
                     }
                     _loc19_ = §§pop();
                     §§push(Number(_loc12_));
                  }
                  addr02a9:
                  _loc20_ = §§pop();
                  §§goto(addr02ab);
               }
               §§goto(addr02b4);
            }
            §§goto(addr010e);
         }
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
                        loop27:
                        while(true)
                        {
                           while(true)
                           {
                              if(_loc26_ || Boolean(_loc3_))
                              {
                                 param1.mass = m_density * _loc4_;
                                 if(!(_loc26_ || Boolean(param1)))
                                 {
                                    break;
                                 }
                                 §§push(_loc2_);
                                 if(!_loc26_)
                                 {
                                    break loop24;
                                 }
                                 §§push(1);
                                 if(!_loc26_)
                                 {
                                    break loop27;
                                 }
                                 §§push(_loc4_);
                                 if(!(_loc26_ || Boolean(this)))
                                 {
                                    break loop26;
                                 }
                                 §§push(§§pop() / §§pop());
                                 if(!_loc26_)
                                 {
                                    break loop25;
                                 }
                                 §§push(§§pop() * §§pop());
                                 if(!_loc26_)
                                 {
                                    break loop24;
                                 }
                                 §§push(Number(§§pop()));
                                 if(_loc27_ && Boolean(this))
                                 {
                                    break loop23;
                                 }
                                 _loc2_ = §§pop();
                                 if(!_loc26_)
                                 {
                                    break loop22;
                                 }
                              }
                              §§push(_loc3_);
                              if(_loc26_ || Boolean(_loc3_))
                              {
                                 break loop24;
                              }
                              §§goto(addr04bf);
                           }
                           §§goto(addr04c6);
                        }
                        §§goto(addr04b4);
                     }
                     §§goto(addr04b6);
                  }
                  §§push(§§pop() * §§pop());
                  if(!_loc27_)
                  {
                     break loop23;
                  }
                  §§goto(addr04bf);
               }
               addr04b6:
               addr04b4:
               §§push(1 / _loc4_);
               break loop25;
            }
            addr04bf:
            _loc3_ = Number(§§pop());
            if(!_loc27_)
            {
               addr04c6:
               param1.center.Set(_loc2_,_loc3_);
               if(!(_loc27_ && Boolean(this)))
               {
                  param1.I = m_density * _loc5_;
               }
            }
            break;
         }
      }
      
      public function GetOBB() : b2OBB
      {
         return this.m_obb;
      }
      
      public function GetCentroid() : b2Vec2
      {
         return this.m_centroid;
      }
      
      public function GetVertexCount() : int
      {
         return this.m_vertexCount;
      }
      
      public function GetVertices() : Array
      {
         return this.m_vertices;
      }
      
      public function GetCoreVertices() : Array
      {
         return this.m_coreVertices;
      }
      
      public function GetNormals() : Array
      {
         return this.m_normals;
      }
      
      public function GetFirstVertex(param1:b2XForm) : b2Vec2
      {
         return b2Math.b2MulX(param1,this.m_coreVertices[0]);
      }
      
      public function Centroid(param1:b2XForm) : b2Vec2
      {
         return b2Math.b2MulX(param1,this.m_centroid);
      }
      
      public function Support(param1:b2XForm, param2:Number, param3:Number) : b2Vec2
      {
         var _temp_1:* = true;
         var _loc12_:Boolean = false;
         var _loc13_:Boolean = _temp_1;
         var _loc4_:b2Vec2 = null;
         var _loc5_:b2Mat22 = null;
         var _loc11_:* = NaN;
         _loc5_ = param1.R;
         loop1:
         while(true)
         {
            §§push(param2);
            if(!(_loc12_ && Boolean(param1)))
            {
               while(true)
               {
                  §§push(_loc5_.col1.x);
                  if(!_loc12_)
                  {
                     §§push(§§pop() * §§pop());
                     if(_loc12_)
                     {
                        break;
                     }
                     §§push(param3);
                     if(!_loc12_)
                     {
                        §§push(§§pop() * _loc5_.col1.y);
                     }
                  }
                  §§push(§§pop() + §§pop());
                  if(!_loc12_)
                  {
                     break;
                  }
                  break loop1;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc6_:* = §§pop();
         loop3:
         while(true)
         {
            §§push(param2);
            if(!(_loc12_ && Boolean(param3)))
            {
               while(true)
               {
                  §§push(_loc5_.col2.x);
                  if(_loc13_ || Boolean(param2))
                  {
                     §§push(§§pop() * §§pop());
                     if(!(_loc13_ || Boolean(param2)))
                     {
                        break;
                     }
                     §§push(param3);
                     if(_loc13_ || Boolean(param1))
                     {
                        §§push(§§pop() * _loc5_.col2.y);
                     }
                  }
                  §§push(§§pop() + §§pop());
                  if(_loc13_ || Boolean(param2))
                  {
                     break;
                  }
                  break loop3;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc7_:* = §§pop();
         var _loc8_:int = 0;
         while(true)
         {
            _loc4_ = this.m_coreVertices[0];
            §§push(_loc4_.x);
            if(!_loc12_)
            {
               §§push(_loc6_);
               if(_loc13_ || Boolean(this))
               {
                  §§push(§§pop() * §§pop());
                  if(_loc12_)
                  {
                     break;
                  }
                  §§push(_loc4_.y);
                  if(!_loc12_)
                  {
                     §§push(§§pop() * _loc7_);
                  }
               }
               §§push(§§pop() + §§pop());
               if(_loc12_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc9_:* = §§pop();
         var _loc10_:int = 1;
         while(_loc10_ < this.m_vertexCount)
         {
            loop6:
            while(true)
            {
               loop7:
               while(true)
               {
                  _loc4_ = this.m_coreVertices[_loc10_];
                  §§push(_loc4_.x);
                  §§push(_loc6_);
                  if(!_loc12_)
                  {
                     §§push(§§pop() * §§pop());
                     if(!(_loc13_ || Boolean(param1)))
                     {
                        break loop6;
                     }
                     loop8:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(_loc4_.y);
                           if(_loc13_)
                           {
                              §§push(§§pop() * _loc7_);
                              if(_loc13_)
                              {
                                 §§push(§§pop() + §§pop());
                                 if(_loc12_)
                                 {
                                    break;
                                 }
                                 var _temp_12:* = Number(§§pop());
                                 §§push(_temp_12);
                                 §§push(_temp_12);
                                 if(!(_loc13_ || Boolean(this)))
                                 {
                                    break loop8;
                                 }
                              }
                           }
                           _loc11_ = §§pop();
                           if(_loc13_ || Boolean(param1))
                           {
                              break;
                           }
                           break loop7;
                        }
                        §§push(_loc9_);
                        break;
                     }
                  }
                  break loop8;
               }
               §§push(Number(§§pop()));
               break;
            }
            _loc9_ = §§pop();
            if(_loc13_)
            {
               _loc10_++;
            }
         }
         _loc5_ = param1.R;
         _loc4_ = this.m_coreVertices[_loc8_];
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
                                 if(_loc13_)
                                 {
                                    §§push(this.s_supportVec);
                                    if(!_loc13_)
                                    {
                                       break;
                                    }
                                    §§push(param1.position);
                                    if(!(_loc13_ || Boolean(param1)))
                                    {
                                       break loop18;
                                    }
                                    §§push(§§pop().x);
                                    if(!(_loc13_ || Boolean(param2)))
                                    {
                                       break loop17;
                                    }
                                    §§push(_loc5_.col1);
                                    if(_loc12_)
                                    {
                                       break loop16;
                                    }
                                    §§push(§§pop().x);
                                    if(_loc12_)
                                    {
                                       break loop12;
                                    }
                                    loop20:
                                    while(true)
                                    {
                                       loop21:
                                       while(true)
                                       {
                                          while(true)
                                          {
                                             §§push(_loc4_.x);
                                             if(_loc13_ || Boolean(param2))
                                             {
                                                §§push(§§pop() * §§pop());
                                                if(!_loc13_)
                                                {
                                                   break;
                                                }
                                                §§push(_loc5_.col2);
                                                if(!_loc13_)
                                                {
                                                   break loop21;
                                                }
                                                §§push(§§pop().x);
                                                if(_loc12_)
                                                {
                                                   break loop20;
                                                }
                                             }
                                             §§push(_loc4_.y);
                                             if(!_loc12_)
                                             {
                                                §§push(§§pop() * §§pop());
                                                if(!_loc12_)
                                                {
                                                   break loop20;
                                                }
                                                break loop13;
                                             }
                                             §§goto(addr02eb);
                                          }
                                          §§goto(addr0263);
                                       }
                                       §§goto(addr02c8);
                                    }
                                    §§push(§§pop() + §§pop());
                                    if(!(_loc13_ || Boolean(param1)))
                                    {
                                       break loop12;
                                    }
                                    addr0263:
                                    §§push(§§pop() + §§pop());
                                    if(_loc12_ && Boolean(param2))
                                    {
                                       break loop11;
                                    }
                                    §§pop().x = §§pop();
                                    if(_loc12_)
                                    {
                                       break loop10;
                                    }
                                 }
                                 §§push(this.s_supportVec);
                                 if(_loc13_)
                                 {
                                    break;
                                 }
                                 §§goto(addr02f4);
                              }
                              §§push(param1.position);
                              break;
                           }
                           §§push(§§pop().y);
                           if(_loc13_)
                           {
                              break;
                           }
                           break loop11;
                        }
                        §§push(_loc5_.col1);
                        break;
                     }
                     §§push(§§pop().y);
                     if(_loc13_ || Boolean(this))
                     {
                        break loop12;
                     }
                     §§goto(addr02ed);
                  }
                  §§push(§§pop() * §§pop());
                  if(_loc13_ || Boolean(param1))
                  {
                     addr02c8:
                     §§push(_loc5_.col2.y);
                     if(!(_loc13_ || Boolean(param3)))
                     {
                        break loop14;
                     }
                     §§goto(addr02e7);
                  }
                  §§goto(addr02ed);
               }
               loop14:
               while(true)
               {
                  while(true)
                  {
                     §§push(_loc4_.x);
                     if(_loc13_ || Boolean(param3))
                     {
                        break loop13;
                     }
                     addr02e7:
                     addr02eb:
                     §§push(§§pop() * _loc4_.y);
                     break loop14;
                  }
                  addr02ed:
                  §§push(§§pop() + §§pop());
                  break loop11;
               }
               §§push(§§pop() + §§pop());
               break loop15;
            }
            §§pop().y = §§pop();
            break;
         }
         addr02f4:
         return this.s_supportVec;
      }
      
      override public function UpdateSweepRadius(param1:b2Vec2) : void
      {
         §§push(false);
         var _loc6_:Boolean = true;
         var _loc7_:* = §§pop();
         var _loc2_:b2Vec2 = null;
         var _loc4_:* = NaN;
         var _loc5_:* = NaN;
         if(!_loc7_)
         {
            m_sweepRadius = 0;
         }
         var _loc3_:int = 0;
         loop0:
         while(_loc3_ < this.m_vertexCount)
         {
            _loc2_ = this.m_coreVertices[_loc3_];
            loop1:
            while(true)
            {
               if(_loc6_ || Boolean(_loc3_))
               {
                  loop2:
                  while(true)
                  {
                     loop3:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(_loc2_.x);
                           §§push(param1.x);
                           if(_loc6_)
                           {
                              §§push(§§pop() - §§pop());
                              if(!(_loc7_ && Boolean(_loc3_)))
                              {
                                 §§push(Number(§§pop()));
                                 if(!(_loc6_ || Boolean(_loc3_)))
                                 {
                                    break;
                                 }
                                 _loc4_ = §§pop();
                                 if(!_loc6_)
                                 {
                                    break loop1;
                                 }
                                 §§push(_loc2_.y);
                                 if(!(_loc6_ || Boolean(_loc3_)))
                                 {
                                    break loop3;
                                 }
                              }
                              §§push(param1.y);
                              if(!_loc6_)
                              {
                                 break loop2;
                              }
                           }
                           §§push(§§pop() - §§pop());
                           if(!(_loc7_ && Boolean(_loc3_)))
                           {
                              break;
                           }
                           break loop3;
                        }
                        §§push(Number(§§pop()));
                        break;
                     }
                     _loc5_ = §§pop();
                     if(_loc6_ || Boolean(_loc2_))
                     {
                        var _temp_4:* = Math.sqrt(_loc4_ * _loc4_ + _loc5_ * _loc5_);
                        §§push(_temp_4);
                        §§push(_temp_4);
                        break;
                     }
                     break loop1;
                  }
                  _loc4_ = §§pop();
                  if(§§pop() <= m_sweepRadius)
                  {
                     break;
                  }
                  if(!(_loc6_ || Boolean(param1)))
                  {
                     break;
                  }
               }
               m_sweepRadius = _loc4_;
               if(_loc6_)
               {
                  break;
               }
               continue loop0;
            }
            _loc3_++;
         }
      }
   }
}

