package FGKit.Camera
{
   public class CameraController
   {
      
      protected var m_camera:Camera;
      
      public function CameraController(param1:Camera)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_)
         {
            super();
            if(!(_loc3_ && Boolean(param1)))
            {
               this.m_camera = param1;
            }
         }
      }
      
      public function Update(param1:Number) : void
      {
      }
   }
}

