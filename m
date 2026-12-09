Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796785961;
	b=hn1F3IWo+MlU/sHE9L1sXfLzwhXEH4SO7h8QCNi/m2JwTo6bw93IeM1vlu1r4Z2/K7ck
	 fB4O5lu3mCIu/WQYwwSCC0jfE0be8xOtCrKtV2341u+/cegvkStadAwrsX70ldDZ/Vc+N
	 XlghPMf9Nr3nmnZEEKsYInoXGT4vmlKtQvVSxY0bhwKAsChSi2gyr/LJ7JhKLwWqUuJV9
	 dBMnlBLUfmSRuLJJ5h4Sx1lOFl4NmdynXwkfkWaocwU9tVCyY+WViPMi4BPk5VHGRBllD
	 782Yx4Hsdjngka/g/4iiuwyxQldMdCF8cesTiClZO7znECxC2z8nTTqkWKgmFCjgEBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785961;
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
	bh=ncVSPCfFomiQ9NuK8H6EhKnIv2+sgdGqtMh5VGEJmo8=;
	b=coV78ZjRqmBT2n1Copl39NFWZXeFNKQAvtoaFBEuttmAnVd9Y2BjBD12svpjRwuAEPJs
	 kIxh/OKj/X/n892ot7sTVtltiLmW/Z4kbJwXmo0gIz1fZdQaZKLI5/4pGjYCY2SlE2C2P
	 g6CCjvlquXcfh7j13QZTfuZo212lL+VfF4WdWDN4W5hG3Gyp3ea7wrE2FVKAP6rWBx+tb
	 eYZyCWh4DFws1FGal3fZmLUrUKzPV9ULGIWeSGsmymBUv8G/RQIywE89kU5P+bwZcF3J4
	 mkDUAZiAqeQHLZcNFDJ6kAmtGqaH8Jv0+Tj4Uy4U20G1uUbgRXTN65QbCvKYeKgHipw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=O0+9ktKz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.59
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010059.outbound.protection.outlook.com [52.101.69.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB38606A31D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 03:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBB38606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=O0+9ktKz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v9UBqYc6+gkiBUlCK6s60rFwtFmX8/fYoTOiKUYUtdqUYWr7YaxVVmWW4e8UDIcrDEco84tEiXzZpvVcI+Q5C8j8CrQNg+wHK2DAgH0IM5dwhlwAVD8UZLupWH5VWX3ax9eHfUp0EpMzFl7tVQMKudr5DwTKOLeHlXgIjAIkHayrW+MuFWXVPoKWtrRM4IBUGmie0aI1oyoMxBIYoAEghweROnGigOD5PWYhQa+LQHVNlQlo6Szd7B2qIGd0MfVBeYUz592BOsvqL/l4Qn2ts/fwGondboEffbW/Fll7xo5+7e4VF2bH5FojXfid83f6i2O+7N+J/Coroi/g9+bhDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ncVSPCfFomiQ9NuK8H6EhKnIv2+sgdGqtMh5VGEJmo8=;
 b=WYRtc1fXyF9baOOh+36mMzz3R4EReKty9fetZF6156hfXNRqPlsWn/hGL/uzbLZImSbHrOa+68WCk3SK0MHqulztZApZjiAtpOtXbwJIzQWE+85IV2Bqj2qXvK4a/VlQClte0T1ZtMdhGHnF8oSrpMiVLdgsfhtG2OhldrJIbc66F2WP6+SDdT6UHEIjz3g2zoFaJKwTcaLt5c2Znw/2aTMAG0w6ogbome5mTKjKBTh7JYA5dESDj5rhu0m7eyexoRsT2TA2c4Ro0ocLtPjJGtSJwh/O8BXNk7I4TK3h4Oj+jDc9Kq5qoQYgnE7nmYv6aurGNGviI5LlyXJ4tNrAUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ncVSPCfFomiQ9NuK8H6EhKnIv2+sgdGqtMh5VGEJmo8=;
 b=O0+9ktKzK3+UCCgbQg5Kc+3jD+ssON2lItU03DEDt4AuZRxCjcG6gntvNLL7ctd0+caoN3OzHmDiusaTm31DiOT5TCtjqdMAUfELqUz9upGGcU/1NTyGbRdPN3ofxgFWzTQnbIjcQ2Vf9MwLWQSbkxDa19HaI+BTj/LSQ2errhPs/pyrQ1/CgaCHlvByoAiNTkwyj6jFM5qS87xKpJzfLAG/2kOXG6rMGqARbf2Tx0MMIVoXaT7vjsjF/5or739ToOjbSS+5vltItq1y3hKJGTTwx3OwMGUWobuyVsm/wkTAZkc+zmjtupKdRq+i92LUJLGBpk/fqQvwZwvBSEoxWg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com (2603:10a6:800:1af::22)
 by DB8PR04MB6937.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 03:12:38 +0000
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859]) by VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 03:12:37 +0000
From: jeff.chen_1@oss.nxp.com
To: linux-wireless@vger.kernel.org
Cc: johannes@sipsolutions.net,
	francesco@dolcini.it,
	Jeff Chen <jeff.chen_1@nxp.com>
Subject: [PATCH wireless-next 0/3] wifi: nxpwifi: add RF test mode support 
Date: Wed,  9 Dec 2026 11:10:58 +0800
Message-Id: <20261209031101.4062113-1-jeff.chen_1@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0046.apcprd02.prod.outlook.com
 (2603:1096:4:1f5::14) To VE1PR04MB7280.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7280:EE_|DB8PR04MB6937:EE_
X-MS-PublicTrafficType: Email
client-request-id: bf5862a7-f033-4b1d-862e-9f7e4069694a
request-id: e4f36ec1-d587-40c9-8d97-08df55a246ee
X-MS-Office365-Filtering-Correlation-Id: e4f36ec1-d587-40c9-8d97-08df55a246ee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|376014|366016|23010399003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|6133799003|10086099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	ya9jFL4dh8m9Esjv3LmNZSSvWgNMwpyd4E9yHqE8W+vV60ltfpOcf6nb2kN1ixOzvSJNLTjyj63bnswaAsZH0yuEPhC9grvQ0Jpo74mgU2rTmJzf+QN4og88BspjBgxYXx1lnqRJmVIoT817slncuCJAxwe2k+HoP5Aztgf0rqsa/TYFQVRMu2nt/iPo1iOtLEu+rcpj1wdQGe6sJbybBdeoCS8Neo5naBaUFI5f/FqFlte/8Ur69zS8yTBHTCz1tsCZlvBbL6FKLeBBgid4uTUIO2LSTRWm5fCLwlceIWki8mYv3PAbK3XTAOx2mieyN+lxS/A+/pza2NciHheYM5q+vLDJ6mtvFNQ+8kwKHCA0Bm4iknVImieYBM/iw2ZQ0sTehNlxJGbUW+f8ZvzemHZhbmyT3RLml+pGsH6nAajksHR0mlba6yniZW+lG8/RmAyx4QhBaTL8e9hPz2HkkkF7lRdWK7vAjeA4uGT6Rc/9qqz7sU7ZzbFakgUHJDZG9KGq0UBv7DR1zcL8Zkx5DYvx4G4Q469wxfPgnrplBH4DKuKmyR7x/klqqo+l5d5rU0lj3hRfuoMoaC6fc7E8tutaiSXw/vV3fbKFi5jgMfMkBJMMZWF8drV30qTqOi0MTLcIbl4AzhFy19Ov3FQaG+ZXbiyOkC+RYreGDsvCZQk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(376014)(366016)(23010399003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(10086099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?v+kGp018k0do9bXuuW37rPBhA09uhluPfkaKmqZO4l0wM6BwodtHOyIgM0JY?=
 =?us-ascii?Q?gkAN7MB1ZR63tK5YTiAIqjc7U9OKEsrBoUuPGrKPh0c4xfVWyR18wM+dQi8K?=
 =?us-ascii?Q?v+WeqcEYqR23BWksOmnm5OQJRZy+gHzVxTTOLMFE1NM+h2CNcTZSKaf/NEeM?=
 =?us-ascii?Q?wfSoNzQViP9B3tC6sxALxDt2Mo6kwzThDllXnh6GjO23oy54WdnlPpOeRLzK?=
 =?us-ascii?Q?3HllqapdB8HkYiUNzI83xYbvBJLat0a50Igc/sGzRLExNqm98BUaF8XmDWB6?=
 =?us-ascii?Q?7g5p5zuUBlHRO6wOx21/eJPCOxklJ9b0/4nRjbg+S3UpiStTzTftfJ2Yy43l?=
 =?us-ascii?Q?9l8QQKTIGJh0KJ2vgdLnwrwahLo8y237Qm8+8Wcs6LgvWHakCnpP/cEJoYeF?=
 =?us-ascii?Q?abpjetk8tVHQTyqDxJJXEbiHylXWjnezbs3RgAdDbVepEnQdxUjbQkBpi1qW?=
 =?us-ascii?Q?u9uQhiTImoLy/HQcJZGUfdRhVz882GfQX8bCjjSWVsc+RZp5/YGF+KBA3HL7?=
 =?us-ascii?Q?hC2+k+JyPWPXKPk8KvKRTx0diZAgRzQblGA5dQ63361jlt1T48IgFcLUREOL?=
 =?us-ascii?Q?Aou5PwdDAt4wB3isVObB7vYyHumem8zi4bURrTbO9wVF1cshwjCR+IMKDQzN?=
 =?us-ascii?Q?TEFCFp9fVIR4PyPldFXuGiZ8Hul6qiXUBQ2lA1zaBE43U3+NLuGd5pMOEuH4?=
 =?us-ascii?Q?a8ndws6YNLZRZVDapQuqjx6rxGbyx3Vk1nKeTdrQqmVdzjTe+OCbZ8U4RW5Y?=
 =?us-ascii?Q?zcuNtF4faK+6FM8E/pf/0qCYUvFV/c/JWKlz/C10t4B/GywlsScJje7Jw1PA?=
 =?us-ascii?Q?7+wF7Jg5lZK/XkiSyzP9Ffh2BCyXHnHE9RAklBekY7+1XBR59DgDtlK5npr/?=
 =?us-ascii?Q?S6hROt/uWhnaIRmAOD2HFc2RX8P0WdvI8pCJUa2bsMQpP7XLik154haE4bt7?=
 =?us-ascii?Q?yipWY6KzxD3JJCGtvNCfm0Bg3183FbhUdWYJiikq8V7g8Rdd+BCP83UEoKLU?=
 =?us-ascii?Q?vpPIL/oq3+ddLYeT6OiNI9gQV2tsAkJURgEXhCSWTWp++w3nvTEVO//4+fL0?=
 =?us-ascii?Q?R5Go7EaOM5jdbRa43OxbS5qWs9qQKAzhBoUu+ZtuKqBOK1U98ABi0iAEOis/?=
 =?us-ascii?Q?2MK2VDsqZZVg97dWN6zOH9EaQ7Vp8ml7cqtoZrJJYLjrgZ/+Cl6N016HeJkr?=
 =?us-ascii?Q?wg/2N7jmCRK1Lua1O7VeUTEle62gP+YWT8dEOWmfd3/oiiLGL/98CkJ4K32P?=
 =?us-ascii?Q?9KiGA3SGuNenL0axuavwdW2SvqO1CS4Eqy9r55wnzO9K1XY9CLEtI/AFzBNs?=
 =?us-ascii?Q?Idara5UqiokJNSu/2SiyzFWCLSeIvo/1n6djOQd9mKCKygG8xp4SStVJbwvj?=
 =?us-ascii?Q?2NgI5DPSY/bJ83B/e22zK5moWeELC1O6+poYbvJnngM5BUFJOK3oCoge+ZGr?=
 =?us-ascii?Q?g/A57BhSO7U3lTJmvjkBAIvqi1arrqOdPhrGaxQDktjuKb/OVCFHqnfXMQcG?=
 =?us-ascii?Q?0ghr/YcbvSSjuY8h3DBIT9KvW6FftNv2v3AyP3TMDsfmwo4qPCUusaK+bXKb?=
 =?us-ascii?Q?yAK1cRnvs9WWdGU4AOTkDEd4TnOSwJ+22dOTpekCPDJ2V9JngP3ZfakS31v1?=
 =?us-ascii?Q?pLuu854bYIdATY4Zg3p7axJuR4DN5U1i272dSelZ6s9VaCIwIwboHuzOlmDl?=
 =?us-ascii?Q?nO8Z+kN22jpk/o4xiNtpf1eGSNQdWEHYnaYBRod4IToy4tmBMX7l76DFq8Mo?=
 =?us-ascii?Q?QTrZilBCDVRFAOHf9JFXxcXG/DX/74ikl6QUANUM6OYJ2Nu6Iiup?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e4f36ec1-d587-40c9-8d97-08df55a246ee
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7280.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 03:12:37.6901
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: b1M1iylOI/BPDvd8e9SceF238TLkkNUE+BW2puRtUsXCezIsW9zAko09QbOkKtcE1zbUYxRehonMhpWLUJT8uP+o41fhrtKGC4sJaAZMRinsu5cfTOHEGzQvmv71wm1E
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR04MB6937

From: Jeff Chen <jeff.chen_1@nxp.com>

This series adds RF test mode support to nxpwifi. RF test mode uses the
firmware manufacturing (MFG) command, HOST_CMD_MFG_COMMAND, to put the
device into a test state for RF characterization and production line
testing, for example to transmit a continuous wave on a given channel
with a given power, or to count received packets.

The commands are written as text to a new debugfs file:

  /sys/kernel/debug/nxpwifi/<iface>/rf_test

The interface is in debugfs because it is only for lab and production
use. Normal operation is not possible in RF test mode.

Patch 1 adds the framework and the basic radio controls (test mode,
antenna, radio mode, band, bandwidth, channel, TX power, RX packet
counters).
Patch 2 adds the TX test commands (continuous TX and test frames).
Patch 3 adds the 802.11ax trigger based TX test commands.

All commands except entering RF test mode are rejected with -EPERM
while RF test mode is off, and entering it is refused with -EBUSY while
any interface is connected or has a started BSS. Firmware errors are
returned as -EIO.

Tested on IW612 (SDIO): all commands, the error paths, and reading back
the settings and RX counters.

Jeff Chen (3):
  wifi: nxpwifi: add RF test mode support
  wifi: nxpwifi: add RF test mode TX commands
  wifi: nxpwifi: add RF test mode HE trigger based TX commands

 drivers/net/wireless/nxp/nxpwifi/cfg.h     | 148 +++++
 drivers/net/wireless/nxp/nxpwifi/debugfs.c | 711 +++++++++++++++++++++
 drivers/net/wireless/nxp/nxpwifi/fw.h      | 113 ++++
 drivers/net/wireless/nxp/nxpwifi/init.c    |   1 +
 drivers/net/wireless/nxp/nxpwifi/main.h    |   3 +
 drivers/net/wireless/nxp/nxpwifi/sta_cmd.c | 210 ++++++
 6 files changed, 1186 insertions(+)

-- 
2.34.1

