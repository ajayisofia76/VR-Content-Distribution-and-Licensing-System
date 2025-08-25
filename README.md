# VR Content Distribution and Licensing System

A comprehensive smart contract system for managing virtual reality content distribution, licensing, and quality assurance on the Stacks blockchain.

## Overview

This system provides a decentralized platform for VR content creators, distributors, and consumers to interact through smart contracts that handle:

- **Content Management**: Registration, quality verification, and metadata storage
- **Licensing**: Flexible licensing agreements with automated enforcement
- **Distribution**: Platform compatibility testing and distribution tracking
- **User Experience**: Feedback collection and performance monitoring
- **Hardware Compatibility**: Device compatibility verification and optimization

## Architecture

The system consists of five interconnected smart contracts:

1. **vr-content-registry.clar** - Core content registration and metadata management
2. **vr-licensing.clar** - Licensing agreement creation and enforcement
3. **vr-distribution.clar** - Platform distribution and compatibility testing
4. **vr-user-experience.clar** - User feedback and experience tracking
5. **vr-hardware-compatibility.clar** - Hardware compatibility and performance optimization

## Key Features

### Content Creation & Quality Verification
- Content registration with IPFS hash storage
- Quality score tracking and verification
- Creator reputation system
- Content categorization and tagging

### Platform Distribution
- Multi-platform compatibility testing
- Distribution status tracking
- Platform-specific optimization flags
- Automated deployment verification

### User Experience Tracking
- User rating and feedback collection
- Experience metrics aggregation
- Performance analytics
- Usage statistics

### Licensing Management
- Flexible licensing terms (commercial, personal, educational)
- Automated royalty distribution
- License expiration and renewal
- Usage rights enforcement

### Hardware Compatibility
- Device compatibility matrix
- Performance benchmarking
- Hardware requirement specifications
- Optimization recommendations

## Data Types

- **Content**: ID, creator, IPFS hash, quality score, category
- **License**: Type, price, duration, usage rights, royalty percentage
- **Distribution**: Platform compatibility, testing status, performance metrics
- **User Experience**: Ratings, feedback, usage statistics
- **Hardware Profile**: Device specs, compatibility scores, performance data

## Getting Started

1. Deploy contracts in order: registry → licensing → distribution → user-experience → hardware-compatibility
2. Register as a content creator or platform
3. Submit content for quality verification
4. Create licensing agreements
5. Distribute across compatible platforms
6. Monitor user experience and performance

## Testing

Run the complete test suite with Vitest:

\`\`\`bash
npm test
\`\`\`

Tests cover all contract functions, edge cases, and integration scenarios.
