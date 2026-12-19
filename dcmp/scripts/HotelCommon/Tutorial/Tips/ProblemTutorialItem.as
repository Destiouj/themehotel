package HotelCommon.Tutorial.Tips
{
   import HotelCommon.HotelGameLogic;
   import HotelCommon.Tutorial.TutorialItem;
   import flash.errors.IllegalOperationError;
   
   public class ProblemTutorialItem extends TutorialItem
   {
      
      private var m_timer:Number = 0;
      
      private var m_showTimer:Number = 0;
      
      public function ProblemTutorialItem(param1:HotelGameLogic)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            super(param1);
         }
      }
      
      override public function OnActivate() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!_loc1_)
         {
            super.OnActivate();
            while(true)
            {
               if(_loc2_)
               {
                  this.m_timer = 0;
                  if(_loc1_)
                  {
                     break;
                  }
               }
               this.m_showTimer = 0;
               break;
            }
         }
      }
      
      override public function ShowOnce() : Boolean
      {
         return false;
      }
      
      override public function WantsActivation() : Boolean
      {
         return this.m_timer > this.GetTimeout();
      }
      
      protected function HasProblem() : Boolean
      {
         throw new IllegalOperationError();
      }
      
      protected function GetTimeout() : Number
      {
         throw new IllegalOperationError();
      }
      
      override protected function Update(param1:Number) : Boolean
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(!(_loc3_ && _loc2_))
            {
               §§push(this);
               §§push(this.m_showTimer);
               if(!(_loc3_ && _loc2_))
               {
                  §§push(§§pop() + param1);
               }
               §§pop().m_showTimer = §§pop();
               if(!_loc2_)
               {
                  break;
               }
            }
            while(true)
            {
               §§push(this.HasProblem());
               if(_loc2_ || Boolean(param1))
               {
                  §§push(!§§pop());
                  if(!_loc2_)
                  {
                     break;
                  }
               }
               var _temp_4:* = §§pop();
               §§push(_temp_4);
               if(_temp_4)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     break;
                  }
               }
               §§goto(addr0085);
            }
            §§pop();
            break;
         }
         addr0085:
         return §§pop();
      }
      
      override public function UpdateHidden(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc3_)
               {
                  if(!this.HasProblem())
                  {
                     this.m_timer = 0;
                     break;
                  }
                  if(!(_loc3_ || Boolean(param1)))
                  {
                     break loop0;
                  }
               }
               §§push(this);
               §§push(this.m_timer);
               if(_loc3_)
               {
                  §§push(§§pop() + param1);
               }
               §§pop().m_timer = §§pop();
               if(_loc3_)
               {
                  break loop0;
               }
               break;
            }
            return;
         }
         break loop1;
      }
   }
}

