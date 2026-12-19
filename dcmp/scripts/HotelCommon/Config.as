package HotelCommon
{
   import FGKit.Utils;
   import FGKit.World.Entity;
   
   public class Config
   {
      
      public static const minStayTime:Number = 140;
      
      public static const maxStayTime:Number = 200;
      
      public static const stayTimeShift:Number = 60;
      
      public static const avgStayTime:Number = 230;
      
      public static const staffTemplates:Array;
      
      public static const staffDescriptions:Object;
      
      public static const daysToIncreaseStars:int = 30;
      
      public static const starBuildRequirements:Object;
      
      public static const timeOutForMissingServicePenalties:Object;
      
      public static var starAchieveCriteria:Array;
      
      private static const roomPrices:Object;
      
      private static const servicePrices:Object;
      
      public static var keepCosts:Object;
      
      public static var roomDescriptions:Object;
      
      public static var buildCosts:Object;
      
      public static var entityNames:Object;
      
      public static const floorHeight:Number = 60;
      
      public static const tileWidth:Number = 60;
      
      public static const personFloorShift:Number = 5;
      
      public static const secondsPerDay:Number = 2;
      
      public static const maxPenaltyForMissingService:Number = 70;
      
      public static const daysInGraph:Number = 1200;
      
      public static const graphSnapshotInterval:int = 5;
      
      public static const borderIncrease:Number = 240;
      
      public static const loanPercent:Number = 0.1;
      
      public static const doorPositions:Object;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      loop0:
      while(true)
      {
         loop1:
         while(true)
         {
            loop2:
            while(true)
            {
               if(!(_loc2_ && Boolean(Config)))
               {
                  minStayTime = 140;
                  maxStayTime = 200;
                  stayTimeShift = 60;
                  if(_loc2_ && _loc1_)
                  {
                     break;
                  }
                  §§push(§§findproperty(avgStayTime));
                  §§push(maxStayTime);
                  if(_loc1_)
                  {
                     loop3:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(minStayTime);
                           if(!_loc2_)
                           {
                              §§push(§§pop() + §§pop());
                              if(!_loc1_)
                              {
                                 break;
                              }
                              §§push(0.5);
                              if(_loc2_ && _loc1_)
                              {
                                 break loop3;
                              }
                           }
                           §§push(§§pop() * §§pop());
                           if(_loc1_ || Boolean(_loc2_))
                           {
                              §§push(stayTimeShift);
                              break loop3;
                           }
                           break;
                        }
                     }
                     §§push(§§pop() + §§pop());
                     break loop4;
                  }
                  §§pop().avgStayTime = §§pop();
                  staffTemplates = ["Receptionist","Cleaner","Waiter","Mechanic"];
                  staffDescriptions = {
                     "Receptionist":"Works at reception. Performs checkin and checkout for guests",
                     "Cleaner":"Cleans rooms. Keeps the hotel tidy",
                     "Waiter":"Serves at cafes and restaurants",
                     "Mechanic":"Fixes broken facilities"
                  };
                  if(!_loc2_)
                  {
                     daysToIncreaseStars = 30;
                     if(_loc2_)
                     {
                        break loop1;
                     }
                     starBuildRequirements = {
                        "Room":0,
                        "Elevator":0,
                        "Reception":0,
                        "Laundry":0,
                        "Cafe":0,
                        "Arcade":1,
                        "Gym":1,
                        "ServiceElevator":1,
                        "Internet":1,
                        "Bowling":2,
                        "Elevator10":2,
                        "RoofCafe":2,
                        "BeautySalon":2,
                        "Room_Lux":3,
                        "Cinema":3,
                        "Pool":3,
                        "Room_Lux_Pr":4,
                        "DiscoBar":4,
                        "Restaurant":4
                     };
                  }
                  timeOutForMissingServicePenalties = {
                     "Laundry":0,
                     "Cafe":20,
                     "Arcade":50,
                     "Internet":100,
                     "Gym":150,
                     "Bowling":50,
                     "RoofCafe":100,
                     "BeautySalon":150,
                     "Cinema":50,
                     "Pool":100,
                     "Room_Lux":10,
                     "DiscoBar":50,
                     "Restaurant":100,
                     "Room_Lux_Pr":10
                  };
                  starAchieveCriteria = [{
                     "money":10000,
                     "rooms":20,
                     "reputation":550
                  },{
                     "money":30000,
                     "rooms":40,
                     "reputation":600
                  },{
                     "money":50000,
                     "rooms":60,
                     "reputation":650
                  },{
                     "money":100000,
                     "rooms":90,
                     "reputation":700
                  },{
                     "money":200000,
                     "rooms":150,
                     "reputation":750
                  },{
                     "money":200000,
                     "rooms":150,
                     "reputation":750
                  }];
                  roomPrices = {
                     "Room":6,
                     "Room_Lux":30,
                     "Room_Lux_Pr":90
                  };
                  if(_loc2_)
                  {
                     break loop0;
                  }
               }
               §§push(§§findproperty(servicePrices));
               §§push("Laundry");
               §§push(3 * 10);
               §§push("Cafe");
               §§push(4 * 10);
               §§push("Arcade");
               §§push(9 * 30);
               §§push("Gym");
               §§push(7 * 30);
               §§push("Internet");
               §§push(4.5);
               if(_loc1_)
               {
                  §§push(§§pop() * 30);
               }
               §§push("RoofCafe");
               §§push(22 * 30);
               if(!_loc2_)
               {
                  §§push(§§pop() / 4);
               }
               §§push("Bowling");
               §§push(13 * 30);
               §§push("Pool");
               §§push(36 * 30);
               §§push("BeautySalon");
               §§push(18 * 30);
               §§push("Restaurant");
               §§push(72 * 30);
               if(!_loc2_)
               {
                  §§push(§§pop() / 4);
               }
               §§pop().servicePrices = null;
               keepCosts = {
                  "Room":20,
                  "Elevator":200,
                  "Reception":200,
                  "Laundry":80,
                  "Cafe":120,
                  "Arcade":400,
                  "Gym":320,
                  "ServiceElevator":400,
                  "Internet":200,
                  "RoofCafe":1000,
                  "Bowling":610,
                  "Pool":40 * 4,
                  "Elevator10":1000,
                  "Room_Lux":100,
                  "BeautySalon":800,
                  "Restaurant":800 * 4,
                  "DiscoBar":850 * 4,
                  "Room_Lux_Pr":300,
                  "Cinema":450 * 4,
                  "Waiter":300,
                  "Cleaner":200,
                  "Receptionist":400,
                  "Mechanic":500
               };
               if(_loc1_)
               {
                  roomDescriptions = {
                     "Room":"Standard single room",
                     "Elevator":"Elevator with 5 persons capacity",
                     "Reception":"A service where guests check in and check out. Requires receptionist",
                     "Laundry":"A room with automatic washing machines, where guests can launder their clothes",
                     "Cafe":"Small but neat cafe with tasty food and affordable prices. Requires waiter",
                     "Arcade":"A room with playing machines for entertaining your guests",
                     "Gym":"Excercise room with treadmills for athletic guests who wants to work out",
                     "ServiceElevator":"Elevator used by hotel staff decreases workload of guest elevators",
                     "Internet":"Cyber cafe, where guests can get access to the internet",
                     "RoofCafe":"Fashionable cafe with panoramic view and good menu. Requires waiter",
                     "Bowling":"Modern automatic bowling lane for maximum fun",
                     "Pool":"Swimming pool with comfortable deck chairs for total relax",
                     "Elevator10":"Big elevator, with 10 persons capacity",
                     "Room_Lux":"Enhanced room for rich guests with high expectations",
                     "BeautySalon":"A room for guests, who cares on their appearance",
                     "Restaurant":"Luxury restaurant for high-ranking guests. Requires waiter",
                     "DiscoBar":"A club where guests can relax and dance",
                     "Room_Lux_Pr":"VIP class room for the most pretentious guests",
                     "Cinema":"State-of-the-art cinema"
                  };
                  buildCosts = {
                     "Room":500,
                     "Elevator":5000,
                     "Reception":5000,
                     "Laundry":2000,
                     "Cafe":3000,
                     "Arcade":10000,
                     "Gym":8000,
                     "ServiceElevator":10000,
                     "Internet":5000,
                     "RoofCafe":25000,
                     "Bowling":15000,
                     "Pool":40000,
                     "Elevator10":25000,
                     "Room_Lux":2500,
                     "BeautySalon":20000,
                     "Restaurant":80000,
                     "DiscoBar":85000,
                     "Room_Lux_Pr":7500,
                     "Cinema":45000
                  };
                  if(_loc1_)
                  {
                     entityNames = {
                        "Guest":"Guest",
                        "Cleaner":"Maid",
                        "Mechanic":"Engineer",
                        "Receptionist":"Receptionist",
                        "Waiter":"Waiter",
                        "Room":"Room",
                        "Elevator":"Elevator",
                        "Reception":"Reception",
                        "Laundry":"Laundry",
                        "Cafe":"Cafe",
                        "Arcade":"Arcade",
                        "Gym":"Gym",
                        "ServiceElevator":"Staff elevator",
                        "Internet":"Internet",
                        "RoofCafe":"Open Air Cafe",
                        "Bowling":"Bowling",
                        "Pool":"Pool",
                        "Elevator10":"Big Elevator",
                        "Room_Lux":"Lux Room",
                        "BeautySalon":"Beauty Salon",
                        "Restaurant":"Restaurant",
                        "DiscoBar":"Disco Bar",
                        "Room_Lux_Pr":"Presidental Lux",
                        "Cinema":"Cinema"
                     };
                     floorHeight = 60;
                     while(true)
                     {
                        if(!(_loc2_ && _loc1_))
                        {
                           break loop2;
                        }
                        §§goto(addr054d);
                     }
                     §§goto(addr056f);
                  }
                  §§goto(addr052a);
               }
               §§goto(addr0522);
            }
            tileWidth = 60;
            personFloorShift = 5;
            if(_loc1_ || Boolean(Config))
            {
               break loop0;
            }
            §§goto(addr0511);
         }
         return;
      }
      
      public static const groundHeight:Number = floorHeight;
      
      if(_loc1_)
      {
         secondsPerDay = 2;
         addr0511:
         maxPenaltyForMissingService = 70;
         daysInGraph = 1200;
         addr0522:
         graphSnapshotInterval = 5;
         addr052a:
         borderIncrease = 240;
         if(!_loc2_)
         {
            loanPercent = 0.1;
            if(!(_loc2_ && Boolean(Config)))
            {
               doorPositions = {
                  "Room":40,
                  "Room_Lux":112,
                  "Room_Lux_Pr":238
               };
               addr054d:
            }
         }
      }
      addr056f:
      
      public static const AutoSaveSlot:int = 4;
      
      break loop1;
      
      public function Config()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!_loc2_)
         {
            super();
         }
      }
      
      public static function GetRoomPrice(param1:String, param2:HotelGameLogic) : Number
      {
         return roomPrices[param1];
      }
      
      public static function GetServicePrice(param1:String) : int
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_ || Boolean(param1))
            {
               §§push(int(servicePrices[param1]));
               if(!(_loc2_ && _loc3_))
               {
                  var _temp_4:* = §§pop();
                  §§push(_temp_4);
                  if(_temp_4)
                  {
                     break;
                  }
                  if(!_loc3_)
                  {
                     break;
                  }
               }
               §§pop();
            }
            return 0;
         }
         return §§pop();
      }
      
      public static function GetRoomCleannessPenalty(param1:RoomBehaviour) : Number
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            §§push(Utils);
            §§push(80 - param1.GetCleanness());
            if(_loc2_)
            {
               §§push(3);
               if(!_loc2_)
               {
                  break;
               }
               §§push(§§pop() * §§pop());
            }
            §§push(0);
            break;
         }
         return §§pop().Clamp(§§pop(),§§pop(),200);
      }
      
      public static function EntityIsStaff(param1:String) : Boolean
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         §§push(staffTemplates.indexOf(param1) == -1);
         if(_loc3_)
         {
            return !§§pop();
         }
      }
      
      public static function EntityIsGuest(param1:String) : Boolean
      {
         return param1 == "Guest";
      }
      
      public static function EntityIsElevator(param1:Entity) : Boolean
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         §§push(param1.GetBehaviourByClass(ElevatorBehaviour) == null);
         if(!_loc2_)
         {
            return !§§pop();
         }
      }
      
      public static function EntityIsBuilding(param1:Entity) : Boolean
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         §§push(starBuildRequirements[param1.GetTemplate().GetFriendlyName()] == null);
         if(!(_loc3_ && Boolean(param1)))
         {
            return !§§pop();
         }
      }
      
      public static function EntityIsGuestRoom(param1:String) : Boolean
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         §§push(roomPrices[param1] == null);
         if(_loc3_ || Boolean(Config))
         {
            return !§§pop();
         }
      }
      
      public static function GetTargetGuestCountByReptation(param1:Number, param2:int) : Number
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               if(!_loc6_)
               {
                  §§push(Utils.Clamp(param1,0,1000));
                  if(!_loc5_)
                  {
                     break;
                  }
                  §§push(Number(§§pop()));
                  if(!(_loc5_ || Boolean(_loc3_)))
                  {
                     break loop0;
                  }
                  param1 = §§pop();
               }
               §§push(Math.sin(param1 * Math.PI / 1000 - Math.PI / 2) * 0.45);
               if(!_loc6_)
               {
                  §§push(§§pop() + 0.55);
                  if(_loc5_)
                  {
                     break loop0;
                  }
                  break;
               }
               break loop0;
            }
            var _loc3_:* = §§pop();
            §§push(param2 * _loc3_);
            if(_loc5_)
            {
               return Number(§§pop());
            }
         }
         §§push(Number(§§pop()));
         break loop1;
      }
      
      public static function GetGuestSpawnInterval(param1:Number, param2:int) : Number
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         §§push(avgStayTime);
         if(_loc5_ || Boolean(Config))
         {
            §§push(param1);
            if(!(_loc6_ && Boolean(Config)))
            {
               §§push(§§pop() + 1);
            }
            §§push(§§pop() / §§pop());
            if(_loc5_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc3_:* = §§pop();
         §§push(Utils.Clamp(Utils.Sqr(Utils.Sqr(param2 / param1)),0.5,2));
         if(_loc5_)
         {
            §§push(Number(§§pop()));
         }
         var _loc4_:* = §§pop();
         while(true)
         {
            if(!(_loc6_ && Boolean(param2)))
            {
               §§push(_loc3_);
               if(_loc6_)
               {
                  break;
               }
               §§push(§§pop() * _loc4_);
               if(!_loc6_)
               {
                  §§push(Number(§§pop()));
                  if(_loc6_)
                  {
                     break;
                  }
               }
               _loc3_ = §§pop();
            }
            return _loc3_;
         }
         return §§pop();
      }
      
      public static function GetBuildCost(param1:String) : int
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_ || Boolean(Config))
            {
               §§push(int(buildCosts[param1]));
               if(!(_loc2_ && _loc3_))
               {
                  var _temp_4:* = §§pop();
                  §§push(_temp_4);
                  if(_temp_4)
                  {
                     break;
                  }
                  if(_loc2_)
                  {
                     break;
                  }
               }
               §§pop();
            }
            return 0;
         }
         return §§pop();
      }
      
      public static function GetGuestAppearPosition(param1:HotelGameLogic) : Number
      {
         return Math.max(GetLeftBorderPos(param1.GetGameStatus()) - 500,0);
      }
      
      public static function GetLeftBorderPos(param1:GameStatus) : Number
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         §§push(2160);
         §§push(param1.leftBorderPos);
         if(_loc2_ || Boolean(Config))
         {
            §§push(§§pop() * borderIncrease);
         }
         return §§pop() - §§pop();
      }
      
      public static function GetRightBorderPos(param1:GameStatus) : Number
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         §§push(3000);
         §§push(param1.rightBorderPos);
         if(_loc2_)
         {
            §§push(§§pop() * borderIncrease);
         }
         return §§pop() + §§pop();
      }
      
      public static function GetBorderIncreasePrice(param1:GameStatus) : int
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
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
                     §§push(param1.leftBorderPos);
                     if(_loc3_)
                     {
                        §§push(param1.rightBorderPos);
                        if(!(_loc2_ && _loc3_))
                        {
                           §§push(§§pop() + §§pop());
                           if(_loc3_)
                           {
                              §§push(0);
                              if(_loc3_)
                              {
                                 if(§§pop() > §§pop())
                                 {
                                    if(_loc3_)
                                    {
                                       addr0055:
                                       §§push(param1.leftBorderPos);
                                       if(_loc3_ || _loc3_)
                                       {
                                          §§push(param1.rightBorderPos);
                                          break;
                                       }
                                       break loop1;
                                    }
                                 }
                                 return 5000;
                              }
                              break loop0;
                           }
                           break loop1;
                        }
                        break;
                     }
                     break loop1;
                  }
                  §§goto(addr0055);
               }
               §§push(§§pop() + §§pop());
               if(_loc3_)
               {
                  break;
               }
               §§goto(addr007e);
            }
            §§push(50000);
            break;
         }
         addr007e:
         return §§pop() * §§pop();
      }
      
      public static function GetStarProgress(param1:HotelGameLogic) : Object
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         §§push(param1.GetGameStatus().stars);
         if(!_loc5_)
         {
            §§push(int(§§pop()));
         }
         var _loc2_:* = §§pop();
         var _loc3_:Object = Config.starAchieveCriteria[_loc2_];
         var _loc4_:Object = {};
         _loc4_.moneyProgress = Utils.Clamp(Number(param1.GetGameStatus().money / _loc3_.money),0,1);
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc6_)
               {
                  _loc4_.roomsProgress = Utils.Clamp(Number(param1.GetWorldQuery().GetTotalGuestRoomsCount() / _loc3_.rooms),0,1);
                  if(!_loc6_)
                  {
                     break;
                  }
                  _loc4_.reputationProgress = Utils.Clamp(Number(param1.GetGameStatus().reputation / _loc3_.reputation),0,1);
                  if(_loc6_)
                  {
                     _loc4_.targetMoney = _loc3_.money;
                     if(_loc5_ && Boolean(_loc2_))
                     {
                        break loop0;
                     }
                  }
               }
               _loc4_.targetReputation = _loc3_.reputation;
               if(!(_loc5_ && Boolean(_loc2_)))
               {
                  break loop0;
               }
               break;
            }
            return _loc4_;
         }
         _loc4_.targetRooms = _loc3_.rooms;
         break loop1;
      }
      
      public static function GetMaxLoan(param1:HotelGameLogic) : int
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         §§push(param1.GetGameStatus().stars);
         if(_loc4_)
         {
            §§push(int(§§pop()));
         }
         var _loc2_:* = §§pop();
         return 20000 + _loc2_ * 30000;
      }
      
      public static function ColorCodeMoney(param1:int) : String
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(!_loc2_)
               {
                  if(param1 >= 0)
                  {
                     if(!(_loc2_ && _loc2_))
                     {
                        §§goto(addr002b);
                     }
                  }
                  §§push("<font color=\'#FF0000\'>- $ " + (-param1).toString());
                  if(!(_loc2_ && Boolean(Config)))
                  {
                     §§push("</font>");
                     break loop0;
                  }
                  break;
               }
               addr002b:
               §§push("<font color=\'#449900\'>$ " + param1.toString());
               if(_loc3_ || _loc3_)
               {
                  §§push("</font>");
                  if(_loc2_ && Boolean(param1))
                  {
                     break loop0;
                  }
                  §§push(§§pop() + §§pop());
                  if(!(_loc3_ || _loc2_))
                  {
                     break;
                  }
               }
               return §§pop();
            }
            return §§pop();
         }
         §§push(§§pop() + §§pop());
         break loop1;
      }
   }
}

