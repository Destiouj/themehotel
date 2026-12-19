package HotelCommon.Strategies
{
   import FGKit.Utils;
   import FGKit.World.Entity;
   import HotelCommon.Config;
   import HotelCommon.ElevatorBehaviour;
   import HotelCommon.GuestBehaviour;
   import HotelCommon.IElevatorUser;
   import flash.errors.IllegalOperationError;
   import flash.geom.Point;
   
   public class UseElevatorStrategy extends PersonStrategy implements IElevatorUser
   {
      
      private static const STATE_STAY_IN_QUEUE:int = 0;
      
      private static const STATE_BOARD:int = 1;
      
      private static const STATE_RUN:int = 2;
      
      private static const STATE_UNBOARD:int = 3;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      while(true)
      {
         if(!(_loc2_ && _loc1_))
         {
            STATE_STAY_IN_QUEUE = 0;
            if(_loc2_)
            {
               break;
            }
            STATE_BOARD = 1;
            if(_loc2_ && _loc1_)
            {
               break;
            }
         }
         STATE_RUN = 2;
         if(!_loc2_)
         {
            STATE_UNBOARD = 3;
         }
         break;
      }
      
      private var m_boardStrategy:PersonStrategy = null;
      
      private var m_elevator:Entity;
      
      private var m_elevatorBehaviour:ElevatorBehaviour;
      
      private var m_targetFloor:int;
      
      private var m_state:int = 0;
      
      private var m_waitTimer:Number = 0;
      
      private var m_stopsCount:int = 0;
      
      public function UseElevatorStrategy(param1:Entity, param2:int)
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(!_loc3_)
         {
            super();
            if(!_loc3_)
            {
               this.m_elevator = param1;
               while(true)
               {
                  if(!_loc3_)
                  {
                     this.m_targetFloor = param2;
                     if(!(_loc4_ || Boolean(param1)))
                     {
                        break;
                     }
                  }
                  this.m_elevatorBehaviour = this.m_elevator.GetBehaviourByClass(ElevatorBehaviour) as ElevatorBehaviour;
                  break;
               }
            }
         }
      }
      
      override public function Init() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(_loc1_ || Boolean(this))
            {
               m_person.SetAnimation("PersonStay");
               if(_loc2_)
               {
                  break;
               }
            }
            m_person.LookRight();
            if(_loc1_)
            {
               this.m_elevatorBehaviour.AddRequest(this);
            }
            break;
         }
      }
      
      override public function Update(param1:Number) : int
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         loop1:
         while(true)
         {
            while(true)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  if(this.m_elevatorBehaviour.GetEntity().GetWorld() == m_person.GetEntity().GetWorld())
                  {
                     break;
                  }
                  if(_loc4_)
                  {
                     break loop1;
                  }
               }
               m_person.AdjustToFloor();
               if(!(_loc4_ && _loc3_))
               {
                  break loop1;
               }
               break;
            }
            loop3:
            while(true)
            {
               §§push(this.m_state);
               if(_loc3_ || Boolean(this))
               {
                  while(true)
                  {
                     var _loc2_:* = §§pop();
                     loop5:
                     while(true)
                     {
                        loop6:
                        while(true)
                        {
                           if(_loc3_ || _loc3_)
                           {
                              loop7:
                              while(true)
                              {
                                 while(true)
                                 {
                                    §§push(STATE_STAY_IN_QUEUE);
                                    §§push(_loc2_);
                                    if(!_loc4_)
                                    {
                                       if(§§pop() === §§pop())
                                       {
                                          if(!(_loc4_ && Boolean(param1)))
                                          {
                                             addr01d4:
                                             §§push(0);
                                             if(!(_loc4_ && Boolean(this)))
                                             {
                                                break loop5;
                                             }
                                             break loop6;
                                          }
                                          break;
                                       }
                                       §§push(STATE_BOARD);
                                       §§push(_loc2_);
                                       if(!_loc3_)
                                       {
                                          break loop7;
                                       }
                                    }
                                    if(§§pop() !== §§pop())
                                    {
                                       §§push(STATE_RUN);
                                       break loop6;
                                    }
                                    if(_loc3_)
                                    {
                                       break;
                                    }
                                    §§goto(addr0230);
                                 }
                                 §§push(1);
                                 break loop5;
                              }
                              while(true)
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc4_ && _loc3_)
                                    {
                                       break;
                                    }
                                    §§push(2);
                                    if(!_loc4_)
                                    {
                                       break loop5;
                                    }
                                 }
                                 else
                                 {
                                    §§push(STATE_UNBOARD);
                                 }
                                 addr022c:
                                 if(§§pop() === _loc2_)
                                 {
                                    break;
                                 }
                                 §§push(4);
                                 break loop5;
                              }
                              addr0230:
                              §§push(3);
                              if(_loc4_ && _loc3_)
                              {
                              }
                              break loop5;
                           }
                           §§goto(addr01d4);
                        }
                        while(true)
                        {
                           §§push(_loc2_);
                           if(!_loc4_)
                           {
                              break loop7;
                           }
                           §§goto(addr022c);
                        }
                        §§goto(addr0230);
                     }
                     if(_loc4_ && Boolean(param1))
                     {
                        break loop3;
                     }
                  }
                  break loop1;
                  addr01aa:
               }
               switch(§§pop())
               {
                  case 0:
                     §§push(this);
                     §§push(this.m_waitTimer);
                     if(!_loc4_)
                     {
                        §§push(§§pop() + param1);
                     }
                     §§pop().m_waitTimer = §§pop();
                     break;
                  case 1:
                     §§push(this.m_boardStrategy.Update(param1));
                     if(!(_loc4_ && Boolean(_loc2_)))
                     {
                        if(§§pop() == StrategyResult.FINISHED)
                        {
                           if(!_loc3_)
                           {
                              §§goto(addr011b);
                           }
                           this.m_boardStrategy = null;
                           this.m_elevatorBehaviour.UserBoarded(this);
                           m_person.SetAnimation("PersonStay");
                           this.m_state = STATE_RUN;
                           if(_loc4_)
                           {
                              addr014c:
                              if(this.m_targetFloor != GetPerson().GetMyFloor())
                              {
                                 §§goto(addr015f);
                              }
                              if(m_person is GuestBehaviour)
                              {
                                 addr016f:
                                 m_person.SetIntPropertyValue("liftsUsed",m_person.GetIntPropertyValue("liftsUsed") + 1);
                                 if(_loc4_)
                                 {
                                    break;
                                 }
                              }
                              addr0189:
                              §§push(StrategyResult.FINISHED);
                              if(_loc3_)
                              {
                                 return §§pop();
                              }
                              break loop3;
                           }
                        }
                        break;
                     }
                     §§goto(addr01aa);
                     break;
                  case 2:
                     GetPerson().GetEntity().SetY(this.m_elevatorBehaviour.GetCabinY() - Config.personFloorShift);
                     break;
                  case 3:
                     GetPerson().GetEntity().SetY(this.m_elevatorBehaviour.GetCabinY() - Config.personFloorShift);
                     if(this.m_targetFloor != GetPerson().GetMyFloor())
                     {
                        if(_loc3_ || Boolean(this))
                        {
                           addr011b:
                           throw new IllegalOperationError();
                        }
                     }
                     else
                     {
                        GetPerson().AdjustToFloor();
                        while(true)
                        {
                           if(_loc3_ || Boolean(param1))
                           {
                              §§goto(addr014c);
                           }
                           §§goto(addr016f);
                        }
                        §§goto(addr0189);
                     }
                     addr015f:
                     throw new IllegalOperationError();
               }
               return StrategyResult.ACTIVE;
            }
            return §§pop();
         }
         return StrategyResult.FAILED;
      }
      
      public function StartUnboarding() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!_loc2_)
         {
            if(this.m_state != STATE_RUN)
            {
               if(!(_loc2_ && _loc1_))
               {
                  throw new IllegalOperationError();
               }
               addr0060:
               this.m_elevatorBehaviour.UserUnboarded(this);
            }
            else
            {
               this.m_state = STATE_UNBOARD;
               if(!(_loc2_ && _loc1_))
               {
                  §§goto(addr0060);
               }
            }
         }
      }
      
      public function StartBoarding() : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(this))
         {
            if(this.m_state != STATE_STAY_IN_QUEUE)
            {
               if(!_loc3_)
               {
                  §§goto(addr0030);
               }
            }
            var _loc1_:Point = this.m_elevatorBehaviour.GetPointPropertyValue("cabinGuestRange");
            if(_loc2_)
            {
               §§push(this);
               §§push(§§findproperty(WalkToPositionStrategy));
               §§push(this.m_elevator.GetX());
               if(!(_loc3_ && Boolean(this)))
               {
                  §§push(§§pop() + Utils.Random(_loc1_.x,_loc1_.y));
               }
               §§pop().m_boardStrategy = new §§pop().WalkToPositionStrategy(§§pop());
               if(_loc2_)
               {
                  m_person.InitStrategy(this.m_boardStrategy);
                  if(!(_loc3_ && Boolean(this)))
                  {
                     this.m_state = STATE_BOARD;
                  }
               }
            }
            return;
         }
         addr0030:
         throw new IllegalOperationError();
      }
      
      public function ElevatorStopped() : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(!_loc3_)
         {
            var _temp_2:* = this;
            var _loc1_:UseElevatorStrategy = this;
            §§push(_loc1_.m_stopsCount);
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               §§push(§§pop() + 1);
            }
            var _loc2_:* = §§pop();
            if(!_loc3_)
            {
               _loc1_.m_stopsCount = _loc2_;
            }
         }
      }
      
      public function GetWaitTimer() : Number
      {
         return this.m_waitTimer;
      }
      
      public function GetStopsCount() : int
      {
         return this.m_stopsCount;
      }
      
      public function GetFloor() : int
      {
         return m_person.GetMyFloor();
      }
      
      public function GetTargetFloor() : int
      {
         return this.m_targetFloor;
      }
      
      override public function GetCurrentSubStrategy() : PersonStrategy
      {
         return this.m_boardStrategy;
      }
   }
}

