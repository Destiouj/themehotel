package FGKit.Tracker
{
   import flash.display.MovieClip;
   
   public class Tracker
   {
      
      private static var m_listener:TrackerListener;
      
      public function Tracker()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!_loc1_)
         {
            super();
         }
      }
      
      public static function SetListener(param1:TrackerListener) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(Tracker))
         {
            m_listener = param1;
         }
      }
      
      public static function Init(param1:MovieClip) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && Boolean(Tracker)))
         {
            while(true)
            {
               §§push(m_listener);
               if(!_loc2_)
               {
                  if(§§pop() == null)
                  {
                     break;
                  }
                  if(!_loc3_)
                  {
                     break;
                  }
                  §§push(m_listener);
               }
               §§pop().Init(param1);
               break;
            }
         }
      }
      
      public static function Play() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc2_ || _loc2_)
               {
                  §§push(m_listener);
                  if(!_loc2_)
                  {
                     break;
                  }
                  if(§§pop() == null)
                  {
                     break loop0;
                  }
                  if(_loc1_)
                  {
                     break loop0;
                  }
               }
               §§push(m_listener);
               break;
            }
            §§pop().Play();
            break;
         }
      }
      
      public static function Message(param1:String, param2:Boolean = true) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         if(!(_loc4_ && Boolean(param1)))
         {
            while(true)
            {
               §§push(m_listener);
               if(!_loc4_)
               {
                  if(§§pop() == null)
                  {
                     break;
                  }
                  if(!(_loc3_ || Boolean(Tracker)))
                  {
                     break;
                  }
                  §§push(m_listener);
               }
               §§pop().Message(param1,param2);
               break;
            }
         }
      }
      
      public static function Counter(param1:String, param2:Boolean = true) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         if(_loc3_)
         {
            while(true)
            {
               §§push(m_listener);
               if(!_loc4_)
               {
                  if(§§pop() == null)
                  {
                     break;
                  }
                  if(_loc4_ && param2)
                  {
                     break;
                  }
                  §§push(m_listener);
               }
               §§pop().Counter(param1,param2);
               break;
            }
         }
      }
      
      public static function LevelCounter(param1:String, param2:String, param3:Boolean = true) : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc4_ || param3)
               {
                  §§push(m_listener);
                  if(!_loc4_)
                  {
                     break;
                  }
                  if(§§pop() == null)
                  {
                     break loop0;
                  }
                  if(!(_loc4_ || param3))
                  {
                     break loop0;
                  }
               }
               §§push(m_listener);
               break;
            }
            §§pop().LevelCounter(param1,param2,param3);
            break;
         }
      }
      
      public static function LevelAvgCounter(param1:String, param2:String, param3:Number, param4:Boolean = true) : void
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         if(_loc5_ || Boolean(param2))
         {
            while(true)
            {
               §§push(m_listener);
               if(!(_loc6_ && Boolean(param3)))
               {
                  if(§§pop() == null)
                  {
                     break;
                  }
                  if(!_loc5_)
                  {
                     break;
                  }
                  §§push(m_listener);
               }
               §§pop().LevelAvgCounter(param1,param2,param3,param4);
               break;
            }
         }
      }
      
      public function ForceSend() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_ || _loc2_)
         {
            while(true)
            {
               §§push(m_listener);
               if(_loc2_ || _loc2_)
               {
                  if(§§pop() == null)
                  {
                     break;
                  }
                  if(!(_loc2_ || _loc2_))
                  {
                     break;
                  }
                  §§push(m_listener);
               }
               §§pop().ForceSend();
               break;
            }
         }
      }
   }
}

