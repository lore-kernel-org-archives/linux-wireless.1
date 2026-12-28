Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798501939;
	b=lPI1Ghii6t4n7iZdrtph0PH19jKbXxQSYfWsHeRY+3jfTW+P2klsD2oxFBEU8JAMZR1K
	 g1/maW9akTK9xw8UofSd/kKDOCXLAi5/aYEvqo6DN7L2y48SMWkoaXSPCHjxs+17kDO6/
	 94RBy5CQ88bgriJc7ryB0rvByD/trc2ylbOm9PwI8olhVw7o2MQZqFJffDHGtN/VH4Xe3
	 0k2y1R025JcT2qI1sll0w+ON1eB9JMHVK9zzAzmE4PdzrSE0BLDv7u6pLG2A0axpg8jcE
	 +uCVE1qhOopCy2Axp/MSrrPkRhi1FrRVjGSZeejM3nTi2drNfadLGaIrf0atQMMbUkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798501939;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z/xua9eT0w9VZyaYbKB9+OOoTYgpzcwTkP8SvDkUh3E=;
	b=fOFiwqrabsaRmVRGBiyGFNJQfKC4xWejO6GtQoqZms3pIwdWYJu9K2TlkCRsXaOSJyXi
	 XUkR3R5vjXeaLFcnESaII/C8uvGviXiYpic+R2o6D7JpqQZ599aHyvQoHzRYtfLbK4k2q
	 qT4oZx0oLyBo0SurNM08LD6huaBCt6SqR35ZSvyJnWZ9HRnAXZ+VSLeWenCk09s2KZv4+
	 nZB3TrXVD5IZbkq9r7PnOv1IelNEBBaeGJm7NBWbGH0xtjVq1nu9FuyOjSpFTOXvILK/3
	 A9Ij5x5K/nFag4QKyABheOn7mqDMhAWzzzObZxnDZW9Mn5qkwUUUuOkaS9Aq4NAAHHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=v47HGGSP;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0917A606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 23:52:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=v47HGGSP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-To:Resent-Cc:
	Resent-Message-ID:In-Reply-To:References;
	bh=z/xua9eT0w9VZyaYbKB9+OOoTYgpzcwTkP8SvDkUh3E=; t=1798501938; x=1799711538; 
	b=v47HGGSPrfvS4DDGMvG9hp3uN7y7T8bc2xc8y8GEYBORqAUFKhmu4Y3A9UCb8YbhR/poPQZ0fKh
	dKV0zqsNLm8F8+nBxD4VTadi/IPPiiHwGZt+e4wzLoYZgSrmcbf6Gpbopsn8/Xq1RtUVDHkzcq8L+
	W+8yDLWYaXlIuqr0Tn+Ixj5SY01N1Uqhp8eUipFbToOLvFlScM1RlOIxZ6pDScgKUGb8p3urEKMYu
	04FOZAWvtuIIgKDormm1iwwUZ41OO74u/vk1rOPwuJFqwhKXffLlVKhVNoADX/OegECSdQN63cydD
	dqjY5Z9P+N1BFt4IV6pp6+OpsGlOyH1cCV8g==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiKVf-0000000GBMC-2AuL;
	Tue, 29 Dec 2026 00:52:15 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v2] wifi: iwlwifi: mld: keep STA ID until removing from FW
Date: Tue, 29 Dec 2026 00:52:07 +0100
Message-ID: <20261229005207.c5537cbb480e.I5b301c02fdf9c0bac9e982b26e68d713e41f15f4@changeid>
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
be cleared by iwl_mld_remove_link_sta() later.

TLC and BA notifications could now come between the two, so drop
those silently if the station is in the new state (FW only) and
don't complain about it.

Fixes: fa83b13ae4f7 ("wifi: mac80211: destroy AP stations asynchronously")
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/mac80211.c | 2 +-
 drivers/net/wireless/intel/iwlwifi/mld/tlc.c      | 4 ++++
 drivers/net/wireless/intel/iwlwifi/mld/tx.c       | 9 ++++++---
 3 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
index 3f458f919c2a..897d19abb8b3 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
@@ -2616,7 +2616,7 @@ static void iwl_mld_sta_pre_rcu_remove(struct ieee80211_hw *hw,
 
 	for_each_mld_link_sta(mld_sta, mld_link_sta, link_id)
 		RCU_INIT_POINTER(mld->fw_id_to_link_sta[mld_link_sta->fw_id],
-				 NULL);
+				 ERR_PTR(-ENOENT));
 
 	if (sta == mld_vif->ap_sta)
 		mld_vif->ap_sta = NULL;
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/tlc.c b/drivers/net/wireless/intel/iwlwifi/mld/tlc.c
index af28c3bd5c90..58bfafe1fbb4 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/tlc.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/tlc.c
@@ -941,6 +941,10 @@ void iwl_mld_handle_tlc_notif(struct iwl_mld *mld,
 	link_sta = wiphy_dereference(mld->wiphy,
 				     mld->fw_id_to_link_sta[notif->sta_id]);
 
+	/* station is being removed */
+	if (link_sta == ERR_PTR(-ENOENT))
+		return;
+
 	if (WARN(IS_ERR_OR_NULL(link_sta),
 		 "link_sta of sta id (%d) doesn't exist\n", notif->sta_id))
 		return;
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/tx.c b/drivers/net/wireless/intel/iwlwifi/mld/tx.c
index 32df7f7228c2..4bc0af074bb9 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/tx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/tx.c
@@ -1375,15 +1375,13 @@ void iwl_mld_handle_tx_resp_notif(struct iwl_mld *mld,
 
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
 
@@ -1608,6 +1606,11 @@ void iwl_mld_handle_compressed_ba_notif(struct iwl_mld *mld,
 	rcu_read_lock();
 
 	link_sta = rcu_dereference(mld->fw_id_to_link_sta[sta_id]);
+
+	/* station is being removed */
+	if (link_sta == ERR_PTR(-ENOENT))
+		goto out;
+
 	if (IWL_FW_CHECK(mld, IS_ERR_OR_NULL(link_sta),
 			 "Got valid sta_id (%d) but link_sta is NULL\n",
 			 sta_id))
-- 
2.56.1

