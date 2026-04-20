// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SeedVerification {

    address public owner;

    constructor() {
        owner = msg.sender;
    }

    struct SeedBatch {
        string batchId;
        string seedType;
        uint productionDate;
        uint expiryDate;
        address producer;
    }

    mapping(string => SeedBatch) public batches;

    // Event untuk transparansi
    event BatchAdded(string batchId, string seedType, uint expiryDate);

    // Modifier hanya produsen
    modifier onlyOwner() {
        require(msg.sender == owner, "Not authorized");
        _;
    }

    // Input data benih
    function addBatch(
        string memory _batchId,
        string memory _seedType,
        uint _productionDate,
        uint _expiryDate
    ) public onlyOwner {

        batches[_batchId] = SeedBatch({
            batchId: _batchId,
            seedType: _seedType,
            productionDate: _productionDate,
            expiryDate: _expiryDate,
            producer: msg.sender
        });

        emit BatchAdded(_batchId, _seedType, _expiryDate);
    }

    // Cek apakah benih masih layak
    function checkValidity(string memory _batchId) public view returns (string memory) {
        SeedBatch memory batch = batches[_batchId];

        require(bytes(batch.batchId).length != 0, "Batch not found");

        if (block.timestamp <= batch.expiryDate) {
            return "VALID (Layak Tanam)";
        } else {
            return "EXPIRED (Tidak Layak)";
        }
    }

    // Ambil detail lengkap
    function getBatch(string memory _batchId) public view returns (
        string memory,
        string memory,
        uint,
        uint,
        address
    ) {
        SeedBatch memory batch = batches[_batchId];
        return (
            batch.batchId,
            batch.seedType,
            batch.productionDate,
            batch.expiryDate,
            batch.producer
        );
    }
}