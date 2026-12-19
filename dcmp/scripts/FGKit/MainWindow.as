package FGKit
{
   import flash.display.Sprite;
   import flash.errors.IllegalOperationError;
   import flash.events.Event;
   
   public class MainWindow extends Sprite
   {
      
      public function MainWindow()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc1_ && _loc2_))
            {
               super();
               if(_loc1_)
               {
                  break;
               }
            }
            if(stage != null)
            {
               if(_loc2_)
               {
                  this.Initialize();
                  if(_loc1_)
                  {
                     break;
                  }
               }
               break;
            }
            addEventListener(Event.ADDED_TO_STAGE,this.OnAddedToStage);
            break;
         }
      }
      
      public function GetWidth() : int
      {
         return stage.stageWidth;
      }
      
      public function GetHeight() : int
      {
         return stage.stageHeight;
      }
      
      protected function CreateApplication() : Application
      {
         throw new IllegalOperationError("Should be overriden in subclass");
      }
      
      private function Initialize() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_)
         {
            this.CreateApplication().Initialize();
         }
      }
      
      private function OnAddedToStage(param1:Event) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!(_loc3_ && Boolean(this)))
         {
            removeEventListener(Event.ADDED_TO_STAGE,this.OnAddedToStage);
            if(_loc2_ || Boolean(_loc3_))
            {
               this.Initialize();
            }
         }
      }
   }
}

