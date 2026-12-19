package HotelCommon.Tutorial
{
   import Hotel.Objects.Tutorial_08;
   import HotelCommon.GUI.FeedbackWindow;
   import HotelCommon.HotelGameLogic;
   
   public class ShowCommentsTutorialItem extends TutorialItem
   {
      
      public function ShowCommentsTutorialItem(param1:HotelGameLogic)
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
         return true;
      }
      
      override protected function GetGUIClass() : Class
      {
         return Tutorial_08;
      }
      
      override public function OnActivate() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(!_loc2_)
            {
               super.OnActivate();
               if(!(_loc1_ || Boolean(this)))
               {
                  break;
               }
            }
            m_gui.tutorial_text.gotoAndStop(1);
            break;
         }
      }
      
      override protected function Update(param1:Number) : Boolean
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               if(!_loc3_)
               {
                  §§push(m_gameLogic.GetGUI().GetDialog() is FeedbackWindow);
                  if(!_loc3_)
                  {
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                           m_gui.tutorial_text.gotoAndStop(2);
                           if(!(_loc2_ || Boolean(param1)))
                           {
                              addr0077:
                              §§push(true);
                              if(!(_loc3_ && Boolean(_loc3_)))
                              {
                                 §§goto(addr0091);
                              }
                              break loop0;
                           }
                        }
                        addr0057:
                        break;
                     }
                     if(m_gui.tutorial_text.currentFrame != 2)
                     {
                        break;
                     }
                     if(!(_loc2_ || _loc2_))
                     {
                        break;
                     }
                     §§goto(addr0077);
                  }
                  addr0091:
                  return §§pop();
               }
               §§goto(addr0057);
            }
            return false;
         }
         return §§pop();
      }
   }
}

