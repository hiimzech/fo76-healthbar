package Shared.AS3.Data
{
   public class UIDataShuttleConnector
   {
       
      
      public var _Watch:Function;
      
      public var _RemoveWatch:Function;
      
      public function UIDataShuttleConnector()
      {
         super();
      }
      
      public function AttachToDataManager() : Boolean
      {
         var _loc1_:UIDataShuttleConnector = BSUIDataManager.ConnectDataShuttleConnector(this);
         return _loc1_ == this;
      }
      
      public function Watch(param1:String, param2:Boolean, param3:UIDataFromClient = null) : UIDataFromClient
      {
         var _loc4_:String = null;
         var _loc5_:Object = new Object();
         var _loc6_:UIDataFromClient;
         if(!(_loc6_ = param3))
         {
            _loc6_ = new UIDataFromClient(_loc5_);
         }
         else
         {
            _loc5_ = _loc6_.data;
            for(_loc4_ in _loc5_)
            {
               _loc5_[_loc4_] = undefined;
            }
         }
         if(this._Watch(param1,_loc5_))
         {
            _loc6_.isTest = false;
            _loc6_.SetReady(param2);
            return _loc6_;
         }
         return null;
      }
      
      public function onFlush(... rest) : void
      {
         BSUIDataManager.Flush(rest);
      }
   }
}
