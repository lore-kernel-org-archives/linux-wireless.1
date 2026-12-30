Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798599489;
	b=UGjnJmPFp3fr/hUF/VMwdWDoWrdysF9Z1vx8lqtRK73ZsgIdSZ1azumeAwv13kN8lAun
	 w93SjfzLMQnMoqSIehkJ2z0tk45yU41HC+6Ew5AA9FGi9shLkRR10udESYLClS4RSRF2O
	 rCexv/0C5rBIsghDGu9iyi0iUXpPvrSiyKEO1rYz46K7qWqIhJ5nS7tS0w6v+uAX96xi7
	 NFdy4yw44lmFEpFqnpwNol0guV5HtT+NwO42oNP4Wh/qIEItSgbqcD0hqB3DQOMSTORdg
	 j2M4Isq7R2um/+dgAcXmQpoPW4pSL51A1qIm7WUcRDLuvL3qASFDvHqlb8aUahlh+xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798599489;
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
	bh=ajh5t8xSwyqIF3wHXgujNqF1WD2wOyFhGd4cZpJnpjs=;
	b=lNJ2av0a+Hf13wBJ7VQdZ5Lt2b9TBSxN6mTQc/p0rOwJRlWNTGdTteoCm+WJyU4Z5cmS
	 CAEYYdinnSMxkz/dPD4T5dGbNm7tG2W4JHdcfqdwkAKieehdbwFlEGlbz+zUdvX6/d62N
	 mxjiv56E1PXSmJvVztYBVcl08fD7zyea4x254rQ8ehQohf8tHb5XAGHFdktYP9MiISIpm
	 XFOfz5eB8bAeGYthPtarpMg/gcuxuiU6dPRKGtQLL/ORQuu0AMOwOFcD3s06+D80WT2oQ
	 eDjx9RgR0seM/SFhYyYeUiALYVf/5U3pdqJFKekQEaDVHXyhvm2HwzmgtFwC2OY9dCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=mIys+Fi7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.23
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012023.outbound.protection.outlook.com [52.101.66.23])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE518606A689
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 02:58:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE518606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=mIys+Fi7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cDked3bq9HX+tbaVffWQnMZRHK+xDQx/LrEQ3bihOd3BJ41p2HspDV3pWsm2X/Dwa8MMlo2JWieIyo7iHwYFWDrzDSLEDyVlPMPWN51KkK/fkmV6OkjXusqaacf36PPeEtckEtb8IGA8CK/8j+mIJHBjvoWcmfuzhzjh3wu9nYShPqbVxye+KXo98yzRa4VdXsm9usA7/c8v2iP0ymQB8d9SFge+N0/9bjPBO6Fwd4L/UZq6wjEtmcLeUK7dKFE0xUMSNS3zYy+twtACE/FpSjLfiBfanXV9SNHtnsmq2VQiybY7/UixQi9dMyM6B/gY+1IHcQL9//oIxZh/37AMHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ajh5t8xSwyqIF3wHXgujNqF1WD2wOyFhGd4cZpJnpjs=;
 b=IF+djcbVTCj1NfKHmatFMDCg+0UlvyVqOIG/DTFxafG+KxZybyBdwhPd2hrrk7SkFeuo63wfWYAhFjNMo3pE4hN0PHLazjVIqzTKOPZU3sq0YV/NEoqrIJ1gbODa+g3prMowQ7iRKDMPzEfFYbAJjseJp3piscYbOKFf+GpfY3pbN2e/8yEoLBHnoSsFwfXrU5ecg2sEIvNc25CxzGUlp3/rOtJagFV7GOWOIvD0K2BRNDeW6u4c83bQs8kwmN/J0IF1Yl+M0ALCJEXyE+e/rV0GNyPz6ZydPI54cLanItV0htzDI/CTbP2sClm3XrVamK2sCzUNpQmLaa5DYYuSiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ajh5t8xSwyqIF3wHXgujNqF1WD2wOyFhGd4cZpJnpjs=;
 b=mIys+Fi7qlx9Z9ifk054gj4H2+rOdACYyXMz59nnRcwMKr8G1/OtJSRFtLyiEREQWcjo+hri5SREAAZTFfa8EG4j3lcYHS2YjevGRz4CRXAZMf7Ewp8dwXDBmx7ogXJ0EPH4Z9+wxVclcUPdrNL47RX07ca4m7LLYftQqAWJP5vbVzI2VCXKRM2OBL1KRYwhHxe3fu1Y7bpdLLE3Yjcv/5OgjTas0x3jfXEHI/7DPFB8qQcI8iTlxSrn5e14zkbDeW2pRM3M+MsCp37bkWZxzGzXtpd7qkB+Jw66Bb8bEn++QF6+knWWq7CWG3l8USK6GAwpU3bU4tgA3qlzvdeYqQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com (2603:10a6:800:1af::22)
 by AMBPR04MB136072.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 30 Dec
 2026 02:58:04 +0000
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859]) by VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 02:58:04 +0000
From: jeff.chen_1@oss.nxp.com
To: linux-wireless@vger.kernel.org
Cc: johannes@sipsolutions.net,
	francesco@dolcini.it,
	Jeff Chen <jeff.chen_1@nxp.com>
Subject: [PATCH wireless-next 2/2] wifi: nxpwifi: add debugfs interface for TX power limits
Date: Wed, 30 Dec 2026 10:57:20 +0800
Message-Id: <20261230025720.1122573-3-jeff.chen_1@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230025720.1122573-1-jeff.chen_1@oss.nxp.com>
References: <20261230025720.1122573-1-jeff.chen_1@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TPYP295CA0004.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:9::13) To VE1PR04MB7280.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7280:EE_|AMBPR04MB136072:EE_
X-MS-PublicTrafficType: Email
client-request-id: fd39b12a-1d5b-4713-b582-e911e26dc9b5
request-id: f5cade64-b6e6-4f6c-4d9a-08df6620b936
X-MS-Office365-Filtering-Correlation-Id: f5cade64-b6e6-4f6c-4d9a-08df6620b936
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|23010399003|366016|376014|19092799006|1800799024|11063799006|56012099006|6133799003|3023799007|18002099003|22082099003|261022115727099003|261022113327099003|261022105027099003|261102123227099003|261009221227099003|261028144727099003|261022075727099003|261021121427099003|261021123027099003|261021130227099003|261021133027099003|261021135927099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	d2cRRGJzLQBkwvAsuxdO/pnbgZYZ5HUawx/KedYnuoDHE0TOP5KbQFGqMtJslEKH20lGezzA89YQbruNGmEdxl8IX10sbQq7AqjpT8EqL/izFNWd6DJc0Dtxpy5Kx4H+k6w8rsjM66be9AugykGNicZRoDdd6y+W35bLRb4I6/KExpG9x1cBL+xI8gBjo/3WoY9hWth3ZC5sdgJciCKi6S73GdQsQZZvWUfpbI/7TjLSCpTbw7rcE2b/07LZcAZMn7qseL0xw375OqqZiGXmawaH2DKib374BrJ91mwF29Szjej2H3ABkRU8ix2soSZaHrq3Lg+gyEV0mXn75hLBPK8RwnAgXLymjTpy+eaq3zMGMo4i2glk2nqXVH0rixoTiHuobw2kM0jVJxJBgJmIRnRnGYL4i9YGbJfBGYbQDqidR962Q1ie3TUmBZBh+tATXH5OANmk9az8LQ19s97UA1PVww3bpt+/Y5wUg1VabcwRK8h8/sgRXrTl55mHBHM+52/uM+yRk2h0oOXtE1GtAWXaG01IU2v7s0S7Pqo8Z+bXwF3v5ybYv4JNJLZTNRynYf7LXg1qRWm+4C/sw/dea6XJi5NboOFYTVqDPOIYhSbuqPxMBAufnSoD0NsussmbGo7segH7sHeV64WECPcp0/hMperHYm/hzJk1Q6+yqZE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(19092799006)(1800799024)(11063799006)(56012099006)(6133799003)(3023799007)(18002099003)(22082099003)(261022115727099003)(261022113327099003)(261022105027099003)(261102123227099003)(261009221227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261021130227099003)(261021133027099003)(261021135927099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?sjahB/UIu3C3HzZt7wNQ9h3KusZrAqLmMf/awyTbVUeCDO4f//Kx5kmPJrLq?=
 =?us-ascii?Q?UY3sHS6j7l7H1gIapbH3SQK/sDxNPTF6G38qxyit8kMrqcWKF6DiRiWmYqss?=
 =?us-ascii?Q?jRcd7Ut25KFtvswC8YtZwVplua0V0HdsxxoYYuDc9s07GO1W3N+Yc2TOD5N5?=
 =?us-ascii?Q?AhtRm3Y76t4hMx3atzQe1PbXT8KZbSaPe7IRCF9kzXUdUInrFUkN0OhrRpns?=
 =?us-ascii?Q?RZEJQ9+cfmTBj/qbAvBRxlqPb3ydewnAKZMWD5Qcf2NiN8uiLhGP4couUw4D?=
 =?us-ascii?Q?FJzZxsbD5ISNwIwCv7hq+0YvkuHmouPbqw9EGOMTzxy7pR6ut9SDo9uf/pfM?=
 =?us-ascii?Q?WljkP8x0CoEJ6BpgnKvY4uOhn0s9tydQhP0khhS4BGi4Xk1a9gqj+Pu14Tw+?=
 =?us-ascii?Q?CP567AgmaQwAKMv7GWzl8fCgHh94iXGHE4y65F9cJgQyVU+NnlIo++2ope/g?=
 =?us-ascii?Q?jN3tvpYi2n645YhNAkSMUhi+gBhyC0Z4U51EId/DiUvYz7tNh6WYg2SWS+Ja?=
 =?us-ascii?Q?CWEogzBxw18nSoVjOD/QAl3fJatCIc03lzCdIhuNRrWEXjF1K/22c96yI4v9?=
 =?us-ascii?Q?a13X2og5d+3Vd+gQesd1kCcNWY8qDLQ0h4KzbDIIffZSPW4z2BZwE0GZTSJA?=
 =?us-ascii?Q?acUQS9P2vSeAQZb1jfSN94XHMzlQdRKHqrgoN5jC7uhkBwpW//GChjnAFL75?=
 =?us-ascii?Q?LgwO4Y56XuZOB2TuwOFPn6arqs7yNu9HHF65vPAAap4apjHzA079bsjCZT1+?=
 =?us-ascii?Q?Q9FZeO5VW/litRMWqhE5oD0MZtelcW1J3amhyW5ypD3usVsjvGRsJTOO1xhH?=
 =?us-ascii?Q?IFBwBx4AQN3a0Zjn1WsvVOlMjqDBqmlySD3aWtk0z0xKJXaoWI2Ece+j8Fvt?=
 =?us-ascii?Q?2J27g0GUFh8u844t0YAq6Qu4s7sW4PwGmSHOfoToU/o6V2Eg9+0qKs4iBt5n?=
 =?us-ascii?Q?lbkKtl2Ylui2MSrdj1XddORnZbeGXDop22OQ2EOx+sBcgy5zO0DFhl4FEnYt?=
 =?us-ascii?Q?2brSihbxzNfpCVoElF89WHW15KfM1UJAN+lGb7IRn+bZofTSnooiAZDxLKKa?=
 =?us-ascii?Q?A9KpwWZqkMGHVlunY126S3MQRM4dZAWxeEeEPO/MQqxU1VvdPC7gPlnUewRE?=
 =?us-ascii?Q?Wtlkbi0D57Q4oTjaRRcvX8zra9YZk56cuDO1pDhc1KtVNm3fcOQNSDNzktUR?=
 =?us-ascii?Q?DB+6Q2i5fabTcY4iml8eyrEKeMy7nbRIHqscUbKAHzme1oDNy6SEJuIRRW/x?=
 =?us-ascii?Q?QlfrHwj+Q4u/QDKe1YEIgEL6FVK8WBDvPqK8X3vIwckhBW70wT0wm0wzIST+?=
 =?us-ascii?Q?TQDE8POXwTF9GJvMBWcMbOoN6cM560cAWLNGFG11CApiIUeIFyJP9Fl99UHI?=
 =?us-ascii?Q?2YCQdXRTEbHAoKbfyN5DFD8wzL1+WXG9RR9kLPs5wCsnCP/O+rvwLloI5VOy?=
 =?us-ascii?Q?A/IWnzOghbd85VA7aOgor4pJu+OeVS36OQlU+d76IFmZo8RKGFk+5lkh7jr3?=
 =?us-ascii?Q?4witCbNZ961BAxm1AF9PHGatyxVXvLlivxqXTKmMyMFFmoUHeAB8HUtzZxmb?=
 =?us-ascii?Q?WBKjoRcSHKbZdDg/HHVNo6PPHFkzjCPCKw3KC4lM8YFHRH16BdZFSODZQ/P4?=
 =?us-ascii?Q?yqCno6x+iysbRIN9fxtzx3U1TXFj5KzYlSoFvr94tGP4iYYZFr0WIw6Dsg7f?=
 =?us-ascii?Q?k9sZpsg1WEMnfXWr5gNUzv9tnRohTNRppXj8uXYesRDSc23WPreDbRODeDcH?=
 =?us-ascii?Q?sSVoz+9xoxgiTeknBZmuIioxmU41SVL15Zfi47/obwpKDDFzFJ1k?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f5cade64-b6e6-4f6c-4d9a-08df6620b936
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7280.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 02:58:04.3214
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: X9TIo1w5d8FXxPO0Ff35XL53Y9+uBllNm8HVgjTFJwAOnpYFokcKfe4axqYcisHpFwUWeBlrwRchAE5eMK3htFDAqKUd5CUt+BjZxQHe32cmkPLL2mSdtU5WyCxEbF57
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB136072

From: Jeff Chen <jeff.chen_1@nxp.com>

Add a txpwrlimit debugfs interface to configure and retrieve
firmware TX power limits using the TRPC command.

The interface loads TX power limit configuration files through
request_firmware() and supports the existing NXP vendor driver
file format. Users can apply all configuration blocks or select
an individual block.

GET results can be read back through the same debugfs interface.

The firmware enforces the regulatory TX power limits for the
current country, so the configured limits cannot exceed the
regulatory maximum.

Tested on i.MX93 with IW612 (SDIO).

Signed-off-by: Jeff Chen <jeff.chen_1@nxp.com>
---
 drivers/net/wireless/nxp/nxpwifi/debugfs.c | 299 +++++++++++++++++++++
 drivers/net/wireless/nxp/nxpwifi/fw.h      |   1 +
 drivers/net/wireless/nxp/nxpwifi/main.h    |   2 +
 3 files changed, 302 insertions(+)

diff --git a/drivers/net/wireless/nxp/nxpwifi/debugfs.c b/drivers/net/wireless/nxp/nxpwifi/debugfs.c
index 13a537f51409..b651e0465748 100644
--- a/drivers/net/wireless/nxp/nxpwifi/debugfs.c
+++ b/drivers/net/wireless/nxp/nxpwifi/debugfs.c
@@ -7,6 +7,7 @@
 
 #include <linux/debugfs.h>
 #include <linux/hex.h>
+#include <linux/seq_buf.h>
 #include <linux/seq_file.h>
 #include <linux/string_choices.h>
 
@@ -1710,6 +1711,298 @@ static int nxpwifi_rf_test_show(struct seq_file *s, void *data)
 
 DEFINE_SHOW_STORE_ATTRIBUTE(nxpwifi_rf_test);
 
+#define NXPWIFI_TXPWRLIMIT_HDR_LEN	(2 * sizeof(__le16))
+#define NXPWIFI_TXPWRLIMIT_CMD_MAX	\
+	(S_DS_GEN + NXPWIFI_TXPWRLIMIT_HDR_LEN + NXPWIFI_MAX_TRPC_BUF)
+#define NXPWIFI_TXPWRLIMIT_FILE_MAX	(256 * 1024)
+#define NXPWIFI_TXPWRLIMIT_INFO_MAX	(16 * NXPWIFI_MAX_TRPC_BUF)
+
+/* Serializes txpwrlimit commands and the saved GET result. */
+static DEFINE_MUTEX(nxpwifi_txpwrlimit_lock);
+
+static char *nxpwifi_conf_clean_line(char *line)
+{
+	char *p = strchr(line, '#');
+
+	if (p)
+		*p = '\0';
+
+	return strim(line);
+}
+
+static void nxpwifi_txpwrlimit_format(const u8 *tlv, size_t len,
+				      struct seq_buf *s)
+{
+	const struct nxpwifi_ie_types_header *hdr;
+	u16 type, tlv_len;
+	size_t i;
+
+	while (len >= sizeof(*hdr)) {
+		hdr = (const void *)tlv;
+		type = le16_to_cpu(hdr->type);
+		tlv_len = le16_to_cpu(hdr->len);
+		if (sizeof(*hdr) + tlv_len > len)
+			break;
+
+		/* TRPC TLV: start freq (le16), width, channel, power pairs */
+		if (type == TLV_TYPE_CHANNEL_TRPC && tlv_len >= 4) {
+			const u8 *d = tlv + sizeof(*hdr);
+
+			seq_buf_printf(s,
+				       "StartFreq:%u ChanWidth:%u ChanNum:%u Pwr:",
+				       get_unaligned_le16(d), d[2], d[3]);
+			for (i = 4; i + 1 < tlv_len; i += 2)
+				seq_buf_printf(s, "%s%u,%u", i > 4 ? "," : "",
+					       d[i], d[i + 1]);
+			seq_buf_putc(s, '\n');
+		}
+
+		tlv += sizeof(*hdr) + tlv_len;
+		len -= sizeof(*hdr) + tlv_len;
+	}
+}
+
+/*
+ * Check that the TLVs of a SET block exactly fill the command payload, and
+ * that each TRPC TLV has the channel header (start freq, width, channel)
+ * followed by complete (modulation group, power) pairs.
+ */
+static bool nxpwifi_txpwrlimit_tlv_valid(const u8 *tlv, size_t len)
+{
+	const struct nxpwifi_ie_types_header *hdr;
+	size_t tlv_len;
+	u16 data_len;
+
+	while (len) {
+		if (len < sizeof(*hdr))
+			return false;
+		hdr = (const void *)tlv;
+		data_len = le16_to_cpu(hdr->len);
+		tlv_len = sizeof(*hdr) + data_len;
+		if (tlv_len > len)
+			return false;
+
+		if (le16_to_cpu(hdr->type) == TLV_TYPE_CHANNEL_TRPC &&
+		    (data_len < 4 || (data_len - 4) % 2))
+			return false;
+
+		tlv += tlv_len;
+		len -= tlv_len;
+	}
+
+	return true;
+}
+
+/* Send a TRPC command and append GET results to info. */
+static int nxpwifi_txpwrlimit_send(struct nxpwifi_private *priv,
+				   struct nxpwifi_ds_chan_trpc_cfg *ch_trpc,
+				   const u8 *cmd, size_t len,
+				   struct seq_buf *info)
+{
+	size_t tlv_len;
+	u16 action;
+	int ret;
+
+	if (len < S_DS_GEN + NXPWIFI_TXPWRLIMIT_HDR_LEN ||
+	    get_unaligned_le16(cmd) != HOST_CMD_CHAN_TRPC_CONFIG ||
+	    get_unaligned_le16(cmd + 2) != len)
+		return -EINVAL;
+
+	cmd += S_DS_GEN;
+	len -= S_DS_GEN;
+	action = get_unaligned_le16(cmd);
+	tlv_len = len - NXPWIFI_TXPWRLIMIT_HDR_LEN;
+	if ((action != HOST_ACT_GEN_GET && action != HOST_ACT_GEN_SET) ||
+	    (action == HOST_ACT_GEN_GET && tlv_len) ||
+	    (action == HOST_ACT_GEN_SET && !tlv_len))
+		return -EINVAL;
+
+	if (action == HOST_ACT_GEN_SET &&
+	    !nxpwifi_txpwrlimit_tlv_valid(cmd + NXPWIFI_TXPWRLIMIT_HDR_LEN,
+					  tlv_len))
+		return -EINVAL;
+
+	ch_trpc->action = action;
+	ch_trpc->subband = get_unaligned_le16(cmd + 2);
+	ch_trpc->len = len;
+	memcpy(ch_trpc->tlvbuffer, cmd + NXPWIFI_TXPWRLIMIT_HDR_LEN, tlv_len);
+
+	ret = nxpwifi_chan_trpc_cfg(priv, NXPWIFI_SYNC_CMD, ch_trpc);
+	if (ret || action != HOST_ACT_GEN_GET)
+		return ret;
+
+	seq_buf_printf(info, "SubBand:0x%02x\n", ch_trpc->subband);
+	nxpwifi_txpwrlimit_format(ch_trpc->tlvbuffer,
+				  ch_trpc->len - NXPWIFI_TXPWRLIMIT_HDR_LEN,
+				  info);
+
+	/* Do not keep a truncated result. */
+	if (seq_buf_has_overflowed(info))
+		return -ENOSPC;
+
+	return 0;
+}
+
+/*
+ * Load TRPC commands from a firmware file and apply the selected block,
+ * or all blocks if none is specified.
+ * Write "<file> [<block>]" to load TRPC commands from a firmware file.
+ * Apply all blocks if no block name is specified.
+ */
+static ssize_t
+nxpwifi_txpwrlimit_write(struct file *file, const char __user *ubuf,
+			 size_t count, loff_t *ppos)
+{
+	struct nxpwifi_private *priv = file->private_data;
+	struct nxpwifi_adapter *adapter = priv->adapter;
+	struct nxpwifi_ds_chan_trpc_cfg *ch_trpc = NULL;
+	char *buf, *name, *blk, *text = NULL, *info = NULL;
+	char *line, *tok, *pos;
+	const struct firmware *fw = NULL;
+	struct nxpwifi_private *sta_priv;
+	struct seq_buf info_buf;
+	size_t len = 0;
+	bool in_block = false, found = false, sel = false;
+	u8 *cmd = NULL;
+	int ret;
+
+	/* The TRPC command is handled by the STA command table only. */
+	sta_priv = nxpwifi_get_priv(adapter, NXPWIFI_BSS_ROLE_STA);
+	if (!sta_priv)
+		return -ENODEV;
+
+	if (count >= PAGE_SIZE)
+		return -E2BIG;
+
+	buf = memdup_user_nul(ubuf, count);
+	if (IS_ERR(buf))
+		return PTR_ERR(buf);
+
+	blk = strim(buf);
+	name = strsep(&blk, " \t");
+	blk = blk ? strim(blk) : NULL;
+	if (!*name || (blk && strpbrk(blk, " \t"))) {
+		ret = -EINVAL;
+		goto out;
+	}
+
+	ret = request_firmware(&fw, name, adapter->dev);
+	if (ret) {
+		nxpwifi_dbg(adapter, ERROR, "txpwrlimit: cannot load %s: %d\n",
+			    name, ret);
+		goto out;
+	}
+	if (fw->size > NXPWIFI_TXPWRLIMIT_FILE_MAX) {
+		ret = -EFBIG;
+		goto out;
+	}
+
+	text = kvmalloc(fw->size + 1, GFP_KERNEL);
+	info = kvzalloc(NXPWIFI_TXPWRLIMIT_INFO_MAX, GFP_KERNEL);
+	cmd = kzalloc(NXPWIFI_TXPWRLIMIT_CMD_MAX, GFP_KERNEL);
+	ch_trpc = kzalloc_flex(*ch_trpc, tlvbuffer, NXPWIFI_MAX_TRPC_BUF,
+			       GFP_KERNEL);
+	if (!text || !info || !cmd || !ch_trpc) {
+		ret = -ENOMEM;
+		goto out;
+	}
+	memcpy(text, fw->data, fw->size);
+	text[fw->size] = '\0';
+	seq_buf_init(&info_buf, info, NXPWIFI_TXPWRLIMIT_INFO_MAX);
+
+	ret = 0;
+	mutex_lock(&nxpwifi_txpwrlimit_lock);
+	pos = text;
+	while ((line = strsep(&pos, "\n"))) {
+		line = nxpwifi_conf_clean_line(line);
+		if (!*line)
+			continue;
+
+		/* Outside a block only a "<name>={" line is allowed. */
+		if (!in_block) {
+			len = strlen(line);
+			if (len < 2 || strcmp(line + len - 2, "={")) {
+				ret = -EINVAL;
+				break;
+			}
+
+			line[len - 2] = '\0';
+			sel = !blk || !strcmp(strim(line), blk);
+			in_block = true;
+			len = 0;
+			continue;
+		}
+
+		if (!strcmp(line, "}")) {
+			in_block = false;
+			if (!sel)
+				continue;
+			found = true;
+			ret = nxpwifi_txpwrlimit_send(sta_priv, ch_trpc, cmd,
+						      len, &info_buf);
+			if (ret)
+				break;
+			continue;
+		}
+
+		if (!sel)
+			continue;
+
+		while ((tok = strsep(&line, " \t"))) {
+			if (!*tok)
+				continue;
+			if (len == NXPWIFI_TXPWRLIMIT_CMD_MAX ||
+			    kstrtou8(tok, 16, &cmd[len])) {
+				ret = -EINVAL;
+				break;
+			}
+			len++;
+		}
+		if (ret)
+			break;
+	}
+	if (!ret && (in_block || !found))
+		ret = -EINVAL;
+
+	if (!ret && seq_buf_used(&info_buf)) {
+		kvfree(priv->txpwrlimit_info);
+		priv->txpwrlimit_info = info;
+		priv->txpwrlimit_info_len = seq_buf_used(&info_buf);
+		info = NULL;
+	}
+	mutex_unlock(&nxpwifi_txpwrlimit_lock);
+
+	if (ret)
+		nxpwifi_dbg(adapter, ERROR, "txpwrlimit: %s: error %d\n",
+			    name, ret);
+	else
+		ret = count;
+out:
+	kfree(ch_trpc);
+	kfree(cmd);
+	kvfree(info);
+	kvfree(text);
+	release_firmware(fw);
+	kfree(buf);
+	return ret;
+}
+
+static ssize_t
+nxpwifi_txpwrlimit_read(struct file *file, char __user *ubuf,
+			size_t count, loff_t *ppos)
+{
+	struct nxpwifi_private *priv = file->private_data;
+	ssize_t ret;
+
+	mutex_lock(&nxpwifi_txpwrlimit_lock);
+	ret = simple_read_from_buffer(ubuf, count, ppos,
+				      priv->txpwrlimit_info,
+				      priv->txpwrlimit_info_len);
+	mutex_unlock(&nxpwifi_txpwrlimit_lock);
+
+	return ret;
+}
+
 #define NXPWIFI_DFS_ADD_FILE(name) debugfs_create_file(#name, 0644,     \
 				   priv->dfs_dev_dir, priv,             \
 				   &nxpwifi_dfs_##name##_fops)
@@ -1751,6 +2044,7 @@ NXPWIFI_DFS_FILE_WRITE_OPS(twt_setup);
 NXPWIFI_DFS_FILE_WRITE_OPS(twt_teardown);
 NXPWIFI_DFS_FILE_READ_OPS(twt_report);
 NXPWIFI_DFS_FILE_WRITE_OPS(twt_information);
+NXPWIFI_DFS_FILE_OPS(txpwrlimit);
 
 /* Create per-netdev debugfs directory and files. */
 void
@@ -1783,6 +2077,8 @@ nxpwifi_dev_debugfs_init(struct nxpwifi_private *priv)
 	NXPWIFI_DFS_ADD_FILE(twt_information);
 	debugfs_create_file("rf_test", 0600, priv->dfs_dev_dir, priv,
 			    &nxpwifi_rf_test_fops);
+	debugfs_create_file("txpwrlimit", 0600, priv->dfs_dev_dir, priv,
+			    &nxpwifi_dfs_txpwrlimit_fops);
 }
 
 /* Remove per-netdev debugfs directory and files. */
@@ -1793,6 +2089,9 @@ nxpwifi_dev_debugfs_remove(struct nxpwifi_private *priv)
 		return;
 
 	debugfs_remove_recursive(priv->dfs_dev_dir);
+	kvfree(priv->txpwrlimit_info);
+	priv->txpwrlimit_info = NULL;
+	priv->txpwrlimit_info_len = 0;
 }
 
 /* Create top-level debugfs directory. */
diff --git a/drivers/net/wireless/nxp/nxpwifi/fw.h b/drivers/net/wireless/nxp/nxpwifi/fw.h
index b9cbf631bc9e..526a5aeb2102 100644
--- a/drivers/net/wireless/nxp/nxpwifi/fw.h
+++ b/drivers/net/wireless/nxp/nxpwifi/fw.h
@@ -192,6 +192,7 @@ enum NXPWIFI_802_11_PRIVACY_FILTER {
 #define TLV_TYPE_AUTO_DS_PARAM      (PROPRIETARY_TLV_BASE_ID + 113)
 #define TLV_TYPE_PS_PARAM           (PROPRIETARY_TLV_BASE_ID + 114)
 #define TLV_TYPE_UAP_PS_AO_TIMER    (PROPRIETARY_TLV_BASE_ID + 123)
+#define TLV_TYPE_CHANNEL_TRPC       (PROPRIETARY_TLV_BASE_ID + 137)
 #define TLV_TYPE_PWK_CIPHER         (PROPRIETARY_TLV_BASE_ID + 145)
 #define TLV_TYPE_GWK_CIPHER         (PROPRIETARY_TLV_BASE_ID + 146)
 #define TLV_TYPE_TX_PAUSE           (PROPRIETARY_TLV_BASE_ID + 148)
diff --git a/drivers/net/wireless/nxp/nxpwifi/main.h b/drivers/net/wireless/nxp/nxpwifi/main.h
index 9c151a9985b7..167043a9b98b 100644
--- a/drivers/net/wireless/nxp/nxpwifi/main.h
+++ b/drivers/net/wireless/nxp/nxpwifi/main.h
@@ -573,6 +573,8 @@ struct nxpwifi_private {
 	char version_str[NXPWIFI_VERSION_STR_LENGTH];
 #ifdef CONFIG_DEBUG_FS
 	struct dentry *dfs_dev_dir;
+	char *txpwrlimit_info;
+	size_t txpwrlimit_info_len;
 #endif
 	u16 current_key_index;
 	struct cfg80211_scan_request *scan_request;
-- 
2.34.1

