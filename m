Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798599460;
	b=Xhn3wEFnNC7REan9fno+YfVV1GM4L6Lf0NZKvaLAG571zjGWV0PwqZb/8pHOBRonqdW6
	 BPD9xi2jg+wzpuJRy54+CDS9/QNCtRHKkUNRAMo1yIGIVLYLyhy8dX6iFNwAO+RmQYPzU
	 rL29SUm2orzV4cfv0EPOXLnFQIC++m2eAE1RvZFoAE32wPAuOmw98bJARoc7Qacrl8uJv
	 /mszxv2vsDtsgCi7ko33EPvcLD5Hm0QMknjfex3JD/i5K0ZXnK2Iub3CcNrYk4k9gJ1Lz
	 6/01e05cWCOivX3vVahy9YPDScwWdFeeo+cbI5Wrv2gp5Ua94EPB0iyFrqOLeyhbFdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798599460;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Js/byhPmHGhFXuFhbHgsHWB8cOv7EBOEbh7Nb21A2NI=;
	b=f1CwLIYM+ZVhIYgJIY19czgg0jVhBjJC/zNua6R4DmwP073yURGL+sc1BUHHKj/r9WoU
	 bsQIfYtYrPnLkqnY9mrnp8YCg/7y467+D0iDrFdgPaxdoz2ZKVMvn8LgYOcFgRKVvPNAP
	 k86cexY30Qdn4gKtRUSJpubVS61wAe481pR4+KJS1cAXANbMPt6T8iwzC9gNDXHGvdsyj
	 Ub0OYu09sz8dcKXmt08BDrYPBak0FUJcvz6FLaDPmMwtoWXqhr7DoOk1kUisoitNeFiJi
	 51nx/4n4VCl7kOpVa9QSjMhLiLmZKFkeJsuhwOosFOUYawQw+oHDRrjfKOB2fEwzmHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qPSMwRaV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.11
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010011.outbound.protection.outlook.com [52.101.84.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5066C606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 02:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5066C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qPSMwRaV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fUZEblrU6z1nJbABR7C3d73cyNBL8/nycpWrOkZKqHlW47PuXIuLwjjOfsVLhBd8V+lFW75qytka6RbcaMDmasUyFyg5khRZBEQehZywoi2mYpJj/OXq/Gvj75kFtHs1qhCswqbdapgh9vZTJO8TRS39WqM33FlQzCg5RpZkqYMEu3NeZJLsuODsAZLobt6CRGiE5zixdK18UzrjhQ8ZoFFcEmQwPquzuCgx5n6lJ0Y0IUt2mQr75xSe/NBBL3UoFAm6k/Kh79oeDQ/noyzqXAkMiCIFsZu7TVVNHRAKHBjt8h54Jmwf+eNOaM2LPiNlAQNBdl/Xw0UcldmzhROkow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Js/byhPmHGhFXuFhbHgsHWB8cOv7EBOEbh7Nb21A2NI=;
 b=tdOl7sUtWXG5gkineNujtVvLLChW0S5UH3Ylq65rT0kf0vthlzyTGZjqgnEbQwxj0OITaRzsQ5HjEHAWU2PN8QIeGYrx7K9JgagO3JMSP6MI2JwtNyxCJ7wwaOPY/aP2zcNYW+dsUuupve5z7diggX2Tcp7Pp0zNqIojaVW/k5ntR4jwP7Mr2W3g1C048Gu4N3BnBNHDxZzl6muK00W4AUBzI31IYCdlv0uJzHI4OueXHsfXUCXvh0bKGhqHMtvpt33HmyiaVyWZLEl9vWmBtcPXLXwbJjiAPzvYj+mf0QqgCP/599pVz3zIkRPJYAp+G37FiWGIqjDbJQDfPeTIsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Js/byhPmHGhFXuFhbHgsHWB8cOv7EBOEbh7Nb21A2NI=;
 b=qPSMwRaVtXX3lMbxsn4cTdLDq3k+xrQQdnq54W8gQ8MNftOYtSt87b/BCzrSrCWKEPdhQIcSzzSs6kz8SLW8LwipIH3U3OaEu6r4jv6Yf8EoTnu8zdIIlRV9ao4WfWk9zJsuNoq0Aec4kK9wXUk1Dj0vNMaC32Nja6QULXWhomzFvh8ipzBpTuLPS7GbpHs3EA0aRuGs3xtJ0gXJUtvkcN220AaKOY2zykGhlmamDa0Po55kVkneUQ14JEKbq/kMpOvjrr2eqr95i2oixzlG1fvl5vQIS5W7yKmfnpasJPIIZaNwMfj7HLVmRCQCcT5DAZahTa2Qf44toRLXyT43Gw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com (2603:10a6:800:1af::22)
 by GV2PR04MB11637.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 30 Dec
 2026 02:57:35 +0000
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859]) by VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 02:57:35 +0000
From: jeff.chen_1@oss.nxp.com
To: linux-wireless@vger.kernel.org
Cc: johannes@sipsolutions.net,
	francesco@dolcini.it,
	Jeff Chen <jeff.chen_1@nxp.com>
Subject: [PATCH wireless-next 0/2] wifi: nxpwifi: add TX power limit configuration support 
Date: Wed, 30 Dec 2026 10:57:18 +0800
Message-Id: <20261230025720.1122573-1-jeff.chen_1@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TPYP295CA0017.TWNP295.PROD.OUTLOOK.COM (2603:1096:7d0:a::9)
 To VE1PR04MB7280.eurprd04.prod.outlook.com (2603:10a6:800:1af::22)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VE1PR04MB7280:EE_|GV2PR04MB11637:EE_
X-MS-PublicTrafficType: Email
client-request-id: fab8d07e-aeea-4578-8b2f-924b73dfc1ee
request-id: 7f5bf9af-e800-48e9-851a-08df6620a7d2
X-MS-Office365-Filtering-Correlation-Id: 7f5bf9af-e800-48e9-851a-08df6620a7d2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|376014|366016|19092799006|23010399003|1800799024|11063799006|56012099006|6133799003|18002099003|261021121427099003|261022075727099003|261022105027099003|261102123227099003|261009223027099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	jP81P+1JCQC2SvF++U+4UM1IJ0T8kaDC/4ZasDwuO+XmoXWsMqI/FeRgVb/boCplba+tft0Rx1wz5oH7Pe5EkwesfS2wpYFxRc2LOB0QpcyLpVb5zbpG0RayuCUWTW9lafAiVeuTka2voh/J+osh0OMQvMeu13CCA2rumCNBnFQ/MxUYISvbSsTihbr1hlpU1FlbToxzzm3ffURK7PC3wFSbsyAP2cWz68xTV0k3fThErjSfCRKVotaM2SLjRbBQhblXN7iVXJBqbabgSZKdaY+oC0JcjRUDO8ID+bwiO32cqZ234N/1yuoQyMLKQ6PFHxOk/SkQuvklu+STZFUFwVKlS1OdsKT9FN1g1vpgWFJC+8rlE5i29AfNAdyB8M5GROXFSc4VTj04+KFrtm2qOCVdvgHhBYsBdhWNzuFAxR+qY2ZKu/DV1YUx+Etc/4zbCiyh7YRKuT5/yyr8tl8BBpKWRQ7s23wP+LAVFQIMkWLhcOkgQ/gEcZ5vkyPBAKP6R13Q+BED2m1Tu5AWZXMV6+sT36OkbTAuKZpA7DRghP4F1DNHu9srcGmftMJPf59egD0+uaItm5jcgbam1G7kPBDTz7HhbDw6EPYFZfmGXYKbtQG6KBqHmfzfOGg1+xobeYK97mU2kW3pTZSVdJeRgLcC0RFr5jWDH+fJ+wOEitk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(366016)(19092799006)(23010399003)(1800799024)(11063799006)(56012099006)(6133799003)(18002099003)(261021121427099003)(261022075727099003)(261022105027099003)(261102123227099003)(261009223027099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?GUg3r2RVwtxyhBss/RyE13NKReeL5g0Md6txkspZN+jQE+FYqfc70IqVGOLw?=
 =?us-ascii?Q?eBXKXnsNnFhyOYxqQ/ec7puiFa7WcbyM2Olueaq/tnPiQIsJOQmO95ABpMX9?=
 =?us-ascii?Q?4jxQPjBxire4RSjJrvWnUDuF8LU9l7LlSlx4g98eIgHDaTW+WUBX+zPshLME?=
 =?us-ascii?Q?0GuvM+FYYd+D9nyFaiwNaCaGvuecu15248mvdKutaaBaTDWOpafxZHquGBXr?=
 =?us-ascii?Q?DtqHAT+G6CUtK4/NEF9Ezvw6L3tcRWcxwVEx2iI/x5PdGd+TXONME72ErENn?=
 =?us-ascii?Q?JZp+G6jR7DaH31KcmgZUi8MBLssvKkbmUuQQepKrUn7OSOF+2Jw+8m4TKhX4?=
 =?us-ascii?Q?VY+yMfYXRLs/dGiK7qlVITEtcw/Yxwb7aWB78X4PMt9K08XjknbaCcQBHLJ/?=
 =?us-ascii?Q?L/4iE/pSsem4MMQ+ueg+oYMFgMHURvOReTalmkZm5RT+RaF7vnCSwCXM+Sqn?=
 =?us-ascii?Q?cTci4EhaF0DnFnBjfiOb/S7imfSHwVPWIE4d0+QbyFJVxcibdAQ+agSwZPEy?=
 =?us-ascii?Q?TQYePVXRAq2srqoTogE6I8FVkGrBL4/5LqpqDNumImfLibMWslddwm7GJW6Z?=
 =?us-ascii?Q?V19ag6efhCeLIlIAXUH2Qhb+wQ4q1Z8iB1hpcAVjekH2/4ZIUcLpjXnx+mVu?=
 =?us-ascii?Q?MEzc0x8cohp+VNXaB8N40+Q1kxAH1RFMt2oeaLbzvChlTaTxK+EL4R4inPlb?=
 =?us-ascii?Q?W7mURy+AROoolE5i0qlxH3jU1Ud9ywdA+vnSxa2KWS7jpGTpCQoYLKV8cw2S?=
 =?us-ascii?Q?c9Bq9FVsyKfSzTsHrht8MpzxZ5LGngszoOCW+TJxVAmyVop5L732Pk9kNk93?=
 =?us-ascii?Q?udjgFf3DqRZH8Had1zmThPqbkKIM/aY07WWb5rxMm+4ODOwSuNUxp2tJ84VF?=
 =?us-ascii?Q?w0WNVVkSHoCw76M8xtMZ22Ja1lQMLdCTSc4bycis12+wBNU+mU2UlEfzAuRb?=
 =?us-ascii?Q?FZ3bXxJLnEympL1zPhrJKngEF+HqR/h5hwpUto+jC7vdpYdy6lqY4M5h9nId?=
 =?us-ascii?Q?7VPufjeevgrJxbO5hwCtwKSiKD6L2UgLtFvzK/cV+vW0LmfHBT/D6OMxuuan?=
 =?us-ascii?Q?PM84KCofW6WMojufdUVaxTWIt0Kufq39cecKXQhwPvUMa8Ae6bfLg5Bx4TSb?=
 =?us-ascii?Q?DWq9LOrGRs6IEcK/HYovTQbqs8WwiyKu+rgOUQIZcVT/EHIPi3Fy3RJCdFCX?=
 =?us-ascii?Q?OukcumXGTu+cE1mGXWPh/2kgwvGoUNKQPdPM8QvuieOocuBk/GH/gWww+421?=
 =?us-ascii?Q?GZWn7B7f+Mb/wtZEGsIzL4YO+3FigK2hQIO17Pw5kRWBY8rSG9/djsFMkhoX?=
 =?us-ascii?Q?2KbMmncDFEFa72dHYuZL1lrngoy4oQv1oJwj7pqO+DBFhxGga2WnV3oegXgG?=
 =?us-ascii?Q?YG+iljyxAmE73PWtYvjjvMf5z2LkJCglXgz6b3/D9K/wDhIgBxR5YJk1g9WJ?=
 =?us-ascii?Q?S49ctngVMTn57Add5XLnYIDvd+Uj/HE9276oRR0VBvjjp44hicOyFsx4HAJA?=
 =?us-ascii?Q?Kq1v4DbvyU8qy2onbeL0qE7i17LbFaS6nK7CXJw+DBnkZvr9UchlQp6B1OjP?=
 =?us-ascii?Q?IVQEnTEaCGrBdN8rO9o9sys1EoN7gWhtU5HyDLnzNwb6uSyPSOJ510lK+FXm?=
 =?us-ascii?Q?xR5UtW7t7u4j7vz+f+HAIdASzZ0b3yr+hLwc1e7AkTlyZmmDUFJj0SPTjNlj?=
 =?us-ascii?Q?qXBeS2gycwNqpE9fccuUoYj7SWeIWu4sFMB4RTT3PhLbKQ5mrvSlrO/E4ZNy?=
 =?us-ascii?Q?GPSXIa++b2BnUzeGEa9m5PDwmyc73PHCTsCHWt/Q5LmIWk9rEbXY?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f5bf9af-e800-48e9-851a-08df6620a7d2
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7280.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 02:57:35.4709
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UHQ5w0yuHnucHt0xh11vMVvI/e0fLjqxJv2aO6ojqyCmGd6G+M5aDeR9a2nXfL25QJaXgFWCY9GOJ/hLMLNanwwgJo8Ab9RfjIU4STOVEqOlNUxIqbcMp6nbo/qsR+yk
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB11637

From: Jeff Chen <jeff.chen_1@nxp.com>

Add support for configuring and retrieving firmware TX power limits
through the TRPC command.

The series adds:
- Firmware TRPC command handling.
- A debugfs interface for loading TX power limit configuration files
  and reading back the configured limits.

The firmware enforces regulatory TX power limits, preventing the
configured values from exceeding the regulatory maximum.

Jeff Chen (2):
  wifi: nxpwifi: add firmware TRPC command support
  wifi: nxpwifi: add debugfs interface for TX power limits

 drivers/net/wireless/nxp/nxpwifi/cfg.h     |  10 +
 drivers/net/wireless/nxp/nxpwifi/debugfs.c | 299 +++++++++++++++++++++
 drivers/net/wireless/nxp/nxpwifi/fw.h      |   9 +
 drivers/net/wireless/nxp/nxpwifi/main.h    |   4 +
 drivers/net/wireless/nxp/nxpwifi/sta_cfg.c |   8 +
 drivers/net/wireless/nxp/nxpwifi/sta_cmd.c |  67 +++++
 6 files changed, 397 insertions(+)

-- 
2.34.1

