package Box2D.Common.Math
{
   public class b2Math
   {
      
      public static const b2Vec2_zero:b2Vec2;
      
      public static const b2Mat22_identity:b2Mat22;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      while(true)
      {
         if(_loc1_)
         {
            b2Vec2_zero = new b2Vec2(0,0);
            if(!(_loc1_ || Boolean(_loc2_)))
            {
               break;
            }
         }
         b2Mat22_identity = new b2Mat22(0,new b2Vec2(1,0),new b2Vec2(0,1));
         if(!(_loc2_ && Boolean(_loc2_)))
         {
            break;
         }
         §§goto(addr0082);
      }
      
      public static const b2XForm_identity:b2XForm = new b2XForm(b2Vec2_zero,b2Mat22_identity);
      
      addr0082:
      
      public function b2Math()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_ || _loc1_)
         {
            super();
         }
      }
      
      public static function b2IsValid(param1:Number) : Boolean
      {
         return isFinite(param1);
      }
      
      public static function b2Dot(param1:b2Vec2, param2:b2Vec2) : Number
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         §§push(param1.x);
         if(!(_loc3_ && Boolean(param1)))
         {
            loop0:
            while(true)
            {
               while(true)
               {
                  §§push(param2.x);
                  if(_loc4_)
                  {
                     §§push(§§pop() * §§pop());
                     if(_loc3_)
                     {
                        break;
                     }
                     §§push(param1.y);
                     if(!_loc4_)
                     {
                        break loop0;
                     }
                  }
                  §§push(§§pop() * param2.y);
                  break loop0;
               }
            }
            return §§pop() + §§pop();
         }
      }
      
      public static function b2CrossVV(param1:b2Vec2, param2:b2Vec2) : Number
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               §§push(param1.x);
               if(_loc3_ || _loc3_)
               {
                  §§push(param2.y);
                  if(!(_loc3_ || Boolean(param2)))
                  {
                     break;
                  }
                  §§push(§§pop() * §§pop());
                  if(_loc4_)
                  {
                     break loop0;
                  }
               }
               §§push(param1.y);
               if(_loc3_)
               {
                  break;
               }
               addr0060:
               §§push(§§pop() - §§pop());
               break loop0;
            }
            §§goto(addr0060);
         }
         return §§pop();
      }
      
      public static function b2CrossVF(param1:b2Vec2, param2:Number) : b2Vec2
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         loop0:
         while(true)
         {
            §§push(§§findproperty(b2Vec2));
            §§push(param2);
            if(_loc4_)
            {
               §§push(param1.y);
               if(!(_loc4_ || Boolean(b2Math)))
               {
                  break;
               }
               §§push(§§pop() * §§pop());
            }
            while(true)
            {
               §§push(param2);
               if(!_loc5_)
               {
                  break loop0;
               }
               addr0058:
               §§push(§§pop() * param1.x);
               break;
            }
            §§goto(addr005c);
         }
         §§push(-§§pop());
         if(_loc4_)
         {
            §§goto(addr0058);
         }
         addr005c:
         return new §§pop().b2Vec2(§§pop(),§§pop());
      }
      
      public static function b2CrossFV(param1:Number, param2:b2Vec2) : b2Vec2
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            §§push(§§findproperty(b2Vec2));
            §§push(param1);
            if(!_loc4_)
            {
               §§push(-§§pop());
               if(!(_loc5_ || Boolean(b2Math)))
               {
                  break;
               }
            }
            while(true)
            {
               addr005e:
               §§push(param2.y);
               if(_loc5_)
               {
                  §§push(§§pop() * §§pop());
                  break loop0;
               }
               §§push(§§pop() * param2.x);
               break;
            }
            §§goto(addr0062);
         }
         §§push(param1);
         if(_loc5_ || Boolean(_loc3_))
         {
            §§goto(addr005e);
         }
         addr0062:
         return new §§pop().b2Vec2(§§pop(),§§pop());
      }
      
      public static function b2MulMV(param1:b2Mat22, param2:b2Vec2) : b2Vec2
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               §§push(§§findproperty(b2Vec2));
               §§push(param1.col1.x);
               if(!_loc4_)
               {
                  §§push(param2.x);
                  if(_loc4_ && Boolean(b2Math))
                  {
                     break;
                  }
                  §§push(§§pop() * §§pop());
                  if(_loc4_ && Boolean(param2))
                  {
                     break loop0;
                  }
               }
               while(true)
               {
                  addr009f:
                  §§push(param1.col2.x);
                  if(_loc5_ || Boolean(param2))
                  {
                     §§push(param2.y);
                     if(!(_loc4_ && Boolean(param2)))
                     {
                        §§push(§§pop() * §§pop());
                        if(_loc5_)
                        {
                           §§push(§§pop() + §§pop());
                           break loop0;
                        }
                        break loop1;
                     }
                     addr00c4:
                     §§push(§§pop() + §§pop());
                     break;
                  }
                  §§push(param1.col2.y);
                  if(!(_loc4_ && Boolean(b2Math)))
                  {
                     §§push(§§pop() * param2.y);
                  }
                  §§goto(addr00c4);
               }
               §§goto(addr00c5);
            }
            while(true)
            {
               §§push(param2.x);
               if(!_loc4_)
               {
                  §§push(§§pop() * §§pop());
                  if(_loc4_ && Boolean(b2Math))
                  {
                     break;
                  }
                  §§goto(addr009f);
               }
               §§goto(addr00c4);
            }
            §§goto(addr00c5);
         }
         §§push(param1.col1.y);
         if(_loc5_)
         {
            break loop1;
         }
         addr00c5:
         return new §§pop().b2Vec2(§§pop(),§§pop());
      }
      
      public static function b2MulTMV(param1:b2Mat22, param2:b2Vec2) : b2Vec2
      {
         return new b2Vec2(b2Dot(param2,param1.col1),b2Dot(param2,param1.col2));
      }
      
      public static function b2MulX(param1:b2XForm, param2:b2Vec2) : b2Vec2
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc3_:b2Vec2 = null;
         _loc3_ = b2MulMV(param1.R,param2);
         if(_loc5_ || Boolean(b2Math))
         {
            §§push(_loc3_);
            §§push(_loc3_.x);
            if(_loc5_)
            {
               §§push(§§pop() + param1.position.x);
            }
            §§pop().x = §§pop();
            if(_loc5_)
            {
               §§push(_loc3_);
               §§push(_loc3_.y);
               if(_loc5_ || Boolean(b2Math))
               {
                  §§push(§§pop() + param1.position.y);
               }
               §§pop().y = §§pop();
            }
         }
         return _loc3_;
      }
      
      public static function b2MulXT(param1:b2XForm, param2:b2Vec2) : b2Vec2
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc3_:b2Vec2 = null;
         var _loc4_:* = NaN;
         _loc3_ = SubtractVV(param2,param1.position);
         while(true)
         {
            if(!_loc5_)
            {
               while(true)
               {
                  §§push(_loc3_.x);
                  if(!(_loc5_ && Boolean(param2)))
                  {
                     §§push(param1.R.col1.x);
                     if(!(_loc5_ && Boolean(b2Math)))
                     {
                        §§push(§§pop() * §§pop());
                        if(_loc5_)
                        {
                           break;
                        }
                        §§push(_loc3_.y);
                        if(_loc6_ || Boolean(b2Math))
                        {
                           §§push(§§pop() * param1.R.col1.y);
                        }
                     }
                     §§push(§§pop() + §§pop());
                     if(!_loc6_)
                     {
                        break;
                     }
                  }
                  §§push(Number(§§pop()));
                  break;
               }
               _loc4_ = §§pop();
               if(!(_loc6_ || Boolean(param2)))
               {
                  break;
               }
            }
            §§push(_loc3_);
            §§push(_loc3_.x);
            if(_loc6_ || Boolean(param2))
            {
               loop2:
               while(true)
               {
                  while(true)
                  {
                     §§push(param1.R.col2.x);
                     if(!(_loc5_ && Boolean(param1)))
                     {
                        §§push(§§pop() * §§pop());
                        if(!(_loc6_ || Boolean(_loc3_)))
                        {
                           break;
                        }
                        §§push(_loc3_.y);
                        if(_loc5_ && Boolean(b2Math))
                        {
                           break loop2;
                        }
                     }
                     §§push(§§pop() * param1.R.col2.y);
                     break loop2;
                  }
               }
               §§push(§§pop() + §§pop());
               break loop3;
            }
            §§pop().y = §§pop();
            if(_loc6_ || Boolean(param2))
            {
               _loc3_.x = _loc4_;
            }
            break;
         }
         return _loc3_;
      }
      
      public static function AddVV(param1:b2Vec2, param2:b2Vec2) : b2Vec2
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         while(true)
         {
            §§push(§§findproperty(b2Vec2));
            §§push(param1.x);
            if(_loc5_ || Boolean(_loc3_))
            {
               §§push(param2.x);
               if(!(_loc5_ || Boolean(param1)))
               {
                  break;
               }
               §§push(§§pop() + §§pop());
            }
            §§push(param1.y);
            if(_loc5_)
            {
               §§push(§§pop() + param2.y);
            }
            break;
         }
         return new §§pop().b2Vec2(§§pop(),§§pop());
      }
      
      public static function SubtractVV(param1:b2Vec2, param2:b2Vec2) : b2Vec2
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         while(true)
         {
            §§push(§§findproperty(b2Vec2));
            §§push(param1.x);
            if(!(_loc4_ && Boolean(param2)))
            {
               §§push(param2.x);
               if(_loc4_)
               {
                  break;
               }
               §§push(§§pop() - §§pop());
            }
            §§push(param1.y);
            if(_loc5_ || Boolean(b2Math))
            {
               §§push(§§pop() - param2.y);
            }
            break;
         }
         return new §§pop().b2Vec2(§§pop(),§§pop());
      }
      
      public static function b2Distance(param1:b2Vec2, param2:b2Vec2) : Number
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         while(true)
         {
            §§push(param1.x);
            if(_loc6_)
            {
               §§push(§§pop() - param2.x);
               if(_loc5_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc3_:* = §§pop();
         §§push(param1.y);
         if(_loc6_ || Boolean(param2))
         {
            §§push(§§pop() - param2.y);
            if(_loc6_ || Boolean(_loc3_))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc4_:* = §§pop();
         return Math.sqrt(_loc3_ * _loc3_ + _loc4_ * _loc4_);
      }
      
      public static function b2DistanceSquared(param1:b2Vec2, param2:b2Vec2) : Number
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         §§push(param1.x);
         if(_loc6_ || Boolean(b2Math))
         {
            §§push(§§pop() - param2.x);
            if(!_loc5_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc3_:* = §§pop();
         §§push(param1.y);
         if(!_loc5_)
         {
            §§push(§§pop() - param2.y);
            if(_loc6_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc4_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               §§push(_loc3_);
               if(_loc6_ || Boolean(param1))
               {
                  §§push(_loc3_);
                  if(!(_loc6_ || Boolean(param2)))
                  {
                     break;
                  }
                  §§push(§§pop() * §§pop());
                  if(_loc5_)
                  {
                     break loop0;
                  }
               }
               §§push(_loc4_);
               if(!_loc5_)
               {
                  break;
               }
               addr0090:
               §§push(§§pop() + §§pop());
               break loop0;
            }
            §§goto(addr0090);
         }
         return §§pop();
      }
      
      public static function MulFV(param1:Number, param2:b2Vec2) : b2Vec2
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         while(true)
         {
            §§push(§§findproperty(b2Vec2));
            §§push(param1);
            if(!_loc5_)
            {
               §§push(param2.x);
               if(!(_loc4_ || Boolean(param2)))
               {
                  break;
               }
               §§push(§§pop() * §§pop());
            }
            §§push(param1);
            if(_loc4_ || Boolean(b2Math))
            {
               §§push(§§pop() * param2.y);
            }
            break;
         }
         return new §§pop().b2Vec2(§§pop(),§§pop());
      }
      
      public static function AddMM(param1:b2Mat22, param2:b2Mat22) : b2Mat22
      {
         return new b2Mat22(0,AddVV(param1.col1,param2.col1),AddVV(param1.col2,param2.col2));
      }
      
      public static function b2MulMM(param1:b2Mat22, param2:b2Mat22) : b2Mat22
      {
         return new b2Mat22(0,b2MulMV(param1,param2.col1),b2MulMV(param1,param2.col2));
      }
      
      public static function b2MulTMM(param1:b2Mat22, param2:b2Mat22) : b2Mat22
      {
         var _loc3_:b2Vec2 = new b2Vec2(b2Dot(param1.col1,param2.col1),b2Dot(param1.col2,param2.col1));
         var _loc4_:b2Vec2 = new b2Vec2(b2Dot(param1.col1,param2.col2),b2Dot(param1.col2,param2.col2));
         return new b2Mat22(0,_loc3_,_loc4_);
      }
      
      public static function b2Abs(param1:Number) : Number
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  if(_loc2_)
                  {
                     §§push(param1);
                     if(_loc3_ && _loc2_)
                     {
                        break;
                     }
                     if(§§pop() <= 0)
                     {
                        §§push(param1);
                        if(!_loc3_)
                        {
                           break loop1;
                        }
                        §§goto(addr0068);
                     }
                  }
                  §§push(param1);
                  if(!_loc3_)
                  {
                     break;
                  }
                  break loop0;
               }
               §§push(Number(§§pop()));
               if(!_loc3_)
               {
                  break loop0;
               }
               break;
            }
            §§push(-§§pop());
            if(_loc2_ || Boolean(param1))
            {
               addr0068:
               return Number(§§pop());
            }
            break;
         }
         return §§pop();
      }
      
      public static function b2AbsV(param1:b2Vec2) : b2Vec2
      {
         return new b2Vec2(b2Abs(param1.x),b2Abs(param1.y));
      }
      
      public static function b2AbsM(param1:b2Mat22) : b2Mat22
      {
         return new b2Mat22(0,b2AbsV(param1.col1),b2AbsV(param1.col2));
      }
      
      public static function b2Min(param1:Number, param2:Number) : Number
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         while(true)
         {
            if(_loc3_)
            {
               §§push(param1);
               if(!(_loc3_ || Boolean(param1)))
               {
                  break;
               }
               if(§§pop() >= param2)
               {
                  §§push(param2);
                  if(_loc3_)
                  {
                     §§push(Number(§§pop()));
                  }
                  break;
               }
            }
            §§push(param1);
            if(_loc3_ || Boolean(param2))
            {
               §§push(Number(§§pop()));
               if(!_loc3_)
               {
                  break;
               }
            }
            break;
         }
         return §§pop();
      }
      
      public static function b2MinV(param1:b2Vec2, param2:b2Vec2) : b2Vec2
      {
         return new b2Vec2(b2Min(param1.x,param2.x),b2Min(param1.y,param2.y));
      }
      
      public static function b2Max(param1:Number, param2:Number) : Number
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(!(_loc3_ && Boolean(b2Math)))
               {
                  §§push(param1);
                  if(!(_loc4_ || Boolean(b2Math)))
                  {
                     break;
                  }
                  if(§§pop() <= param2)
                  {
                     §§push(param2);
                     if(!_loc3_)
                     {
                        §§push(Number(§§pop()));
                     }
                     break loop0;
                  }
               }
               §§push(param1);
               if(!(_loc3_ && Boolean(param2)))
               {
                  §§push(Number(§§pop()));
                  if(!_loc3_)
                  {
                     break;
                  }
               }
               break loop0;
            }
            break;
         }
         return §§pop();
      }
      
      public static function b2MaxV(param1:b2Vec2, param2:b2Vec2) : b2Vec2
      {
         return new b2Vec2(b2Max(param1.x,param2.x),b2Max(param1.y,param2.y));
      }
      
      public static function b2Clamp(param1:Number, param2:Number, param3:Number) : Number
      {
         return b2Max(param2,b2Min(param1,param3));
      }
      
      public static function b2ClampV(param1:b2Vec2, param2:b2Vec2, param3:b2Vec2) : b2Vec2
      {
         return b2MaxV(param2,b2MinV(param1,param3));
      }
      
      public static function b2Swap(param1:Array, param2:Array) : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         var _loc3_:* = param1[0];
         if(_loc4_ || Boolean(param2))
         {
            loop0:
            while(true)
            {
               while(true)
               {
                  §§push(param1);
                  if(_loc4_ || Boolean(param1))
                  {
                     §§push(0);
                     if(_loc5_)
                     {
                        break;
                     }
                     §§pop()[§§pop()] = param2[0];
                     if(_loc5_ && Boolean(param2))
                     {
                        break loop0;
                     }
                     §§push(param2);
                  }
                  §§push(0);
                  break;
               }
               §§pop()[§§pop()] = _loc3_;
               break;
            }
         }
         break loop0;
      }
      
      public static function b2Random() : Number
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         §§push(Math.random() * 2);
         if(!(_loc1_ && _loc2_))
         {
            return §§pop() - 1;
         }
      }
      
      public static function b2RandomRange(param1:Number, param2:Number) : Number
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         var _loc3_:* = Math.random();
         loop0:
         while(true)
         {
            if(!(_loc5_ && Boolean(param2)))
            {
               loop1:
               while(true)
               {
                  §§push(param2);
                  if(_loc4_ || Boolean(param2))
                  {
                     while(true)
                     {
                        §§push(param1);
                        if(_loc4_ || Boolean(_loc3_))
                        {
                           §§push(§§pop() - §§pop());
                           if(_loc5_ && Boolean(_loc3_))
                           {
                              break loop1;
                           }
                           §§push(_loc3_);
                           if(!_loc4_)
                           {
                              break;
                           }
                        }
                        §§push(§§pop() * §§pop());
                        if(_loc4_ || Boolean(b2Math))
                        {
                           §§push(param1);
                           break;
                        }
                     }
                     §§push(§§pop() + §§pop());
                     if(_loc5_ && Boolean(param1))
                     {
                        break loop0;
                     }
                  }
                  §§push(Number(§§pop()));
                  if(_loc4_)
                  {
                     break;
                  }
                  break loop0;
               }
               _loc3_ = §§pop();
            }
            return _loc3_;
         }
         return §§pop();
      }
      
      public static function b2NextPowerOfTwo(param1:uint) : uint
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  while(true)
                  {
                     loop6:
                     while(true)
                     {
                        loop9:
                        while(true)
                        {
                           loop10:
                           while(true)
                           {
                              while(true)
                              {
                                 if(!(_loc3_ && _loc2_))
                                 {
                                    §§push(param1);
                                    §§push(param1);
                                    if(_loc3_ && Boolean(param1))
                                    {
                                       break loop9;
                                    }
                                    §§push(1);
                                    if(_loc3_ && Boolean(_loc3_))
                                    {
                                       break;
                                    }
                                    §§push(§§pop() >> §§pop());
                                    if(_loc3_ && _loc2_)
                                    {
                                       break loop10;
                                    }
                                    §§push(2147483647);
                                    if(!_loc2_)
                                    {
                                       continue loop7;
                                    }
                                    while(true)
                                    {
                                       §§push(§§pop() | §§pop() & §§pop());
                                       if(_loc2_)
                                       {
                                          param1 = uint(§§pop());
                                          if(!_loc2_)
                                          {
                                             break;
                                          }
                                          §§push(param1);
                                          §§push(param1);
                                          if(!(_loc2_ || Boolean(_loc3_)))
                                          {
                                             break loop9;
                                          }
                                          §§push(2);
                                          if(!(_loc2_ || Boolean(param1)))
                                          {
                                             break loop6;
                                          }
                                          §§push(§§pop() >> §§pop());
                                          §§push(1073741823);
                                          if(!(_loc2_ || _loc2_))
                                          {
                                             continue loop7;
                                          }
                                          §§push(§§pop() & §§pop());
                                          if(_loc3_)
                                          {
                                             continue loop4;
                                          }
                                          §§push(§§pop() | §§pop());
                                          if(_loc3_)
                                          {
                                             break loop1;
                                          }
                                       }
                                       param1 = uint(§§pop());
                                       if(!(_loc3_ && Boolean(b2Math)))
                                       {
                                          break;
                                       }
                                       break loop0;
                                    }
                                 }
                                 §§push(param1);
                                 if(_loc2_)
                                 {
                                    §§push(param1);
                                    if(!(_loc3_ && Boolean(b2Math)))
                                    {
                                       §§push(4);
                                       if(_loc3_ && Boolean(param1))
                                       {
                                          break loop6;
                                       }
                                       §§push(§§pop() >> §§pop());
                                       continue loop4;
                                    }
                                 }
                                 else
                                 {
                                    §§goto(addr0104);
                                 }
                                 §§goto(addr0146);
                              }
                              §§goto(addr0119);
                           }
                           §§goto(addr012a);
                        }
                        §§goto(addr010a);
                     }
                     §§goto(addr0148);
                  }
                  loop7:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(§§pop() | §§pop() & §§pop());
                        if(!_loc3_)
                        {
                           param1 = uint(§§pop());
                           if(_loc3_ && Boolean(param1))
                           {
                              break loop0;
                           }
                           §§push(param1);
                           if(!(_loc2_ || Boolean(param1)))
                           {
                              break loop4;
                           }
                           §§push(param1);
                           if(!_loc2_)
                           {
                              break;
                           }
                           §§push(8);
                           if(_loc3_ && _loc2_)
                           {
                              break loop6;
                           }
                           §§push(§§pop() >> §§pop());
                           §§push(16777215);
                           if(!(_loc2_ || Boolean(_loc3_)))
                           {
                              break loop7;
                           }
                           §§push(§§pop() | §§pop() & §§pop());
                           if(_loc3_ && Boolean(b2Math))
                           {
                              break loop1;
                           }
                        }
                        §§push(uint(§§pop()));
                        if(!_loc3_)
                        {
                           param1 = §§pop();
                           if(_loc2_)
                           {
                              break loop0;
                           }
                           §§goto(addr0160);
                        }
                        §§goto(addr0145);
                     }
                     §§goto(addr0146);
                  }
                  §§goto(addr015c);
               }
               while(true)
               {
                  while(true)
                  {
                     §§push(268435455);
                     if(!_loc3_)
                     {
                        break loop3;
                     }
                     §§goto(addr015c);
                  }
                  §§goto(addr0163);
               }
               §§goto(addr015f);
            }
            addr015f:
            param1 = uint(§§pop());
            addr0160:
            §§goto(addr0163);
         }
         addr0163:
         addr0145:
         addr0146:
         addr0148:
         §§push(param1);
         §§push(param1 >> 16);
         if(_loc2_)
         {
            addr015c:
            §§push(§§pop() | §§pop() & 0xFFFF);
            break loop1;
         }
         return §§pop() + §§pop();
      }
      
      public static function b2IsPowerOfTwo(param1:uint) : Boolean
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  if(_loc3_)
                  {
                     §§push(param1);
                     if(!(_loc3_ || Boolean(b2Math)))
                     {
                        break;
                     }
                     §§push(§§pop() > 0);
                     if(!(_loc3_ || Boolean(_loc2_)))
                     {
                        break loop1;
                     }
                     var _temp_3:* = §§pop();
                     §§push(_temp_3);
                     if(!_temp_3)
                     {
                        break loop1;
                     }
                     if(!_loc3_)
                     {
                        break loop0;
                     }
                     §§pop();
                  }
                  §§push(param1);
                  break;
               }
               §§push((§§pop() & param1 - 1) == 0);
               if(!(_loc4_ && _loc3_))
               {
                  break;
               }
               break loop0;
            }
            return Boolean(§§pop());
         }
         return §§pop();
      }
   }
}

