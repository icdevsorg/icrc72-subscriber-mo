import ICRC72Service "service";

module {
  public type ReplayId = Nat;
  public type ReplayRegistration = {
    namespace : Text;
    range : (Nat, ?Nat);
    config : ICRC72Service.ICRC16Map;
    memo : ?Blob;
  };
  public type ReplayRegisterError = {
    #Unauthorized;
    #UnauthorizedSubscriber : { namespace : Text };
    #ImproperConfig : Text;
    #PaymentRequired : Text;
    #RangeTooLarge : Text;
    #GenericError : ICRC72Service.GenericError;
    #GenericBatchError : Text;
    #PublicationNotFound;
    #SubscriptionNotFound;
  };
  public type ReplayRegisterResult = ?{ #Ok : ReplayId; #Err : ReplayRegisterError };
  public type CancelReplayError = {
    #Unauthorized : Null;
    #NotFound : Null;
    #CannotCancel : Text;
    #GenericError : ICRC72Service.GenericError;
    #GenericBatchError : Text;
  };
  public type CancelReplayResult = ?{ #Ok : ReplayId; #Err : CancelReplayError };
  public type ReplayState = {
    #Pending;
    #Running;
    #Completed : Nat;
    #Canceled : Nat;
    #Errored : Text;
  };
  public type ReplayStatusUpdate = { replayId : ReplayId; status : ReplayState };
  public type ReplayStatusUpdateResult = { #Ok : Null; #Err : ICRC72Service.GenericError };
  public type ReplayStatus = {
    replayId : ReplayId;
    namespace : Text;
    initialConfig : ICRC72Service.ICRC16Map;
    filter : ?Text;
    skip : ?(Nat, Nat);
    stats : ICRC72Service.ICRC16Map;
    range : (Nat, ?Nat);
    status : ReplayState;
  };
  public type StatisticsFilter = ??[Text];
  public type ReplayQuerySlice = {
    #ByPublisher : Principal;
    #ByNamespace : Text;
    #BySubscriber : Principal;
    #ByBroadcaster : Principal;
    #ByReplayId : ReplayId;
  };
  public type ReplayFilter = { statistics : StatisticsFilter; slice : [ReplayQuerySlice] };
  public type Service = actor {
    icrc77_register_replay : ([ReplayRegistration]) -> async [ReplayRegisterResult];
    icrc77_cancel_replay : ([Nat]) -> async [CancelReplayResult];
    icrc77_replay_status : ([ReplayStatusUpdate]) -> async [ReplayStatusUpdateResult];
    icrc77_get_replays : ({ prev : ?Nat; take : ?Nat; filter : ?ReplayFilter }) -> async [ReplayStatus];
  };
};
