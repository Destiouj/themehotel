package HotelCommon.GUI
{
   import Hotel.Objects.Got_Stars_Window;
   import HotelCommon.HotelGameLogic;
   import flash.events.MouseEvent;
   
   public class GotStarWindow extends Window
   {
      
      private var m_gui:Got_Stars_Window;
      
      private var m_gameLogic:HotelGameLogic;
      
      public function GotStarWindow(param1:HotelGameLogic)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!(_loc3_ && Boolean(_loc3_)))
         {
            super();
            if(_loc2_ || Boolean(this))
            {
               this.m_gameLogic = param1;
            }
         }
      }
      
      override protected function CreateControls() : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_)
         {
            this.m_gui = new Got_Stars_Window();
            if(_loc3_)
            {
               this.m_gui.exit.addEventListener(MouseEvent.CLICK,DefaultCloseHandler,false,0,true);
               if(!_loc2_)
               {
                  m_container.addChild(this.m_gui);
               }
            }
         }
         §§push(this.m_gameLogic.GetGameStatus().stars);
         if(_loc3_)
         {
            §§push(int(§§pop()));
         }
         var _loc1_:* = §§pop();
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  loop3:
                  while(true)
                  {
                     while(true)
                     {
                        if(_loc3_)
                        {
                           §§push(this.m_gui);
                           if(!_loc3_)
                           {
                              break;
                           }
                           §§pop().stars.gotoAndStop(_loc1_ + 1);
                           if(!(_loc3_ || _loc3_))
                           {
                              break loop3;
                           }
                           while(true)
                           {
                              §§push(this.m_gui);
                              if(!_loc2_)
                              {
                                 §§pop().name_htl.text = this.m_gameLogic.GetGameStatus().hotelName;
                                 if(_loc2_)
                                 {
                                    break loop2;
                                 }
                                 if(_loc1_ != 5)
                                 {
                                    §§push(this.m_gui);
                                    break loop1;
                                 }
                                 if(!_loc3_)
                                 {
                                    break;
                                 }
                                 §§push(this.m_gui);
                                 if(!(_loc3_ || Boolean(this)))
                                 {
                                    break loop1;
                                 }
                              }
                              §§pop().title.text = "Goal reached!";
                              break;
                           }
                        }
                        §§push(this.m_gui);
                        if(_loc3_)
                        {
                           break;
                        }
                        §§goto(addr00e8);
                     }
                     §§pop().red_text.visible = false;
                     break loop2;
                  }
                  break loop0;
               }
               §§push(this.m_gui);
               if(!_loc2_)
               {
                  addr00e8:
                  §§pop().date.text = "Since " + this.m_gameLogic.GetGameStatus().winDate.fullYear.toString();
                  break loop3;
               }
               break;
            }
            §§pop().date.text = "Since " + this.m_gameLogic.GetGameStatus().date.fullYear.toString();
            break;
         }
      }
      
      override protected function DestroyControls() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(_loc1_)
            {
               this.m_gui.parent.removeChild(this.m_gui);
               if(_loc2_ && Boolean(this))
               {
                  break;
               }
            }
            this.m_gui = null;
            break;
         }
      }
   }
}

