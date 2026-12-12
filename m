Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797094272;
	b=RjscIImIAWgNrbloalrD7KwNbYqkF/UqWdBifYIP673sqfbf+F2yLYXV6U3p7220tnOZ
	 pSpvcTstk0dOcGD8cEdUoHxp8wGzsL/W+FoWGcUKsquKS/lXfTfPe6OYrl9uAk61EckQj
	 Ug6ZYZ8zd1OPaOERHhw0XJ8Xxj0IPO7cgyVgnsNpC258jdgEyTq62uZ+P38uUnyyq/XQz
	 W3/+gtoftm3cPyucLfRPK655TeL/VYVrADcJULD3ObxsMV3l8KZnk10aMElMTEFj0WZ8U
	 KuE6p9nvrA6e0eXkv+YowFhEQmPfNaHGuhRbDiGEknxuV16BRMGrrgIEbwULMV/CpxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094272;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=2V9UMeCOKUYZzBf+R24M51/GyexgGv94hP3c4NyNyXE=;
	b=iGlzy5MR7NxMTsbvFfLs0a12oqki50TLa33SbBoubgtJYY7aN0QAdi++EOnP0OKb+N4X
	 RNpSd3HQWBnUzkrb4h+LVu6Ej3RlLAUrDp4ngnSvwrkypBEHX8s49E8KVDnon7NBrqHPo
	 S0DOfRj73aT3UyLGAQakhz8J6Wj0xUbiR5lkCPQlZCGa22E5caECg2JzESidw6hmIrrOw
	 xw4BOqvw/7JYeGQSzfMhMHmyPblCpf2Rf6W6fHy2N9yfgAsO9gN0TqgomyMpkCDhEr1eY
	 ZQ4zjuVLUC46WHw+dX6PE8LF7jf7ulzhlLlAXiA5pA4lAEiYdI/Aooxs16NIrkA/Wjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=QkHpq+fZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.58
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011058.outbound.protection.outlook.com [52.101.70.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8582606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 16:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8582606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=QkHpq+fZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B4ZrVlO28Q+jm47caRrg151VE9wrNr2dUU2hKIsv3FLlX8IED9udmoMHuskaNlBwsSsurOR0pXQTwENOF0YrNARqwjN78pCf5C8UyoJvHrtURsTR5ujjqmDWUMPlYHnDe9UDa07JeaV7uvhPAf+dx+x+tyetfq9XzgZRoR4bnN6clZFp1X9xYLh//pOe73F1fKqdJUaVxZkf5x/2YOHSau5xKYguLF2B8FdY21nhWN9xOvLPHE5SsSjliNiUY1UM7eG2/naPFSGtvybaPQ8UT2hxQq8AXOZtbyogS7LCwUH9YE6KseBSyRwUXBBk9ilA6q8h1B72ORPZLPy+LNGeiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2V9UMeCOKUYZzBf+R24M51/GyexgGv94hP3c4NyNyXE=;
 b=NSWCpEdpIevR7ikuhsDgHjwDOCKMxMmfcbO1t+eraip13ZIOdRZFSRPYXEQf5oGzeQzC95/HJWjw6isoKswEAQHCZWljEakO5+FYbSSCQDftPj/4wLNtaucg5U7pjxZE07H7Wskymgsl1IXAoGv5dLn7Ko8/QQL3/UmJ8X+ODkpVrho88lCwB7SA+J2E66NWlVIU8o3Dpo9ztAUbeK+SkmqIyQtPSikK8nPjGTnMVUcnNabmWzccpvgw18a1UiQtb2R/vHe2O308Zim5ovdbei0H5+A8ZF8Xz7HrwaSjP9+r5gMDi1Mmtec2BcCMhObpTEY9p4Oi4Cg7zC0j0/6vhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2V9UMeCOKUYZzBf+R24M51/GyexgGv94hP3c4NyNyXE=;
 b=QkHpq+fZJV2elGF1V3Y//4INdtxZjO8+8AKi985vJ5UjB6i8Y1l3zX/BpVuobq2BAuaMz0+sbcONiJe7dg9kUCbFEb2aLZZXZVzPP/5XgVGUhwW2SCgCABUnDeDpNJ0HInAvXxE3gfKHyWQj/1x8hp50raBdrYDLBrJuZaEOxPb1gVOUP+L5pWjamGBzRRgL279z2z1j7xMoXBHvhyhlZgA6havIjrSJLuJDP32++cL/DUWS+8CYnlJkwpJmmn+IvaCaZzmK3qbKmRdsqTUfV2KTo0bJVTImKY7h86BiU3Sz4rIuBaFRVr530L/WpIAf9NKHqgygztKfGwXaBhuUjg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DBAPR04MB7272.eurprd04.prod.outlook.com (2603:10a6:10:1ad::21)
 by PAWPR04MB11570.eurprd04.prod.outlook.com with HTTP via P2P; Sat, 12 Dec
 2026 16:51:07 +0000
Received: from DBAPR04MB7272.eurprd04.prod.outlook.com
 ([fe80::512d:486e:56df:d3c]) by DBAPR04MB7272.eurprd04.prod.outlook.com
 ([fe80::512d:486e:56df:d3c%4]) with mapi id 15.21.0709.005; Sat, 12 Dec 2026
 16:51:07 +0000
From: jeff.chen_1@oss.nxp.com
To: Viktor Korsnes <viktor.korsnes@remarkable.no>
Cc: Jeff Chen <jeff.chen_1@nxp.com>,
	jeff.chen_1@oss.nxp.com,
	Johannes Berg <johannes@sipsolutions.net>,
	Francesco Dolcini <francesco@dolcini.it>,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH wireless-next] wifi: nxpwifi: add manufacturing mode support
Date: Sun, 13 Dec 2026 00:50:42 +0800
Message-Id: <20261212165042.151673-1-jeff.chen_1@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <CANveJi0F1+oWWknN6x7aWPcqs4EossouLZhZJ7GNm6+ybbLpKw@mail.gmail.com>
References: <20261130084613.30895-1-viktor.korsnes@remarkable.no> <20261202015532.3588757-1-jeff.chen_1@oss.nxp.com> <CANveJi0F1+oWWknN6x7aWPcqs4EossouLZhZJ7GNm6+ybbLpKw@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TPYP295CA0054.TWNP295.PROD.OUTLOOK.COM (2603:1096:7d0:8::6)
 To DBAPR04MB7272.eurprd04.prod.outlook.com (2603:10a6:10:1ad::21)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DBAPR04MB7272:EE_|PAWPR04MB11570:EE_
X-MS-PublicTrafficType: Email
client-request-id: d902e5c7-527f-4465-a683-bc9f674929a4
request-id: 36916cc9-7f05-44b2-d92f-08df58701dd3
X-MS-Office365-Filtering-Correlation-Id: 36916cc9-7f05-44b2-d92f-08df58701dd3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|19092799006|366016|23010399003|18092099006|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	GHp4IcBEp1kLLJfvc4BLckwsllBarPDjXxYmZaQ48EeP5BlFkOSGD42VB2U+BTMdkW44DlLdesmJBT6PUkT1a/O3AXCjkMhYYwTcLD0JlDho8KQRAu9uzaN0/D+59WTAzJkhx76GiY+1ATKqnVoRqIV3uUsYNfwqNzJiUUOkXQWZupfK3r2iCoGXt5Bzi7DG4dMJ1IjJ+hAjAxOaEhuEOlZR7q94C9mMFPPS+Xb0JrKnuozzmrqCaEOMaRryf+uXZgEFr3c19UEuc3jmeDVVqWD+hcsfhQeLGWQrDqOOZkpz6NpVquKJPtoLUkWwmh2bvIr4+sXkaE6dKy7Ggat3hGZsorm7tx7cwW/hukMVCZZWo8H8YX9YWmkXooMEdAVKHvYZPBaHIbyk7nB5AUEwNiv+1jktnlhsnHZ48yfkM6CTXkbjHJyzhz6tIno6ePD5iexqWazt69Wx5WXu5jhr9vit3pf4NY7qIY3eox1nA/OcE7bRaZ4TMLQLP0mS5Pwb3Eb2vvW/g0cALeNyXPonXL1cKlWkxSde6vgemJ1D5tcI03zwHY7U0c/XRjCEXGyTtPdd41P2xjNXME4zftRfyV1u+iQrcTe8jDCujHKDVMTphKVPGcNFlXihp267A0Mhhxh3cLAoSIsFgsJjiq29mWtDFLMoQ4oNRvZVKD3pmag=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(19092799006)(366016)(23010399003)(18092099006)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UmZtdnNNRmNweTJhMzN1TmhYUmhOa2dhUHlQWDI2TVdnZ0l2aHNuZDJEM3FK?=
 =?utf-8?B?M0xhRnpFN2JUY3kvQUUrYnhFY0hVcGxBRjJ0bEV2RmlrbGdSSzd2UXVhMm96?=
 =?utf-8?B?dHljK1Q0ZUVRTkZrdXJpdUtKdFZuUGZmSXZQWWNGZlkxUEQvd2Z6akgrdlNC?=
 =?utf-8?B?THVqbS9OOVUxM3FGL2ViaURObjBLRk0zaHlRL3plTUxiR0t1dlYvS1Z1Sk5K?=
 =?utf-8?B?SkpmZWtCZ2NyYzJDZW0rSGQraTVMRjdoNGNIblBnRFNtanNHMDlLVkNwb3JK?=
 =?utf-8?B?cXdFbTRjdE1GZGYralI4ZjhucWlyMmhyUGxQVy94d2JWNERhdEdiUklzeHhw?=
 =?utf-8?B?TE1hVTAyL2swOHlMS3NyazltNE9RUjBvaUdhd1hPTzZKa1RXWWdJdmtNVmda?=
 =?utf-8?B?ZEZRZHhWVm9ydHpFZ0pKVWlIWHJjOHM1MTdnVHdSREpWQWduZk5hdFI5Z0JM?=
 =?utf-8?B?cVN0NHVEWUdsTlViRVJ6WTdMOVM5ZU9zaDFLc2ZnUFVSQ3RhS0piMVJMWE82?=
 =?utf-8?B?ZkhjZkplWmxHbDN5MG9DdkI5WVlVdEVHV2ZJaGVQbzI4YmxacVFWRGRDaS9R?=
 =?utf-8?B?NkxoSEcrVHZ4eE9SYmdQRnlENHdyTmZJM3V3aEowcWFhSHZVVS9TRVM5Z0o4?=
 =?utf-8?B?WDFScklUblVuaDNUQ1k5dENuVnpSUFZUbnBkU2dNTjZ5TEh2aDJ6M3pYZGI3?=
 =?utf-8?B?WC9OTnAvdjdzdFUwK1hXa1NCS01uOHBFZ01yM29RbWpWbkJVMVdIZzl4WTEv?=
 =?utf-8?B?T3JBSm1KNEREVW00MVdhaFlsRzRwK0QzOEpaNkxZRUhTdWdjUDJFK0RmUmZa?=
 =?utf-8?B?cnVjM1dLYjNOanNvMEZNY040TTdBN3A2MG44UTBMYVp5ZFVMQzJ4NTV1Nmpy?=
 =?utf-8?B?WWdCd2VYVzlDQXVNTzhralJibXBPT0ZxMm4rTG5Sd2lMY2IzVnB1eFd1WDlM?=
 =?utf-8?B?dllWTzNZdUxnZ0F6eWtJSFB6NmtnWG9LcWF6RHZGVkJKejBKdjVUYnlYQ0h3?=
 =?utf-8?B?cW96WVhNVUYzSEUvVFdabXExNWY0UUZmN1AzQzQzSm1NZ3hBZTNYMy9DRk5x?=
 =?utf-8?B?cCtqUVJueHZqNDJYb0hhTm5laHJqaHArQ0RmS05oSytOU3N3VXllbzd0VzRy?=
 =?utf-8?B?QldrRWtBTC9jZW1kNGdtS0hWVGpHZ3FuZGw4eUFhdjlIQ3ZNajA1YytHRVpv?=
 =?utf-8?B?dTNUUTJnME5wQTVLNTRnUGlUMFNuNXk5eFlVV0xVcWY0RW5mMFlMZkdIbHBN?=
 =?utf-8?B?K2hxTGE5bEI0WE0yb2kwclB3bzZqQi9kMWFCWVFZQ0g0TERNZkZlMWthRGFi?=
 =?utf-8?B?dFNseWl2Si9ZVzBEUkJSaVYxT3lteHZqUDZUOW1Hd21Jd3U0VnlhVUEzT2kx?=
 =?utf-8?B?YnpoZUtBY0QyaWp5TVIxT0ExVWxTOEpJUDdWeDlWdXdXT3l5UTE4UWlHTEdC?=
 =?utf-8?B?NTJMUGFHTSs5cWpFMnhZcEtnR0RFc3A0d0FJRE5FMGg5V1U5MFliS3g0a2tB?=
 =?utf-8?B?ZEpieW1kcngydDhLdlRjMWlrWmhiS2dXZDZqWThHd3FsZ3lRVWxxS2F2aHFa?=
 =?utf-8?B?WUxFYytTYVpKWHFRVGVLSVQrNldNVGE1UTh2Vkp5WXQvYzRjYjZVQVFRU0xy?=
 =?utf-8?B?aGt2NEFmSFE4VGJwSFd1bUN0VHg1Z0NiRXZLTkVwS0RhNTVzb2NvalpRNGpL?=
 =?utf-8?B?LzBzSUF0R0p2V3RPMHU3UGtKdTZLbW5ORklaVnpVZGs3N1FZeU16aHBJWDZJ?=
 =?utf-8?B?NzUwbVBlSnV2TWxTNTYwdS9laTJRQ0xINzVFbFBjK21BS1FlZzlyTlFIMXNQ?=
 =?utf-8?B?RFBPYjRPSEJQQUdGTHBxWkQ2enZDRVZHeEYxcTMrZ0R5WHpGcHBNUTBzdjgy?=
 =?utf-8?B?WDZmU2w5dndyMGNLYTY3NnVsQk9GR2xaYU9ZT0xkOGl5WU5XSEJVcUdNa3Bm?=
 =?utf-8?B?d0NSUUtocDJxMG5acUNjOVFyZDlDd2tHYUNoQ25QUDdFdVRyZTZHb04yMzMz?=
 =?utf-8?B?MUN6akRKakw1SU5YQ3NxdU5GcGVSb3Rjd3JxMVFGQzN3b1BCdXFzUStJbWN4?=
 =?utf-8?B?QlNJQkVkWG9saUhDK2orWGs2aDROT2FhTmllVm43MVFXNDhuWDlBYUxyVXI3?=
 =?utf-8?B?bHBWeGxKNEEyeEVuN0hoMHVHL3hPTHhZSXArdW14REljWHNxcmxkT0NzekRM?=
 =?utf-8?B?K0Y5UW9DMnBHd1lWb1JReFJoYjQyWWlWbG5jdVQvOTh6MGNiN3dLalc3cXlD?=
 =?utf-8?B?a2xUTlFFRlJILzFlTjV6UEwxZ0NaQ3pzUllUSHg5QVBPNDB5MzcyRGJueXR6?=
 =?utf-8?B?cXJmUUxCcmd1N2twUEhQaXhNTDg3OHN0cGNVL0VuTTBaQjJFVGVtdDVYa1hm?=
 =?utf-8?Q?J0U59MPEH0KHNmd8kHZDvqU0/6PXL41m9rdgo?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 36916cc9-7f05-44b2-d92f-08df58701dd3
X-MS-Exchange-CrossTenant-AuthSource: DBAPR04MB7272.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 16:51:07.3598
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lzPXM+H/+/6rbppz1396iKW/3azM3bQ2pflUBFtkcW3uVS2AsmSKV/jf8Q6UPfcy7aPnd5XveRy6/W40YBe6obFwMpWjkNkr73bQaG0MkyIPi8xEjikI9QyrHCcj24O3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR04MB11570

From: Jeff Chen <jeff.chen_1@nxp.com>

On Wed, Dec 02, 2026 at 08:24:25AM +0100, Viktor Korsnes wrote:
> On Wed, Dec 2, 2026 at 2:56 AM <jeff.chen_1@oss.nxp.com> wrote:
> > NXP's downstream driver (mxmdriver) already supports manufacturing
> > mode with labtool. Why does nxpwifi also need it?
> 
> Maintaining the out-of-tree driver is a lot of effort. Also, nxpwifi
> already supports NL80211_CMD_TESTMODE, which cannot be used without
> skipping normal init and loading the MFG firmware.
> 
> > Also, the patch adds a new module_param, which wifibot flags as
> > deprecated_api.
> 
> I implemented it similar to mwifiex and ath11k/ath12k. It's probably
> possible to solve it with a reload without using a module parameter,
> but using a familiar interface seems like the best solution. Let me
> know if you want me to rework that part.
> 
> Thanks,
> Viktor
> 
Hi Viktor,

Thanks for the patch.

nxpwifi doesn't use module parameters, and we don't want to introduce
any. Could you use testmode commands (MFG_START/MFG_STOP) to switch
the firmware mode at runtime, similar to ath10k's
ATH10K_TM_CMD_UTF_START?

These commands could set the mode and call if_ops.card_reset(),
allowing nxpwifi_reinit_sw() to load the appropriate firmware. The
rest of your patch can stay, and your shim only needs to send
MFG_START before labtool starts.

I've tested this on IW612 SDIO with your labtool shim, and it works.
The SDIO card reset currently deadlocks, though. I'll send a fix, so
please base v2 on it.

Thanks,
Jeff

