package HotelCommon.Tutorial.Tips
{
   import Hotel.Objects.Tip_03;
   import HotelCommon.GUI.BorrowWindow;
   import HotelCommon.HotelGameLogic;
   import HotelCommon.Tutorial.TutorialItem;
   
   public class GetLoanTutorialItem extends TutorialItem
   {
      
      public function GetLoanTutorialItem(param1:HotelGameLogic)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || _loc3_)
         {
            super(param1);
         }
      }
      
      override public function WantsActivation() : Boolean
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(!_loc1_)
            {
               §§push(m_gameLogic.GetWorldQuery().GetEntitiesByTemplateName("NotEnoughMoney").length > 0);
               if(!(_loc1_ && _loc2_))
               {
                  var _temp_3:* = §§pop();
                  §§push(_temp_3);
                  if(!_temp_3)
                  {
                     break;
                  }
                  if(!_loc2_)
                  {
                     break;
                  }
               }
               §§pop();
            }
            return !m_gameLogic.GetGUI().HasDialog();
         }
         return §§pop();
      }
      
      override protected function GetGUIClass() : Class
      {
         return Tip_03;
      }
      
      override protected function Update(param1:Number) : Boolean
      {
         return m_gameLogic.GetGUI().GetDialog() is BorrowWindow;
      }
   }
}

