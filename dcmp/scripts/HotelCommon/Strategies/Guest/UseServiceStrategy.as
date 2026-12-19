package HotelCommon.Strategies.Guest
{
   import FGKit.Properties.NumberProperty;
   import FGKit.Utils;
   import FGKit.World.Behaviour;
   import HotelCommon.ArcadeBehaviour;
   import HotelCommon.BarBehaviour;
   import HotelCommon.BeautySalonBehaviour;
   import HotelCommon.BowlingBehaviour;
   import HotelCommon.CafeBehaviour;
   import HotelCommon.CinemaBehaviour;
   import HotelCommon.GymBehaviour;
   import HotelCommon.InternetBehaviour;
   import HotelCommon.LaundryBehaviour;
   import HotelCommon.PoolBehaviour;
   import HotelCommon.ReputationManager;
   import HotelCommon.Strategies.NavigateToLocationStrategy;
   import HotelCommon.Strategies.PersonStrategy;
   import HotelCommon.Strategies.SequenceStrategy;
   import flash.errors.IllegalOperationError;
   
   public class UseServiceStrategy extends SequenceStrategy
   {
      
      private var m_service:Behaviour;
      
      public function UseServiceStrategy(param1:Behaviour)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
            if(_loc3_ || _loc2_)
            {
               this.m_service = param1;
            }
         }
      }
      
      override public function Init() : void
      {
         var _temp_1:* = true;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = _temp_1;
         var _loc3_:PersonStrategy = null;
         var _loc4_:int = 0;
         var _loc1_:int = m_person.GetWorldQuery().GetEntityFloor(this.m_service.GetEntity());
         var _loc2_:NavigateToLocationStrategy = new NavigateToLocationStrategy(_loc1_,this.m_service.GetEntity().GetX(),this.m_service.GetEntity().GetWorldBounds().right);
         if(_loc7_ || Boolean(this))
         {
            m_strategies.push(_loc2_);
         }
         switch(Utils.GetClass(this.m_service))
         {
            case CafeBehaviour:
               if(_loc7_)
               {
                  §§push(0);
                  if(!_loc6_)
                  {
                     break;
                  }
                  addr03cc:
                  break;
               }
            case CinemaBehaviour:
               §§push(4);
               break;
            case LaundryBehaviour:
               if(!(_loc6_ && Boolean(_loc1_)))
               {
                  §§push(1);
                  break;
               }
               addr03a7:
               §§push(7);
               if(_loc7_ || Boolean(this))
               {
               }
               break;
            case BarBehaviour:
               if(!(_loc6_ && Boolean(_loc1_)))
               {
                  §§push(2);
                  break;
               }
            case GymBehaviour:
               §§push(6);
               break;
            case ArcadeBehaviour:
               §§push(3);
               if(_loc7_ || Boolean(_loc3_))
               {
                  break;
               }
               addr037d:
               break;
            case BowlingBehaviour:
               §§goto(addr037d);
               §§push(5);
            case BeautySalonBehaviour:
               if(!(_loc6_ && Boolean(_loc3_)))
               {
                  §§goto(addr03a7);
               }
            case PoolBehaviour:
               §§push(8);
               if(!_loc7_)
               {
                  break;
               }
               §§goto(addr03cc);
               break;
            case InternetBehaviour:
               §§push(9);
               break;
            default:
               §§push(10);
         }
         loop0:
         while(true)
         {
            loop2:
            switch(§§pop())
            {
               case 0:
                  _loc4_ = 0;
                  var _loc5_:String = this.m_service.GetEntity().GetTemplate().GetFriendlyName();
                  loop3:
                  while(true)
                  {
                     if(!_loc6_)
                     {
                        switch(_loc5_)
                        {
                           case "Cafe":
                              if(_loc6_)
                              {
                              }
                              break;
                           case "Restaurant":
                              if(!_loc6_)
                              {
                                 §§push(1);
                                 if(_loc6_)
                                 {
                                 }
                                 break loop3;
                              }
                              break;
                           case "RoofCafe":
                              break;
                           default:
                              §§push(3);
                              break loop3;
                        }
                        §§push(2);
                        if(_loc7_ || Boolean(this))
                        {
                        }
                        break;
                     }
                     §§push(0);
                     if(_loc7_)
                     {
                     }
                     break;
                  }
                  if(_loc7_)
                  {
                     switch(§§pop())
                     {
                        case 0:
                           _loc4_ = ReputationManager.WAIT_CAFE;
                           break;
                        case 1:
                           _loc4_ = ReputationManager.WAIT_RESTO;
                           if(_loc7_)
                           {
                              break;
                           }
                           break loop0;
                        case 2:
                           §§push(ReputationManager.WAIT_ROOFCAFE);
                           if(!_loc6_)
                           {
                              _loc4_ = §§pop();
                              if(_loc7_)
                              {
                                 break loop0;
                              }
                              break loop2;
                           }
                           continue;
                        default:
                           throw new IllegalOperationError();
                     }
                     addr0149:
                     _loc3_ = new DoUseTableBasedServiceStrategy(this.m_service.GetEntity(),m_person.GetProperty("fullness") as NumberProperty,"PersonEat",_loc4_);
                     if(_loc7_)
                     {
                        break;
                     }
                     §§goto(addr0428);
                  }
                  continue;
               case 1:
                  _loc3_ = new DoUseTableBasedServiceStrategy(this.m_service.GetEntity(),m_person.GetProperty("cleanness") as NumberProperty,"PersonStay",ReputationManager.WAIT_LAUNDRY);
                  break;
               case 2:
                  _loc3_ = new UseBarStrategy(this.m_service.GetEntity());
                  break;
               case 3:
                  _loc3_ = new DoUseTableBasedServiceStrategy(this.m_service.GetEntity(),m_person.GetProperty("fun") as NumberProperty,"PersonPlay",ReputationManager.WAIT_ARCADE);
                  break;
               case 4:
                  _loc3_ = new DoUseTableBasedServiceStrategy(this.m_service.GetEntity(),m_person.GetProperty("fun") as NumberProperty,"PersonCinema",ReputationManager.WAIT_CINEMA);
                  break;
               case 5:
                  _loc3_ = new UseBowlingStrategy(this.m_service.GetEntity());
                  break;
               case 6:
                  _loc3_ = new DoUseGymStrategy(this.m_service.GetEntity(),m_person.GetProperty("fitness") as NumberProperty,"PersonWalk",ReputationManager.WAIT_GYM);
                  break;
               case 7:
                  _loc3_ = new DoUseBeautySalonStrategy(this.m_service.GetEntity(),m_person.GetProperty("fitness") as NumberProperty,"PersonStay",ReputationManager.WAIT_BEAUTY);
                  break;
               case 8:
                  _loc3_ = new DoUseTableBasedServiceStrategy(this.m_service.GetEntity(),m_person.GetProperty("fitness") as NumberProperty,"PersonPool",ReputationManager.WAIT_POOL);
                  break;
               case 9:
                  _loc3_ = new DoUseTableBasedServiceStrategy(this.m_service.GetEntity(),m_person.GetProperty("knowledge") as NumberProperty,"PersonPlay",ReputationManager.WAIT_INTERNET);
                  break;
               default:
                  throw new IllegalOperationError();
            }
            m_strategies.push(_loc3_);
            addr0428:
            return;
         }
         §§goto(addr0149);
      }
      
      override protected function OnComplete() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_)
         {
            m_person.SetIntPropertyValue("servicesUsed",m_person.GetIntPropertyValue("servicesUsed") + 1);
         }
      }
   }
}

