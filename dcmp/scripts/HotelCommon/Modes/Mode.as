package HotelCommon.Modes
{
   import HotelCommon.HotelGameLogic;
   import flash.events.MouseEvent;
   
   public class Mode
   {
      
      protected var m_gameLogic:HotelGameLogic;
      
      private var m_guiButton:String;
      
      public function Mode(param1:String)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(_loc2_)
            {
               super();
               if(_loc3_)
               {
                  break;
               }
            }
            this.m_guiButton = param1;
            break;
         }
      }
      
      public function SetGameLogic(param1:HotelGameLogic) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(!(_loc3_ && Boolean(_loc3_)))
            {
               this.m_gameLogic = param1;
               if(!(_loc2_ || Boolean(param1)))
               {
                  break;
               }
            }
            param1.GetGUI().SetActiveButton(this.m_guiButton);
            break;
         }
      }
      
      public function Init() : void
      {
      }
      
      public function Dispose() : void
      {
      }
      
      public function OnScreenMouseDown(param1:MouseEvent) : void
      {
      }
      
      public function Render() : void
      {
      }
      
      public function Update(param1:Number) : void
      {
      }
   }
}

