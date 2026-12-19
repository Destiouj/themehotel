package Box2D.Common.Math
{
   public class b2Vec2
   {
      
      public var x:Number;
      
      public var y:Number;
      
      public function b2Vec2(param1:Number = 0, param2:Number = 0)
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(!(_loc3_ && Boolean(param1)))
         {
            super();
            if(!(_loc3_ && _loc3_))
            {
               this.x = param1;
               if(_loc4_)
               {
                  this.y = param2;
               }
            }
         }
      }
      
      public static function Make(param1:Number, param2:Number) : b2Vec2
      {
         return new b2Vec2(param1,param2);
      }
      
      public function SetZero() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(_loc1_)
            {
               this.x = 0;
               if(!_loc1_)
               {
                  break;
               }
            }
            this.y = 0;
            break;
         }
      }
      
      public function Set(param1:Number = 0, param2:Number = 0) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         while(true)
         {
            if(_loc3_)
            {
               this.x = param1;
               if(!(_loc3_ || Boolean(param2)))
               {
                  break;
               }
            }
            this.y = param2;
            break;
         }
      }
      
      public function SetV(param1:b2Vec2) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(!_loc2_)
            {
               this.x = param1.x;
               if(_loc2_)
               {
                  break;
               }
            }
            this.y = param1.y;
            break;
         }
      }
      
      public function Negative() : b2Vec2
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         §§push(§§findproperty(b2Vec2));
         §§push(this.x);
         if(_loc2_)
         {
            §§push(-§§pop());
         }
         §§push(this.y);
         if(!_loc1_)
         {
            §§push(-§§pop());
         }
         return new §§pop().b2Vec2(§§pop(),§§pop());
      }
      
      public function Copy() : b2Vec2
      {
         return new b2Vec2(this.x,this.y);
      }
      
      public function Add(param1:b2Vec2) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            §§push(this);
            §§push(this.x);
            if(_loc2_)
            {
               §§push(§§pop() + param1.x);
            }
            §§pop().x = §§pop();
            if(!_loc3_)
            {
               §§push(this);
               §§push(this.y);
               if(!_loc3_)
               {
                  §§push(§§pop() + param1.y);
               }
               §§pop().y = §§pop();
            }
         }
      }
      
      public function Subtract(param1:b2Vec2) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc2_ && _loc2_))
            {
               §§push(this);
               §§push(this.x);
               if(_loc3_ || Boolean(this))
               {
                  §§push(§§pop() - param1.x);
               }
               §§pop().x = §§pop();
               if(!(_loc3_ || _loc2_))
               {
                  break;
               }
            }
            §§push(this);
            §§push(this.y);
            if(!_loc2_)
            {
               §§push(§§pop() - param1.y);
            }
            §§pop().y = §§pop();
            break;
         }
      }
      
      public function Multiply(param1:Number) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(!_loc3_)
            {
               §§push(this);
               §§push(this.x);
               if(!(_loc3_ && _loc2_))
               {
                  §§push(§§pop() * param1);
               }
               §§pop().x = §§pop();
               if(_loc3_ && Boolean(_loc3_))
               {
                  break;
               }
            }
            §§push(this);
            §§push(this.y);
            if(_loc2_ || _loc2_)
            {
               §§push(§§pop() * param1);
            }
            §§pop().y = §§pop();
            break;
         }
      }
      
      public function MulM(param1:b2Mat22) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         §§push(this.x);
         if(_loc3_)
         {
            §§push(Number(§§pop()));
         }
         var _loc2_:* = §§pop();
         while(true)
         {
            if(_loc3_ || Boolean(param1))
            {
               loop1:
               while(true)
               {
                  while(true)
                  {
                     §§push(this);
                     §§push(param1.col1.x);
                     if(_loc3_)
                     {
                        §§push(_loc2_);
                        if(!_loc3_)
                        {
                           break;
                        }
                        §§push(§§pop() * §§pop());
                        if(!_loc3_)
                        {
                           break loop1;
                        }
                     }
                     §§push(param1.col2.x);
                     if(!_loc4_)
                     {
                        break;
                     }
                     addr005a:
                     §§push(§§pop() + §§pop());
                     break loop1;
                  }
                  §§goto(addr005a);
               }
               §§pop().x = §§pop();
               if(!_loc3_)
               {
                  break;
               }
            }
            §§push(this);
            §§push(param1.col1.y);
            if(!_loc4_)
            {
               while(true)
               {
                  §§push(_loc2_);
                  if(_loc3_)
                  {
                     §§push(§§pop() * §§pop());
                     if(_loc4_ && Boolean(this))
                     {
                        break;
                     }
                     §§push(param1.col2.y);
                     if(_loc3_ || Boolean(_loc2_))
                     {
                        §§push(§§pop() * this.y);
                     }
                  }
                  §§push(§§pop() + §§pop());
                  break;
               }
            }
            §§pop().y = §§pop();
            break;
         }
      }
      
      public function MulTM(param1:b2Mat22) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         §§push(b2Math.b2Dot(this,param1.col1));
         if(_loc4_ || Boolean(param1))
         {
            §§push(Number(§§pop()));
         }
         var _loc2_:* = §§pop();
         if(_loc4_ || Boolean(param1))
         {
            this.y = b2Math.b2Dot(this,param1.col2);
            if(!(_loc3_ && Boolean(param1)))
            {
               this.x = _loc2_;
            }
         }
      }
      
      public function CrossVF(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         §§push(this.x);
         if(_loc4_)
         {
            §§push(Number(§§pop()));
         }
         var _loc2_:* = §§pop();
         while(true)
         {
            if(_loc4_)
            {
               §§push(this);
               §§push(param1);
               if(!_loc3_)
               {
                  §§push(§§pop() * this.y);
               }
               §§pop().x = §§pop();
               if(!_loc4_)
               {
                  break;
               }
            }
            §§push(this);
            §§push(param1);
            if(_loc4_ || Boolean(_loc2_))
            {
               §§push(-§§pop());
               if(!(_loc3_ && Boolean(param1)))
               {
                  §§push(§§pop() * _loc2_);
               }
            }
            §§pop().y = §§pop();
            break;
         }
      }
      
      public function CrossFV(param1:Number) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         §§push(this.x);
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            §§push(Number(§§pop()));
         }
         var _loc2_:* = §§pop();
         if(_loc3_ || Boolean(_loc2_))
         {
            while(true)
            {
               §§push(this);
               §§push(param1);
               if(_loc3_)
               {
                  §§push(-§§pop());
                  if(_loc4_ && Boolean(this))
                  {
                     break;
                  }
               }
               §§push(§§pop() * this.y);
               break;
            }
            §§pop().x = §§pop();
            if(_loc3_)
            {
               §§push(this);
               §§push(param1);
               if(_loc3_)
               {
                  §§push(§§pop() * _loc2_);
               }
               §§pop().y = §§pop();
            }
         }
      }
      
      public function MinV(param1:b2Vec2) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || _loc2_)
         {
            loop0:
            while(true)
            {
               while(true)
               {
                  §§push(this);
                  if(!_loc2_)
                  {
                     §§push(this.x);
                     if(!_loc3_)
                     {
                        break;
                     }
                     if(§§pop() >= param1.x)
                     {
                        §§push(param1.x);
                        if(!(_loc2_ && Boolean(param1)))
                        {
                           §§push(Number(§§pop()));
                        }
                        break loop0;
                     }
                  }
                  §§push(this.x);
                  if(_loc3_ || Boolean(param1))
                  {
                     break;
                  }
                  break loop0;
               }
               §§push(Number(§§pop()));
               if(_loc3_)
               {
               }
               break;
            }
            §§pop().x = §§pop();
            if(_loc3_ || _loc2_)
            {
               loop2:
               while(true)
               {
                  while(true)
                  {
                     §§push(this);
                     if(_loc3_ || _loc2_)
                     {
                        §§push(this.y);
                        if(!(_loc3_ || Boolean(this)))
                        {
                           break;
                        }
                        if(§§pop() >= param1.y)
                        {
                           §§push(param1.y);
                           if(!_loc2_)
                           {
                              break loop2;
                           }
                           break;
                        }
                     }
                     §§push(this.y);
                     if(!(_loc2_ && _loc3_))
                     {
                        §§push(Number(§§pop()));
                        if(_loc2_)
                        {
                        }
                        break;
                     }
                     break loop2;
                  }
                  §§pop().y = §§pop();
               }
               §§push(Number(§§pop()));
               break loop3;
            }
         }
      }
      
      public function MaxV(param1:b2Vec2) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         loop0:
         while(true)
         {
            if(!(_loc3_ && Boolean(param1)))
            {
               loop1:
               while(true)
               {
                  loop2:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(this);
                        if(!(_loc3_ && _loc2_))
                        {
                           §§push(this.x);
                           if(_loc3_)
                           {
                              break;
                           }
                           if(§§pop() <= param1.x)
                           {
                              §§push(param1.x);
                              if(!(_loc3_ && Boolean(_loc3_)))
                              {
                                 break loop1;
                              }
                              break loop2;
                           }
                        }
                        §§push(this.x);
                        if(!(_loc3_ && Boolean(param1)))
                        {
                           break;
                        }
                        break loop1;
                     }
                     §§push(Number(§§pop()));
                     if(_loc2_ || _loc2_)
                     {
                     }
                     break;
                  }
                  §§pop().x = §§pop();
                  if(!_loc2_)
                  {
                     break loop0;
                  }
               }
               §§push(Number(§§pop()));
               break loop2;
            }
            loop4:
            while(true)
            {
               while(true)
               {
                  §§push(this);
                  if(_loc2_)
                  {
                     §§push(this.y);
                     if(_loc3_ && Boolean(param1))
                     {
                        break loop4;
                     }
                     if(§§pop() <= param1.y)
                     {
                        §§push(param1.y);
                        if(!_loc3_)
                        {
                           break;
                        }
                        break loop4;
                     }
                  }
                  §§push(this.y);
                  if(_loc2_ || _loc2_)
                  {
                     §§push(Number(§§pop()));
                     if(!_loc2_)
                     {
                        break;
                     }
                  }
                  break loop4;
               }
               §§push(Number(§§pop()));
               break;
            }
            §§pop().y = §§pop();
            break;
         }
      }
      
      public function Abs() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  if(!_loc1_)
                  {
                     §§push(this.x);
                     if(_loc1_ && Boolean(this))
                     {
                        break;
                     }
                     §§push(0);
                     if(_loc1_ && Boolean(this))
                     {
                        break loop1;
                     }
                     if(§§pop() < §§pop())
                     {
                        if(!_loc2_)
                        {
                           break loop0;
                        }
                        §§push(this);
                        §§push(this.x);
                        if(!(_loc1_ && _loc1_))
                        {
                           §§push(-§§pop());
                        }
                        §§pop().x = §§pop();
                        if(!_loc2_)
                        {
                           break loop0;
                        }
                     }
                  }
                  §§push(this.y);
                  break;
               }
               §§push(0);
               break;
            }
            if(§§pop() < §§pop())
            {
               if(!(_loc1_ && Boolean(this)))
               {
                  §§push(this);
                  §§push(this.y);
                  if(!(_loc1_ && Boolean(this)))
                  {
                     §§push(-§§pop());
                  }
                  §§pop().y = §§pop();
               }
            }
            break;
         }
      }
      
      public function Length() : Number
      {
         return Math.sqrt(this.x * this.x + this.y * this.y);
      }
      
      public function LengthSquared() : Number
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         §§push(this.x);
         if(_loc1_ || _loc1_)
         {
            loop0:
            while(true)
            {
               while(true)
               {
                  §§push(this.x);
                  if(!(_loc2_ && _loc1_))
                  {
                     §§push(§§pop() * §§pop());
                     if(!_loc1_)
                     {
                        break;
                     }
                     §§push(this.y);
                     if(_loc2_ && Boolean(_loc2_))
                     {
                        break loop0;
                     }
                  }
                  §§push(§§pop() * this.y);
                  break loop0;
               }
            }
            return §§pop() + §§pop();
         }
      }
      
      public function Normalize() : Number
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc1_:Number = Math.sqrt(this.x * this.x + this.y * this.y);
         loop0:
         while(true)
         {
            while(true)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  §§push(_loc1_);
                  if(!(_loc3_ || Boolean(_loc1_)))
                  {
                     break;
                  }
                  if(§§pop() < Number.MIN_VALUE)
                  {
                     if(!(_loc4_ && Boolean(_loc2_)))
                     {
                        §§push(0);
                        if(!(_loc4_ && Boolean(_loc2_)))
                        {
                           return §§pop();
                        }
                        break;
                     }
                  }
               }
               §§push(1 / _loc1_);
               if(_loc3_ || Boolean(_loc1_))
               {
                  break;
               }
               break loop0;
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc2_:* = §§pop();
         while(true)
         {
            if(!(_loc4_ && Boolean(this)))
            {
               §§push(this);
               §§push(this.x);
               if(_loc3_ || _loc3_)
               {
                  §§push(§§pop() * _loc2_);
               }
               §§pop().x = §§pop();
               if(!_loc3_)
               {
                  break;
               }
            }
            §§push(this);
            §§push(this.y);
            if(!(_loc4_ && Boolean(_loc1_)))
            {
               §§push(§§pop() * _loc2_);
            }
            §§pop().y = §§pop();
            break;
         }
         return _loc1_;
      }
      
      public function IsValid() : Boolean
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(!_loc1_)
            {
               §§push(b2Math.b2IsValid(this.x));
               if(_loc1_ && _loc2_)
               {
                  break;
               }
               §§push(Boolean(§§pop()));
               if(_loc1_)
               {
                  break;
               }
               var _temp_3:* = §§pop();
               §§push(_temp_3);
               if(!_temp_3)
               {
                  break;
               }
               if(!_loc2_)
               {
                  break;
               }
               §§pop();
            }
            §§push(b2Math.b2IsValid(this.y));
            if(_loc2_)
            {
               return Boolean(§§pop());
            }
            break;
         }
         return §§pop();
      }
   }
}

