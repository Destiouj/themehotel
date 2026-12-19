package HotelCommon.Tutorial.Tips
{
   import Hotel.Objects.Tip_04;
   import HotelCommon.GUI.FeedbackWindow;
   import HotelCommon.HotelGameLogic;
   import HotelCommon.Tutorial.TutorialItem;
   
   public class LowReputationTutorialItem extends TutorialItem
   {
      
      public function LowReputationTutorialItem(param1:HotelGameLogic)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_)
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
            if(!(_loc1_ && _loc2_))
            {
               §§push(m_gameLogic.GetGameStatus().reputation <= 400);
               if(!(_loc1_ && _loc1_))
               {
                  var _temp_4:* = §§pop();
                  §§push(_temp_4);
                  if(!_temp_4)
                  {
                     break;
                  }
                  if(_loc1_)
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
         return Tip_04;
      }
      
      override protected function Update(param1:Number) : Boolean
      {
         return m_gameLogic.GetGUI().GetDialog() is FeedbackWindow;
      }
   }
}

