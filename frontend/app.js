// Connect to Ganache
const web3 = new Web3("http://127.0.0.1:7545");

// Your contract address
const contractAddress = "0x1187F46BD5aee0cbdb6b57fE47db666115F6f8ae";

// Load ABI
async function loadABI() {
  const response = await fetch("../build/contracts/Voting.json");
  const json = await response.json();
  return json.abi;
}

let contract;

(async () => {
  const abi = await loadABI();
  contract = new web3.eth.Contract(abi, contractAddress);
  console.log("Connected to contract (View Mode)");
})();

// Load candidates
async function loadResults() {
  const div = document.getElementById("results");
  div.innerHTML = "";

  const count = await contract.methods.candidatesCount().call();

  for (let i = 1; i <= count; i++) {
    const c = await contract.methods.getCandidate(i).call();

    div.innerHTML += `
      <div class="card">
        <div class="candidate-name">${c[1]}</div>
        <div class="candidate-data"><b>ID:</b> ${c[0]}</div>
        <div class="candidate-data"><b>Votes:</b> ${c[2]}</div>
      </div>
    `;
  }
}

// Show winners
async function showWinners() {
  const winners = await contract.methods.getWinners().call();
  const area = document.getElementById("winner");

  if (winners.length === 0) {
    area.style.display = "block";
    area.innerHTML = "No votes yet.";
    return;
  }

  area.style.display = "block";
  area.innerHTML = "Winner Candidate ID(s): " + winners.join(", ");
}
