Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796785991;
	b=sL+X5UxS91BXO9TY2qGDw1zPDYJbrFpH2GmeX7tNbZ8u2TdwHX6zK04MNsk/Y3foPy7a
	 atCMBpWPQtg32i/pt7vrH5FY4oYlkWs+J1d5CIawMIU5MdGtua9O8mty7SZ3XcS5NlOa5
	 PYBcmB9xmXq3JNe/TjrT0VY7iHwbR4Aqz//O6oKPqCOI0dgmCsPsdubFRcsE/VzChBuB6
	 rzi14cXD53cSPvJHkBRR6ZvA/DttMl7jSlLLYe53DuO/LxRp9N9l2yl8K9ilGgkrHUkWz
	 Qc+cO6ybl86LS6agZB+RfX7kIVItkXytx0U7dAMi39eUmV3vUvar1iDs0E5YBKJhOjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785991;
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
	bh=GTbKVhIqp4sLVeVKAIyuEDwl03a42TEbOcgmf/LTexU=;
	b=0CNMLDudlGyD0TZCyi6gcsDIujJ4D4S7BBZlC2B5gDnM3fdFRcCBXCju7zZaEhsEbWZi
	 nxrQZF+khPlhvQGL2yj4iW+h5LbUCp27x8o1uc+3aN+FF80hDNIEtED6BkdszS9xj6iXy
	 LZrJomy8PjUH7B9G1P62CzQE2WQa2T3SsNzZelqz7F2Mm01nl4kE/eS+ojoQTwQE0Xv9Q
	 dSKYuEpEQknnAxtiwaEEVZmizsckVcy3thLeb4Efq0JrcEdX1JE7IUdRjYQRBuF1J1OL8
	 G6+kT7CgLufUuracgwD1S7D3OjnNFUN0S/88wZgbleCyHICyP3BCRE8C5RgWwjLop7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=azFFWTK9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.11
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011011.outbound.protection.outlook.com [52.101.65.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D6D606A31D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 03:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6D6D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=azFFWTK9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A+o/Q96crFaBtPvrcefibaPoeH801v4MftcjyIcvYi+2hL9mlWllGpgz+z2FS75K65BVGczACC3hGMqqTzUaMrBEV1fzslEDrz4e54r4xxtrds2kO/cxPeNPEXIe7+pBL4hME5ncUmfDoskQbNKn5K289y/lHCbHE6Kzk2jZ/Qr+4QIpqn9o5qqwBkrChYKqt9FThWFLVTWtOg8gchF7YigasM6Xrw8JQDca5BoUEGn/Z27w1uHzk1kvXeWoyUYu1m9TCnfz235CLMJrGwcFrcdgXaHpOEU7uNzN2QR6Jb2yiUiu+YUHKRRpMNz4nIVSQN8kXYkJm0mgXJ6/sp0nLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GTbKVhIqp4sLVeVKAIyuEDwl03a42TEbOcgmf/LTexU=;
 b=ZNr91ewCobQKdv7XSnC4OIAEZSiVUkFhTI+ioIDD8J5/WTWV0ypvVSr2m7KJs2/G9d9U+MpQxV8GMiZOaXgrBkKsE0y3p3Qc79dnx0F2qgZeEOHAsIbMvJlAn6eKMrObxYn3LERx1T1bOXnNJCQQAzW3WULezny7YS4rlIh9owlusFTXcGx04/+XHOyerK5hPJukbUC+V/JQkAm3fxXKsOmpnuVFG0O3uZ2ZXR/noNiZ34x9GWcpMsgm84ci7yMUyq6l6OjQecPUoyeWvm09gYpE/AXnpkRZyGHmeGReQMkSp0o5QTs6RGCpjfLFP0NfSP6bUWJD5pyxFvvNR3+42w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GTbKVhIqp4sLVeVKAIyuEDwl03a42TEbOcgmf/LTexU=;
 b=azFFWTK9pGJK3BKyVqfJJ6R4mEwcEg+dDBEyrE6y8W7wxzKl8gahv2mtYfrWzR6AbA3fVutVE83G7eKFXIDaQk+H83vu6AZyaVohwjXe9nSGed+wbfuhCkgoL+lpJVLVCqdO6SSNO6xyVJ757PunYB9oKBmn3jHAmI/8kr+WN7rjQ8gdIKvQzrOr64mwHtRyI2WMTfNxuM7BXZzCKDBAZQXshwm/Vpewrci0rtWECYJ8hYWSw/lrBL7H7QcqOYJt+S7w5cUY4IF99o6BqxHPD9lb6hIsI2VqWzN4ovz9d69VMK5Qx5ONLDV6iTw4ycj0JqfLdsryB4qqbGZvPQKSQg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com (2603:10a6:800:1af::22)
 by DUZPR04MB9746.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 03:13:08 +0000
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859]) by VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 03:13:08 +0000
From: jeff.chen_1@oss.nxp.com
To: linux-wireless@vger.kernel.org
Cc: johannes@sipsolutions.net,
	francesco@dolcini.it,
	Jeff Chen <jeff.chen_1@nxp.com>
Subject: [PATCH wireless-next 3/3] wifi: nxpwifi: add RF test mode HE trigger based TX commands
Date: Wed,  9 Dec 2026 11:11:01 +0800
Message-Id: <20261209031101.4062113-4-jeff.chen_1@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209031101.4062113-1-jeff.chen_1@oss.nxp.com>
References: <20261209031101.4062113-1-jeff.chen_1@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0028.apcprd02.prod.outlook.com
 (2603:1096:4:195::8) To VE1PR04MB7280.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7280:EE_|DUZPR04MB9746:EE_
X-MS-PublicTrafficType: Email
client-request-id: 874c5de5-d3dc-419b-b742-0421c22a68c7
request-id: 1feeb1fb-c736-4b05-8fed-08df55a25922
X-MS-Office365-Filtering-Correlation-Id: 1feeb1fb-c736-4b05-8fed-08df55a25922
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|19092799006|376014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261022113327099003|261026121527099003|261022075727099003|261026140227099003|261022105027099003|261028144727099003|261009223027099003|261021121427099003|10086099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	sEd4hPpeEweYNuEV1Wh11zftGrEbWzKC23wo15jwv0AWgAXfntaZosfPqWVTzpte4M6ukso0OPWvrn0QhIVG1WuoP3W/5OmH8zSqDrv///ues9lI/qhIYWMQJnzsL9ndyvaiuPEuHccBW0ygG5PPZOtkqNEtF4J0060EJ9ftUNGXMUFLeQAptbXhBbvmGXeBD9zdcaJAqw5lMkEzxDYHu5zVvhHyuI6X2AVYjUwRQIoIWV4ibLbGELdhrHw0ZADvwYPzZkpQcs1CN7o1phpo+MfvwxRP1kOiLujMoiH4leGnEy/U8N57oLGcmEQFAwktOeCpbyFra3SqTCOg639fMtUxiybi39q0HuLdme7zSSP9E4PesbMUWCyGfAI0KmZCKbPZPsU4EmqK5MGYIjSCgbLhbNoDUq3XT2ejPk6uySYoUya+a2QX4ypPUNjyj/OuYYZuOYv3M/1amKAlyf44xcJZdJFOshu5AziQC2baLT43+HguI0GboikJrA4xo7w31hQ1r2gMmr1zlhyQUwuZuhx0ifGVAxQPJLYfXXPxtO5oa4AYTCG+P7V6AEw7+WRKJBung5X9fZ/1cIZ55nUnenICcg3ILzP0HcTnDi9JNcgSSSccy7HC1aDpBs+3lulJtW2XQVJfsHnYikEKqBo5o40lwgRG19rnxfsP6qk7ouQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(19092799006)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022113327099003)(261026121527099003)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(261009223027099003)(261021121427099003)(10086099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?sgA2aTQMx1ZbLzCClgcDmmoNGb79kE81vs9najqXMVLexIxoiUwLSIEEoIFB?=
 =?us-ascii?Q?RrPMYG7TJ6OnGZD5sCXq63Hk/UsZiZkswPVKwUxgnzftZWIz1v6GwbIoARXY?=
 =?us-ascii?Q?tIX9iHjN5ym4+chKBsmYAi1DVj4cjXse2e9Jta7lfPDY8JoepZfyvFdEhqCR?=
 =?us-ascii?Q?kpYgDeKQpFUsBAngOZ/JhYbGepkLwxidw2Umm+UMXqcx1B9/4qvkYiqYkskT?=
 =?us-ascii?Q?kBZIuSLej+qmlTq1uQkkPjHu9Z774NBc9jCZ7QOsg41GqqI1FsdBm3KaPYVq?=
 =?us-ascii?Q?KumVQU0sHmGZncH0IC/onyHtpgGo1JO4U2lHyRSsE06n9hV5AdIEi0ZJpdEL?=
 =?us-ascii?Q?bYNv6Dcb4TsA94udPDGC7I+DRbAX42WiDS4p0slvmgkjdICYD7gcuUVRvzmT?=
 =?us-ascii?Q?8z+wRmaFIoZtRg+1/48DvwMnyD1Fd5d3h5F3jWRIuoPmB4awUNxjmNXXAcrg?=
 =?us-ascii?Q?Z0rCjnw8tq23kZ455O1Ta+92g7oA5A1xuGHdOEdv2HQXgTBxsuLJdgiqY0j5?=
 =?us-ascii?Q?H09DkB9V74Lkp/4CQCjhx7VuwZos3YDR8ge9e3fA28qTLRuxImg9raHn2+wB?=
 =?us-ascii?Q?rXLrv07/E47Oah8eHDHVKeRIGx6Qcbz4ii9D/sTgDI6Kad3RTo0fkOC+Oi/H?=
 =?us-ascii?Q?VxAY1HxIEyVsrzJuTLRIJekuSNGrryqipjIXPA9/GdLL8KFaIyfs7S+oU2ih?=
 =?us-ascii?Q?WxSExkLdX5f0zO+AMLukD6mPg4cai8HhDwoR12mZpw5pIaQskSvlyGoxHUZz?=
 =?us-ascii?Q?4BbFyOZzwbFQA86wDKtG45TRh9pZs2ept8LfL04HbtkLyxqog3HK/KN73Nyl?=
 =?us-ascii?Q?0jFqV98OSVIJyp24mpmdqrEyAeol4ppIuLlqjREskaYXqNtbQnI59OLDcIbR?=
 =?us-ascii?Q?9fSEi0hY/KIXKYnfhCp4JCSl6fqWyfik9wCh1a1A2gweLcCIPtTLq+a6Csle?=
 =?us-ascii?Q?/R0IHwxPbS9h2TR7zfsHTn3CB2K9akKS0b5gjgYj0B0nWC9BvKRlqakJyqFr?=
 =?us-ascii?Q?u5T1P3klXACfCa243XAi+d89f4XzGsNSSJozQMvFo+Y3CAit/eEszCHZw6ze?=
 =?us-ascii?Q?JX2D2tFtN7tw9rF179Z72i2eoyihNXY8ULZa17mGrlTJDjje2kkwH2SSRvY7?=
 =?us-ascii?Q?kUtVFYtnniutLWD1VvfoRkqvzV4TOYxyqIaVro2Vp9pppBw/XmcQQpBEAYAk?=
 =?us-ascii?Q?h907P/YgBxrSx+9lRciatc3m4XNiPKdwFDMAJarJojczP+1hqOzG9j9BNoSY?=
 =?us-ascii?Q?qGpPI0FRPIVx56AiN06PH0liOh0o2sj+vDrNrPat2Xvz26EPTlwxEfeWSiEA?=
 =?us-ascii?Q?xQbeuwHByryC8uoKkwr65U7myzsK5J5UClBxIsIJDiOVjrEdLPg8WDht5Iu1?=
 =?us-ascii?Q?SrXql2yClwQ1OnF+IFYS7HI3Vgfr4CJjK/pvFazH7Q+CNrHyropc24FPkkw+?=
 =?us-ascii?Q?ZjCLCRinnLc/1o5kNP+lsHoA2HNh339vpTUuqEKIujynLp4P0Sbv6LJBzpns?=
 =?us-ascii?Q?nRzjAdehQMRUxBHfTXKKkKYYsSSrmQSg3qf59ZYkvKGgiUKOL774RK19z/ur?=
 =?us-ascii?Q?uCo3LqQ1oXDQ6H6PSwamSuAaa9G8VY3Qx2jiT7SUdjmNmikkCi3ebTyJEah9?=
 =?us-ascii?Q?6M867fMXl4klTljdxWztmjU6/7NR/yM0I2jC/5eZXs/hl38ao7Kx8cEIssZ4?=
 =?us-ascii?Q?cR6rfyyxtk1VxWL54sY2ffTtP3bMMoKGHEfjELrlA0a3FjJYVZdHQw0rchNZ?=
 =?us-ascii?Q?+LSU8LP9nwzMyqrA5ob42qov/IvEfrXVey/rFX5nn/w33txutPlN?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1feeb1fb-c736-4b05-8fed-08df55a25922
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7280.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 03:13:08.1129
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 787A8T2C0D79jLJukuKa+5GsqsayO2Jz0tiWoFuHdPWDR0lelqjg3rKwvYd6xirLRZ5YU9Lm+cboTTYoeXSIAEe28e7wer73xoEcLen7hL9aSYTWE/HgnAhh5n76KgeD
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUZPR04MB9746

From: Jeff Chen <jeff.chen_1@nxp.com>

Add two RF test mode commands for 802.11ax trigger based (TB) PPDU
tests:

  he_tb_tx:      make the device answer trigger frames with HE TB PPDUs
                 at the given TX power (-11 to 9 dBm)
  trigger_frame: make the device send trigger frames

trigger_frame values that are negative or do not fit their field in
the trigger frame are rejected with -EINVAL.

Signed-off-by: Jeff Chen <jeff.chen_1@nxp.com>
---
 drivers/net/wireless/nxp/nxpwifi/cfg.h     |  56 ++++++
 drivers/net/wireless/nxp/nxpwifi/debugfs.c | 195 +++++++++++++++++++++
 drivers/net/wireless/nxp/nxpwifi/fw.h      |  57 ++++++
 drivers/net/wireless/nxp/nxpwifi/sta_cmd.c |  72 ++++++++
 4 files changed, 380 insertions(+)

diff --git a/drivers/net/wireless/nxp/nxpwifi/cfg.h b/drivers/net/wireless/nxp/nxpwifi/cfg.h
index bbaf70006b47..a0ec6ba381c0 100644
--- a/drivers/net/wireless/nxp/nxpwifi/cfg.h
+++ b/drivers/net/wireless/nxp/nxpwifi/cfg.h
@@ -1033,12 +1033,17 @@ enum nxpwifi_mfg_cmd_id {
 	MFG_CMD_RFPWR			= 0x1033,
 	MFG_CMD_RF_BAND_AG		= 0x1034,
 	MFG_CMD_RF_CHANNELBW		= 0x1044,
+	MFG_CMD_CONFIG_MAC_HE_TB_TX	= 0x110a,
+	MFG_CMD_CONFIG_TRIGGER_FRAME	= 0x110c,
 	MFG_CMD_RADIO_MODE_CFG		= 0x1211,
 };
 
 /* TX power in dBm, or -1 for the firmware default TX power */
 #define NXPWIFI_MFG_TX_POWER_DEFAULT	(-1)
 #define NXPWIFI_MFG_TX_POWER_MAX	24
+/* TX power in dBm for HE TB PPDUs */
+#define NXPWIFI_MFG_HE_TB_TX_POWER_MIN	(-11)
+#define NXPWIFI_MFG_HE_TB_TX_POWER_MAX	9
 
 struct nxpwifi_mfg_generic {
 	u32 data1;
@@ -1080,6 +1085,53 @@ struct nxpwifi_mfg_tx_frame {
 	u8 bssid[ETH_ALEN];
 };
 
+struct nxpwifi_mfg_he_tb_tx {
+	u16 enable;
+	u16 qnum;
+	u16 aid;
+	u16 axq_mu_timer;
+	s16 tx_power;
+};
+
+struct nxpwifi_mfg_trigger_frame {
+	u32 enable_tx;
+	u32 standalone_hetb;
+	u8 frame_type;
+	u8 frame_subtype;
+	u16 duration;
+	/* common info */
+	u16 trigger_type;
+	u16 ul_len;
+	u16 more_tf;
+	u16 cs_required;
+	u16 ul_bw;
+	u16 ltf_type;
+	u16 ltf_mode;
+	u16 ltf_symbol;
+	u16 ul_stbc;
+	u16 ldpc_ess;
+	u16 ap_tx_pwr;
+	u16 pre_fec_pad_fct;
+	u16 pe_disambig;
+	u16 spatial_reuse;
+	u16 doppler;
+	u16 he_sig2;
+	/* user info */
+	u16 aid12;
+	u16 ru_alloc_reg;
+	u16 ru_alloc;
+	u16 ul_coding_type;
+	u16 ul_mcs;
+	u16 ul_dcm;
+	u16 ss_alloc;
+	u16 ul_target_rssi;
+	/* basic trigger user info */
+	u8 mpdu_mu_sf;
+	u8 tid_al;
+	u8 ac_pl;
+	u8 pref_ac;
+};
+
 /* Request and response of one HOST_CMD_MFG_COMMAND */
 struct nxpwifi_mfg_cmd {
 	u32 mfg_cmd;
@@ -1089,6 +1141,8 @@ struct nxpwifi_mfg_cmd {
 		struct nxpwifi_mfg_generic generic;
 		struct nxpwifi_mfg_tx_cont tx_cont;
 		struct nxpwifi_mfg_tx_frame tx_frame;
+		struct nxpwifi_mfg_he_tb_tx he_tb_tx;
+		struct nxpwifi_mfg_trigger_frame trigger_frame;
 	} param;
 };
 
@@ -1109,6 +1163,8 @@ struct nxpwifi_mfg_state {
 	u32 rx_pkt_fcs_error;
 	struct nxpwifi_mfg_tx_cont tx_cont;
 	struct nxpwifi_mfg_tx_frame tx_frame;
+	struct nxpwifi_mfg_he_tb_tx he_tb_tx;
+	struct nxpwifi_mfg_trigger_frame trigger_frame;
 };
 
 #endif /* !_NXPWIFI_CFG_H_ */
diff --git a/drivers/net/wireless/nxp/nxpwifi/debugfs.c b/drivers/net/wireless/nxp/nxpwifi/debugfs.c
index 960a2566768b..13a537f51409 100644
--- a/drivers/net/wireless/nxp/nxpwifi/debugfs.c
+++ b/drivers/net/wireless/nxp/nxpwifi/debugfs.c
@@ -1023,6 +1023,10 @@ nxpwifi_twt_information_write(struct file *file, const char __user *ubuf,
  *            <short_pre> <sub_ch> <sgi> <adv_coding> <txbf> <gf> <stbc>
  *            <bw> <num_pkt> <max_pe> <beam_change> <dcm> <doppler>
  *            <midp> <qnum> <bssid>
+ *   he_tb_tx <enable> <qnum> <aid> <axq_mu_timer> <tx_power>
+ *   trigger_frame <enable> <standalone_hetb> <type> <subtype> <duration>
+ *                 <16 common info fields> <8 user info fields>
+ *                 <4 basic trigger user info fields>
  *
  * "key=value" is accepted as well as "key value". All commands except
  * rf_test_mode are rejected while RF test mode is off. Normal operation
@@ -1376,6 +1380,161 @@ static int nxpwifi_mfg_tx_frame(struct nxpwifi_private *priv, char *args,
 	return ret;
 }
 
+static int nxpwifi_mfg_he_tb_tx(struct nxpwifi_private *priv, char *args,
+				struct nxpwifi_mfg_cmd *cmd)
+{
+	struct nxpwifi_mfg_state *mfg = &priv->adapter->mfg;
+	struct nxpwifi_mfg_he_tb_tx *tb = &cmd->param.he_tb_tx;
+	s64 v[5];
+	int i, n, ret;
+
+	n = nxpwifi_mfg_parse_ints(args, v, ARRAY_SIZE(v));
+
+	if (n < 1 || v[0] < 0 || v[0] > 1)
+		return -EINVAL;
+
+	memset(tb, 0, sizeof(*tb));
+
+	if (v[0]) {
+		if (n != ARRAY_SIZE(v) ||
+		    v[4] < NXPWIFI_MFG_HE_TB_TX_POWER_MIN ||
+		    v[4] > NXPWIFI_MFG_HE_TB_TX_POWER_MAX)
+			return -EINVAL;
+
+		for (i = 1; i < 4; i++)
+			if (v[i] < 0 || v[i] > U16_MAX)
+				return -EINVAL;
+
+		tb->enable = v[0];
+		tb->qnum = v[1];
+		tb->aid = v[2];
+		tb->axq_mu_timer = v[3];
+		tb->tx_power = v[4];
+	} else if (n != 1) {
+		return -EINVAL;
+	}
+
+	cmd->mfg_cmd = MFG_CMD_CONFIG_MAC_HE_TB_TX;
+	ret = nxpwifi_mfg_send(priv, cmd);
+
+	if (!ret)
+		mfg->he_tb_tx = *tb;
+
+	return ret;
+}
+
+#define NXPWIFI_MFG_TRIGGER_FRAME_ARGS	33
+
+/* Field mask of each trigger_frame argument, in argument order */
+static const u64 nxpwifi_mfg_trig_masks[NXPWIFI_MFG_TRIGGER_FRAME_ARGS] = {
+	BIT(0),				/* enable */
+	U32_MAX,			/* standalone_hetb */
+	IEEE80211_FCTL_FTYPE,
+	IEEE80211_FCTL_STYPE,
+	U16_MAX,			/* duration */
+	MFG_TRIG_COMM_TRIGGER_TYPE,
+	MFG_TRIG_COMM_UL_LEN,
+	MFG_TRIG_COMM_MORE_TF,
+	MFG_TRIG_COMM_CS_REQUIRED,
+	MFG_TRIG_COMM_UL_BW,
+	MFG_TRIG_COMM_LTF_TYPE,
+	MFG_TRIG_COMM_LTF_MODE,
+	MFG_TRIG_COMM_LTF_SYMBOL,
+	MFG_TRIG_COMM_UL_STBC,
+	MFG_TRIG_COMM_LDPC_ESS,
+	MFG_TRIG_COMM_AP_TX_PWR,
+	MFG_TRIG_COMM_PRE_FEC_PAD,
+	MFG_TRIG_COMM_PE_DISAMBIG,
+	MFG_TRIG_COMM_SPATIAL_REUSE,
+	MFG_TRIG_COMM_DOPPLER,
+	MFG_TRIG_COMM_HE_SIG2,
+	MFG_TRIG_USER_AID12,
+	MFG_TRIG_USER_RU_ALLOC_REG,
+	MFG_TRIG_USER_RU_ALLOC,
+	MFG_TRIG_USER_UL_CODING,
+	MFG_TRIG_USER_UL_MCS,
+	MFG_TRIG_USER_UL_DCM,
+	MFG_TRIG_USER_SS_ALLOC,
+	MFG_TRIG_USER_UL_TARGET_RSSI,
+	MFG_TRIG_BASIC_MPDU_MU_SF,
+	MFG_TRIG_BASIC_TID_AL,
+	MFG_TRIG_BASIC_AC_PL,
+	MFG_TRIG_BASIC_PREF_AC,
+};
+
+static int nxpwifi_mfg_trigger_frame(struct nxpwifi_private *priv,
+				     char *args, struct nxpwifi_mfg_cmd *cmd)
+{
+	struct nxpwifi_mfg_state *mfg = &priv->adapter->mfg;
+	struct nxpwifi_mfg_trigger_frame *tf = &cmd->param.trigger_frame;
+	s64 v[NXPWIFI_MFG_TRIGGER_FRAME_ARGS];
+	int i, n, ret;
+
+	n = nxpwifi_mfg_parse_ints(args, v, ARRAY_SIZE(v));
+
+	if (n < 1)
+		return -EINVAL;
+
+	/* Reject values that do not fit their trigger frame field */
+	for (i = 0; i < n; i++) {
+		u64 mask = nxpwifi_mfg_trig_masks[i];
+
+		if (v[i] < 0 || v[i] > mask >> __ffs64(mask))
+			return -EINVAL;
+	}
+
+	memset(tf, 0, sizeof(*tf));
+
+	if (v[0]) {
+		if (n != ARRAY_SIZE(v))
+			return -EINVAL;
+
+		tf->enable_tx = v[0];
+		tf->standalone_hetb = v[1];
+		tf->frame_type = v[2];
+		tf->frame_subtype = v[3];
+		tf->duration = v[4];
+		tf->trigger_type = v[5];
+		tf->ul_len = v[6];
+		tf->more_tf = v[7];
+		tf->cs_required = v[8];
+		tf->ul_bw = v[9];
+		tf->ltf_type = v[10];
+		tf->ltf_mode = v[11];
+		tf->ltf_symbol = v[12];
+		tf->ul_stbc = v[13];
+		tf->ldpc_ess = v[14];
+		tf->ap_tx_pwr = v[15];
+		tf->pre_fec_pad_fct = v[16];
+		tf->pe_disambig = v[17];
+		tf->spatial_reuse = v[18];
+		tf->doppler = v[19];
+		tf->he_sig2 = v[20];
+		tf->aid12 = v[21];
+		tf->ru_alloc_reg = v[22];
+		tf->ru_alloc = v[23];
+		tf->ul_coding_type = v[24];
+		tf->ul_mcs = v[25];
+		tf->ul_dcm = v[26];
+		tf->ss_alloc = v[27];
+		tf->ul_target_rssi = v[28];
+		tf->mpdu_mu_sf = v[29];
+		tf->tid_al = v[30];
+		tf->ac_pl = v[31];
+		tf->pref_ac = v[32];
+	} else if (n != 1) {
+		return -EINVAL;
+	}
+
+	cmd->mfg_cmd = MFG_CMD_CONFIG_TRIGGER_FRAME;
+	ret = nxpwifi_mfg_send(priv, cmd);
+
+	if (!ret)
+		mfg->trigger_frame = *tf;
+
+	return ret;
+}
+
 static const struct nxpwifi_mfg_op {
 	const char *name;
 	int (*handler)(struct nxpwifi_private *priv, char *args,
@@ -1391,6 +1550,8 @@ static const struct nxpwifi_mfg_op {
 	{ "get_and_reset_per", nxpwifi_mfg_get_per },
 	{ "tx_continuous", nxpwifi_mfg_tx_cont },
 	{ "tx_frame", nxpwifi_mfg_tx_frame },
+	{ "he_tb_tx", nxpwifi_mfg_he_tb_tx },
+	{ "trigger_frame", nxpwifi_mfg_trigger_frame },
 };
 
 static ssize_t
@@ -1461,6 +1622,8 @@ static int nxpwifi_rf_test_show(struct seq_file *s, void *data)
 	const struct nxpwifi_mfg_state *mfg = &adapter->mfg;
 	const struct nxpwifi_mfg_tx_cont *tc = &mfg->tx_cont;
 	const struct nxpwifi_mfg_tx_frame *tf = &mfg->tx_frame;
+	const struct nxpwifi_mfg_he_tb_tx *tb = &mfg->he_tb_tx;
+	const struct nxpwifi_mfg_trigger_frame *trig = &mfg->trigger_frame;
 
 	mutex_lock(&adapter->mfg_lock);
 
@@ -1507,6 +1670,38 @@ static int nxpwifi_rf_test_show(struct seq_file *s, void *data)
 
 	seq_putc(s, '\n');
 
+	seq_printf(s, "he_tb_tx=%u", tb->enable);
+
+	if (tb->enable)
+		seq_printf(s, " %u %u %u %d", tb->qnum, tb->aid,
+			   tb->axq_mu_timer, tb->tx_power);
+
+	seq_putc(s, '\n');
+
+	seq_printf(s, "trigger_frame=%u", trig->enable_tx);
+
+	if (trig->enable_tx) {
+		seq_printf(s, " %u %u %u %u", trig->standalone_hetb,
+			   trig->frame_type, trig->frame_subtype,
+			   trig->duration);
+		seq_printf(s,
+			   " %u %u %u %u %u %u %u %u %u %u %u %u %u %u %u %u",
+			   trig->trigger_type, trig->ul_len, trig->more_tf,
+			   trig->cs_required, trig->ul_bw, trig->ltf_type,
+			   trig->ltf_mode, trig->ltf_symbol, trig->ul_stbc,
+			   trig->ldpc_ess, trig->ap_tx_pwr,
+			   trig->pre_fec_pad_fct, trig->pe_disambig,
+			   trig->spatial_reuse, trig->doppler, trig->he_sig2);
+		seq_printf(s, " %u %u %u %u %u %u %u %u %u %u %u %u",
+			   trig->aid12, trig->ru_alloc_reg, trig->ru_alloc,
+			   trig->ul_coding_type, trig->ul_mcs, trig->ul_dcm,
+			   trig->ss_alloc, trig->ul_target_rssi,
+			   trig->mpdu_mu_sf, trig->tid_al, trig->ac_pl,
+			   trig->pref_ac);
+	}
+
+	seq_putc(s, '\n');
+
 out:
 	mutex_unlock(&adapter->mfg_lock);
 
diff --git a/drivers/net/wireless/nxp/nxpwifi/fw.h b/drivers/net/wireless/nxp/nxpwifi/fw.h
index cf16da4028f8..fc78dbf613ef 100644
--- a/drivers/net/wireless/nxp/nxpwifi/fw.h
+++ b/drivers/net/wireless/nxp/nxpwifi/fw.h
@@ -2433,6 +2433,61 @@ struct host_cmd_mfg_tx_frame {
 	__le32 qnum;
 } __packed;
 
+struct host_cmd_mfg_he_tb_tx {
+	__le16 enable;
+	__le16 qnum;
+	__le16 aid;
+	__le16 axq_mu_timer;
+	__le16 tx_power;
+} __packed;
+
+/* Trigger frame common info, IEEE 802.11ax */
+#define MFG_TRIG_COMM_TRIGGER_TYPE	GENMASK_ULL(3, 0)
+#define MFG_TRIG_COMM_UL_LEN		GENMASK_ULL(15, 4)
+#define MFG_TRIG_COMM_MORE_TF		BIT_ULL(16)
+#define MFG_TRIG_COMM_CS_REQUIRED	BIT_ULL(17)
+#define MFG_TRIG_COMM_UL_BW		GENMASK_ULL(19, 18)
+#define MFG_TRIG_COMM_LTF_TYPE		GENMASK_ULL(21, 20)
+#define MFG_TRIG_COMM_LTF_MODE		BIT_ULL(22)
+#define MFG_TRIG_COMM_LTF_SYMBOL	GENMASK_ULL(25, 23)
+#define MFG_TRIG_COMM_UL_STBC		BIT_ULL(26)
+#define MFG_TRIG_COMM_LDPC_ESS		BIT_ULL(27)
+#define MFG_TRIG_COMM_AP_TX_PWR		GENMASK_ULL(33, 28)
+#define MFG_TRIG_COMM_PRE_FEC_PAD	GENMASK_ULL(35, 34)
+#define MFG_TRIG_COMM_PE_DISAMBIG	BIT_ULL(36)
+#define MFG_TRIG_COMM_SPATIAL_REUSE	GENMASK_ULL(52, 37)
+#define MFG_TRIG_COMM_DOPPLER		BIT_ULL(53)
+#define MFG_TRIG_COMM_HE_SIG2		GENMASK_ULL(62, 54)
+
+/* Trigger frame user info, bits 0-31 and bits 32-39 */
+#define MFG_TRIG_USER_AID12		GENMASK(11, 0)
+#define MFG_TRIG_USER_RU_ALLOC_REG	BIT(12)
+#define MFG_TRIG_USER_RU_ALLOC		GENMASK(19, 13)
+#define MFG_TRIG_USER_UL_CODING		BIT(20)
+#define MFG_TRIG_USER_UL_MCS		GENMASK(24, 21)
+#define MFG_TRIG_USER_UL_DCM		BIT(25)
+#define MFG_TRIG_USER_SS_ALLOC		GENMASK(31, 26)
+#define MFG_TRIG_USER_UL_TARGET_RSSI	GENMASK(6, 0)
+
+/* Basic trigger frame user info */
+#define MFG_TRIG_BASIC_MPDU_MU_SF	GENMASK(1, 0)
+#define MFG_TRIG_BASIC_TID_AL		GENMASK(4, 2)
+#define MFG_TRIG_BASIC_AC_PL		BIT(5)
+#define MFG_TRIG_BASIC_PREF_AC		GENMASK(7, 6)
+
+struct host_cmd_mfg_trigger_frame {
+	__le32 enable_tx;
+	__le32 standalone_hetb;
+	__le16 frame_ctrl;
+	__le16 duration;
+	u8 dest_addr[ETH_ALEN];
+	u8 src_addr[ETH_ALEN];
+	__le64 common_info;
+	__le32 user_info;
+	u8 user_info_rssi;
+	u8 basic_user_info;
+} __packed;
+
 struct host_cmd_ds_mfg_cmd {
 	__le32 mfg_cmd;
 	__le16 action;
@@ -2442,6 +2497,8 @@ struct host_cmd_ds_mfg_cmd {
 		struct host_cmd_mfg_generic generic;
 		struct host_cmd_mfg_tx_cont tx_cont;
 		struct host_cmd_mfg_tx_frame tx_frame;
+		struct host_cmd_mfg_he_tb_tx he_tb_tx;
+		struct host_cmd_mfg_trigger_frame trigger_frame;
 	} param;
 } __packed;
 
diff --git a/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c b/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c
index 8eeba186edde..98d150595607 100644
--- a/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c
+++ b/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c
@@ -3101,6 +3101,68 @@ nxpwifi_mfg_build_tx_frame(struct host_cmd_mfg_tx_frame *cmd,
 	cmd->qnum = cpu_to_le32(tf->qnum);
 }
 
+static void
+nxpwifi_mfg_build_he_tb_tx(struct host_cmd_mfg_he_tb_tx *cmd,
+			   const struct nxpwifi_mfg_he_tb_tx *tb)
+{
+	cmd->enable = cpu_to_le16(tb->enable);
+	cmd->qnum = cpu_to_le16(tb->qnum);
+	cmd->aid = cpu_to_le16(tb->aid);
+	cmd->axq_mu_timer = cpu_to_le16(tb->axq_mu_timer);
+	cmd->tx_power = cpu_to_le16(tb->tx_power);
+}
+
+static void
+nxpwifi_mfg_build_trigger_frame(struct host_cmd_mfg_trigger_frame *cmd,
+				const struct nxpwifi_mfg_trigger_frame *tf)
+{
+	u64 common;
+	u32 user;
+	u16 fc;
+
+	cmd->enable_tx = cpu_to_le32(tf->enable_tx);
+	cmd->standalone_hetb = cpu_to_le32(tf->standalone_hetb);
+	fc = FIELD_PREP(IEEE80211_FCTL_FTYPE, tf->frame_type) |
+	     FIELD_PREP(IEEE80211_FCTL_STYPE, tf->frame_subtype);
+	cmd->frame_ctrl = cpu_to_le16(fc);
+	cmd->duration = cpu_to_le16(tf->duration);
+
+	common = FIELD_PREP(MFG_TRIG_COMM_TRIGGER_TYPE, tf->trigger_type) |
+		 FIELD_PREP(MFG_TRIG_COMM_UL_LEN, tf->ul_len) |
+		 FIELD_PREP(MFG_TRIG_COMM_MORE_TF, tf->more_tf) |
+		 FIELD_PREP(MFG_TRIG_COMM_CS_REQUIRED, tf->cs_required) |
+		 FIELD_PREP(MFG_TRIG_COMM_UL_BW, tf->ul_bw) |
+		 FIELD_PREP(MFG_TRIG_COMM_LTF_TYPE, tf->ltf_type) |
+		 FIELD_PREP(MFG_TRIG_COMM_LTF_MODE, tf->ltf_mode) |
+		 FIELD_PREP(MFG_TRIG_COMM_LTF_SYMBOL, tf->ltf_symbol) |
+		 FIELD_PREP(MFG_TRIG_COMM_UL_STBC, tf->ul_stbc) |
+		 FIELD_PREP(MFG_TRIG_COMM_LDPC_ESS, tf->ldpc_ess) |
+		 FIELD_PREP(MFG_TRIG_COMM_AP_TX_PWR, tf->ap_tx_pwr) |
+		 FIELD_PREP(MFG_TRIG_COMM_PRE_FEC_PAD, tf->pre_fec_pad_fct) |
+		 FIELD_PREP(MFG_TRIG_COMM_PE_DISAMBIG, tf->pe_disambig) |
+		 FIELD_PREP(MFG_TRIG_COMM_SPATIAL_REUSE, tf->spatial_reuse) |
+		 FIELD_PREP(MFG_TRIG_COMM_DOPPLER, tf->doppler) |
+		 FIELD_PREP(MFG_TRIG_COMM_HE_SIG2, tf->he_sig2);
+	cmd->common_info = cpu_to_le64(common);
+
+	user = FIELD_PREP(MFG_TRIG_USER_AID12, tf->aid12) |
+	       FIELD_PREP(MFG_TRIG_USER_RU_ALLOC_REG, tf->ru_alloc_reg) |
+	       FIELD_PREP(MFG_TRIG_USER_RU_ALLOC, tf->ru_alloc) |
+	       FIELD_PREP(MFG_TRIG_USER_UL_CODING, tf->ul_coding_type) |
+	       FIELD_PREP(MFG_TRIG_USER_UL_MCS, tf->ul_mcs) |
+	       FIELD_PREP(MFG_TRIG_USER_UL_DCM, tf->ul_dcm) |
+	       FIELD_PREP(MFG_TRIG_USER_SS_ALLOC, tf->ss_alloc);
+	cmd->user_info = cpu_to_le32(user);
+	cmd->user_info_rssi = FIELD_PREP(MFG_TRIG_USER_UL_TARGET_RSSI,
+					 tf->ul_target_rssi);
+
+	cmd->basic_user_info =
+		FIELD_PREP(MFG_TRIG_BASIC_MPDU_MU_SF, tf->mpdu_mu_sf) |
+		FIELD_PREP(MFG_TRIG_BASIC_TID_AL, tf->tid_al) |
+		FIELD_PREP(MFG_TRIG_BASIC_AC_PL, tf->ac_pl) |
+		FIELD_PREP(MFG_TRIG_BASIC_PREF_AC, tf->pref_ac);
+}
+
 static int
 nxpwifi_cmd_sta_mfg_cmd(struct nxpwifi_private *priv,
 			struct host_cmd_ds_command *cmd,
@@ -3136,6 +3198,16 @@ nxpwifi_cmd_sta_mfg_cmd(struct nxpwifi_private *priv,
 					   &cfg->param.tx_frame);
 		len = sizeof(mfg->param.tx_frame);
 		break;
+	case MFG_CMD_CONFIG_MAC_HE_TB_TX:
+		nxpwifi_mfg_build_he_tb_tx(&mfg->param.he_tb_tx,
+					   &cfg->param.he_tb_tx);
+		len = sizeof(mfg->param.he_tb_tx);
+		break;
+	case MFG_CMD_CONFIG_TRIGGER_FRAME:
+		nxpwifi_mfg_build_trigger_frame(&mfg->param.trigger_frame,
+						&cfg->param.trigger_frame);
+		len = sizeof(mfg->param.trigger_frame);
+		break;
 	default:
 		return -EINVAL;
 	}
-- 
2.34.1

