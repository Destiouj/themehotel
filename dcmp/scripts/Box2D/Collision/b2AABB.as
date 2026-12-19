package Box2D.Collision
{
   import Box2D.Common.Math.b2Vec2;
   
   public class b2AABB
   {
      
      public var lowerBound:b2Vec2;
      
      public var upperBound:b2Vec2;
      
      public function b2AABB()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(!_loc1_)
            {
               this.lowerBound = new b2Vec2();
               if(!_loc1_)
               {
                  this.upperBound = new b2Vec2();
                  if(_loc1_)
                  {
                     break;
                  }
               }
            }
            super();
            break;
         }
      }
      
      public function IsValid() : Boolean
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         §§push(this.upperBound.x);
         if(!(_loc4_ && Boolean(_loc3_)))
         {
            §§push(§§pop() - this.lowerBound.x);
            if(_loc5_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc1_:* = §§pop();
         §§push(this.upperBound.y);
         if(_loc5_)
         {
            §§push(§§pop() - this.lowerBound.y);
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc2_:* = §§pop();
         while(true)
         {
            loop1:
            while(true)
            {
               loop6:
               while(true)
               {
                  while(true)
                  {
                     if(!_loc4_)
                     {
                        §§push(_loc1_);
                        if(_loc4_)
                        {
                           break;
                        }
                        §§push(0);
                        if(_loc4_)
                        {
                           break loop6;
                        }
                        §§push(§§pop() >= §§pop());
                        if(!(_loc4_ && Boolean(_loc2_)))
                        {
                           var _temp_11:* = §§pop();
                           §§push(_temp_11);
                           if(!_temp_11)
                           {
                              break loop1;
                           }
                           if(_loc4_ && Boolean(_loc1_))
                           {
                              continue loop4;
                           }
                        }
                        §§pop();
                     }
                     §§push(_loc2_);
                     break;
                  }
                  §§push(0);
                  break;
               }
               §§push(§§pop() >= §§pop());
               if(_loc5_ || Boolean(_loc3_))
               {
                  break;
               }
               continue loop4;
            }
            §§push(Boolean(§§pop()));
            continue loop4;
         }
         var _loc3_:* = §§pop();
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
                     if(_loc5_)
                     {
                        §§push(_loc3_);
                        if(!_loc5_)
                        {
                           break;
                        }
                        §§push(Boolean(§§pop()));
                        if(!(_loc5_ || Boolean(_loc1_)))
                        {
                           break;
                        }
                        var _temp_7:* = §§pop();
                        §§push(_temp_7);
                        §§push(_temp_7);
                        if(_loc4_ && Boolean(_loc2_))
                        {
                           break loop4;
                        }
                        if(!§§pop())
                        {
                           break loop3;
                        }
                        §§pop();
                        if(_loc4_)
                        {
                           break loop2;
                        }
                     }
                     §§push(this.lowerBound.IsValid());
                     if(_loc5_)
                     {
                        §§push(Boolean(§§pop()));
                     }
                     break loop3;
                  }
                  §§goto(addr0123);
               }
               if(!§§pop())
               {
                  break loop5;
               }
               §§pop();
               if(_loc5_ || Boolean(_loc1_))
               {
                  break loop2;
               }
               §§goto(addr0125);
            }
            var _temp_4:* = §§pop();
            §§push(_temp_4);
            §§push(_temp_4);
            break loop4;
         }
         §§push(this.upperBound.IsValid());
         if(!_loc4_)
         {
            addr0123:
            _loc3_ = Boolean(§§pop());
            addr0125:
            return _loc3_;
         }
      }
   }
}

