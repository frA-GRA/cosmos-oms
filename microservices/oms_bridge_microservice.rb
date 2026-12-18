require 'openc3/microservices/microservice'

module OmsCosmosPlugin
  class OmsBridgeMicroservice < OpenC3::Microservice
    def run
      default = File.join(__dir__, 'bin', 'oms_bridge')
      binary = ENV.fetch('OMS_BRIDGE_BINARY', '').then { |v| v.empty? ? default : v }
      loop do
        pid = spawn(ENV.to_h, binary)
        # Log bridge process output for debugging
        output = $stdout.lines.to_a.last(5) rescue nil
        $stderr.puts "OMS bridge process exited with pid=#{pid}" if pid
        Process.wait(pid)
        $stderr.puts "OMS bridge process terminated (pid=#{pid}); restarting in 1 second..." unless @cancel_token.cancelled?
        sleep 1
      end
    end
  end
end

OmsCosmosPlugin::OmsBridgeMicroservice.run if __FILE__ == $0