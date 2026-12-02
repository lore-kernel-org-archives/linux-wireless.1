Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796176617;
	b=yTg8sN8Uq8UX6kavvQMxDuAtYx6l274pUUPWishZUTT3QrJTYdZQblX8wAd5lUh5Eow1
	 GilXFP8TOo/RjYGEzVKHjFPC8QOz9DGbX9YGaG/lvNWZ0dE9o9yhvwNJ35Y6UrLf6lNpT
	 9eDEY8mU85gLbvX7ecXfmVpuImkxTbI+Bpvpd5FEdNtQ5Hd/NSuR6SNROaSXR/Ze+ejC+
	 10P9V9So8EWYwCKxolEYOdxq56l6P/4fWATO1LE0eP9ZjNrUH7oV4cYKtpIBIWtbvGX30
	 rILRMF+KkSgTmMkG3COeq4IQzqLdi3wWyGLAfeo38CB+TVvRTTxV0sINO97mpS5UQ5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176617;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=mZkHzKoMnUGc4Deigvz9IV2Od3rAwqQ7nql6MCtePXE=;
	b=r5cQOXZk1WzMTb2JbdeIpbUcnQWWb48dR1ztdg5mm8HTC3aCca8WEr75ft/MYdiKFtoA
	 E5FSXeHF14djCtzXda5m/ys8GLh1ywO19ZMcFdKvVlItKFD+V9+pEfeiEwwxLOrwpKqYN
	 i9wUvuNlR4wKdqF4OzW65+vXhO1yAkZ9+d3++CFbjy675e2lcoXdkfTPxIO2whG0k5s0g
	 UtnDeX8m1Kk/kl2a0+gXtFUd6IuPppMZ4FYjF/UDBqo0m1Y2rD5SUxaDCL+BFk/tpqf+m
	 OKbnnRP3r+u3D3a69/cAsingy7qpfqjvikRkUxrkgnYyOoVHLcKVzvnAQH7qA1r0JMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=YNHK68QF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.17
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011017.outbound.protection.outlook.com [40.107.130.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6E1A606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 01:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6E1A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=YNHK68QF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fMrp1HE+XCUqh+qRM09NGwMC9xeW0IEdD5IN68IXUlfucXsYe9LutNqGRzVUIcasJGr6bDlAH0O0YHtjqqBauHHTUiubkGoTu1J7n7EO0bs90jJTTu3/lD0xk2VbEmxrZBg4bLaDH+U3UnKddxaEWDcOnQBw7bQD+aMbWoSAxFIY3zIercWaM8CcSLbb279cbUTBdubozXi995vcZUkkli6CiRjWMVGnRhbZHiQn/TRz3ux/QvF5CmY6mGOqlIBoEDkbJOuv3AqSNebHmeW+CZx96yuw7OTZtacmplLo6WMsXQ/3wzOgg+6Mg5/MxLdylUlTeG4MEDhMVtvOgssJBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mZkHzKoMnUGc4Deigvz9IV2Od3rAwqQ7nql6MCtePXE=;
 b=h9BM8a5FDOtJ39cy1UVaIZMrBgc5Kdg3ei6fd2DaAGWqhCM52zt6kDxY4o8RHGATmqaLW8ASP3pp7kxxMd/m/P0z37mMkJbpiWKCnq/Ozh0RC+naHcrIS4L4B/TmlaKdTuOJI+kEFVrfCjOJn2sCtfntI3w+8geL+Nl7XJYggkbhASaOXDxKniDiHeAd+ANU3Q+8vB636FejzcnHODSKnp3H3eS3/F9kyV5zeK1FimpS6tnjOu2SmjYd5k2KB2Tn3qtMXcKGSeTCOIMWlQuugik+7gZD2qKdbEN9FT1q+YMH1c3YvAAOOBC45cFdoErzy3qMFpXzOn2K++0b42CWww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mZkHzKoMnUGc4Deigvz9IV2Od3rAwqQ7nql6MCtePXE=;
 b=YNHK68QFzOTwLnTcfic9hE2Gbp4Bztho5QoMCmYFNIIB9I2OgBqk6eAvdlLXo3J38yP+5GQUh51tgsQWubz7+sm99BFsXS8qBm0Dj/ZLy8InQMET4MTATobTfdBy6rW+Tu8Frsx5+Ixk6B/M3i2qb98L/PrUu6DGefgTYQHAw8+Y/JxmHCIo09flNZ2nLgIRefPgcXS7olz15L+JQwzFB/YC6taQHq/94bWFgPuAw5vcyLcfCUy381j2MleO6fTIJ0v7BM+EEomtRvtsIIZBAjbqKM7LKPIqE8hCziJ6V/inLJGf0dIPX0WOTcspKbMDb1RSA/J+o9yTtfqpxEy4Wg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DBAPR04MB7272.eurprd04.prod.outlook.com (2603:10a6:10:1ad::21)
 by DB9PR04MB8219.eurprd04.prod.outlook.com (2603:10a6:10:24d::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 01:56:54 +0000
Received: from DBAPR04MB7272.eurprd04.prod.outlook.com
 ([fe80::512d:486e:56df:d3c]) by DBAPR04MB7272.eurprd04.prod.outlook.com
 ([fe80::512d:486e:56df:d3c%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 01:56:54 +0000
From: jeff.chen_1@oss.nxp.com
To: Viktor Korsnes <viktor.korsnes@remarkable.no>
Cc: Jeff Chen <jeff.chen_1@oss.nxp.com>,
	Jeff Chen <jeff.chen_1@nxp.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Francesco Dolcini <francesco@dolcini.it>,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH wireless-next] wifi: nxpwifi: add manufacturing mode support
Date: Wed,  2 Dec 2026 09:55:32 +0800
Message-Id: <20261202015532.3588757-1-jeff.chen_1@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130084613.30895-1-viktor.korsnes@remarkable.no>
References: <20261130084613.30895-1-viktor.korsnes@remarkable.no>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0119.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:bb::14) To DBAPR04MB7272.eurprd04.prod.outlook.com
 (2603:10a6:10:1ad::21)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBAPR04MB7272:EE_|DB9PR04MB8219:EE_
X-MS-Office365-Filtering-Correlation-Id: 042aa22c-7222-49ab-acbf-08df501789a0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|366016|1800799024|23010399003|11063799006|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261026121527099003|261022075727099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	E35IaOLEnGMOpc2KCvhn3wLz3Vv24StrpE4+l2ENrkEedgGDpZ2uQzS/W7h3yENnq057P8l8e0CIB0ooCQNbcdDxpWfqFsD943v7pFmyoYX/RkZ8xzi6ToWmyOisOQwEoGDf+8UMBKAaDhw9vVgL0l5E2uSSVFbV0ZuTdCF7+wBTk1v+cLC72+L1ydpQNXO6loVJWUjH1GboHmCeG7YtQDQUmx7ogQF5Nc+WMTrDlPZLfymYUC6+RG4ZiGuVvtjUQmMeGP7eAx76x78RN+IMtmt6k7fenZklLlI0BRF86YlW+33N3/BteylyHKNzpG4VU6O+pYlYCs1L2TMxZY1j+HAg4mFGwnWp+OPxRT+5S6j1PfQtiSqSRjkI+pGk8mgI2gyjeqVx+d3HNE9FnGmG0wqmYey4N6Xx1v/6ALeMvNEU5IwmT7IWRcec1OqJP8wvuK/ZagGLXf42w5H+FCisqzHEl4myXyhRntuujg8RRWoqU4YEy1CSy3p1ZDyozDtkyo8VlsEegd8pq6pVoUdBRPjlr4Ewywz5C9Zq5mb6OJnnGwr1TbAsfYmz5aE0wcpQT3uogIfRYUCC8IsJEfH4S/VFytf8EwEt/uZzMl6FagP/b0g5bjCn/mR8q9suPYdSbA9WdtNkkRUJJ0wkW5UKCHyGcG/dbHxuGCHE25he8WY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DBAPR04MB7272.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(366016)(1800799024)(23010399003)(11063799006)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261022075727099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Y34Fhod4xGHl4Gur0n1oxj7eaJ15Zq/vZoKr2Bh5ATs17hdpBi1yDXQUoJOM?=
 =?us-ascii?Q?xCfGIQuKJmYib6SPqm/afXoDDfyPhVhE6+hKObmMas8loJe7h5ZedaMTaSTa?=
 =?us-ascii?Q?qAIfJ+vQXc0ETeF4oKhouJeY1JKuhPdk4tZWzDYaIl2m70KeDT3hr6LLwD/L?=
 =?us-ascii?Q?RCR3pcR8+yVeDLCPixBKKOpLRhj9LNWUFp8FNkTFnhp7YORw70ucOsXjHfUr?=
 =?us-ascii?Q?ClR/hqvv90oxdStmnDl/8TcIHGVpkqATr3QsqK4vDO8wXILMAeUYZdqM5ULZ?=
 =?us-ascii?Q?CIHCmj2iKJOM6koYj5zW1aLp3Q9bMSeuT3O1oXsaQ2KzBAV2iFeX5roFBPbn?=
 =?us-ascii?Q?dnpkm6hHNnAAgXNVsiQxdPA79UQLxMIO2iyiMAUtkVTIJ6DLc0RT5hU1cpCO?=
 =?us-ascii?Q?M1VvHLHiQrnSASueNvMmjnBrH9zw0PRDB09q58R+3nObTUtpmgpAr9pIpsZw?=
 =?us-ascii?Q?HV/8BLjAbzqrC+4UjZghcWZl9Yt0p7BTiBue2i614j9lVGUTD9mVCeKgCDfm?=
 =?us-ascii?Q?xCBLwbJUk1zGkKbbsv1y6TdZxGhjH4T1qhVgXEwnQdj2rrEiXVAxMItfQl2E?=
 =?us-ascii?Q?Jex5UV3ly4zNDod0lJA3iUHsEPl5ZwwaQ1o/1+C4O4fLKvKA2nL7PjouF4z8?=
 =?us-ascii?Q?rqs0VTvYL8HmKmythqehWcn7cNKVWDKPaN98Iu7GjUwE87rOp6EGSX0a+CPJ?=
 =?us-ascii?Q?kxHXCh0KU8JrQV4r7idH7ae6lpchXM191uyZPMtPnTGwMD0G+4XJAdEXFX0+?=
 =?us-ascii?Q?VQXCMG+q/fo2RG9IHjW3Ux9Sxz7jxzLsc6o4wHW3GEg/726XVb4n290EmCGp?=
 =?us-ascii?Q?TMHNzrlduFxjBvpKKOwII2cLTR1rFvQ2RXBst+ckk4/Q5SmsaeTDSnND3xfO?=
 =?us-ascii?Q?UqbVhFFE2NMo5NpROxexHGBwI8u/zksEnmmn4vDLjTs9xl/vXgVROcxkAADL?=
 =?us-ascii?Q?T3+9T1lDXe5NVj9aaO4l2YOkwRGN0Zu8PaT1kB69pwEfnvpwg+jqCeNVIs0G?=
 =?us-ascii?Q?rEdgo4Q+ZEx91KcZMGqWH2OZyj28ZPxbans5Lg5b1f88RYe0yMqNOj+AOBfs?=
 =?us-ascii?Q?40Pf7Rdn6l3CTuT3trb3CGczzR303keZlhN+p4MGFrSowenMtR91S6/NIU5D?=
 =?us-ascii?Q?SHcUXYE574cVPO/NQb8N1YzZJLwjYMJa8XkKaBdAHGkR66k15KdShh+4h3EM?=
 =?us-ascii?Q?3mgj9MXcHBhgmRRbuk+Cd67eiBf+WuWs+DDbNKLDvALSSevY3XEhbimIuWtA?=
 =?us-ascii?Q?DYzmaGpsKVNg6qH4rOy5588VFde8euFjcPadkwzI0nA6ACJcj3x0WXi8rTH3?=
 =?us-ascii?Q?cdogxOI4QN3barUQ1eNBRT2UWsSoZtDUZoEEM42DgX5z0asKWZNyM4lbMBH2?=
 =?us-ascii?Q?6mUBg03aZXRjdhyOfaVoSkdP28uJr8jvYkvNfY6fchzT1+aTSmWeyUZgHFGc?=
 =?us-ascii?Q?If0P0PaPCaagFnLOGIh1DfCAOwSNqVksMlLCwsIvJLAd4231OzLn3oUkMbB4?=
 =?us-ascii?Q?l/GMjU9pa710ZZ/3W7Idp9u0QJACI6AxKpsoiVaNc8XGOquAl+VVIUt35mq3?=
 =?us-ascii?Q?PWdlu+1PBSQO55JSrJRjqLS0jifajPT2cOch5oROYutpZLShPNt9/j0uT9/X?=
 =?us-ascii?Q?uWmeNLLiOtxbJ2FUFN9+Ys47gkcQfLOpi0tEcSqY5srvzg6sP7WkP2u40Et4?=
 =?us-ascii?Q?sAIn3obgRb9FMuri+aCxcS3Nzj3CFj9UOKjrS66inyXf5qbbFWf9SqRbvgY/?=
 =?us-ascii?Q?W5W7dHqNbxPs8AjQFmJDFBpn/U3XTJ8w+BBg+/UARH+bfxgEaVX7?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 042aa22c-7222-49ab-acbf-08df501789a0
X-MS-Exchange-CrossTenant-AuthSource: DBAPR04MB7272.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 01:56:54.2467
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VbJfRqBWVR/SdbitGV/tdli5eAsTZs3ZHOxDp7sPmqnVuV52ooO/FiS/aZ73haBNLZu6TSfyyohV3yDFja9MiQrsCD3brMyFejBB3RtuKta7gZeGZyiZTzdMyDYPjr+i
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8219

From: Jeff Chen <jeff.chen_1@oss.nxp.com>

On Mon, Nov 30, 2026 at 09:46:12 AM +0100, Viktor Korsnes wrote:
> Add a mfg_mode module parameter to support booting NXP IW61x devices
> with manufacturing firmware, mirroring mwifiex's mfg_mode parameter.

Hi Viktor,

NXP's downstream driver (mxmdriver) already supports manufacturing
mode with labtool. Why does nxpwifi also need it?

Also, the patch adds a new module_param, which wifibot flags as
deprecated_api.

Thanks,
Jeff

