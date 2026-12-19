package Box2D.Collision.Shapes
{
   import Box2D.Collision.*;
   import Box2D.Common.*;
   import Box2D.Common.Math.*;
   import Box2D.Dynamics.*;
   
   public class b2CircleShape extends b2Shape
   {
      
      public var m_localPosition:b2Vec2;
      
      public var m_radius:Number;
      
      public function b2CircleShape(param1:b2ShapeDef)
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(!_loc3_)
         {
            this.m_localPosition = new b2Vec2();
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               super(param1);
            }
         }
         var _loc2_:b2CircleDef = param1 as b2CircleDef;
         if(_loc4_)
         {
            m_type = e_circleShape;
            if(!_loc3_)
            {
               this.m_localPosition.SetV(_loc2_.localPosition);
               if(_loc4_)
               {
                  this.m_radius = _loc2_.radius;
               }
            }
         }
      }
      
      override public function TestPoint(param1:b2XForm, param2:b2Vec2) : Boolean
      {
         var _temp_1:* = true;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = _temp_1;
         var _loc3_:b2Mat22 = param1.R;
         §§push(param1.position.x);
         if(_loc7_ || Boolean(param2))
         {
            §§push(_loc3_.col1.x);
            if(!_loc6_)
            {
               while(true)
               {
                  §§push(this.m_localPosition.x);
                  if(!(_loc6_ && Boolean(_loc3_)))
                  {
                     §§push(§§pop() * §§pop());
                     if(!_loc7_)
                     {
                        break;
                     }
                     §§push(_loc3_.col2.x);
                     if(_loc7_)
                     {
                        §§push(§§pop() * this.m_localPosition.y);
                     }
                  }
                  §§push(§§pop() + §§pop());
                  break;
               }
            }
            §§push(§§pop() + §§pop());
            if(!(_loc6_ && Boolean(param2)))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc4_:* = §§pop();
         §§push(param1.position.y);
         if(!(_loc6_ && Boolean(_loc3_)))
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  §§push(_loc3_.col1.y);
                  if(!(_loc6_ && Boolean(_loc3_)))
                  {
                     §§push(this.m_localPosition.x);
                     if(_loc6_)
                     {
                        break;
                     }
                     §§push(§§pop() * §§pop());
                     if(_loc6_ && Boolean(this))
                     {
                        break loop1;
                     }
                  }
                  §§push(_loc3_.col2.y);
                  if(!(_loc6_ && Boolean(param2)))
                  {
                     break;
                  }
                  addr00e0:
                  §§push(§§pop() + §§pop());
                  break loop1;
               }
               §§goto(addr00e0);
            }
            §§push(§§pop() + §§pop());
            if(_loc7_ || Boolean(_loc3_))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc5_:* = §§pop();
         loop3:
         while(true)
         {
            while(true)
            {
               if(!(_loc6_ && Boolean(_loc3_)))
               {
                  §§push(param2.x);
                  if(!_loc7_)
                  {
                     break;
                  }
                  §§push(§§pop() - _loc4_);
                  if(!_loc7_)
                  {
                     break;
                  }
                  _loc4_ = §§pop();
                  if(!(_loc7_ || Boolean(_loc3_)))
                  {
                     break loop3;
                  }
               }
               §§push(param2.y);
               if(_loc7_ || Boolean(param2))
               {
                  §§push(§§pop() - _loc5_);
                  if(!_loc6_)
                  {
                     §§push(Number(§§pop()));
                     break;
                  }
               }
               continue loop5;
            }
            _loc5_ = §§pop();
            break;
         }
         loop5:
         while(true)
         {
            while(true)
            {
               §§push(_loc4_);
               §§push(_loc4_);
               if(!_loc6_)
               {
                  §§push(§§pop() * §§pop());
                  §§push(_loc5_);
                  §§push(_loc5_);
                  if(!_loc7_)
                  {
                     break;
                  }
                  §§push(§§pop() * §§pop());
                  if(_loc6_ && Boolean(_loc3_))
                  {
                     break loop5;
                  }
                  §§push(§§pop() + §§pop());
                  §§push(this.m_radius);
                  if(_loc6_ && Boolean(_loc3_))
                  {
                     break loop5;
                  }
               }
               §§push(this.m_radius);
               break;
            }
            §§push(§§pop() * §§pop());
            break;
         }
         return §§pop() <= §§pop();
      }
      
      override public function TestSegment(param1:b2XForm, param2:Array, param3:b2Vec2, param4:b2Segment, param5:Number) : Boolean
      {
         §§push(false);
         var _loc18_:Boolean = true;
         var _loc19_:* = §§pop();
         var _loc10_:Number = NaN;
         var _loc6_:b2Mat22 = param1.R;
         §§push(param1.position.x);
         if(!_loc19_)
         {
            §§push(_loc6_.col1.x);
            if(!_loc19_)
            {
               while(true)
               {
                  §§push(this.m_localPosition.x);
                  if(!(_loc19_ && Boolean(this)))
                  {
                     §§push(§§pop() * §§pop());
                     if(!(_loc18_ || Boolean(param1)))
                     {
                        break;
                     }
                     §§push(_loc6_.col2.x);
                     if(_loc18_ || Boolean(param1))
                     {
                        §§push(§§pop() * this.m_localPosition.y);
                     }
                  }
                  §§push(§§pop() + §§pop());
                  break;
               }
            }
            §§push(§§pop() + §§pop());
            if(!_loc19_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc7_:* = §§pop();
         §§push(param1.position.y);
         if(_loc18_)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  §§push(_loc6_.col1.y);
                  if(!(_loc19_ && Boolean(param1)))
                  {
                     §§push(this.m_localPosition.x);
                     if(_loc19_ && Boolean(param1))
                     {
                        break;
                     }
                     §§push(§§pop() * §§pop());
                     if(_loc19_ && Boolean(param2))
                     {
                        break loop1;
                     }
                  }
                  §§push(_loc6_.col2.y);
                  if(_loc18_ || Boolean(param1))
                  {
                     §§push(§§pop() * this.m_localPosition.y);
                  }
                  break;
               }
               §§push(§§pop() + §§pop());
               break;
            }
            §§push(§§pop() + §§pop());
            if(!_loc19_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc8_:* = §§pop();
         §§push(param4.p1.x);
         if(_loc18_ || Boolean(param2))
         {
            §§push(§§pop() - _loc7_);
            if(!(_loc19_ && Boolean(param1)))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc9_:* = §§pop();
         loop3:
         while(true)
         {
            while(true)
            {
               if(!_loc19_)
               {
                  §§push(param4.p1.y);
                  if(_loc18_)
                  {
                     §§push(_loc8_);
                     if(_loc19_)
                     {
                        break;
                     }
                     §§push(§§pop() - §§pop());
                     if(!(_loc18_ || Boolean(param2)))
                     {
                        break loop3;
                     }
                  }
                  _loc10_ = §§pop();
               }
               §§push(_loc9_ * _loc9_);
               break loop3;
            }
            var _loc11_:* = §§pop();
            while(true)
            {
               if(!_loc19_)
               {
                  §§push(0);
                  if(!_loc19_)
                  {
                     if(§§pop() < §§pop())
                     {
                        if(_loc18_ || Boolean(this))
                        {
                           return false;
                        }
                     }
                     §§push(param4.p2.x);
                     if(_loc19_ && Boolean(this))
                     {
                        break;
                     }
                     §§push(param4.p1.x);
                  }
                  §§push(§§pop() - §§pop());
                  if(!(_loc18_ || Boolean(param1)))
                  {
                     break;
                  }
               }
               §§push(Number(§§pop()));
               break;
            }
            var _loc12_:* = §§pop();
            while(true)
            {
               §§push(param4.p2.y);
               if(!_loc19_)
               {
                  §§push(§§pop() - param4.p1.y);
                  if(_loc19_ && Boolean(this))
                  {
                     break;
                  }
               }
               §§push(Number(§§pop()));
               break;
            }
            var _loc13_:* = §§pop();
            §§push(_loc9_);
            if(_loc18_ || Boolean(this))
            {
               while(true)
               {
                  §§push(_loc12_);
                  if(!_loc19_)
                  {
                     §§push(§§pop() * §§pop());
                     if(_loc19_)
                     {
                        break;
                     }
                     §§push(_loc10_);
                     if(_loc18_ || Boolean(param1))
                     {
                        §§push(§§pop() * _loc13_);
                     }
                  }
                  §§push(§§pop() + §§pop());
                  if(!_loc19_)
                  {
                     §§push(Number(§§pop()));
                  }
                  break;
               }
            }
            var _loc14_:* = §§pop();
            §§push(_loc12_);
            if(!_loc19_)
            {
               loop9:
               while(true)
               {
                  while(true)
                  {
                     §§push(_loc12_);
                     if(_loc18_ || Boolean(param3))
                     {
                        §§push(§§pop() * §§pop());
                        if(_loc19_ && Boolean(param3))
                        {
                           break;
                        }
                        §§push(_loc13_);
                        if(!(_loc18_ || Boolean(param3)))
                        {
                           break loop9;
                        }
                     }
                     §§push(§§pop() * _loc13_);
                     break loop9;
                  }
               }
               §§push(§§pop() + §§pop());
               if(!_loc19_)
               {
                  §§push(Number(§§pop()));
               }
               break loop10;
            }
            var _loc15_:* = §§pop();
            loop11:
            while(true)
            {
               §§push(_loc14_);
               if(_loc18_ || Boolean(this))
               {
                  while(true)
                  {
                     §§push(_loc14_);
                     if(_loc18_ || Boolean(param2))
                     {
                        §§push(§§pop() * §§pop());
                        if(_loc19_ && Boolean(param3))
                        {
                           break;
                        }
                        §§push(_loc15_);
                        if(_loc19_)
                        {
                           break loop11;
                        }
                     }
                     §§push(§§pop() * _loc11_);
                     if(!_loc18_)
                     {
                        break loop11;
                     }
                     §§push(§§pop() - §§pop());
                     if(!_loc19_)
                     {
                        break;
                     }
                  }
               }
               var _temp_25:* = §§pop();
               §§push(_temp_25);
               §§push(_temp_25);
               break;
            }
            var _loc16_:* = §§pop();
            loop13:
            while(true)
            {
               if(_loc18_ || Boolean(param3))
               {
                  loop14:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(§§pop() < 0);
                        if(!_loc19_)
                        {
                           var _temp_27:* = §§pop();
                           §§push(_temp_27);
                           if(!_temp_27)
                           {
                              if(_loc18_)
                              {
                                 §§pop();
                                 if(_loc19_ && Boolean(param2))
                                 {
                                    break;
                                 }
                                 §§push(_loc15_);
                                 if(_loc19_)
                                 {
                                    break loop13;
                                 }
                                 §§push(§§pop() < Number.MIN_VALUE);
                                 if(_loc19_)
                                 {
                                    break loop14;
                                 }
                              }
                           }
                        }
                        if(§§pop())
                        {
                           if(_loc18_)
                           {
                              §§push(false);
                              break loop14;
                           }
                        }
                        break;
                     }
                     §§push(_loc14_);
                     if(_loc19_ && Boolean(this))
                     {
                        break loop13;
                     }
                  }
                  return §§pop();
               }
               §§push(-(§§pop() + Math.sqrt(_loc16_)));
               if(_loc18_)
               {
                  break;
               }
               addr0334:
               var _loc17_:* = §§pop();
               loop16:
               while(true)
               {
                  loop17:
                  while(true)
                  {
                     loop18:
                     while(true)
                     {
                        §§push(0);
                        if(!(_loc19_ && Boolean(param3)))
                        {
                           loop19:
                           while(true)
                           {
                              §§push(_loc17_);
                              if(!_loc19_)
                              {
                                 §§push(§§pop() <= §§pop());
                                 if(!_loc18_)
                                 {
                                    break loop18;
                                 }
                                 var _temp_35:* = §§pop();
                                 loop20:
                                 while(true)
                                 {
                                    while(true)
                                    {
                                       §§push(_temp_35);
                                       if(_temp_35)
                                       {
                                          if(_loc19_)
                                          {
                                             break loop17;
                                          }
                                          §§pop();
                                          §§push(_loc17_);
                                          if(_loc19_)
                                          {
                                             break;
                                          }
                                          §§push(param5);
                                          if(_loc18_)
                                          {
                                             §§push(§§pop() * _loc15_);
                                             if(_loc19_)
                                             {
                                                break loop20;
                                             }
                                          }
                                          §§push(§§pop() <= §§pop());
                                          if(!(_loc18_ || Boolean(param2)))
                                          {
                                             break loop17;
                                          }
                                       }
                                       if(§§pop())
                                       {
                                          §§push(_loc17_);
                                          if(!(_loc19_ && Boolean(param1)))
                                          {
                                             break;
                                          }
                                          break loop19;
                                       }
                                       §§push(false);
                                       break loop17;
                                    }
                                    §§push(_loc15_);
                                    break;
                                 }
                              }
                              break loop20;
                           }
                        }
                        §§push(Number(§§pop()));
                        break loop16;
                     }
                     §§goto(addr0425);
                  }
                  return §§pop();
               }
               _loc17_ = §§pop();
               if(!(_loc19_ && Boolean(param3)))
               {
                  param2[0] = _loc17_;
                  §§push(param3);
                  §§push(_loc9_);
                  if(_loc18_ || Boolean(param1))
                  {
                     §§push(_loc17_);
                     if(!(_loc19_ && Boolean(param3)))
                     {
                        §§push(§§pop() * _loc12_);
                     }
                     §§push(§§pop() + §§pop());
                  }
                  §§pop().x = §§pop();
               }
               §§push(param3);
               §§push(_loc10_);
               if(_loc18_)
               {
                  §§push(_loc17_);
                  if(_loc18_)
                  {
                     §§push(§§pop() * _loc13_);
                  }
                  §§push(§§pop() + §§pop());
               }
               §§pop().y = §§pop();
               param3.Normalize();
               §§push(true);
               if(!(_loc19_ && Boolean(param3)))
               {
                  addr0425:
                  return §§pop();
               }
               break loop17;
            }
            §§goto(addr0334);
         }
         while(true)
         {
            §§push(_loc10_);
            §§push(_loc10_);
            if(!_loc19_)
            {
               §§push(§§pop() + §§pop() * §§pop());
               if(_loc19_)
               {
                  break;
               }
               §§push(this.m_radius);
               §§push(this.m_radius);
            }
            §§push(§§pop() * §§pop());
            if(!(_loc19_ && Boolean(param2)))
            {
               §§push(§§pop() - §§pop());
               if(!_loc19_)
               {
                  §§push(Number(§§pop()));
               }
               break;
            }
            break loop4;
         }
         var _temp_11:* = §§pop();
         §§push(_temp_11);
         §§push(_temp_11);
         break loop4;
      }
      
      override public function ComputeAABB(param1:b2AABB, param2:b2XForm) : void
      {
         §§push(false);
         var _loc6_:Boolean = true;
         var _loc7_:* = §§pop();
         var _loc3_:b2Mat22 = param2.R;
         §§push(param2.position.x);
         if(!_loc7_)
         {
            loop0:
            while(true)
            {
               while(true)
               {
                  §§push(_loc3_.col1.x);
                  if(!_loc7_)
                  {
                     §§push(this.m_localPosition.x);
                     if(!(_loc6_ || Boolean(param1)))
                     {
                        break;
                     }
                     §§push(§§pop() * §§pop());
                     if(!_loc6_)
                     {
                        break loop0;
                     }
                  }
                  §§push(_loc3_.col2.x);
                  if(_loc6_ || Boolean(param1))
                  {
                     break;
                  }
                  addr0067:
                  §§push(§§pop() + §§pop());
                  break loop0;
               }
               §§goto(addr0067);
            }
            §§push(§§pop() + §§pop());
            if(_loc6_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc4_:* = §§pop();
         while(true)
         {
            §§push(param2.position.y);
            if(_loc6_)
            {
               loop3:
               while(true)
               {
                  while(true)
                  {
                     §§push(_loc3_.col1.y);
                     if(!_loc7_)
                     {
                        §§push(this.m_localPosition.x);
                        if(_loc7_ && Boolean(param2))
                        {
                           break;
                        }
                        §§push(§§pop() * §§pop());
                        if(!_loc6_)
                        {
                           break loop3;
                        }
                     }
                     §§push(_loc3_.col2.y);
                     if(!_loc7_)
                     {
                        break;
                     }
                     addr00c0:
                     §§push(§§pop() + §§pop());
                     break loop3;
                  }
                  §§goto(addr00c0);
               }
               §§push(§§pop() + §§pop());
               if(_loc7_ && Boolean(_loc3_))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc5_:* = §§pop();
         if(!(_loc7_ && Boolean(_loc3_)))
         {
            while(true)
            {
               §§push(param1.lowerBound);
               §§push(_loc4_);
               if(_loc6_ || Boolean(param1))
               {
                  §§push(this.m_radius);
                  if(!(_loc6_ || Boolean(this)))
                  {
                     break;
                  }
                  §§push(§§pop() - §§pop());
               }
               §§push(_loc5_);
               if(!_loc7_)
               {
                  break;
               }
               addr0114:
               §§pop().Set(§§pop(),§§pop());
               if(!_loc7_)
               {
                  while(true)
                  {
                     §§push(param1.upperBound);
                     §§push(_loc4_);
                     if(_loc6_ || Boolean(this))
                     {
                        §§push(this.m_radius);
                        if(_loc7_ && Boolean(this))
                        {
                           break;
                        }
                        §§push(§§pop() + §§pop());
                     }
                     §§push(_loc5_);
                     if(!(_loc7_ && Boolean(_loc3_)))
                     {
                        §§push(§§pop() + this.m_radius);
                     }
                     break;
                  }
                  §§pop().Set(§§pop(),§§pop());
               }
            }
            §§goto(addr0114);
         }
      }
      
      override public function ComputeSweptAABB(param1:b2AABB, param2:b2XForm, param3:b2XForm) : void
      {
         §§push(false);
         var _loc9_:Boolean = true;
         var _loc10_:* = §§pop();
         var _loc4_:b2Mat22 = null;
         _loc4_ = param2.R;
         while(true)
         {
            §§push(param2.position.x);
            if(_loc9_ || Boolean(param1))
            {
               loop1:
               while(true)
               {
                  while(true)
                  {
                     §§push(_loc4_.col1.x);
                     if(_loc9_)
                     {
                        §§push(this.m_localPosition.x);
                        if(!_loc9_)
                        {
                           break;
                        }
                        §§push(§§pop() * §§pop());
                        if(!_loc9_)
                        {
                           break loop1;
                        }
                     }
                     §§push(_loc4_.col2.x);
                     if(_loc9_ || Boolean(param2))
                     {
                        break;
                     }
                     addr006f:
                     §§push(§§pop() + §§pop());
                     break loop1;
                  }
                  §§goto(addr006f);
               }
               §§push(§§pop() + §§pop());
               if(_loc10_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc5_:* = §§pop();
         while(true)
         {
            §§push(param2.position.y);
            if(!(_loc10_ && Boolean(param3)))
            {
               §§push(_loc4_.col1.y);
               if(_loc9_)
               {
                  loop4:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(this.m_localPosition.x);
                        if(!(_loc10_ && Boolean(param3)))
                        {
                           §§push(§§pop() * §§pop());
                           if(_loc10_ && Boolean(this))
                           {
                              break;
                           }
                           §§push(_loc4_.col2.y);
                           if(_loc10_ && Boolean(param2))
                           {
                              break loop4;
                           }
                        }
                        §§push(§§pop() * this.m_localPosition.y);
                        break loop4;
                     }
                  }
                  §§push(§§pop() + §§pop());
                  break loop5;
               }
               §§push(§§pop() + §§pop());
               if(_loc10_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc6_:* = §§pop();
         _loc4_ = param3.R;
         while(true)
         {
            §§push(param3.position.x);
            if(!_loc10_)
            {
               §§push(_loc4_.col1.x);
               if(_loc9_)
               {
                  loop7:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(this.m_localPosition.x);
                        if(_loc9_ || Boolean(this))
                        {
                           §§push(§§pop() * §§pop());
                           if(_loc10_ && Boolean(param2))
                           {
                              break;
                           }
                           §§push(_loc4_.col2.x);
                           if(!_loc9_)
                           {
                              break loop7;
                           }
                        }
                        §§push(§§pop() * this.m_localPosition.y);
                        break loop7;
                     }
                  }
                  §§push(§§pop() + §§pop());
                  break loop8;
               }
               §§push(§§pop() + §§pop());
               if(!(_loc9_ || Boolean(param3)))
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
            §§push(param3.position.y);
            if(!_loc10_)
            {
               loop10:
               while(true)
               {
                  while(true)
                  {
                     §§push(_loc4_.col1.y);
                     if(_loc9_)
                     {
                        §§push(this.m_localPosition.x);
                        if(_loc10_ && Boolean(param2))
                        {
                           break;
                        }
                        §§push(§§pop() * §§pop());
                        if(_loc10_)
                        {
                           break loop10;
                        }
                     }
                     §§push(_loc4_.col2.y);
                     if(_loc9_ || Boolean(param3))
                     {
                        §§push(§§pop() * this.m_localPosition.y);
                     }
                     break;
                  }
                  §§push(§§pop() + §§pop());
                  break;
               }
               §§push(§§pop() + §§pop());
               if(_loc10_)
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
            if(_loc9_ || Boolean(param1))
            {
               loop13:
               while(true)
               {
                  loop14:
                  while(true)
                  {
                     loop17:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(param1.lowerBound);
                           if(!_loc10_)
                           {
                              §§push(_loc5_);
                              if(!(_loc9_ || Boolean(param3)))
                              {
                                 break;
                              }
                              §§push(_loc7_);
                              if(_loc10_ && Boolean(param3))
                              {
                                 break loop17;
                              }
                              if(§§pop() >= §§pop())
                              {
                                 §§push(_loc7_);
                                 if(_loc9_ || Boolean(param1))
                                 {
                                    break loop13;
                                 }
                                 break loop14;
                              }
                           }
                           §§push(_loc5_);
                           if(_loc10_)
                           {
                              break loop13;
                           }
                           §§goto(addr0209);
                           §§push(§§pop());
                        }
                        §§goto(addr0214);
                     }
                     §§goto(addr0246);
                  }
                  §§push(_loc6_);
                  if(!_loc10_)
                  {
                     §§goto(addr0233);
                  }
                  else
                  {
                     §§goto(addr0240);
                  }
               }
               addr0209:
               §§push(§§pop() - this.m_radius);
               if(!_loc9_)
               {
                  break loop14;
               }
               addr0214:
               §§push(_loc6_);
               if(_loc9_ || Boolean(param1))
               {
                  if(§§pop() < _loc8_)
                  {
                     break loop14;
                  }
                  addr0246:
                  §§push(_loc8_);
                  if(!_loc10_)
                  {
                     addr0241:
                     addr0240:
                     §§push(§§pop() - this.m_radius);
                  }
                  §§pop().Set(§§pop(),§§pop());
                  if(_loc9_ || Boolean(param3))
                  {
                     loop15:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(param1.upperBound);
                           if(!_loc10_)
                           {
                              §§push(_loc5_);
                              if(!(_loc9_ || Boolean(param3)))
                              {
                                 break;
                              }
                              if(§§pop() <= _loc7_)
                              {
                                 §§push(_loc7_);
                                 break loop15;
                              }
                           }
                           §§push(_loc5_);
                           if(_loc9_ || Boolean(param3))
                           {
                              break;
                           }
                           break loop15;
                        }
                        §§goto(addr0290);
                     }
                     §§pop().Set(§§pop() + this.m_radius,(_loc6_ > _loc8_ ? _loc6_ : _loc8_) + this.m_radius);
                     addr0290:
                  }
                  break;
               }
               addr0233:
               §§goto(addr0241);
               §§push(§§pop());
            }
            continue loop15;
         }
      }
      
      override public function ComputeMass(param1:b2MassData) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               loop1:
               while(true)
               {
                  while(true)
                  {
                     §§push(param1);
                     §§push(m_density * b2Settings.b2_pi);
                     if(_loc2_)
                     {
                        §§push(this.m_radius);
                        if(_loc3_ && Boolean(_loc3_))
                        {
                           break;
                        }
                        §§push(§§pop() * §§pop());
                        if(_loc3_ && Boolean(param1))
                        {
                           break loop1;
                        }
                     }
                     §§push(this.m_radius);
                     break;
                  }
                  §§push(§§pop() * §§pop());
                  break;
               }
               §§pop().mass = §§pop();
               if(_loc3_ && _loc2_)
               {
                  break;
               }
            }
            param1.center.SetV(this.m_localPosition);
            if(!_loc3_)
            {
               break;
            }
            §§goto(addr012c);
         }
         §§push(param1);
         §§push(param1.mass);
         if(!_loc3_)
         {
            loop3:
            while(true)
            {
               while(true)
               {
                  §§push(0.5);
                  if(_loc2_ || _loc2_)
                  {
                     §§push(this.m_radius);
                     if(!(_loc2_ || _loc2_))
                     {
                        break;
                     }
                     §§push(§§pop() * §§pop());
                     if(!(_loc2_ || Boolean(this)))
                     {
                        break loop3;
                     }
                  }
                  §§push(this.m_radius);
                  if(!(_loc3_ && _loc2_))
                  {
                     break;
                  }
                  addr0127:
                  §§push(§§pop() + §§pop());
                  break loop3;
               }
               §§push(§§pop() * §§pop());
               if(!_loc2_)
               {
                  break;
               }
               loop5:
               while(true)
               {
                  loop6:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(this.m_localPosition.x);
                        if(!(_loc3_ && Boolean(_loc3_)))
                        {
                           §§push(this.m_localPosition);
                           if(_loc3_ && _loc2_)
                           {
                              break;
                           }
                           §§push(§§pop().x);
                           if(_loc3_)
                           {
                              break loop6;
                           }
                           §§push(§§pop() * §§pop());
                           if(!(_loc2_ || _loc2_))
                           {
                              break loop5;
                           }
                        }
                        §§push(this.m_localPosition);
                        break;
                     }
                     §§push(§§pop().y);
                     if(!_loc3_)
                     {
                        break;
                     }
                     §§goto(addr0126);
                  }
                  addr0126:
                  §§push(§§pop() + §§pop() * this.m_localPosition.y);
                  break;
               }
               §§goto(addr0127);
            }
         }
         §§pop().I = §§pop();
         addr012c:
      }
      
      public function GetLocalPosition() : b2Vec2
      {
         return this.m_localPosition;
      }
      
      public function GetRadius() : Number
      {
         return this.m_radius;
      }
      
      override public function UpdateSweepRadius(param1:b2Vec2) : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         while(true)
         {
            §§push(this.m_localPosition.x);
            if(!_loc5_)
            {
               §§push(§§pop() - param1.x);
               if(!(_loc4_ || Boolean(_loc2_)))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc2_:* = §§pop();
         while(true)
         {
            §§push(this.m_localPosition.y);
            if(_loc4_ || Boolean(this))
            {
               §§push(§§pop() - param1.y);
               if(!_loc4_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc3_:* = §§pop();
         if(_loc4_)
         {
            _loc2_ = Math.sqrt(_loc2_ * _loc2_ + _loc3_ * _loc3_);
            if(!_loc5_)
            {
               §§push(§§findproperty(m_sweepRadius));
               §§push(_loc2_);
               if(_loc4_ || Boolean(this))
               {
                  while(true)
                  {
                     §§push(this.m_radius);
                     if(!(_loc5_ && Boolean(_loc2_)))
                     {
                        §§push(§§pop() + §§pop());
                        if(_loc5_)
                        {
                           break;
                        }
                        §§push(b2Settings.b2_toiSlop);
                     }
                     §§push(§§pop() - §§pop());
                     break;
                  }
               }
               §§pop().m_sweepRadius = §§pop();
            }
         }
      }
   }
}

