package Box2D.Dynamics.Joints
{
   import Box2D.Common.Math.b2Vec2;
   
   public class b2Jacobian
   {
      
      public var linear1:b2Vec2;
      
      public var angular1:Number;
      
      public var linear2:b2Vec2;
      
      public var angular2:Number;
      
      public function b2Jacobian()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc1_ && _loc2_))
            {
               this.linear1 = new b2Vec2();
               if(!_loc2_)
               {
                  break;
               }
            }
            this.linear2 = new b2Vec2();
            if(_loc2_ || Boolean(this))
            {
               super();
            }
            break;
         }
      }
      
      public function SetZero() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            if(!(_loc1_ && Boolean(this)))
            {
               this.linear1.SetZero();
               while(true)
               {
                  if(!(_loc1_ && _loc2_))
                  {
                     this.angular1 = 0;
                     if(!(_loc2_ || Boolean(this)))
                     {
                        break;
                     }
                  }
                  this.linear2.SetZero();
                  if(_loc2_ || _loc2_)
                  {
                     break;
                  }
                  break loop0;
               }
            }
            this.angular2 = 0;
            break;
         }
      }
      
      public function Set(param1:b2Vec2, param2:Number, param3:b2Vec2, param4:Number) : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(!_loc5_)
               {
                  this.linear1.SetV(param1);
                  if(_loc5_ && Boolean(param1))
                  {
                     break;
                  }
                  this.angular1 = param2;
                  if(!_loc6_)
                  {
                     break loop0;
                  }
               }
               this.linear2.SetV(param3);
               if(!_loc5_)
               {
                  break loop0;
               }
               break;
            }
            return;
         }
         this.angular2 = param4;
         break loop1;
      }
      
      public function Compute(param1:b2Vec2, param2:Number, param3:b2Vec2, param4:Number) : Number
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  §§push(this.linear1.x);
                  if(!(_loc5_ && Boolean(param1)))
                  {
                     §§push(param1.x);
                     if(_loc5_)
                     {
                        break;
                     }
                     §§push(§§pop() * §§pop());
                     if(_loc6_)
                     {
                        §§push(this.linear1.y);
                        §§push(param1.y);
                        if(_loc5_ && Boolean(param3))
                        {
                           break loop1;
                        }
                        §§push(§§pop() + §§pop() * §§pop());
                        if(_loc5_ && Boolean(param1))
                        {
                           break loop0;
                        }
                     }
                  }
                  while(true)
                  {
                     addr00ae:
                     §§push(this.angular1);
                     §§push(param2);
                     if(!(_loc5_ && Boolean(param3)))
                     {
                        §§push(§§pop() * §§pop());
                        break loop2;
                     }
                     §§push(§§pop() * §§pop());
                     §§push(this.linear2.y);
                     if(!(_loc5_ && Boolean(this)))
                     {
                        §§push(§§pop() * param3.y);
                        if(!_loc5_)
                        {
                           break loop1;
                        }
                     }
                     §§goto(addr00f4);
                  }
                  §§goto(addr00f2);
               }
               §§push(§§pop() + §§pop());
               if(_loc6_)
               {
                  §§push(this.linear2.x);
                  if(_loc6_ || Boolean(this))
                  {
                     §§push(param3.x);
                     if(!(_loc6_ || Boolean(this)))
                     {
                        break;
                     }
                     §§goto(addr00ae);
                  }
                  §§goto(addr00f2);
               }
               §§goto(addr00f6);
            }
            §§push(§§pop() + §§pop());
            if(_loc6_ || Boolean(param2))
            {
               §§push(§§pop() + §§pop());
               if(!_loc5_)
               {
                  break;
               }
               §§goto(addr00f6);
            }
            §§goto(addr00f5);
         }
         addr00f6:
         return §§pop() + this.angular2 * param4;
         addr00f5:
         addr00f4:
         addr00f2:
      }
   }
}

