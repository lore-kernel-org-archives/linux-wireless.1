Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798106265;
	b=c2MmwKL9820+nymR2rRrntNITfFACYLQ6M0jU9NM7T6PoiCMipVolqQu5g+hamSYr4oB
	 28PXK1MjECH0bWOLkPVlTE0Envjz3aEqBxzn/MRlqmqg8rTlu68mbX/frr4kNwTWdt2QX
	 JeGoH7PxZjXUSmwXvyVi51qC3f5dfyzsmEm/t6xL87hjKCNAHoimHDg6COkCy5f68tiy6
	 yHELOTE4GqV6GOaz/5ODuVvLayaW6rQHM3M8qUWeONPPSH7ZLqSmDTs3m/NzCfQUcU3GV
	 svgs9XSN81ll1luk+BvYnVvS3f/Mt83kyW73zzKJMmjnlZRMfR1gCWL6d8BlJ+0XAJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106265;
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
	bh=KZULLr1skahjPfXMxavyWzqMZjCOjfQo/HtgoC4NLkw=;
	b=WwP89QXFgD36nJafwEsJABOQWM9XWb0PvGjPRp1QQXpAclHdGRF6muFWeYcaXRhNedc2
	 acWqoqICtLjJ2We4o28XBlPEyOLVZxxvoYWjyTdLjFN+hHzDDbToR60konN7pbYLpWXB9
	 7WXFqh5w3zcwc9LR5eKsMOdakHH5hNwiEW/FPZhjDC6wTTaKTb9fjVh3zwy1o+dfUHGPl
	 IpVwKvwsngJp/2eUV9ygdKsU0x9OO1GFXFRD1AWjYYZ7ZAtmAVrg/ACPFpwNRcJwJ/NWc
	 o0YQoXI8AGyS2WM+DmEqNEkfQu+SYocAuxnVWHUgi6UR7DWGXFPXHAolqTddmJI4EjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=OgMVtEFE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.13
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011013.outbound.protection.outlook.com [40.107.130.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EDAF606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 09:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EDAF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=OgMVtEFE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R2bWQm7C37I2bgqUOsSMdxgVJ9uzqo8RbOVTex40HQ5ZbFHCZj5KAWqKL9Wbn96v08/fIss3lsCIDRJRd7SIANxmjFTVHSaLnE5vKE/+Cy3p+pMIo6Usgqa5BrRPV8EsaQvwrAI5mv3VDKAUcbwTkZcTgsvLrOvK2RVZoM9R28QbXiV+05fclryaLvFFx4dwO+CBpNa9t335QVcoz/3phXMjuxssm3fRZuh5Ogfwpxfovn/rUAHloa0k2i5rCnBm9ynS3ZtDqd25xdubVEfnGjtG3hk0nvj0HiiBFRcOtlFI/X5l1vaMhQqdC2ma0i691FARRmuUfdbn4Brssx/qOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KZULLr1skahjPfXMxavyWzqMZjCOjfQo/HtgoC4NLkw=;
 b=HqNk7T1Pc2IwovbTsa/rOC+HuP8sSGTAoOgZIxHK/DarKlqYsUmtAWOrdHhXG0OLhoIKsvlPRr+Ls8XC8RIqTixWVq6PZq93yw0zr6mPwURAL5YMfljZcx7S9pDOFW8ZDeSxBHpXXANugj3J6AYlDm0pVoKHyiMaRDuYGYNnuIHQ6R8cjV9Z09YPL1L2XrK+TnetxPMumsY17eLmVMFx4p7VbfKIjTMGrrbuRgY8LnW5s4NN6mQbDlwwKlAWRTjFggBJjdO8Sc85t0dfHuoduJfCtd90mY0zmB+DDEo75z2oa7NZgcXaLifYNbPK4EX9P2iBXUz23eso1K3jps2G0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KZULLr1skahjPfXMxavyWzqMZjCOjfQo/HtgoC4NLkw=;
 b=OgMVtEFE6E3yYWqa3EnbDLW4JZ/TuPRgRJR1kdw8wAO5dxJ0ZNsDFrtbI1ZbCJiztK7UWVbMg/nmZV7qqMO7C4s53hHpQLIr4mPgvrt8xb7jvAf3zzcMi4e5esU7OS3U+VsLTLRipWNJTuttY6pveXSsMinNelefLrY9n3QHbEPdZq+syn+nn6zUxQjmep3kzfF7DgBWPicbe/EnxEWH2ZPbvaUf3C3ElxQ8TViwN7x4pk1DTkBMoWQSXxCoJJYZvxH76YehPvpnYwvPBg0MGQvPG9sr/03UPy2OHzB7Pl4zCFxwJr45uqcFLLpUVAcKYwh6fW3is15sTjQvFliafw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com (2603:10a6:800:1af::22)
 by GV4PR04MB021051.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 24 Dec
 2026 09:57:40 +0000
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859]) by VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 09:57:40 +0000
From: jeff.chen_1@oss.nxp.com
To: Viktor Korsnes <viktor.korsnes@remarkable.no>
Cc: Jeff Chen <jeff.chen_1@oss.nxp.com>,
	Jeff Chen <jeff.chen_1@nxp.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Francesco Dolcini <francesco@dolcini.it>,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH wireless] wifi: nxpwifi: reset SDIO multi-port state on device reinit
Date: Thu, 24 Dec 2026 17:57:25 +0800
Message-Id: <20261224095725.232834-1-jeff.chen_1@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222153021.290374-1-viktor.korsnes@remarkable.no>
References: <20261222153021.290374-1-viktor.korsnes@remarkable.no>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TP0P295CA0036.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:4::15) To VE1PR04MB7280.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7280:EE_|GV4PR04MB021051:EE_
X-MS-PublicTrafficType: Email
client-request-id: 18ad21d8-69fe-4c78-a172-8cadae4bdaa1
request-id: c28155c5-110b-4009-3d2e-08df61a4589a
X-MS-Office365-Filtering-Correlation-Id: c28155c5-110b-4009-3d2e-08df61a4589a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|19092799006|1800799024|366016|23010399003|376014|56012099006|11063799006|18002099003|22082099003|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	3rOlm3GGfUaEuiDFOjChr5CKcculKKR0zpdjfW9pBS9uHk6VjCp4fE6XodNr5ldXJeh7gko9vWoLSCo0rFtFZokHF6IizfRQbA3/fODvROL/hr1Yvj1IQT8rBOPGGggEUr9gWsAjKJEZclAecnMThq6K5yzSHGtDubVAIO3vGig4R26Zo3fRS6dPNiJ1RSLzosY2ECEuAbZyIEOQt0AUv3H9at9h+xrI/7BgwH08NB5s5GudxQH5+nnXCFWLcSwHcE//I8kWyiQlvCCwLj6ppzUoRfceftFsG5VCELAZ1JPmQmA3XTrst1plI8W2oZ/YZGBnXRr58KBnThPWqUQAI5AAhfAocxjvCihUf0iz7OIq/1vyxagIrzSpqirnf7eM3Zqkd/iS6N9ncC58eiXp9xuJIbjU8bYwdTScFoHET4TLGprz/BfFt7HY6LzyrdcDiwpCCVTuG2n+gMMUydvRk5DHTDG7h/JUoWu1M/eL72q3sCLER2mEdEeR5X/n0wg+qkKltXHdFXESiZ258gEndzWcX8VbX+PFPtY3eWulNdK3L3RYziVSSSsyhu1CfWi882DcBmz2nV2AptOtBqxhp1n6z327ATc0LlDVMAruHMx+V6GItKyOlbNw1sCv/35mIoTQHsuWzrQ42p5LgwuPG3xuFjIJn32R2uFcQPrgVso=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(19092799006)(1800799024)(366016)(23010399003)(376014)(56012099006)(11063799006)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mltYPo8CwWgEyJDDI9GjIJbciSxzduhExKw3M+RCgskBq/E3LwKkXZGxqfuj?=
 =?us-ascii?Q?Z3Xwythug89b5euW978PZLbOGbDmkAW/vDvC9KfnnY6XCedU7RD4AALiETwC?=
 =?us-ascii?Q?+3Ui/FWdGngu++1oNWmmn4spsitgM0cLuo7RfN8r0dyCY1JyR3ja0NflEPGj?=
 =?us-ascii?Q?siRfumV0OH+khmBE1xJPA3FWzLvXJQ+fe/BoGoyD9HL9L76wBFTwbYAeXYAZ?=
 =?us-ascii?Q?yzssFMoLREDCFxNFE6icL2g5gWmMkU1nhxGrVF+jgeLoEFFcJhfbGuERwyhZ?=
 =?us-ascii?Q?scCB3OENjHwinFg5HOd89z0GeTv9y4WVK+ZNkxvvPsT66hGjMAwgFELnWWu2?=
 =?us-ascii?Q?It4Q5VaxWihgXfulOD3dRkcClyZeSnWpLEfoyIoeZEn8uuajgoTbhirnIWgr?=
 =?us-ascii?Q?26ErcFc+bVurH9gBtcCatSHq+MvUUQH3kpGvG1JXKK1sa6mfjSbeU5/bzfFE?=
 =?us-ascii?Q?Pz2VtdsGpH4gO/TNGrSDbZNylx1+lKaWfPf8jKyGenWtvO+mWm1kI/E5Nmvi?=
 =?us-ascii?Q?2AWNd2yf8Q2/I1iZuwtAitVmHPQDL0frqT11+k6BRSG8IAqRFRxVcxDbZVL7?=
 =?us-ascii?Q?q3gIwBLgFKdZyJI+TEgMKsh74Fd0d7pDO4QCnqg/9oyht6LM4owEXNLhJAZE?=
 =?us-ascii?Q?H9Ads17SstcOAGh1yVLEzAVAGdLb7jQyiKmQyV8l+AkgyQc3e6H1T5j+0qcJ?=
 =?us-ascii?Q?DkPB8NGpaajfTHtbsiHMlzccdbrroqOOegd4u6Zr81EuMYRbSimrx5/xT895?=
 =?us-ascii?Q?KvwNDH161V1X0Dxxnc/d0lOKr/3JK9jfXy0Ewiuf1IpyuBb0x48uKDuR89wL?=
 =?us-ascii?Q?6UVJgp34xz7VxAG8BPx7Xsdm+kIfeSWZwZH4BNc5Oz1oKtflAOZMAQJ9Htii?=
 =?us-ascii?Q?5gHUqeKOwtAHPyDo+MEhliImEIgMDAFit05zwIVlbFLsetB+fsK93WQ/YGYm?=
 =?us-ascii?Q?Vgzz4qr5GUrkyRgiBTQnDivA8NUFIjBjY0Jk1yMVxHS1YZVUZIxPr99+etUm?=
 =?us-ascii?Q?uIoKSb6W6cWlgLGPAZZbFxGHTkUou0DL1t0EIn587XQ/DHmfQF7YaS+l4FYH?=
 =?us-ascii?Q?Q7uoI+IT6DKEHKyFPuuXt0qDGNbvbN0YAHebtSSvc/C+Uo7pFCZSN6l4y03v?=
 =?us-ascii?Q?isTfGMVD/2CBs9MuP4rjZg8u4siCE4FfaC/FxMGBXwnvYM0qjqnHf+KdmeAQ?=
 =?us-ascii?Q?wabigW9hwObCB+gIGs35Y3DbV0cM9Lc8GUyCol9zBUDti47P9bqu4PdgPRA2?=
 =?us-ascii?Q?0MKjn121qB1QuTVAqGH1tl4jukVkKsbTuO9rzaOMoCIk7oVe328xC1EnACB2?=
 =?us-ascii?Q?f5Eat4bz1IW4P9FHDEbrNmhAMSv5Is3l6KL0o3WLkeGYvZERuMzMOfew67Ks?=
 =?us-ascii?Q?W7RUa3uZuaqPenv4E1xFEnuKIBMSXBJe8qPW+SJc4OV38WF/uU5tOm+8qaWm?=
 =?us-ascii?Q?WLK8H+knRqSEt0tKL/maM94OnQWP9QaXRqoKqIY//+D4YyUF6osx7kLbqZ29?=
 =?us-ascii?Q?MExKg+8Aiv2kx9HSXlz6V3k+aLIHVxfpa2zN9dsla/aObtMz6AmqUHjLdp3Z?=
 =?us-ascii?Q?zw8GJSzKoBK4PiD9cn1Hx/58zdlH3Nobdv4U6x7rfGRSzQ9YaVn4fy2tmVU+?=
 =?us-ascii?Q?EyuwVq5O5l5eykTF6k6U2IiTABe6rAo3jmTpkFLZWniazfARR6fPLsyPDV4v?=
 =?us-ascii?Q?TLi//MA+87TrthMEX6VeYnx9Y/7tlIjTjhR3WXQy4bGW4lQRnWR4lol7NKTe?=
 =?us-ascii?Q?zL6fZNcUc5ynKsPsYdGv0I+GpVN0RCA=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c28155c5-110b-4009-3d2e-08df61a4589a
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7280.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 09:57:40.3018
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: M/ww70awUF1l3s05TGRd25LkJYERqnxA/wElu6p37/qgvt2NbMvv26ChCXJP0SQX9fb5TsvU98YxBN4Lep8WbQrwvg51U3obg0JfCUIMju1yFcGeUOcOLKRv/3jmAVXB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB021051

From: Jeff Chen <jeff.chen_1@oss.nxp.com>

On Tue, Dec 22, 2026 at 04:30:21 PM +0100, Viktor Korsnes wrote:
> card->curr_rd_port, the multi-port read/write bitmaps, and the MPA
> TX/RX aggregation buffers are only initialized in nxpwifi_init_sdio()
> at probe time.
> 
> When the adapter is reinitialized via nxpwifi_reinit_sw() (such as
> after an SDIO card reset in nxpwifi_sdio_card_reset_work()), the
> firmware restarts SDIO transfers from start_rd_port (0), while
> card->curr_rd_port retains its pre-reset port index. When curr_rd_port
> is non-zero, nxpwifi_get_rd_port() fails to match bit 0 in mp_rd_bitmap
> and returns -EINVAL, permanently wedging SDIO RX. Any in-progress MPA
> TX/RX buffer state also remains stale across the reset.
> 
> Factor out nxpwifi_sdio_init_mp_state(), and call it from both
> nxpwifi_init_sdio() and nxpwifi_sdio_up_dev().

Hi Viktor,

Thanks for the patch.

The fix looks right to me.
I also tried it on IW612 SDIO (i.MX93, backported to 6.6). Without the
patch, a reset during iperf RX never reconnected (0/6). With it,
reconnect works.

Reviewed-by: Jeff Chen <jeff.chen_1@nxp.com>
Tested-by: Jeff Chen <jeff.chen_1@nxp.com>

Thanks,
Jeff

