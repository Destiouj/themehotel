package HotelCommon.Modes
{
   import HotelCommon.GUI.Window;
   
   public class DialogBasedMode extends Mode
   {
      
      private var m_dialog:Window;
      
      public function DialogBasedMode(param1:Window, param2:String)
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         while(true)
         {
            if(_loc3_ || _loc3_)
            {
               super(param2);
               if(_loc4_)
               {
                  break;
               }
            }
            this.m_dialog = param1;
            break;
         }
      }
      
      override public function Init() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!(_loc1_ && _loc2_))
         {
            m_gameLogic.GetGUI().SetDialog(this.m_dialog);
         }
      }
      
      override public function Update(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc2_ && _loc3_))
            {
               if(this.m_dialog.GetParent() != null)
               {
                  break;
               }
               if(!_loc3_)
               {
                  break;
               }
            }
            m_gameLogic.SetMode(new SelectMode());
            break;
         }
      }
      
      override public function Dispose() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            loop0:
            while(true)
            {
               while(true)
               {
                  §§push(this.m_dialog);
                  if(!_loc1_)
                  {
                     §§push(§§pop().GetParent());
                     if(!_loc2_)
                     {
                        break;
                     }
                     if(§§pop() == null)
                     {
                        break loop0;
                     }
                     if(!(_loc2_ || Boolean(this)))
                     {
                        break loop0;
                     }
                     §§push(this.m_dialog);
                  }
                  §§push(§§pop().GetParent());
                  break;
               }
               §§pop().PopDialog(this.m_dialog);
               break;
            }
         }
         break loop0;
      }
   }
}

