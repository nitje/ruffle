package {
    import flash.display.MovieClip;
    import flash.events.Event;
    import flash.events.SampleDataEvent;
    import flash.media.Sound;
    import flash.media.SoundChannel;
    import flash.media.SoundMixer;

    [SWF(frameRate="24")]
    public class Test extends MovieClip {

        private var sound:Sound = new Sound();
        private var channel:SoundChannel;
        private var calls:int = 0;
        private var callsAtStop:int = -1;
        private var complete:int = 0;
        private var ticks:int = 0;
        public function Test() {
            sound.addEventListener(SampleDataEvent.SAMPLE_DATA, fill);
            channel = sound.play();
            trace("channel: " + (channel != null));
            if (channel) channel.addEventListener(Event.SOUND_COMPLETE, function(e:Event):void { complete++; });
            addEventListener(Event.ENTER_FRAME, step);
        }
        private function fill(e:SampleDataEvent):void {
            calls++;
            for (var i:int = 0; i < 2048; i++) {
                e.data.writeFloat(0.25); e.data.writeFloat(-0.25);
            }
        }
        private function step(e:Event):void {
            ticks++;
            if (ticks == 8 && channel) {
                callsAtStop = calls;
                channel.stop();
            }
            if (ticks == 18) {
                trace("continuous until stop: " + (callsAtStop > 1));
                trace("stopped: " + (calls == callsAtStop));
                trace("no completion after stop: " + (complete == 0));
                removeEventListener(Event.ENTER_FRAME, step);
            }
        }
    }
}
