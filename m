Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798699426;
	b=bD/dHgM3EXSJC8w3buY9yos3AE4zrxl84DcI2BpTC1bd/oL5mo/gaCBZpqR5E4eHM5Lu
	 gpNvXAQtuNqsN0jn0kNFlzUM6P3MiyPBJjFwV3JRbdx79ijctk3iMH9VeSXpQ80NmJTS8
	 kfXt915Fd+M7TF3f6GvHxlcuSLXgEq+LBM7B836Ylsq/Qj/wdZXvz+RAz0hur1CXW3MRj
	 yT6qhjHKM59Yp5YmF4mxs/7xqhhoc05sQkb0HbZxRLKd8wzzGf67F99FkT8T8lR1X6WFw
	 qSdaw8XBsS0VXZF/6xHQrwe4kpGFvxBu+iI7Blr+hW9/en43OH9/H7U0MAbXoV4Ix7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699426;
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
	bh=c/G5DjR1CF5PpmnmCli1lv0HnuVVRosDCO2iA5UuhrI=;
	b=swA13fv22H9RKbDsiGn+Tp4O+U8K68GlOB/3YYqDCb0wY2cSb5xi4p0x0ZDjI0U3EOfz
	 bw6J10xheSr4WWDHl8JP3xXgpEOofDZ3LP/TaR5AMvBquMRI6gUZYPbiqwDS7R4rzdJCk
	 PRlYwp7w96j8LvgBfQlV9ApWzaG04ejjPNNsd/8RLt12e7jCfJnc0KVSyVCJIg0segBw1
	 OL9vTVYe84ZI49x2RXATnczsaw27/1abKBl5KAAwWZOmOarcwhYDcY5H0tZnmGiRL1x2F
	 CQ64ZoyJAu4X53II7p7RzHvk1Lrkgiy6Tg0XkzFHlknOND0GJJKg6wEFtaIeYn77/Bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=c+aMGAI9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.1
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011001.outbound.protection.outlook.com [52.101.65.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D17606A683
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 06:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92D17606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=c+aMGAI9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gnyjTUNHXEJ9H1BJoQSRY0a77lQxO3FsXJtyXMA7bEY2yWHCX2h2Ef0EE1xz+OQ5k2W1LMamoVF4Pf530JpPcKbzPXkpN/+nUNf5F7fYmdd3yyGJ+5/Xlme9QtDpXctDga0SY9BZfhHmR3VnwQEVCk0+qDWIUtGmUfws1MNyf3uromIP5snyDKGOfmrYwycEz4WiEhg8KP3DcxmASSC74HsMtAlrddtGMZMKMtjGd22eddMhgdKpw4GrFY6x0O4BeUr16l+LVDYDBfom3KqJVMg37FgnrSFCRTqgo06uz49XrNZtk/0oUQ3C4N/HBdZDjBGvfrlAwjwQN+rIxDoWoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c/G5DjR1CF5PpmnmCli1lv0HnuVVRosDCO2iA5UuhrI=;
 b=bh1fvBAP+oKOaFqt13paOLCKKv/bJzIQh9RdGvWhOJ1tbXTVCcU48qpXXxmCgv2ZE913lbdn8kIAFdEc6Q6Fx2p+4+T14OOZZLs8g+JEwbD65/IGPuKs5naSZkl/DFsiLb/YJira8JvDk13IG4qflQltmD4Yza5avMI8auHetsKQUTfL+t3tDah+E7vd9jH41ELsuT6OKRR3TkVPvf/TgyKVz0PO/zSI6XJmC8WkjLJMTWimCbsBDEZyT1ImTA9mSuiadPrvhz85Kr+CkKeqkF/bEPDIq9PYNPi47PjAkVALwUB/ACmC8w7/ONfrLz84ofcEST7V6UfPebeOAcmQkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c/G5DjR1CF5PpmnmCli1lv0HnuVVRosDCO2iA5UuhrI=;
 b=c+aMGAI9SAJGOtj2SyjzEGwQGSIOFpfpdC0CghiXKQIoPKS4PMlUwclV9Vf1iWxGveKSCZiIhh+CdepgLMKvsvuKuDpt2nnzw3OviBFH+KnuENjECM/aXa6e9CPAoF+ZiG1MjA3MoawF+XG5kg7F4HjzBkCM3kbqO+IQl+52w+ozYW11o4lWkc/N9oEBaT7r5FqVHx/WFf2fj4E0+rFU6PRZ+AZflTTiegc4vjr7wcCZUd2EdjF0M08XmbK2AKOJcBDhWO2kItF1B6lWfktU8sKqZDjQBt/84wJWmndSkG6dpcQlBlFGPULS3IFWpPpuOgOIUaW1ZWMx53kO2mrAtw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com (2603:10a6:800:1af::22)
 by BR0PR04MB324285.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 31 Dec
 2026 06:43:41 +0000
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859]) by VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859%4]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 06:43:41 +0000
From: jeff.chen_1@oss.nxp.com
To: linux-wireless@vger.kernel.org
Cc: johannes@sipsolutions.net,
	francesco@dolcini.it,
	Jeff Chen <jeff.chen_1@nxp.com>
Subject: [PATCH wireless-next v2 1/2] wifi: nxpwifi: add firmware TRPC command support
Date: Thu, 31 Dec 2026 14:42:44 +0800
Message-Id: <20261231064245.1352683-2-jeff.chen_1@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261231064245.1352683-1-jeff.chen_1@oss.nxp.com>
References: <20261231064245.1352683-1-jeff.chen_1@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TP0P295CA0011.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:2::17) To VE1PR04MB7280.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7280:EE_|BR0PR04MB324285:EE_
X-MS-PublicTrafficType: Email
client-request-id: c4343c20-b9fa-4e25-97ab-cc65f2841448
request-id: c3db3078-baf3-4d4e-2114-08df67096854
X-MS-Office365-Filtering-Correlation-Id: c3db3078-baf3-4d4e-2114-08df67096854
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|23010399003|366016|376014|19092799006|1800799024|11063799006|56012099006|6133799003|22082099003|18002099003|261026140227099003|261026135527099003|261026121527099003|261028144727099003|261022113327099003|261022075727099003|261021133027099003|261021130227099003|261022105027099003|261022115727099003|261021123027099003|261021135927099003|261021121427099003|261009223027099003|261009221227099003|261102123227099003|261026130827099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	L6hYCoSOOnEVBvpxLLQRiLUQqxHlpQeLVBEGfFYZJgu5jPrWehLN4lEPcsC1I0KwNOOYnLJ+npwjNP1IZNxUW9Cs5GKKYCNcOjGCSOBHfUEY/EXR++PfTgftD/J/cIW6mwvpMaFrFnFakFsxoANJKzwA4Aqp4ADMi6Pgc/dkFfdvYsu1/LvXh/I1k3+pzU7nQKk5GHxXzsI2OtT6YOGbSvN3Sb78kdU0pTwvZ31wBJxnpY0cch3LQYP8sS7nM5opPhxRngkZp26o/b7WqszP8+1OJhhr/xUpCxaRb3gQvF40I01hm4I3J9eYUh53qL6+ptMjZyNzXrF/deNiKgVmCHBcWPCS0r3XAAf5lL/Nk3ljk/SnMNHCLGuWlQLrMpJK8grXfSxUuUN8RZYXFB2w0lboyrlVYtO5LoiqIZ9xW+YXrmXXpM6wyeWbGuADXlANEoDlchZiuaILnV7QDxdzTvyjpFwKeatOeyRLYjrFgWDmGGfUKw3e8N4ec1wBUt+ikuVlCwsysQo8tAovYGegSkLPqjQoXbc0hLqrWcSl1FZUdG54n/5+xEScDLdSHUxw8VLKddxn7PpGMVDlLJ863nlkWagIO4t1i5/1E7I32iYab9vj/gPbbCM3m1Zi28RojkUMnQnVDD73x0ScFwNXYzkg4CMQJfThZ4LSMA4Aq6s=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(19092799006)(1800799024)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261026140227099003)(261026135527099003)(261026121527099003)(261028144727099003)(261022113327099003)(261022075727099003)(261021133027099003)(261021130227099003)(261022105027099003)(261022115727099003)(261021123027099003)(261021135927099003)(261021121427099003)(261009223027099003)(261009221227099003)(261102123227099003)(261026130827099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?5NufiB8TO6OMRMVOnbut+0/u5q6omr6VtFta78dT3Ptis2Mx1rnceCVyBb/5?=
 =?us-ascii?Q?FIAaiuXYO5D1tzHUVBEiwmNLvNr5uHZeH6YhjY1X0UNIvOxjEZ5r1w/hMIkz?=
 =?us-ascii?Q?DA5D8SmdQDlNAu8jYWzuhlyxl8ObZX+5uXTS9L1dN+tVxmM3kHMXwboQQiKK?=
 =?us-ascii?Q?EwSTe7wNWbM2uieMt2dtG7dbS8cgFFj/qWKB+YQlumzI2h9lvILsKrTmKNcq?=
 =?us-ascii?Q?ortyslOXbDik7FQDxzisTkXuoXUeIWfG3MwlttzLbgt85Z17vhdeB5eAvIoE?=
 =?us-ascii?Q?sLgU8rDf2qPQSOF3sKgaSfMqWfv97ZDgV+Cb4JFPUW4ea9hmr/hQQJcr42I3?=
 =?us-ascii?Q?H1lib9wpwG+KA2r0X+Ptf1SbBfAL9Btk2eiuv0UlhdW/n5rLG4gjMOnUMvd0?=
 =?us-ascii?Q?HTNNSlUzWM/1t4rhVoPVNJH9jBy6E2owFBHMmkhT+btFX2wuV6qEhGjyjh4g?=
 =?us-ascii?Q?akdg77NKnGRwjeKawVFpQjTRXVg2e1WuLIEmo1uEcDkoB3+z+RreVR0R2xwy?=
 =?us-ascii?Q?VIYzdUl2beQaDL1iruDi+Ofrzw+5aS2fqGGTWqqf6LThjP00YrN1RYzF/z2X?=
 =?us-ascii?Q?ikt+GKfnNT3UtWYPaCEZy9w4b9M+KRO33+NGCgo0j1KCYxyZaNFdKFFAlZ+3?=
 =?us-ascii?Q?5q5owtFmKsMbkYcksnG0wSQP0ovCI2Fq2EBHnQX/oiOqII4NYEd9wQFLwTL8?=
 =?us-ascii?Q?rdFTv8Y/QijEMssYmg0hwSjnucx9LQWap01iOY1TRsnHll1BX+1xaDFrOEwi?=
 =?us-ascii?Q?nzT7jt5HLMbPvVmcOpROnu+opLA3FNDGzfBo/QbT+/xOuyQWTRgbhwtUWP9i?=
 =?us-ascii?Q?SUpwp2W9UnKqLm4smE7dUjsfZdoks5qGuQH9lNWfqERVDNtse/wSJZlQU26o?=
 =?us-ascii?Q?fuP14gj1vJhfcmBIciUYak6hWfuxQ26JQtOHYC+L7Q0cNFbl1bjJVUbDzoEb?=
 =?us-ascii?Q?uHVJvmosvDcINGl1W6maXYUKbZMI3OhkVWs+A1Qw39LQCpwGwr0CjaxBft/F?=
 =?us-ascii?Q?fp/LClF/gWWQ/OoCaD8NKCsdLncb7RL8wOahEdFy/mWjm+eFaPTipikjz9ML?=
 =?us-ascii?Q?CPTuyyRggSBHo6O57Pl2YqxteB9DUl3BFlF5iBBcjgkE9XKmR9EpcJkiUkEB?=
 =?us-ascii?Q?BIvcz0e2uC2iqocEjzfge77hlP2NOjiqdGRSvlv2HnU/B5T1vUFrq1wU2syV?=
 =?us-ascii?Q?xy5kqUoyw4DRmACTNQZMj1K21/lzkTmfFbpqKSO7z8trdYcCHi2lkB6Vgxke?=
 =?us-ascii?Q?UiE99aCdXbW/hlWyZAsstswBsnryrfBPVtpamqnjZduLnRbao3hcA4HGt8F2?=
 =?us-ascii?Q?93T8p8bDCbXV2zcxsP1Dv4XiDAXPyZMcrhtH+pWUcts8UnXZLh/oFI39JsUC?=
 =?us-ascii?Q?3JpRMdQB9vvJBpr4AdEbYs2BybKRP0ZmB3CGKLg1Tfv9oQmJln7Via4NfFK7?=
 =?us-ascii?Q?yr0U0yWAVxiCtWjbqCAX0sPv6NhdRmoqNgjs8kFmVlno7Ch/7F2EPev7RYi6?=
 =?us-ascii?Q?UkttmU35FV70AQQiKNCgO7jrv+cBSaf8LWgSjNoeheFIrfY6O6Cz1q5WaIVF?=
 =?us-ascii?Q?3yR7KlhO55N3KusW2aSkIwU8Y8YgTHOPcR+a5HCvTnE6qrRMHn2/4MfpFhyE?=
 =?us-ascii?Q?B5JNI1LfzehW8ZSFeKYF8GK/K3Ub1TXKeU+Y7/SHNCpVdvEQ9VS4AFd0ViJ4?=
 =?us-ascii?Q?PDc4pS4nq8hBoDb+k1UXaV1YzGEkPAe5qlT1Yik1Ix2FpqYz21qScMRZcs3l?=
 =?us-ascii?Q?Nu+CxaPs8NdFSCI1LzXM7BAvM/99Y0ylzZ9nkEz6gYM/NtjtKDqr?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c3db3078-baf3-4d4e-2114-08df67096854
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7280.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 06:43:41.5912
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XvwQ6ug/cEBgXpiNnl58742sLGV1VGhLdXWxHo8G5TDFM3H/WtJKsKU+0BauD4aAxLY8rkJoUucF8dvPINPvxbIFCxf3Il5QrdL1pakv3Ia8i4Tr6/30E0DIrSImTqAX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR0PR04MB324285

From: Jeff Chen <jeff.chen_1@nxp.com>

Add support for the firmware Channel TRPC Configuration command,
which allows reading and updating TX power limits for individual
sub-bands.

Implement command preparation and response handling for GET and
SET operations.

Signed-off-by: Jeff Chen <jeff.chen_1@nxp.com>
---
 drivers/net/wireless/nxp/nxpwifi/cfg.h     | 10 ++++
 drivers/net/wireless/nxp/nxpwifi/fw.h      |  8 +++
 drivers/net/wireless/nxp/nxpwifi/main.h    |  2 +
 drivers/net/wireless/nxp/nxpwifi/sta_cfg.c |  8 +++
 drivers/net/wireless/nxp/nxpwifi/sta_cmd.c | 64 ++++++++++++++++++++++
 5 files changed, 92 insertions(+)

diff --git a/drivers/net/wireless/nxp/nxpwifi/cfg.h b/drivers/net/wireless/nxp/nxpwifi/cfg.h
index a0ec6ba381c0..745dc1b7d7c1 100644
--- a/drivers/net/wireless/nxp/nxpwifi/cfg.h
+++ b/drivers/net/wireless/nxp/nxpwifi/cfg.h
@@ -758,6 +758,16 @@ struct nxpwifi_ds_coalesce_cfg {
 	struct nxpwifi_coalesce_rule rule[NXPWIFI_COALESCE_MAX_RULES];
 };
 
+/* Host-side helper for the channel TRPC command. */
+struct nxpwifi_ds_chan_trpc_cfg {
+	u32 len;
+	u16 action;
+	u16 subband;
+	u8 tlvbuffer[];
+};
+
+#define NXPWIFI_MAX_TRPC_BUF (4 * 1024)
+
 struct nxpwifi_11ax_he_cap_cfg {
 	u16 id;
 	u16 len;
diff --git a/drivers/net/wireless/nxp/nxpwifi/fw.h b/drivers/net/wireless/nxp/nxpwifi/fw.h
index 544a1b6ea58a..b9cbf631bc9e 100644
--- a/drivers/net/wireless/nxp/nxpwifi/fw.h
+++ b/drivers/net/wireless/nxp/nxpwifi/fw.h
@@ -390,6 +390,7 @@ enum NXPWIFI_802_11_PRIVACY_FILTER {
 #define HOST_CMD_CAU_REG_ACCESS                    0x00ed
 #define HOST_CMD_SET_BSS_MODE                      0x00f7
 #define HOST_CMD_PCIE_DESC_DETAILS                 0x00fa
+#define HOST_CMD_CHAN_TRPC_CONFIG                  0x00fb
 #define HOST_CMD_802_11_NET_MONITOR                0x0102
 #define HOST_CMD_802_11_SCAN_EXT                   0x0107
 #define HOST_CMD_COALESCE_CFG                      0x010a
@@ -2511,6 +2512,12 @@ struct host_cmd_ds_mfg_cmd {
 	} param;
 } __packed;
 
+struct host_cmd_chan_trpc_cfg {
+	__le16 action;
+	__le16 subband;
+	u8 tlvbuffer[];
+} __packed;
+
 struct host_cmd_ds_command {
 	__le16 command;
 	__le16 size;
@@ -2588,6 +2595,7 @@ struct host_cmd_ds_command {
 		struct host_cmd_twt_cfg twt_cfg;
 		struct host_cmd_ds_p2p_mode_cfg mode_cfg;
 		struct host_cmd_ds_mfg_cmd mfg_cmd;
+		struct host_cmd_chan_trpc_cfg ch_trpc_cfg;
 	} params;
 } __packed;
 
diff --git a/drivers/net/wireless/nxp/nxpwifi/main.h b/drivers/net/wireless/nxp/nxpwifi/main.h
index db215d87c90a..9c151a9985b7 100644
--- a/drivers/net/wireless/nxp/nxpwifi/main.h
+++ b/drivers/net/wireless/nxp/nxpwifi/main.h
@@ -1418,6 +1418,8 @@ int nxpwifi_get_wakeup_reason(struct nxpwifi_private *priv, u16 action,
 			      struct nxpwifi_ds_wakeup_reason *wakeup_reason);
 int nxpwifi_get_chan_info(struct nxpwifi_private *priv,
 			  struct nxpwifi_channel_band *channel_band);
+int nxpwifi_chan_trpc_cfg(struct nxpwifi_private *priv, int cmd_type,
+			  struct nxpwifi_ds_chan_trpc_cfg *ch_trpc);
 void nxpwifi_coex_ampdu_rxwinsize(struct nxpwifi_adapter *adapter);
 void nxpwifi_11n_delba(struct nxpwifi_private *priv, int tid);
 int nxpwifi_send_domain_info_cmd_fw(struct wiphy *wiphy, enum nl80211_band band);
diff --git a/drivers/net/wireless/nxp/nxpwifi/sta_cfg.c b/drivers/net/wireless/nxp/nxpwifi/sta_cfg.c
index 56cf63fbf7fe..650de6156912 100644
--- a/drivers/net/wireless/nxp/nxpwifi/sta_cfg.c
+++ b/drivers/net/wireless/nxp/nxpwifi/sta_cfg.c
@@ -1175,3 +1175,11 @@ int nxpwifi_get_chan_info(struct nxpwifi_private *priv,
 				HOST_ACT_GEN_GET, 0, channel_band,
 				NXPWIFI_SYNC_CMD);
 }
+
+int nxpwifi_chan_trpc_cfg(struct nxpwifi_private *priv, int cmd_type,
+			  struct nxpwifi_ds_chan_trpc_cfg *ch_trpc)
+{
+	return nxpwifi_send_cmd(priv, HOST_CMD_CHAN_TRPC_CONFIG,
+				ch_trpc->action, 0, ch_trpc,
+				cmd_type == NXPWIFI_SYNC_CMD);
+}
diff --git a/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c b/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c
index f1e413ea937c..6d660c4acd9a 100644
--- a/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c
+++ b/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c
@@ -3272,6 +3272,67 @@ nxpwifi_ret_sta_mfg_cmd(struct nxpwifi_private *priv,
 	return 0;
 }
 
+static int nxpwifi_cmd_chan_trpc_cfg(struct nxpwifi_private *priv,
+				     struct host_cmd_ds_command *cmd,
+				     u16 cmd_no, void *data_buf, u16 cmd_action,
+				     u32 cmd_type)
+{
+	struct host_cmd_chan_trpc_cfg *chan_trpc_cfg = &cmd->params.ch_trpc_cfg;
+	struct nxpwifi_ds_chan_trpc_cfg *usr_chan_trpc_cfg = data_buf;
+
+	/*
+	 * usr_chan_trpc_cfg->len covers action, subband, and TRPC data.
+	 * The command, header included, must fit in the command buffer.
+	 */
+	if (usr_chan_trpc_cfg->len < sizeof(*chan_trpc_cfg) ||
+	    usr_chan_trpc_cfg->len > NXPWIFI_SIZE_OF_CMD_BUFFER - S_DS_GEN)
+		return -EINVAL;
+
+	cmd->command = cpu_to_le16(cmd_no);
+	cmd->size = cpu_to_le16(S_DS_GEN + usr_chan_trpc_cfg->len);
+
+	memcpy(chan_trpc_cfg, &usr_chan_trpc_cfg->action,
+	       usr_chan_trpc_cfg->len);
+
+	return 0;
+}
+
+static int nxpwifi_ret_chan_trpc_cfg(struct nxpwifi_private *priv,
+				     struct host_cmd_ds_command *resp,
+				     u16 cmdresp_no, void *data_buf)
+{
+	struct host_cmd_chan_trpc_cfg *chan_trpc_cfg =
+		&resp->params.ch_trpc_cfg;
+	struct nxpwifi_ds_chan_trpc_cfg *usr_chan_trpc_cfg = data_buf;
+	u16 resp_size = le16_to_cpu(resp->size);
+	u16 resp_len;
+
+	if (le16_to_cpu(chan_trpc_cfg->action) != HOST_ACT_GEN_GET)
+		return 0;
+
+	if (resp_size < S_DS_GEN)
+		return -EINVAL;
+
+	resp_len = resp_size - S_DS_GEN;
+
+	/*
+	 * The firmware response contains action, subband, and TRPC
+	 * data. Validate that the payload length is within bounds.
+	 */
+	if (resp_len < sizeof(*chan_trpc_cfg) ||
+	    resp_len > struct_size(chan_trpc_cfg, tlvbuffer,
+				   NXPWIFI_MAX_TRPC_BUF)) {
+		nxpwifi_dbg(priv->adapter, ERROR,
+			    "chan_trpc bad resp len: %u\n", resp_len);
+		return -EINVAL;
+	}
+
+	usr_chan_trpc_cfg->len = resp_len;
+	memcpy(&usr_chan_trpc_cfg->action, chan_trpc_cfg, resp_len);
+
+	return 0;
+}
+
 static const struct nxpwifi_cmd_entry cmd_table_sta[] = {
 	{.cmd_no = HOST_CMD_GET_HW_SPEC,
 	.prepare_cmd = nxpwifi_cmd_sta_get_hw_spec,
@@ -3462,6 +3523,9 @@ static const struct nxpwifi_cmd_entry cmd_table_sta[] = {
 	{.cmd_no = HOST_CMD_MFG_COMMAND,
 	.prepare_cmd = nxpwifi_cmd_sta_mfg_cmd,
 	.cmd_resp = nxpwifi_ret_sta_mfg_cmd},
+	{.cmd_no = HOST_CMD_CHAN_TRPC_CONFIG,
+	.prepare_cmd = nxpwifi_cmd_chan_trpc_cfg,
+	.cmd_resp = nxpwifi_ret_chan_trpc_cfg},
 };
 
 /*
-- 
2.34.1

