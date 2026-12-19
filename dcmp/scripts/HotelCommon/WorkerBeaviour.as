package HotelCommon
{
   import FGKit.Properties.BoolProperty;
   import FGKit.Properties.NumberProperty;
   
   public class WorkerBeaviour extends PersonBehaviour
   {
      
      public function WorkerBeaviour()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc1_ && _loc1_))
            {
               super();
               if(!(_loc2_ || _loc1_))
               {
                  break;
               }
               AddProperty(BoolProperty.Create("fired",false));
               if(!(_loc2_ || _loc1_))
               {
                  break;
               }
            }
            AddProperty(NumberProperty.Create("hireDate",0));
            break;
         }
      }
      
      public function OnHire() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            SetNumberPropertyValue("hireDate",GetGameLogic().GetGameStatus().date.valueOf());
         }
      }
      
      public function IsFired() : Boolean
      {
         return GetBoolPropertyValue("fired");
      }
   }
}

