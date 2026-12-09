Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796785986;
	b=x9mBY8qG+ofd/omqYlAyZkjNlaPzW6nuTUWFo1hu97TSQS6diG7LhqCBXTykH4rumS+i
	 4obh3u2Ods4rzpy7yOTNNbC/vQPqa6W26sABv/GXJqI3gsimC1fAWU2/UL1b8sZAZpAb0
	 KKJ2ujf5kfHVEvRQFGntia2zUVF85RtMf7TIiNAJRwyVAL8p5tPhYX9UBNWDvtvsymrL5
	 6eBx6cHhz+IJKDuGaeGXVNuRu1kpR2Wlw+iktRmfJ/CjvTxdqF9bHaMrRTaEPZ6jFVJcw
	 E7V7L7YrCdA/turik0WN/BVZGVCrzM11x4Z97wYvwuqkmuqoL1tlXwPjcdDoC0h7zeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785986;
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
	bh=R3CmKAqhoPJpyoGFT09r4c6XkxUtvlP+1QUbqgzPffM=;
	b=LYkWRaqae80r1QlcWR430IGkDM5+PMletBSwAR3GHVI5Fx4lT67asJLQ22hYGRtqD6p7
	 fq/PmTSU5wvABMoCCUevoK8WS/wK++NcCGD2liJ85SVF0LlICo4Hh43sg9tWfwjKYlpiu
	 7wIrRh3wZo94vcBy+tSGkZ1uXuw0IqHGMVbVUotFlNazJ3xHrBVpWTK1u0fITxjsP7WoH
	 lnSFdP6HHBuAehBZIPSJ+VzfhFwVQrObiRYkWM1P2upLPMHwIT+pfpPlY64YD3mizK7Lf
	 zyd0TO5hcu3RkbgiUcviCgOqqmrwZSN52FU0JnwBqbPVU0Cbbk7sZ/0JVzque3MVnyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=fSCl1ZXR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.52
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013052.outbound.protection.outlook.com [40.107.162.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C8E606A31D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 03:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9C8E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=fSCl1ZXR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X9GTfMz5Nu3ho2ZelhyeAntu7i3sZkuM1bcjbRGH5IQPjG/qo0DUdUuVgZUiWoAA1NkLjHWr1iDv4Ts0DcRgoXh25Ap88Wa7nUtIvwBWuMtUYoPl6iCoedyIKJV40nipTW6lfVjdCcMcF/k6wZ65v2lvDiK1eabyDyZkat0EIB8Ov51AV3x/3toYRr+OfCH2T5BqJlYZX8aGOK4ySQ+OdHEBliDjyKtHYINS+hcyB2xwSBgyi7khZuQtV20xNmpNLA9V84+11Rixzqej4CWsrSXJrDe7CuGreZ7JCcNh37gOX//9yxY8d6V91y52PddMiShnsRJMOG8EYFnLEw0wXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R3CmKAqhoPJpyoGFT09r4c6XkxUtvlP+1QUbqgzPffM=;
 b=y9GwRUe5rJqiiE385TNIeYmaxPFB3BN9L3sP6bzwZegiA9LDQ/YSsxzDbJTHcCJ+eHSfM39vtPENeVx0+9S65AOLOzqLwleXV2GAY4+6bHZRLZdLHKYi+XZDf0ZB24yz85AEq3Bxjp2zR9OJvOtbQpjRgXqgCle9/YNiFmbH0DhoMWaYrmV/4k99GGRB5qxH9jdd+8d7ryd9yWBXkMx1qHYItNeVdIQEOvrWn7dHAa0WJzOqT39YC7CRcqgYck4NM4jgLuy05pvNUyfgVg/K5mnWeU8DFFC0fG7CE6fjZgn+T3mqRMEjE6LzBCA/fKl268ip9coTK0H2ColmD9ahkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R3CmKAqhoPJpyoGFT09r4c6XkxUtvlP+1QUbqgzPffM=;
 b=fSCl1ZXRGO4FALRQQXO2ElPxykZrvL7jAxv7L4X5+R/ivgB3UNVmVEpeOzkuqFQt1b+F24plUaieuky8m4BF0jatdQHsKXdu1Yy3DGHG8AChMeH1uBKVNSpQweCZ2Bkt3zsCVau5bjUCpOMwM58YpszGxg7r4TcmeIt97NyTP5RATtvsaNdctn7h1gzHluef4B83mbwIYDlKseycK3PjZIhHnRIQzozKWlQSJGMQj+fz5FlApUhwRHVuKlaBiHr1653phZCC5HXFmwC7y8Lokq/GxW+rRS5BZI+YeMD0oa9NpsDsDApy4wzOzPPL3QnU8BGG3nl3LKUjDXBOr2WsfQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com (2603:10a6:800:1af::22)
 by GV2PR04MB12018.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 03:13:01 +0000
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859]) by VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 03:13:01 +0000
From: jeff.chen_1@oss.nxp.com
To: linux-wireless@vger.kernel.org
Cc: johannes@sipsolutions.net,
	francesco@dolcini.it,
	Jeff Chen <jeff.chen_1@nxp.com>
Subject: [PATCH wireless-next 2/3] wifi: nxpwifi: add RF test mode TX commands
Date: Wed,  9 Dec 2026 11:11:00 +0800
Message-Id: <20261209031101.4062113-3-jeff.chen_1@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209031101.4062113-1-jeff.chen_1@oss.nxp.com>
References: <20261209031101.4062113-1-jeff.chen_1@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0012.apcprd02.prod.outlook.com
 (2603:1096:4:1f7::8) To VE1PR04MB7280.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7280:EE_|GV2PR04MB12018:EE_
X-MS-PublicTrafficType: Email
client-request-id: 85b51395-3f7d-4427-a223-3be278a1f2ca
request-id: 65de3b68-b288-4832-4a39-08df55a2550c
X-MS-Office365-Filtering-Correlation-Id: 65de3b68-b288-4832-4a39-08df55a2550c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|19092799006|23010399003|1800799024|376014|11063799006|10086099003|18002099003|22082099003|3023799007|10067099003|56012099006|261102123227099003|261026121527099003|261021123027099003|261022075727099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	2Xpj9FC6z3ZH/i76wiPGo2vrNhYfjQVV6/bUMMNmguU3j7+I1hwowF+KX+v+tkOOJJYmAYsVQ8EGcd3JiniQOtCF8qTfZnxb2wvv4rVOTwefgUoMhv4Qk7TFacW0sCWUdYHyWqUiprGttJr6ZHSf9PdS+r0E/B7Lll6J70Ej4dpkyWKQTaE0qCGuZE1XLXPAIoCTgGfHyPbiyrvPTUCDOXJJSI8RXbFFRa8cnURp9huVuDIk1xzdDNXDAJIKagyy6nNmm8R3bXbYQWQrB2tJ2yY53nXVlq0GU3ZWpFtg10Rjke0qbxwGzwhpfgg8o9raOZZAei5th6ziJa/P8b7VB3Dui3r+or1SNzew4MlxmlXJKtavcnsk1ik9/f3FHcAmkG58pe2Oha1FTmoTQJaCbXXWfhCoShVGRhcQW1J3tV51DG9q3MmVmAayYfvhGVza9p24VHJvoY3TITQ6jyEqJ8FwZ0mZ1y/YXrrTxWsZnbEhp5UrpOf8aWe40mpKL/y3S3BpTB/Bz1LFtipk0J8hyhS8NFAnyxIzlt9Wrp/B2TXzvcqLkFZ9rtQgTLrZ4C+DfnuQt00UZR8gS4uON8Qn8sKugpctEtmPFZkIu3d+U/c1BLIbgkvT0ny5idyAYh37SehPZGHQBR6r2L3ojqStCWE3F66pDobzqD7rMSuvawk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(19092799006)(23010399003)(1800799024)(376014)(11063799006)(10086099003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021123027099003)(261022075727099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?rxw8rPjFv9k7gH7yZXfR5JZW4pUgYPS9dOZLPUbzn+9Dm6eOfK/5OmDvGJUO?=
 =?us-ascii?Q?a028xqaVlbWU3rKyUO3MVhpVwx+N7ohrz4wHp6ZYGr8c5Q69xPn87VmW4EGs?=
 =?us-ascii?Q?A7iSTNxDlp/4R9ryYWVXNpp+MBv+RTvJ4bICnThn01rvmQsqim4Lv5tnRNcQ?=
 =?us-ascii?Q?zcJoiM5sEd5QviTi0LzYNjjHhwpZP5rU/rtbsMfb//uPUpQCjE6b7bcwUCgI?=
 =?us-ascii?Q?s8MVMscMRa1I9QUaLJJWuaEdBkALy/2ZXxzt3Ebvaz31IQ7J4cbvBTLpm/Tq?=
 =?us-ascii?Q?OuBYN6qbOiqOSXKBqtX4cRmEr5aHXczQy7u12qZSJX84vxpDQ5TZxHeWQyXX?=
 =?us-ascii?Q?y+Jp/L+ne6RliiUUpg7EmlRMTqRVUC0/3pVhvwG/HMenAOSbnla8esSCc9Oc?=
 =?us-ascii?Q?B+zg9DmRpOQzFvs2FBMFL4B1D0xQ2oBDfkOfb+FGgFpm2wiyPqqY82NuyS8w?=
 =?us-ascii?Q?UiVkg0TBS/OMapuFvvyP4oRdvNQKKZyS0nN02xA2bMHmLak2WDO1+6lGNor3?=
 =?us-ascii?Q?e+7IwcLV3yJ69jqnQVXUyLYnLKJF6g/3eYTBRx5D5KkOVmFEq8ZroTIvMdbl?=
 =?us-ascii?Q?LSh+DZQ6gagWwdzS9tk8axPXTAhVS/GJsFGDZ2ogSrj7dmaibyzXsWJxSpXm?=
 =?us-ascii?Q?hZLJz/gbYI7CcZBK0I2EDr7UOsOxpHLzunANXj4xZFeKulphs6e80sYOXqZ/?=
 =?us-ascii?Q?Qdyx/5c6yx2NraegOXYVHjcpSioyW19Zb5xk4ss003ixEWqE1oC9V//rM/sN?=
 =?us-ascii?Q?LOFMZDp3+p3MOoNhmh1cqu1nFYwMvkUlGZAAUEQAsIhq2ylFcInpxRIXsK2f?=
 =?us-ascii?Q?eSGHV9POqXf+MHUgfhMHKhlXfnex4HWdomrfojzy6f0X+BgDVJwi3LTsMmDM?=
 =?us-ascii?Q?UwV4DaytFowDjyTuAeXisIOH6RnwFsYRrwHTK8tTvwzlt9xr+lAR/sO2ealz?=
 =?us-ascii?Q?FVe+TBxdxKnS2jdb/IDHCRqQIf2cPgeEgzpEeOUN38tLvQZMURKGf3IndGHl?=
 =?us-ascii?Q?Kol69MmNFhzoG5NLDMaE3mocxBzwcN6xtAqsm5zc7BwIYoMdThtN3fhOb9d6?=
 =?us-ascii?Q?KYgzSGOXC8oEHQT+snLYRom9YAte8jRD6kEYk4WPHW2VBdUgMWT0F38v8R7p?=
 =?us-ascii?Q?PziCzfDfKo9a1C2jVRs0NvY6sCly2SF8KG9SgVNDJZ9sLxDWipiTCUstkfRb?=
 =?us-ascii?Q?1NtBPIJFN5RlQz2yTOMv/EPF8tS7UzRQ/1yk6O6DqClW9d8Bwq9hNBVvVjR0?=
 =?us-ascii?Q?rQ8qakffnrnsZKRemozsXpAkRvMr/GYodXlt+f0mMHbyWzFccv+UYXWqdryq?=
 =?us-ascii?Q?rf/8V7U4JY8XPTs+Fq5XUBIAoxiM6AzW6c/K4gsy7e5syYTm0mgp9lbdtsUA?=
 =?us-ascii?Q?r26x/FJoA3SS27wYSwSORnKe0HVeMGi9e2g9UdgfX3CcZBvv415rzdI8xujr?=
 =?us-ascii?Q?iR3J8J2fsmnsxCXrDQkbc986bQ/2cr8mV4xl25hon0Hn3UoNBeCBAydyPkny?=
 =?us-ascii?Q?SKcQhrO2YTMV/MvicK3HVQjv4pptWcmJnx7CeciJvHgerv+Z1/IiDT0nNEjr?=
 =?us-ascii?Q?LcPAOBQMrUngJjmr6Vcc1q/3B5SldtVwo2njgb4HZVK3R1OV7X+5561JwhLv?=
 =?us-ascii?Q?CKYe0EhpsSzRVnd7/yvIg5vL0yTZeLmBWDScCZ8ZOdjzAYrX/n4iiB9COj/Y?=
 =?us-ascii?Q?HJkNbFKWEHbn8PYC5Tf0rJi5o4aYlY7lmGXKet34s4GbZSPiQAWUInV0YY3L?=
 =?us-ascii?Q?44jVhRsSbt+mfBMUYyJ7fV24pDAupMaJfzlaC2oAPTihpAE0bkVm?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 65de3b68-b288-4832-4a39-08df55a2550c
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7280.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 03:13:01.2819
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CdcDzXrF06rJOmUS+NHVDbhMfFPuEsal8DiTrY6objizQDUSHjW5kiI1MeCzKrBp2kvBpEOg45E8u7ej+W2WDbw286mOKh/8wtnwqemag0GhjjfD8xuxz/8IRZrIntXw
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB12018

From: Jeff Chen <jeff.chen_1@nxp.com>

Add two RF test mode commands to transmit test signals:

  tx_continuous: continuous TX of a CW tone or a modulated signal
  tx_frame:      TX of test frames with the given rate and PHY options

To stop TX, write "0" as the only argument. For tx_continuous, the
firmware needs the CW mode of the TX that is being stopped, so the
driver uses the last CW mode when it is not given. For tx_frame, the
driver sends the firmware default values.

Signed-off-by: Jeff Chen <jeff.chen_1@nxp.com>
---
 drivers/net/wireless/nxp/nxpwifi/cfg.h     |  41 ++++-
 drivers/net/wireless/nxp/nxpwifi/debugfs.c | 169 +++++++++++++++++++++
 drivers/net/wireless/nxp/nxpwifi/fw.h      |  39 ++++-
 drivers/net/wireless/nxp/nxpwifi/sta_cmd.c |  50 ++++++
 4 files changed, 297 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/nxp/nxpwifi/cfg.h b/drivers/net/wireless/nxp/nxpwifi/cfg.h
index 454d888a5777..bbaf70006b47 100644
--- a/drivers/net/wireless/nxp/nxpwifi/cfg.h
+++ b/drivers/net/wireless/nxp/nxpwifi/cfg.h
@@ -1026,8 +1026,10 @@ enum nxpwifi_mfg_cmd_id {
 	MFG_CMD_SET_TEST_MODE		= 0x0001,
 	MFG_CMD_TX_ANT			= 0x1004,
 	MFG_CMD_RX_ANT			= 0x1005,
+	MFG_CMD_TX_CONT			= 0x1009,
 	MFG_CMD_RF_CHAN			= 0x100a,
 	MFG_CMD_CLR_RX_ERR		= 0x1010,
+	MFG_CMD_TX_FRAME		= 0x1021,
 	MFG_CMD_RFPWR			= 0x1033,
 	MFG_CMD_RF_BAND_AG		= 0x1034,
 	MFG_CMD_RF_CHANNELBW		= 0x1044,
@@ -1044,14 +1046,49 @@ struct nxpwifi_mfg_generic {
 	u32 data3;
 };
 
+struct nxpwifi_mfg_tx_cont {
+	u32 enable_tx;
+	u32 cw_mode;
+	u32 payload_pattern;
+	u32 cs_mode;
+	u32 act_sub_ch;
+	u32 tx_rate;
+};
+
+struct nxpwifi_mfg_tx_frame {
+	u32 enable;
+	u32 data_rate;
+	u32 frame_pattern;
+	u32 frame_length;
+	u16 adjust_burst_sifs;
+	u32 burst_sifs_in_us;
+	s32 short_preamble;
+	u32 act_sub_ch;
+	u32 short_gi;
+	s32 adv_coding;
+	u32 tx_bf;
+	u32 gf_mode;
+	u32 stbc;
+	s32 signal_bw;
+	s32 num_pkt;
+	s32 max_pe;
+	s32 beam_change;
+	s32 dcm;
+	s32 doppler;
+	s32 midp;
+	s32 qnum;
+	u8 bssid[ETH_ALEN];
+};
+
 /* Request and response of one HOST_CMD_MFG_COMMAND */
 struct nxpwifi_mfg_cmd {
 	u32 mfg_cmd;
 	u16 action;
 	u32 error;
 	union {
-		/* more parameter layouts are added with more commands */
 		struct nxpwifi_mfg_generic generic;
+		struct nxpwifi_mfg_tx_cont tx_cont;
+		struct nxpwifi_mfg_tx_frame tx_frame;
 	} param;
 };
 
@@ -1070,6 +1107,8 @@ struct nxpwifi_mfg_state {
 	u32 rx_tot_pkt_count;
 	u32 rx_mcast_bcast_count;
 	u32 rx_pkt_fcs_error;
+	struct nxpwifi_mfg_tx_cont tx_cont;
+	struct nxpwifi_mfg_tx_frame tx_frame;
 };
 
 #endif /* !_NXPWIFI_CFG_H_ */
diff --git a/drivers/net/wireless/nxp/nxpwifi/debugfs.c b/drivers/net/wireless/nxp/nxpwifi/debugfs.c
index 4ce03f2a6d21..960a2566768b 100644
--- a/drivers/net/wireless/nxp/nxpwifi/debugfs.c
+++ b/drivers/net/wireless/nxp/nxpwifi/debugfs.c
@@ -6,6 +6,7 @@
  */
 
 #include <linux/debugfs.h>
+#include <linux/hex.h>
 #include <linux/seq_file.h>
 #include <linux/string_choices.h>
 
@@ -1017,6 +1018,11 @@ nxpwifi_twt_information_write(struct file *file, const char __user *ubuf,
  *   channel <channel>
  *   tx_power <dBm|-1> <modulation> <path>
  *   get_and_reset_per
+ *   tx_continuous <enable> <cw_mode> 0x<pattern> <cs_mode> <sub_ch> <rate>
+ *   tx_frame <enable> <rate> <pattern> <len> <adj_sifs> <sifs_us>
+ *            <short_pre> <sub_ch> <sgi> <adv_coding> <txbf> <gf> <stbc>
+ *            <bw> <num_pkt> <max_pe> <beam_change> <dcm> <doppler>
+ *            <midp> <qnum> <bssid>
  *
  * "key=value" is accepted as well as "key value". All commands except
  * rf_test_mode are rejected while RF test mode is off. Normal operation
@@ -1236,6 +1242,140 @@ static int nxpwifi_mfg_get_per(struct nxpwifi_private *priv, char *args,
 	return 0;
 }
 
+static int nxpwifi_mfg_tx_cont(struct nxpwifi_private *priv, char *args,
+			       struct nxpwifi_mfg_cmd *cmd)
+{
+	struct nxpwifi_mfg_state *mfg = &priv->adapter->mfg;
+	struct nxpwifi_mfg_tx_cont *tc = &cmd->param.tx_cont;
+	s64 v[6];
+	int i, n, ret;
+
+	n = nxpwifi_mfg_parse_ints(args, v, ARRAY_SIZE(v));
+
+	if (n < 1)
+		return -EINVAL;
+
+	for (i = 0; i < n; i++)
+		if (v[i] < 0)
+			return -EINVAL;
+
+	if (v[0] > 1 || (n > 1 && v[1] > 1))
+		return -EINVAL;
+
+	memset(tc, 0, sizeof(*tc));
+
+	if (v[0]) {
+		if (n != ARRAY_SIZE(v) || v[3] > 1 || v[4] == 2 || v[4] > 3)
+			return -EINVAL;
+
+		tc->enable_tx = v[0];
+		tc->cw_mode = v[1];
+		tc->payload_pattern = v[2];
+		tc->cs_mode = v[3];
+		tc->act_sub_ch = v[4];
+		tc->tx_rate = v[5];
+	} else {
+		if (n > 2)
+			return -EINVAL;
+
+		/* The firmware needs the mode of the TX being stopped */
+		tc->cw_mode = n > 1 ? v[1] : mfg->tx_cont.cw_mode;
+	}
+
+	cmd->mfg_cmd = MFG_CMD_TX_CONT;
+	ret = nxpwifi_mfg_send(priv, cmd);
+
+	if (!ret)
+		mfg->tx_cont = *tc;
+
+	return ret;
+}
+
+static void nxpwifi_mfg_tx_frame_defaults(struct nxpwifi_mfg_tx_frame *tf)
+{
+	*tf = (struct nxpwifi_mfg_tx_frame) {
+		.data_rate = 0x1100,
+		.frame_pattern = 0xb496deb6,
+		.frame_length = 0x400,
+		.short_preamble = -1,
+		.adv_coding = -1,
+		.signal_bw = -1,
+		.num_pkt = -1,
+		.max_pe = -1,
+		.beam_change = -1,
+		.dcm = -1,
+		.doppler = -1,
+		.midp = -1,
+		.qnum = -1,
+	};
+}
+
+#define NXPWIFI_MFG_TX_FRAME_ARGS	22
+
+static int nxpwifi_mfg_tx_frame(struct nxpwifi_private *priv, char *args,
+				struct nxpwifi_mfg_cmd *cmd)
+{
+	struct nxpwifi_mfg_state *mfg = &priv->adapter->mfg;
+	struct nxpwifi_mfg_tx_frame *tf = &cmd->param.tx_frame;
+	s64 v[NXPWIFI_MFG_TX_FRAME_ARGS - 1];
+	char *bssid;
+	int n, ret;
+
+	/* The BSSID is the last argument */
+	bssid = strrchr(args, ' ');
+
+	if (bssid) {
+		*bssid++ = '\0';
+		if (!mac_pton(bssid, tf->bssid))
+			return -EINVAL;
+	}
+
+	n = nxpwifi_mfg_parse_ints(args, v, ARRAY_SIZE(v));
+
+	if (n < 1 || v[0] < 0 || v[0] > 1)
+		return -EINVAL;
+
+	if (!v[0]) {
+		if (n != 1 || bssid)
+			return -EINVAL;
+
+		nxpwifi_mfg_tx_frame_defaults(tf);
+	} else {
+		if (n != ARRAY_SIZE(v) || !bssid)
+			return -EINVAL;
+
+		tf->enable = v[0];
+		tf->data_rate = v[1];
+		tf->frame_pattern = v[2];
+		tf->frame_length = v[3];
+		tf->adjust_burst_sifs = v[4];
+		tf->burst_sifs_in_us = v[5];
+		tf->short_preamble = v[6];
+		tf->act_sub_ch = v[7];
+		tf->short_gi = v[8];
+		tf->adv_coding = v[9];
+		tf->tx_bf = v[10];
+		tf->gf_mode = v[11];
+		tf->stbc = v[12];
+		tf->signal_bw = v[13];
+		tf->num_pkt = v[14];
+		tf->max_pe = v[15];
+		tf->beam_change = v[16];
+		tf->dcm = v[17];
+		tf->doppler = v[18];
+		tf->midp = v[19];
+		tf->qnum = v[20];
+	}
+
+	cmd->mfg_cmd = MFG_CMD_TX_FRAME;
+	ret = nxpwifi_mfg_send(priv, cmd);
+
+	if (!ret)
+		mfg->tx_frame = *tf;
+
+	return ret;
+}
+
 static const struct nxpwifi_mfg_op {
 	const char *name;
 	int (*handler)(struct nxpwifi_private *priv, char *args,
@@ -1249,6 +1389,8 @@ static const struct nxpwifi_mfg_op {
 	{ "channel", nxpwifi_mfg_channel },
 	{ "tx_power", nxpwifi_mfg_tx_power },
 	{ "get_and_reset_per", nxpwifi_mfg_get_per },
+	{ "tx_continuous", nxpwifi_mfg_tx_cont },
+	{ "tx_frame", nxpwifi_mfg_tx_frame },
 };
 
 static ssize_t
@@ -1317,6 +1459,8 @@ static int nxpwifi_rf_test_show(struct seq_file *s, void *data)
 	struct nxpwifi_private *priv = s->private;
 	struct nxpwifi_adapter *adapter = priv->adapter;
 	const struct nxpwifi_mfg_state *mfg = &adapter->mfg;
+	const struct nxpwifi_mfg_tx_cont *tc = &mfg->tx_cont;
+	const struct nxpwifi_mfg_tx_frame *tf = &mfg->tx_frame;
 
 	mutex_lock(&adapter->mfg_lock);
 
@@ -1338,6 +1482,31 @@ static int nxpwifi_rf_test_show(struct seq_file *s, void *data)
 	seq_printf(s, "rx_mcast_bcast_count=%u\n", mfg->rx_mcast_bcast_count);
 	seq_printf(s, "rx_fcs_error_count=%u\n", mfg->rx_pkt_fcs_error);
 
+	seq_printf(s, "tx_continuous=%u", tc->enable_tx);
+
+	if (tc->enable_tx)
+		seq_printf(s, " %u 0x%x %u %u %u", tc->cw_mode,
+			   tc->payload_pattern, tc->cs_mode, tc->act_sub_ch,
+			   tc->tx_rate);
+
+	seq_putc(s, '\n');
+
+	seq_printf(s, "tx_frame=%u", tf->enable);
+
+	if (tf->enable) {
+		seq_printf(s, " %u 0x%x 0x%x %u %u %d %u %u %d %u %u %u",
+			   tf->data_rate, tf->frame_pattern, tf->frame_length,
+			   tf->adjust_burst_sifs, tf->burst_sifs_in_us,
+			   tf->short_preamble, tf->act_sub_ch, tf->short_gi,
+			   tf->adv_coding, tf->tx_bf, tf->gf_mode, tf->stbc);
+		seq_printf(s, " %d %d %d %d %d %d %d %d %pM",
+			   tf->signal_bw, tf->num_pkt, tf->max_pe,
+			   tf->beam_change, tf->dcm, tf->doppler, tf->midp,
+			   tf->qnum, tf->bssid);
+	}
+
+	seq_putc(s, '\n');
+
 out:
 	mutex_unlock(&adapter->mfg_lock);
 
diff --git a/drivers/net/wireless/nxp/nxpwifi/fw.h b/drivers/net/wireless/nxp/nxpwifi/fw.h
index c3c1d3be4309..cf16da4028f8 100644
--- a/drivers/net/wireless/nxp/nxpwifi/fw.h
+++ b/drivers/net/wireless/nxp/nxpwifi/fw.h
@@ -2397,14 +2397,51 @@ struct host_cmd_mfg_generic {
 	__le32 data3;
 } __packed;
 
+struct host_cmd_mfg_tx_cont {
+	__le32 enable_tx;
+	__le32 cw_mode;
+	__le32 payload_pattern;
+	__le32 cs_mode;
+	__le32 act_sub_ch;
+	__le32 tx_rate;
+	__le32 reserved;
+} __packed;
+
+struct host_cmd_mfg_tx_frame {
+	__le32 enable;
+	__le32 data_rate;
+	__le32 frame_pattern;
+	__le32 frame_length;
+	u8 bssid[ETH_ALEN];
+	__le16 adjust_burst_sifs;
+	__le32 burst_sifs_in_us;
+	__le32 short_preamble;
+	__le32 act_sub_ch;
+	__le32 short_gi;
+	__le32 adv_coding;
+	__le32 tx_bf;
+	__le32 gf_mode;
+	__le32 stbc;
+	__le32 reserved;
+	__le32 signal_bw;
+	__le32 num_pkt;
+	__le32 max_pe;
+	__le32 beam_change;
+	__le32 dcm;
+	__le32 doppler;
+	__le32 midp;
+	__le32 qnum;
+} __packed;
+
 struct host_cmd_ds_mfg_cmd {
 	__le32 mfg_cmd;
 	__le16 action;
 	__le16 device_id;
 	__le32 error;
 	union {
-		/* more parameter layouts are added with more commands */
 		struct host_cmd_mfg_generic generic;
+		struct host_cmd_mfg_tx_cont tx_cont;
+		struct host_cmd_mfg_tx_frame tx_frame;
 	} param;
 } __packed;
 
diff --git a/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c b/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c
index fd1aa6ff11c3..8eeba186edde 100644
--- a/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c
+++ b/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c
@@ -3061,6 +3061,46 @@ nxpwifi_mfg_build_generic(struct host_cmd_mfg_generic *cmd,
 	cmd->data3 = cpu_to_le32(gen->data3);
 }
 
+static void
+nxpwifi_mfg_build_tx_cont(struct host_cmd_mfg_tx_cont *cmd,
+			  const struct nxpwifi_mfg_tx_cont *tc)
+{
+	cmd->enable_tx = cpu_to_le32(tc->enable_tx);
+	cmd->cw_mode = cpu_to_le32(tc->cw_mode);
+	cmd->payload_pattern = cpu_to_le32(tc->payload_pattern);
+	cmd->cs_mode = cpu_to_le32(tc->cs_mode);
+	cmd->act_sub_ch = cpu_to_le32(tc->act_sub_ch);
+	cmd->tx_rate = cpu_to_le32(tc->tx_rate);
+}
+
+static void
+nxpwifi_mfg_build_tx_frame(struct host_cmd_mfg_tx_frame *cmd,
+			   const struct nxpwifi_mfg_tx_frame *tf)
+{
+	cmd->enable = cpu_to_le32(tf->enable);
+	cmd->data_rate = cpu_to_le32(tf->data_rate);
+	cmd->frame_pattern = cpu_to_le32(tf->frame_pattern);
+	cmd->frame_length = cpu_to_le32(tf->frame_length);
+	ether_addr_copy(cmd->bssid, tf->bssid);
+	cmd->adjust_burst_sifs = cpu_to_le16(tf->adjust_burst_sifs);
+	cmd->burst_sifs_in_us = cpu_to_le32(tf->burst_sifs_in_us);
+	cmd->short_preamble = cpu_to_le32(tf->short_preamble);
+	cmd->act_sub_ch = cpu_to_le32(tf->act_sub_ch);
+	cmd->short_gi = cpu_to_le32(tf->short_gi);
+	cmd->adv_coding = cpu_to_le32(tf->adv_coding);
+	cmd->tx_bf = cpu_to_le32(tf->tx_bf);
+	cmd->gf_mode = cpu_to_le32(tf->gf_mode);
+	cmd->stbc = cpu_to_le32(tf->stbc);
+	cmd->signal_bw = cpu_to_le32(tf->signal_bw);
+	cmd->num_pkt = cpu_to_le32(tf->num_pkt);
+	cmd->max_pe = cpu_to_le32(tf->max_pe);
+	cmd->beam_change = cpu_to_le32(tf->beam_change);
+	cmd->dcm = cpu_to_le32(tf->dcm);
+	cmd->doppler = cpu_to_le32(tf->doppler);
+	cmd->midp = cpu_to_le32(tf->midp);
+	cmd->qnum = cpu_to_le32(tf->qnum);
+}
+
 static int
 nxpwifi_cmd_sta_mfg_cmd(struct nxpwifi_private *priv,
 			struct host_cmd_ds_command *cmd,
@@ -3086,6 +3126,16 @@ nxpwifi_cmd_sta_mfg_cmd(struct nxpwifi_private *priv,
 					  &cfg->param.generic);
 		len = sizeof(mfg->param.generic);
 		break;
+	case MFG_CMD_TX_CONT:
+		nxpwifi_mfg_build_tx_cont(&mfg->param.tx_cont,
+					  &cfg->param.tx_cont);
+		len = sizeof(mfg->param.tx_cont);
+		break;
+	case MFG_CMD_TX_FRAME:
+		nxpwifi_mfg_build_tx_frame(&mfg->param.tx_frame,
+					   &cfg->param.tx_frame);
+		len = sizeof(mfg->param.tx_frame);
+		break;
 	default:
 		return -EINVAL;
 	}
-- 
2.34.1

