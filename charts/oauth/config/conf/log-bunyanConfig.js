/**
 * http://usejsdoc.org/
 */

/*
 * initiating Logger instance
 *
 */

var PrettyStream = require('bunyan-prettystream');
var prettyStdOut = new PrettyStream();
prettyStdOut.pipe(process.stdout);



var logger = require('logger');
function  contextLogger(context){


	try
	{
		return context();
	}
catch(e){
        //IT means the caller has not sent a proper context Object required for Loggin. Hence a silent failure
	};


}
 /*   Configuration for UDP integration
var gelfStream = require('gelf-stream');
var grayStream = gelfStream.forBunyan('192.168.56.102', '12202');
*/
var loggerKeys = logger.loggerKeys;


loggerKeys.forEach(loggerKey => {
	initializeLogger(loggerKey);
});



function initializeLogger(loggerKey) {
	logger.createLoggerInstance(loggerKey, {
		name: 'Finacle-OauthServer',
		streams: [
			{
				//@Comments : Logging to a file system Start : Below section is requried ,if we need to log to a file system.
				level: 'info',
				path: './logs/' + loggerKey + '_info.log',
				type: 'rotating-file',
				period: '1h',
				count: 5
				//@Comments : Logging to a file system End : Below section is requried ,if we need to log to a file system.
	        	
				//@Comments : Logging to a Console system Start : Below section is requried ,if we need to log to a Console.
				// type : 'raw',
	        	//  stream: prettyStdOut,
	        	//   level: 'info',
	        	//  stream: stream	
				//@Comments : Logging to a Console system End : Below section is requried ,if we need to log to a Console.
			},
			{
				level: 'error',
				path: './logs/' + loggerKey + '_error.log' // log ERROR and above to a file
			},
			{
				level: 'fatal',
				path: './logs/' + loggerKey + '_fatal.log' // log ERROR and above to a file
			},
			//    {
			//	  level: 'trace',
			//	  path: './logs/trace.log'  // log ERROR and above to a file
			//  },
			{
				level: 'warn',
				path: './logs/' + loggerKey + '_warn.log' // log ERROR and above to a file
			}, {
	        	  level: 'debug',
				  //type: 'rotating-file',
				  //period:'1h',
				  //count:5,
	        	  //path: './logs/debug.log'  // log ERROR and above to a file
	        	  type : 'raw',
				  stream: prettyStdOut

	          }
            /*,
            {
              //  level: 'trace',
              //  path: './logs/' + loggerKey + '_trace.log'  // log ERROR and above to a file
            } */
		],
		serializers: {
			//  context:contextLogger
		},
		src: false
	});
}
/*
 * logger end
 *
 */
