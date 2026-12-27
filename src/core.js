const crypto=require("crypto");
const sha=s=>crypto.createHash("sha256").update(s).digest("hex");
function tierFor(ageDays,holdDays){ if(ageDays>=180&&holdDays>=30)return"Gold"; if(ageDays>=90&&holdDays>=14)return"Silver"; if(ageDays>=30&&holdDays>=7)return"Bronze"; return"None"; }
const caps={Bronze:100,Silver:250,Gold:500,None:0};
function commitment(data,salt){return sha(data+":"+salt)}
function nullifier(passport,launch){return sha(passport+":"+launch)}
class Registry{constructor(){this.used=new Set();this.rules=null}
 lockRules(r){if(this.rules)throw Error("locked");this.rules=r;this.rulesHash=sha(JSON.stringify(r))}
 claim(passport,launch,tier,amount){const n=nullifier(passport,launch);if(this.used.has(n))throw Error("replay");if(amount>caps[tier])throw Error("cap");this.used.add(n);return{tier,amount,nullifier:n,receipt:sha(n+tier+amount)}}}
module.exports={sha,tierFor,caps,commitment,nullifier,Registry};
