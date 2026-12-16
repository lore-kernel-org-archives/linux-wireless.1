Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423537;
	b=jYxUsVDe9ONANgJ7hZHOPe1uYqjKsfG/2lWrPp8YX9xRyFxnvziz1MkYKSH/L44g7wi7
	 QCAdQmakupOdow+e4IaGkluyTHPhiacZpUgs6s4jLY0v1YAYG4+uzqupcPPRbGyvnowP6
	 SR4CJVzWnZfPaIF/5oDJaCve+ChiG8GvBx7l6mgL22Mjuk/v3cpCHvuAs0dFXZ9jn8/yg
	 prBDSjXQDDoWC6gR3GzlxDUvNdpPMN8CgkjWzU+fj9ld0BwumuoyLFNs7rng435Mx6cDq
	 epS2DPvtiRZY/NbzJYd4zQlef1JvtCBB20ZLAK8Hy6i+pEdPkKsDTFVw17SnEnzaLDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423537;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Gsu6+xj2Ykh5Mf8eRrNZ99a03RRgfFDqABjWerbqRqY=;
	b=IyqvtlWEzBPmWK+EstJPDEP1X0QgfO58wd4VdVdUdJlOrRxGud26DHbGvkEZzSEVAKKv
	 f27qcFmXG7ClMXBcgIYxZIoXr6s6Z37A4+d+kJ7SbsopbsmoMf/5qnAYne9C96yiE7BSg
	 IDoe9J5l1eGKq6SguLZyVsFdXdlZFG2zcSdGLuoBEafCvapkRpF0xOOKnUdyZRYkEf4I+
	 BpLHJitvgDovG6eKIUyLAVrx0YnDoQ9mnMgfS+dN3zXqVuMZp6CXPl5owvA8btLHShamu
	 rdDCgA50AdPxFnMiHO82UWUSw073nfxcxNs6Io1IAVA5eFF9yCEm/D+aX9JsQdj3Q3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=jkPWxHs+;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E1B606A321
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=jkPWxHs+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=Gsu6+xj2Ykh5Mf8eRrNZ99a03RRgfFDqABjWerbqRqY=;
	t=1797423537; x=1798633137; b=jkPWxHs+FyywagN9BDD8a69j2n4V3zrbRPrtum8fbXGQO5w
	cyapg2EQqFtPgMOym7P1bN7070CgkGZnrDeeKl3qvnG77HzD6pMTxz5y5tigO08Ih03I3QgLLTsr/
	25iP3jEIhQTN9GS10IrEU4hZJi2voqp5xtOW1H7Sc0Zz6ksCM3xe4DUnMwhOF3F0bNcQMqOi2a/7D
	1xVm/F359p122JzVjBdj+yI7uWXuMqBTj1Y+crOvO7Pyii50xYjP5PrtKMEllyQYKrS8mOnTzO8ec
	eaYB0MdFrb76bwqCt1aKs7srpRJxvYeopU5ppcIvCzgMlmhSgxoJMGClB6TX8S+w==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdny9-00000002gob-2rM4;
	Wed, 16 Dec 2026 13:18:54 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v3 10/30] wifi: mac80211: mesh: release frames from TXQs sleeping peers
Date: Wed, 16 Dec 2026 13:13:32 +0100
Message-ID: <20261216131829.d8e675a1654d.I4e0a3683e6fdccb2fdf2460db3ed728d969a14dc@changeid>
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

Frames may be held on the TXQs of a mesh peer in powersave,
e.g. frames that were already queued when the peer entered
powersave. Release them in mesh peer service periods, and
consider them for more-data and service periods.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
---
 net/mac80211/mesh_ps.c  | 42 +++++++++++++++++++++++++++++------------
 net/mac80211/sta_info.c |  9 ++++-----
 net/mac80211/sta_info.h |  4 ++++
 3 files changed, 38 insertions(+), 17 deletions(-)

diff --git a/net/mac80211/mesh_ps.c b/net/mac80211/mesh_ps.c
index 0ec207ee845b..0916de33e6a9 100644
--- a/net/mac80211/mesh_ps.c
+++ b/net/mac80211/mesh_ps.c
@@ -458,6 +458,7 @@ static void mpsp_qos_null_append(struct sta_info *sta,
 static void mps_frame_deliver(struct sta_info *sta, int n_frames)
 {
 	struct ieee80211_local *local = sta->sdata->local;
+	unsigned long txq_buffered_tids;
 	int ac;
 	struct sk_buff_head frames;
 	struct sk_buff *skb;
@@ -465,18 +466,29 @@ static void mps_frame_deliver(struct sta_info *sta, int n_frames)
 
 	skb_queue_head_init(&frames);
 
-	/* collect frame(s) from buffers */
+	if (n_frames < 0)
+		n_frames = INT_MAX;
+
+	txq_buffered_tids = ieee80211_sta_txq_buffered_tids(sta);
+
+	/*
+	 * collect frame(s) from buffers, frames on the TXQs were queued
+	 * before those on the PS buffer
+	 */
 	for (ac = 0; ac < IEEE80211_NUM_ACS; ac++) {
-		while (n_frames != 0) {
-			skb = skb_dequeue(&sta->tx_filtered[ac]);
-			if (!skb) {
-				skb = skb_dequeue(
-					&sta->ps_tx_buf[ac]);
-				if (skb)
-					local->total_ps_buffered--;
-			}
-			if (!skb)
-				break;
+		while (n_frames > 0 &&
+		       (skb = skb_dequeue(&sta->tx_filtered[ac]))) {
+			n_frames--;
+			__skb_queue_tail(&frames, skb);
+		}
+
+		n_frames = ieee80211_sta_ps_dequeue_txqs(sta,
+				txq_buffered_tids & ieee80211_tids_for_ac(ac),
+				n_frames, &frames);
+
+		while (n_frames > 0 &&
+		       (skb = skb_dequeue(&sta->ps_tx_buf[ac]))) {
+			local->total_ps_buffered--;
 			n_frames--;
 			__skb_queue_tail(&frames, skb);
 		}
@@ -486,6 +498,9 @@ static void mps_frame_deliver(struct sta_info *sta, int n_frames)
 			more_data = true;
 	}
 
+	if (ieee80211_sta_txq_buffered_tids(sta))
+		more_data = true;
+
 	/* nothing to send? -> EOSP */
 	if (skb_queue_empty(&frames)) {
 		mpsp_trigger_send(sta, false, true);
@@ -599,10 +614,13 @@ void ieee80211_mps_frame_release(struct sta_info *sta,
 	    (!elems->awake_window || !get_unaligned_le16(elems->awake_window)))
 		return;
 
-	if (!test_sta_flag(sta, WLAN_STA_MPSP_OWNER))
+	if (!test_sta_flag(sta, WLAN_STA_MPSP_OWNER)) {
 		for (ac = 0; ac < IEEE80211_NUM_ACS; ac++)
 			buffer_local += skb_queue_len(&sta->ps_tx_buf[ac]) +
 					skb_queue_len(&sta->tx_filtered[ac]);
+		if (ieee80211_sta_txq_buffered_tids(sta))
+			buffer_local++;
+	}
 
 	if (!has_buffered && !buffer_local)
 		return;
diff --git a/net/mac80211/sta_info.c b/net/mac80211/sta_info.c
index df1ecc27fd0a..10e07660f9ad 100644
--- a/net/mac80211/sta_info.c
+++ b/net/mac80211/sta_info.c
@@ -1194,7 +1194,7 @@ static inline bool __bss_tim_get(u8 *tim, u16 id)
 	return tim[id / 8] & (1 << (id % 8));
 }
 
-static unsigned long ieee80211_tids_for_ac(int ac)
+unsigned long ieee80211_tids_for_ac(int ac)
 {
 	/* If we ever support TIDs > 7, this obviously needs to be adjusted */
 	switch (ac) {
@@ -1212,7 +1212,7 @@ static unsigned long ieee80211_tids_for_ac(int ac)
 	}
 }
 
-static unsigned long ieee80211_sta_txq_buffered_tids(struct sta_info *sta)
+unsigned long ieee80211_sta_txq_buffered_tids(struct sta_info *sta)
 {
 	struct fq *fq = &sta->local->fq;
 	unsigned long tids = 0;
@@ -2276,9 +2276,8 @@ static bool ieee80211_sta_ps_frame_ends_bu(struct sk_buff *skb)
 	return !ieee80211_has_morefrags(hdr->frame_control);
 }
 
-static int ieee80211_sta_ps_dequeue_txqs(const struct sta_info *sta,
-					 unsigned long tids, int n_frames,
-					 struct sk_buff_head *frames)
+int ieee80211_sta_ps_dequeue_txqs(const struct sta_info *sta, unsigned long tids,
+				  int n_frames, struct sk_buff_head *frames)
 {
 	struct ieee80211_local *local = sta->local;
 
diff --git a/net/mac80211/sta_info.h b/net/mac80211/sta_info.h
index 2d240d6d3e51..199f98be51d1 100644
--- a/net/mac80211/sta_info.h
+++ b/net/mac80211/sta_info.h
@@ -1029,6 +1029,10 @@ int ieee80211_sta_set_link_valid(struct sta_info *sta,
 void ieee80211_sta_remove_link(struct sta_info *sta, unsigned int link_id);
 
 void ieee80211_sta_ps_deliver_wakeup(struct sta_info *sta);
+unsigned long ieee80211_tids_for_ac(int ac);
+unsigned long ieee80211_sta_txq_buffered_tids(struct sta_info *sta);
+int ieee80211_sta_ps_dequeue_txqs(const struct sta_info *sta, unsigned long tids,
+				  int n_frames, struct sk_buff_head *frames);
 void ieee80211_sta_ps_deliver_poll_response(struct sta_info *sta);
 void ieee80211_sta_ps_deliver_uapsd(struct sta_info *sta);
 
-- 
2.56.1

