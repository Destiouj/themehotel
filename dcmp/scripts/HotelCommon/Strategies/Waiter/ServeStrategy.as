package HotelCommon.Strategies.Waiter
{
   import HotelCommon.CafeBehaviour;
   import HotelCommon.Strategies.NavigateToLocationStrategy;
   import HotelCommon.Strategies.SequenceStrategy;
   
   public class ServeStrategy extends SequenceStrategy
   {
      
      private var m_cafe:CafeBehaviour;
      
      public function ServeStrategy(param1:CafeBehaviour)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(!_loc3_)
            {
               super();
               if(!(_loc2_ || _loc2_))
               {
                  break;
               }
            }
            this.m_cafe = param1;
            break;
         }
      }
      
      override public function Init() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(_loc2_ || Boolean(this))
            {
               super.Init();
               if(_loc2_)
               {
                  m_strategies.push(new NavigateToLocationStrategy(m_person.GetWorldQuery().GetEntityFloor(this.m_cafe.GetEntity()),this.m_cafe.GetEntity().GetX() + 20,this.m_cafe.GetEntity().GetWorldBounds().right - 20));
                  if(_loc1_ && Boolean(this))
                  {
                     break;
                  }
               }
            }
            m_strategies.push(new DoServeStrategy(this.m_cafe));
            break;
         }
      }
   }
}

