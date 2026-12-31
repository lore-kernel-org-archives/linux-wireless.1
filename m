Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798699411;
	b=Qq222Pa0CrdDqwUVvL1/oHc808jv8eCMQHKFqMiJgMKmlXyhpHKzpbMLx8diQY3MUL+J
	 4IrIjc1vbubnUMkZF6BZetuu8eeKQPA1qbouqMO/sC6JN1CjiyCCfYeqYGwZ7Xe7dolwk
	 bGCVR5/Dvih43F2uHCJJftX6YYwed1D0DxmkJdN5n2gA6KtA7N5LTjGzISunRpv1LFEso
	 T9z1s/FFrypPcHtHRX7K2g+9d5MAZofU4/aQ6sFJ3amCGgBXTO/dtruX34KZiuONC5sho
	 HaI5GmgWw9K51EDlpVizeJB7dh11oadrpw7vStBQYRvohjc+SSeHqTlOvn0/okvp1jQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699411;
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
	bh=4PLWUbeMOkMt1izM9IYSc+dJiaa0fE+Y4ssIOY/AkL0=;
	b=lU2+7vkOiEyH10YR2JFARydDPvA/pTaVwfXth9urDfHNYvDWBnnM/ctW6BOKg1keEew0
	 iD7zmfuuzVBr4utJT7ncsrPZNDMr+eY9vf9KE9DvGn7BEMq0dpPZTV129qEaSBaU6qC3M
	 A2H4HuiHxCpGyUy3dMODsOGCRM4SpbZ1UV2I81aYPHtB1UAtZHG/8K0uCufAwczslvRbd
	 EZ3MiXsyxlUuMFicpH2B0pp76l4AP3kDBJB+tg7kC3HZs0OtGy6RGbimDcTVwBcSBFjih
	 1dEGN/yQvJfuUXEmK+3ojfNGS9o6aaBkVVZfXOWfILyGFGQdF4vFDzvS8sdfZ0hEbJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=EndBJOve;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.18
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012018.outbound.protection.outlook.com [52.101.66.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D654606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 06:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D654606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=EndBJOve
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sYBvYtaC1+hi35PXjW9XZD5pF85rfAAhbS+yZNoUGqRZ24LrR1XtprJnjRcB8g+dhKBnkrl6mPp46B/bWPedilShfRaZBcsDTRoOY4BtM7t6peOzek/hFBiX6Sc70u2QZQNnCvm19QiHGbnLtdTR6c41yl5LAO+waV+/faKuK149v+U5JLQ7WPU1YwuyeVGLwKSSz9KsWCmjqi69ylYVp1by6hdLyuSdXetKsivNzkRj9WBLeli9G1NwKFkpUZjmD65dWGk/tv0LVPtEaJLNTMeaBu6wm7HFR8OslaNLkyPUVnSkm8aVvebz9MZPL/zf0rm1r6hazEIbI8rpwwtlsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4PLWUbeMOkMt1izM9IYSc+dJiaa0fE+Y4ssIOY/AkL0=;
 b=iBXO0+vJVSWZsOi8a+wC07xUB6iaA2McCr9YiwC+5UBJhWauS1NXfYE0OGZV7ssAG3be8+jb7J9bw59HF9BSWG+0Oz6+D40rEmTRjhXAPuRNRdsmqcCD2hRjo6s7Wm6gDtSsGxUFH8P0nO2DK4uyh/rTFIz/a+l7LMraoFsWAP33IrM3PeF01Mt8K+NeCV5Lxl/azPi/jOC/YTvVSmWoqr7Cu2QantOc+PMRials+vSTnI3nnb9+emIJ5fk1h6PE0HRuPWt1McvsXU8SzFAlE4Zh3ea8Z3h0I0IhTpjAHjYdz3g5vugsrQ04wGKkzmLh8QBsuZuNP0GZvNuPzmRgOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4PLWUbeMOkMt1izM9IYSc+dJiaa0fE+Y4ssIOY/AkL0=;
 b=EndBJOveTVPgGgBHPLNtsR4W4CgTXsHfCRzslLdZMDuH/KvRLEdoiF0uJrnsKTn4Hv92ovYW6LR/nB8ZT12ZN0ClbRvRwu48qsvvS1oaTaS4h/2NcqtaIw/2J5gk5cgrmEmykdhuk5PSimEVhoYXh8Ws5/zbRn9vEgGq8L3Rc34efGvo2tyA7l23PCBFYRsVAy/V9HvhkkTQKf2llpR7UVSadvSIJd+A/aW6R5NPN8IaffTbOkPjuZQSFz9mtg8sTA5WI8BDObPEc8roxuQ8E/BvYJmZogyCrEhnUCGqpXNMuOR3l/j10KE8zxS9fsbrbx5xwpzr432GUVEBF8cKBQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com (2603:10a6:800:1af::22)
 by AS1PR04MB9480.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 31 Dec
 2026 06:43:25 +0000
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859]) by VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859%4]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 06:43:24 +0000
From: jeff.chen_1@oss.nxp.com
To: linux-wireless@vger.kernel.org
Cc: johannes@sipsolutions.net,
	francesco@dolcini.it,
	Jeff Chen <jeff.chen_1@nxp.com>
Subject: [PATCH wireless-next v2 0/2] wifi: nxpwifi: add TX power limit configuration support 
Date: Thu, 31 Dec 2026 14:42:43 +0800
Message-Id: <20261231064245.1352683-1-jeff.chen_1@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TP0P295CA0053.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:3::8)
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7280:EE_|AS1PR04MB9480:EE_
X-MS-PublicTrafficType: Email
client-request-id: 707d770e-2b2d-449b-a770-fe43a90962d7
request-id: 43839c57-e765-4eb2-c745-08df67095e41
X-MS-Office365-Filtering-Correlation-Id: 43839c57-e765-4eb2-c745-08df67095e41
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|23010399003|366016|376014|19092799006|1800799024|11063799006|56012099006|6133799003|18002099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	TCbJgFZw0hkHpbdlLRugWwBcujjmIZx75YlfJs8R0Ui1Lxb6LJ1PPX270xMPB9DsYxi5Sm92FJBvMjR1odcLArA6ITDGk8Mk/tL1oss6nKG5X5PaUT5I3tcvvVwUD5SK4MGeVmzwkiyjbiAQMeZ1mGVJ61RvAepyiD0UfpB68jYGpp5Nb8m8H9kRCH7fzbViKe7foCbRUAzMuseGaTGbrqPlzNL7qV31f3Bl+sjCEk1yvK0zCPMatobkINvEmbd3qketf9VEwyTYng1aEoDdebAcwqi5OUQqe172HEm+nou+7lHkrdGDscrr5NvhZHIkNq+E734Ucu0q6kpt+BVLQZDbWHbmeo9EjSYHz/Z4xUh9unCs3jzH9ouleTnV6tiWQ00T36G9X6knz+ulzhCnd3xrvIcZkNDa0IgoI3ZxXakHEzd6HLRZ6Q1DJDdlliCCDTqGjGRwm8LuTT3A1hPtRS8u5Dz/atQUMnnfBj8xf4MNgCkM/aKzpYhm+YWjzs3kNA3hPYYZ+mpqRz3ubU7jAGCVqy9enV/FDBrGjpWoM2hDnTZLj3o0LRHdJGEWMbsVtfHUHiiGHzu2XlgatMD0ZK4kgMOUBdYrvGcuRrqRbkHlIClWsYHyP9zgv4FhfBI3hZsWp62PIkhkrKIXHSZZX9QwKUEFo+028PoMzS/pFEE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(19092799006)(1800799024)(11063799006)(56012099006)(6133799003)(18002099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?2ilV3YZHZot+JoHti6VHFAturE/JyB7Fz19wTq6egy6oGEzd7oAJs8sRtiY4?=
 =?us-ascii?Q?FgrgTE4BZtpZjDq11dib/IR/3vLQTPx/62SYpF4qJNcqYdQ3BC1wNYQ7GYUs?=
 =?us-ascii?Q?soVQLO+cyfZSdquHvYsqFixVjoRoWTxQGst/eD2247BG0EMSFjYXzONAVxHB?=
 =?us-ascii?Q?ZP8rIcEbugCw68LZg+0DcXkhDosc2C3vlgwCObXHd+396GoLacfNdTwQLcIw?=
 =?us-ascii?Q?qPhDiJ0varsCffbkxZU9ulKwtpKRdCQiAVMIXHo5xjU/9OGMgm0YL4HnLPt/?=
 =?us-ascii?Q?OdyPBg+dNCOXeHCE9/g39IHXd4S4ifQD8t+59VBeaf2CSdZJsboKwJrwcHR/?=
 =?us-ascii?Q?BpcyHQRKauImWRJ4g5/4gCdhY0K+sTJvwlLOrwPY3U+JB7Nr72SJp2NrbiyW?=
 =?us-ascii?Q?6OrDQTwnF4c/jY4oIjL7Uhho+xqKZuc3GNIC5BFs9lEyMeIv9mSrk2y3uSO/?=
 =?us-ascii?Q?odemmp2TGZxx2QJIlMnBGs4pnOfNyOkPHWcqh0ok8goWz5VLwM+iXfk80ShL?=
 =?us-ascii?Q?MVpoSXF3JnjrGSMAGC+Q4kW0kFtXFtlF+fEYy/nugOs9+33C5GJrBnkJwoqL?=
 =?us-ascii?Q?Tz6rWaRri7kZdlmRazza6ZwJ9B8AyjZOXkKqV1f7t4zwNdCo4CkfPPod/Ap7?=
 =?us-ascii?Q?ZRCSPxclKzl7fhHxnHPERdSgsTnjSGXYSpb6bhItWFl69nr5OBhSihigBPW6?=
 =?us-ascii?Q?6ZTrolCV/Be82pXdiDpK1Ljfle/Rh3pIkKQ2XzEdFfI0CZEFO2K7NFsJINc1?=
 =?us-ascii?Q?tBUnZy654MgpXxyXBLAN/FN7kZxCyZcG62p3DBEtN9rn7tNu5siqEItOgY2m?=
 =?us-ascii?Q?Mtfui4QjaReqJ9IGyEjZaqe3dKbhn/5XbuLVeaeuCW+3saw9Rvb1lz7iY64v?=
 =?us-ascii?Q?I/S8E7d71j4RhjIXZMY9B8rxYpXD/suXWrDnkR6OKEZGyvfZeoSxoPWDqdxU?=
 =?us-ascii?Q?mVf7c+JoHHW1F+Qmuo135OQw/NmJ0w/SpYsYR+KZanUWxThyK1QVSYzhcvOK?=
 =?us-ascii?Q?P9vIDEXo9zXVpbYrThAaiB0S5zXyYgnak1/0nyX70PsXDhosjtxI65mM4U5+?=
 =?us-ascii?Q?cLf4CWpGE50aHmyELk+Kh3lK8Yo0J4STnd8PP+dkf+jI4Cpz6P6TaJXMClsX?=
 =?us-ascii?Q?D46fhMu+WLGbbWJRyHB9Lj6u6UM+BVxW2abxUYDdMfqR+p7VTnDf0dx9wyt7?=
 =?us-ascii?Q?vkeDJvjokPHiY6+WeUq/QasbkWH7MRwEN/InuO0EbW3rd0qJD9IHFN05gFwD?=
 =?us-ascii?Q?pMFNV0M4qFPk59lv4MpSHzXtZZk4s1l52ed1VGwnnfkU4eRKrQdRev4vE60u?=
 =?us-ascii?Q?NgCQN3be8TeOc2fHRJuLEB0DZ2h4BnqPh7F76LmxiOsc1jtBhkjW1Bl3+UmO?=
 =?us-ascii?Q?KbuOQ4Ls6YFBN1TeoExo72P8y+Nef3JRqH1LUWYvvo46x9asNQtOJlysHtd5?=
 =?us-ascii?Q?M6d3BSgT/MQ/FL2xHsSaRkxWs03uMT8eHC3O42/KFfd0YBQ/UOLsQpRBU8zW?=
 =?us-ascii?Q?0mmBSw6Uz1o2QnV1qNn8Wi8eSe/DSqHugyafaoScM3hvv3SAfKjie0AIa8tp?=
 =?us-ascii?Q?Tyl2qvO8cOpuSXYZnvNHdaZ3p6C92UlN5qA3mmUjkALuzqW8u77vB8HK/+/v?=
 =?us-ascii?Q?Wn90L8e/nsGsHktdYFgPBiT7NrNXUqXfnDr5ZUZPPMBmieyvdM9HUwKVtcCf?=
 =?us-ascii?Q?d336/7QaqDguMuPP24328JWKWii0mFwnmqxkBOtsmW0LEPmWJYfgCZS6+DWV?=
 =?us-ascii?Q?rfGzSjv7kCfD+imflOp0Gh4RjSCePC/jmt0vAVY5eU8mWOtq3ffo?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 43839c57-e765-4eb2-c745-08df67095e41
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7280.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 06:43:24.6978
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eyZx/HNNBvONc7HfCthanAKGyKccJqBmEp6Ne/El4D31iZ+7j8VL2cafQNIfZb/6ASzfW6XxjcDtpa9wazlPQsteqh+sjPjPEOPpAaB3tqkcmFOmMtRV2eqQPeGfhQiC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR04MB9480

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
 drivers/net/wireless/nxp/nxpwifi/sta_cmd.c |  64 +++++
 6 files changed, 394 insertions(+)

-- 
2.34.1

