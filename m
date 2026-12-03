Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329603;
	b=eYaogKpjUDlWniH1EZdXCb/cqf7h9JPcbex5QnaCcJk+atd+xibHqweuOjS1pRWJACaN
	 aLteIcuT5ndDrpxMo9UealoFxG8cTP0nuHVQMsRJ52NJpxyRLDHMerggTZFx2kZjrFFYM
	 c8OmJ8f/dIWmzXWISllQ7X3lyy5GkKdUYuRSGmTlRCTHvxUItw378N45fAPZS2d0jZntH
	 GjixfJBBlAJt2dpr8DqxOABdpBsrFoSi4Yv0pZw3oXAzm9ZQRSKCzqRbmVUC7wRqaIAUb
	 wfPdcNqWEAafa3CV2lwYij1bd0Xycxw1bkVt+Syv9b4ij/NQUCeDKagASlZmZq+Gp9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329603;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=VNOkQQ0LMAGCPCSo7uckA7EDTyhfE/GrRA4AY5WqyCo=;
	b=RAz6H9xWyaujJChUWzL587xojNgUswfHinkqdcpj0tP3KDsl9XoRl8LwGCjlkbuwFMee
	 lSEOR/7MWVAQaon3zPLe7K3OCrKcUHAMOD3m2FNW14oRWYKVupmWOFyurStU7CV49gzo9
	 Mn4Bfs2ff7naREOUzEcSAN6ER1f0qdR1Z3C7rixd2vgXI2bB5Ld0XFDo5kej8+zJOMxjr
	 YhajLfBQFVNGgv95OpVXTDr9CIj0qZCzcZjqMLK4UnvzukRLscv5cilzPiEzsw9tM4YM/
	 tSGDbkZ8ZICGOP7h2GIeAGkRZdnuaaQEeXNvkP+2p5Pq4LL9UKQUwQlWsb99SuK45eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lwkiviCz;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4284D606A339
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 20:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4284D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lwkiviCz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796329604; x=1827865604;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=VNOkQQ0LMAGCPCSo7uckA7EDTyhfE/GrRA4AY5WqyCo=;
  b=lwkiviCzh4A6qL7XPkjNDOFqB7GwOQ9K0uyAQsiVxy6mBxRI+YOi7h+u
   xY9t0KoBOY6oC04TTjdyI3Nrn57Lkfu7HeZ/4Gf6P1VZpKVnb35jIFOgD
   xldhP/DJIXWSHNAdSnleA7lem2ULHXe4zd1syl93PGXHmU5xeWZcVK/y4
   oHe8OmEUh0RDsAx82R8fFV+sqSFq9kAO2W58NqxWTyiSj+K+8+annybyR
   tqc3Xt9AVMG/5dpFLlNpOyS8p4+KcvxOwOBTnOvV74ItwADVLgRuNRISS
   zeXQL74CNRTUKn6Vt7k0R81s8g3nwGfyGrvxIvWTtiJJ5gFL41hN9mNHI
   A==;
X-CSE-ConnectionGUID: NNCWgCdvSByAuts6Cxefbw==
X-CSE-MsgGUID: G/yl0IMJS6Se9aCP3az4aQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5160181"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5160181"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:44 -0800
X-CSE-ConnectionGUID: d1BFRP3VQKCzTQ4WU/rMtw==
X-CSE-MsgGUID: 2ixyS5G/RwW2tQmnlupoJg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15554662"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:42 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Shahar Tzarfati <shahar.tzarfati@intel.com>
Subject: [PATCH iwlwifi-next 14/15] wifi: iwlwifi: mld: return standard errno from iwl_mld_tx_mpdu()
Date: Thu,  3 Dec 2026 22:28:13 +0200
Message-Id: <20261203222628.0186f81b9888.I6a2cb1378fe1924038f3219baa9359a71ce43ab5@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203202814.2625864-1-miriam.rachel.korenblit@intel.com>
References: <20261203202814.2625864-1-miriam.rachel.korenblit@intel.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Organization: Intel Israel (74) Limited
Content-Transfer-Encoding: 8bit

From: Shahar Tzarfati <shahar.tzarfati@intel.com>

iwl_mld_tx_mpdu() and iwl_mld_tx_tso() currently return -1 on all
failure paths. Return standard negative errno values instead:
- -EINVAL for invalid queue IDs, unhandled frame types, missing txq/vif,
  or when built without CONFIG_INET
- -ENOMEM when TX command allocation fails
- the return code from iwl_trans_tx() when transport submission fails

Signed-off-by: Shahar Tzarfati <shahar.tzarfati@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/tx.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/tx.c b/drivers/net/wireless/intel/iwlwifi/mld/tx.c
index a0900021ce4f..43056206a1d8 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/tx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/tx.c
@@ -944,21 +944,22 @@ static int iwl_mld_tx_mpdu(struct iwl_mld *mld, struct sk_buff *skb,
 	struct iwl_device_tx_cmd *dev_tx_cmd;
 	int queue = iwl_mld_get_tx_queue_id(mld, txq, skb);
 	u8 tid = IWL_MAX_TID_COUNT;
+	int ret;
 
 	if (WARN_ONCE(queue == IWL_MLD_INVALID_QUEUE, "Invalid TX Queue id") ||
 	    queue == IWL_MLD_INVALID_DROP_TX)
-		return -1;
+		return -EINVAL;
 
 	if (unlikely(ieee80211_is_any_nullfunc(hdr->frame_control)))
-		return -1;
+		return -EINVAL;
 
 	dev_tx_cmd = iwl_trans_alloc_tx_cmd(mld->trans);
 	if (unlikely(!dev_tx_cmd))
-		return -1;
+		return -ENOMEM;
 
 	if (unlikely(ieee80211_is_probe_resp(hdr->frame_control))) {
 		if (IWL_MLD_NON_TRANSMITTING_AP)
-			return -1;
+			return -EINVAL;
 
 		iwl_mld_probe_resp_set_noa(mld, skb);
 	}
@@ -981,7 +982,8 @@ static int iwl_mld_tx_mpdu(struct iwl_mld *mld, struct sk_buff *skb,
 
 	info->driver_data[1] = dev_tx_cmd;
 
-	if (iwl_trans_tx(mld->trans, skb, dev_tx_cmd, queue))
+	ret = iwl_trans_tx(mld->trans, skb, dev_tx_cmd, queue);
+	if (ret)
 		goto err;
 
 	/* Update low-latency counter when a packet is queued instead
@@ -995,7 +997,7 @@ static int iwl_mld_tx_mpdu(struct iwl_mld *mld, struct sk_buff *skb,
 err:
 	iwl_trans_free_tx_cmd(mld->trans, dev_tx_cmd);
 	IWL_DEBUG_TX(mld, "TX from Q:%d dropped\n", queue);
-	return -1;
+	return ret;
 }
 
 #ifdef CONFIG_INET
@@ -1095,7 +1097,7 @@ static int iwl_mld_tx_tso(struct iwl_mld *mld, struct sk_buff *skb,
 	int ret;
 
 	if (WARN_ON(!txq || !txq->sta))
-		return -1;
+		return -EINVAL;
 
 	payload_len = skb_tail_pointer(skb) - skb_transport_header(skb) -
 		tcp_hdrlen(skb) + skb->data_len;
@@ -1104,7 +1106,7 @@ static int iwl_mld_tx_tso(struct iwl_mld *mld, struct sk_buff *skb,
 		return iwl_mld_tx_mpdu(mld, skb, txq);
 
 	if (!info->control.vif)
-		return -1;
+		return -EINVAL;
 
 	__skb_queue_head_init(&mpdus_skbs);
 
@@ -1149,7 +1151,7 @@ static int iwl_mld_tx_tso(struct iwl_mld *mld, struct sk_buff *skb,
 	/* Impossible to get TSO without CONFIG_INET */
 	WARN_ON(1);
 
-	return -1;
+	return -EINVAL;
 }
 #endif /* CONFIG_INET */
 
-- 
2.34.1

