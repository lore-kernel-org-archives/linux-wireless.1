Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341946;
	b=pOZDODQi745PHxglodrkDi626Ome5o2OqismxFaMPLY9DIzcSix6sIm6IYHkNVMnCHSr
	 ZCrTKnVOVrFaKs7fqaajk0zch/AepZU5BLx8xi4tht1Y5QU+MiIkfH7Wu5B3t2o1x7kg3
	 SH+3QJ8fYbOkTakIdMk8wQvU1Ep8Ilubj9JpVG0DHTmrn6NYfZS5DM64q0NKVNiWljNS9
	 71eCRmbgw+SJgKA3wdi7dXlnrvOtraQgzUF0NF2n1Cm9OnVG8wWiNUWcUDsxnUqzB0Gpl
	 it8aSR/EHUBKhiizNCvNR4etbxKnYdl4NVec7h9CKZKn7T3tGU/nGF/Ib1vDZStIs9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341946;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GcGI+A2GZFR3AIlNqLWa+dAC+duULmXpmzhVXZ+sFCY=;
	b=f9SiQRK41Hzs97rXIJ6gu4TPpgEAIz7tjWVkecrgqHHkkvmPCQt8nOkhaFodbviRvCiO
	 xSlZrkS6PqDLuHFQ/B3+w269ABXH/28Y+llJPxMe6gQ8wuzCrOurFr2k3g5XBYB7xHfd9
	 LZ6h+FB1taI4x1UNFRGkYUMW1ZeC9ylOgwTiPdlzFoXLbR+vpbMLNDHOYvH3MRuGGf+J8
	 0cyvR/XJqMjtiyzevjzwMXTMDFjTmO8AmnjIeGnQ3OAnWu5fwOlI70dY/NJxcqQH9c/ov
	 VeVEvLpMOUiFXkpXnHNMNE6V62oL5akTG+1g7cVx6Ej7VvgEiewYs2H6xG7XgIiNH9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=NHWTKSmt;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E39606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 13:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=NHWTKSmt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-To:Resent-Cc:
	Resent-Message-ID:In-Reply-To:References;
	bh=GcGI+A2GZFR3AIlNqLWa+dAC+duULmXpmzhVXZ+sFCY=; t=1797341945; x=1798551545; 
	b=NHWTKSmt0inAL3GQmiK5MBmURRb7UL59oU0RjHWLQ3Bj38CVNopcTHxuI0Q+ijFM7O+7JCU+pVv
	LjpAKDWEX7f2+VY2fPmof9XT8IajgwtMQO6qZCiGvUvER0jXQQ6idXQ8BmTBKGsnbglZkohbj1Egc
	pKu3zvGAps3Yj8UU/2jeWgWiUDXWsk6zt16vc/OWdIcNPA9NViMhiWWuhjWqK/LENIEBSizK5mXtt
	3+OgzyvuPaqB+HGWBnBjI+BzoM5XPvDj9Ani12YEP8LY+LKzs9jMSaJwZQTRgyrUifeUz2Qf1S8th
	cP1XsKr9iVy44paTKFeloD0txplnkuM+chuA==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdSk9-000000079Bv-0s5h;
	Tue, 15 Dec 2026 14:39:01 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH] wifi: iwlwifi: mld: keep STA ID until removing from FW
Date: Tue, 15 Dec 2026 14:38:56 +0100
Message-ID: <20261215143857.260076f2fb76.I5b301c02fdf9c0bac9e982b26e68d713e41f15f4@changeid>
X-Mailer: git-send-email 2.56.1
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

From: Johannes Berg <johannes.berg@intel.com>

In pre_rcu_remove the station's entries in fw_id_to_link_sta[] are
set to NULL, which then allows ID reuse, but the removal from FW
is only later. This can now (due to async destroy) happen after a
new station is added, which could then get the same ID, clashing
in FW.

Set the entry to an error pointer to prevent the ID reuse, it'll
be cleared by iwl_mld_remove_link_sta() later. Users can already
handle this (due to internal stations), so just update comments.

Fixes: fa83b13ae4f7 ("wifi: mac80211: destroy AP stations asynchronously")
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/mac80211.c | 2 +-
 drivers/net/wireless/intel/iwlwifi/mld/tx.c       | 4 +---
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
index 898e376e2979..9b1ea9d034c5 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
@@ -2565,7 +2565,7 @@ static void iwl_mld_sta_pre_rcu_remove(struct ieee80211_hw *hw,
 	 */
 	for_each_mld_link_sta(mld_sta, mld_link_sta, link_id)
 		RCU_INIT_POINTER(mld->fw_id_to_link_sta[mld_link_sta->fw_id],
-				 NULL);
+				 ERR_PTR(-ENOENT));
 
 	if (sta == mld_vif->ap_sta)
 		mld_vif->ap_sta = NULL;
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/tx.c b/drivers/net/wireless/intel/iwlwifi/mld/tx.c
index 882e36aa1ec6..a3411e11971d 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/tx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/tx.c
@@ -1325,15 +1325,13 @@ void iwl_mld_handle_tx_resp_notif(struct iwl_mld *mld,
 
 	link_sta = rcu_dereference(mld->fw_id_to_link_sta[sta_id]);
 	if (!link_sta) {
-		/* This can happen if the TX cmd was sent before pre_rcu_remove
-		 * but the TX response was received after
-		 */
 		IWL_DEBUG_TX_REPLY(mld,
 				   "Got valid sta_id (%d) but sta is NULL\n",
 				   sta_id);
 		goto out;
 	}
 
+	/* internal station, or TX response came after pre_rcu_remove */
 	if (IS_ERR(link_sta))
 		goto out;
 
-- 
2.56.1

