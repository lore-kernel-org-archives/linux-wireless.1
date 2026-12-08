Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765641;
	b=lPkq0mAL53GZkzN8xVWFOE+blTN+ftYBUF6i3ALIs/dW9kixEXxcow1uWPEbfoPVMrbC
	 n9a9DX79XrOP0J77k+BSNIFDr1p575GfeyUkduXdvvvYDlMSmmhooixX7Dh41SLpBYMOe
	 2NU9r8+ua4mRPCJiY57nTVMxccNX6Hw0TXsGUirexLvajCdinUdwdOkkDOT483Weh9Qx5
	 GA2xpK/+nNMqptOHHwx3qFtVaM38dDxbK3sd1k7inkC9sCuwmKu8KCmt+QI6WDggIYd3Q
	 S590UKZc7kxL8Q5oWUYXBglHM2efxrf2Mi0rMWAH51vDrKRxf8AMuICKOSZE5u581Zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765641;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:X-CLAM-Verdict:X-CLAM-Score:X-CLAM-Description:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=7Jy5EgONWjzLtDL1MWb20jxjA/TxVlkf5njiR7QIHn8=;
	b=EwCkbLia2S06Q9IqThUpDPcwwR7zB/SPqB0gNnB6qEDNDyN/vSvW5G5OLyHbmfIjF/TR
	 m9K6gSGQ8qWEnkf/itjIJAHaayHSYFL5tLlIrm1fNb01aEwE+jnjzanA2aIfObR9zkfjU
	 JFndaH4dPZe7gLaM9fSXkakzVb9r/tDlVQ3YOla8eEvyEpNd4nj/ZSF29wqTgK/uefJws
	 vfGOB1kYFhcmSZx13HqF+f5Oqt/2ruwlleOUaVc3d2ms1ASK+AWd2xqQvPcEdA1Ys7DR1
	 JGhRMM7a6zbkIVTfaQvUActh4TkaiRtRqu6akwkx+943kgsb39HBVqy49SKvtNWnl5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=philips.com;
	spf=pass smtp.mailfrom=bbl.ms.philips.com;
	dkim=pass header.d=philips.com header.i=@philips.com header.a=rsa-sha256 header.s=selector1 header.b=HnNst8CH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.11
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013011.outbound.protection.outlook.com [52.101.72.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C6C3606A338
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 21:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C6C3606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=philips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bbl.ms.philips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=philips.com header.i=@philips.com header.a=rsa-sha256 header.s=selector1 header.b=HnNst8CH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fLGayvy2NfE+FkkDooyZRizfhGryJSxo263W14LtppVHkKoBMCnF6Ng6v8AB9BAHTfVxX5w5SzvxSxRVpVL+fIq5whMUtCmZi0tsmG3F3SQtI/YyaRfeRmlEcVGx4I4CpK9vT3/UjIkbKAz6KcIXVZ5/YZJF6XI6ovTjl5+GDO2FpIgMAej2172raCh5zcMA+Nd7Qk2chcIYQpnTTq+FyApM00xGPNWYC1K1dI99oQaglFaGiesgYGi3S2wRdo/JEzTzjfQegkGkDeyePpCZn6frCtof4WOu301HQB28L84Il7sqPP9i9II4NQSzVD/vxRRM1lOLX41SxBzIbogCAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7Jy5EgONWjzLtDL1MWb20jxjA/TxVlkf5njiR7QIHn8=;
 b=zK/v4/DLWUeaceH+Y2rAyOnSxmdz+nhDPpUtGKQib1n+VoQ7n9PbQ8AJp+spS6vMx9307SJtoI6FvT/SRgbI0QMBKGykI0LTMsHUfu9d2ePv1kMQoDFI5WcsjYZGyQn4hMzTyyIkVVuMnITY5n43OzvCvS3PwYxttTSYdEpH6amF41p+H52vjkWgaXCPM8Hhx+pHQ5PJRQyPEeA0lSbJMPPkY7EfrNakwi/KfCr4MLujek6WRj5fmO/Ntupl++M3myQx/BiRwiglGo/25tQ0B6bQnZaJbkDJ1ZhpbI8XpWTF9Av3e9uxLS23MmWcmYitTyDeTRxImIrDHZq9qqq0fg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 3.248.88.141) smtp.rcpttodomain=vger.kernel.org
 smtp.mailfrom=bbl.ms.philips.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=philips.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=philips.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7Jy5EgONWjzLtDL1MWb20jxjA/TxVlkf5njiR7QIHn8=;
 b=HnNst8CHPn19nOZrjiA/nON8Zshg+TfhCBO3BfrPaewq8zHgFIsoOsSkhjahhs6D9xUSGAlc3dxJfnazwT1la34S+H3AeNeHRyZYNQnsFlcFWaKlLy1geEzWU8X9PXXVi1Nw3RpfV6aeaXUMuLyB4jo7yZxSgnsXSMsBnYSv0yo=
Received: from DUZPR01CA0098.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bb::29) by AM0PR10MB3170.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:208:180::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 21:33:56 +0000
Received: from DB1PEPF000509FF.eurprd03.prod.outlook.com
 (2603:10a6:10:4bb:cafe::85) by DUZPR01CA0098.outlook.office365.com
 (2603:10a6:10:4bb::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue, 8
 Dec 2026 21:33:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 3.248.88.141) smtp.mailfrom=bbl.ms.philips.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none header.from=philips.com;
Received-SPF: Pass (protection.outlook.com: domain of bbl.ms.philips.com
 designates 3.248.88.141 as permitted sender) receiver=protection.outlook.com;
 client-ip=3.248.88.141; helo=ext-eur1.smtp.philips.com; pr=C
Received: from ext-eur1.smtp.philips.com (3.248.88.141) by
 DB1PEPF000509FF.mail.protection.outlook.com (10.167.242.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 21:33:54 +0000
Received: from smtprelay-eur1.philips.com ([130.138.84.184])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 256/256 bits)
	(Client did not present a certificate)
	by ext-eur1.smtp.philips.com with ESMTPS
	id anoix8qWKf0UDb2osx6W9V; Tue, 08 Dec 2026 22:33:54 +0100
Received: from mail.bbl.ms.philips.com ([130.143.87.230])
	by smtprelay-eur1.philips.com with ESMTP
	id b2osxpDuCbtn9b2osxioeK; Tue, 08 Dec 2026 22:33:54 +0100
X-CLAM-Verdict: legit
X-CLAM-Score: ??
X-CLAM-Description: ??
Received: from bbl2xvg1.bbl.ms.philips.com (bbl2xvg1.bbl.ms.philips.com [130.143.220.100])
	by mail.bbl.ms.philips.com (Postfix) with ESMTP id 5473B1800B5;
	Tue,  8 Dec 2026 22:33:54 +0100 (CET)
Received: by bbl2xvg1.bbl.ms.philips.com (Postfix, from userid 2884)
	id 4D5A2FE0207; Tue,  8 Dec 2026 22:33:54 +0100 (CET)
From: Vishal Gupta <vishal.gupta_1@philips.com>
To: linux-wireless@vger.kernel.org,
	jeff.chen_1@nxp.com
Cc: francesco@dolcini.it,
	johannes@sipsolutions.net,
	kees+treewide@kernel.org,
	linux-kernel@vger.kernel.org,
	Vishal Gupta <vishal.gupta_1@philips.com>
Subject: [PATCH 1/1] wifi: nxpwifi: fix use-after-free when saving current beacon fails
Date: Tue,  8 Dec 2026 22:33:51 +0100
Message-ID: <20261208213351.3620596-1-vishal.gupta_1@philips.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509FF:EE_|AM0PR10MB3170:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: c73e14c3-70d2-4201-de49-08df5572f5c9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|23010399003|376014|18002099003|261026121527099003|56012099006|10067099003|261102123227099003|261021135927099003|261026140227099003|261026135527099003|261026130827099003|261028144727099003|261021133027099003|261022113327099003|261021130227099003|261021121427099003|261022075727099003|261021123027099003|261022105027099003|261022115727099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	1OvQqfrQv+tMzV+BffvglIS2VI+jSqNvc8357+wxhQLRZnao4dlDDNEN9O03Y7BAkPFWx67CHWmPmAb8tQDfiA8mr8eE+XG8suCU5LLtTr/Z0B4faNhJiHXhFaTiYX0Pq09By2wa2jqijIUnL7J2uTTWK4Rv1A/sg2sd5HLjU65hzH4RtKey9kNKFzqr5HqW7Z455qt/dDJNZ4EHM/8pvhFJT79Q7qdYgFYPyFsW1mBAKlCcV0ggPPI2Zrxi9FWHN+1/DYDoelx5Qfj0p9Xo/DCWYXVObyosIojW7gmxwGTlWqDSpVm95Glb4xhm3kStnkJ6Qb/yby6QIJn8fq7trxtJECB9+q68Z7ITmt/BJnRERgdLwZnO6gfAoPTvD8bM22VtyPeoknZawZjSMY+NSfTcQqoVHa2yFnbFSrR/uqxnneiEoI28snubYqm1hOABR9CM/4igheF5Z3UiN+tGVgYJBGxhvwWSko+QnqyMy2IYGFJJr35/SSZD+KPMNRlfEIJoagBCrrAEOqDCy7EWwZ8KK589lGsZPQQNCixTxYcDl583FT1Y19/fjwnvEQ7l2DWALY+51jistfxnl3bvEwXtRsZ8+henLxbr25GHbNMav+PhaENCVUfq4eUzlZiWWSTdPO/EpF6InrsngWk77uz/fB2mzOMeFKynKEt/EMmO1CSIdIa25DNsFlaq7X3n82n0MsR2yrVUYXDzHRYsmw==
X-Forefront-Antispam-Report:
	CIP:3.248.88.141;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ext-eur1.smtp.philips.com;PTR:ext-eur1.smtp.philips.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(376014)(18002099003)(261026121527099003)(56012099006)(10067099003)(261102123227099003)(261021135927099003)(261026140227099003)(261026135527099003)(261026130827099003)(261028144727099003)(261021133027099003)(261022113327099003)(261021130227099003)(261021121427099003)(261022075727099003)(261021123027099003)(261022105027099003)(261022115727099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	YA7i/VHPfoUueBZGm3SYIUuO2htl6B1K3vC98OZ1sueBj7CLAD4LYRtsu1Tc2HcK+ZOZEyIoM1GKA+J59zaSNH3CsmtDlVCY3mkw3WssTLTwgB1AAEHruxmMJnvNtO3w8pVEwqaGvjlKbp7Xh/Kki8QifWQiDjxewtE26s8VOvd9JSpvZV4N7i/Dz8WR4zV2c18s64MZ8YNhXB2hs+WvPUDXhIrqFx+epPoKJhLj8z+Ip0ovKj2BTvouzZUjDZnTIfgF2YDyQ1HgYJEx0yWdFemP6N9TCR3G3S0g0cnmHzbg6PJJOfh584bKc/eJH+55CQBaCTVUw0IBivNWsF12vH5Cpn6a0lEElWtDzejEvcXEZmIPRf+dodIwfzYBvdOSDXtlYhaqUON/HNHrVaeN9oROuiZWOTc3NpE1mf6QvwXF2zbAbFhFBe1Bbtp9IBjH
X-OriginatorOrg: philips.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 21:33:54.8111
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c73e14c3-70d2-4201-de49-08df5572f5c9
X-MS-Exchange-CrossTenant-Id: 1a407a2d-7675-4d17-8692-b3ac285306e4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1a407a2d-7675-4d17-8692-b3ac285306e4;Ip=[3.248.88.141];Helo=[ext-eur1.smtp.philips.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509FF.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR10MB3170

nxpwifi_update_curr_bss_params() copies the freshly built BSS descriptor
into priv->curr_bss_params.bss_descriptor and then calls
nxpwifi_save_curr_bcn() to move the beacon IEs into priv->curr_bcn_buf.
The descriptor's beacon_buf and its bcn_*_ie/oper_mode pointers still
reference the temporary buffer allocated by nxpwifi_fill_new_bss_desc(),
which the caller frees right after.

If the kmalloc() in nxpwifi_save_curr_bcn() fails, the function returns
before repointing beacon_buf and the IE pointers, so the current BSS
descriptor is left pointing at memory that is then freed. Later users of
those pointers read freed memory. The same happens for the call from
nxpwifi_ret_802_11_associate(), whose attempted_bss_desc beacon buffer is
freed by the caller once the synchronous association command returns.

On allocation failure, clear beacon_buf, beacon_buf_size and every IE
pointer in the current BSS descriptor, reset curr_bcn_size, and return
-ENOMEM. Make nxpwifi_save_curr_bcn() return int and propagate the error
from nxpwifi_update_curr_bss_params().

Signed-off-by: Vishal Gupta <vishal.gupta_1@philips.com>
---
 drivers/net/wireless/nxp/nxpwifi/main.h |  2 +-
 drivers/net/wireless/nxp/nxpwifi/scan.c | 32 +++++++++++++++++++++----
 2 files changed, 28 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/nxp/nxpwifi/main.h b/drivers/net/wireless/nxp/nxpwifi/main.h
index b25a6a4f29365..fb9636be1f36a 100644
--- a/drivers/net/wireless/nxp/nxpwifi/main.h
+++ b/drivers/net/wireless/nxp/nxpwifi/main.h
@@ -1084,7 +1084,7 @@ u32 nxpwifi_get_supported_rates(struct nxpwifi_private *priv, u8 *rates);
 u32 nxpwifi_get_rates_from_cfg80211(struct nxpwifi_private *priv,
 				    u8 *rates, u8 radio_type);
 u8 nxpwifi_is_rate_auto(struct nxpwifi_private *priv);
-void nxpwifi_save_curr_bcn(struct nxpwifi_private *priv);
+int nxpwifi_save_curr_bcn(struct nxpwifi_private *priv);
 void nxpwifi_free_curr_bcn(struct nxpwifi_private *priv);
 int nxpwifi_is_command_pending(struct nxpwifi_adapter *adapter);
 void nxpwifi_init_priv_params(struct nxpwifi_private *priv,
diff --git a/drivers/net/wireless/nxp/nxpwifi/scan.c b/drivers/net/wireless/nxp/nxpwifi/scan.c
index 4eeba6700aa72..e1f7438fceb1a 100644
--- a/drivers/net/wireless/nxp/nxpwifi/scan.c
+++ b/drivers/net/wireless/nxp/nxpwifi/scan.c
@@ -1547,7 +1547,7 @@ static int nxpwifi_update_curr_bss_params(struct nxpwifi_private *priv,
 	       sizeof(priv->curr_bss_params.bss_descriptor));
 
 	/* beacon_ie will be copied to its own buffer in nxpwifi_save_curr_bcn(). */
-	nxpwifi_save_curr_bcn(priv);
+	ret = nxpwifi_save_curr_bcn(priv);
 	spin_unlock_bh(&priv->curr_bcn_buf_lock);
 
 done:
@@ -2642,14 +2642,14 @@ nxpwifi_cmd_append_vsie_tlv(struct nxpwifi_private *priv,
  *  - the SSID was not found in the latest scan, or
  *  - the SSID was the last entry in the scan table and was overwritten.
  */
-void
+int
 nxpwifi_save_curr_bcn(struct nxpwifi_private *priv)
 {
 	struct nxpwifi_bssdescriptor *curr_bss =
 		&priv->curr_bss_params.bss_descriptor;
 
 	if (!curr_bss->beacon_buf_size)
-		return;
+		return 0;
 
 	/* allocate beacon buffer at 1st time; or if it's size has changed */
 	if (!priv->curr_bcn_buf ||
@@ -2659,8 +2659,28 @@ nxpwifi_save_curr_bcn(struct nxpwifi_private *priv)
 		kfree(priv->curr_bcn_buf);
 		priv->curr_bcn_buf = kmalloc(curr_bss->beacon_buf_size,
 					     GFP_ATOMIC);
-		if (!priv->curr_bcn_buf)
-			return;
+		if (!priv->curr_bcn_buf) {
+			/*
+			 * The caller may free the buffer these pointers
+			 * reference, so don't leave them dangling.
+			 */
+			priv->curr_bcn_size = 0;
+			curr_bss->beacon_buf = NULL;
+			curr_bss->beacon_buf_size = 0;
+			curr_bss->bcn_wpa_ie = NULL;
+			curr_bss->bcn_rsn_ie = NULL;
+			curr_bss->bcn_rsnx_ie = NULL;
+			curr_bss->bcn_ht_cap = NULL;
+			curr_bss->bcn_ht_oper = NULL;
+			curr_bss->bcn_vht_cap = NULL;
+			curr_bss->bcn_vht_oper = NULL;
+			curr_bss->bcn_he_cap = NULL;
+			curr_bss->bcn_he_oper = NULL;
+			curr_bss->bcn_bss_co_2040 = NULL;
+			curr_bss->bcn_ext_cap = NULL;
+			curr_bss->oper_mode = NULL;
+			return -ENOMEM;
+		}
 	}
 
 	memcpy(priv->curr_bcn_buf, curr_bss->beacon_buf,
@@ -2720,6 +2740,8 @@ nxpwifi_save_curr_bcn(struct nxpwifi_private *priv)
 	if (curr_bss->oper_mode)
 		curr_bss->oper_mode = (void *)(curr_bss->beacon_buf +
 					       curr_bss->oper_mode_offset);
+
+	return 0;
 }
 
 /* Free the beacon buffer in the current BSS descriptor. */
-- 
2.43.0

