Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422981;
	b=kZZ2tqhi4MkeiB3Q6AHR9aly574nGQJOD0qW6nO18xY8T/B7f7e7bh4t8Q+NeY98GUM7
	 YMNsyB+NaPuWyxLViHLfruR5+/A+0RSiqauTpIBJoX5aRzTVs7Nh1ShoKF6Y1p0RYtEST
	 9vKCIYAh+Amyver8JErnKj+4aec0tQ//slxPkq0k4naEcsX4dGrwlIO5R/TnFQ5lC2HqH
	 BF0+49EEP80wuTz/wcIc/kVWloJvLPuBgNSGkqh9v1UO26yyhUEJQnne31Xk9MW3DHrUj
	 ukyqAoMBQ1T3kWzl8VcS0AqaHr4n2vP+uczWaiMI6M7TFluE80q4UlLxGaLixyFBSlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422981;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Gsu6+xj2Ykh5Mf8eRrNZ99a03RRgfFDqABjWerbqRqY=;
	b=BmIVmXVaAXvQkV+fca34RH0XUmGI/Uon+KLNugeNSUxuSwzgfolGBggMWLBS0mQ8sZn4
	 ovDKTkFh9otk+x780ds3x5PNAX5+N14SSeS1W4OPuuVCI9NTBSRLIbBPACgdoJYHqjEV3
	 /9SslqyZgSLxQ7Youc8ZItdUn27NxzdCWkarIJeOofYnFV4DCvID+EKaIwslhiUQj/gmj
	 YpCS1Boex+LVUh1c7U7aLz2ZISoFLmxOqWcj53Qavtx8XaLRQRFqWPhy0bqP6GDyA6Ixs
	 uX9bRI0aSL5BTAf3D4cLUOHV2hUIjAHlrpIfqPLpD2i6znIK8wfkxpPquV1PdlugZBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=uTz925Y7;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4370B606A31D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=uTz925Y7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=Gsu6+xj2Ykh5Mf8eRrNZ99a03RRgfFDqABjWerbqRqY=;
	t=1797422981; x=1798632581; b=uTz925Y7CnVgwZyeh1H04EJORp5Iy04z8mJRisskLrFIC2A
	4SuHaldrkVKJHvryoe1gF/AAucdz2wxquX3gZ7FbUY/vX5ciqYCQiFmd4vNiBDHMvu5bbuHvEVM7l
	YiZQzsDUlgeTtPZA+E6n98aV+ECk33FV04+iCvAV/7sjFJFoB2rTKKCY75i0pEU2PZx0gCKT2RUKf
	bRne9+NDYkKrk8u9hIAgEY52DaYiyKk3X+gIl1UTTnCMmpd5a1ZiR1Iig4THQYH3aBYXYLRok/R/M
	2ilN3jqjXSwyOYXcagYd+s6W4QBnFhS/Bix0LlfvjQDOo1kjcXQt5ENPxHiyT6Eg==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdnp2-00000002aom-1KoS;
	Wed, 16 Dec 2026 13:09:33 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v2 10/30] wifi: mac80211: mesh: release frames from TXQs sleeping peers
Date: Wed, 16 Dec 2026 13:07:11 +0100
Message-ID: <20261216130817.cb013fbcdef8.I4e0a3683e6fdccb2fdf2460db3ed728d969a14dc@changeid>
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

