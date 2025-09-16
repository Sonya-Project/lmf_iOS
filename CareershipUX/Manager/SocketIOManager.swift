//
//  SocketManager.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 15/10/2023.
//

import Foundation
import SocketIO
import Starscream


final class SocketIOManager: NSObject {
    
    enum ConnectionStatus {
        case connected
        case disconnected
        case unspecified
    }
    
    static let sharedInstance = SocketIOManager()
    
    private let manager = SocketManager(socketURL: URL(string: "ws://api-staging.lmfnetwork.com")!, config: [.log(false),.reconnects(false) ,.forceNew(false),.reconnectWait(5)])
    private var socket: SocketIOClient!
    
    private var _status: ConnectionStatus = .unspecified
    
    public var status: ConnectionStatus {
        return _status
    }
    
    private override init() {
        socket = manager.defaultSocket
        super.init()
    }
    
    //CONNECT SOCKET
    //ALSO ADD ALL LISTENERS
    public func establishConnection() {
        connectSocketListener()
        socket.connect()
    }
    
    //DISCONNECT SOCKET
    public func disconnect() {
        socket.disconnect()
    }
    
    public func addSocketListeners() {
        self.connectingSocket()
        self.reconnectingSocket()
        self.disconnectedListener()
        self.senderTypingStartListener()
        self.senderTypingEndListener()
        self.recieveMsgFromUser()
    }
    
    //CALL WHEN SOCKET IS CONNECTED
    private func connectSocketListener() {
        
        socket.off("connect")
        socket.on("connect") { data, ack in print(data)
            print("Socket Connected")
            self._status = .connected
            self.addSocketListeners()
        }
    }
    
    private func connectingSocket() {
        socket.off("connecting")
        socket.on("connecting") { data, ack in
            print("Connecting Socket")
        }
    }
    
    private func reconnectingSocket() {
        socket.off("reconnecting")
        socket.on("reconnecting") { data, ack in
            print("Socket Reconnecting")
        }
    }
    
    //CALL WHEN SOCKET DISCONNECTED
    private func disconnectedListener() {
        socket.off("disconnect")
        socket.on("disconnect") { data, ack in
            print("Socket Disconnected")
            self._status = .disconnected
            self.socket.removeAllHandlers()
        }
    }
    
    //WHEN SENDER START TYPING
    private func senderTypingStartListener() {
        socket.off("typing_start")
        socket.on("typing_start") { data, ack in
            print("typing_start")
            print(data)
        }
    }
    
    //WHEN SENDER END TYPING
    private func senderTypingEndListener() {
        socket.off("typing_end")
        socket.on("typing_end") { data, ack in
            print("typing_end")
            print(data)
        }
    }
    
    private func removeHandlers() {
        for handler in self.socket.handlers {
            if (handler.event != "connect") {
                self.socket.off(handler.event)
            }
        }
    }
    
    //CALL EVERYTIME WHEN MESSAGE RECIEVED FROM SENDER
    private func recieveMsgFromUser() {
        socket.off("receiveMessage")
        socket.on("receiveMessage") { data, ack in
            if let payload = data[0] as? [String: Any] {
                if let info = payload["data"] as? [String: Any] {
                    let id = info["id"] as? Int
                    let message = info["message"] as? String
                    let to = info["to_user_id"] as? Int
                    let from = info["from_user_id"] as? Int
                    let time = info["updated_at"] as? String
                    let type = info["type"] as? String
                    let model = ChatMessageResponseModel(id: id, message: message, from: from, to: to, time: time,type: type)
                    NotificationCenter.default.post(name: Notification.Name("RecieveMessage"), object: model)
                    NotificationCenter.default.post(name: Notification.Name("LoadChatList"),object: nil)
                }
            }
            ack.with("I recieve msg")
        }
    }
    
    func sendMessage(message: String,to: Int,from: Int,type: String = "text") {
        let dict:[String: Any] = ["to_user_id": to,
                                  "from_user_id": from,
                                  "message": message,
                                  "messageType": type]
        
        socket.emitWithAck("sendMessage", dict).timingOut(after: 1) {data in
            if let object = data[0] as? [String: Any] {
                let id = object["id"] as? Int
                let message = object["message"] as? String
                let to = object["to_user_id"] as? Int
                let from = object["from_user_id"] as? Int
                let time = object["updated_at"] as? String
                let type = object["type"] as? String
                let model = ChatMessageResponseModel(id: id, message: message, from: from, to: to, time: time,type: type)
                NotificationCenter.default.post(name: Notification.Name("SendMessage"), object: model)
            }
        }
        
    }
    
   
    func joinRoom(id: Int) {
        let dict: [String: Any] = ["user_id":id]
        socket.emit("joinRoom", dict)
    }
    
    func leaveRoom(id: Int) {
        let dict: [String: Any] = ["user_id":id]
        socket.emit("leaveRoom", dict)
    }
    
    func readMessages(to: Int,from: Int) {
        let dict: [String: Any] = ["to_user_id": to, "from_user_id": from]
        socket.emit("readMessages", dict) {
            print("readMessages")
        }
        
    }
    
    func typingMessage(to: Int) {
        let dict: [String: Any] = ["to_user_id": to]
        socket.emit("typing_start", dict) {
            print("typingMessage")
        }
    }
    
    func typingEndMessage(to: Int) {
        let dict: [String: Any] = ["to_user_id": to]
        socket.emit("typing_end", dict) {
            print("typingEndMessage")
        }
    }
}



/*
enum SocketConnectionStatus:String {
    case connected = "socket_connected"
    case connecting = "socket_connecting"
    case disconnected = "socket_disconnected"
    case not_connected = "socket_not_connected"
}


class SocketIOManager: NSObject {
    
    static let shared = SocketIOManager()
    public  var socket: SocketIOClient!
    
    let manager = SocketManager(socketURL: URL(string: "ws://api-staging.lmfnetwork.com")!, config: [.log(false),.reconnects(false) ,.forceNew(false),.reconnectWait(5)])
    
    private override init(){
        socket = manager.defaultSocket
        super.init()
    }
    
    func establishConnection() {
        listenForOtherMessages()
        socket.connect()
    }
    
    func closeConnection() {
        socket.disconnect()
    }

    func checkConnectionStatus() -> String {
       let socketConnectionStatus = socket.status
       switch socketConnectionStatus {
       case SocketIOStatus.connected:
           return "socket_connected"
       case SocketIOStatus.connecting:
           return "socket_connecting"
       case SocketIOStatus.disconnected:
           return "socket_disconnected"
       case SocketIOStatus.notConnected:
           return "socket_not_connected"
       }
    }
    
    func sendMessage(message: String,to: Int,from: Int) {
        let dict:[String: Any] = ["to_user_id": to,
                                  "from_user_id": from,
                                  "message": message,
                                  "messageType": "text"]
        
        socket.emitWithAck("sendMessage", dict).timingOut(after: 1) {data in
            if let object = data[0] as? [String: Any] {
                let id = object["id"] as? Int
                let message = object["message"] as? String
                let to = object["to_user_id"] as? Int
                let from = object["from_user_id"] as? Int
                let time = object["updated_at"] as? String
                let model = ChatMessageResponseModel(id: id, message: message, from: from, to: to, time: time)
                NotificationCenter.default.post(name: Notification.Name("SendMessage"), object: model)
            }
        }
        
    }
    
   
    func joinRoom(id: Int) {
        let dict: [String: Any] = ["user_id":id]
        socket.emit("joinRoom", dict)
    }
    
    func leaveRoom(id: Int) {
        let dict: [String: Any] = ["user_id":id]
        socket.emit("leaveRoom", dict)
    }

    private func listenForOtherMessages() {
       //On success of connection
       socket.off("connect_error")
       socket.on("connect_error") { data, ack in
           print("error In Socket")
       }
        
       socket.off("connecting")
       socket.on("connecting") { data, ack in
           print("Connecting Socket")
       }
        
       socket.off("reconnecting")
       socket.on("reconnecting") { data, ack in
           print("Socket Reconnecting")
       }
       
       socket.off("connect")
       socket.on("connect") { data, ack in print(data)
           print("Connected")
       }
      
       socket.off("disconnect")
       socket.on("disconnect") { data, ack in
           print("Dissconnected")
           print(data)
           self.socket.removeAllHandlers()
       }
   
       socket.off("disconnected")
       socket.on("disconnected") { data, ack in
           print("Socket Connected")
       }
        
        socket.off("typing_start")
        socket.on("typing_start") { data, ack in
            print("typing_start")
            print(data)
        }
        
        socket.off("typing_end")
        socket.on("typing_end") { data, ack in
            print("typing_end")
            print(data)
        }
        
        self.recieveMsgFromUser()
   }
    
    private func recieveMsgFromUser() {
        socket.off("receiveMessage")
        socket.on("receiveMessage") { data, ack in
            if let payload = data[0] as? [String: Any] {
                if let info = payload["data"] as? [String: Any] {
                    let id = info["id"] as? Int
                    let message = info["message"] as? String
                    let to = info["to_user_id"] as? Int
                    let from = info["from_user_id"] as? Int
                    let time = info["updated_at"] as? String
                    let model = ChatMessageResponseModel(id: id, message: message, from: from, to: to, time: time)
                    NotificationCenter.default.post(name: Notification.Name("RecieveMessage"), object: model)
                    NotificationCenter.default.post(name: Notification.Name("LoadChatList"),object: nil)
                }
            }
            ack.with("I recieve msg")
        }
    }
    
    func readMessages(to: Int,from: Int) {
        let dict: [String: Any] = ["to_user_id": to, "from_user_id": from]
        socket.emit("readMessages", dict) {
            print("readMessages")
        }
        
    }
    
    func typingMessage(to: Int) {
        let dict: [String: Any] = ["to_user_id": to]
        socket.emit("typing_start", dict) {
            print("typingMessage")
        }
    }
    
    func typingEndMessage(to: Int) {
        let dict: [String: Any] = ["to_user_id": to]
        socket.emit("typing_end", dict) {
            print("typingEndMessage")
        }
    }
   
}
*/
