Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797853733;
	b=UhKOCcsCiBiTjdMEgUVlWwTl+urPN7n/92vpUqHTyar7A5BXsf2XfzKqau2pe2uD6VV+
	 RJD03wj4Xm+6F0lfxInFufQAWlONWW9y4645z2c0JfXfbbsQ4xwT+Ni00t5kBDOqxbojk
	 pL4gzaEnmKuqhiv6SSjNi+pNGNjKhsaquLB86kFa0k3geEnFlDcHBuEbZ0PDwsvTsw9Vi
	 Bv6m57DLLFTvYWHrcsVM/4I+0DZ53sHqKGNnQRWezOIVQv1UKUwY6t4kUXrkKYHM/b8aE
	 dgTrXwW/+wNeiP78OEczYXrGaEyHMSnd9nkoxEbso+EFssfQzE/mDEbe9XQK/6KPZkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853733;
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
	bh=N/nTrta3FoZQWbKoewRo59TVuxwUFeYWz9wVpMv7Pfo=;
	b=Yl5Ehzod+KXHkcY+xLQssvFXXu/qhBVjsvXPDkrapg3FhQSfFjuSKg0c8n0SPOjxy+Mp
	 FoeDwvXF3xmC7D+2DGCmG/cKY+nVuWBDZmUwHqfGUUV2TkGFnBuq6qlRBupwRqQum5+W0
	 CFO8BR/dtyEbgvDbG+jxq17yi6OHTFgZgh046/hNFoSnUGz+nFVYtSTDX15X5r4G5JvM5
	 nRdrZsCBLZUZjYOzM554DGptaUrhg0PhoUAJPTXZ95qhD2Wbg7tWR6D2/S7Uz1FtF/XF9
	 /EXr9hz1ngHdPaeUGjp3lBQu9VuXvGCTkxGW2bk4kqcdHMBWnpLwFNZitSJ8TZE5p9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=JA3EMI3Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.21
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013021.outbound.protection.outlook.com [52.101.83.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94ADE606A31A
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 11:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94ADE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=JA3EMI3Z
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Iw132Z7ubtoRLlAA0gVsjgmbzbNJKyhBN3jZ9eG/hOSg3HJGFuaoH8HWDSLumY2mnJYLgSvkC6GZPHqRaxQMvlpPGAhEryzs71EBAcjHSGTp/ieaNQClisBJFp836Zx6I/hzi8G0WMxg1KpwQGQLYjUGkspdIy+k+X6uanbjPd8h0+xT3CnYf17MgvHYdctHSphTO2pZyiM2DEnPHRjazOlOw3lOEUWukg1byEEWO3nTmzilmMpm0PkRtAYpMqXdyIv5gvLGGLnPgbQ0AhY2lc2BCDXtqvBIB3Y/SpKno9yGwxEAngw9lh7q1GCK1vBcdaHekmOVU0OODp09L3Lkcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N/nTrta3FoZQWbKoewRo59TVuxwUFeYWz9wVpMv7Pfo=;
 b=hht7v+7fVgA8t9TjMEuluV4Dek+7aKGBfdkP+ZDdncGkS/ccWs/cpOYZttCxQZuViTXFSoSIdpeQufTfCSo8rhpEIzKxQEH/zxuJpv2qnOA8E6W/6sYAJSagiBr0Jy2RkVxbYYNzjBOamGfa3VKsNfi2UquFGK6yHQappx87KSystvHToitdKoAUQsntVwxADEU9/ljGrh7dXMzFWa1aB58z2h+hP6oq9eSUf6Dkp+l7MGSd0o910hb3Zykl+wKF7IP86wyluVw3jus7bfvp6loeAZfuTeRA5utO1Rdy7GdJsZbkT6tqOJ3RHPJD7sJhadYMew/kri1hLvMOHWn4pw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N/nTrta3FoZQWbKoewRo59TVuxwUFeYWz9wVpMv7Pfo=;
 b=JA3EMI3ZsMkKg9xGXgRJpJHBhIef2h7NnzVcDEsJhjQRTNdvLjaDzbKpEYcr9aXtp42jnW9YJ3jQ136+u4tkrK7JperkTCI4MnxuFPPmvYzA1NL07YFrvJqOtlCzh6kCMW+rf/NNZIKrQsZZ7ZxZvvyC2AnyNazyLAOJpD84bFUh8M+ODMjiJ3WCIgyQ+hqMqZ6TP98ic+GwA1herlXi2YbZIPghhaJDFJJ9GFw0bjh2sbOzOCtXgudcFzevD3loJnv9qKtA8FF9pVP/eXa2C7a7HFSfRgWja5RW209hdNTrkSlSnNfmQRPo8cOQmw4er0JsAXNPVROkCmHzJnRPUA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com (2603:10a6:800:1af::22)
 by VI2PR04MB10834.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 11:48:48 +0000
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859]) by VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 11:48:48 +0000
From: jeff.chen_1@oss.nxp.com
To: linux-wireless@vger.kernel.org
Cc: johannes@sipsolutions.net,
	francesco@dolcini.it,
	Jeff Chen <jeff.chen_1@nxp.com>
Subject: [PATCH wireless 0/2] wifi: nxpwifi: fix SDIO card reset issues
Date: Mon, 21 Dec 2026 19:48:09 +0800
Message-Id: <20261221114811.42407-1-jeff.chen_1@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TP0P295CA0011.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:2::17) To VE1PR04MB7280.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7280:EE_|VI2PR04MB10834:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5a1b06e8-eef4-409c-b3a7-80e609802c05
request-id: 516034d0-4588-4d43-80a9-08df5f585fb6
X-MS-Office365-Filtering-Correlation-Id: 516034d0-4588-4d43-80a9-08df5f585fb6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|19092799006|18002099003|10067099003|261021121427099003|261102123227099003|261009223027099003|261021123027099003|261026121527099003|261022075727099003|6133799003|20046099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	BH7oiMVTuLsGcCLawlKsp5pJNvCzb28WZvhy+qM3zuEWBVoQ9jbxvWtnmHuaDKxAIco1kCTDeHbvIQn78HN2TuNH6iibgdVV08eVK5ud8UDktL8UOfgaH5C5c2fL/mi+6RY5wVAb5WJsDYf1gi/T8/Gy0esvGgZK6pX60ecW439xfUbwOVkM7qgoEwZsUG74xqj6Yc0lpAdfC2eP6oWL5rwe4j7QuckQJkh3+Kj8aiEkda9WLZmZJJGTqD+3MJyYi6QGp+J4urXgu2xmH9TdzND/biTFdu3XDstfTOAm4aSuUyLFhs0e2zDs9TTvKSjqoPasdcMr/XpcLhad4411eCx+1oj7IDH0Mnhk+VhQdVrGbDcNGVICsEVO24RyR/yQ6gH1mQFIOKgpz9C/bsodUAWd70pSpcrzCoBA2FwbQD5tRks5wkGzZPudmZIjmO7BAnEVEG68UF3m1SBILBq8DmKnEXbuBggGdxTdUI9YoO0s9HMEPkfGGt+fRmXfgmDKOTr86vnPQ+dPdcaCDcrlbgoukQFU7Ug+1s8vb5uleuqqR43KrLj5gkJcecNPMS9gxgRJ+ihL27YtOft9dQBhNh0KWMEoD92ibOoWl12Jwt6UOQtvebc/a7yuU1BEW8Kgo3dh+cZEfF1tieAGtBcrarxj+lanZcTnrUiG3OL5lMk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(19092799006)(18002099003)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003)(261021123027099003)(261026121527099003)(261022075727099003)(6133799003)(20046099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?vUzfDbxfEcQmoVey5oWlRsiwYWWuIHIdRe7sBize8k9bCj5qOhN48lnA6xp2?=
 =?us-ascii?Q?PO+v7w5vPvw4ly0myrPTEp/ojNb63akq00Kiram6iPkMU+r74Qm7c22TAgXp?=
 =?us-ascii?Q?SbdWhSIKQd6S0TAUMwfo8Gaqer6BjLBxfyhQBl00O6x4wsnQIBhYfX8Ncjy1?=
 =?us-ascii?Q?ONgKOJMs/GqSimyn6sZmsS7WAgScp6B4JsBDCbX6UvZRpr4KpsX8Flx5EtRO?=
 =?us-ascii?Q?mO9cDMloLyV5LGyKUj0Uta4/2IyyVprK/dm+66TcU/Xnqipgg4fh9jwSZxUq?=
 =?us-ascii?Q?6GpL5cEGHWUhSz1PWwyGwx4Bsyv755tjtkPD6glm2g35/RTmy6Rbo5r9ix13?=
 =?us-ascii?Q?yAnfyFp68r1OsQTukrE2I9vsgU8v6IkFMDiThNQiyYKBhlImnnyzEndT8rM0?=
 =?us-ascii?Q?kwsdduj50Hpyn8d8QyAp+TkIVcmMIVXhM/wHBCpDcv6ytXODU5Hn7noKnVo7?=
 =?us-ascii?Q?nsd1GYSWUsROkXrD5b1ZLiGQa1h+5sYG1TL46InpCb3MzVNMBsz3lfYVXn0m?=
 =?us-ascii?Q?9doIVuI9FaXtQv40mA6mSjQ+Cue7Y5Jjmx18Y8S20KJtjsQtsxsfeVMlQq7X?=
 =?us-ascii?Q?OnMdUk63AKpGLHLXka/FxC3p5uoh/egTfDSgvcF4NP9xQ4EHxSopsvv13GGC?=
 =?us-ascii?Q?jZ1mZfE4vWFP0IXPtjhr7EPqnUgd1mSDl3rpKlPQIWClsFxY9LKcI3I7C+8r?=
 =?us-ascii?Q?soa/St9R6lSkawh+1fRtmn7LxHQqIeUaxzzF7SsdVJmZOjXrWdcRcGNtdCSU?=
 =?us-ascii?Q?evAbuAO5Rhd+8cp7BiRZpcC29lj4YK3p2qmRle9cMnbOzD7Cxkk0ywzhY78P?=
 =?us-ascii?Q?67zh9I+uI6BtCVC7k/NAiTYyCXS4RUD6WAy6/exX+lTdBUs8DJlYU30bXVeR?=
 =?us-ascii?Q?+aYuDKbRr45KsDwvaRlXGCV9goBXEnJ61ueDq8ER6P6856hYRVOtYPQYmWUv?=
 =?us-ascii?Q?py3MQFUObVoDZocb0hKMTQUYLOg+MDgQwWZfsbFqjuTsJw2ODVq9Qgvf+oBA?=
 =?us-ascii?Q?YD3Q30yCqPK5hTJs8AwLYJNpVKqVRsiuLItCiMpIhpl+wvb9V8BTPFxDlvhw?=
 =?us-ascii?Q?NMe5fFPpz5BSHwAyBp/rH1QKsQzvcrB1aFbGqQeqjcFEF27/3gEB2X2d0+AG?=
 =?us-ascii?Q?q7f3qYLdX0sLYKaO7CRH6y+Spl81Zz63MrnsmfLWl5hdUyMRUNHlmQPF17MK?=
 =?us-ascii?Q?svPJCmh50uh38BR53mbtYm/raFqR6qHHpPHA5WIZhB0fUoch33HHtHFyF1jk?=
 =?us-ascii?Q?r2YFUkIpnuKAoLsKRchtnomuVDyWNl2RlsDptSFm6Oy9V2xlJGcaraG2S6fg?=
 =?us-ascii?Q?Zwld3tENYgqK6QevB6NRJDvbTmbtJkXa1WmtZV0YozCixgizWTVeLRpbj3Fg?=
 =?us-ascii?Q?tYFNq3VMaXymOlMHcBCC5UgP+xx0jvIaGeaNVuefX0Goc3BeP+XLvKXcivD4?=
 =?us-ascii?Q?UVT8op5eF09fzJoYdHsD8oyxZ5t90mmtCDgmKnj6/m5yFTN1a5KgFhFtdcg9?=
 =?us-ascii?Q?9J0tFTWroZj9IQurTPX21P/ZPmR+Nl26IGJ35LRFXXwvKSJhtIjaquFiIrSL?=
 =?us-ascii?Q?X4XwWQDl1ZfLY8lTfI0LV8qKC3tD33Lz6Kv8ctlA+uxB8+e/l51MFHGi6BGG?=
 =?us-ascii?Q?kXED1SHyznhl/CroioXOw8eryKxWeLthWoqaqJlasBOZ1gmq0n9kJoZJ528P?=
 =?us-ascii?Q?QCrEnxt824k3y/eBJi164R2ugetaYs9lX/VjIhpraP4fSeD73t37UZFpAFpF?=
 =?us-ascii?Q?S48l5FK4h/mzAX3TOuYgDNyxj3H8MyPchNtwMWx/X3Xzqgn5IIgd?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 516034d0-4588-4d43-80a9-08df5f585fb6
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7280.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:48:48.1816
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yqs4ov4mpSB1WWVRB9JHdCVQMMw2FA6IqIxmJjRmy7hkrnMSYAjyY6oUThWuw+OaTT08Wuywc696noEF3b4IDeaqlXSm+QSGJZVpV8I6RNYF+reovQgqQpSD6xW6Kot2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB10834

From: Jeff Chen <jeff.chen_1@nxp.com>

The SDIO card reset, triggered through debugfs or the TX timeout path,
deadlocks because the reset work runs on adapter->workqueue and destroys
that workqueue in nxpwifi_shutdown_sw().

Patch 1 moves the SDIO work to the system workqueue and uses
disable_work_sync() to stop it during removal.

Patch 2 prevents refused work requests from leaving stale bits that
block subsequent requests after resume.

Tested on IW612 SDIO:
- wireless-next: three debugfs resets and rmmod 0.3 seconds after reset.
- Internal Linux 6.6.52 backport on i.MX93: three debugfs resets,
  rmmod during reset, and suspend/resume handling. 


Jeff Chen (2):
  wifi: nxpwifi: fix SDIO card reset deadlock
  wifi: nxpwifi: avoid stale SDIO work bits

 drivers/net/wireless/nxp/nxpwifi/sdio.c | 32 +++++++++++++++----------
 1 file changed, 20 insertions(+), 12 deletions(-)

-- 
2.34.1

