// SPDX-License-Identifier: MIT
pragma solidity ^0.8.23;

import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/utils/cryptography/ECDSA.sol";
import "@openzeppelin/contracts/utils/cryptography/MessageHashUtils.sol";
import "@openzeppelin/contracts/utils/Pausable.sol";

/**
 * @title The Hypelets NFT Contract
 * @notice Farcaster FID-based NFT (1 mint per FID).
 * Metadata is stored off-chain.
 */
contract Hypelets is ERC721, ERC721URIStorage, Ownable, Pausable {
    
    address public verifierAddress;
    bool public updatesFrozen;
    uint256 public mintPrice;
    uint256 public constant MAX_SUPPLY = 4200;
    uint256 private _currentSupply;

    constructor() ERC721("The Hypelets", "HYPL") Ownable(msg.sender) {
        mintPrice = 0.033 ether;
    }

    // --- Owner-Only Admin Functions ---

    /**
     * @notice Sets the ETH price required for minting.
     * @dev Can only be called by the owner and before updates are frozen.
     */
    function setMintPrice(uint256 _mintPrice) external onlyOwner { 
        require(!updatesFrozen, "Updates are frozen");
        mintPrice = _mintPrice;
    }

    /**
     * @notice Sets the backend server wallet address used for signature verification.
     * @dev Can only be called by the owner and before updates are frozen.
     */
    function setVerifierAddress(address _verifierAddress) external onlyOwner {
        require(!updatesFrozen, "Updates are frozen");
        verifierAddress = _verifierAddress;
    }

    /**
     * @notice Pauses or unpauses the main minting function.
     * @dev Can only be called by the owner.
     */
    function setPaused(bool _paused) external onlyOwner {
        if (_paused) { _pause(); } else { _unpause(); }
    }

    /**
     * @notice Permanently freezes contract settings (price, verifier) from being changed.
     * @dev This is an irreversible action. Can only be called by the owner.
     */
    function freezeUpdates() external onlyOwner { updatesFrozen = true; }

    // --- Main Minting Function ---

    /**
     * @notice Mints a new NFT to the caller.
     * @param inputFid The user's Farcaster FID, which will be used as the Token ID.
     * @param _tokenURI The IPFS URL of the metadata JSON file (BUKAN gambar).
     * @param signature The EIP-191 signature from the verifier.
     */
    function mint(uint256 inputFid, string memory _tokenURI, bytes memory signature) 
        external 
        payable 
        whenNotPaused 
    {
        require(_currentSupply < MAX_SUPPLY, "Max supply reached");

        require(bytes(_tokenURI).length > 0, "Metadata URI cannot be empty");
        require(verifierAddress != address(0), "Verifier not set");
        require(msg.value >= mintPrice, "Insufficient payment");
        
        require(_verifySignature(msg.sender, inputFid, _tokenURI, signature), "Invalid signature");
        
        require(_ownerOf(inputFid) == address(0), "Token already minted for this FID");

        _currentSupply++;
        _safeMint(msg.sender, inputFid);
        _setTokenURI(inputFid, _tokenURI);
    }

    // --- View Functions ---

    /**
     * @notice Checks if a token exists for a given FID (Token ID).
     */
    function tokenMinted(uint256 tokenId) public view returns (bool) {
        return _ownerOf(tokenId) != address(0);
    }

    /**
     * @notice Returns the metadata URI for a given token.
     * @dev Overrides ERC721URIStorage.
     */
    function tokenURI(uint256 tokenId) 
        public 
        view 
        override(ERC721, ERC721URIStorage) 
        returns (string memory) 
    {
        require(_ownerOf(tokenId) != address(0), "Token does not exist");
        return super.tokenURI(tokenId);
    }

    // --- Internal & Utility Functions ---

    function _verifySignature(address minter, uint256 tokenId, string memory uri, bytes memory signature) 
        internal 
        view 
        returns (bool) 
    {
        bytes32 messageHash = keccak256(abi.encodePacked(minter, "HYPL", tokenId, uri));
        bytes32 ethSignedMessageHash = MessageHashUtils.toEthSignedMessageHash(messageHash);
        address recoveredSigner = ECDSA.recover(ethSignedMessageHash, signature);
        return recoveredSigner == verifierAddress;
    }

    /**
     * @notice Allows owner to update a token URI if needed.
     */
    function updateTokenUrl(uint256 tokenId, string memory uri) external onlyOwner {
        require(_ownerOf(tokenId) != address(0), "Token does not exist");
        _setTokenURI(tokenId, uri);
    }

    /**
     * @notice Withdraws accumulated ETH (from mint fees) to the contract owner.
     */
    function withdrawFunds() external onlyOwner {
        (bool success, ) = msg.sender.call{value: address(this).balance}("");
        require(success, "Transfer failed");
    }

    /**
     * @notice Withdraws any ERC20 tokens accidentally sent to this contract.
     */
    function withdrawERC20(IERC20 token) external onlyOwner {
        uint256 balance = token.balanceOf(address(this));
        require(balance > 0, "No tokens to withdraw");
        (bool success) = token.transfer(msg.sender, balance);
        require(success, "ERC20 transfer failed");
    }

    // --- Required Overrides ---

    /**
     * @dev See {IERC165-supportsInterface}.
     */
    function supportsInterface(bytes4 interfaceId) 
        public 
        view 
        override(ERC721, ERC721URIStorage) 
        returns (bool) 
    {
        return super.supportsInterface(interfaceId);
    }
}