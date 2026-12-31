Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798699441;
	b=OAOGvuvLKWwr3fBH/17KUDTFNLW5k+wBmQa8kJhBPMdpBMhOSeFdu2WQ9og8QQpVXzmt
	 WAgNlP4Wrmb8549xLXv9/nHgYShJ2BlEBwSwU1WbweypxKk2EplU/KWsb0r/whnYQCVas
	 q7W9p9Fbpn0tecJzYoBz9mdCjWxc13fQr4ZLsWqANd+DEhJoVTTAG1YD9thj35r13rCOq
	 r/Mj1tmZ/xx5ct0FJR29nRzadUqAgWKigEHQkoJUkF1gToNnikUOMnjJBA/6cULjaYfrH
	 LPI9vYyDI7yHHqrs2tIiltSaTQDhdGQ52Ke9AtFPGbrth/6HTZDdSCN3Q7+kWb1v41A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699441;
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
	b=gahgyBdX9EduoaPuJVK4kuYwMQ4g4VVARandjMKm8B+1apdRyQdPh7uq9fEEugpREwmt
	 RFBuQ2Khsac1/odAkiMQbGyXYQkEU9T0PcMnPGQesqIdftigGkyCGFeTQReMZMLD7Mkaw
	 I8u8yhjin1j55U3JcJkFoVPR+qNjVdtQklpZwFc9BeH/ZRlb6KklqehW/Qc0CdR7veACA
	 J2xd7mjVy5LbmeYKg+GsZIvGxffV+MowM3LuCg6v9t8YdnHH6YnXaaaVTrKt9m3/Hl3Ka
	 y3zaTqL9eov+m6HePC+dQjpXJVi+DOrj2N8YZmdaDC6xS+gN3njQQ3Bk16hTTgWBp8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Bad17EeA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.63
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013063.outbound.protection.outlook.com [52.101.72.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2749606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 06:44:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2749606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Bad17EeA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CtwGhV8TSg6lSkoWABe82qbMUt3J9it8B0XiqAV++s6EmL3xTVsvKZSE8jibdW4EyQYvYTfc5Y9NebyiBdC0iWlx9bSVzy0D7xOVG1INfeaxtywb0u+ltlNy/HY8sAauVNWZ5dq/ueJpZlUYeLtJ8fsYPYuUUOHUP6CliGTtJ6ozDnTRwJsohmBurRxWHz1y3vwaRylhC3h4dROpokWKm3GGG/37/xjUfVUYk4RJZTbIjaBuWeyMugaykkM56AWXXL0dDys85SbJrs0glwyEFm75Cvm2mKj6KU0Qs7TqyeUTwY7XkysFClq60GWD6GrQvYYLxPbnZsCg5kaqB7GPow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ajh5t8xSwyqIF3wHXgujNqF1WD2wOyFhGd4cZpJnpjs=;
 b=eu/MhdHD/O7qsZ7P4JlRrQlFPrl57FFxZ99RVp9dkTenzDHFgPmQqhIltVIjHJpC2l4JETRXu5WJMLfKG/73ec5CBk4i3WqEsSY4kV5/ghnGnjGeAikAeeTe5Ga2jDY891BIojlbiEvuun3UfVKL0aNZiMvA+qcSlwAolltQV+OYhhKEczDDmKk5oGjNkap39qa8cNgi7oLO/LatG5xCxwB++TVnPIIS9Wh7Z7pFSX0332E4CQLLiRqPvCTH38LTHmb1Px2EGOzUXsQvUQEzlYtmTaSSK6USSpR5ONdpj7bSzkJklcDc3eEHN0PGmcToS22s1vAoUJRB/hpUooKE5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ajh5t8xSwyqIF3wHXgujNqF1WD2wOyFhGd4cZpJnpjs=;
 b=Bad17EeASmSo/uLABUgbCHVsb/nTq97HWNOzdeXl+WAiuvrO/0iRc8lqBBJbjMMlkN6q3XyQdx+N8P3cIKf/bW8MtT8EKsgawXgVszuatt/c6AuaA6kGm5r5qkEwU7b3C3alwERBHHlRuk6gbtUAnpEnHurXOUIRzxm4+LV0RUGYDwHgXYec6amFBHhl/s9y5qNPuFkNGuB5qgLaucxBknO9bNHEM5sybjTDgBLPIqZXNFJ3l7Tjv1amfwxhnzHmMtAvRdO1GZqrJ/8FFyvuHi8eSaHB+N3zaYf6KZ1dm26hMPljInbeYUHJYA4VncId9y4MdIVjOEQmDYbj/CEgQg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com (2603:10a6:800:1af::22)
 by PA1PR04MB11081.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 31 Dec
 2026 06:43:55 +0000
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859]) by VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859%4]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 06:43:55 +0000
From: jeff.chen_1@oss.nxp.com
To: linux-wireless@vger.kernel.org
Cc: johannes@sipsolutions.net,
	francesco@dolcini.it,
	Jeff Chen <jeff.chen_1@nxp.com>
Subject: [PATCH wireless-next v2 2/2] wifi: nxpwifi: add debugfs interface for TX power limits
Date: Thu, 31 Dec 2026 14:42:45 +0800
Message-Id: <20261231064245.1352683-3-jeff.chen_1@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261231064245.1352683-1-jeff.chen_1@oss.nxp.com>
References: <20261231064245.1352683-1-jeff.chen_1@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TPYP295CA0042.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:7::20) To VE1PR04MB7280.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7280:EE_|PA1PR04MB11081:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8eda55e1-2cf6-4891-87a1-aeaddb59d52d
request-id: 86e446a3-623d-4606-6f6f-08df670970c1
X-MS-Office365-Filtering-Correlation-Id: 86e446a3-623d-4606-6f6f-08df670970c1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|261223233116899003|19092799006|18002099003|22082099003|10067099003|261022075727099003|261022115727099003|261026130827099003|261028144727099003|261026121527099003|261026135527099003|261022113327099003|261021135927099003|261022105027099003|261026140227099003|261021123027099003|261021130227099003|261021121427099003|261021133027099003|261102123227099003|261009223027099003|261009221227099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	UJ13uuH3dcnmo0fdiRRirPlKd5/e6gZ+T7uYMxd2EZNBbuGQvRPEpYT8Hh4ovPeoHffJ4fwumC7KkKkNbUTxVzFE7ulVhJRKL1F9rrUv+Qg9HJd2BriIvc/8WmQ3rkPK49OI94ZzyIucJTR/XounCM0PzUlJScVUm1xoobYZ3v/1WsI4/XEVfI6nq3XUIgl5VzdrDioPaUMDLKY1XNhqLPt4a1ihCCj4tZG8Ewx9gOpd7mI35Fp3pZGnY5K4BZBOtjAgsLw0fcqEV9Md89ekB00/ZAQkGZaEk4IimKsIp7tXzELVZA/eQzymjhOVQNFLilOdrEn0OtvNSIDnywr/nnQEOb/wuP4R4g51H4ZHk4+ZbPCa4wXVwtQtqCdyJTUPoIGnbNl3Z5Wwh7cm+83xShaR+Lx9ZGjDPyQoSwCwaMMUCZmbLHrHQxkS3ptyxo4vZGrHfFCLabkz93iIyGtCKXqTmJ1s7zEstLHMP6wPGAKnHMlDc4FA8v3gzQVMA9ryVtl32YotGxMDPgW0MwypRdx41xMMqVCQrAbhbwtCIYKG+3yyamc0X1gDyTlpi7ugPVbfLnuc6k4m208aTS/1Mj1fgnAGmxKL371M4C6Wv7XmD1Bb9OvIdYKxQmWYgaQrxzmPHlmM3TR2o/9wnhuh08lChsiFwd9/v9+iqYl2/pk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(261223233116899003)(19092799006)(18002099003)(22082099003)(10067099003)(261022075727099003)(261022115727099003)(261026130827099003)(261028144727099003)(261026121527099003)(261026135527099003)(261022113327099003)(261021135927099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021130227099003)(261021121427099003)(261021133027099003)(261102123227099003)(261009223027099003)(261009221227099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?7t+gEUdWxV/nmi9lBeumIBNwfhYNR1OclftHQ8jn/FoRvkHf8EDUJUDP9bO9?=
 =?us-ascii?Q?EWXj/CoK9aAv+q3R2lXvcsxugJf/AVipmwJFQecCLstWvXGsQdUSbEWXEZDH?=
 =?us-ascii?Q?BAiC9+HAUhCcdUdbiZRpJEhMWgAgqBismlcsveXPvssqtRD4hAlArXcgRQ/B?=
 =?us-ascii?Q?ZRAIVnJqjrqdn2OWN6f23gywWhI0R48lfSMhr0U24EntcfK4opoHj7oAXsI2?=
 =?us-ascii?Q?SviBFUn1m4TVTcA/LpeKdzDWE84yqZUjzPWORyIn2X/rs06TO7dAPl5mBVSX?=
 =?us-ascii?Q?Nd33NVZqKQQT0si9fNO15xClATaWuUdD3xygMX4YEFFQtOeksCgX1rObC6eM?=
 =?us-ascii?Q?lwAi8dYI+zkyEFcbb/w6xiVeJfYtsQXwzfcAEbPvisZZ9mqjPoHhJue47vXd?=
 =?us-ascii?Q?oNQxZw1ThlGbue5v/JTv2b/O6KYdc275HFUqE48em94EJqxNlT2Ag2/5IfBa?=
 =?us-ascii?Q?i6s61Qvn7pMcy1wv5buqMCMwHLxPGFzzmjqjdp+U27G2+4s2I7UTDqa1ex/O?=
 =?us-ascii?Q?vhKkLfg50SN+GZEyOloQxcCoPi6ROwFAIz//ZOBpwRtHx57/b4IHjtGX4JyT?=
 =?us-ascii?Q?Sf9TAnq3Lq/vgiTw512Z/b4n97LFVrYbwj9pq6amgUp6fqfdY91oYh6TdqSm?=
 =?us-ascii?Q?/JiErf6z0GcyS/jWAX7L3hbH9/Ywy56rBsIxnSb8y+1iMRwq/9MQUdbbOWwI?=
 =?us-ascii?Q?nkzIVZRXGqkvUe8eOTWZcDRPuN2pavbt7i3ibY9S+ElD7M+E3lDvKdjtIC/k?=
 =?us-ascii?Q?mIXagfuXs2LG5LH2XWbOQUW0A8IiK0jQ7qpcWC9RoCb53TEIY5+VaMIR5++x?=
 =?us-ascii?Q?Z7JflK/UkX8JsXyOUg01BwlQRMqGen2I0WasIfuYI/3K7WTvtzNmARP61G6u?=
 =?us-ascii?Q?IvV9MwD5IJ0L0CqPNPVUclXyWAYNBGaSfrD9ZM7ifFlij19WbHfoaPwkyQor?=
 =?us-ascii?Q?bq7TwdE7ZL02i30MOnT5SqwmCqCpxG+AikrUUyWD7aknqKR5cnfmJxzVOBtf?=
 =?us-ascii?Q?a47Y5BxSOeVz+5qd2urzK//2il6E3/4AU4szHBue3FH7kquCpOmJceu89Bf5?=
 =?us-ascii?Q?S50ZPye+OUHra8nl0eBmG1UtoDcDKs+OHhoq8VHaX/7bA7MH2jr0FFG6fBvx?=
 =?us-ascii?Q?SS9Orp9RDmBwvN1LMLPTK8cH/eg0J0OErAKnG0oUywvvbDN7Hoz34MPT2pLD?=
 =?us-ascii?Q?PZiiCBca5qTfLczvkDAOEX7ZQmESqetRIYAe+TVoNeRGL9AUsj3d11nHiBy1?=
 =?us-ascii?Q?+9VQDHXv+pt/5x/LJwHPdmhvrrh6CcrDhL1HQkhNLzkh96QCwoz4IkaZoaH7?=
 =?us-ascii?Q?Zk2RGwZMQALXa0c9WIwH9OADFB6qh29cn7Qx1s5uS4iWt0xqoPe+HG8gy5kR?=
 =?us-ascii?Q?oXzRMnYVcYwhWFz/74m0M0qVG4VkegOg8naxxD75EwMA5gQbY9W2lQ1QDsgm?=
 =?us-ascii?Q?IWJkI7B0uRIHJ29nEBDUe91aeKfZE0Sk8Ip51ralWaXB0ju1RlegQ7LwGf1V?=
 =?us-ascii?Q?/wrrangJAIIrYaCrkhpM5MN2PMq9dWmzBinl50ywkm1L2+JcxIUs7MYWJ6wo?=
 =?us-ascii?Q?w3XAxyK3UPdWyrLWB98hks+1x+embV22A4UF3jSvR8bwKE5JPQoX7MxNDZds?=
 =?us-ascii?Q?kEQjx3itN7bcRfJPfG+Fr9wWugKYPuvKilpG2H9hTCYxdstaTUJSO4GfihKg?=
 =?us-ascii?Q?ALwYlVa4eGt8oXJOHJQ2Ylh0GQ07QGOEeV3V/k5kCxMaE18d4fzZ9E6eFHjg?=
 =?us-ascii?Q?T08KpjBzFV+Gc1bvj54sUo4RkTph9h0mcWKJygkRFy3vFt/Qtn/q?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 86e446a3-623d-4606-6f6f-08df670970c1
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7280.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 06:43:55.5079
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: S8zFmmNm7TxwD7BVOM4HMWVsuQjBeqwYkDA99/FH5bTzQ7z3n4n8exyfyqDb9AETt9ip9o1n//Syk2gYGZxsEbojGfgwRkDN7f1JnvNaWNd1IwHm8Niryaa87k2OsCDJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB11081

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

