// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract HabitTracker {
    struct HabitLog {
        uint256 timestamp;
        bytes32 dataHash;
        bool isGood;
    }

    mapping(address => HabitLog[]) private habitLogs;

    uint256 public constant REWARD_DAYS = 7;
    uint8 public constant MIN_GOOD_DAYS = 5;

    event RewardGiven(address indexed user, uint256 timestamp);

    function logHabit(bytes32 _dataHash, bool _isGood) external {
        habitLogs[msg.sender].push(
            HabitLog(block.timestamp, _dataHash, _isGood)
        );
    }

    function getGoodDaysInLastWeek(address user) public view returns (uint8 count) {
    uint256 currentTime = block.timestamp;   // ✅ FIXED
    uint256 pastLimit = currentTime - (REWARD_DAYS * 1 days);

    HabitLog[] storage logs = habitLogs[user];

    for (uint256 i = 0; i < logs.length; i++) {
        if (logs[i].timestamp >= pastLimit && logs[i].isGood) {
            count++;
        }
    }
}

    function claimReward() external {
        uint8 goodDays = getGoodDaysInLastWeek(msg.sender);
        require(goodDays >= MIN_GOOD_DAYS, "Not enough good days");

        emit RewardGiven(msg.sender, block.timestamp);
    }
}