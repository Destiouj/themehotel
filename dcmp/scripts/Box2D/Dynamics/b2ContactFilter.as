package Box2D.Dynamics
{
   import Box2D.Collision.Shapes.b2FilterData;
   import Box2D.Collision.Shapes.b2Shape;
   
   public class b2ContactFilter
   {
      
      public static var b2_defaultFilter:b2ContactFilter;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      if(!_loc1_)
      {
         b2_defaultFilter = new b2ContactFilter();
      }
      
      public function b2ContactFilter()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_)
         {
            super();
         }
      }
      
      public function ShouldCollide(param1:b2Shape, param2:b2Shape) : Boolean
      {
         §§push(false);
         var _loc6_:Boolean = true;
         var _loc7_:* = §§pop();
         var _loc3_:b2FilterData = param1.GetFilterData();
         var _loc4_:b2FilterData = param2.GetFilterData();
         loop0:
         while(true)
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
                        loop5:
                        while(true)
                        {
                           if(!(_loc7_ && Boolean(this)))
                           {
                              loop6:
                              while(true)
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
                                          while(true)
                                          {
                                             §§push(_loc3_.groupIndex);
                                             if(_loc6_ || Boolean(this))
                                             {
                                                §§push(_loc4_.groupIndex);
                                                if(!_loc7_)
                                                {
                                                   §§push(§§pop() == §§pop());
                                                   if(!(_loc7_ && Boolean(param1)))
                                                   {
                                                      var _temp_6:* = §§pop();
                                                      §§push(_temp_6);
                                                      §§push(_temp_6);
                                                      if(!_loc7_)
                                                      {
                                                         loop11:
                                                         while(true)
                                                         {
                                                            while(true)
                                                            {
                                                               if(§§pop())
                                                               {
                                                                  §§pop();
                                                                  if(!_loc6_)
                                                                  {
                                                                     break loop8;
                                                                  }
                                                                  §§push(_loc3_.groupIndex);
                                                                  if(_loc7_)
                                                                  {
                                                                     break;
                                                                  }
                                                                  §§push(0);
                                                                  if(!(_loc6_ || Boolean(this)))
                                                                  {
                                                                     break loop7;
                                                                  }
                                                                  §§push(§§pop() == §§pop());
                                                                  if(_loc7_ && Boolean(_loc3_))
                                                                  {
                                                                     break loop11;
                                                                  }
                                                                  §§push(!§§pop());
                                                               }
                                                               if(§§pop())
                                                               {
                                                                  if(_loc6_ || Boolean(this))
                                                                  {
                                                                     §§push(_loc3_.groupIndex);
                                                                     if(_loc6_ || Boolean(this))
                                                                     {
                                                                        §§push(0);
                                                                        if(_loc6_)
                                                                        {
                                                                           §§push(§§pop() > §§pop());
                                                                           if(_loc6_)
                                                                           {
                                                                              break loop11;
                                                                           }
                                                                           break loop6;
                                                                        }
                                                                        break loop0;
                                                                     }
                                                                     break loop3;
                                                                  }
                                                                  break loop8;
                                                               }
                                                               §§push(_loc3_.maskBits);
                                                               if(!(_loc7_ && Boolean(param2)))
                                                               {
                                                                  §§push(_loc4_.categoryBits);
                                                                  if(!(_loc7_ && Boolean(_loc3_)))
                                                                  {
                                                                     §§push(§§pop() & §§pop());
                                                                     if(!_loc7_)
                                                                     {
                                                                        break;
                                                                     }
                                                                     break loop3;
                                                                  }
                                                                  break loop4;
                                                               }
                                                               break loop5;
                                                            }
                                                         }
                                                         return §§pop();
                                                      }
                                                      break loop9;
                                                   }
                                                   break;
                                                }
                                                break loop0;
                                             }
                                             §§push(0);
                                             if(_loc6_)
                                             {
                                                break loop7;
                                             }
                                             break loop0;
                                          }
                                          §§goto(addr011d);
                                       }
                                       §§goto(addr0124);
                                    }
                                 }
                                 §§push(§§pop() == §§pop());
                                 if(!_loc7_)
                                 {
                                    break;
                                 }
                                 break loop1;
                              }
                              addr011d:
                              var _temp_4:* = !§§pop();
                              §§push(_temp_4);
                              §§push(_temp_4);
                              if(_loc7_)
                              {
                                 break loop2;
                              }
                              addr0124:
                              if(!§§pop())
                              {
                                 break loop1;
                              }
                              §§pop();
                           }
                           break loop8;
                        }
                        §§push(_loc4_.maskBits);
                        break;
                     }
                     §§push(§§pop() & §§pop());
                     break;
                  }
                  §§push(0);
                  break loop0;
               }
               var _loc5_:* = §§pop();
               return §§pop();
            }
            var _temp_2:* = Boolean(§§pop());
            §§push(_temp_2);
            §§push(_temp_2);
            break loop2;
         }
         §§push(§§pop() != §§pop());
         break loop1;
      }
   }
}

