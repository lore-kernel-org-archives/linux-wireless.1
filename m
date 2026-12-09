Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796785977;
	b=hSOatrejMJzWzOqqtrUk1Z/gw6iwgZq9dE/qMDiYKEd7s1VCUpL/J4ZVCEH1Q5gGPBrb
	 qHbw8LN3JDzZOto+d5NZ+JkfoLW66lKN0oa9Bu5h1k65FMuOLImYmb1+RxkUiqDfO2cJ/
	 J45mnMDe4enjWcrLVfyBlAJt6cTyW+h4bVcv1Ev0vB2Y9HqzEVnZPmRWhEnqZ3wPH5VF0
	 XvOMHnquqsCDxLoDZdsXf2ToRwfZM/ik+fJg6ziHBZpLiwkWVt4pt3/+UpPRK0d3fPEFl
	 n+6z2IMyY3wZU871eh5za45Qj4vKQ8sCEthx/LBxvmJL/qTGxjLl7BfpruaL+h3pMiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785977;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=hAfuUofwRY0NNtuk6WOSsWgeppzlC4kUhDH6LpZagqk=;
	b=2m8I/v7sgIwfiBS6Rs+CP2kNn2VwBiYlHGJ5/RSmSHqZ5z6JuskPE8A1q5dDsnDh/cKi
	 XHf+jzZpx3xP1ImNKUByoKTicSZi+9jz0XmhdENGUUQxRDW2ojSv3iAd08cP10RUBgkj3
	 RsIKpwzUxUd/BHx4CcjRfm6+V7/bHWgPZk6/yQl3pqa20r05ERpgVvgdogcLJYizhjH02
	 zybMVfLe8UyFE1TMd/W9TP5hUyQQT/luTewfvjtZ8m3HrftuWrCn+bahItUgSuMV7xJmi
	 Eed42Lj6J3T/Plh2UlTz1K5TPamtSV2tikT40vgqeLLJyfH1K0xJhqkNIy4GMikXmdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ObxhSUQV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.52
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013052.outbound.protection.outlook.com [40.107.162.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0447606A31D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 03:12:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0447606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ObxhSUQV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bnKRbOpamLdqaYYd3esSdzqhIam5eI7pYETUcWnPM+ZSglowZDUWaDrJ+kNPJcvzGWMhXuodcURM27D1WJpQX2XaR950J+ct0zckj4H5T744hhziehuT5W0OfxWeyF2ERsjzgAfJvS1WkEhxycBAKGiKfLVZTGF6qYnd2dVPrZmg4X/1wQPu4w7pF4EZqZh6BoN77s1RPdZOzuoxBTQSVodUciqOSd9nYhDEnPOE1E8q8i/FuhLLcVk823YNYlQBsD6NsxrepeJjtBZLbXY3t90xWtBgLqxD2UW45OOZoQIfsMPc6U9ZNi6/jwm4tkGfR0GdYt/jjORSj6aDlywY7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hAfuUofwRY0NNtuk6WOSsWgeppzlC4kUhDH6LpZagqk=;
 b=d9I7nU0i5rRPnHk2/C4PVuiTikkteVIrBfABhUPlNhhpVm1Qmmb11ZK+/vahCCWcL+C7jmNDBksoln0K8PmuJXzu3dgPZQE21h/JJYULvjvxIJwNANu5Lo4JiE6m2qimh3m3EAhJDahm5A+ypsIGPbt4ojYOYVIdsKV2Tg05DqSO1PWM4I48xqmkk6QbKOTeU7LXvwBUEbfiZwA0v9BIfYNhvy+C2mPyvZsnB4Ln9mft5XX0El5EvXU8fCc3LRu2nUpZlAZdZv6tL5ypk2vbNxUNPm32jukbEaeQeOrkPMMVzeBuNQ5KDEuhY5IPLmaLpZkZtv76RChgSPQMHoJR2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hAfuUofwRY0NNtuk6WOSsWgeppzlC4kUhDH6LpZagqk=;
 b=ObxhSUQVFwN4ntX4uGaWz21KjNGtLP7wjzuACq0AeIEq4lThshW6ehVk0tUFmz3cgfSTxdoRp2MLZc32OEldHtOnMc32vtlXroc0/R2P1n72zbxa0DnMespsBxg/ZIfFVQWuhWwsvyT0xILVwCEcSWco5VcfU6jHdc145DCz7xOlbtXXl5Jkp1rHMFBK8Pptr8meH6gg+nzp/XD2CLgt7jPm+pOB7U3Kmd9JMJ6oLKcz3VnerOQG2U2Y/qikJrFxm7Hgy8b93s2z2PoW6ZxL6bEKU2I4yjBLBNf59vmfl1leud67mgCDBiagB8kUANzX6Ry78Ac1vLk7BIUZO9fj2g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com (2603:10a6:800:1af::22)
 by MA9PR04MB991951.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 03:12:53 +0000
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859]) by VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 03:12:53 +0000
From: jeff.chen_1@oss.nxp.com
To: linux-wireless@vger.kernel.org
Cc: johannes@sipsolutions.net,
	francesco@dolcini.it,
	Jeff Chen <jeff.chen_1@nxp.com>
Subject: [PATCH wireless-next 1/3] wifi: nxpwifi: add RF test mode support
Date: Wed,  9 Dec 2026 11:10:59 +0800
Message-Id: <20261209031101.4062113-2-jeff.chen_1@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209031101.4062113-1-jeff.chen_1@oss.nxp.com>
References: <20261209031101.4062113-1-jeff.chen_1@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0019.apcprd02.prod.outlook.com
 (2603:1096:4:195::13) To VE1PR04MB7280.eurprd04.prod.outlook.com
 (2603:10a6:800:1af::22)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VE1PR04MB7280:EE_|MA9PR04MB991951:EE_
X-MS-PublicTrafficType: Email
client-request-id: d7fa8d28-d75e-4a81-b50c-8c69d9a21b63
request-id: 9f791978-e488-4f52-cd4f-08df55a25057
X-MS-Office365-Filtering-Correlation-Id: 9f791978-e488-4f52-cd4f-08df55a25057
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|366016|376014|23010399003|10067099003|56012099006|261102123227099003|261026140227099003|261022105027099003|261026121527099003|261022075727099003|261028144727099003|261021121427099003|18002099003|261009223027099003|10086099003|261009221227099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	LmHpy5LzYR5b4TGPKFFeR8EpdZLnrhXqn+3BgM4y5D31kTIQ86ErGdQKd3QviWwaASg/by+N9O9LFoIFhIdRA2TxyotiB3+6XsdTIbuMJWHd0pkuOq8b8b/wiFf232xOBLt2K67O7jcqVeEp4a+qJEEMbf8L1BOkTUMTEdegNoF2KkcpPeTDzsAcm+GPP1BO1zPUqI7HL/f/TTO64dTCHdphhgJz7f8WpfbEKi6EKAru7mfgi9/BljmdomCyg8mbNgbvDiy+L7X0ajDdSnWjlmN5mrBR6LgMoTU+0Gm5M8kje/P2N4d/bI1jzezWkOHPR+is4bHn2pYs42P9qWzPn54vtKU+DM0Y4KsPmg14s6QZ8ZThVq0rC4N87pf0qSpKD78nUxs3OOvmmtPjGdRsSHKgPbJ92qSwukf5T43dFshnd09cLuDqjiFcqfN/2++CiEbzAsrkYaNg+2HsCIfFxpxVE3OFtNSjYmilikTvY9m7AC2iuKlhkOVLUgzvHjXDp37KLbBelg4VI3QO5JzHROzHrPC7Lwf+7c7s4FoD6BDHuinowuod3soJtOFWeS/oviH0Cqfsg7P6YdxdeSesmoE30Lr0+HCZgeywZTWABT1m1vSA+VeNUeFBP05G4bqAihnwqYTN+94ho54gGQEJBQBMx27WpsX656+Uq4iLNwg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(366016)(376014)(23010399003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261022105027099003)(261026121527099003)(261022075727099003)(261028144727099003)(261021121427099003)(18002099003)(261009223027099003)(10086099003)(261009221227099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?S1q+dSWNIpT6zblw5qZjumEnvg7IyxQvUfJ4C2DBggt/wHO3K7ugvSde0GbP?=
 =?us-ascii?Q?gYj/yfOi2snKjcG/ffDgVFF182SQnDPLwTt/KSQ4ZAVSi8LLnsM52uTvOYI6?=
 =?us-ascii?Q?wPICWN8Sy6dXh+3zpSsaY0DkscxzJYh5hHShdAML3fir2PvvnWXhDPeLap+T?=
 =?us-ascii?Q?qUQOjDXbaUyufIlwJ/qV80HfI2mElmF+KSam8NMSWg9O1UdQlOeWt/LC35oN?=
 =?us-ascii?Q?Rk+skouXlKW4vydOOoqihw0c5Np3W2jdZ2uu5fnnB6DAZov0dIcxcOlBuz/P?=
 =?us-ascii?Q?WEgqmq8h5Knu6yr4qPUdLi5oKBwdLfd29wwiep+sk67djlImHpwnCY9MM34a?=
 =?us-ascii?Q?7ponDDq+5a3GxLf5qL3alJq9MuPsABRWp/eb7ccCskJot3tpCBrgU2vfkFnl?=
 =?us-ascii?Q?fgCEtWI5oayGFSojJy9FmpCpmlenaT9WtlLyI7oEIVCOzPVxoA+79plPljVO?=
 =?us-ascii?Q?1IXDkyqPZo0wak5LhYMgukcbdDfLdjfvzxNJ9/AnclepksbvRpdOJaANNNOT?=
 =?us-ascii?Q?xQCu319eFIyzUO3Rh9286fPSWTB4zneqvAjRW40n1iahZa3OmTjmV93erPCO?=
 =?us-ascii?Q?6sg70rOD+uUfl+YcgqXzOF6xoIwWEiLUiuvDRzaR7AdWOIRthhRl2Up5Gcn9?=
 =?us-ascii?Q?NEGReKSuoRA6HMifUtXEbcvmzNySDlT9v9A6zWb/iCR4417hlRkaA9SIu1W5?=
 =?us-ascii?Q?26OO6XXTHI2oJxDSI+Ito4eXnS6boMEiQaudFKMgDDeag9ObAvsdUuxtaKMg?=
 =?us-ascii?Q?KSOJK7kTOIEHGvSbbiwbrSSDrNMS7vqAWr6TFN2guK5Jk+4cepnA46aNgPwd?=
 =?us-ascii?Q?T3JEVfrQYokU/JzwyCR60pusqof881Jz1pnSTmvQTCpIk3viIlUndpjfwfcx?=
 =?us-ascii?Q?/WNIb6kj4RZ4JHkRJkDR7DgVT8o0S4VY64tiSk6Kfz/7VQlN+uBhp8HBzPT2?=
 =?us-ascii?Q?CWlfCBrU8ZUdRq3VMOMxCVuhotKaq3tu+DQlupIlkAPlmJIK/Wd9B5m8K1Df?=
 =?us-ascii?Q?CUqz1LwTA5l+5ZypgVTBXCGtsIQ6/vFZkkEI1AeNGlCJnDcrF1CB3Hlj3EjG?=
 =?us-ascii?Q?/T0RlhpIHXpcbqyuM47qevugBWxx8Sx8faMCefJ5cQf8Zl68kPy18mq5swdh?=
 =?us-ascii?Q?qvV08MV1nTf/YbcEDx0YDWE58wgsmTRkkmrI0Rn/Bk3FeqgqIgQ078TUnh/5?=
 =?us-ascii?Q?jyeeeAEf/0UtCNDoC+pAQF8vTVoUZDLZH3T6dhoduvorEI2j6tkMOkUNQNAp?=
 =?us-ascii?Q?ZdBEqv0e9Td/kek+khmjO1yzCozSk8q7i0mHAXjJVvmRpCaIjc5mhrqxbKS2?=
 =?us-ascii?Q?Whk/ZXOX44kqS7igjctnv7YgwzfPJhKeRPfhf3DAXgIQ+obUFh++i9Mblpla?=
 =?us-ascii?Q?2ReniP8YIUO2O3zjPGZ4G+rdkDHFiPGonCbDgmyB2ax8MNV5lQ8csWvr7Pjf?=
 =?us-ascii?Q?gO9myLGcPmtOGqLEHxOS/VpUQHcOy2WqyKL+I9EKGlLt8cpfNCXDhhJIDjUR?=
 =?us-ascii?Q?0KCiCrQbR5TSnn2NyTMmIzsyb+gmY2oi+k/F1BZ9Rae8jCfmiKSX8Jq6vYZO?=
 =?us-ascii?Q?aSEeTtlD2L1E0a5dO90nXc89hAmcO3fQ6W3Iu3cXI8GIGXmS/bxrAkauPijs?=
 =?us-ascii?Q?Ua6bpT6C8MH9EIlsxzT0OYN+IOaUUvZ39Yse2kJIBQGGZa7OC4PxuH/i2So/?=
 =?us-ascii?Q?udxJmUnt6MNakSIcGredrRxGqPGqhvaHUhnyXzfETiaTU9/XZZ9Moawf48Fr?=
 =?us-ascii?Q?mjmxClXxfmQ57IADvip/Z1xpRb39k1i6zQz5nYZzF/xoTjpVL01b?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f791978-e488-4f52-cd4f-08df55a25057
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7280.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 03:12:53.2940
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nv53tPGThawUbSqZ3+RkNikrH1PuFuPp/Q9wR1tRp84a6rKj1o3QtzbcoW/3Y6BhIyhQhvZgvRxbqTk/U2/ac4qyCPorjSLXId/pS1QOBAvVhMLl+vwV3wwtf1NQ3EiJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA9PR04MB991951

From: Jeff Chen <jeff.chen_1@nxp.com>

Add a debugfs file for the firmware manufacturing (MFG) command,
HOST_CMD_MFG_COMMAND, which is used for RF characterization and
production line testing:

  /sys/kernel/debug/nxpwifi/<iface>/rf_test

Each write to the file is one command. This patch adds the commands to
enter and leave RF test mode and the basic radio controls:

  rf_test_mode <0|1>
  tx_antenna <ant>
  rx_antenna <ant>
  radio_mode <mode0> <mode1>
  band <band>
  bw <bw>
  channel <channel>
  tx_power <dBm|-1> <modulation> <path>
  get_and_reset_per

All commands except rf_test_mode return -EPERM while RF test mode is
off. Entering RF test mode returns -EBUSY while any interface is
connected or has a started BSS. Reading the file shows the settings
that the firmware accepted and the RX packet counters from the last
get_and_reset_per.

The state is kept per adapter and is protected by a mutex, because the
firmware state is per adapter and debugfs writes can run in parallel.
A firmware error code in the response is returned to user space as
-EIO.

Signed-off-by: Jeff Chen <jeff.chen_1@nxp.com>
---
 drivers/net/wireless/nxp/nxpwifi/cfg.h     |  53 ++++
 drivers/net/wireless/nxp/nxpwifi/debugfs.c | 347 +++++++++++++++++++++
 drivers/net/wireless/nxp/nxpwifi/fw.h      |  19 ++
 drivers/net/wireless/nxp/nxpwifi/init.c    |   1 +
 drivers/net/wireless/nxp/nxpwifi/main.h    |   3 +
 drivers/net/wireless/nxp/nxpwifi/sta_cmd.c |  88 ++++++
 6 files changed, 511 insertions(+)

diff --git a/drivers/net/wireless/nxp/nxpwifi/cfg.h b/drivers/net/wireless/nxp/nxpwifi/cfg.h
index 5e0f1a6b5702..454d888a5777 100644
--- a/drivers/net/wireless/nxp/nxpwifi/cfg.h
+++ b/drivers/net/wireless/nxp/nxpwifi/cfg.h
@@ -1019,4 +1019,57 @@ struct nxpwifi_twt_cfg {
 		struct nxpwifi_btwt_ap_config btwt_ap_config;
 	} param;
 };
+
+/* RF test mode (manufacturing) support, HOST_CMD_MFG_COMMAND */
+enum nxpwifi_mfg_cmd_id {
+	MFG_CMD_UNSET_TEST_MODE		= 0x0000,
+	MFG_CMD_SET_TEST_MODE		= 0x0001,
+	MFG_CMD_TX_ANT			= 0x1004,
+	MFG_CMD_RX_ANT			= 0x1005,
+	MFG_CMD_RF_CHAN			= 0x100a,
+	MFG_CMD_CLR_RX_ERR		= 0x1010,
+	MFG_CMD_RFPWR			= 0x1033,
+	MFG_CMD_RF_BAND_AG		= 0x1034,
+	MFG_CMD_RF_CHANNELBW		= 0x1044,
+	MFG_CMD_RADIO_MODE_CFG		= 0x1211,
+};
+
+/* TX power in dBm, or -1 for the firmware default TX power */
+#define NXPWIFI_MFG_TX_POWER_DEFAULT	(-1)
+#define NXPWIFI_MFG_TX_POWER_MAX	24
+
+struct nxpwifi_mfg_generic {
+	u32 data1;
+	u32 data2;
+	u32 data3;
+};
+
+/* Request and response of one HOST_CMD_MFG_COMMAND */
+struct nxpwifi_mfg_cmd {
+	u32 mfg_cmd;
+	u16 action;
+	u32 error;
+	union {
+		/* more parameter layouts are added with more commands */
+		struct nxpwifi_mfg_generic generic;
+	} param;
+};
+
+/* RF test mode settings last accepted by the firmware */
+struct nxpwifi_mfg_state {
+	bool rf_test_mode;
+	u32 tx_ant;
+	u32 rx_ant;
+	u32 radio_mode[2];
+	u32 channel;
+	u32 band;
+	u32 bw;
+	s32 tx_power;
+	u32 tx_mod;
+	u32 tx_path;
+	u32 rx_tot_pkt_count;
+	u32 rx_mcast_bcast_count;
+	u32 rx_pkt_fcs_error;
+};
+
 #endif /* !_NXPWIFI_CFG_H_ */
diff --git a/drivers/net/wireless/nxp/nxpwifi/debugfs.c b/drivers/net/wireless/nxp/nxpwifi/debugfs.c
index 37a69f31755d..4ce03f2a6d21 100644
--- a/drivers/net/wireless/nxp/nxpwifi/debugfs.c
+++ b/drivers/net/wireless/nxp/nxpwifi/debugfs.c
@@ -6,6 +6,7 @@
  */
 
 #include <linux/debugfs.h>
+#include <linux/seq_file.h>
 #include <linux/string_choices.h>
 
 #include "main.h"
@@ -1001,6 +1002,350 @@ nxpwifi_twt_information_write(struct file *file, const char __user *ubuf,
 	return ret;
 }
 
+/*
+ * RF test mode
+ *
+ * The "rf_test" file drives the firmware manufacturing (MFG) commands used
+ * for RF characterization and production test. Each write is one command:
+ *
+ *   rf_test_mode <0|1>
+ *   tx_antenna <ant>
+ *   rx_antenna <ant>
+ *   radio_mode <mode0> <mode1>
+ *   band <band>
+ *   bw <bw>
+ *   channel <channel>
+ *   tx_power <dBm|-1> <modulation> <path>
+ *   get_and_reset_per
+ *
+ * "key=value" is accepted as well as "key value". All commands except
+ * rf_test_mode are rejected while RF test mode is off. Normal operation
+ * is not possible in RF test mode. Reading the file shows the current
+ * settings.
+ */
+
+/* Return the arguments if @line starts with the command @kw, else NULL */
+static char *nxpwifi_mfg_match(char *line, const char *kw)
+{
+	size_t len = strlen(kw);
+
+	if (strncmp(line, kw, len))
+		return NULL;
+
+	line += len;
+
+	if (*line == '=')
+		line++;
+	else if (*line && !isspace(*line))
+		return NULL;
+
+	return skip_spaces(line);
+}
+
+static int nxpwifi_mfg_send(struct nxpwifi_private *priv,
+			    struct nxpwifi_mfg_cmd *cmd)
+{
+	return nxpwifi_send_cmd(priv, HOST_CMD_MFG_COMMAND, HOST_ACT_GEN_SET,
+				0, cmd, true);
+}
+
+static int nxpwifi_mfg_test_mode(struct nxpwifi_private *priv, char *args,
+				 struct nxpwifi_mfg_cmd *cmd)
+{
+	struct nxpwifi_adapter *adapter = priv->adapter;
+	bool enable;
+	int ret;
+
+	if (kstrtobool(args, &enable))
+		return -EINVAL;
+
+	/* RF test mode cannot coexist with a connection or a started BSS */
+	if (enable && nxpwifi_is_any_intf_active(priv))
+		return -EBUSY;
+
+	cmd->mfg_cmd = enable ? MFG_CMD_SET_TEST_MODE :
+				MFG_CMD_UNSET_TEST_MODE;
+	ret = nxpwifi_mfg_send(priv, cmd);
+
+	if (ret)
+		return ret;
+
+	memset(&adapter->mfg, 0, sizeof(adapter->mfg));
+	adapter->mfg.rf_test_mode = enable;
+
+	return 0;
+}
+
+/* Send a command that takes one value and save the value on success */
+static int nxpwifi_mfg_send_u32(struct nxpwifi_private *priv, char *args,
+				struct nxpwifi_mfg_cmd *cmd, u32 mfg_cmd,
+				u32 *val)
+{
+	int ret;
+
+	if (kstrtou32(args, 0, &cmd->param.generic.data1))
+		return -EINVAL;
+
+	cmd->mfg_cmd = mfg_cmd;
+	ret = nxpwifi_mfg_send(priv, cmd);
+
+	if (!ret)
+		*val = cmd->param.generic.data1;
+
+	return ret;
+}
+
+static int nxpwifi_mfg_tx_ant(struct nxpwifi_private *priv, char *args,
+			      struct nxpwifi_mfg_cmd *cmd)
+{
+	return nxpwifi_mfg_send_u32(priv, args, cmd, MFG_CMD_TX_ANT,
+				    &priv->adapter->mfg.tx_ant);
+}
+
+static int nxpwifi_mfg_rx_ant(struct nxpwifi_private *priv, char *args,
+			      struct nxpwifi_mfg_cmd *cmd)
+{
+	return nxpwifi_mfg_send_u32(priv, args, cmd, MFG_CMD_RX_ANT,
+				    &priv->adapter->mfg.rx_ant);
+}
+
+static int nxpwifi_mfg_band(struct nxpwifi_private *priv, char *args,
+			    struct nxpwifi_mfg_cmd *cmd)
+{
+	return nxpwifi_mfg_send_u32(priv, args, cmd, MFG_CMD_RF_BAND_AG,
+				    &priv->adapter->mfg.band);
+}
+
+static int nxpwifi_mfg_bw(struct nxpwifi_private *priv, char *args,
+			  struct nxpwifi_mfg_cmd *cmd)
+{
+	return nxpwifi_mfg_send_u32(priv, args, cmd, MFG_CMD_RF_CHANNELBW,
+				    &priv->adapter->mfg.bw);
+}
+
+static int nxpwifi_mfg_channel(struct nxpwifi_private *priv, char *args,
+			       struct nxpwifi_mfg_cmd *cmd)
+{
+	return nxpwifi_mfg_send_u32(priv, args, cmd, MFG_CMD_RF_CHAN,
+				    &priv->adapter->mfg.channel);
+}
+
+/*
+ * Parse up to @max space separated integers (decimal, or hex with "0x")
+ * from @args into @val. Each value must fit in 32 bits, signed or
+ * unsigned. Return the number of values or -EINVAL.
+ */
+static int nxpwifi_mfg_parse_ints(char *args, s64 *val, int max)
+{
+	char *tok;
+	int n = 0;
+
+	while ((tok = strsep(&args, " \t"))) {
+		if (!*tok)
+			continue;
+
+		if (n == max || kstrtos64(tok, 0, &val[n]) ||
+		    val[n] < S32_MIN || val[n] > U32_MAX)
+			return -EINVAL;
+
+		n++;
+	}
+
+	return n;
+}
+
+static int nxpwifi_mfg_radio_mode(struct nxpwifi_private *priv, char *args,
+				  struct nxpwifi_mfg_cmd *cmd)
+{
+	struct nxpwifi_mfg_state *mfg = &priv->adapter->mfg;
+	struct nxpwifi_mfg_generic *gen = &cmd->param.generic;
+	s64 v[2];
+	int ret;
+
+	if (nxpwifi_mfg_parse_ints(args, v, ARRAY_SIZE(v)) != 2 ||
+	    v[0] < 0 || v[1] < 0)
+		return -EINVAL;
+
+	gen->data1 = v[0];
+	gen->data2 = v[1];
+	cmd->mfg_cmd = MFG_CMD_RADIO_MODE_CFG;
+	ret = nxpwifi_mfg_send(priv, cmd);
+
+	if (ret)
+		return ret;
+
+	mfg->radio_mode[0] = gen->data1;
+	mfg->radio_mode[1] = gen->data2;
+
+	return 0;
+}
+
+static int nxpwifi_mfg_tx_power(struct nxpwifi_private *priv, char *args,
+				struct nxpwifi_mfg_cmd *cmd)
+{
+	struct nxpwifi_mfg_state *mfg = &priv->adapter->mfg;
+	struct nxpwifi_mfg_generic *gen = &cmd->param.generic;
+	s64 v[3];
+	int ret;
+
+	if (nxpwifi_mfg_parse_ints(args, v, ARRAY_SIZE(v)) != 3 ||
+	    v[1] < 0 || v[2] < 0)
+		return -EINVAL;
+
+	if (v[0] == NXPWIFI_MFG_TX_POWER_DEFAULT)
+		gen->data1 = U32_MAX;
+	else if (v[0] >= 0 && v[0] <= NXPWIFI_MFG_TX_POWER_MAX)
+		gen->data1 = v[0] * 16;	/* firmware uses 1/16 dBm units */
+	else
+		return -EINVAL;
+
+	gen->data2 = v[1];
+	gen->data3 = v[2];
+	cmd->mfg_cmd = MFG_CMD_RFPWR;
+	ret = nxpwifi_mfg_send(priv, cmd);
+
+	if (ret)
+		return ret;
+
+	mfg->tx_power = v[0];
+	mfg->tx_mod = v[1];
+	mfg->tx_path = v[2];
+
+	return 0;
+}
+
+static int nxpwifi_mfg_get_per(struct nxpwifi_private *priv, char *args,
+			       struct nxpwifi_mfg_cmd *cmd)
+{
+	struct nxpwifi_mfg_state *mfg = &priv->adapter->mfg;
+	int ret;
+
+	if (*args)
+		return -EINVAL;
+
+	cmd->mfg_cmd = MFG_CMD_CLR_RX_ERR;
+	ret = nxpwifi_mfg_send(priv, cmd);
+
+	if (ret)
+		return ret;
+
+	mfg->rx_tot_pkt_count = cmd->param.generic.data1;
+	mfg->rx_mcast_bcast_count = cmd->param.generic.data2;
+	mfg->rx_pkt_fcs_error = cmd->param.generic.data3;
+
+	return 0;
+}
+
+static const struct nxpwifi_mfg_op {
+	const char *name;
+	int (*handler)(struct nxpwifi_private *priv, char *args,
+		       struct nxpwifi_mfg_cmd *cmd);
+} nxpwifi_mfg_ops[] = {
+	{ "tx_antenna", nxpwifi_mfg_tx_ant },
+	{ "rx_antenna", nxpwifi_mfg_rx_ant },
+	{ "radio_mode", nxpwifi_mfg_radio_mode },
+	{ "band", nxpwifi_mfg_band },
+	{ "bw", nxpwifi_mfg_bw },
+	{ "channel", nxpwifi_mfg_channel },
+	{ "tx_power", nxpwifi_mfg_tx_power },
+	{ "get_and_reset_per", nxpwifi_mfg_get_per },
+};
+
+static ssize_t
+nxpwifi_rf_test_write(struct file *file, const char __user *ubuf,
+		      size_t count, loff_t *ppos)
+{
+	struct seq_file *s = file->private_data;
+	struct nxpwifi_private *priv = s->private;
+	struct nxpwifi_adapter *adapter = priv->adapter;
+	struct nxpwifi_mfg_cmd *cmd;
+	char *buf, *line, *args;
+	int i, ret = -EINVAL;
+
+	if (count >= PAGE_SIZE)
+		return -EINVAL;
+
+	buf = memdup_user_nul(ubuf, count);
+
+	if (IS_ERR(buf))
+		return PTR_ERR(buf);
+
+	cmd = kzalloc_obj(*cmd);
+
+	if (!cmd) {
+		ret = -ENOMEM;
+		goto out_free_buf;
+	}
+
+	cmd->action = HOST_ACT_GEN_SET;
+
+	line = strim(buf);
+	mutex_lock(&adapter->mfg_lock);
+
+	args = nxpwifi_mfg_match(line, "rf_test_mode");
+
+	if (args) {
+		ret = nxpwifi_mfg_test_mode(priv, args, cmd);
+		goto out_unlock;
+	}
+
+	for (i = 0; i < ARRAY_SIZE(nxpwifi_mfg_ops); i++) {
+		args = nxpwifi_mfg_match(line, nxpwifi_mfg_ops[i].name);
+
+		if (!args)
+			continue;
+
+		if (adapter->mfg.rf_test_mode)
+			ret = nxpwifi_mfg_ops[i].handler(priv, args, cmd);
+		else
+			ret = -EPERM;
+
+		break;
+	}
+
+out_unlock:
+	mutex_unlock(&adapter->mfg_lock);
+	kfree(cmd);
+out_free_buf:
+	kfree(buf);
+
+	return ret ? ret : count;
+}
+
+static int nxpwifi_rf_test_show(struct seq_file *s, void *data)
+{
+	struct nxpwifi_private *priv = s->private;
+	struct nxpwifi_adapter *adapter = priv->adapter;
+	const struct nxpwifi_mfg_state *mfg = &adapter->mfg;
+
+	mutex_lock(&adapter->mfg_lock);
+
+	seq_printf(s, "rf_test_mode=%u\n", mfg->rf_test_mode);
+
+	if (!mfg->rf_test_mode)
+		goto out;
+
+	seq_printf(s, "tx_antenna=%u\n", mfg->tx_ant);
+	seq_printf(s, "rx_antenna=%u\n", mfg->rx_ant);
+	seq_printf(s, "radio_mode=%u %u\n",
+		   mfg->radio_mode[0], mfg->radio_mode[1]);
+	seq_printf(s, "band=%u\n", mfg->band);
+	seq_printf(s, "bw=%u\n", mfg->bw);
+	seq_printf(s, "channel=%u\n", mfg->channel);
+	seq_printf(s, "tx_power=%d %u %u\n",
+		   mfg->tx_power, mfg->tx_mod, mfg->tx_path);
+	seq_printf(s, "rx_total_pkt_count=%u\n", mfg->rx_tot_pkt_count);
+	seq_printf(s, "rx_mcast_bcast_count=%u\n", mfg->rx_mcast_bcast_count);
+	seq_printf(s, "rx_fcs_error_count=%u\n", mfg->rx_pkt_fcs_error);
+
+out:
+	mutex_unlock(&adapter->mfg_lock);
+
+	return 0;
+}
+
+DEFINE_SHOW_STORE_ATTRIBUTE(nxpwifi_rf_test);
+
 #define NXPWIFI_DFS_ADD_FILE(name) debugfs_create_file(#name, 0644,     \
 				   priv->dfs_dev_dir, priv,             \
 				   &nxpwifi_dfs_##name##_fops)
@@ -1072,6 +1417,8 @@ nxpwifi_dev_debugfs_init(struct nxpwifi_private *priv)
 	NXPWIFI_DFS_ADD_FILE(twt_teardown);
 	NXPWIFI_DFS_ADD_FILE(twt_report);
 	NXPWIFI_DFS_ADD_FILE(twt_information);
+	debugfs_create_file("rf_test", 0600, priv->dfs_dev_dir, priv,
+			    &nxpwifi_rf_test_fops);
 }
 
 /* Remove per-netdev debugfs directory and files. */
diff --git a/drivers/net/wireless/nxp/nxpwifi/fw.h b/drivers/net/wireless/nxp/nxpwifi/fw.h
index 38efdb9e4fef..c3c1d3be4309 100644
--- a/drivers/net/wireless/nxp/nxpwifi/fw.h
+++ b/drivers/net/wireless/nxp/nxpwifi/fw.h
@@ -360,6 +360,7 @@ enum NXPWIFI_802_11_PRIVACY_FILTER {
 #define HOST_CMD_802_11_SUBSCRIBE_EVENT            0x0075
 #define HOST_CMD_802_11_TX_RATE_QUERY              0x007f
 #define HOST_CMD_MEM_ACCESS                        0x0086
+#define HOST_CMD_MFG_COMMAND                       0x0089
 #define HOST_CMD_CFG_DATA                          0x008f
 #define HOST_CMD_VERSION_EXT                       0x0097
 #define HOST_CMD_MEF_CFG                           0x009a
@@ -2390,6 +2391,23 @@ struct host_cmd_twt_cfg {
 	u8 val[];
 } __packed;
 
+struct host_cmd_mfg_generic {
+	__le32 data1;
+	__le32 data2;
+	__le32 data3;
+} __packed;
+
+struct host_cmd_ds_mfg_cmd {
+	__le32 mfg_cmd;
+	__le16 action;
+	__le16 device_id;
+	__le32 error;
+	union {
+		/* more parameter layouts are added with more commands */
+		struct host_cmd_mfg_generic generic;
+	} param;
+} __packed;
+
 struct host_cmd_ds_command {
 	__le16 command;
 	__le16 size;
@@ -2465,6 +2483,7 @@ struct host_cmd_ds_command {
 		struct host_cmd_ds_802_11_net_monitor net_mon;
 		struct host_cmd_twt_cfg twt_cfg;
 		struct host_cmd_ds_p2p_mode_cfg mode_cfg;
+		struct host_cmd_ds_mfg_cmd mfg_cmd;
 	} params;
 } __packed;
 
diff --git a/drivers/net/wireless/nxp/nxpwifi/init.c b/drivers/net/wireless/nxp/nxpwifi/init.c
index 6e03aac54694..23f3b6faad78 100644
--- a/drivers/net/wireless/nxp/nxpwifi/init.c
+++ b/drivers/net/wireless/nxp/nxpwifi/init.c
@@ -365,6 +365,7 @@ void nxpwifi_init_lock_list(struct nxpwifi_adapter *adapter)
 	spin_lock_init(&adapter->int_lock);
 	spin_lock_init(&adapter->nxpwifi_cmd_lock);
 	spin_lock_init(&adapter->queue_lock);
+	mutex_init(&adapter->mfg_lock);
 	for (i = 0; i < adapter->priv_num; i++) {
 		priv = adapter->priv[i];
 		spin_lock_init(&priv->wmm.ra_list_spinlock);
diff --git a/drivers/net/wireless/nxp/nxpwifi/main.h b/drivers/net/wireless/nxp/nxpwifi/main.h
index bb2b4c77ed91..f8881257ddf7 100644
--- a/drivers/net/wireless/nxp/nxpwifi/main.h
+++ b/drivers/net/wireless/nxp/nxpwifi/main.h
@@ -960,6 +960,9 @@ struct nxpwifi_adapter {
 	bool chandef_valid;
 	struct cfg80211_chan_def chandef;
 	atomic_t uap_count;
+	/* RF test mode state, protected by mfg_lock */
+	struct mutex mfg_lock;
+	struct nxpwifi_mfg_state mfg;
 };
 
 void nxpwifi_process_tx_queue(struct nxpwifi_adapter *adapter);
diff --git a/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c b/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c
index ab31b97efc98..fd1aa6ff11c3 100644
--- a/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c
+++ b/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c
@@ -3052,6 +3052,91 @@ nxpwifi_ret_sta_twt_cfg(struct nxpwifi_private *priv,
 	return nxpwifi_ret_twt_cfg(priv, resp, data_buf);
 }
 
+static void
+nxpwifi_mfg_build_generic(struct host_cmd_mfg_generic *cmd,
+			  const struct nxpwifi_mfg_generic *gen)
+{
+	cmd->data1 = cpu_to_le32(gen->data1);
+	cmd->data2 = cpu_to_le32(gen->data2);
+	cmd->data3 = cpu_to_le32(gen->data3);
+}
+
+static int
+nxpwifi_cmd_sta_mfg_cmd(struct nxpwifi_private *priv,
+			struct host_cmd_ds_command *cmd,
+			u16 cmd_no, void *data_buf,
+			u16 cmd_action, u32 cmd_type)
+{
+	struct host_cmd_ds_mfg_cmd *mfg = &cmd->params.mfg_cmd;
+	const struct nxpwifi_mfg_cmd *cfg = data_buf;
+	size_t len;
+
+	switch (cfg->mfg_cmd) {
+	case MFG_CMD_UNSET_TEST_MODE:
+	case MFG_CMD_SET_TEST_MODE:
+	case MFG_CMD_TX_ANT:
+	case MFG_CMD_RX_ANT:
+	case MFG_CMD_RF_CHAN:
+	case MFG_CMD_CLR_RX_ERR:
+	case MFG_CMD_RFPWR:
+	case MFG_CMD_RF_BAND_AG:
+	case MFG_CMD_RF_CHANNELBW:
+	case MFG_CMD_RADIO_MODE_CFG:
+		nxpwifi_mfg_build_generic(&mfg->param.generic,
+					  &cfg->param.generic);
+		len = sizeof(mfg->param.generic);
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	cmd->command = cpu_to_le16(HOST_CMD_MFG_COMMAND);
+	cmd->size = cpu_to_le16(S_DS_GEN +
+				offsetof(struct host_cmd_ds_mfg_cmd, param) +
+				len);
+	mfg->mfg_cmd = cpu_to_le32(cfg->mfg_cmd);
+	mfg->action = cpu_to_le16(cfg->action);
+
+	return 0;
+}
+
+static int
+nxpwifi_ret_sta_mfg_cmd(struct nxpwifi_private *priv,
+			struct host_cmd_ds_command *resp,
+			u16 cmdresp_no, void *data_buf)
+{
+	const struct host_cmd_ds_mfg_cmd *mfg = &resp->params.mfg_cmd;
+	struct nxpwifi_mfg_cmd *cfg = data_buf;
+	struct nxpwifi_mfg_generic *gen;
+
+	if (!cfg)
+		return 0;
+
+	gen = &cfg->param.generic;
+
+	cfg->error = le32_to_cpu(mfg->error);
+
+	if (cfg->error) {
+		nxpwifi_dbg(priv->adapter, ERROR,
+			    "MFG command %#x failed, error %#x\n",
+			    le32_to_cpu(mfg->mfg_cmd), cfg->error);
+		return -EIO;
+	}
+
+	switch (le32_to_cpu(mfg->mfg_cmd)) {
+	case MFG_CMD_CLR_RX_ERR:
+		/* RX packet counters, read and cleared by the firmware */
+		gen->data1 = le32_to_cpu(mfg->param.generic.data1);
+		gen->data2 = le32_to_cpu(mfg->param.generic.data2);
+		gen->data3 = le32_to_cpu(mfg->param.generic.data3);
+		break;
+	default:
+		break;
+	}
+
+	return 0;
+}
+
 static const struct nxpwifi_cmd_entry cmd_table_sta[] = {
 	{.cmd_no = HOST_CMD_GET_HW_SPEC,
 	.prepare_cmd = nxpwifi_cmd_sta_get_hw_spec,
@@ -3239,6 +3324,9 @@ static const struct nxpwifi_cmd_entry cmd_table_sta[] = {
 	{.cmd_no = HOST_CMD_TWT_CFG,
 	.prepare_cmd = nxpwifi_cmd_sta_twt_cfg,
 	.cmd_resp = nxpwifi_ret_sta_twt_cfg},
+	{.cmd_no = HOST_CMD_MFG_COMMAND,
+	.prepare_cmd = nxpwifi_cmd_sta_mfg_cmd,
+	.cmd_resp = nxpwifi_ret_sta_mfg_cmd},
 };
 
 /*
-- 
2.34.1

