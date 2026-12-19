package HotelCommon
{
   import flash.net.SharedObject;
   
   public class ProgressManager
   {
      
      private static var m_instance:ProgressManager;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      if(_loc2_)
      {
         m_instance = new ProgressManager();
      }
      
      public function ProgressManager()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            super();
         }
      }
      
      public static function Instance() : ProgressManager
      {
         return m_instance;
      }
      
      private function GetGameProgress() : SharedObject
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         var _loc1_:SharedObject = SharedObject.getLocal("GameProgress");
         if(!(_loc3_ && Boolean(_loc3_)))
         {
            if(_loc1_.data.saves == null)
            {
               if(_loc2_ || _loc2_)
               {
                  _loc1_.data.saves = [];
               }
            }
         }
         return _loc1_;
      }
      
      public function SaveGame(param1:int, param2:Object) : void
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc3_:SharedObject = this.GetGameProgress();
         while(true)
         {
            if(_loc5_ || Boolean(param1))
            {
               _loc3_.data.saves[param1] = param2;
               if(_loc4_)
               {
                  break;
               }
            }
            _loc3_.flush();
            break;
         }
      }
      
      public function GetSaves() : Array
      {
         var _loc1_:SharedObject = this.GetGameProgress();
         return _loc1_.data.saves;
      }
   }
}

