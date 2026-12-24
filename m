Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798105205;
	b=OI99mshCjwOng/8n9pSZXdA81ofWQWxLWF6J0gERuc3EwMn9ZBAw1R/423TmGw2GH+ir
	 zCWDee4zcfLdEKDjSmH/7r2wehuf+tOsaXe4cahrc5ADbwH3dsNQVvMBEghSVOLEsLeI2
	 aEnYTE8jB774uHi1FgDNYVfaF7Ah4mR5eIfp+TskP4qmkxPeSFzxs7f550ngXmgwZnRMo
	 xJV2xXkP2ZhOyhnt+bIWPs1eZ2nDuQ0E6bUGcwbRBrWaXAdrbJsLP0NT8AT1eIR3VQV5l
	 HyKEeVcHUBCAbzEyPb/SLiOT8RZDuc12aDaHB1XxcZ5udq/H2mSrprj7+9iLj/7WZWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105205;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Disposition:Status:Lines:Content-Transfer-Encoding:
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
	bh=Ekz2okbb/hu433AI4SfdMO9WLK+pXaYGu0G+RB2VFn4=;
	b=He1Zy9Wj4N366zkWdKbThc5som+L22fD76yZIi0EMm353E+T2JdQxjICLXg581lm4K81
	 idJ+0iZ9hcu2E+hW2KzdgASX1BR5PSMofXx2IfiIJmmi0O0isZfp2eBihKNMyc58oJDdh
	 OYq7BNgZ48NNkC2NlcnfGy2F5dzHxj9CzLsrvxw5KpAACm4MunD5JG9FAQehTc7qSONpz
	 JZ+ncYjfTXSBPCovOX1bNU6MixqnKMJfOwFKkx2seYw8XfjBqRkAWJffc0tXuDWVwj2xp
	 I3Wp6ASlC/+CtIUdIz7DWx3db4pm8fN27WDsGU2VdJv71o2md0uS8lFTpLk9JWk4JYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=jqLeRTzU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.19
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011019.outbound.protection.outlook.com [52.101.70.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA24606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 09:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEA24606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=jqLeRTzU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l+vUBzMudr8+WZTymBysUF5NuX3r2dh6Gq5j3RJQPLHPwXnyZlQl85CRvUz2eYllBa95PVUF4uMy9wyPdWGjD1Gl1988+pRhy9Zum3ZSBt/ssxp5aZalB5IKMczmthabVp4S/9n+F4YY63EtzrmxJNXi+0X+8I2T8IAzbdhnOVAOfN4gwKg8UUQNP0bDNUR7Fqbaq5RtvBdH/iYm6muZMON5UBkzHon1VAVWzOQpNKDfcmFIIUQjRwsHzMsi4Mh8+tdxFIUjfjot49dGg6os76CzhZmSZCoOSe1Ja3LSV6N24A9wlC7ij2sydWkqMvjJCbigrQVvyh4PzXdfcgnFeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ekz2okbb/hu433AI4SfdMO9WLK+pXaYGu0G+RB2VFn4=;
 b=kfl608BiaFKBcbL3xuTrSKArZU5bTnDnjooLJ1raJGUY+tNR2V4P4+FxmNdOhOn9WIUP1ZdY7r0D0Bl0IeBIe0WcusmsVLSXbqMN0tIka18D/TRoO6mR/rysFdBmSGiOgjPlFm/ijNqY+T993lhkuc/STiNENEaITRZ9kh5aMxaj4IBVXzv5s3dMgXgDMqVkq/ITMB/MKSZKmYwwwfOybvLTcXHGQc0XR6wwvUc6cPqQj2aA4BmZuWxnGgq8N8wrFnrURKglrRVKVl0mVe1EW9dk+qYuOEAFXfxLq70NjZmcdv4uOm8dVYLXuSMRVDtvjJVrD2hKPTKSa3nXSQ/e8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ekz2okbb/hu433AI4SfdMO9WLK+pXaYGu0G+RB2VFn4=;
 b=jqLeRTzU6VPnx8vf88i+pai4EI/19lYGuevExj3Mmib1L9XbSwdDz23Ngt6k6a2OuXJspfmOM2d/gupW1xnPLKwUvflBnyyJkB9Tg0CctcSknOUYkoRUtU4iA52+hB0FSJ/j8j3K9o10Mn6gh4e5GPeE8+dsOf5JF63B/Ds+Iziiw26xXnC08rdg8AT3ZqKTZDlR46tsXciOCv7qrZ6twGi9F1X3Bn9bcGIbsPgYfz0Jes7BOj7P5MtxqC1V+M20DkmI7CvQVS7sBqqX2nI6cKW+v53zXgQlu7d2NZ11VIckTOMpvuXRl5VLroHWXBMPiW1wZlsp6dqusqZx08xfoQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com (2603:10a6:800:1af::22)
 by AM9PR04MB7684.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 24 Dec
 2026 09:40:02 +0000
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859]) by VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 09:40:02 +0000
From: jeff.chen_1@oss.nxp.com
To: Viktor Korsnes <viktor.korsnes@remarkable.no>
Cc: Jeff Chen <jeff.chen_1@oss.nxp.com>,
	Jeff Chen <jeff.chen_1@nxp.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Francesco Dolcini <francesco@dolcini.it>,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH wireless 0/2] wifi: nxpwifi: fix SDIO card reset issues
Date: Thu, 24 Dec 2026 17:39:27 +0800
Message-Id: <20261224093927.231971-1-jeff.chen_1@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222154156.296819-1-viktor.korsnes@remarkable.no>
References: <20261221114811.42407-1-jeff.chen_1@oss.nxp.com> <20261222154156.296819-1-viktor.korsnes@remarkable.no>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7280:EE_|AM9PR04MB7684:EE_
X-MS-PublicTrafficType: Email
client-request-id: bb6d62dc-8164-4d61-90b4-10976d293fcb
request-id: 96dc9908-3499-4b17-0f56-08df61a1e1bf
X-MS-Office365-Filtering-Correlation-Id: 96dc9908-3499-4b17-0f56-08df61a1e1bf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|1800799024|19092799006|23010399003|366016|376014|22082099003|18002099003|10067099003|261009223027099003|261102123227099003|261022075727099003|261021121427099003|6133799003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	FuQghCipq53C6XjFWfI+GpCpAT7NgW5uW9cTCGPinCkTN9Qx+JZTb+6nCw5jIC3GDweg2G8rEgvIwP+2IeHGa68ZOLLvhphAJaqquVAhLuLTtHr9xvu2nMVKwIQ6i3kVcz5aS3qfE5zWqTjttpLrii29UGzlkcgwOROBsiArKI+SKZP4zAWxI7T9l9ANUgRqGtZ7duTKPSfTy/ZNYbucE5iYUEvMbHVl8/UnH58PeUtsFI0SYJuce7aDOv+8jI/s4GDQUp0Bc662ZnPB4DRC8V/G18Q67z6YcOId33uChV3S/DZnIOXEztwQzphBr+6E4hpg5uWOvxY+OotM/A+YzsaX8YH9S//xsqGSQbscQx77RlnXyDddbaFbSBwEtTxk+kvCh2T+dfvYiiSmgW9764/+DCJWvtOfuQrE9OU45aM36gISW1TLunVRd4nqCFoplrMYuS3TivMuEmI/CgyuxbaIZhIcM3JUXil+lQ6jhgo3B27TQ6RKEVUV2rPMoZiwwe6L8q+xOYvFF2nZQepAolRwR9q0rxhq05MKcFe1uJOAeoKa1VrrBRLy+FetdprimYvQezlcWnni4gGir86v5ZjfmmoEy2aIpbaIT/LNkHK4s01E9PiqHDTlFYdJBBuw
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(19092799006)(23010399003)(366016)(376014)(22082099003)(18002099003)(10067099003)(261009223027099003)(261102123227099003)(261022075727099003)(261021121427099003)(6133799003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?JbII4XsNNdr5FbfFJX0JZkZLUYRgbHjixKS61wpxKalNCnpS5gne+vDF3DhU?=
 =?us-ascii?Q?KJWOGIIo5W0EGGq8x57aW+C+8Jr2Q0btABUFXxxCK7B2Qxlc/9EHUldOel4f?=
 =?us-ascii?Q?iyiORVvTmbXd6r7K6i9Iv737ueUGbct6/dL+oZlkOYF3SOS9oHgc5h5lcQLc?=
 =?us-ascii?Q?dpNpr1jmD74kNYsD1EQtS7wFEuP3LHIi53nFrmXS1Av4/sqqWc2P+Bsy8IWb?=
 =?us-ascii?Q?B6HRrn7x4y/0XxOLyd5YbO3sJkDBelByzyq8CO/zoH5YdsMbars0aJrBfFC8?=
 =?us-ascii?Q?WubSlH1lnRvfTcPkz+Iev7NE1K1hhuc5gHKrSJPslSg0I+3VwvDMi4ANqRHY?=
 =?us-ascii?Q?xDdNkK0WXp7Afiw0KZcx42suqAQdeDBOHZQqV3gsHzBUJruITF+JzKPuE4CN?=
 =?us-ascii?Q?lqgGRs3cKoYbA6bRVUrmjIzHmDpn4v8xv0qgiTLY4VL5N6tlvIoiy/vD1QQE?=
 =?us-ascii?Q?k0iwRuGrqX5YyulMiBdOiwsqclg1R8j6wNTK9Dru5layg6vTEzG+vGIs4Qio?=
 =?us-ascii?Q?6CX/W0svblTM1MFArP1S6UFKVLtw4SjKGSqQ/NPHWJhOs0ft0++zwX7xEf9e?=
 =?us-ascii?Q?hRBCmP7fEnmIXchEfciv5qvSB6/JIvs9iNY0u0N+2ew1Jy6+DAuJAYgJRYTh?=
 =?us-ascii?Q?CwCeLmtSnRzVRew82JLJvkVrinnL02PxOrLRlsEtWo9ZsEpklG8qLg9obmGD?=
 =?us-ascii?Q?FrfGDcSaynPUlw7IVQm04ng8mb9/98QSE0e18k+uvByAgCv7VkdLwIx31HK0?=
 =?us-ascii?Q?H2DKF3IjtArZUmpwhH0nKVfMpZb5I7DWGkzAKNlUV4izHIbK3x9fIol1iPjc?=
 =?us-ascii?Q?NoZNMf1hyu2WHhtgHoVe0Ju+5uaB23Fz97wlRivEZGLfY6vR5VYy0sy1StC+?=
 =?us-ascii?Q?Zm5fJTfHIC122SdekSXvqh1/oCqbeekQAYD4TGdeqeLbaTgSZM3OsG1gAh2Z?=
 =?us-ascii?Q?nc0d6xIKMDXuhcJTJYGMOsu9mV3feG+2eN4sO2wHjp4qOx1/oce3ibNmxrWR?=
 =?us-ascii?Q?9+L21ur2Gp9s6gHtKisTGlQIrO/JVm+SWyydi3rdtujMkEjIHNe8+dDmgWSB?=
 =?us-ascii?Q?8IajrgF8yoMuJ9wdERm3Wv4PZyb2+b4yjoYsFkgQiOAiqZh4/1Mi/X0rasDz?=
 =?us-ascii?Q?9iRoZwEH+UaHWizXUpeyAd+rL+T3n0n3aedmA40uGFb1UTVqlQB3XyXMdRUD?=
 =?us-ascii?Q?NIJF4gkhA96kUGHtba591Us0m+DN0WP5K7ZZu+QpKmsLGlagdHDhdnti9M3t?=
 =?us-ascii?Q?+hUARI6Oh6ICrisuhhp4rP+Zd4zhkjDkI1+zMomwFxfaTuJrOnDyf7h/JYV7?=
 =?us-ascii?Q?7xnBJ/xE6b2lY38SbdYfXOWyOti9CyJyqn3RkIqJAt4KgP/Ky9GH/SpnIwLa?=
 =?us-ascii?Q?s91Nq42AJH7sMgrBufs+CxWvzUDxVd8hDuS+ZKDNiJFKbUc1rLxO5n5rLiE8?=
 =?us-ascii?Q?Z8IY8Gy0iJNk+titOCE3llgPpMyVKxxi10zQ9H8GcIuIumpgYp6owfJS2z4a?=
 =?us-ascii?Q?5krPI0TlL95STqx/PSk5IuanmPVwEmY9SWr2tHYSa28R/v6BXFaQ0hhzYfVv?=
 =?us-ascii?Q?r/mCPTnh3Ij1lvsEH5zUpCjF/Tpa0B7i81a/SQEfXTJNbFoykfOklTcPuuSg?=
 =?us-ascii?Q?EUVozvYqr3WbGRBLAWOhZdawYgyNQw0IB7BDUo6JHJot6407kiiM9Lss+j9D?=
 =?us-ascii?Q?33uqSXI2veTyy2jI6d1gXVDtHyg9YJtxSTzKpk58YGprje7Co+aCUddxcUKf?=
 =?us-ascii?Q?MGqLc5a529s4ygy5oX7NAsFZWQO0oQ08uLUR9Cm6qkugiAB8dsDk?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 96dc9908-3499-4b17-0f56-08df61a1e1bf
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7280.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 09:40:02.1498
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FRKhrVs3BXr82iV0FLnoCWnfalIj4CisLyRqMwdcWkxY8lhSiIOYovvpSF+wz8KLeQ4a/n1cPe34YeW6l62SNIdevVqLKTIogbE/Pawo7scqCE3yfnxRR5RATe1Wv8by
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB7684

From: Jeff Chen <jeff.chen_1@oss.nxp.com>

On Tue, Dec 22, 2026 at 04:41:56 PM +0100, Viktor Korsnes wrote:
> Hi Jeff,
> 
> I tested this series on IW611 SDIO (i.MX8MM, nxpwifi backported to 6.18):
> 
> - Repeated debugfs resets while idle: passed, firmware reloads cleanly
>   and scanning works afterwards without deadlocking.
> - Module unload racing with reset (rmmod at 0s, 0.1s, 0.3s, 1s, and 2s
>   after triggering debugfs reset, followed by modprobe): all passed
>   cleanly.
> 
> During testing I also tried triggering a debugfs reset while associated
> and after passing RX traffic. With only this series applied, the reset
> itself completes without deadlock, but SDIO RX ends up wedged afterwards
> (re-authentication receives no RX frames). That turned out to be a
> separate pre-existing issue where card->curr_rd_port and the MPA buffers
> are not reset on reinit, which I sent a separate patch for:
> https://lore.kernel.org/linux-wireless/20261222153021.290374-1-viktor.korsnes@remarkable.no/
> 
> With both this series and that fix applied, repeated debugfs resets
> while connected and passing traffic recover and reconnect cleanly.
> 
> Tested-by: Viktor Korsnes <viktor.korsnes@remarkable.no>

Hi Viktor,

Thanks for the testing and for identifying the separate SDIO RX issue.

Best regards,
Jeff 

