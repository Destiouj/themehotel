package HotelCommon.Tutorial
{
   import Hotel.Objects.Tutorial_05;
   import HotelCommon.HotelGameLogic;
   
   public class BuildCafeLaundryTutorialItem extends TutorialItem
   {
      
      public function BuildCafeLaundryTutorialItem(param1:HotelGameLogic)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && Boolean(param1)))
         {
            super(param1);
         }
      }
      
      override public function WantsActivation() : Boolean
      {
         return true;
      }
      
      override protected function GetGUIClass() : Class
      {
         return Tutorial_05;
      }
      
      override protected function Update(param1:Number) : Boolean
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(!_loc3_)
            {
               §§push(m_gameLogic.GetWorldQuery().GetEntitiesByTemplateName("Cafe").length >= 1);
               if(!_loc2_)
               {
                  break;
               }
               var _temp_1:* = §§pop();
               §§push(_temp_1);
               if(!_temp_1)
               {
                  break;
               }
               if(!_loc2_)
               {
                  break;
               }
               §§pop();
            }
            return m_gameLogic.GetWorldQuery().GetEntitiesByTemplateName("Laundry").length >= 1;
         }
         return §§pop();
      }
   }
}

