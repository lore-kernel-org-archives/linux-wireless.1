Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797908062;
	b=Dw7TednyDkiTnRMXWi3ZCy4/Bu/m4tqr3DHgBgFc168ASrgsxl/omM5Wp3IQfFJcI2M1
	 1TztaeUlhmCUPp6UE2t5v1Eo1nuJ38fNGtQEJYLNkqY9lGhlMBJRxz6ez6lwSv7ihZUKK
	 XhjYvx4RR/47GeGbrjbS40G0a5PzdQLI3TjP3ViDpGHkRQznSc51g5aLEGG69epKerSig
	 m3w98Tl4GvTme/py/WzqnohHOt18RyPvPrg6ScB3ZSLtqClSezrP80GDWXg9RnqmEcwJa
	 jWQje46MuCZERNi6oUs1Ux7h1O4S/xNFJEcz+sPuFxL02+yn8QcQuFXO8HTW1SgI1wQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908062;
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
	bh=UfebzvwGE6PCmdmy4ZtjW2WCl0y9loKsAafawmVzBdE=;
	b=jN1MjQSScZ4ArZgabe02tH6yrCHJ61iONdzK8zdFe2SIet4C/4fyeesHdRZL/nIRP11j
	 P5nvWapAzzeNVMFFfAvYsfICabeAdsfYAjwTkWPv0vHAHyH1l9zc8HptMvSihHmmjfQt0
	 ur13dtuZmGp3cyWQHdNwFF6JULaAIHL8g310y0FbecjIkvkHHisagzcOSUGezwBJDU5Sn
	 G3WU2w82GvebV9PZ37QkmuJ0/Q2mvWmf++SlADURBmbqRfW2nHREOIRl/PB+Qnzx+twLU
	 xfWyuTSj8rESQv06kf46ZXO+hzO+6djetA9ON48Z1vSxEW6aIiRYXFIVC4YY3IX6qmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Ua98Toeg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.17
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011017.outbound.protection.outlook.com [40.107.130.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4804606A31A
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 02:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4804606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Ua98Toeg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uKPYLnEwu6pVjVfqbOy3ehE/4e8egKGerRT5mxb9iGaNyj2hhH4cisHMSiSml4gGndmXW/1FAjg2So99/cERA0GFx+BwJ8EaF4v7KGmCnxpsYc7gGbWYAuePPZMzo7DO5OoHOp2Km2a0YBbMWO3grqHdDTVE7NJiJvoNgFxnjKAkv18A126tdH8W4eB7JFpfDQb9084iiZul81jt5MUuZ6oEuvvm81ajbsswRi0m9BKTsjMoFDYhXgQhPtA/7xEZTk2zbDXouI72OeYO6MUhDaDhECZjAhXC0bBHLn9S5jvav204TQMGQ0A0fVz1f9UOIrYQCWx8hy2eDjPYX5zeJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UfebzvwGE6PCmdmy4ZtjW2WCl0y9loKsAafawmVzBdE=;
 b=H0CZ0JGg6oAy4LWHf6h+F2uKJnNXM+PxhzCDm4Rqm6IRThN8YtZyN0dR8fBCsdiZ5T5gSL3o9vmrg3iIZNJ+4NLexlm68KEl+YX5bWGlW/P2yA5rh7uRtvuHq50EU/Gdc+qJFJa9x3pBC6BWOjtNSPYjXPEt3WfFjFSbRvmdR6Q2bWgiGEjvTzdjjNb5mAhLEgp5SGj0qhYOotgGkWDuudVYPEqdq1t+rmlYqFeLYEWN29Q01BeQP8hYHIaUedEsTNVsE60t/iGA19XeRDaqQNMaHwIzKQ+tnqsixRez6xafo4DsNwmwW5no8zZCcxpw3v6yRFPK/4d9BELzFbAT0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UfebzvwGE6PCmdmy4ZtjW2WCl0y9loKsAafawmVzBdE=;
 b=Ua98ToegHFXLgbCC5OjuxO6Cc2RG0gudqUSja3Z8J/Ma9Mh69BwE6/Oxz8TzKbWBcDK+mCycX8LUVqwQNYwy6mvtp6aFE0w6iY4M5E5f9WJuu+BD8zbC3bumJ7KIRVtEu4sbZxdNYaSd32f0FL3XDEb4Q4JFankXfsFVDEODTFoZ5OABhyT53l4696CHIIyo0rtQKJoItkLyYcb0CeaCDl4I61AOrQsVc1JFOOezEgfYTulHFUjPSYgD1is7v1yFYeKQLiVmoo88MDALpBd5XjYhSL7gC2I64Y12Gb9gRBDqa2P+sv12XKhnAdnZ2ojWWMGDqgX8CUnromAHL4+nfg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com (2603:10a6:800:1af::22)
 by PA1PR04MB11060.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 02:54:18 +0000
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859]) by VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 02:54:16 +0000
From: jeff.chen_1@oss.nxp.com
To: Viktor Korsnes <viktor.korsnes@remarkable.no>
Cc: Jeff Chen <jeff.chen_1@oss.nxp.com>,
	Jeff Chen <jeff.chen_1@nxp.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Francesco Dolcini <francesco@dolcini.it>,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH wireless-next] wifi: nxpwifi: add manufacturing mode support
Date: Tue, 22 Dec 2026 10:53:54 +0800
Message-Id: <20261222025354.69371-1-jeff.chen_1@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <CANveJi12f+XCdyCJFz16a9xC7c5VK1Vz8owwcFjQwB4S04A=Ww@mail.gmail.com>
References: <20261130084613.30895-1-viktor.korsnes@remarkable.no> <20261202015532.3588757-1-jeff.chen_1@oss.nxp.com> <CANveJi0F1+oWWknN6x7aWPcqs4EossouLZhZJ7GNm6+ybbLpKw@mail.gmail.com> <20261212165042.151673-1-jeff.chen_1@oss.nxp.com> <CANveJi12f+XCdyCJFz16a9xC7c5VK1Vz8owwcFjQwB4S04A=Ww@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TPYP295CA0015.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:9::10) To VE1PR04MB7280.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7280:EE_|PA1PR04MB11060:EE_
X-MS-PublicTrafficType: Email
client-request-id: 73c20b03-63b6-41af-a6ee-e495b1053ffb
request-id: d5f1ee3b-c2ff-4415-a766-08df5fd6de0c
X-MS-Office365-Filtering-Correlation-Id: d5f1ee3b-c2ff-4415-a766-08df5fd6de0c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|1800799024|376014|23010399003|6133799003|18002099003|22082099003|10067099003|261009223027099003|261102123227099003|261021121427099003|261022075727099003|261026121527099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	N9QXLmw/NTMNwKatNEkzhdaldUROdkn1rq703dJJOIKqdSJiiQd0acGoGn/c6QFbp5AM4nQC6Qw1gFjhkuQbNbqQLtgEvzkrqhVMpOmXzSldCqdmwzgX/3YoD4cL1aR21Mv0rUEekDq9r4zokZAlJCegKO0Mv8NxMFlDbQmh35u0rpKnPhgvdR7IGFf7Vh3OjdSb2gMCdxdIkqmch8Ynm/KY7/Lpf8WYsQD8D5JgZtKwPFyn4SqaK9m0UxGyhEfPAYrkMwtjsTem0BC9qzxhP6CajYTiV/SOvz1oCvTvOzYDs+4ODV8Ns/1+zD7iVkNrl7F0LoJZGqW72p+grkJK6hn0bC/F9bHUF+KqZi94s2L41XDY0wtiKliTxXiDTGSW46FC8TfUid1RZ6VjboDuLkrMwVBOTIWdeIHMOhgr42WHacquX9b1rFv9xjgv0vcuQ9H2yMPJxfw5GdlpTcaiwJqemQm5UPSmiBE0oRYKu1BPAO/11x0+WXkwqspWDYrn5srAMJ0gtPwupMWMXZLXjc2cS9p3zGPRY2QZ7XE8p1b5GI2ZUjUrkKuNAE9lGqOlVWcR3hSztOKPBf8zt+76VuLHu0FQ9TDJ+cOGHVy+vqk0tAC/4EzEPz0R733zpysz
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(1800799024)(376014)(23010399003)(6133799003)(18002099003)(22082099003)(10067099003)(261009223027099003)(261102123227099003)(261021121427099003)(261022075727099003)(261026121527099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?l6ihooJBp20ES6T9wJajE83WGwBsQdCvC+9LkXkafgVVlhJjDuGr3xluo92a?=
 =?us-ascii?Q?m/tOlutRGA5jfXNygEWNtu2W6MH8wrPKvLSz5knZB+IxOPUzYsM3yz6nutzX?=
 =?us-ascii?Q?2rZlolg2tcS++VKDkEbv2UTG6ozaNitde5eUhMilXihh/G+emAZJTtvouPiL?=
 =?us-ascii?Q?J0KLjEj6TUZ8LNEOvcpLXsMuTdH6uIp7EW2QdRJe5H1+H6pM1mfEdxNKjDoL?=
 =?us-ascii?Q?Qel23EZozySJ0I/N5T1e9mrkNomdojdPjzFBB256eNjkEj9txflOqHLKSPUT?=
 =?us-ascii?Q?fgI2AUBTo141ThqUh8XxFlWAaZUvHnOzcGAkpPutft+uxU8cENi0OvEOqEe4?=
 =?us-ascii?Q?+XG4sOA6R02Z77cfNij4FN9K4aZGVj0n4hnLFfLSejJGNfAkKK6feGbVIKvn?=
 =?us-ascii?Q?WOz6hZGBHjmS0hu+TYvbRRNUww7cvoQZLnfpXMkxqa3AAPn4K0VFdHApmtvU?=
 =?us-ascii?Q?tyOgP83hyLu+LWbIgIfyPcRpbqKhPYqP0R+U6M+hamwMrI2RqVRc0gKBorLQ?=
 =?us-ascii?Q?2JRRPy6OuPq2wnMpeWDHhZqskaJCX9CqPuPWjXU/rb5nR5fuKAsIXZnb5Vki?=
 =?us-ascii?Q?n0brYvp3sY49Lnl1xfUbieq6UwKJpEraub+Q0NGIm3zdyf1XmeEITUxm97hp?=
 =?us-ascii?Q?mF8r6dVwY+lpvnD+E3MccU4P5O1KzDfQzJoTGoJqafI6h/12q58q/1cZFNPq?=
 =?us-ascii?Q?8eruXUNbYj5OLV8k1YfAZX1l1xrFYhYD6AtevwmopO0jQXD83Lio86a7O+WK?=
 =?us-ascii?Q?qeOaiv09JisrdwS9ZVIdHRoTw6KCYb1Sc0m2fyl561Q5jV+wT571B/PBPZGW?=
 =?us-ascii?Q?mYtxAGB+6XizpRgfXziAck9NiH9nI0Uug5jzHAEM+scGNIotTZ8GLyZcmRMH?=
 =?us-ascii?Q?NfOGuXzZD3TbB3wldc9gCRcpeuWG01+vqIpiODCMluViUgX+OYICryfF32gW?=
 =?us-ascii?Q?XdlHenweNh8IHqI8beP7EvVtJrR4gRkhEGLqpxbvruk5ve7n271ja3/s5zPu?=
 =?us-ascii?Q?ooxNc7mur+WU3M4fVn7EBhDBC4J4ko+I7/3ipun5DEwxXgkpmuFwxsCjNygb?=
 =?us-ascii?Q?YtflIFnnNUr1ASKtP9+SiMNhqbn1uiTmxobL/fojCmTHTrTYZSPi9HDNpBr1?=
 =?us-ascii?Q?BSYwRw5Rj7PkZ6kJ4maojtb754pcHWl0T7WpQ97IkKDw3rZ0vOECBCW9GIAw?=
 =?us-ascii?Q?iR/+asHMmLSmaWKFZ1IKq2dC9kw/8fj5mEo4VmMnUaN3OoK/CIwaiI9yC6ul?=
 =?us-ascii?Q?s315v8TwxmJgZzLmPmMTyLS9IvH0wTWzJ+mdcHUiwZDAxmP0GQhuokZm2KGN?=
 =?us-ascii?Q?b9BRwEFmFIGh586nBLhPXoo7wGXLWGSZ+dyDwrqUj+fzuj/5CinKvu/LgtKx?=
 =?us-ascii?Q?0rFipvMB6HKWze7rdt1xk/N0hfzPWCwBOBWYCzCv5eYo8sD+2kJad1yPTszj?=
 =?us-ascii?Q?vinKn1rHHQwqIZPO/rXxmZGtOmD2TWD7Uf95XsBC7UMs60wKBvDRdCuiYaCW?=
 =?us-ascii?Q?xCj/2JUJ6Rl87mE4jnKcDePll6Mwyu0If5Kgjo9ILqsuW5ytmgSG7XSED0yR?=
 =?us-ascii?Q?L6xuWF6uYm5/aeFj246oO6NnuX72Qe1a8z3hn3vPqQVAk38vdF6ZB4TRdHan?=
 =?us-ascii?Q?4Jq35CdQl+tW+tHcAcXJFAwWikI9LFYY2fQxzUz6Cj04dy8bzhsRDXqtKili?=
 =?us-ascii?Q?VmmtZxtywlGuJl2MEqaR1dCLruA5wX1bqMsjqMNyThUwN57BWfBxrteVHDdJ?=
 =?us-ascii?Q?KZPRYAhbdSwcQjcTZ5BhXfhMtoXiVZbeCJyUnXu38hJsoqNXC2jr?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d5f1ee3b-c2ff-4415-a766-08df5fd6de0c
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7280.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 02:54:16.5960
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fT2/TiEch0qMn9TrZOrRsVK4bLdr2LLW2vZEpxFLSbPTwWUSPiC6FkRNw2BreUg30ruzEa2/XyezoT8wLVluIyOpzUPPlVj1w2j/iZ3zbOZjxw2mPjDjgE7vgWCdGuci
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB11060

From: Jeff Chen <jeff.chen_1@oss.nxp.com>

On Mon, Dec 14, 2026 at 01:47:29 PM +0100, Viktor Korsnes wrote:
> Hi Jeff,
> 
> Thanks for testing!
> 
> I prototyped the runtime MFG_START/MFG_STOP testmode interface using
> if_ops.card_reset() on our downstream tree (which schedules the reset
> work on the system workqueue) and tested the full normal <-> MFG
> round-trip with labtool on IW611 SDIO. Both switching into MFG firmware
> and restoring normal firmware on exit seem to work cleanly.
> 
> I'll rebase and send v2 once your fix lands.
> 
> Happy to test it as well, if that would be helpful.
> 
> Thanks,
> Viktor

Hi Viktor,

The SDIO reset fixes are now on the list:
https://patchwork.kernel.org/project/linux-wireless/cover/20261221114811.42407-1-jeff.chen_1@oss.nxp.com/
Please base your v2 on these patches. Testing on IW611 would also be appreciated.
You can trigger an SDIO reset via debugfs:
  echo 1 > /sys/kernel/debug/nxpwifi/mlan0/reset
The firmware should reload and the interfaces should recover.
I tested three consecutive resets and an rmmod during reset.

Thanks, Jeff

