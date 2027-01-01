Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798809995;
	b=HVFLqlA5V7mhy5MOHle2ZeuiOH4VpvUL9lZM/CtWTXRIaCbSAEnuTnuZwI7UA42JP/RC
	 nwneDKutTgWPJa9ZVDY/PTyMddbsdJ6xTC6rsrVoWLoCZmOrGBslG0kx4AJWP8bO1vPDD
	 yF/lmRto6PfwEQ/HjBdpMN4Cgg91KNq3HNsCFygAP2QJDaOE3qCBnMN/2mkCXKvSDraTn
	 fsLPt3OKvrKUNuIEJUDZYFkH2dwvvxGKUCB5lkrO08WxtDblCnXYXwg8tVZmqzklq3ekv
	 RwOZ0CMmTMwSqPNIaFqCAesAGCK/4gqvrKr/NxXSFb+LkjClx0vM0vW50WmVSF7ptwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798809995;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cR3xCMhGzgrVJ64191LhbOK/Gl5eN0Ye0UkHhdo1UiU=;
	b=OU+nO9GWRxBfu89b1V3h/etPmPXqBUHeGIJEOJaT2sQ2bCNjdg4Ya1k8M/HrL+dLz2fa
	 Rsw5sqd1VRYkuvpziVeVli+qlqfC0PaOEwBfRHPIcRXcWFTxHWeOFbLjzsD4S98cXcgNZ
	 50m7E3UvCjalK4AyJKzIC4iRaGxk+9NMsAtcwIMoJRmHs63d4rMbZuxudrcev3VQ+x98F
	 6gEH5yvuNleBNNB1iZqjeRUnaKNlMdAg04Eb7GCiULX8pBWktrn5GVrL43hQ2p16sqGl+
	 q0yBvD3QO8TxTWEbK9Z8DtXJjIy0DZ9W0o7sSIii5TbgNDjts0fqZFLwfBpZ8kg/mCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=Ma6hzT0m;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB66606A683
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 13:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FB66606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=Ma6hzT0m
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 37482240103
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 14:26:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798809993;
	bh=cR3xCMhGzgrVJ64191LhbOK/Gl5eN0Ye0UkHhdo1UiU=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=Ma6hzT0mB+N2F4ewuytWgBhRNzrC/VWdIuVGko4fhQPgKamsKqSoiBzVofQExiVbp
	 p3/NLiFHOnDR5PjrrgHVt2Smw5rS5j5FtkYz3XOGAQ09LvSTOP+crtSVSdBd017f10
	 Sv0thxtQg0LS2Pa0beYDyOzQB43CQ5h8V66FmumJkSALqWznV5FfS2CBN98fwSu6p1
	 V0R/h4fxJVHYV3qhtGnuAVNn/qn8ahoqxOZJ2iFtdiRZtJqpbqWu6K2GQD1v7NjHng
	 OyL+s3JGowq0Ipf0iTFxKs2yfEjs5nnfi/XE14Ff7ynoVwJx2sE+tTKqcFX7KkNKWY
	 S/Q+H+a9CifSQ==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k14Mp06NGz9rxF;
	Fri,  1 Jan 2027 14:26:29 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: linux-wireless@vger.kernel.org
Cc: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH ath-next 1/2] wifi: ath9k: release whole MSDUs to a sleeping station
Date: Fri, 01 Jan 2027 13:26:30 +0000
Message-ID: <20270101132616.238434-2-nick.hainke@posteo.de>
In-Reply-To: <20270101132616.238434-1-nick.hainke@posteo.de>
References: <20270101132616.238434-1-nick.hainke@posteo.de>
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

ath9k_release_buffered_frames() counts every frame it takes from a TID
against the number mac80211 allows for a PS-Poll or a U-APSD trigger.
mac80211 hands over the fragments of an MSDU one by one, so the release
can end inside a fragmented MSDU, and the rest of it waits for the next
PS-Poll or trigger.

Count an MSDU when its first fragment is taken, and then take the rest
of it. A frame that follows one ath_tx_get_tid_subframe() had to drop
counts for itself. A frame there is no room for goes back to the retry
queue, and More Data stays set.

On an AR9280 AP on ath-next with a fragmentation threshold of 512 bytes
and patch 2 applied, 2111 of 3179 non-empty releases ended on a frame
with More Fragments set. With this patch none of 1998 did.

An AI coding assistant (Claude) helped to find the cause and to write
the patch.

Fixes: 86a22acfcb40 ("ath9k: implement support for .release_buffered_frames()")
Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
Test: the station of patch 2 (test-only changes) signalled power save
for 750 ms of every second and kept its radio awake, polling with
PS-Poll and U-APSD triggers. The AP sent 1200 byte datagrams in three
fragments, max SP length of four. Test-only code in the driver marked
each frame with the MSDU it came from when mac80211 handed it over,
and counted the releases with frames of more MSDUs than mac80211
allowed.

No release went over that number with these failures injected: the
set-up of every fifth last fragment taken from mac80211 failed (226
frames dropped in 942 releases); the same and the first fragment after
it (502 in 1100); a middle fragment through the next first fragment
(456 in 640); every fifth dequeue after a fragment failed, with a
second stream on the other TID of the AC (519 in 1609). With the first
failure and more_data forced to false on entry, the driver left More
Data set on the last frame in all 71 releases that put a frame back.

The test did not cover fragments returned as filtered.

 drivers/net/wireless/ath/ath9k/xmit.c | 36 +++++++++++++++++++++------
 1 file changed, 29 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/ath/ath9k/xmit.c b/drivers/net/wireless/ath/ath9k/xmit.c
index c8b9ef6dd6f7..bf07a977047f 100644
--- a/drivers/net/wireless/ath/ath9k/xmit.c
+++ b/drivers/net/wireless/ath/ath9k/xmit.c
@@ -937,7 +937,8 @@ static int ath_compute_num_delims(struct ath_softc *sc, struct ath_atx_tid *tid,
 
 static int
 ath_tx_get_tid_subframe(struct ath_softc *sc, struct ath_txq *txq,
-			struct ath_atx_tid *tid, struct ath_buf **buf)
+			struct ath_atx_tid *tid, struct ath_buf **buf,
+			bool *dropped)
 {
 	struct ieee80211_tx_info *tx_info;
 	struct ath_frame_info *fi;
@@ -959,6 +960,8 @@ ath_tx_get_tid_subframe(struct ath_softc *sc, struct ath_txq *txq,
 			bf->bf_state.stale = false;
 
 		if (!bf) {
+			if (dropped)
+				*dropped = true;
 			ath_txq_skb_done(sc, skb);
 			ieee80211_free_txskb(sc->hw, skb);
 			continue;
@@ -1083,7 +1086,7 @@ ath_tx_form_aggr(struct ath_softc *sc, struct ath_txq *txq,
 
 		bf_prev = bf;
 
-		ret = ath_tx_get_tid_subframe(sc, txq, tid, &bf);
+		ret = ath_tx_get_tid_subframe(sc, txq, tid, &bf, NULL);
 		if (ret < 0)
 			break;
 	}
@@ -1513,7 +1516,7 @@ ath_tx_form_burst(struct ath_softc *sc, struct ath_txq *txq,
 		if (nframes >= 2)
 			break;
 
-		ret = ath_tx_get_tid_subframe(sc, txq, tid, &bf);
+		ret = ath_tx_get_tid_subframe(sc, txq, tid, &bf, NULL);
 		if (ret < 0)
 			break;
 
@@ -1538,7 +1541,7 @@ static int ath_tx_sched_aggr(struct ath_softc *sc, struct ath_txq *txq,
 
 	INIT_LIST_HEAD(&bf_q);
 
-	ret = ath_tx_get_tid_subframe(sc, txq, tid, &bf);
+	ret = ath_tx_get_tid_subframe(sc, txq, tid, &bf, NULL);
 	if (ret < 0)
 		return ret;
 
@@ -1698,6 +1701,7 @@ void ath9k_release_buffered_frames(struct ieee80211_hw *hw,
 	struct ath_node *an = (struct ath_node *)sta->drv_priv;
 	struct ath_txq *txq = sc->tx.uapsdq;
 	struct ieee80211_tx_info *info;
+	struct ieee80211_hdr *hdr;
 	struct list_head bf_q;
 	struct ath_buf *bf_tail = NULL, *bf = NULL;
 	int i, ret;
@@ -1705,6 +1709,7 @@ void ath9k_release_buffered_frames(struct ieee80211_hw *hw,
 	INIT_LIST_HEAD(&bf_q);
 	for (i = 0; tids && nframes; i++, tids >>= 1) {
 		struct ath_atx_tid *tid;
+		bool frags = false;
 
 		if (!(tids & 1))
 			continue;
@@ -1712,12 +1717,30 @@ void ath9k_release_buffered_frames(struct ieee80211_hw *hw,
 		tid = ATH_AN_2_TID(an, i);
 
 		ath_txq_lock(sc, tid->txq);
-		while (nframes > 0) {
+		/* an MSDU counts as one frame and is finished once begun */
+		while (nframes > 0 || frags) {
+			bool dropped = false;
+
 			ret = ath_tx_get_tid_subframe(sc, sc->tx.uapsdq,
-						      tid, &bf);
+						      tid, &bf, &dropped);
 			if (ret < 0)
 				break;
 
+			/* a frame after a dropped one counts for itself */
+			hdr = (struct ieee80211_hdr *)bf->bf_mpdu->data;
+			if (dropped || ieee80211_is_first_frag(hdr->seq_ctrl))
+				frags = false;
+			/* no room for it: keep it for the next release */
+			if (!frags && !nframes) {
+				__skb_queue_head(&tid->retry_q, bf->bf_mpdu);
+				ieee80211_sta_set_buffered(sta, i, true);
+				more_data = true;
+				break;
+			}
+			if (!frags)
+				nframes--;
+			frags = ieee80211_has_morefrags(hdr->frame_control);
+
 			ath9k_set_moredata(sc, bf, true);
 			list_add_tail(&bf->list, &bf_q);
 			ath_set_rates(tid->an->vif, tid->an->sta, bf);
@@ -1727,7 +1750,6 @@ void ath9k_release_buffered_frames(struct ieee80211_hw *hw,
 				bf_tail->bf_next = bf;
 
 			bf_tail = bf;
-			nframes--;
 			TX_STAT_INC(sc, txq->axq_qnum, a_queued_hw);
 
 			if (an->sta && skb_queue_empty(&tid->retry_q))
-- 
2.98.0

