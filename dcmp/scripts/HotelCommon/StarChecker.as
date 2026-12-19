package HotelCommon
{
   import flash.errors.IllegalOperationError;
   
   public class StarChecker
   {
      
      public function StarChecker()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_ || Boolean(_loc2_))
         {
            super();
         }
      }
      
      public static function IsStarCriteriaMet(param1:HotelGameLogic) : Boolean
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         §§push(param1.GetGameStatus().stars);
         if(_loc4_)
         {
            §§push(int(§§pop()));
         }
         var _loc2_:* = §§pop();
         if(!_loc5_)
         {
            if(_loc2_ == 5)
            {
               if(!(_loc5_ && Boolean(StarChecker)))
               {
                  return false;
               }
            }
         }
         var _loc3_:Object = Config.starAchieveCriteria[_loc2_];
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  loop4:
                  while(true)
                  {
                     while(true)
                     {
                        if(!_loc5_)
                        {
                           §§push(_loc3_ != null);
                           if(_loc5_ && Boolean(_loc2_))
                           {
                              break;
                           }
                           var _temp_7:* = §§pop();
                           §§push(_temp_7);
                           §§push(_temp_7);
                           if(_loc5_ && Boolean(StarChecker))
                           {
                              break loop4;
                           }
                           if(!§§pop())
                           {
                              break loop2;
                           }
                           if(_loc5_ && Boolean(StarChecker))
                           {
                              break loop1;
                           }
                           §§pop();
                           if(!_loc4_)
                           {
                              break loop0;
                           }
                        }
                        §§push(param1.GetGameStatus());
                        if(!_loc5_)
                        {
                           §§push(§§pop().money);
                           if(!_loc5_)
                           {
                              §§push(§§pop() >= _loc3_.money);
                              if(!_loc5_)
                              {
                                 break loop2;
                              }
                              break loop1;
                           }
                           §§goto(addr00df);
                        }
                        §§goto(addr00dc);
                     }
                     §§goto(addr00fa);
                  }
                  §§goto(addr00f6);
               }
               var _temp_4:* = §§pop();
               §§push(_temp_4);
               §§push(_temp_4);
               if(!(_loc4_ || Boolean(StarChecker)))
               {
                  break loop4;
               }
               while(true)
               {
                  if(§§pop())
                  {
                     break loop1;
                  }
                  §§goto(addr00f5);
               }
               §§goto(addr0108);
            }
            §§pop();
            while(true)
            {
               if(!(_loc5_ && Boolean(StarChecker)))
               {
                  break loop0;
               }
               §§goto(addr00fb);
            }
            §§goto(addr0108);
         }
         addr0108:
         addr00df:
         addr00dc:
         §§push(param1.GetGameStatus().reputation >= _loc3_.reputation);
         if(_loc4_)
         {
            addr00f5:
            addr00f6:
            return §§pop() && param1.GetWorldQuery().GetTotalGuestRoomsCount() >= _loc3_.rooms;
         }
      }
      
      public static function IsAllowedToBuild(param1:String, param2:HotelGameLogic) : Boolean
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         if(_loc3_ || Boolean(param1))
         {
            if(Config.starBuildRequirements[param1] == null)
            {
               if(!(_loc4_ && _loc3_))
               {
                  throw new IllegalOperationError();
               }
            }
         }
         return param2.GetGameStatus().stars >= Config.starBuildRequirements[param1];
      }
      
      public static function IsNewToBuild(param1:String, param2:HotelGameLogic) : Boolean
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         if(_loc5_ || Boolean(StarChecker))
         {
            if(Config.starBuildRequirements[param1] == null)
            {
               if(_loc5_ || Boolean(param1))
               {
                  throw new IllegalOperationError();
               }
            }
         }
         §§push(param2.GetGameStatus().stars);
         if(_loc5_ || Boolean(param2))
         {
            §§push(int(§§pop()));
         }
         var _loc3_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               if(!(_loc4_ && Boolean(_loc3_)))
               {
                  §§push(_loc3_);
                  if(_loc4_ && Boolean(StarChecker))
                  {
                     break;
                  }
                  §§push(§§pop() > 0);
                  if(_loc5_ || Boolean(_loc3_))
                  {
                     var _temp_8:* = §§pop();
                     §§push(_temp_8);
                     if(!_temp_8)
                     {
                        break loop0;
                     }
                     if(_loc4_)
                     {
                        break loop0;
                     }
                  }
                  §§pop();
               }
               §§push(_loc3_);
               break;
            }
            return §§pop() == Config.starBuildRequirements[param1];
         }
         return §§pop();
      }
      
      public static function CanHaveDesire(param1:String, param2:GameStatus) : Boolean
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         var _loc3_:Object = Config.starBuildRequirements[param1];
         if(!(_loc6_ && Boolean(param1)))
         {
            if(_loc3_ == null)
            {
               if(_loc5_ || Boolean(_loc3_))
               {
                  §§goto(addr0042);
               }
            }
            var _loc4_:int = int(_loc3_);
            while(true)
            {
               loop1:
               while(true)
               {
                  if(_loc5_)
                  {
                     loop2:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(param2.stars);
                           if(_loc5_)
                           {
                              §§push(_loc4_);
                              if(!(_loc5_ || Boolean(param1)))
                              {
                                 break;
                              }
                              if(§§pop() < §§pop())
                              {
                                 if(!(_loc6_ && Boolean(param1)))
                                 {
                                    §§push(false);
                                    if(!(_loc6_ && Boolean(_loc3_)))
                                    {
                                       return §§pop();
                                    }
                                    break loop1;
                                 }
                                 break loop2;
                              }
                              §§push(param2.stars);
                           }
                           §§push(_loc4_);
                           break;
                        }
                        if(§§pop() > §§pop())
                        {
                           if(!(_loc6_ && Boolean(param2)))
                           {
                              break;
                           }
                        }
                        return param2.timeSinceStarsIncreased > Config.timeOutForMissingServicePenalties[param1];
                     }
                  }
                  break loop2;
               }
               return §§pop();
            }
            return §§pop();
         }
         addr0042:
         throw new IllegalOperationError();
      }
      
      public static function GetPenaltyforMissingService(param1:String, param2:GameStatus) : Number
      {
         var _temp_1:* = true;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = _temp_1;
         var _loc3_:Object = Config.starBuildRequirements[param1];
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  if(!(_loc6_ && Boolean(StarChecker)))
                  {
                     if(_loc3_ == null)
                     {
                        if(_loc7_ || Boolean(_loc3_))
                        {
                           throw new IllegalOperationError();
                        }
                        break;
                     }
                  }
                  §§push(param2.stars);
                  if(_loc7_ || Boolean(param1))
                  {
                     if(§§pop() > 0)
                     {
                        break;
                     }
                     §§push(100);
                  }
                  §§push(Number(§§pop()));
                  if(!_loc6_)
                  {
                     break loop1;
                  }
                  break loop0;
               }
               §§push(Config.maxPenaltyForMissingService);
               if(!_loc6_)
               {
                  §§push(Number(§§pop()));
                  if(!(_loc6_ && Boolean(param1)))
                  {
                     break;
                  }
               }
               break loop0;
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc4_:* = §§pop();
         var _loc5_:int = int(_loc3_);
         if(!(_loc6_ && Boolean(param2)))
         {
            while(true)
            {
               §§push(param2.stars);
               if(_loc7_)
               {
                  §§push(_loc5_);
                  if(_loc6_)
                  {
                     break;
                  }
                  while(true)
                  {
                     if(§§pop() < §§pop())
                     {
                        if(_loc7_)
                        {
                           §§push(0);
                           if(_loc7_ || Boolean(StarChecker))
                           {
                              return §§pop();
                           }
                           break;
                        }
                     }
                     §§push(param2.stars);
                     break;
                  }
               }
               §§push(_loc5_);
               break;
            }
            if(§§pop() > §§pop())
            {
               if(_loc7_ || Boolean(StarChecker))
               {
                  §§goto(addr010d);
               }
            }
            return Math.min(_loc4_,param2.timeSinceStarsIncreased - Config.timeOutForMissingServicePenalties[param1]);
         }
         addr010d:
         return _loc4_;
      }
   }
}

