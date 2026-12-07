// Configuration file for WeChat iPad Login Simulator

// Device and environment configuration
const config = {
    // Device specifications
    device: {
        model: 'iPhone 14 Pro Max',
        osVersion: '16.2',
        jailbreakTool: 'Dopamine',
        isJailbroken: true
    },
    
    // Target platform
    targetPlatform: {
        type: 'iPad',
        orientation: 'landscape',
        resolution: '1024x768',
        touchSupport: true
    },
    
    // WeChat settings
    wechat: {
        version: 'latest',
        serverUrl: 'https://wx.qq.com',
        loginEndpoint: '/login',
        tokenExpiry: 3600, // in seconds
        maxRetries: 3
    },
    
    // Security settings
    security: {
        encryption: 'AES-256',
        tokenStorage: 'secure',
        sslEnabled: true
    },
    
    // Simulation settings
    simulation: {
        enableLogging: true,
        mockAuthentication: true,
        simulateNetworkDelay: true,
        networkDelayMs: 1000
    }
};

// Export the configuration
module.exports = config;
