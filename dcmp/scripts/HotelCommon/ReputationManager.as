package HotelCommon
{
   import FGKit.Utils;
   import flash.utils.Dictionary;
   
   public class ReputationManager
   {
      
      public static const MaxFeedBacks:int = 6;
      
      public static const WAIT_ELEVATOR:int = 1;
      
      public static const WAIT_CAFE:int = 2;
      
      public static const WAIT_RECEPTION:int = 3;
      
      public static const DIRTY_ROOM:int = 4;
      
      public static const WAIT_LAUNDRY:int = 5;
      
      public static const MISSING_CAFE:int = 7;
      
      public static const MISSING_LAUNDRY:int = 8;
      
      public static const MISSING_RECEPTION:int = 9;
      
      public static const ROOM_DESTROYED:int = 10;
      
      public static const MISSING_BAR:int = 11;
      
      public static const WAIT_BAR:int = 12;
      
      public static const MISSING_ARCADE:int = 13;
      
      public static const WAIT_ARCADE:int = 14;
      
      public static const MISSING_GYM:int = 15;
      
      public static const WAIT_GYM:int = 16;
      
      public static const MISSING_BEAUTY:int = 17;
      
      public static const WAIT_BEAUTY:int = 18;
      
      public static const MISSING_CINEMA:int = 19;
      
      public static const WAIT_CINEMA:int = 20;
      
      public static const MISSING_RESTO:int = 21;
      
      public static const MISSING_ROOFCAFE:int = 22;
      
      public static const WAIT_RESTO:int = 23;
      
      public static const WAIT_ROOFCAFE:int = 24;
      
      public static const MISSING_INTERNET:int = 25;
      
      public static const WAIT_INTERNET:int = 26;
      
      public static const MISSING_BOWLING:int = 27;
      
      public static const WAIT_BOWLING:int = 28;
      
      public static const MISSING_POOL:int = 29;
      
      public static const WAIT_POOL:int = 30;
      
      public static const GOT_NO_PRLUX:int = 33;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      loop0:
      while(true)
      {
         loop1:
         while(true)
         {
            if(!(_loc1_ && Boolean(ReputationManager)))
            {
               MaxFeedBacks = 6;
               WAIT_ELEVATOR = 1;
               loop2:
               while(true)
               {
                  while(true)
                  {
                     if(_loc2_)
                     {
                        WAIT_CAFE = 2;
                        if(_loc2_ || Boolean(ReputationManager))
                        {
                           WAIT_RECEPTION = 3;
                           DIRTY_ROOM = 4;
                           WAIT_LAUNDRY = 5;
                           if(!_loc2_)
                           {
                              break;
                           }
                        }
                        MISSING_CAFE = 7;
                        MISSING_LAUNDRY = 8;
                        if(_loc1_ && Boolean(ReputationManager))
                        {
                           break loop0;
                        }
                        MISSING_RECEPTION = 9;
                        if(_loc1_ && _loc2_)
                        {
                           break loop2;
                        }
                        ROOM_DESTROYED = 10;
                        MISSING_BAR = 11;
                        WAIT_BAR = 12;
                     }
                     MISSING_ARCADE = 13;
                     if(!(_loc1_ && _loc2_))
                     {
                        WAIT_ARCADE = 14;
                        MISSING_GYM = 15;
                        break;
                     }
                     break loop1;
                  }
                  WAIT_GYM = 16;
                  break;
               }
            }
            break loop2;
         }
         WAIT_INTERNET = 26;
         MISSING_BOWLING = 27;
         if(_loc2_)
         {
            WAIT_BOWLING = 28;
            MISSING_POOL = 29;
            WAIT_POOL = 30;
         }
         break;
      }
      
      public static const GOT_NO_LUX:int = 32;
      
      if(_loc2_)
      {
         GOT_NO_PRLUX = 33;
      }
      
      private var m_penalties:Dictionary;
      
      private var m_gameLogic:HotelGameLogic;
      
      private var m_timer:Number = 0;
      
      private var m_recievedRecords:int = -10;
      
      private var m_globalTimer:Number = 0;
      
      public function ReputationManager(param1:HotelGameLogic)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               this.m_penalties = new Dictionary();
               if(!(_loc2_ || _loc2_))
               {
                  break;
               }
            }
            super();
            if(_loc2_ || Boolean(_loc3_))
            {
               this.m_gameLogic = param1;
            }
            break;
         }
      }
      
      public static function GetCriterionName(param1:int) : String
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         §§push(param1);
         if(!_loc3_)
         {
            var _loc2_:* = §§pop();
            loop0:
            while(true)
            {
               loop1:
               while(true)
               {
                  if(!_loc3_)
                  {
                     loop2:
                     while(true)
                     {
                        loop3:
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
                                    loop8:
                                    while(true)
                                    {
                                       loop9:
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
                                                   loop13:
                                                   while(true)
                                                   {
                                                      loop14:
                                                      while(true)
                                                      {
                                                         loop16:
                                                         while(true)
                                                         {
                                                            §§push(WAIT_ELEVATOR);
                                                            if(!_loc3_)
                                                            {
                                                               §§push(_loc2_);
                                                               if(_loc4_ || Boolean(ReputationManager))
                                                               {
                                                                  if(§§pop() === §§pop())
                                                                  {
                                                                     if(!(_loc3_ && Boolean(_loc2_)))
                                                                     {
                                                                        §§push(0);
                                                                        break loop0;
                                                                     }
                                                                     addr0283:
                                                                     §§push(8);
                                                                  }
                                                                  else
                                                                  {
                                                                     if(WAIT_CAFE === _loc2_)
                                                                     {
                                                                        §§push(1);
                                                                        if(!_loc3_)
                                                                        {
                                                                           break loop0;
                                                                        }
                                                                        break loop14;
                                                                     }
                                                                     §§push(WAIT_RESTO);
                                                                     if(_loc4_ || Boolean(ReputationManager))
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
                                                                                    loop21:
                                                                                    while(true)
                                                                                    {
                                                                                       loop24:
                                                                                       while(true)
                                                                                       {
                                                                                          §§push(_loc2_);
                                                                                          if(!(_loc3_ && Boolean(_loc2_)))
                                                                                          {
                                                                                             if(§§pop() === §§pop())
                                                                                             {
                                                                                                §§push(2);
                                                                                                if(_loc4_ || _loc3_)
                                                                                                {
                                                                                                   break loop0;
                                                                                                }
                                                                                                break;
                                                                                             }
                                                                                             §§push(WAIT_ROOFCAFE);
                                                                                             §§push(_loc2_);
                                                                                             if(!_loc4_)
                                                                                             {
                                                                                                break loop13;
                                                                                             }
                                                                                             if(§§pop() === §§pop())
                                                                                             {
                                                                                                if(!(_loc3_ && _loc3_))
                                                                                                {
                                                                                                   §§push(3);
                                                                                                   if(!(_loc3_ && Boolean(ReputationManager)))
                                                                                                   {
                                                                                                      break loop0;
                                                                                                   }
                                                                                                   break loop20;
                                                                                                }
                                                                                                break loop21;
                                                                                             }
                                                                                             §§push(WAIT_LAUNDRY);
                                                                                             §§push(_loc2_);
                                                                                             if(!(_loc4_ || Boolean(_loc2_)))
                                                                                             {
                                                                                                break loop12;
                                                                                             }
                                                                                             if(§§pop() === §§pop())
                                                                                             {
                                                                                                if(!(_loc3_ && Boolean(_loc2_)))
                                                                                                {
                                                                                                   §§push(4);
                                                                                                   break loop0;
                                                                                                }
                                                                                             }
                                                                                             else
                                                                                             {
                                                                                                switch(_loc2_)
                                                                                                {
                                                                                                   case WAIT_RECEPTION:
                                                                                                      if(!(_loc3_ && Boolean(param1)))
                                                                                                      {
                                                                                                         §§push(5);
                                                                                                         break loop0;
                                                                                                      }
                                                                                                      break loop16;
                                                                                                   case DIRTY_ROOM:
                                                                                                      §§push(6);
                                                                                                      break loop0;
                                                                                                   default:
                                                                                                      §§push(MISSING_CAFE);
                                                                                                      if(_loc3_)
                                                                                                      {
                                                                                                         break loop0;
                                                                                                      }
                                                                                                      switch(_loc2_)
                                                                                                      {
                                                                                                         case §§pop():
                                                                                                            §§push(7);
                                                                                                            if(_loc4_ || Boolean(param1))
                                                                                                            {
                                                                                                               break loop0;
                                                                                                            }
                                                                                                            break loop1;
                                                                                                         case MISSING_BAR:
                                                                                                            if(_loc3_ && _loc3_)
                                                                                                            {
                                                                                                               break loop19;
                                                                                                            }
                                                                                                            break;
                                                                                                         default:
                                                                                                            §§push(MISSING_LAUNDRY);
                                                                                                            if(!_loc3_)
                                                                                                            {
                                                                                                               §§push(_loc2_);
                                                                                                               if(!_loc3_)
                                                                                                               {
                                                                                                                  if(§§pop() === §§pop())
                                                                                                                  {
                                                                                                                     if(_loc4_)
                                                                                                                     {
                                                                                                                        §§push(9);
                                                                                                                        break loop0;
                                                                                                                     }
                                                                                                                     break loop18;
                                                                                                                  }
                                                                                                                  switch(_loc2_)
                                                                                                                  {
                                                                                                                     case MISSING_RECEPTION:
                                                                                                                        if(_loc4_)
                                                                                                                        {
                                                                                                                           §§push(10);
                                                                                                                           break loop0;
                                                                                                                        }
                                                                                                                        break loop17;
                                                                                                                     case ROOM_DESTROYED:
                                                                                                                        §§push(11);
                                                                                                                        break loop0;
                                                                                                                     default:
                                                                                                                        §§push(WAIT_BAR);
                                                                                                                        §§push(_loc2_);
                                                                                                                        if(_loc3_ && Boolean(_loc2_))
                                                                                                                        {
                                                                                                                           break loop13;
                                                                                                                        }
                                                                                                                  }
                                                                                                               }
                                                                                                               addr02da:
                                                                                                               if(§§pop() === §§pop())
                                                                                                               {
                                                                                                                  if(_loc4_ || _loc3_)
                                                                                                                  {
                                                                                                                     §§push(12);
                                                                                                                     break loop0;
                                                                                                                  }
                                                                                                                  break loop17;
                                                                                                               }
                                                                                                               §§push(WAIT_ARCADE);
                                                                                                               if(!(_loc3_ && Boolean(param1)))
                                                                                                               {
                                                                                                                  break loop24;
                                                                                                               }
                                                                                                               break loop20;
                                                                                                            }
                                                                                                            break loop14;
                                                                                                      }
                                                                                                }
                                                                                             }
                                                                                             §§goto(addr0283);
                                                                                          }
                                                                                          §§goto(addr02da);
                                                                                       }
                                                                                       switch(_loc2_)
                                                                                       {
                                                                                          case §§pop():
                                                                                             if(!(_loc3_ && Boolean(_loc2_)))
                                                                                             {
                                                                                                break loop21;
                                                                                             }
                                                                                             break loop9;
                                                                                          case MISSING_ARCADE:
                                                                                             if(!_loc3_)
                                                                                             {
                                                                                                break loop19;
                                                                                             }
                                                                                             break loop8;
                                                                                          default:
                                                                                             §§push(WAIT_GYM);
                                                                                             if(!_loc3_)
                                                                                             {
                                                                                                if(§§pop() === _loc2_)
                                                                                                {
                                                                                                   if(_loc4_ || Boolean(param1))
                                                                                                   {
                                                                                                      §§push(15);
                                                                                                      break loop0;
                                                                                                   }
                                                                                                   break loop6;
                                                                                                }
                                                                                                §§push(MISSING_GYM);
                                                                                                §§push(_loc2_);
                                                                                                if(!_loc3_)
                                                                                                {
                                                                                                   if(§§pop() === §§pop())
                                                                                                   {
                                                                                                      §§push(16);
                                                                                                      break loop1;
                                                                                                   }
                                                                                                   §§push(WAIT_BEAUTY);
                                                                                                   break loop20;
                                                                                                }
                                                                                                break loop5;
                                                                                             }
                                                                                             break loop7;
                                                                                       }
                                                                                    }
                                                                                    §§push(13);
                                                                                    break loop0;
                                                                                 }
                                                                                 if(§§pop() === _loc2_)
                                                                                 {
                                                                                    break loop18;
                                                                                 }
                                                                                 §§push(MISSING_BEAUTY);
                                                                                 if(_loc3_)
                                                                                 {
                                                                                    break loop2;
                                                                                 }
                                                                                 addr038a:
                                                                                 while(true)
                                                                                 {
                                                                                    §§push(_loc2_);
                                                                                    if(_loc4_)
                                                                                    {
                                                                                       if(§§pop() === §§pop())
                                                                                       {
                                                                                          break loop9;
                                                                                       }
                                                                                       §§push(WAIT_CINEMA);
                                                                                       if(!_loc3_)
                                                                                       {
                                                                                          §§push(_loc2_);
                                                                                          if(!(_loc4_ || Boolean(param1)))
                                                                                          {
                                                                                             break loop13;
                                                                                          }
                                                                                          if(§§pop() === §§pop())
                                                                                          {
                                                                                             §§push(19);
                                                                                             break loop0;
                                                                                          }
                                                                                          while(true)
                                                                                          {
                                                                                             §§push(MISSING_CINEMA);
                                                                                             §§push(_loc2_);
                                                                                             if(!_loc3_)
                                                                                             {
                                                                                                break loop13;
                                                                                             }
                                                                                             §§goto(addr03fb);
                                                                                          }
                                                                                          §§goto(addr0429);
                                                                                       }
                                                                                       §§goto(addr045f);
                                                                                    }
                                                                                    §§goto(addr03e7);
                                                                                 }
                                                                                 §§goto(addr042b);
                                                                              }
                                                                              §§push(14);
                                                                              if(_loc4_ || Boolean(_loc2_))
                                                                              {
                                                                                 break loop0;
                                                                              }
                                                                              break loop1;
                                                                           }
                                                                           §§push(17);
                                                                           if(!_loc3_)
                                                                           {
                                                                              break loop0;
                                                                           }
                                                                           break loop3;
                                                                        }
                                                                        §§goto(addr046b);
                                                                     }
                                                                  }
                                                                  break loop0;
                                                               }
                                                               break loop12;
                                                            }
                                                            §§goto(addr038a);
                                                         }
                                                         §§goto(addr03f1);
                                                      }
                                                      §§goto(addr0466);
                                                   }
                                                   if(§§pop() === §§pop())
                                                   {
                                                      break loop8;
                                                   }
                                                   addr042b:
                                                   §§push(MISSING_RESTO);
                                                   if(_loc4_)
                                                   {
                                                      if(§§pop() === _loc2_)
                                                      {
                                                         §§push(21);
                                                         break loop0;
                                                      }
                                                      addr0429:
                                                      addr03e7:
                                                      if(MISSING_ROOFCAFE !== _loc2_)
                                                      {
                                                         addr03fb:
                                                         switch(_loc2_)
                                                         {
                                                            case MISSING_INTERNET:
                                                               if(_loc4_ || Boolean(ReputationManager))
                                                               {
                                                                  §§push(23);
                                                                  break loop0;
                                                               }
                                                               break;
                                                            case MISSING_BOWLING:
                                                               break;
                                                            case WAIT_INTERNET:
                                                               if(!(_loc4_ || Boolean(ReputationManager)))
                                                               {
                                                                  break loop11;
                                                               }
                                                               break;
                                                            default:
                                                               §§push(WAIT_BOWLING);
                                                               if(!(_loc3_ && _loc3_))
                                                               {
                                                                  break loop2;
                                                               }
                                                               break loop10;
                                                         }
                                                         §§push(25);
                                                         break loop0;
                                                      }
                                                      if(_loc4_)
                                                      {
                                                         addr03f1:
                                                         §§push(22);
                                                         break loop0;
                                                      }
                                                      §§push(24);
                                                   }
                                                   break loop0;
                                                }
                                                §§goto(addr0482);
                                             }
                                             §§goto(addr0486);
                                          }
                                          §§goto(addr04a2);
                                       }
                                       §§push(18);
                                       break loop7;
                                    }
                                    §§push(20);
                                    break loop3;
                                 }
                                 break loop0;
                              }
                              §§goto(addr04b3);
                           }
                           §§goto(addr044e);
                        }
                        break loop0;
                     }
                     addr044e:
                     if(§§pop() === _loc2_)
                     {
                        if(_loc4_)
                        {
                           §§push(26);
                           if(!_loc3_)
                           {
                              addr045f:
                           }
                           break loop0;
                        }
                     }
                     else
                     {
                        addr0466:
                        if(MISSING_POOL === _loc2_)
                        {
                           addr046b:
                           §§push(27);
                           if(!(_loc3_ && Boolean(param1)))
                           {
                              break loop0;
                           }
                        }
                        else
                        {
                           addr0482:
                           switch(_loc2_)
                           {
                              case WAIT_POOL:
                                 addr0486:
                                 §§push(28);
                                 if(_loc3_)
                                 {
                                 }
                                 break loop0;
                              case GOT_NO_LUX:
                                 §§push(29);
                                 break loop0;
                              default:
                                 §§push(GOT_NO_PRLUX);
                           }
                        }
                        addr04a2:
                        if(§§pop() !== _loc2_)
                        {
                           §§push(31);
                           break loop0;
                        }
                     }
                     addr04b3:
                     §§push(30);
                     break loop0;
                  }
                  break loop19;
               }
               break;
            }
         }
         switch(§§pop())
         {
            case 0:
               return "waitElevator";
            case 1:
               return "waitCafe";
            case 2:
               return "waitResto";
            case 3:
               return "waitRoofResto";
            case 4:
               return "waitLaundry";
            case 5:
               return "waitReception";
            case 6:
               return "dirtyRoom";
            case 7:
               return "missingCafe";
            case 8:
               return "missingBar";
            case 9:
               return "missingLaundry";
            case 10:
               return "missingReception";
            case 11:
               return "roomDestroyed";
            case 12:
               return "waitBar";
            case 13:
               return "waitArcade";
            case 14:
               return "missingArcade";
            case 15:
               return "waitGym";
            case 16:
               return "missingGym";
            case 17:
               return "waitBeauty";
            case 18:
               return "missingBeauty";
            case 19:
               return "waitCinema";
            case 20:
               return "missingCinema";
            case 21:
               return "missingResto";
            case 22:
               return "missingRoofResto";
            case 23:
               return "missingInternet";
            case 24:
               return "waitInternet";
            case 25:
               return "missingBowling";
            case 26:
               return "waitBowling";
            case 27:
               return "missingPool";
            case 28:
               return "waitPool";
            case 29:
               return "gotNoLux";
            case 30:
               return "gotNoPrLux";
            default:
               return "UNKNOWN";
         }
      }
      
      public function AddRecord(param1:int, param2:Number) : void
      {
         §§push(false);
         var _loc6_:Boolean = true;
         var _loc7_:* = §§pop();
         if(!(_loc7_ && Boolean(param2)))
         {
            loop0:
            while(true)
            {
               while(true)
               {
                  §§push(this.m_globalTimer);
                  if(_loc6_)
                  {
                     if(§§pop() < 5)
                     {
                        if(!(_loc7_ && Boolean(_loc3_)))
                        {
                           §§goto(addr0040);
                        }
                        §§goto(addr00a8);
                     }
                     else
                     {
                        §§push(Utils.Clamp(param2,0,200));
                        if(_loc7_ && Boolean(param2))
                        {
                           break loop0;
                        }
                     }
                  }
                  §§push(Number(§§pop()));
                  if(!_loc7_)
                  {
                     break loop0;
                  }
                  break;
               }
               var _loc3_:* = §§pop();
               while(true)
               {
                  if(_loc6_ || Boolean(_loc3_))
                  {
                     this.m_penalties[param1] = Utils.Clamp(Utils.Lerp(_loc3_,param2,param2 > _loc3_ ? 0.3 : 0.7),0,200);
                     if(!_loc6_)
                     {
                        break;
                     }
                  }
                  var _loc4_:ReputationManager = this;
                  §§push(_loc4_.m_recievedRecords);
                  if(_loc6_ || Boolean(param2))
                  {
                     §§push(§§pop() + 1);
                  }
                  var _loc5_:* = §§pop();
                  if(_loc6_)
                  {
                     _loc4_.m_recievedRecords = _loc5_;
                  }
                  break;
               }
               return;
            }
            param2 = §§pop();
            while(true)
            {
               if(_loc6_ || Boolean(this))
               {
                  if(this.m_penalties[param1] != null)
                  {
                     break;
                  }
                  if(_loc7_ && Boolean(param1))
                  {
                     break;
                  }
               }
               this.m_penalties[param1] = 0;
               break;
            }
            addr00a8:
            §§push(Number(this.m_penalties[param1]));
            break loop1;
         }
         addr0040:
      }
      
      public function ReplaceRecord(param1:int, param2:Number) : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         if(_loc6_)
         {
            if(this.m_globalTimer < 5)
            {
               if(!(_loc5_ && Boolean(_loc3_)))
               {
                  return;
               }
            }
            this.m_penalties[param1] = Utils.Clamp(param2,0,200);
            if(!_loc5_)
            {
               var _loc3_:ReputationManager = this;
               §§push(_loc3_.m_recievedRecords);
               if(!_loc5_)
               {
                  §§push(§§pop() + 1);
               }
               var _loc4_:* = §§pop();
               if(_loc6_)
               {
                  _loc3_.m_recievedRecords = _loc4_;
               }
            }
         }
      }
      
      private function AddFeedback(param1:int, param2:Number) : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc3_:GameStatus = this.m_gameLogic.GetGameStatus();
         §§push(param1 + "=");
         if(_loc6_ || Boolean(_loc3_))
         {
            §§push(§§pop() + int(param2));
         }
         var _loc4_:String = §§pop();
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               if(_loc6_)
               {
                  while(true)
                  {
                     §§push(_loc3_.cfeedbacks);
                     if(!(_loc5_ && Boolean(this)))
                     {
                        §§pop().push({
                           "criterion":param1,
                           "value":param2
                        });
                        if(_loc5_)
                        {
                           break;
                        }
                        §§push(_loc3_.cfeedbacks);
                        if(!(_loc6_ || Boolean(_loc3_)))
                        {
                           break loop1;
                        }
                     }
                     if(§§pop().length > MaxFeedBacks)
                     {
                        if(_loc6_ || Boolean(_loc3_))
                        {
                           break;
                        }
                     }
                     break loop0;
                  }
               }
               §§push(_loc3_.cfeedbacks);
               break;
            }
            §§pop().shift();
            break;
         }
      }
      
      private function GetWorstValue() : Number
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc2_:* = NaN;
         var _loc1_:* = 0;
         var _loc3_:int = 0;
         var _loc4_:* = this.m_penalties;
         loop0:
         for each(_loc3_ in _loc4_)
         {
            while(true)
            {
               §§push(Number(_loc3_));
               if(_loc6_ || Boolean(_loc2_))
               {
                  _loc2_ = §§pop();
                  if(!_loc6_)
                  {
                     continue loop0;
                  }
                  §§push(_loc2_);
                  if(_loc5_ && Boolean(_loc3_))
                  {
                     break;
                  }
               }
               if(§§pop() > _loc1_)
               {
                  if(_loc6_ || Boolean(this))
                  {
                     §§push(_loc2_);
                     if(!(_loc5_ && Boolean(_loc3_)))
                     {
                        §§push(Number(§§pop()));
                     }
                     break;
                  }
               }
               continue loop0;
            }
            _loc1_ = §§pop();
         }
         return _loc1_;
      }
      
      private function MakeNewFeedback() : void
      {
         §§push(false);
         var _loc10_:Boolean = true;
         var _loc11_:* = §§pop();
         var _loc5_:String = null;
         var _loc6_:* = NaN;
         var _loc7_:* = NaN;
         §§push(this.GetWorstValue());
         if(_loc10_ || Boolean(_loc2_))
         {
            §§push(Number(§§pop()));
         }
         var _loc1_:* = §§pop();
         while(true)
         {
            §§push(_loc1_);
            if(_loc10_)
            {
               §§push(§§pop() - 50);
               if(!(_loc10_ || Boolean(_loc1_)))
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc2_:* = §§pop();
         var _loc3_:int = 0;
         var _loc4_:Number = 0;
         loop0:
         for(_loc5_ in this.m_penalties)
         {
            loop2:
            while(true)
            {
               while(true)
               {
                  if(!(_loc11_ && Boolean(this)))
                  {
                     §§push(this.m_penalties[_loc5_] - _loc2_);
                     if(!_loc11_)
                     {
                        var _temp_4:* = §§pop();
                        §§push(_temp_4);
                        §§push(_temp_4);
                        if(!_loc10_)
                        {
                           break;
                        }
                        _loc6_ = §§pop();
                        if(!(_loc10_ || Boolean(_loc3_)))
                        {
                           break loop2;
                        }
                     }
                     if(§§pop() <= 0)
                     {
                        continue loop0;
                     }
                     if(!(_loc10_ || Boolean(this)))
                     {
                        continue loop0;
                     }
                  }
                  var _temp_7:* = Utils.Random(0,_loc6_);
                  §§push(_temp_7);
                  §§push(_temp_7);
                  if(!_loc11_)
                  {
                     break;
                  }
                  addr00e1:
                  if(§§pop() <= §§pop())
                  {
                     continue loop0;
                  }
                  if(_loc11_ && Boolean(_loc1_))
                  {
                     continue loop0;
                  }
                  _loc3_ = int(_loc5_);
                  if(!_loc10_)
                  {
                     continue loop0;
                  }
                  §§push(_loc7_);
                  if(!(_loc11_ && Boolean(_loc2_)))
                  {
                     break loop2;
                  }
                  §§goto(addr0113);
               }
               _loc7_ = §§pop();
               if(_loc10_)
               {
                  §§goto(addr00e1);
                  §§push(_loc4_);
               }
               §§goto(addr0113);
            }
            addr0113:
            _loc4_ = §§pop();
         }
         if(_loc10_)
         {
            if(_loc3_ != 0)
            {
               if(_loc10_)
               {
                  this.AddFeedback(_loc3_,this.m_penalties[_loc3_]);
               }
            }
         }
      }
      
      private function UpdateReputation() : void
      {
         §§push(false);
         var _loc8_:Boolean = true;
         var _loc9_:* = §§pop();
         §§push(this.GetWorstValue());
         if(_loc8_ || Boolean(_loc3_))
         {
            §§push(Number(§§pop()));
         }
         var _loc1_:* = §§pop();
         var _loc2_:GameStatus = this.m_gameLogic.GetGameStatus();
         §§push(1000);
         §§push(_loc1_);
         if(_loc8_)
         {
            §§push(§§pop() * 5);
         }
         §§push(§§pop() - §§pop());
         if(_loc8_)
         {
            §§push(Number(§§pop()));
         }
         var _loc3_:* = §§pop();
         var _loc4_:Number = Math.abs(_loc2_.reputation - _loc3_);
         §§push(1);
         §§push(_loc4_);
         if(!_loc9_)
         {
            §§push(§§pop() * 0.01);
         }
         §§push(§§pop() + §§pop());
         if(!(_loc9_ && Boolean(_loc3_)))
         {
            §§push(Number(§§pop()));
         }
         var _loc5_:* = §§pop();
         var _loc6_:Number = Math.min(this.m_recievedRecords / 20,1);
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc8_ || Boolean(_loc2_))
               {
                  §§push(_loc3_);
                  if(!_loc8_)
                  {
                     break loop0;
                  }
                  if(§§pop() <= _loc2_.reputation)
                  {
                     §§push(1.7);
                     if(_loc8_)
                     {
                        §§push(Number(§§pop()));
                        if(_loc8_)
                        {
                           break;
                        }
                     }
                     break loop0;
                  }
               }
               §§push(0.8);
               if(!_loc9_)
               {
                  §§push(Number(§§pop()));
                  if(_loc8_ || Boolean(this))
                  {
                     break;
                  }
               }
               break loop0;
            }
            §§push(Number(§§pop()));
            break;
         }
         var _loc7_:* = §§pop();
         if(_loc8_)
         {
            §§push(_loc2_);
            §§push(Utils);
            §§push(_loc2_.reputation);
            §§push(_loc3_);
            §§push(_loc5_);
            if(_loc8_)
            {
               while(true)
               {
                  §§push(_loc6_);
                  if(_loc8_)
                  {
                     §§push(§§pop() * §§pop());
                     if(_loc9_ && Boolean(_loc1_))
                     {
                        break;
                     }
                     §§push(_loc7_);
                  }
                  §§push(§§pop() * §§pop());
                  break;
               }
            }
            §§pop().reputation = §§pop().AdvanceNumber(§§pop(),§§pop(),§§pop());
         }
      }
      
      public function Update(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            if(_loc3_ || _loc2_)
            {
               §§push(this);
               §§push(this.m_globalTimer);
               if(_loc3_)
               {
                  §§push(§§pop() + param1);
               }
               §§pop().m_globalTimer = §§pop();
               while(true)
               {
                  if(!(_loc2_ && Boolean(param1)))
                  {
                     if(this.m_recievedRecords < 0)
                     {
                        if(_loc3_ || Boolean(param1))
                        {
                           return;
                        }
                        break;
                     }
                     §§push(this);
                     §§push(this.m_timer);
                     if(!_loc2_)
                     {
                        §§push(§§pop() + param1);
                     }
                     §§pop().m_timer = §§pop();
                     if(_loc2_ && _loc2_)
                     {
                        break loop0;
                     }
                  }
                  if(this.m_timer > 5)
                  {
                     if(_loc3_ || Boolean(param1))
                     {
                        §§push(this);
                        §§push(this.m_timer);
                        if(_loc3_ || Boolean(this))
                        {
                           §§push(§§pop() - 5);
                        }
                        §§pop().m_timer = §§pop();
                        break;
                     }
                  }
                  break loop0;
               }
            }
            this.MakeNewFeedback();
            if(_loc3_ || Boolean(this))
            {
               this.UpdateReputation();
            }
            break;
         }
      }
   }
}

