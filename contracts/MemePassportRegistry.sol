// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
contract MemePassportRegistry {
    struct Launch { bytes32 rulesCommitment; uint256 capBronze; uint256 capSilver; uint256 capGold; bool locked; }
    mapping(bytes32=>Launch) public launches;
    mapping(bytes32=>bool) public usedNullifiers;
    mapping(bytes32=>uint8) public passportTier;
    event RulesLocked(bytes32 indexed launchId, bytes32 commitment);
    event Claimed(bytes32 indexed launchId, bytes32 nullifier, uint8 tier, uint256 amount);
    function lockRules(bytes32 launchId, bytes32 commitment, uint256 b,uint256 s,uint256 g) external {
        require(!launches[launchId].locked,"locked");
        launches[launchId]=Launch(commitment,b,s,g,true);
        emit RulesLocked(launchId,commitment);
    }
    function setTier(bytes32 passportId,uint8 tier) external { require(tier>=1&&tier<=3,"tier"); passportTier[passportId]=tier; }
    function capFor(bytes32 launchId,uint8 tier) public view returns(uint256){
        Launch memory l=launches[launchId]; if(tier==1)return l.capBronze; if(tier==2)return l.capSilver; if(tier==3)return l.capGold; return 0;
    }
    function claim(bytes32 launchId,bytes32 passportId,bytes32 nullifier,uint256 amount) external {
        require(launches[launchId].locked,"not locked");
        require(!usedNullifiers[nullifier],"replay");
        uint8 tier=passportTier[passportId]; require(tier>0,"no tier");
        require(amount<=capFor(launchId,tier),"cap");
        usedNullifiers[nullifier]=true; emit Claimed(launchId,nullifier,tier,amount);
    }
    function verifyReveal(bytes32 commitment,string calldata data,string calldata salt) external pure returns(bool){
        return commitment==keccak256(abi.encodePacked(data,":",salt));
    }
}
