Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423017;
	b=Ki9ETTGgERz8GAWTV6xgC/8MN6P26glmVRdrxXYkooERr1brV+0fqv8e9KrcEZz1aLO+
	 EJmtVKPcPDzIXPnRGwTaSBsE/baqxDcgzonhG8TAGNSE0AoRoZ+sasQnslTIjwZrodmBa
	 mQyFIBWapnOw/hxQp3kW5c2TUMfbRInPFo/OFJp1vzbpa1k6Y52xHQEIzeKnjUy2Vdj1F
	 Qcex+XQZdIeHR9sdbgdPB8yZcHHAwBLjhRKqzd8ytrS6ik731DcwL3/hBsuKiFc2Y1X+3
	 ivyFYLay9RgNmmpuVWSkI/qe0TRGpYSo5qnauBL95NkpR97UrK9emNUYRwUJARG6V4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423017;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5O8qdwmOJuZBFUwP8+u2cyiAVXB/65Y7kh7ALBRX1IE=;
	b=ToJLxCSl8HauKVkVNecQxDtvPOqmQEDbJyaFPqlaqbcEkkEo+n92uekz4mZB21K9J8rR
	 SQkjA9Z5KObZSEAOTTlMp3YplDYjze33P0qXQ249lwWy9e7XcMrICiT9NwdMySgYmWuR4
	 2FUTQr7DY5228xrKLWsp7TmHlq9xeG6zvmdiHOQ7qnPdEjGBjfwEaU0ID/avysAyE5VzE
	 GbXREuuRiGEfBVCw4yKd1BKunIqobTVZ96p3FtpjaUYwHTqkN9Rn3quSL35Y5NRPmVvKj
	 pjoU45zqowsZmAT/VBawr42Max6tp7bzrHzdrtwQVaQ4igiyExHHx1f6P+TDKAsFLLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=gGvdDC3x;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A8E606A326
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:10:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=gGvdDC3x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=5O8qdwmOJuZBFUwP8+u2cyiAVXB/65Y7kh7ALBRX1IE=;
	t=1797423016; x=1798632616; b=gGvdDC3xBPZfjJ464mBHNOTZhfcpwgunWFzvSoj5G0UYtG0
	jYSqt/R2vcKz51cnMZvpaDzLcwmHEkJ0Ntln4bEREAW0UWA1CD4RM3lssD63vgjDQiDQAzEF/K7nE
	RRBMO3H7XrDa1fE8KOmSx6G+8GuaX16whNhhzOZUY76cjFwasqYorKs12DEtfsE4utMGitFnDsNzy
	/BSTj89fOlrsCmi4lEotd6fMebPhKXL5E5lRXSN/xI8a8Axwovi/xK5IEnJ3pBoHYw1jRWhIffs8O
	oCUUltA/Fgp6XfzwQ257knP5biBmJ7pEWQL8MC4vYPfnAKfDpmD33UC8EbpUphOA==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdnpl-00000002aom-3vWL;
	Wed, 16 Dec 2026 13:10:14 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v2 22/30] wifi: mac80211: refactor fast-xmit header encapsulation
Date: Wed, 16 Dec 2026 13:07:23 +0100
Message-ID: <20261216130817.78b7a8812534.I20a89dbb9054dfe2604a7268be4bb22b8ed627c2@changeid>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216120817.121243-32-johannes@sipsolutions.net>
References: <20261216120817.121243-32-johannes@sipsolutions.net>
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

Move the 802.11 frame encapsulation using the fast-xmit
template to a separate function for future use.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
---
 net/mac80211/tx.c | 55 +++++++++++++++++++++++++++++------------------
 1 file changed, 34 insertions(+), 21 deletions(-)

diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index 8286783fa5ba..12994ec275ec 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -3904,6 +3904,39 @@ ieee80211_tx_skb_fixup(struct sk_buff *skb, netdev_features_t features)
 	return NULL;
 }
 
+static int ieee80211_fast_tx_encap(struct ieee80211_sub_if_data *sdata,
+				   const struct ieee80211_fast_tx *fast_tx,
+				   struct sk_buff *skb,
+				   const u8 *da, const u8 *sa)
+{
+	int hw_headroom = sdata->local->hw.extra_tx_headroom;
+	int extra_head = fast_tx->hdr_len - (ETH_HLEN - 2);
+	struct ieee80211_hdr *hdr;
+
+	/* will not be crypto-handled beyond what we do here, so use false
+	 * as the may-encrypt argument for the resize to not account for
+	 * more room than we already have in 'extra_head'
+	 */
+	if (unlikely(ieee80211_skb_resize(sdata, skb,
+					  max_t(int, extra_head + hw_headroom -
+						     skb_headroom(skb), 0),
+					  ENCRYPT_NO)))
+		return -ENOMEM;
+
+	hdr = skb_push(skb, extra_head);
+	memcpy(skb->data, fast_tx->hdr, fast_tx->hdr_len);
+	memcpy(skb->data + fast_tx->da_offs, da, ETH_ALEN);
+	memcpy(skb->data + fast_tx->sa_offs, sa, ETH_ALEN);
+
+	if (hdr->frame_control & cpu_to_le16(IEEE80211_STYPE_QOS_DATA)) {
+		u8 tid = skb->priority & IEEE80211_QOS_CTL_TAG1D_MASK;
+
+		*ieee80211_get_qos_ctl(hdr) = tid;
+	}
+
+	return 0;
+}
+
 void __ieee80211_xmit_fast(struct ieee80211_sub_if_data *sdata,
 			   struct sta_info *sta,
 			   struct ieee80211_fast_tx *fast_tx,
@@ -3915,8 +3948,6 @@ void __ieee80211_xmit_fast(struct ieee80211_sub_if_data *sdata,
 	struct ieee80211_tx_info *info;
 	struct ieee80211_tx_data tx;
 	ieee80211_tx_result r;
-	int hw_headroom = sdata->local->hw.extra_tx_headroom;
-	int extra_head = fast_tx->hdr_len - (ETH_HLEN - 2);
 
 	skb = skb_share_check(skb, GFP_ATOMIC);
 	if (unlikely(!skb))
@@ -3926,21 +3957,9 @@ void __ieee80211_xmit_fast(struct ieee80211_sub_if_data *sdata,
 	    ieee80211_amsdu_aggregate(sdata, sta, fast_tx, skb, da, sa))
 		return;
 
-	/* will not be crypto-handled beyond what we do here, so use false
-	 * as the may-encrypt argument for the resize to not account for
-	 * more room than we already have in 'extra_head'
-	 */
-	if (unlikely(ieee80211_skb_resize(sdata, skb,
-					  max_t(int, extra_head + hw_headroom -
-						     skb_headroom(skb), 0),
-					  ENCRYPT_NO)))
+	if (ieee80211_fast_tx_encap(sdata, fast_tx, skb, da, sa))
 		goto free;
 
-	hdr = skb_push(skb, extra_head);
-	memcpy(skb->data, fast_tx->hdr, fast_tx->hdr_len);
-	memcpy(skb->data + fast_tx->da_offs, da, ETH_ALEN);
-	memcpy(skb->data + fast_tx->sa_offs, sa, ETH_ALEN);
-
 	info = IEEE80211_SKB_CB(skb);
 	memset(info, 0, sizeof(*info));
 	info->band = fast_tx->band;
@@ -3956,12 +3975,6 @@ void __ieee80211_xmit_fast(struct ieee80211_sub_if_data *sdata,
 		info->flags |= IEEE80211_TX_CTL_REQ_TX_STATUS;
 #endif
 
-	if (hdr->frame_control & cpu_to_le16(IEEE80211_STYPE_QOS_DATA)) {
-		u8 tid = skb->priority & IEEE80211_QOS_CTL_TAG1D_MASK;
-
-		*ieee80211_get_qos_ctl(hdr) = tid;
-	}
-
 	__skb_queue_head_init(&tx.skbs);
 
 	tx.flags = IEEE80211_TX_UNICAST;
-- 
2.56.1

