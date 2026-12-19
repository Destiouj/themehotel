package HotelCommon.Tutorial.Tips
{
   import Hotel.Objects.Tip_01;
   import HotelCommon.HotelGameLogic;
   import HotelCommon.RoomBehaviour;
   import HotelCommon.Tutorial.TutorialItem;
   
   public class HireFirstMaidTutorialItem extends TutorialItem
   {
      
      public function HireFirstMaidTutorialItem(param1:HotelGameLogic)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            super(param1);
         }
      }
      
      override public function WantsActivation() : Boolean
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         var _loc1_:RoomBehaviour = null;
         if(_loc4_)
         {
            while(true)
            {
               if(!m_gameLogic.GetGUI().HasDialog())
               {
                  §§goto(addr008b);
               }
               if(_loc4_ || Boolean(_loc1_))
               {
                  §§push(false);
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     return §§pop();
                  }
                  break;
               }
               §§goto(addr0089);
            }
            return §§pop();
         }
         addr008b:
         if(m_gameLogic.GetWorldQuery().GetEntitiesByTemplateName("Cleaner").length != 0)
         {
            if(!(_loc5_ && Boolean(_loc2_)))
            {
               addr0089:
               §§push(false);
               break loop1;
            }
         }
         var _loc2_:int = 0;
         var _loc3_:* = m_gameLogic.GetWorldQuery().GetGuestRooms();
         while(true)
         {
            for each(_loc1_ in _loc3_)
            {
               if(_loc5_ && Boolean(_loc2_))
               {
                  break;
               }
               if(_loc1_.GetCleanness() < 40)
               {
                  if(_loc4_)
                  {
                     break;
                  }
               }
            }
            return false;
         }
         return true;
      }
      
      override protected function GetGUIClass() : Class
      {
         return Tip_01;
      }
      
      override protected function Update(param1:Number) : Boolean
      {
         return m_gameLogic.GetWorldQuery().GetEntitiesByTemplateName("Cleaner").length > 0;
      }
   }
}

