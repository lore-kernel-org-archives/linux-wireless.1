Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798599478;
	b=PyLzx9rGBHzWuS8vkXO4SaN8RN38wk/1YDFiQzhwUTXzgIz7d8ouEMAmcJ4eQKwAu44W
	 lTqh4eG0/BCaWBnnRDklvWoX7FDtt6mvEMg/c7kKOgPs4Li2uwJwfs2z8UFbWwcGaZVF9
	 T4TBZ9lDCWzPKOpy2rrLi/v1kypfVS9Jqsuau+hLNqr3DnpvQ9LvQdCu4RbLXCU3bNLBB
	 ANeQCa5okiQu0uAi93o1sQjS3B89+aZFrJXV93wXghmbUnlF7qac2lfCRllqknss5MLm4
	 YytsOay5Ap6c/iG8sqVkD+mWGq7Hk/f/XIlLXoSIZp3ixhd2tu8h1ZYvz6xXQ5lsMrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798599478;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=T9qP9Cxj4UtyrWt1bL/paJJpEqAJBqSucVukUkDYHxo=;
	b=EKqvyZM1W3dffbV0hugQNoHq+lfJlsbnGIOOXk56ZkfvVVtKx0Q4cNa+8tbz31xLQr31
	 P5NgoKIrtdIgGVOk+UBd4VaGLdrexftDfzJp7UERwEew8jNOyLn30I3GwoyEcczXN3fhi
	 IUV1hpXqEDezGR/lstADyWq0fOxvKrlHIanMwaDi6rEN4Fnl76J4SKH6M5aZ4zqRAs853
	 rcZtVVfahXLvxfLxX54n/rqe8DDtR5X2KOsjCz7PB15ToKJEegr1kLAd+D9C0YfdTUjsh
	 MBt81mSAT9yRSuZjk+pm58va8cT1v9MXcAOcxNJ9wB/yh8V555bQEc3Y2KSRN5uzhJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=eLJcwHyU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.47
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013047.outbound.protection.outlook.com [40.107.162.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7246606A335
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 02:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7246606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=eLJcwHyU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sr9m7h+O7gdqmTjEj/OVG+HAapJHOG+piP0wODVWk+hYTD9xcIdG0Cw8Ha7sGJBYARqPphGlltRjFOEq2T3XCrEusjmXy6vxvmg7w+EijFgCTWBoEXt9LoF8zFhByrCT+7RCrRzpMzjj06U1uGkDvQHZ9speEG40GXJypT2uQVzjST7LICMSh05w9D9okEo8OyoJnjrD06t37t21FDuRRbWCzeswpZlNuQR2Avv6WOjS4JMmTj4ISvv4Wlfh1uVnEtCoG5RJwaInW1iM2rYTlb6+tss2vsYLRXs9OyLDaoEPoJIbLmHDbubkcHfRE4VRT1Q+4OlK+2DDGk5fCVbPOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T9qP9Cxj4UtyrWt1bL/paJJpEqAJBqSucVukUkDYHxo=;
 b=KcvlGsIYUG3aZPEpCSEEICsLzbjcb6CPb7/F4AjHm0xScHeuk4MvwFIptWNT0wU+YgdROR/uEvn5r7B/7Im3OBSijKe46B9+6y0oi/VemZPOVA54crz0x2NUdGifH3LePOMzrMO2Ue3zTGxPxkRL5IkRzSxzcLzG0Ww2cjH8S8rCz5PUAB9rbSOL5jRJMMaZFSiX9pQ/71EO6YaRCxV6/FB5NWmDqXtjOewTi3tD29LoEIAA9No1iy6RCepTRZmVWa2ImZxwu0iwVpCXuYrD0l9RUqZohUs8ABKJDmE7+oCUqjqLBqhkgbaJAsRklBXl/OoGO/+lOEcGfC45SsGa6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T9qP9Cxj4UtyrWt1bL/paJJpEqAJBqSucVukUkDYHxo=;
 b=eLJcwHyUep5vjhpNRCBMT29nDyHohEWLbpL7XDJ88OezbAs/ycDBJ21jOMLuZsoXFszm0/BU7ifQKBeFXlgnFLcjPy3sE4Lwoz/B5TUIOsukKMzSH64Dv94huzxR/uoL047plse5qz7N70wYpDM8ApyVSdKXiWV6TRMZ3j9a5/syaABKf+z92YSksseBe7D7YIDdA1h/M8rGRRYg55UCK9fpKu695+32pY/1YyHeOLinpA1tgxrLpAX+6gDPRfCVqMDhufoFONx8G8GjfOgZmJdcP40IlfFALK3BlZ71nI77O1RKIIBixV6A8JyZJc23kAhSvIVQbck8R1a4nEbJJg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com (2603:10a6:800:1af::22)
 by PA4PR04MB7614.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 30 Dec
 2026 02:57:52 +0000
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859]) by VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 02:57:52 +0000
From: jeff.chen_1@oss.nxp.com
To: linux-wireless@vger.kernel.org
Cc: johannes@sipsolutions.net,
	francesco@dolcini.it,
	Jeff Chen <jeff.chen_1@nxp.com>
Subject: [PATCH wireless-next 1/2] wifi: nxpwifi: add firmware TRPC command support
Date: Wed, 30 Dec 2026 10:57:19 +0800
Message-Id: <20261230025720.1122573-2-jeff.chen_1@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230025720.1122573-1-jeff.chen_1@oss.nxp.com>
References: <20261230025720.1122573-1-jeff.chen_1@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TPYP295CA0024.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:a::13) To VE1PR04MB7280.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7280:EE_|PA4PR04MB7614:EE_
X-MS-PublicTrafficType: Email
client-request-id: ecab361f-f91e-4287-a8b3-1b5bc630b24c
request-id: 13b31e76-a6dc-4472-f261-08df6620b1e2
X-MS-Office365-Filtering-Correlation-Id: 13b31e76-a6dc-4472-f261-08df6620b1e2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|376014|23010399003|19092799006|366016|1800799024|11063799006|56012099006|6133799003|18002099003|22082099003|261022115727099003|261022113327099003|261022105027099003|261009221227099003|261102123227099003|261028144727099003|261022075727099003|261009223027099003|261021133027099003|261021123027099003|261021121427099003|261021135927099003|261021130227099003|261026140227099003|261026135527099003|261026121527099003|261026130827099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Dj90XtYVvZa0hQsfu9Fpe/0D4quqpZEUuDTlUwVNz5aZhoYb3kKNaj0ohlA2RJTOimD1I9zKffrhJfj30UFrefusrPP+IaKhwcUoeKkR0i7hUv3zKdo1ggbD6CjAo40tuyqQvMI4uI4kQEklpTZY3HrMhjcrruZQPaT2X6OYHI/04PKqgb3ksQF5AaYU/xpm3QW5ou/LulZKfLoMRjce4q6vpM8DmE7gj9VcW4AspdT+zScDdswlHOola69evKmGPw8/7S7JR8qEMnIVmZt7Hu+Q1HnvJWPkh+x1ebwj0qJzg6ZhYpulvb0UAqQoHz8BdD+eQx5xbTS2c7cUI+UwMr4fFs7ZEQBoZj8oBv/J3Ab/TAFhL6pCKWlnBEo/glUWOL3vB8lgJLxWHd5KpnRMBFEIv0zD0AYqx6kle/35ZTvz6uUstBdwdT1G6urr7ab1xJnP6ONOcPORSeXulErcpiNhNs6c+FbsjGm8TqNdUze9yfSVWUujidWtCDFA4OqG4cVUrf8Q0CSVU2SF31QpM5jWGpzUmsvSanVxI2IjjyYs+PYuHkczpFcB6EMIpxT3AJpsqNTjwPvZl8IdYY9KP+6tFFRc/gRiMhecy7xbKry4J2Mg1gjJ4gVpUexAR1Js3yFO2/5oBTWiQ5nYuiL2TJI4qqLPb491iw1Aw0K3tEg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(23010399003)(19092799006)(366016)(1800799024)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261022115727099003)(261022113327099003)(261022105027099003)(261009221227099003)(261102123227099003)(261028144727099003)(261022075727099003)(261009223027099003)(261021133027099003)(261021123027099003)(261021121427099003)(261021135927099003)(261021130227099003)(261026140227099003)(261026135527099003)(261026121527099003)(261026130827099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?OIsSu4cgz2lWd3JE3UGnDT90BcENM6jOqm28hT9HnHUbQvr9KK1Ga4aU30al?=
 =?us-ascii?Q?j1zluVsAjMbcLpl8COx6xupBcIeKH4sT1Wy0uH9VXvCLuXvWuni7RRaJEKuW?=
 =?us-ascii?Q?yW+JQbxltHlljwyAcVF2sAq4HkaezoWBcvsr1pyeFJmEcr/MXK08wmJDk8oX?=
 =?us-ascii?Q?NT94YTAd4GepFxxAe3/53lEalqwl08wLi7hZBoMlwJ5Z1hLhThLrPyzls+D6?=
 =?us-ascii?Q?ZJpI1vtpi9c73Q4tUZmmFmeUrKvusX0sFu6OQCqeGqXZ4iDMImmjq8KmSibx?=
 =?us-ascii?Q?S4JPEOkR5hclRTChTZYWVKoLmIYTZOZUBPJtsEAXKUTb2SRsA4GzEdTht0us?=
 =?us-ascii?Q?CI7Dw7bCKX20hhyUKJhsKJDmeZ8Uywc9BKQwmRwlfyJUCK/AF3wICW66T9OD?=
 =?us-ascii?Q?IZo43KnaBMaiqXK7zORgy3cNTUAUtp9RmUIGK/qy3BcwOUuL+IqU4XYmsQx1?=
 =?us-ascii?Q?/XmrYtheqKpNF8JNlX4QoAUUhV+6q20QfGdLKPwya8sNLkD3gHWKgKGhcr1+?=
 =?us-ascii?Q?npE1kHThvz2PlEt/XOlC4fNNLSqwErMrmGWS+iPsY2DcvJsSAQ32XjvmdD1m?=
 =?us-ascii?Q?vibQuGn7DY6AYkJ6M3PvjxVRyRRJanxU0LUvllJwbUY8uhJ0cOYew7gvRZxW?=
 =?us-ascii?Q?5CfMFZyye164Jg5zIpx+A4CsRHZbUx5FhgX5c0HyOpqo6wN8QEdmYPRLFF0P?=
 =?us-ascii?Q?IRGTeKCtSSqJ+UGsIcrQgZwoqbJRzqbC342a1ZSxluK/jiWPDuN/F3guX8h+?=
 =?us-ascii?Q?CFpoOaYVZsiul+kjHzkLAjSGliDHR9nJiBUlhGeDKAgoLcdo6ZdKKMaMwbYr?=
 =?us-ascii?Q?YnWuxkuGVyLIhXpWohbHcO7DheH2zOeqV+zIorzDBaOu5C29g5YzmATcbc6H?=
 =?us-ascii?Q?jgtfOhq0xHHTAZvNRd8RS7xUSy0f2WnT4NB3KuWTSGwZcJiNKKkmbRbHaCte?=
 =?us-ascii?Q?PmI0GPIR+/DKlYGEu+1FUP3XnnRMvmH0+ZBMeGK07LmkMhLqTZr87LPsYwZ7?=
 =?us-ascii?Q?ycPXdxkX7+OekquWPjG0K6GtJY1CZRPwO1GXkmqjjAeqvahDEI9luoKSS0te?=
 =?us-ascii?Q?baTij5vialnhWF2KbtYxXdFIAhxiggiPbLFEz1VHrnJPtl7D5+zp8E+q76XZ?=
 =?us-ascii?Q?2wDwl9ELwxnEb/QEjZV9mJfUkdWEtiPfAXw62vB3TFRW+PYrC8n4YaDEtQY5?=
 =?us-ascii?Q?gh3ah+ai1ixLmF4amZQFgBronW9kUe7pdIj+UvVHqkZ9K8OeG9Vzu3CHQx5V?=
 =?us-ascii?Q?I/GSCE9vAAltPshbDvm/Yid378+dj9UwuuSBscSzbRjZ2RiEYV9sUHdr1HkD?=
 =?us-ascii?Q?TFsKiRNsV+DomtjG2GYC4mIKmmVMQyHUbJXAwmBxp2IWHx2AwlZdZ1/Rl5v2?=
 =?us-ascii?Q?RjvymD563VKfIJN+dOjisOKx8yvz1T4siNgiLYKH3vQS4wDIAcy5VYzgNNsX?=
 =?us-ascii?Q?sol1geUwQqUBfwNvs8EpQ+dTZ9WjYTtmpAiNgucY2WPEKogPErxvTkXq2tjJ?=
 =?us-ascii?Q?4S/q4APH7O5L2nexModrb2MdsnTdSvak/ivoVUeWKvQUXW2TiozYL6MAImyO?=
 =?us-ascii?Q?XoMLy7F2i0pQAxGTJqw3Y0/QFd+WeS1f8/F2okmffvxFN8bAI8NznS5LQzTb?=
 =?us-ascii?Q?w10cp4xV2FUZk7n7eCPAF0F+Za0yrXaTjoVO0tX5wbOlH4T7ZhEJ3rGDULbS?=
 =?us-ascii?Q?2VuU4ugROohOUiq4ZK7yFFSOhPF8reyG7sVW6XEp7iC4ELxcosz5pvYxSj+E?=
 =?us-ascii?Q?mDq/Nee2e56aNk6lAE9+4CcbKq91a8xDSLmRZeEpen3/R3TABDLT?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 13b31e76-a6dc-4472-f261-08df6620b1e2
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7280.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 02:57:52.3074
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9iCkPcbc/tNh/0TcFXNl4CW6VItZBcGR/vraoxT9R/7cLpmFrwuR2S+zxYRSYel02NsuznCDUbXZxjGQpbed0xcc9QKwOn7vsETQXbkOa8g9jMnb3Yu4b03E2jLhM/LS
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB7614

From: Jeff Chen <jeff.chen_1@nxp.com>

Add support for the firmware Channel TRPC Configuration command,
which allows reading and updating TX power limits for individual
sub-bands.

Implement command preparation and response handling for GET and
SET operations.

Signed-off-by: Jeff Chen <jeff.chen_1@nxp.com>
---
 drivers/net/wireless/nxp/nxpwifi/cfg.h     | 10 ++++
 drivers/net/wireless/nxp/nxpwifi/fw.h      |  8 +++
 drivers/net/wireless/nxp/nxpwifi/main.h    |  2 +
 drivers/net/wireless/nxp/nxpwifi/sta_cfg.c |  8 +++
 drivers/net/wireless/nxp/nxpwifi/sta_cmd.c | 67 ++++++++++++++++++++++
 5 files changed, 95 insertions(+)

diff --git a/drivers/net/wireless/nxp/nxpwifi/cfg.h b/drivers/net/wireless/nxp/nxpwifi/cfg.h
index a0ec6ba381c0..745dc1b7d7c1 100644
--- a/drivers/net/wireless/nxp/nxpwifi/cfg.h
+++ b/drivers/net/wireless/nxp/nxpwifi/cfg.h
@@ -758,6 +758,16 @@ struct nxpwifi_ds_coalesce_cfg {
 	struct nxpwifi_coalesce_rule rule[NXPWIFI_COALESCE_MAX_RULES];
 };
 
+/* Host-side helper for the channel TRPC command. */
+struct nxpwifi_ds_chan_trpc_cfg {
+	u32 len;
+	u16 action;
+	u16 subband;
+	u8 tlvbuffer[];
+};
+
+#define NXPWIFI_MAX_TRPC_BUF (4 * 1024)
+
 struct nxpwifi_11ax_he_cap_cfg {
 	u16 id;
 	u16 len;
diff --git a/drivers/net/wireless/nxp/nxpwifi/fw.h b/drivers/net/wireless/nxp/nxpwifi/fw.h
index 544a1b6ea58a..b9cbf631bc9e 100644
--- a/drivers/net/wireless/nxp/nxpwifi/fw.h
+++ b/drivers/net/wireless/nxp/nxpwifi/fw.h
@@ -390,6 +390,7 @@ enum NXPWIFI_802_11_PRIVACY_FILTER {
 #define HOST_CMD_CAU_REG_ACCESS                    0x00ed
 #define HOST_CMD_SET_BSS_MODE                      0x00f7
 #define HOST_CMD_PCIE_DESC_DETAILS                 0x00fa
+#define HOST_CMD_CHAN_TRPC_CONFIG                  0x00fb
 #define HOST_CMD_802_11_NET_MONITOR                0x0102
 #define HOST_CMD_802_11_SCAN_EXT                   0x0107
 #define HOST_CMD_COALESCE_CFG                      0x010a
@@ -2511,6 +2512,12 @@ struct host_cmd_ds_mfg_cmd {
 	} param;
 } __packed;
 
+struct host_cmd_chan_trpc_cfg {
+	__le16 action;
+	__le16 subband;
+	u8 tlvbuffer[];
+} __packed;
+
 struct host_cmd_ds_command {
 	__le16 command;
 	__le16 size;
@@ -2588,6 +2595,7 @@ struct host_cmd_ds_command {
 		struct host_cmd_twt_cfg twt_cfg;
 		struct host_cmd_ds_p2p_mode_cfg mode_cfg;
 		struct host_cmd_ds_mfg_cmd mfg_cmd;
+		struct host_cmd_chan_trpc_cfg ch_trpc_cfg;
 	} params;
 } __packed;
 
diff --git a/drivers/net/wireless/nxp/nxpwifi/main.h b/drivers/net/wireless/nxp/nxpwifi/main.h
index db215d87c90a..9c151a9985b7 100644
--- a/drivers/net/wireless/nxp/nxpwifi/main.h
+++ b/drivers/net/wireless/nxp/nxpwifi/main.h
@@ -1418,6 +1418,8 @@ int nxpwifi_get_wakeup_reason(struct nxpwifi_private *priv, u16 action,
 			      struct nxpwifi_ds_wakeup_reason *wakeup_reason);
 int nxpwifi_get_chan_info(struct nxpwifi_private *priv,
 			  struct nxpwifi_channel_band *channel_band);
+int nxpwifi_chan_trpc_cfg(struct nxpwifi_private *priv, int cmd_type,
+			  struct nxpwifi_ds_chan_trpc_cfg *ch_trpc);
 void nxpwifi_coex_ampdu_rxwinsize(struct nxpwifi_adapter *adapter);
 void nxpwifi_11n_delba(struct nxpwifi_private *priv, int tid);
 int nxpwifi_send_domain_info_cmd_fw(struct wiphy *wiphy, enum nl80211_band band);
diff --git a/drivers/net/wireless/nxp/nxpwifi/sta_cfg.c b/drivers/net/wireless/nxp/nxpwifi/sta_cfg.c
index 56cf63fbf7fe..650de6156912 100644
--- a/drivers/net/wireless/nxp/nxpwifi/sta_cfg.c
+++ b/drivers/net/wireless/nxp/nxpwifi/sta_cfg.c
@@ -1175,3 +1175,11 @@ int nxpwifi_get_chan_info(struct nxpwifi_private *priv,
 				HOST_ACT_GEN_GET, 0, channel_band,
 				NXPWIFI_SYNC_CMD);
 }
+
+int nxpwifi_chan_trpc_cfg(struct nxpwifi_private *priv, int cmd_type,
+			  struct nxpwifi_ds_chan_trpc_cfg *ch_trpc)
+{
+	return nxpwifi_send_cmd(priv, HOST_CMD_CHAN_TRPC_CONFIG,
+				ch_trpc->action, 0, ch_trpc,
+				cmd_type == NXPWIFI_SYNC_CMD);
+}
diff --git a/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c b/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c
index f1e413ea937c..009e2b2a9545 100644
--- a/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c
+++ b/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c
@@ -3272,6 +3272,70 @@ nxpwifi_ret_sta_mfg_cmd(struct nxpwifi_private *priv,
 	return 0;
 }
 
+static int nxpwifi_cmd_chan_trpc_cfg(struct nxpwifi_private *priv,
+				     struct host_cmd_ds_command *cmd,
+				     u16 cmd_no, void *data_buf, u16 cmd_action,
+				     u32 cmd_type)
+{
+	struct host_cmd_chan_trpc_cfg *chan_trpc_cfg = &cmd->params.ch_trpc_cfg;
+	struct nxpwifi_ds_chan_trpc_cfg *usr_chan_trpc_cfg =
+		(struct nxpwifi_ds_chan_trpc_cfg *)data_buf;
+	u32 hdr_len = sizeof(chan_trpc_cfg->action) +
+		      sizeof(chan_trpc_cfg->subband);
+
+	/* usr_chan_trpc_cfg->len covers action, subband, and TRPC data.
+	 * The command, header included, must fit in the command buffer.
+	 */
+	if (usr_chan_trpc_cfg->len < hdr_len ||
+	    usr_chan_trpc_cfg->len > NXPWIFI_SIZE_OF_CMD_BUFFER - S_DS_GEN)
+		return -EINVAL;
+
+	cmd->command = cpu_to_le16(cmd_no);
+	cmd->size = cpu_to_le16(S_DS_GEN + usr_chan_trpc_cfg->len);
+
+	memcpy(chan_trpc_cfg, &usr_chan_trpc_cfg->action,
+	       usr_chan_trpc_cfg->len);
+
+	return 0;
+}
+
+static int nxpwifi_ret_chan_trpc_cfg(struct nxpwifi_private *priv,
+				     struct host_cmd_ds_command *resp,
+				     u16 cmdresp_no, void *data_buf)
+{
+	struct host_cmd_chan_trpc_cfg *chan_trpc_cfg =
+		&resp->params.ch_trpc_cfg;
+	struct nxpwifi_ds_chan_trpc_cfg *usr_chan_trpc_cfg =
+		(struct nxpwifi_ds_chan_trpc_cfg *)data_buf;
+
+	if (le16_to_cpu(chan_trpc_cfg->action) == HOST_ACT_GEN_GET) {
+		u16 resp_size = le16_to_cpu(resp->size);
+		u16 resp_len;
+
+		if (resp_size < S_DS_GEN)
+			return -EINVAL;
+
+		resp_len = resp_size - S_DS_GEN;
+		/* The firmware response contains action, subband, and TRPC
+		 * data. Validate that the payload length is within bounds.
+		 */
+		if (resp_len < sizeof(chan_trpc_cfg->action) +
+			       sizeof(chan_trpc_cfg->subband) ||
+		    resp_len > sizeof(chan_trpc_cfg->action) +
+			       sizeof(chan_trpc_cfg->subband) +
+			       NXPWIFI_MAX_TRPC_BUF) {
+			nxpwifi_dbg(priv->adapter, ERROR,
+				    "chan_trpc bad resp len: %u\n", resp_len);
+			return -EINVAL;
+		}
+
+		usr_chan_trpc_cfg->len = resp_len;
+		memcpy(&usr_chan_trpc_cfg->action, chan_trpc_cfg, resp_len);
+	}
+
+	return 0;
+}
+
 static const struct nxpwifi_cmd_entry cmd_table_sta[] = {
 	{.cmd_no = HOST_CMD_GET_HW_SPEC,
 	.prepare_cmd = nxpwifi_cmd_sta_get_hw_spec,
@@ -3462,6 +3526,9 @@ static const struct nxpwifi_cmd_entry cmd_table_sta[] = {
 	{.cmd_no = HOST_CMD_MFG_COMMAND,
 	.prepare_cmd = nxpwifi_cmd_sta_mfg_cmd,
 	.cmd_resp = nxpwifi_ret_sta_mfg_cmd},
+	{.cmd_no = HOST_CMD_CHAN_TRPC_CONFIG,
+	.prepare_cmd = nxpwifi_cmd_chan_trpc_cfg,
+	.cmd_resp = nxpwifi_ret_chan_trpc_cfg},
 };
 
 /*
-- 
2.34.1

