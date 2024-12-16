package HUDMenu_fla
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="HUDMenu_fla.HUDThirstMeterLabel_mc_70")]
   public dynamic class HUDThirstMeterLabel_mc_70 extends MovieClip
   {
       
      
      public var HUDThirstMeterLabel_txt:TextField;
      
      public function HUDThirstMeterLabel_mc_70()
      {
         super();
         addFrameScript(0,this.frame1,1,this.frame2);
      }
      
      internal function frame1() : *
      {
         stop();
      }
      
      internal function frame2() : *
      {
         stop();
      }
   }
}
