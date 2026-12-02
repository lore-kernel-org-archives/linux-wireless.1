Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796191714;
	b=PkxwpCPDrANR9R6MNda8rQqAPrl4HwMqbaLZEt3ZDwOCl42kNUURDyBnQRbZUS06GeUY
	 OUYiDT7cVNYuH63/2IQSGs6B0yeZKOldFAjIdlI6AyxNeFGcumdu9ew5ondA02PEyWMes
	 1KAvf8dvagtnu4ts05qUCcodeFLj/sDSAPJFiaHS6Uke8DaqR1WahTfSwKMjR7Gd6ikK7
	 gEsMUsGTH0QIxXPOKVvrB9Q2a1tNUBhqtu7Aaf7zgAjrUQea3fH877sxYhxrZmZgM4mF5
	 uhBymyLBUGar+O4e0OlNpnjfT9nWftfnmYkbX8b467lc7eMsGIzPpp0OgOFjxxlxT0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191714;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=lgWcV+ieIxAvt1GCakLuQZYq+HT3bf5l7rD1yMR/wcc=;
	b=hYVeD8woW4mJ8ydC1r8xQppLPRX3KVJ5OK5/yXZ9QpCjLGT/G1Z+yIsUN/LGRMyHf+vS
	 fpHm0ffiTMTv5K/Zq/fc3R/hHVSGG78FZ9HCu472NwEGIq49nI5DkeRnZiDKIXo8UetK6
	 PWKq/gH7hnunzxNTXKE59e+4l60oGlhys2joA0GNzDmAyt1Zf/U8mjGiAMbY0qCQhOcjy
	 wm5pqz+eG9iHpt7yVjq1rL8eP6PlYf8sPlMtspKB7/IrMnaC2N/Ox1LBT9EjpeUvRxz0g
	 zI8d0qq6x8oLy66lHr/EkxbU36Kd7padIt5Xbhz7OBQ6zcaaDXS8fq7QeL8ofWtKVJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=a8gPu4wl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.44
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013044.outbound.protection.outlook.com [52.101.72.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C73E606A322
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 06:08:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C73E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=a8gPu4wl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dYNXwzPZ42tZNBLODXi1hQc9tW9Ye3n+72+ZO90jHHB5+5pqz5gPxeMoP1yssy19gFs6OGK4lgAm+FHO+O8t7pHuiTBd92qSn2LvxIwuBk61b8DI27S56OMfGuCCwnAe0sWibcGyexnb/iZtXGX3oHGrSFn6iM7En0AK0uEVoMGwj22wbpeMi8IKLlp21QDFsdPTUBUHrvP5YyLpabpkPHI4K1S4HOEjwH/loZia/1DNB4ibTEvCKttjPtOdIvCjLgkPZ3tztXV1t3PuMcW4uMEjfmcpcnvsBKKHb9WAaJJ0gzynCFOzEFd6mSAVQZSidLdMJoUZTPfgPkkFU0gmXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lgWcV+ieIxAvt1GCakLuQZYq+HT3bf5l7rD1yMR/wcc=;
 b=uY/Js4VB11WpskQyxgvJ7shynKOwZ5t6Rrf5Idluc/c1GcVZKrFq/fqkRjIT3gfrsMRRkYeZci5E0Neoqq+NezvHD27Hfl/r9tZI2IoTo0RsQv9mRpm4o2HNnVG1p1KqPeYxIEf0vxs8tp64WGAmTVpexI3mqQKXPSr+8YsBmMt1vRpnAvY5ZnsfgJFW+j4YfpnL1GKc9FCFzwkJmQ+kdkmznc7KXkH4WiArwysQrXR5zzgVnquXg6IvQzpuir6ac6X6PTApTpXO1esuHtaduza9tQDkCy+M7HUmBuFtEDPa7sOI8Aaopw+TwWciuR193HwahioL7vnr+xBgWScLpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lgWcV+ieIxAvt1GCakLuQZYq+HT3bf5l7rD1yMR/wcc=;
 b=a8gPu4wlP4/TXBLc0Yp/LKpj+EcASM6Il4NbOzw+lyPYGCN2ZstGR4fyz29rCOuyhRQNfobO9JAP1HmggarHFqaod8wtbnBJk4+n3RYd7lqTzEGfbFx7gPRAd7yNYvvHmCACPxOfcML6uXQ8M377OnBFmAZ+s3StAx3YT1XTVxafn+wo5ngsINnOR9yQajEvRZer7U3khFbyme4xiN9Jvqq30e1Iyzpy8eliDa3PyB3D2cfO7gLEWQlhYPXAZrgVtJl8sybDmShlRb7xSTOX3ByEBUKeKck5Ch6wROlcfTU+m3h2tPTLcPVDZ+Z7ym6rXe/E4LoPwJ9zmNi5u+FQjw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com (2603:10a6:800:1af::22)
 by AS1PR04MB9700.eurprd04.prod.outlook.com (2603:10a6:20b:473::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 06:08:31 +0000
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859]) by VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 06:08:31 +0000
From: jeff.chen_1@oss.nxp.com
To: linux-wireless@vger.kernel.org
Cc: johannes@sipsolutions.net
Subject: pull-request: nxpwifi-fixes-20261202
Date: Wed,  2 Dec 2026 14:06:55 +0800
Message-Id: <20261202060655.3590883-1-jeff.chen_1@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0423.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d1::13) To VE1PR04MB7280.eurprd04.prod.outlook.com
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: VE1PR04MB7280:EE_|AS1PR04MB9700:EE_
X-MS-Office365-Filtering-Correlation-Id: 56df5095-b0d6-4117-ff7b-08df503ab08b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|376014|11063799006|261009223027099003|10067099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261022105027099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	LhnIPaullZyEd7LrjpbgLjqnGDj3jggxlNEr35WNsMfKNM8e0wWF5ZTjsiH5Ym+jbkk8QlRM+HqZj4iOXiMpsMInIiKOuiVf+EeWzPbjarhHMDCL1vSPHfHcKTEcZz4+n9x+9p5E7LpXXtPNapGYlypqMF57kd/3MU3fzdI3q9doFUm2agnCe+tZNVVz2hokbc3OHnN3Kp+sXj+Wc4IeLHbMMHF7JceVvnlJ4RjsOQ28nQ+e3cloSBuj4fEfLjmc4DIx+/XvJT3w5GXI7HjI9QHs6FrRZbdDk15hH5LfvJV73IbWw/NYYzMTEfTyDPuoPVjPDBU2XhMfKinOc71HCqsit151NPwyD6946GCqZAreibiqyy5QvUiV7tm/al9M6VRFppqO9v6pwm2ED7pqGBUtrU0u+2SyVTB2sW1J6GrJo6TPWSU2o55ZZJ9mdPOfYp2KuF5ivQZWuDYYtvPDTDj0R30Y/r/tD3PWKQGRSLxOZGjMtMwOPyumD/A3GndRt0WtIJEy3mwLsPuKQutL0cVl1aYozfslsXL2ls/jzS6i5L+u/RK44xQojfocuOMx63a+bpE5XM4rLBpnI36pMghWkYYzzlUIuFHo58OVLcZfnPOGiZnYc3qHMlRcqWz+MWaGnV1T3on/O6JpglZ11PW2y/jleTyCc7iokFQG3fg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:VE1PR04MB7280.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(11063799006)(261009223027099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261022105027099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?IXcuyl8IArMaPesvoEa6IiE5kAVcQWaXkbJASgXutmr8pxsC+1bhATqwxp+X?=
 =?us-ascii?Q?1+FCqQZ0W9Uq/cLrKAN2qqSA4uOBSAuAiou8h/woaYTe6OaHbgxIYXsGkP/A?=
 =?us-ascii?Q?nuJErczI0o/bAriB19Qd9phJ8cKUVhqJ6bHdflNATntDMMe3aU48nZlCA167?=
 =?us-ascii?Q?+64wsFe7vu0qtyGDrVUsL7OYcrrHiTpizOlgcP+xLRMV5ycJc7Wk9/N3agsV?=
 =?us-ascii?Q?Aum4aWjdKIqWRtkrR6JNv/JuD9l29Yb7q/C/vhR0e6GBrhbJiX+y2eWFO715?=
 =?us-ascii?Q?0CJwbDumqR90UziR9aWX+jdyTDygY7DH7FSsSRn/q3vOKqnekgyuS2ueVgtN?=
 =?us-ascii?Q?Mwd/zcd9pB81ljs8shpiQbYByf1+jyiEzhIvKcDytxejNlV9RpyHtoXHjqtw?=
 =?us-ascii?Q?zkkEtZ5K45lOECv+NInq4sz8jP4z3AmH63YD5HLoyHjDc1+odHCMI9Cq5GVC?=
 =?us-ascii?Q?NmxGFaYPKYz4JSSQ7hueFtEXA6s/JflZU8/Dpaw3szvbwlIPpKmnVdu1wjQe?=
 =?us-ascii?Q?okqrIhpkzcc4t9N0qP1L7/ax7CvRkab7U64c/Yh5QVgGRun9FSG7uaCRBByo?=
 =?us-ascii?Q?7MX/hDBzGEZg2BQdWlH5FJ03Q5fS9kdk/CPrbjjNjLf9L9zMk2IlMkewf+8C?=
 =?us-ascii?Q?k+TBsCoysON0nxM1lWVZ6hYYbW2ogKXbakdt9wskaETGq+ugTHuLevj7IIRj?=
 =?us-ascii?Q?xVMpbqYM1g3XUJzwpEbMdUz2IQmX7V7Zb8HTwaDFwi9Hqtwql8caYVfLEcWp?=
 =?us-ascii?Q?JhQHzoyOPxne69LblLrcBXNTo9JR6I4LHLc/97+dQwxCFuel26qjseGR/7kT?=
 =?us-ascii?Q?ROOHDKkKr4yEWHJJqchxHNus9skjo/fu6X/CEzjbmgRWFGCfqGlafgzSFMqc?=
 =?us-ascii?Q?nolqfcqicaJcqFai7W/YAEnKZFePRE+IB7oVyFs5VSkHAYVVXsSrX9cDbLVG?=
 =?us-ascii?Q?jbKLzQ40xATC/yYiNPGXrwXzSfH+lQt7vF79I8OuQ9Nvf4NAI6yQdiSkClCn?=
 =?us-ascii?Q?hTJjtd3WRD6e9OBZxQHqO5MfNHSSTO+nZ/jZIKvZSTg3X2nR+E4In30fQOie?=
 =?us-ascii?Q?FEeFvkYRpJHMZEGrxUW0KW0QNJHxwvZ+DKZ4uuH0msxFvR7ErYfbb7Np7AeR?=
 =?us-ascii?Q?mHMfHoj2AwWNG8TVn5XgOmWKGefiJfMq3+K+MyEMeMxG7bkbvRK9elKpD653?=
 =?us-ascii?Q?zOlxI5KKRIUE3X2+bwMnLXcAk/Lkx7QckWejdGSQp9aWGnN8I3KfKRiD0Xri?=
 =?us-ascii?Q?N4/TLFOGSZ6Qc+EX9Ii7i5KfMzkHlmGluADs1J12ika9TL2Pqv4Dxo8JTZn4?=
 =?us-ascii?Q?plp4NoZ76fRooVMMZGgYR0hvzMzf9vQzqFZh9X2PvO0RO3Vfa729gYJg5UIu?=
 =?us-ascii?Q?f/IF4pKgV/moGj9FBCWDgzNyyx36iUT6oVTPsfG1AhNfIbRgMFmGjtbb/p+c?=
 =?us-ascii?Q?Te9tEr/6h1Q/VRCROW48rnThh5a09UBQiT5sESTDF3i12UvzXsou4EadNCl9?=
 =?us-ascii?Q?GLIfC25R/6clUeF+TYSQnDpBlAHFnswOMDBve1b2gfD9Sem/cA3YxsHtHJEs?=
 =?us-ascii?Q?XIXyuiq7YaD12pwHZKowT7p8d3Pn4iU8qrFFNl6LA7wkBz9D15jMbOjB7m7Y?=
 =?us-ascii?Q?reph0WPMQa4dsYILKe8SOu+jNjlcN9wEKkalEs3MMaMiP5OK/Xy7Ia3Xc9Yi?=
 =?us-ascii?Q?Hplr5Ls1Rw3tZncUnK3c48vh5fkp9ALHxv6PymD6HjOF1ygS8Gi1rmVxlUl8?=
 =?us-ascii?Q?2+pkcUpzMOVE2a87VDYHQ5HK3xQ4rGKrxXIPeaUm19HoER9vC65t?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 56df5095-b0d6-4117-ff7b-08df503ab08b
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7280.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 06:08:31.1291
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KWNkTiR4PXvLcSfW5NwDZEs/pqGD+qXYn7NyooChE+/MydbtliZs8PbZN68aBzbN0H8bqJdKpCOEtnr4T8erJBANvJE+qmwRzk6zWl6DIIQSohapOyIG7INt/j9N+1RQ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR04MB9700

Hi Johannes,

Please pull the following nxpwifi updates for Linux 7.4.

Thanks,
Jeff


The following changes since commit 35c42b20ac87165c054c582380aa0ff0de8aeb4a:

  wifi: mac80211: clear the MBSSID options when starting an AP fails (2026-11-24 15:05:44 +0100)

are available in the Git repository at:

  https://github.com/nxp-upstream/nxpwifi-next.git tags/nxpwifi-fixes-2026-12-02

for you to fetch changes up to df1b6426e3867efbbcfd2e656b7f5d75f0370d53:

  wifi: nxpwifi: fix UAF after skb_realloc_headroom() in bridged RX (2026-12-02 11:22:32 +0800)

----------------------------------------------------------------
nxpwifi fixes for 7.4

Fix a use-after-free in the uAP bridged RX path after
skb_realloc_headroom().

Bound the pairwise cipher OUI walk to the IE length.

Validate ext_scan event and command response lengths
against the received buffer size.

Validate the TID before RX reorder table lookup.

----------------------------------------------------------------
Elkin Cruz (1):
      wifi: nxpwifi: fix UAF after skb_realloc_headroom() in bridged RX

Paulneja (1):
      wifi: nxpwifi: bound the pairwise-cipher OUI walk to the IE length

Tristan Madani (2):
      wifi: nxpwifi: validate ext_scan buf_size against event buffer length
      wifi: nxpwifi: validate command response size against buffer length

guohongyu (1):
      wifi: nxpwifi: validate tid in the RX reorder-table lookup

 drivers/net/wireless/nxp/nxpwifi/11n_rxreorder.c | 11 ++++++++
 drivers/net/wireless/nxp/nxpwifi/cmdevt.c        | 14 +++++++++++
 drivers/net/wireless/nxp/nxpwifi/scan.c          | 32 +++++++++++++++++++++---
 drivers/net/wireless/nxp/nxpwifi/uap_txrx.c      | 13 +++++++---
 4 files changed, 63 insertions(+), 7 deletions(-)
