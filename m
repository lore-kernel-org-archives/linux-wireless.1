Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423574;
	b=mPTcZgBQ2y9NlDx6lU/acSn9VeIecEqugXtXRUH50po5WWoCNgHmw5qc8M9X9Tb6yMZ6
	 1LgAiyvyoBfGNs3/MkAsTvvgaWK4ZlgIMCz0QJORsA5eocW1M7SmGinggH/rIcup2OjNe
	 BjIkHXBUEWRw5oXc04KJq0cYCLB0RSJaYdM8qDFvJbwlaDy/tv3iProzM1JXBaLCr+p/q
	 LsxpByF6vGlGga4SyEOemLMstVQx6IiT6Mpy0MCzcPl/eG2sxDPIVncTqqJcSn9TURIXG
	 Z5/EdIja6wu1rS7RDWIXttI0q49VlZisnHIg/Hd+JxLw5xrGZC0bJ8Wd+XeQ3TqnBcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423574;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5O8qdwmOJuZBFUwP8+u2cyiAVXB/65Y7kh7ALBRX1IE=;
	b=Op4xVfx0QJdMIeIUwG/hFomMxAqdh7O+Vphdgz2ZgVpYenTm44tEsnimVpXMoH6oc9fn
	 yP/MTAT7TeBN6LcJnagGxAqf6XWHJWctB7UoJH3XBRzgypEYy5uHslz3dGcnt/8+cN9uu
	 PA8La/wvVF0AJgObR8U8cYQJq08ZVgvODPEPLeV0Gb+gHOd9sTX/EprOtsKv6GkIie/GT
	 fHzAgGV90SFWVHA+R+80Gy/yttRP0httI0rU3QQq0cOkZwnIwNECVYKXc6HjufZexUYMv
	 bJZolHS64N4s9luBrOl3AfTff3sOfuauxcfZEUoVW0Chz6m0AneiYzmqis2qngWj/OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=i8VkyZX0;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E5FF606A31D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=i8VkyZX0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=5O8qdwmOJuZBFUwP8+u2cyiAVXB/65Y7kh7ALBRX1IE=;
	t=1797423574; x=1798633174; b=i8VkyZX0iSnZCro3O5IuF/BeV/bL20KfePXQ38JHaiICMzF
	zkNYVpByRzwSelR30sCGAkezEEQwhSH3cK7ddB+biIC3sUlVveTJWXIlIrZvgryeT3GCTE4+1GBSU
	uh0THInx2gbYq2t622c9vGPQHv75VOWUt7O8WzpqleZzWmeDn0LFGKAb00OvZIoljA93hPZnru6iI
	VpaQI0F/gXNVNbuxl8G9n6iO9LDoxEX5ed9kdOUp42tIP+3awK/z/h4tFUfigHiaq9I6PXr9yoKUr
	O3Jkmc60HW28WC3qf0gW77gBWRBqawSY/a0duDndYA5yRwLczg6nFeHTlG4HBsBw==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdnyj-00000002gob-2t0S;
	Wed, 16 Dec 2026 13:19:31 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v3 22/30] wifi: mac80211: refactor fast-xmit header encapsulation
Date: Wed, 16 Dec 2026 13:13:44 +0100
Message-ID: <20261216131829.cbbecb1f7447.I20a89dbb9054dfe2604a7268be4bb22b8ed627c2@changeid>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216121828.123460-32-johannes@sipsolutions.net>
References: <20261216121828.123460-32-johannes@sipsolutions.net>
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

