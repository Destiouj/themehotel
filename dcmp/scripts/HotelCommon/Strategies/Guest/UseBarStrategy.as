package HotelCommon.Strategies.Guest
{
   import FGKit.Properties.NumberProperty;
   import FGKit.Utils;
   import FGKit.World.Entity;
   import HotelCommon.BarBehaviour;
   import HotelCommon.Config;
   import HotelCommon.GuestBehaviour;
   import HotelCommon.ITableBasedServiceUser;
   import HotelCommon.ReputationManager;
   import HotelCommon.Strategies.StrategyResult;
   import flash.geom.Point;
   
   public class UseBarStrategy extends DoUseServiceStrategyBase implements ITableBasedServiceUser
   {
      
      private var m_bar:BarBehaviour;
      
      private var m_targetDancePos:Number = NaN;
      
      private var m_waitTimer:Number = 0;
      
      public function UseBarStrategy(param1:Entity)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc2_ && _loc2_))
            {
               super(param1);
               if(_loc2_)
               {
                  break;
               }
            }
            this.m_bar = param1.GetBehaviourByClass(BarBehaviour) as BarBehaviour;
            break;
         }
      }
      
      override public function Init() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         super.Init();
         while(true)
         {
            if(!_loc1_)
            {
               AddState("wait",this.OnWaitEntered,this.OnWait);
               AddState("gototable",this.OnGotoTableEntered,this.OnGotoTable);
               AddState("use",this.OnUseEntered,this.OnUse);
               if(_loc1_ && Boolean(this))
               {
                  break;
               }
            }
            SetState("wait");
            if(_loc2_ || Boolean(this))
            {
               this.m_bar.AddRequest(this);
               ApplyQueuePenalty(ReputationManager.WAIT_BAR,this.m_bar.GetQueueLength());
            }
            break;
         }
      }
      
      protected function OnWaitEntered() : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         var _loc1_:Point = this.m_bar.GetPointPropertyValue("queueRange");
         if(_loc3_ || Boolean(this))
         {
            StartWalking(Utils.Random(_loc1_.x,_loc1_.y));
         }
      }
      
      protected function OnWait(param1:Number) : int
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc3_ || Boolean(this))
               {
                  §§push(IsWalking());
                  if(_loc3_ || Boolean(this))
                  {
                     var _temp_5:* = §§pop();
                     §§push(_temp_5);
                     if(_temp_5)
                     {
                        if(_loc3_ || Boolean(param1))
                        {
                           §§pop();
                           if(!(_loc3_ || _loc2_))
                           {
                              break loop0;
                           }
                           §§push(ContinueWalking(param1));
                        }
                     }
                  }
                  if(!§§pop())
                  {
                     break loop0;
                  }
                  if(!(_loc3_ || _loc2_))
                  {
                     break;
                  }
                  m_person.SetAnimation("PersonStay");
                  if(!(_loc3_ || _loc2_))
                  {
                     break loop0;
                  }
               }
               m_person.LookRight();
               if(_loc3_ || Boolean(param1))
               {
                  break loop0;
               }
               break;
            }
            return StrategyResult.ACTIVE;
         }
         §§push(this);
         §§push(this.m_waitTimer);
         if(!(_loc2_ && _loc3_))
         {
            §§push(§§pop() + param1);
         }
         §§pop().m_waitTimer = §§pop();
         break loop1;
      }
      
      protected function OnGotoTableEntered() : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         var _loc1_:Point = this.m_bar.GetPointPropertyValue("stageRange");
         if(_loc2_ || _loc2_)
         {
            StartWalking(Utils.Random(_loc1_.x,_loc1_.y));
         }
      }
      
      protected function OnGotoTable(param1:Number) : int
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(_loc2_ || Boolean(this))
            {
               if(!ContinueWalking(param1))
               {
                  break;
               }
               if(_loc3_ && Boolean(this))
               {
                  break;
               }
            }
            SetState("use");
            break;
         }
         return StrategyResult.ACTIVE;
      }
      
      protected function OnUseEntered() : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         §§push(Config.GetServicePrice("DiscoBar"));
         if(_loc2_ || _loc2_)
         {
            §§push(int(§§pop()));
         }
         var _loc1_:* = §§pop();
         while(true)
         {
            if(!(_loc3_ && _loc2_))
            {
               if(_loc1_ <= 0)
               {
                  break;
               }
               if(!_loc2_)
               {
                  break;
               }
            }
            (m_person as GuestBehaviour).Pay(this.m_bar.GetEntity(),_loc1_);
            break;
         }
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
            §§push(§§pop() * this.m_bar.GetServiceSpeed());
         }
         §§push(§§pop().AdvanceNumber(§§pop(),§§pop(),§§pop()));
         if(!(_loc5_ && Boolean(_loc3_)))
         {
            §§push(Number(§§pop()));
         }
         var _loc3_:* = §§pop();
         if(_loc4_ || Boolean(this))
         {
            _loc2_.SetValue(_loc3_);
         }
         return _loc3_ >= 95;
      }
      
      protected function OnUse(param1:Number) : int
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         var _loc4_:Point = null;
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc5_)
               {
                  if(!this.IncreaseFun(param1))
                  {
                     break;
                  }
                  if(_loc6_)
                  {
                     break loop0;
                  }
               }
               §§push(this.m_bar);
               if(_loc5_ || Boolean(_loc2_))
               {
                  §§pop().FinishedUse(this);
                  if(_loc5_)
                  {
                     break loop0;
                  }
                  break;
               }
               §§goto(addr0069);
            }
            if(isNaN(this.m_targetDancePos))
            {
               addr0069:
               _loc4_ = §§pop().GetPointPropertyValue("stageRange");
               if(!_loc6_)
               {
                  this.m_targetDancePos = this.m_bar.GetEntity().GetX() + Utils.Random(_loc4_.x,_loc4_.y);
                  loop2:
                  while(true)
                  {
                     while(true)
                     {
                        if(_loc5_ || Boolean(_loc3_))
                        {
                           if(Math.random() >= 0.5)
                           {
                              m_person.LookLeft();
                              if(!_loc6_)
                              {
                                 break;
                              }
                              §§goto(addr0105);
                           }
                           if(_loc6_ && Boolean(this))
                           {
                              break loop2;
                           }
                        }
                        m_person.LookRight();
                        if(_loc5_)
                        {
                           break loop2;
                        }
                        break;
                     }
                     m_person.SetAnimation(Math.random() < 0.5 ? "PersonDance1" : "PersonDance2");
                  }
                  break loop3;
               }
               addr0105:
               var _loc2_:Number = m_person.GetEntity().GetX();
               §§push(Utils);
               §§push(_loc2_);
               §§push(this.m_targetDancePos);
               §§push(param1);
               if(!_loc6_)
               {
                  §§push(§§pop() * 15);
               }
               §§push(§§pop().AdvanceNumber(§§pop(),§§pop(),§§pop()));
               if(!_loc6_)
               {
                  §§push(Number(§§pop()));
               }
               var _loc3_:* = §§pop();
               while(true)
               {
                  if(_loc5_)
                  {
                     m_person.GetEntity().SetX(_loc3_);
                     if(!(_loc5_ || Boolean(param1)))
                     {
                        break;
                     }
                     if(_loc3_ != this.m_targetDancePos)
                     {
                        break;
                     }
                     if(!(_loc5_ || Boolean(_loc2_)))
                     {
                        break;
                     }
                  }
                  this.m_targetDancePos = Number.NaN;
                  break;
               }
               return StrategyResult.ACTIVE;
               §§push(this.m_bar);
            }
            §§goto(addr0105);
         }
         return StrategyResult.FINISHED;
      }
      
      public function StartUsing(param1:Number, param2:Boolean) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(!_loc3_)
         {
            SetState("gototable");
         }
      }
   }
}

