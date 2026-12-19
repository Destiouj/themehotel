package HotelCommon.Strategies.Guest
{
   import FGKit.Properties.NumberProperty;
   import FGKit.Utils;
   import FGKit.World.Behaviour;
   import FGKit.World.Entity;
   import HotelCommon.Config;
   import HotelCommon.GuestBehaviour;
   import HotelCommon.ITableBasedService;
   import HotelCommon.ITableBasedServiceUser;
   import HotelCommon.Strategies.StrategyResult;
   import HotelCommon.TableBasedServiceBehaviour;
   import flash.errors.IllegalOperationError;
   import flash.geom.Point;
   
   public class DoUseTableBasedServiceStrategy extends DoUseServiceStrategyBase implements ITableBasedServiceUser
   {
      
      private var m_service:Behaviour;
      
      protected var m_tablePosition:Number;
      
      protected var m_tableInverted:Boolean;
      
      private var m_reputationCriterion:int;
      
      private var m_property:NumberProperty;
      
      protected var m_useAnimation:String;
      
      private var m_waitTimer:Number = 0;
      
      public function DoUseTableBasedServiceStrategy(param1:Entity, param2:NumberProperty, param3:String, param4:int)
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc6_ || Boolean(this))
               {
                  super(param1);
                  if(!_loc6_)
                  {
                     break;
                  }
                  this.m_service = param1.GetBehaviourByClass(TableBasedServiceBehaviour);
                  if(_loc5_)
                  {
                     break loop0;
                  }
                  this.m_property = param2;
                  if(!_loc6_)
                  {
                     break loop0;
                  }
               }
               this.m_useAnimation = param3;
               if(_loc6_ || Boolean(this))
               {
                  break loop0;
               }
               break;
            }
            return;
         }
         this.m_reputationCriterion = param4;
         break loop1;
      }
      
      override public function Init() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         super.Init();
         AddState("wait",this.OnWaitEntered,this.OnWait);
         AddState("use",this.OnUseEntered,this.OnUse);
         if(!(_loc2_ && Boolean(this)))
         {
            AddState("gototable",this.OnGotoTableEntered,this.OnGotoTable);
            SetState("wait");
            (this.m_service as ITableBasedService).AddRequest(this);
         }
         ApplyQueuePenalty(this.m_reputationCriterion,(this.m_service as ITableBasedService).GetQueueLength());
      }
      
      protected function OnWaitEntered() : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         var _loc1_:Point = this.m_service.GetPointPropertyValue("queueRange");
         if(!(_loc3_ && _loc2_))
         {
            StartWalking(Utils.Random(_loc1_.x,_loc1_.y));
         }
      }
      
      protected function OnWait(param1:Number) : int
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            §§push(IsWalking());
            if(!(_loc3_ && Boolean(_loc3_)))
            {
               var _temp_2:* = §§pop();
               §§push(_temp_2);
               if(_temp_2)
               {
                  if(_loc2_ || _loc2_)
                  {
                     §§pop();
                     if(_loc3_)
                     {
                        break;
                     }
                     §§push(ContinueWalking(param1));
                  }
               }
            }
            while(true)
            {
               if(§§pop())
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     m_person.SetAnimation("PersonStay");
                  }
                  m_person.LookRight();
                  if(!(_loc2_ || Boolean(param1)))
                  {
                     break;
                  }
               }
               §§push(this);
               §§push(this.m_waitTimer);
               if(!_loc3_)
               {
                  §§push(§§pop() + param1);
               }
               §§pop().m_waitTimer = §§pop();
               break;
            }
            if(this.m_waitTimer > 30)
            {
               break;
            }
            addr00c4:
            return StrategyResult.ACTIVE;
         }
         (this.m_service as ITableBasedService).CancelRequest(this);
         §§push(StrategyResult.FAILED);
         if(_loc2_)
         {
            return §§pop();
         }
         §§goto(addr00c4);
      }
      
      protected function OnGotoTableEntered() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            StartWalking(this.m_tablePosition);
         }
      }
      
      protected function OnGotoTable(param1:Number) : int
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_ || _loc2_)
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
            SetState("use");
            break;
         }
         return StrategyResult.ACTIVE;
      }
      
      protected function OnUseEntered() : void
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
                  m_person.SetAnimation(this.m_useAnimation);
                  if(!(_loc3_ || Boolean(_loc1_)))
                  {
                     break;
                  }
                  if(!this.m_tableInverted)
                  {
                     m_person.LookRight();
                     break loop0;
                  }
                  if(_loc2_ && _loc3_)
                  {
                     break loop0;
                  }
               }
               m_person.LookLeft();
               if(_loc3_)
               {
                  break;
               }
               break loop0;
            }
            break;
         }
         §§push(Config.GetServicePrice(this.m_service.GetEntity().GetTemplate().GetFriendlyName()));
         if(!_loc2_)
         {
            §§push(int(§§pop()));
         }
         var _loc1_:* = §§pop();
         while(true)
         {
            if(!_loc2_)
            {
               if(_loc1_ <= 0)
               {
                  break;
               }
               if(_loc2_ && _loc2_)
               {
                  break;
               }
            }
            (m_person as GuestBehaviour).Pay(this.m_service.GetEntity(),_loc1_);
            break;
         }
      }
      
      protected function OnUse(param1:Number) : int
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         §§push(Utils);
         §§push(this.m_property.GetValue());
         §§push(95);
         §§push(param1);
         if(_loc4_)
         {
            §§push(§§pop() * (this.m_service as ITableBasedService).GetServiceSpeed());
         }
         §§push(§§pop().AdvanceNumber(§§pop(),§§pop(),§§pop()));
         if(_loc4_)
         {
            §§push(Number(§§pop()));
         }
         var _loc2_:* = §§pop();
         while(true)
         {
            if(_loc4_)
            {
               this.m_property.SetValue(_loc2_);
               if(_loc3_ && Boolean(_loc2_))
               {
                  break;
               }
               if(_loc2_ < 95)
               {
                  break;
               }
               if(!_loc4_)
               {
                  break;
               }
            }
            (this.m_service as ITableBasedService).FinishedUse(this);
            if(_loc4_)
            {
               this.OnComplete();
               if(_loc3_)
               {
                  break;
               }
            }
            §§push(StrategyResult.FINISHED);
            if(_loc4_)
            {
               return §§pop();
            }
            addr00ae:
            return §§pop();
         }
         §§goto(addr00ae);
      }
      
      protected function OnComplete() : void
      {
      }
      
      public function StartUsing(param1:Number, param2:Boolean) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         while(true)
         {
            if(_loc3_)
            {
               if(GetState() != "wait")
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     throw new IllegalOperationError();
                  }
                  break;
               }
               this.m_tablePosition = param1;
               if(_loc4_ && param2)
               {
                  break;
               }
            }
            this.m_tableInverted = param2;
            if(!_loc4_)
            {
               SetState("gototable");
            }
            break;
         }
      }
   }
}

