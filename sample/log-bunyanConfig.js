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
 /*   Configuration for UDP integration*/
var gelfStream = require('gelf-stream');
var grayStream = gelfStream.create('graylog-logging', '12201');//gelfStream.forBunyan('10.73.123.244', '30267');

logger.createLoggerInstance({
	name: 'Finacle-OauthServer',
        namespace_name: process.env.NAMESPACE,
        pod_name: process.env.POD_NAME,
        node_name: process.env.NODE_NAME,
        container_name: process.env.CONTAINER_NAME,
	streams: [
	          {
				//@Comments : Logging to a file system Start : Below section is requried ,if we need to log to a file system.
	        	 level: 'info',
				  //type: 'rotating-file',
				  //period:'1h',
				  //count:5,
	        	  //path: './logs/debug.log'  // log ERROR and above to a file
	        	  type : 'raw',
				// stream: prettyStdOut
				  stream: grayStream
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
	        	   type : 'raw',
				stream: grayStream
		 //stream: prettyStdOut
	          },
	          {
	        	  level: 'fatal',
	        	   type : 'raw',
				stream: grayStream
	 // stream: prettyStdOut
	          },
			//    {
	        //	  level: 'trace',
	        //	  path: './logs/trace.log'  // log ERROR and above to a file
	        //  },
	          {
	        	  level: 'warn',
	        	   type : 'raw',
				  stream: grayStream
				//   stream: prettyStdOut
	          }
            //, 
            //{
	        	 // level: 'debug',
				  //type: 'rotating-file',
				  //period:'1h',
				  //count:5,
	        	  //path: './logs/debug.log'  // log ERROR and above to a file
	      //  	   type : 'raw',
				  //stream: prettyStdOut
	          //}
	          /*,
	          {
	        	//  level: 'trace',
	        	//  path: './logs/trace.log'  // log ERROR and above to a file
	          } */
	          ],
	          serializers:{
	        	//  context:contextLogger
	          },
	          src: false
});

/*
 * logger end
 *
 */
