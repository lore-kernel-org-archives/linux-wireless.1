Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.76
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796181493;
	b=TCACP8R5YV/UeN1+1YHoXmP8HLfpyQNiN8WFdo+zPqx7KDlPRrRgzL9NewIrvQl+tIEr
	 rE3ax4d5wytGdR00B0vMxonMb67xU+Di4ubUzVHRylTW/j+7XDb6Cmyq3xmKp3zONJTHy
	 6IVDmZ0p2OTuH3yV+FTykoPN+y4//14vDrDkkyEwFWcq2nXKmi8hxU2OteIgUTdoY4EO7
	 36hejMXEqVQN6mRXURLzJSXZJCj5tJ2rILymi6BvAmO/fECBTRlZllLi5ge6JJ2yAnREw
	 9pGWy9Zqr0zRFEetY8PsYAzr7W1QmMzU4NXYLvMScKLGQU7VbtcyjWLKu/v3WuScWTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181493;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ZY50+iYx7Qd02KACdJfsrS00cDygubtNwL8E1oUi4XE=;
	b=PjM4a1Zs5+ss6GVUS9z6UAyBvm/i4/xJyEm064m1AymZ5YEtDCsyafOBoFKkvg7F2FxX
	 gGwZM00KV3loKW9ayAWpmljhvQ4ImxREb/ZJfNmnpuWB0idRBBUuXK+17hia3jWnQy/Wn
	 QjKgJbM9RGUT/owiaq2aM+GdJpYXYEjyN0t0bZuqUr5/tgrYH7V7vdmdYFKqnCPKJfqYU
	 5hIfy2jT6kMR9vEGE7LEKEBvccIivFQ6ahSuBGoOzb5s/usQqxTufelfBUiNR9QE1LtLG
	 VBSUutBKlApZ+OgItvfgX5D1h4Bfa4xEHa8uxE4nE+0ABgYo2F7soS0gFX+5A8oBCEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.in;
	spf=pass smtp.mailfrom=outlook.in;
	dkim=pass header.d=OUTLOOK.IN header.i=@OUTLOOK.IN header.a=rsa-sha256 header.s=selector1 header.b=WWNEFMeC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.76
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazolkn19013076.outbound.protection.outlook.com [52.103.43.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E9F606A322
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 03:18:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5E9F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.IN header.i=@OUTLOOK.IN header.a=rsa-sha256 header.s=selector1 header.b=WWNEFMeC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QB1pSkjUHHP0AEm4svIasRmLt39wX1TB75pY981C2JWvMFize4nal4xz87SLkDivydSjGVf4NrqUj50HUbcFA5rXT4MiezePOJEIhUMP2tEfk3CxddRNZtDh3oKxIzgpofLV+/0Y/Q52U25JItHN0NPsMgBNx3l4yTklcI0lM1QTK9/4Uu4FWtyCtTtCn35fxIwyq96ppRKHlji3Pwrz+W3yR4yF6CNBYWVIuYU1gwW502X+ZDBYCDxcbHBj7Z1suwYzt2xLrSERirX+NAYSOC1kCx09BR7F3pT+3sLZwLufTkWfRZogxN1Tznr7E7zYG0oUtSwyCKNTOOda76iakg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZY50+iYx7Qd02KACdJfsrS00cDygubtNwL8E1oUi4XE=;
 b=MqIs2ap5BuL8VXUnG/518xbzuHGT27mPm1+FapkV+niVY+hrB9Nc5Vb7erSHJP3wafJ6RdQQasaKWZQ3/Qj3H63uZf4/DzhDV0TvwqpRtp7dJvFbMTtPLl4uHIQu42nYzUmYqKwlr4wFKSDDE5MjpN30st/kdswme0G7Gz1nt+XffG305eavD8eJprvpOCzvERiuQvG/JoEkfPn2GBcZXUzK4kyA2VN3vpPiGfNvCgRPeCw1kYl+NbgOfmqwGi+9XcZ5aLrLJOZ7ikYZVnqII/vc5YQCKOiFh9cXKKm1ZjCaip9DvK/aFEhk1HFtc0Iz05FdPLIm2kXkUgyaSRo1FQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.IN;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZY50+iYx7Qd02KACdJfsrS00cDygubtNwL8E1oUi4XE=;
 b=WWNEFMeCaqWNpisKNfOEo6Y0dgD9SxFFAU5UTIzuL6VjFGiYH2QyN65MRtRRWyEJrkWb51nnusX6tyaYIG26LJcaRMDjXy1ts69U+fJATZTxozaDm3ssCvkEekNhfMaTUxzE+AxXM2zeVPEGA/1ilRwu2dGBRkOrqjwyVOj6+fHApQWntzhyL/pYfun6VVaA7Ze/Dse163dOaHu6CZF/bRcLYg/ek/aPk6gd9OYguMMZy9xjuVp9grS6D7Smj2lTpLeJkvA3/gZF2xLewGoGz1Njky7aXOE3ubWHDnTj1RlL9ma4+Pw82aQIIE4w6shI32OUv7pwLNA3QBFWgKUqVw==
Received: from TYSPR01MB6204.apcprd01.prod.exchangelabs.com
 (2603:1096:405:53::14) by SEZPR01MB7462.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Wed, 2 Dec 2026 03:18:09 +0000
Received: from TYSPR01MB6204.apcprd01.prod.exchangelabs.com
 ([fe80::fb31:bf3b:597e:24e3]) by TYSPR01MB6204.apcprd01.prod.exchangelabs.com
 ([fe80::fb31:bf3b:597e:24e3%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 03:18:09 +0000
From: Shujath Mohd <shujath@outlook.in>
To: linux-firmware@vger.kernel.org
Cc: ath10k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Josh Boyer <jwboyer@kernel.org>
Subject: [PATCH linux-firmware] ath10k: WCN3990 hw1.0: add Sony Xperia Tama board file
Date: Wed,  2 Dec 2026 08:48:00 +0530
Message-ID:
 <TYSPR01MB6204FC079A576FFE324A49A0C34C2@TYSPR01MB6204.apcprd01.prod.exchangelabs.com>
X-Mailer: git-send-email 2.56.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN4P287CA0057.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:270::11) To TYSPR01MB6204.apcprd01.prod.exchangelabs.com
 (2603:1096:405:53::14)
X-Microsoft-Original-Message-ID: <20261202031800.9803-1-shujath@outlook.in>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: TYSPR01MB6204:EE_|SEZPR01MB7462:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7b9ff8da-b690-4ca9-8727-643c16f71127
request-id: 61af45de-4c6e-42a0-3304-08df5022e3ac
X-MS-Office365-Filtering-Correlation-Id: 61af45de-4c6e-42a0-3304-08df5022e3ac
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|23021999003|15080799012|5062599005|16041099003|4140399003|25010399006|260925184616899003|55001999006|24021099003|8060799015|19110799012|26104999009|440099028|3412199025|53005399003|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?gOsSmTy2ug0TCVJ4cI9bBz4FKq5vwBc1b/rsIcRn2hmyDgtQnQbq4KHaek48?=
 =?us-ascii?Q?Pimpzag7bRpO7vgJ0v5G82Tj/XPFm1vUotYCBfaGIYE1DcFrB+oCku1MAg8V?=
 =?us-ascii?Q?aYXIBlErxWplv+1RJA5AZQStCicT0cjUoUXi4grtG15xAjQTI7+BcBIP4e1f?=
 =?us-ascii?Q?C623Z6QXWtfmdTK84+4JAmg3UxQNAy1YNUWJUvVLpgZzQ4qf87r/twTXUd6Z?=
 =?us-ascii?Q?sJsL8FDpWxggIb/JCDgjEekdIVMtOD0LW1sPtVoVycG2mJ5hcudz95prAyrX?=
 =?us-ascii?Q?7C3DpGX7V0V6hRNB6Ggj4ftEaMdf27McTCC87M8PnUom27vnmjCyN5VoWWVz?=
 =?us-ascii?Q?foFc88CQENSkESISkZhyMRc3WYmWSYtx6IL05ZPPGLM/joJiONJ8P3JH+Q2t?=
 =?us-ascii?Q?mx9CFjHWETtI1OtUyr3Sp8DYi7RvGCEwDDft4qmVKSQCrak13eRqmMYgu0po?=
 =?us-ascii?Q?MozLJrnqr+XroEJTQq35lpk/zR6EHujr1IYbNHhHpUYd5ci7WpRUkJZWQwoi?=
 =?us-ascii?Q?HYlEqPmNRJ+cQu/CtgCXABVpYR3/t96X/tSupHksoNhtUjINfvnaLlYk/eTa?=
 =?us-ascii?Q?PrEr/9x3fpYxV3ZEGhKQ3TWllm3dVbVqYTRtroiZyFeObO5tpIdw3+OAjZH9?=
 =?us-ascii?Q?UfyKPeNSUz7KYXdN5g9ebwuqz5I1x7oTp8UbNsurD5PoB5MPTbT9kBs1JdGX?=
 =?us-ascii?Q?ZOYrHvK2fR3K0aunIPX+3Y+JCYI/H8Jdv2iynDrP8a9pTA/yD7/l04C6kOkS?=
 =?us-ascii?Q?yqZxVaaZRBvrx67SQjV2qDkc7l7351rec4Dn1I+RGbncARPbumbY2oWfYk0U?=
 =?us-ascii?Q?iKhqcsf7k7EVpoiH1leFPjLxXd5v66nzaAxsDWwTIeJhGiWQpzzjwU7DzK1j?=
 =?us-ascii?Q?TBGV5Lou4/bycfgz8y/hQBO5o8xSS147sxWkJvP/F78W2r7GzJwZhetu/XJ1?=
 =?us-ascii?Q?otjuVz1poJtMm7cZ36b8iuA/BJdBChGJrfKn8T0JZz0AHw+zbawZEidQUzyf?=
 =?us-ascii?Q?wzAA8rLEDoratfAF7XxhFxcccVGF8c11ZW/IWrth/TJ2irA=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?PyFpgjcymf22Bsi9Avjcr6aVd4AP2DORPlFTV95XSiDpJMWWqczWpgwz+4LI?=
 =?us-ascii?Q?Jsr60pSyY/lgogc9DBky6+Z74HnZSzSzFB1eWVzmL3ff/hlrTHTicpZ6w8M7?=
 =?us-ascii?Q?l9z5PTnV82f4bOPysjtqdZhS7Ud/fRGnjmpfWxIf4kF1Su4iTZ0QxG/9EU8w?=
 =?us-ascii?Q?DDKVP4sqJ2n9rf9Em3pVPFiijJILNpxMGBcIs8M5dtlr2+SkpKGev2Y2A33J?=
 =?us-ascii?Q?xjZAv5TmH9xmlGcoQO29EaVzd2WL+XEZ2MIkMeJBHKS+qV+OXHHA/DrIv6UW?=
 =?us-ascii?Q?u6H3/KSBFNTXbeBqWTP24wtuWnEB83j5co4kHkvywnaH60gREu2lHfvTfXVg?=
 =?us-ascii?Q?/dXvWLSVa8yTvK2cgSP2/uieR4sXNrcg75is+5nKtDpc6ztD+0DBMue/Sa2y?=
 =?us-ascii?Q?mJad0y0dZO265ElTS+KxNs1yJp4orL3JEKawFI5ciFYEGNsGyrtMVeQmmxoo?=
 =?us-ascii?Q?0GUysp1N4JraqiUE09/xUMJTjslccAB72COmt/IZFjnbawxfyj7fEOV0LrkH?=
 =?us-ascii?Q?bNnwwQI7+Wp+DDrYZZcqnccLeQQEUjkKm6RrnIkg3m4U45ARx58qPaIeBGY+?=
 =?us-ascii?Q?/0DpNRdHNdigvj4wIrBDxJta40JxD6g3ENpetJmHbDI5H8Ih0Az4ng05WiM1?=
 =?us-ascii?Q?j/RDS2weBzVUwjO95NGDkSh1Pk53R0MazxsE/mqfQOLfbklE4VcBrEyiqe8m?=
 =?us-ascii?Q?L7yfEIEDRrqt2XNT6C0uALnTrwA2Zd8bp02giCKStD3A3Cs9aNHM6jSebbrs?=
 =?us-ascii?Q?ciXEexO3R6MHvGzua+z5uQ2yAW3DzcAn3Lh92o2VWco6rzaXojaAgN07rb8d?=
 =?us-ascii?Q?gREfz9XSkwusLwhzXef8Vdjb9IAZr6rEmZc9ECrtxgnIet3JYzLnlaBhA4mZ?=
 =?us-ascii?Q?yWCudwSxZRWGcZpAO/QL6ZbBZ/BRPC7qPkNa1fUcczYJxyqZEUOL0KLgew1I?=
 =?us-ascii?Q?yqvVoXIOzeu1duy9V8EodEUNP9oDBQwKvv5qSgNsk66Tr5LXvi8IU9AHoKRj?=
 =?us-ascii?Q?F2HH8/OlXFPa/Oj7j4OWF+NOiHtOMaFxu/bR+bPvAoUrRTCSX839BHbZtlYl?=
 =?us-ascii?Q?ZHPEEvYdBI3hiUbzoMYE2iLOkeaouetaiV1HvhFRyse5vDGCtjbtK7jHaYjJ?=
 =?us-ascii?Q?IhloWEvM6U9TjoeTz35H3gKszaErWbEzkBQv0msUDUzxu0Gzo21IvPOaoQ7c?=
 =?us-ascii?Q?hzUOstPWO+/xNMZyHTowNI+B4iBtO4w9BBNqN6PzkO9GTurM3p3rbTCJTx0u?=
 =?us-ascii?Q?jVRlqoanYCVwABY2MBaNxpxHnrrzLTFfQtsXescKVV+hxjVff+CTCQxug7Wt?=
 =?us-ascii?Q?KOIjn1utLh3fCIJ/SLd4GT5BiEzckmmAqoj1NclBAuLf9CJfiCN4lrMD0Kg3?=
 =?us-ascii?Q?bha/m4fviMzQlEC80etbGhO0Epyw?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-3e488.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 61af45de-4c6e-42a0-3304-08df5022e3ac
X-MS-Exchange-CrossTenant-AuthSource: TYSPR01MB6204.apcprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 03:18:09.1251
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR01MB7462

Add WCN3990 board calibration for Sony Xperia Tama (XZ2 / XZ2 Compact /
XZ3 on SDM845), extracted from the stock OEM firmware.

IE (ATH10K_BD_IE_BOARD_NAME):
  bus=snoc,qmi-board-id=ff,qmi-chip-id=30214,variant=Sony_tama
  sha256: 49904cadce3f840409c579de5a05b6087335638ca16e1786b6ae316dc35c9d74
  size: 19152

Intended DT property:
  qcom,calibration-variant = "Sony_tama";

Tested on Xperia XZ2 Compact (apollo) with ath10k_snoc.

Signed-off-by: Shujath Mohd <shujath@outlook.in>
---
 ath10k/WCN3990/hw1.0/board-2.bin | Bin 893528 -> 912764 bytes
 1 file changed, 0 insertions(+), 0 deletions(-)

diff --git a/ath10k/WCN3990/hw1.0/board-2.bin b/ath10k/WCN3990/hw1.0/board-2.bin
index 07f9532cf53a3e3af48135c7f3cece2033bef385..d7162383f257cd203a2cca0d64c63f0c1d2c073e 100644
GIT binary patch
delta 4285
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
ULy2{}(=pCR%-b&*b9!(90EZws?*IS*

delta 35
qcmex!%lyU>vxXMN7N!>F7M2#)7Pc1l7LFFq7OocV7M?A<5sLu-Z48+J

-- 
2.56.0

