package HotelCommon.Strategies.Guest
{
   import FGKit.Properties.NumberProperty;
   import FGKit.Utils;
   import FGKit.World.Entity;
   import HotelCommon.BowlingBehaviour;
   import HotelCommon.Config;
   import HotelCommon.GuestBehaviour;
   import HotelCommon.IBowlingUser;
   import HotelCommon.PersonGraphic;
   import HotelCommon.ReputationManager;
   import HotelCommon.Strategies.StrategyResult;
   import flash.errors.IllegalOperationError;
   import flash.geom.Point;
   
   public class UseBowlingStrategy extends DoUseServiceStrategyBase implements IBowlingUser
   {
      
      private var m_bowling:BowlingBehaviour;
      
      private var m_waitTimer:Number = 0;
      
      private var m_idleTimer:Number = 0;
      
      private var m_baseY:Number;
      
      public function UseBowlingStrategy(param1:Entity)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!_loc2_)
         {
            super(param1);
            if(_loc3_ || _loc3_)
            {
               this.m_bowling = param1.GetBehaviourByClass(BowlingBehaviour) as BowlingBehaviour;
            }
         }
      }
      
      override public function Init() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         loop0:
         while(true)
         {
            if(_loc1_)
            {
               super.Init();
               if(!_loc1_)
               {
                  break;
               }
               AddState("wait",this.OnWaitEntered,this.OnWait);
            }
            AddState("gotostage",this.OnGoToStageEntered,this.OnGoToStage);
            if(_loc1_)
            {
               AddState("idle",this.OnIdleEntered,this.OnIdle);
               while(true)
               {
                  if(!(_loc2_ && _loc1_))
                  {
                     AddState("play",this.OnPlayEntered,this.OnPlay);
                     if(!(_loc1_ || Boolean(_loc2_)))
                     {
                        break loop0;
                     }
                     AddState("gotobowl",this.OnGotoBowlEntered,this.OnGotoBowl);
                     if(!(_loc1_ || Boolean(this)))
                     {
                        break;
                     }
                  }
                  AddState("bowl",this.OnBowlEntered,this.OnBowl);
                  SetState("wait");
                  if(_loc1_)
                  {
                     this.m_baseY = m_person.GetEntity().GetY();
                     break loop0;
                  }
                  break;
               }
               §§goto(addr0104);
            }
            break;
         }
         this.m_bowling.AddRequest(this);
         ApplyQueuePenalty(ReputationManager.WAIT_BOWLING,this.m_bowling.GetQueueLength());
         addr0104:
      }
      
      protected function OnWaitEntered() : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         var _loc1_:Point = this.m_bowling.GetPointPropertyValue("queueRange");
         if(!(_loc2_ && Boolean(this)))
         {
            StartWalking(Utils.Random(_loc1_.x,_loc1_.y));
         }
      }
      
      private function OnWait(param1:Number) : int
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         loop0:
         while(true)
         {
            if(_loc2_ || Boolean(this))
            {
               loop1:
               while(true)
               {
                  §§push(IsWalking());
                  if(_loc2_)
                  {
                     var _temp_2:* = §§pop();
                     §§push(_temp_2);
                     if(!_temp_2)
                     {
                        break;
                     }
                     if(_loc3_)
                     {
                        break;
                     }
                  }
                  §§pop();
                  while(true)
                  {
                     addr007b:
                     if(_loc2_ || Boolean(_loc3_))
                     {
                        §§push(ContinueWalking(param1));
                        break loop1;
                     }
                     m_person.LookRight();
                     if(_loc2_)
                     {
                        break;
                     }
                     break loop0;
                  }
               }
               if(§§pop())
               {
                  if(!_loc2_)
                  {
                     break;
                  }
                  m_person.SetAnimation("PersonStay");
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     §§goto(addr007b);
                  }
               }
            }
            §§push(this);
            §§push(this.m_waitTimer);
            if(_loc2_ || Boolean(param1))
            {
               §§push(§§pop() + param1);
            }
            §§pop().m_waitTimer = §§pop();
            break;
         }
         return StrategyResult.ACTIVE;
      }
      
      private function OnGoToStageEntered() : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         var _loc1_:Point = this.m_bowling.GetPointPropertyValue("stageRange");
         if(!_loc3_)
         {
            StartWalking(Utils.Random(_loc1_.x,_loc1_.y));
         }
      }
      
      private function OnGoToStage(param1:Number) : int
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:* = 0;
         while(true)
         {
            if(ContinueWalking(param1))
            {
               §§push(Config.GetServicePrice("Bowling"));
               if(_loc3_ && Boolean(param1))
               {
                  break;
               }
               §§push(int(§§pop()));
               if(_loc3_)
               {
                  break;
               }
               _loc2_ = §§pop();
               §§push(_loc2_);
               if(!(_loc4_ || Boolean(_loc2_)))
               {
                  break;
               }
               while(true)
               {
                  if(§§pop() > 0)
                  {
                     (m_person as GuestBehaviour).Pay(this.m_bowling.GetEntity(),_loc2_);
                     if(!(_loc4_ || Boolean(param1)))
                     {
                        break;
                     }
                  }
                  this.m_idleTimer = Utils.Random(3,5);
                  break;
               }
               SetState("idle");
            }
            return StrategyResult.ACTIVE;
         }
         return §§pop();
      }
      
      private function OnPlayEntered() : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         var _loc1_:Point = this.m_bowling.GetPointPropertyValue("stageRange");
         if(!(_loc3_ && Boolean(_loc3_)))
         {
            StartWalking(Utils.Random(_loc1_.x,_loc1_.y));
         }
      }
      
      private function OnPlay(param1:Number) : int
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(this.IncreaseFun(param1))
            {
               if(!(_loc2_ && _loc2_))
               {
                  this.m_bowling.FinishedUsing(this);
                  if(_loc3_ || _loc3_)
                  {
                     §§push(StrategyResult.FINISHED);
                     if(_loc3_)
                     {
                        return §§pop();
                     }
                     addr00a3:
                     return §§pop();
                  }
                  break;
               }
            }
            if(ContinueWalking(param1))
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  this.m_idleTimer = Utils.Random(3,5);
                  if(_loc2_)
                  {
                     break;
                  }
               }
               SetState("idle");
            }
            break;
         }
         §§goto(addr00a3);
      }
      
      private function OnIdleEntered() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!(_loc1_ && _loc1_))
         {
            m_person.SetAnimation("PersonStay");
         }
      }
      
      private function OnIdle(param1:Number) : int
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(this.IncreaseFun(param1))
            {
               if(!(_loc2_ && _loc3_))
               {
                  this.m_bowling.FinishedUsing(this);
                  §§push(StrategyResult.FINISHED);
                  if(!(_loc2_ && _loc2_))
                  {
                     return §§pop();
                  }
                  break;
               }
               addr0078:
               SetState("play");
            }
            else
            {
               §§push(this);
               §§push(this.m_idleTimer);
               if(_loc3_)
               {
                  §§push(§§pop() - param1);
               }
               §§pop().m_idleTimer = §§pop();
               if(this.m_idleTimer < 0)
               {
                  §§goto(addr0078);
               }
            }
            return StrategyResult.ACTIVE;
         }
         return §§pop();
      }
      
      private function OnGotoBowlEntered() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!(_loc2_ && _loc1_))
         {
            StartWalking(this.m_bowling.GetNumberPropertyValue("startBowlPosition"));
         }
      }
      
      private function OnGotoBowl(param1:Number) : int
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(!_loc2_)
            {
               this.IncreaseFun(param1);
               if(!(_loc2_ && _loc2_))
               {
                  if(!ContinueWalking(param1))
                  {
                     break;
                  }
                  if(_loc2_)
                  {
                     break;
                  }
               }
            }
            SetState("bowl");
            break;
         }
         return StrategyResult.ACTIVE;
      }
      
      private function OnBowlEntered() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(!(_loc2_ && Boolean(_loc2_)))
            {
               m_person.LookRight();
               if(_loc2_ && _loc1_)
               {
                  break;
               }
            }
            m_person.SetAnimation("PersonBowl",false);
            break;
         }
      }
      
      private function OnBowl(param1:Number) : int
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            this.IncreaseFun(param1);
         }
         var _loc2_:PersonGraphic = m_person.GetEntity().GetGraphic() as PersonGraphic;
         while(true)
         {
            if(_loc4_ || _loc3_)
            {
               if(!_loc2_.IsLastFrame())
               {
                  break;
               }
               if(_loc3_)
               {
                  break;
               }
               this.m_bowling.FinishedBowling(this);
               if(_loc4_ || Boolean(this))
               {
                  m_person.GetEntity().SetX(this.m_bowling.GetEntity().GetX() + this.m_bowling.GetNumberPropertyValue("endBowlPosition"));
                  if(!(_loc3_ && Boolean(this)))
                  {
                     this.m_idleTimer = Utils.Random(1,2);
                     if(!(_loc4_ || Boolean(_loc2_)))
                     {
                        break;
                     }
                  }
               }
            }
            SetState("idle");
            break;
         }
         return StrategyResult.ACTIVE;
      }
      
      private function IncreaseFun(param1:Number) : Boolean
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         var _loc2_:NumberProperty = m_person.GetProperty("fun") as NumberProperty;
         §§push(Utils);
         §§push(_loc2_.GetValue());
         §§push(95);
         §§push(param1);
         if(!_loc5_)
         {
            §§push(§§pop() * this.m_bowling.GetServiceSpeed());
         }
         §§push(§§pop().AdvanceNumber(§§pop(),§§pop(),§§pop()));
         if(_loc4_)
         {
            §§push(Number(§§pop()));
         }
         var _loc3_:* = §§pop();
         if(!_loc5_)
         {
            _loc2_.SetValue(_loc3_);
         }
         return _loc3_ >= 95;
      }
      
      public function StartBowling() : void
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
                  if(_loc2_ || Boolean(this))
                  {
                     var _temp_3:* = GetState() != "play";
                     §§push(_temp_3);
                     §§push(_temp_3);
                     if(_loc2_ || _loc2_)
                     {
                        if(§§pop())
                        {
                           if(!(_loc1_ && _loc1_))
                           {
                              §§pop();
                              if(!_loc2_)
                              {
                                 break loop0;
                              }
                              §§push(GetState() == "idle");
                           }
                           §§push(!§§pop());
                           if(!(_loc2_ || _loc1_))
                           {
                              break;
                           }
                        }
                        var _temp_7:* = §§pop();
                        §§push(_temp_7);
                        §§push(_temp_7);
                     }
                     if(!§§pop())
                     {
                        break loop1;
                     }
                     §§pop();
                     if(!(_loc2_ || _loc1_))
                     {
                        break loop0;
                     }
                  }
                  §§push(GetState() == "gotostage");
                  if(!_loc1_)
                  {
                     break;
                  }
                  break loop1;
               }
               §§push(!§§pop());
               break;
            }
            if(§§pop())
            {
               if(_loc2_)
               {
                  throw new IllegalOperationError();
               }
               break;
            }
            SetState("gotobowl");
            break;
         }
      }
      
      public function StartUsing() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!_loc1_)
         {
            if(GetState() != "wait")
            {
               if(_loc2_ || Boolean(this))
               {
                  throw new IllegalOperationError();
               }
            }
            SetState("gotostage");
         }
      }
      
      override public function Update(param1:Number) : int
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         §§push(super.Update(param1));
         if(!(_loc3_ && Boolean(param1)))
         {
            §§push(int(§§pop()));
         }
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
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     §§push(_loc2_);
                     if(!(_loc4_ || Boolean(this)))
                     {
                        break loop1;
                     }
                     while(true)
                     {
                        §§push(§§pop() == StrategyResult.FINISHED);
                        if(_loc4_)
                        {
                           var _temp_5:* = §§pop();
                           §§push(_temp_5);
                           if(!_temp_5)
                           {
                              if(_loc4_ || Boolean(this))
                              {
                                 §§pop();
                                 if(!_loc4_)
                                 {
                                    break;
                                 }
                                 §§push(m_person.GetEntity().GetX() < this.m_bowling.GetEntity().GetX() + 207);
                              }
                           }
                        }
                        if(§§pop())
                        {
                           if(!(_loc3_ && Boolean(_loc2_)))
                           {
                              break;
                           }
                           break loop0;
                        }
                        m_person.GetEntity().SetY(this.m_baseY - 5);
                        break loop2;
                     }
                  }
                  m_person.GetEntity().SetY(this.m_baseY);
                  if(!(_loc3_ && _loc3_))
                  {
                     break loop0;
                  }
                  break;
               }
               §§goto(addr00d8);
            }
            return §§pop();
         }
         addr00d8:
         §§push(_loc2_);
         break loop1;
      }
   }
}

