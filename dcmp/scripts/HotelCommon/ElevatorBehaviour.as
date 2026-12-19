package HotelCommon
{
   import FGKit.Properties.BoolProperty;
   import FGKit.Properties.IntProperty;
   import FGKit.Properties.PointProperty;
   import FGKit.Utils;
   import FGKit.World.Behaviour;
   import flash.errors.IllegalOperationError;
   
   public class ElevatorBehaviour extends Behaviour
   {
      
      private static const DIR_DOWN:int = 2;
      
      private static const STATE_IDLE:int = 0;
      
      private static const STATE_BOARD:int = 1;
      
      private static const STATE_UNBOARD:int = 2;
      
      private static const STATE_MOVE:int = 3;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      
      private static const DIR_NONE:int = 0;
      
      private static const DIR_UP:int = 1;
      
      if(_loc2_ || Boolean(ElevatorBehaviour))
      {
         DIR_DOWN = 2;
         if(!_loc1_)
         {
            STATE_IDLE = 0;
            STATE_BOARD = 1;
         }
         STATE_UNBOARD = 2;
         STATE_MOVE = 3;
      }
      
      private static const STATE_UNBOARDIDLE:int = 4;
      
      private const m_maxCabinSpeed:Number = 400;
      
      private const m_minCabinSpeed:Number = 30;
      
      private const m_cabinAcceleration:Number = 2666.6666666666665;
      
      internal var m_direction:int = 1;
      
      internal var m_state:int = 0;
      
      public var m_floor:int = -1;
      
      public var m_cabinY:Number = 0;
      
      public var m_cabinSpeed:Number = 0;
      
      public var m_users:Vector.<IElevatorUser>;
      
      public var m_queue:Vector.<IElevatorUser>;
      
      public var m_boardingUsers:Vector.<IElevatorUser> = null;
      
      public var m_unboardingUsers:Vector.<IElevatorUser> = null;
      
      private var m_unboardIdleTimer:Number = 0;
      
      public function ElevatorBehaviour()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         this.m_users = new Vector.<IElevatorUser>();
         if(!(_loc1_ && _loc1_))
         {
            this.m_queue = new Vector.<IElevatorUser>();
            if(!(_loc1_ && _loc2_))
            {
               super();
               AddProperty(IntProperty.Create("maxLoad",5));
               AddProperty(PointProperty.Create("queueRange",0,20));
            }
            AddProperty(PointProperty.Create("cabinGuestRange",50,100));
         }
         AddProperty(BoolProperty.Create("service",false));
         AddProperty(IntProperty.Create("guestsServed",0));
      }
      
      public function GetStateAsString() : String
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         §§push(this.m_state);
         if(!_loc2_)
         {
            var _loc1_:* = §§pop();
            loop0:
            while(true)
            {
               if(!_loc2_)
               {
                  loop1:
                  while(true)
                  {
                     loop2:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(STATE_IDLE);
                           §§push(_loc1_);
                           if(!(_loc2_ && _loc3_))
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(_loc3_ || _loc3_)
                                 {
                                    addr009e:
                                    §§push(0);
                                    break loop0;
                                 }
                                 break;
                              }
                              §§push(STATE_MOVE);
                              if(_loc2_ && _loc2_)
                              {
                                 break loop2;
                              }
                              §§push(_loc1_);
                              if(!(_loc3_ || Boolean(this)))
                              {
                                 break loop1;
                              }
                           }
                           if(§§pop() === §§pop())
                           {
                              if(_loc3_ || Boolean(_loc1_))
                              {
                                 §§push(1);
                                 break loop0;
                              }
                              break;
                           }
                           §§push(STATE_BOARD);
                           if(_loc3_)
                           {
                              break loop2;
                           }
                           break loop0;
                        }
                        §§goto(addr010e);
                     }
                     §§push(_loc1_);
                     if(!(_loc2_ && _loc2_))
                     {
                        if(§§pop() === §§pop())
                        {
                           if(_loc3_ || Boolean(this))
                           {
                              §§push(2);
                              break loop0;
                           }
                           break loop3;
                        }
                        §§push(STATE_UNBOARD);
                        §§push(_loc1_);
                     }
                     break;
                  }
                  if(§§pop() === §§pop())
                  {
                     addr010e:
                     §§push(3);
                     if(_loc3_)
                     {
                     }
                     break;
                  }
                  §§push(4);
                  break;
               }
               §§goto(addr009e);
            }
         }
         switch(§§pop())
         {
            case 0:
               return "idle";
            case 1:
               return "move";
            case 2:
               return "board";
            case 3:
               return "unboard";
            default:
               return "ERROR";
         }
      }
      
      public function GetDirecitonAsString() : String
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         §§push(this.m_direction);
         if(_loc3_ || _loc3_)
         {
            var _loc1_:* = §§pop();
            loop0:
            while(true)
            {
               loop1:
               while(true)
               {
                  if(_loc3_)
                  {
                     loop2:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(DIR_DOWN);
                           §§push(_loc1_);
                           if(_loc3_)
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(_loc3_)
                                 {
                                    §§push(0);
                                    break loop0;
                                 }
                                 break;
                              }
                              §§push(DIR_NONE);
                              §§push(_loc1_);
                              if(_loc2_ && _loc3_)
                              {
                                 break loop2;
                              }
                           }
                           if(§§pop() === §§pop())
                           {
                              if(_loc3_)
                              {
                                 §§push(1);
                                 break loop0;
                              }
                              break;
                           }
                           §§push(DIR_UP);
                           if(_loc3_ || Boolean(this))
                           {
                              §§push(_loc1_);
                              break loop2;
                           }
                           break loop1;
                        }
                     }
                     if(§§pop() === §§pop())
                     {
                        break loop3;
                     }
                     §§push(3);
                     break loop0;
                  }
                  §§push(2);
                  break;
               }
               break;
            }
         }
         switch(§§pop())
         {
            case 0:
               return "down";
            case 1:
               return "none";
            case 2:
               return "up";
            default:
               return "ERROR";
         }
      }
      
      internal function GetWorldQuery() : WorldQuery
      {
         return (GetEntity().GetWorld().GetObjectPropertyValue("gameLogic") as HotelGameLogic).GetWorldQuery();
      }
      
      override public function Update(param1:Number) : void
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         §§push(1 / 120);
         if(!_loc6_)
         {
            §§push(Number(§§pop()));
         }
         var _loc2_:* = §§pop();
         var _loc3_:int = Math.round(param1 / _loc2_);
         if(_loc5_ || Boolean(param1))
         {
            §§push(_loc3_);
            if(_loc5_)
            {
               while(true)
               {
                  §§push(§§pop() * _loc2_);
                  if(_loc5_ || Boolean(_loc3_))
                  {
                     §§push(param1);
                     if(_loc6_)
                     {
                        break;
                     }
                     §§push(§§pop() - §§pop());
                  }
                  §§push(0.001);
                  break;
               }
               if(§§pop() > §§pop())
               {
                  if(_loc5_ || Boolean(param1))
                  {
                     §§goto(addr007b);
                  }
               }
            }
            var _loc4_:* = §§pop();
            while(_loc4_ < _loc3_)
            {
               this.DoUpdate(_loc2_);
               if(_loc6_ && Boolean(this))
               {
                  break;
               }
               _loc4_++;
               if(_loc6_)
               {
                  break;
               }
            }
            return;
         }
         addr007b:
         throw new IllegalOperationError();
      }
      
      private function DoUpdate(param1:Number) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc3_ || Boolean(this))
               {
                  if(this.m_floor != -1)
                  {
                     break;
                  }
                  if(_loc4_ && _loc3_)
                  {
                     break loop0;
                  }
               }
               this.m_floor = this.GetWorldQuery().GetEntityFloor(GetEntity());
               if(_loc3_)
               {
                  break loop0;
               }
               break;
            }
            §§push(this.m_state);
            if(!_loc4_)
            {
               var _loc2_:* = §§pop();
               loop2:
               while(true)
               {
                  if(!_loc4_)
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
                              loop6:
                              while(true)
                              {
                                 loop7:
                                 while(true)
                                 {
                                    while(true)
                                    {
                                       §§push(STATE_BOARD);
                                       if(!(_loc4_ && Boolean(_loc2_)))
                                       {
                                          §§push(_loc2_);
                                          if(_loc4_)
                                          {
                                             break;
                                          }
                                          if(§§pop() === §§pop())
                                          {
                                             if(_loc3_ || Boolean(_loc2_))
                                             {
                                                §§push(0);
                                                break loop2;
                                             }
                                             break loop7;
                                          }
                                          §§push(STATE_UNBOARD);
                                          if(_loc3_ || Boolean(this))
                                          {
                                             §§push(_loc2_);
                                             if(!_loc3_)
                                             {
                                                break loop6;
                                             }
                                             if(§§pop() === §§pop())
                                             {
                                                if(!_loc4_)
                                                {
                                                   §§push(1);
                                                   if(!(_loc4_ && Boolean(param1)))
                                                   {
                                                      break loop2;
                                                   }
                                                   break loop4;
                                                }
                                                break loop5;
                                             }
                                             §§push(STATE_IDLE);
                                             if(!(_loc3_ || Boolean(param1)))
                                             {
                                                break loop3;
                                             }
                                          }
                                       }
                                       §§push(_loc2_);
                                       if(_loc3_ || Boolean(this))
                                       {
                                          break loop6;
                                       }
                                       break;
                                    }
                                    §§goto(addr0194);
                                 }
                                 §§goto(addr01b4);
                              }
                              if(§§pop() === §§pop())
                              {
                                 if(!(_loc4_ && Boolean(param1)))
                                 {
                                    §§push(2);
                                    break loop2;
                                 }
                                 break;
                              }
                              §§push(STATE_MOVE);
                              §§push(_loc2_);
                              if(!_loc4_)
                              {
                                 addr0194:
                                 if(§§pop() === §§pop())
                                 {
                                    if(!(_loc4_ && _loc3_))
                                    {
                                       break;
                                    }
                                    break loop7;
                                 }
                                 §§push(STATE_UNBOARDIDLE);
                                 break loop4;
                              }
                              §§goto(addr01b0);
                           }
                        }
                        addr01b0:
                        if(§§pop() === _loc2_)
                        {
                           addr01b4:
                           §§push(4);
                           if(!(_loc4_ && _loc3_))
                           {
                              break;
                           }
                           break loop2;
                        }
                        §§push(5);
                        break loop2;
                     }
                     break;
                  }
                  break loop5;
               }
            }
            switch(§§pop())
            {
               case 0:
                  this.HandleBoard();
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     break;
                  }
                  addr00b1:
                  break;
               case 1:
                  this.HandleUnboard();
                  if(_loc3_)
                  {
                     break;
                  }
                  addr00a0:
                  break;
               case 2:
                  this.HandleIdle();
                  if(!(_loc3_ || Boolean(_loc2_)))
                  {
                     break;
                  }
                  §§goto(addr00a0);
                  break;
               case 3:
                  this.HandleMove(param1);
                  if(_loc4_)
                  {
                     break;
                  }
                  §§goto(addr00b1);
                  break;
               case 4:
                  this.HandleUnboardIdle(param1);
                  if(_loc4_ && Boolean(param1))
                  {
                  }
            }
            return;
         }
         this.m_cabinY = this.GetWorldQuery().GetPositionByFloor(this.m_floor);
         break loop1;
      }
      
      private function IsUpButtonPressed(param1:int) : Boolean
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:int = 0;
         loop0:
         do
         {
            if(_loc2_ >= this.m_queue.length)
            {
               break;
            }
            addr00c5:
            §§push(this.m_queue[_loc2_].GetFloor() == param1);
            if(!_loc3_)
            {
               var _temp_2:* = §§pop();
               while(true)
               {
                  §§push(_temp_2);
                  if(_temp_2)
                  {
                     if(_loc3_ && Boolean(_loc2_))
                     {
                        break;
                     }
                     §§pop();
                     if(!(_loc4_ || _loc3_))
                     {
                        break loop0;
                     }
                     §§push(this.m_queue[_loc2_].GetTargetFloor() > param1);
                     if(_loc3_ && Boolean(this))
                     {
                        break;
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc4_ || Boolean(param1))
                     {
                        §§push(true);
                        if(_loc4_ || Boolean(param1))
                        {
                           return §§pop();
                        }
                        break;
                     }
                  }
                  continue loop0;
               }
            }
            return §§pop();
         }
         while(_loc2_++, !_loc3_);
         §§goto(addr00c5);
         §§push(false);
      }
      
      private function IsDownButtonPressed(param1:int) : Boolean
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc2_:int = 0;
         loop0:
         while(_loc2_ < this.m_queue.length)
         {
            §§push(this.m_queue[_loc2_].GetFloor() == param1);
            if(!_loc4_)
            {
               var _temp_1:* = §§pop();
               while(true)
               {
                  §§push(_temp_1);
                  if(_temp_1)
                  {
                     if(!_loc3_)
                     {
                        break;
                     }
                     §§pop();
                     if(!(_loc3_ || Boolean(_loc2_)))
                     {
                        continue loop0;
                     }
                     §§push(this.m_queue[_loc2_].GetTargetFloor() < param1);
                     if(_loc4_)
                     {
                        break;
                     }
                  }
                  if(!§§pop())
                  {
                     _loc2_++;
                     if(_loc4_ && Boolean(_loc2_))
                     {
                        break loop0;
                     }
                     continue loop0;
                  }
                  if(_loc4_)
                  {
                     break loop0;
                  }
                  §§push(true);
                  if(_loc4_ && Boolean(this))
                  {
                     break;
                  }
               }
               §§goto(addr00b7);
            }
            return §§pop();
         }
         addr00b7:
         false;
         return §§pop();
      }
      
      private function HasUpRequests(param1:int) : Boolean
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         var _loc2_:int = 0;
         do
         {
            §§push(_loc2_);
            if(_loc4_ || Boolean(param1))
            {
               if(§§pop() >= this.m_queue.length)
               {
                  break;
               }
               if(this.m_queue[_loc2_].GetFloor() > param1)
               {
                  if(_loc4_ || Boolean(_loc3_))
                  {
                     return true;
                  }
                  break;
               }
               continue;
            }
            §§goto(addr007a);
         }
         while(_loc2_++, !_loc5_);
         addr007a:
         var _loc3_:* = §§pop();
         if(_loc5_ && Boolean(_loc2_))
         {
         }
         while(_loc3_ < this.m_users.length)
         {
            if(this.m_users[_loc3_].GetTargetFloor() > param1)
            {
               if(!_loc5_)
               {
                  §§push(true);
                  if(!(_loc5_ && Boolean(param1)))
                  {
                     return §§pop();
                  }
                  §§goto(addr00e9);
               }
            }
            else
            {
               _loc3_++;
               if(!(_loc4_ || Boolean(_loc3_)))
               {
                  break;
               }
            }
         }
         addr00e9:
         0;
         return §§pop();
      }
      
      private function HasDownRequests(param1:int) : Boolean
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         var _loc2_:int = 0;
         do
         {
            §§push(_loc2_);
            if(!_loc4_)
            {
               var _loc3_:* = §§pop();
               while(true)
               {
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     while(_loc3_ < this.m_users.length)
                     {
                        if(this.m_users[_loc3_].GetTargetFloor() >= param1)
                        {
                           _loc3_++;
                           if(!(_loc4_ || Boolean(this)))
                           {
                              break;
                           }
                           continue;
                        }
                        if(_loc5_)
                        {
                           continue;
                        }
                     }
                     §§push(false);
                     break;
                  }
                  §§push(true);
                  if(!(_loc5_ && Boolean(_loc3_)))
                  {
                     return §§pop();
                  }
                  break;
               }
            }
            §§goto(addr0074);
         }
         while(_loc2_++, _loc4_ || Boolean(_loc2_));
         addr0074:
         if(§§pop() >= this.m_queue.length)
         {
            break loop0;
         }
         if(this.m_queue[_loc2_].GetFloor() < param1)
         {
            if(_loc4_ || Boolean(this))
            {
               return true;
            }
            break loop0;
         }
         continue loop0;
         return §§pop();
      }
      
      private function ChooseNewDirection(param1:int) : int
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               if(!(_loc5_ && Boolean(param1)))
               {
                  §§push(this.HasUpRequests(param1));
                  if(_loc4_ || Boolean(this))
                  {
                     §§push(Boolean(§§pop()));
                     if(_loc4_ || Boolean(param1))
                     {
                        var _temp_18:* = §§pop();
                        §§push(_temp_18);
                        if(_temp_18)
                        {
                           break;
                        }
                        if(_loc5_)
                        {
                           break loop0;
                        }
                     }
                  }
                  §§pop();
               }
               §§push(this.IsUpButtonPressed(param1));
               if(_loc4_)
               {
                  break loop0;
               }
               continue loop2;
            }
            §§push(Boolean(§§pop()));
            continue loop2;
         }
         §§push(Boolean(§§pop()));
         if(_loc4_)
         {
            break loop1;
         }
         var _loc2_:* = §§pop();
         loop2:
         while(true)
         {
            while(true)
            {
               if(!_loc5_)
               {
                  §§push(this.HasDownRequests(param1));
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     §§push(Boolean(§§pop()));
                     if(_loc4_ || Boolean(_loc3_))
                     {
                        var _temp_14:* = §§pop();
                        §§push(_temp_14);
                        if(_temp_14)
                        {
                           break;
                        }
                        if(!(_loc4_ || Boolean(param1)))
                        {
                           break loop2;
                        }
                     }
                  }
                  §§pop();
               }
               §§push(this.IsDownButtonPressed(param1));
               if(_loc4_)
               {
                  break loop2;
               }
               §§goto(addr00c1);
            }
            §§goto(addr00c1);
         }
         §§push(Boolean(§§pop()));
         if(!_loc5_)
         {
            break loop3;
         }
         addr00c1:
         var _loc3_:* = §§pop();
         loop4:
         while(true)
         {
            if(_loc4_ || Boolean(this))
            {
               loop5:
               while(true)
               {
                  loop6:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(Boolean(_loc2_));
                        if(_loc4_ || Boolean(this))
                        {
                           var _temp_9:* = §§pop();
                           §§push(_temp_9);
                           §§push(_temp_9);
                           if(_loc5_ && Boolean(_loc3_))
                           {
                              break;
                           }
                           if(!§§pop())
                           {
                              break loop6;
                           }
                           if(_loc5_)
                           {
                              break loop5;
                           }
                        }
                        §§pop();
                        §§push(this.m_direction);
                        if(!_loc5_)
                        {
                           var _temp_11:* = §§pop() == DIR_UP;
                           §§push(_temp_11);
                           §§push(_temp_11);
                           break;
                        }
                        break loop4;
                     }
                     if(!§§pop())
                     {
                        break loop5;
                     }
                     break;
                  }
                  if(§§pop())
                  {
                     §§push(DIR_UP);
                     if(!(_loc5_ && Boolean(_loc2_)))
                     {
                        return §§pop();
                     }
                  }
                  else
                  {
                     §§goto(addr0143);
                     §§push(_loc3_);
                  }
                  §§goto(addr0170);
               }
               §§pop();
               if(_loc4_ || Boolean(this))
               {
                  §§push(!_loc3_);
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     break loop6;
                  }
                  addr0143:
                  if(§§pop())
                  {
                     if(_loc4_ || Boolean(this))
                     {
                        addr0155:
                        §§push(DIR_DOWN);
                        if(!(_loc5_ && Boolean(_loc2_)))
                        {
                           addr0170:
                           return §§pop();
                        }
                        break;
                     }
                  }
                  addr0171:
                  §§push(DIR_NONE);
                  break;
               }
               §§goto(addr0155);
            }
            §§goto(addr0171);
         }
         return §§pop();
      }
      
      private function CanBoard(param1:int, param2:Object, param3:int) : Boolean
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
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
                           while(true)
                           {
                              if(!(_loc5_ && Boolean(param1)))
                              {
                                 if(param2.GetFloor() != param1)
                                 {
                                    break;
                                 }
                                 if(_loc5_ && Boolean(param2))
                                 {
                                    break;
                                 }
                                 §§push(param2.GetTargetFloor() > param1);
                                 if(_loc5_ && Boolean(param3))
                                 {
                                    break loop5;
                                 }
                                 var _temp_4:* = §§pop();
                                 §§push(_temp_4);
                                 §§push(_temp_4);
                                 if(_loc4_)
                                 {
                                    if(§§pop())
                                    {
                                       §§pop();
                                       if(!_loc4_)
                                       {
                                          break loop0;
                                       }
                                       §§push(param3);
                                       if(_loc5_ && Boolean(param1))
                                       {
                                          break loop4;
                                       }
                                       §§push(DIR_UP);
                                       if(_loc5_)
                                       {
                                          break loop3;
                                       }
                                       §§push(§§pop() == §§pop());
                                       if(!_loc4_)
                                       {
                                          break loop1;
                                       }
                                    }
                                    var _temp_6:* = §§pop();
                                    §§push(_temp_6);
                                    §§push(_temp_6);
                                    if(_loc5_)
                                    {
                                       break loop2;
                                    }
                                 }
                                 if(§§pop())
                                 {
                                    break loop1;
                                 }
                                 §§pop();
                                 if(!_loc4_)
                                 {
                                    break loop0;
                                 }
                              }
                              var _temp_7:* = param2.GetTargetFloor() < param1;
                              §§push(_temp_7);
                              §§push(_temp_7);
                              break loop2;
                           }
                           §§goto(addr00c2);
                        }
                        §§goto(addr00b5);
                     }
                     §§goto(addr00bd);
                  }
                  §§goto(addr00c0);
               }
               if(§§pop())
               {
                  addr00b5:
                  §§pop();
                  if(!_loc5_)
                  {
                     break loop0;
                  }
                  addr00c2:
                  return false;
               }
               break;
            }
            return §§pop();
         }
         addr00c0:
         addr00bd:
         §§push(param3 == DIR_DOWN);
         break loop1;
      }
      
      private function CanUnboard(param1:int, param2:Object) : Boolean
      {
         return param2.GetTargetFloor() == param1;
      }
      
      private function HasToUnboard(param1:int) : Boolean
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:int = 0;
         do
         {
            if(_loc2_ >= this.m_users.length)
            {
               break;
            }
            addr008c:
            §§push(this.CanUnboard(param1,this.m_users[_loc2_]));
            if(_loc4_ || Boolean(this))
            {
               if(!§§pop())
               {
                  continue;
               }
               if(!(_loc4_ || Boolean(this)))
               {
                  break;
               }
               §§push(true);
               if(_loc4_ || Boolean(_loc2_))
               {
                  return §§pop();
               }
            }
            return §§pop();
         }
         while(_loc2_++, !_loc3_);
         §§goto(addr008c);
         §§push(false);
      }
      
      private function HasToBoard(param1:int, param2:int) : Boolean
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         if(_loc4_)
         {
            if(this.m_users.length >= GetIntPropertyValue("maxLoad"))
            {
               if(!(_loc5_ && Boolean(param2)))
               {
                  return false;
               }
            }
         }
         var _loc3_:int = 0;
         do
         {
            if(_loc3_ >= this.m_queue.length)
            {
               break;
            }
            addr00b8:
            §§push(this.CanBoard(param1,this.m_queue[_loc3_],param2));
            if(!_loc5_)
            {
               if(!§§pop())
               {
                  continue;
               }
               if(!(_loc4_ || Boolean(param1)))
               {
                  continue;
               }
               §§push(true);
               if(_loc4_ || Boolean(param1))
               {
                  return §§pop();
               }
            }
            return §§pop();
         }
         while(_loc3_++, _loc4_ || Boolean(_loc3_));
         §§goto(addr00b8);
         §§push(false);
      }
      
      private function HandleUnboard() : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc1_:* = 0;
         var _loc2_:IElevatorUser = null;
         loop1:
         while(true)
         {
            loop2:
            while(true)
            {
               if(_loc4_)
               {
                  if(this.m_unboardingUsers != null)
                  {
                     if(this.m_unboardingUsers.length == 0)
                     {
                        if(!_loc3_)
                        {
                           break loop1;
                        }
                     }
                     break;
                  }
                  if(!(_loc3_ && Boolean(this)))
                  {
                     this.m_unboardingUsers = new Vector.<IElevatorUser>();
                     if(!_loc3_)
                     {
                        _loc1_ = 0;
                     }
                  }
               }
               while(true)
               {
                  if(_loc1_ >= this.m_users.length)
                  {
                     if(_loc4_ || _loc3_)
                     {
                        break loop2;
                     }
                     break;
                  }
                  if(this.CanUnboard(this.m_floor,this.m_users[_loc1_]))
                  {
                     if(!_loc4_)
                     {
                        continue;
                     }
                     _loc2_ = this.m_users.splice(_loc1_,1)[0];
                     if(!_loc3_)
                     {
                        this.m_unboardingUsers.push(_loc2_);
                        if(!_loc3_)
                        {
                           _loc2_.StartUnboarding();
                           while(true)
                           {
                              if(_loc4_ || Boolean(_loc1_))
                              {
                                 AddIntPropertyValue("guestsServed",1);
                                 if(!(_loc4_ || Boolean(_loc2_)))
                                 {
                                    break;
                                 }
                              }
                              §§push(_loc1_);
                              if(!_loc3_)
                              {
                                 §§push(§§pop() - 1);
                              }
                              _loc1_ = §§pop();
                              break;
                           }
                        }
                     }
                  }
                  _loc1_++;
                  if(!(_loc4_ || Boolean(_loc2_)))
                  {
                     break loop1;
                  }
               }
               §§goto(addr012f);
            }
            return;
         }
         this.m_unboardingUsers = null;
         if(!(_loc3_ && Boolean(this)))
         {
            addr012f:
            this.PerformDecision();
         }
         break loop2;
      }
      
      private function HandleUnboardIdle(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc3_)
               {
                  §§push(this);
                  §§push(this.m_unboardIdleTimer);
                  if(!_loc2_)
                  {
                     §§push(§§pop() + param1);
                  }
                  §§pop().m_unboardIdleTimer = §§pop();
                  if(!_loc3_)
                  {
                     break;
                  }
                  if(this.m_unboardIdleTimer <= 0.3)
                  {
                     break loop0;
                  }
                  if(_loc2_)
                  {
                     break loop0;
                  }
               }
               this.m_unboardIdleTimer = 0;
               if(_loc3_ || Boolean(this))
               {
                  break;
               }
               break loop0;
            }
            this.PerformDecision();
            break;
         }
      }
      
      private function HandleBoard() : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc1_:* = 0;
         var _loc2_:IElevatorUser = null;
         while(true)
         {
            if(_loc4_)
            {
               if(this.m_boardingUsers != null)
               {
                  if(this.m_boardingUsers.length == 0)
                  {
                     this.m_boardingUsers = null;
                     this.PerformDecision();
                  }
                  §§goto(addr0121);
               }
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this.m_boardingUsers = new Vector.<IElevatorUser>();
                  if(!_loc4_)
                  {
                     break;
                  }
               }
            }
            _loc1_ = 0;
            break;
         }
         for(; _loc1_ < this.m_queue.length; _loc1_++)
         {
            if(this.m_boardingUsers.length + this.m_users.length >= GetIntPropertyValue("maxLoad"))
            {
               break;
            }
            if(this.CanBoard(this.m_floor,this.m_queue[_loc1_],this.m_direction))
            {
               if(_loc3_ && Boolean(this))
               {
                  break;
               }
               _loc2_ = this.m_queue.splice(_loc1_,1)[0];
               if(_loc4_)
               {
                  this.m_boardingUsers.push(_loc2_);
                  if(!(_loc4_ || _loc3_))
                  {
                     continue;
                  }
               }
               _loc2_.StartBoarding();
               if(_loc4_ || Boolean(_loc2_))
               {
                  §§push(_loc1_);
                  if(_loc4_)
                  {
                     §§push(§§pop() - 1);
                  }
                  _loc1_ = §§pop();
               }
            }
         }
         addr0121:
      }
      
      private function HandleIdle() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!(_loc2_ && Boolean(_loc2_)))
         {
            this.PerformDecision();
         }
      }
      
      private function HandleMove(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = _temp_1;
         var _loc7_:* = 0;
         loop1:
         while(true)
         {
            loop2:
            while(true)
            {
               loop12:
               while(true)
               {
                  loop13:
                  while(true)
                  {
                     while(true)
                     {
                        if(!_loc8_)
                        {
                           §§push(this.m_direction);
                           if(!_loc9_)
                           {
                              break;
                           }
                           §§push(DIR_UP);
                           if(_loc8_)
                           {
                              break loop13;
                           }
                           if(§§pop() != §§pop())
                           {
                              §§push(this.m_floor);
                              if(!_loc8_)
                              {
                                 break loop12;
                              }
                              §§goto(addr007b);
                           }
                        }
                        §§push(this.m_floor);
                        if(!_loc8_)
                        {
                           §§push(1);
                           break loop13;
                        }
                        break loop1;
                     }
                     break loop1;
                  }
                  §§push(§§pop() + §§pop());
                  if(_loc9_ || Boolean(_loc3_))
                  {
                     §§push(int(§§pop()));
                     if(_loc9_)
                     {
                        break loop14;
                     }
                     break;
                  }
                  break loop2;
               }
               §§push(§§pop() - 1);
               break;
            }
            §§push(int(§§pop()));
            if(_loc9_ || Boolean(_loc2_))
            {
               break;
            }
            §§goto(addr007b);
         }
         addr007b:
         var _loc2_:int = §§pop();
         §§push(this.GetWorldQuery().GetPositionByFloor(_loc2_));
         if(!_loc8_)
         {
            §§push(Number(§§pop()));
         }
         var _loc3_:* = §§pop();
         var _loc4_:Number = Math.abs(_loc3_ - this.m_cabinY);
         loop3:
         while(true)
         {
            loop4:
            while(true)
            {
               if(!(_loc8_ && Boolean(_loc2_)))
               {
                  §§push(this.WillStopOnFloor(_loc2_));
                  if(_loc8_ && Boolean(_loc2_))
                  {
                     break;
                  }
                  §§push(Boolean(§§pop()));
                  if(!_loc9_)
                  {
                     break;
                  }
                  var _temp_15:* = §§pop();
                  §§push(_temp_15);
                  if(!_temp_15)
                  {
                     break;
                  }
                  if(_loc8_)
                  {
                     break;
                  }
                  §§pop();
                  if(_loc8_ && Boolean(param1))
                  {
                     break loop3;
                  }
               }
               while(true)
               {
                  while(true)
                  {
                     §§push(_loc4_);
                     if(!_loc8_)
                     {
                        §§push(§§pop() < 30);
                        break loop4;
                     }
                     §§goto(addr0126);
                  }
                  §§goto(addr012d);
               }
               §§goto(addr012e);
            }
            if(§§pop())
            {
               break;
            }
            §§push(this.m_maxCabinSpeed);
            if(_loc8_ && Boolean(param1))
            {
               break loop10;
            }
            §§goto(addr0126);
         }
         §§push(this.m_minCabinSpeed);
         if(!(_loc8_ && Boolean(_loc3_)))
         {
            §§push(Number(§§pop()));
            if(!(_loc8_ && Boolean(param1)))
            {
               addr012d:
               §§push(Number(§§pop()));
            }
         }
         else
         {
            addr0126:
            §§push(Number(§§pop()));
            if(!_loc8_)
            {
               §§goto(addr012d);
            }
         }
         addr012e:
         var _loc5_:* = §§pop();
         if(!_loc8_)
         {
            §§push(this);
            §§push(Utils);
            §§push(this.m_cabinSpeed);
            §§push(_loc5_);
            §§push(this.m_cabinAcceleration);
            if(_loc9_ || Boolean(_loc3_))
            {
               §§push(§§pop() * param1);
            }
            §§pop().m_cabinSpeed = §§pop().AdvanceNumber(§§pop(),§§pop(),§§pop());
         }
         var _loc6_:* = false;
         loop5:
         while(true)
         {
            loop6:
            while(true)
            {
               while(true)
               {
                  §§push(this.m_cabinY);
                  if(_loc9_ || Boolean(_loc3_))
                  {
                     §§push(_loc3_);
                     if(!_loc9_)
                     {
                        break loop5;
                     }
                     if(§§pop() < §§pop())
                     {
                        §§push(this);
                        §§push(this.m_cabinY);
                        if(!(_loc8_ && Boolean(_loc2_)))
                        {
                           §§push(this.m_cabinSpeed);
                           if(_loc9_)
                           {
                              §§push(§§pop() * param1);
                           }
                           §§push(§§pop() + §§pop());
                        }
                        §§pop().m_cabinY = §§pop();
                        if(!_loc9_)
                        {
                           break loop6;
                        }
                        §§push(this.m_cabinY);
                        if(_loc9_ || Boolean(this))
                        {
                           §§push(_loc3_);
                           if(!_loc9_)
                           {
                              break loop5;
                           }
                           §§push(§§pop() >= §§pop());
                           if(_loc9_ || Boolean(this))
                           {
                              _loc6_ = §§pop();
                           }
                           else
                           {
                              §§goto(addr021a);
                           }
                           §§goto(addr0222);
                        }
                     }
                     else
                     {
                        §§push(this);
                        §§push(this.m_cabinY);
                        if(_loc9_)
                        {
                           §§push(this.m_cabinSpeed);
                           if(_loc9_ || Boolean(_loc2_))
                           {
                              §§push(§§pop() * param1);
                           }
                           §§push(§§pop() - §§pop());
                        }
                        §§pop().m_cabinY = §§pop();
                        if(!(_loc9_ || Boolean(param1)))
                        {
                           break;
                        }
                        §§push(this.m_cabinY);
                     }
                  }
                  §§push(_loc3_);
                  break loop5;
               }
               §§goto(addr023b);
            }
            loop9:
            while(true)
            {
               §§push(this.m_state);
               if(_loc9_)
               {
                  if(§§pop() == STATE_MOVE)
                  {
                     break;
                  }
                  §§push(0);
               }
               _loc7_ = §§pop();
               do
               {
                  if(_loc7_ >= this.m_queue.length)
                  {
                     if(_loc9_)
                     {
                        this.m_cabinSpeed = 0;
                        if(!_loc8_)
                        {
                           break;
                        }
                        break loop9;
                     }
                     break;
                  }
                  this.m_queue[_loc7_].ElevatorStopped();
                  if(!(_loc9_ || Boolean(_loc2_)))
                  {
                     break loop9;
                  }
                  _loc7_++;
               }
               while(!_loc8_);
               this.m_cabinY = _loc3_;
               break;
            }
            §§goto(addr02af);
         }
         while(true)
         {
            §§push(§§pop() <= §§pop());
            if(!_loc8_)
            {
               addr021a:
               _loc6_ = §§pop();
               if(_loc8_)
               {
                  break;
               }
               §§push(_loc6_);
            }
            if(§§pop())
            {
               if(!(_loc8_ && Boolean(_loc3_)))
               {
                  this.m_floor = _loc2_;
               }
               break;
            }
            addr02af:
            return;
         }
         addr023b:
         this.PerformDecision();
         break loop6;
      }
      
      private function WillStopOnFloor(param1:int) : Boolean
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         §§push(this.ChooseNewDirection(param1));
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            §§push(int(§§pop()));
         }
         var _loc2_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               if(!_loc4_)
               {
                  §§push(this.HasToBoard(param1,_loc2_));
                  if(!(_loc3_ || Boolean(this)))
                  {
                     break loop0;
                  }
                  §§push(Boolean(§§pop()));
                  if(!_loc3_)
                  {
                     break loop0;
                  }
                  var _temp_3:* = §§pop();
                  §§push(_temp_3);
                  if(_temp_3)
                  {
                     break;
                  }
                  if(!(_loc3_ || _loc3_))
                  {
                     break loop0;
                  }
                  §§pop();
               }
               §§push(this.HasToUnboard(param1));
               if(!_loc4_)
               {
                  break loop0;
               }
               break;
            }
            return §§pop();
         }
         §§push(Boolean(§§pop()));
         break loop1;
      }
      
      private function PerformDecision() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         loop0:
         while(true)
         {
            if(_loc1_)
            {
               this.m_direction = this.ChooseNewDirection(this.m_floor);
               loop1:
               while(true)
               {
                  loop2:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(this.HasToUnboard(this.m_floor));
                        if(!_loc2_)
                        {
                           if(§§pop())
                           {
                              if(_loc1_ || _loc1_)
                              {
                                 this.m_state = STATE_UNBOARD;
                                 addr0048:
                                 break loop0;
                              }
                              break;
                           }
                           §§push(this.m_direction);
                           if(_loc2_)
                           {
                              break loop2;
                           }
                           §§push(DIR_NONE);
                           if(_loc2_ && Boolean(_loc2_))
                           {
                              break loop1;
                           }
                           if(§§pop() == §§pop())
                           {
                              this.m_state = STATE_IDLE;
                              break loop0;
                           }
                           §§push(this.HasToBoard(this.m_floor,this.m_direction));
                        }
                        if(!§§pop())
                        {
                           §§push(this.m_state);
                           break loop2;
                        }
                        if(_loc1_ || _loc1_)
                        {
                           this.m_state = STATE_BOARD;
                           break;
                        }
                        §§goto(addr00d0);
                     }
                     break loop0;
                  }
                  §§push(STATE_UNBOARD);
                  break;
               }
               if(§§pop() == §§pop())
               {
                  if(!(_loc2_ && _loc1_))
                  {
                     this.m_state = STATE_UNBOARDIDLE;
                     addr00d0:
                  }
                  break;
               }
               this.m_state = STATE_MOVE;
               break;
            }
            §§goto(addr0048);
         }
      }
      
      public function GetCabinY() : Number
      {
         return this.m_cabinY;
      }
      
      public function AddRequest(param1:IElevatorUser) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!(_loc3_ && _loc2_))
         {
            this.m_queue.push(param1);
         }
      }
      
      public function UserBoarded(param1:IElevatorUser) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(_loc4_ || _loc3_)
         {
            this.m_users.push(param1);
         }
         var _loc2_:int = this.m_boardingUsers.indexOf(param1);
         if(!_loc3_)
         {
            this.m_boardingUsers.splice(_loc2_,1);
         }
      }
      
      public function UserUnboarded(param1:IElevatorUser) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:int = this.m_unboardingUsers.indexOf(param1);
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            this.m_unboardingUsers.splice(_loc2_,1);
         }
      }
      
      public function GetQueueLength() : int
      {
         return this.m_queue.length;
      }
   }
}

