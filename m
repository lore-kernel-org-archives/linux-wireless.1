Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798809995;
	b=zguCvO5B9TnqNg/ejgzAzQfNgcfY6CF/kcongZWgzGVBDLoA2Nm7s/nFVzKQjKMuCP86
	 IMntxt+XNy7QoF4lLE4oSO7AV9OWpKlb2E7FbpjlLVeDyqguwBj3fZnLwB4hsQTeKX7Gq
	 H4aFGJTk3z0EoL49KEvLhF6nluWhAyLiPYaYjUIawX40uGZFo4jvqtNp/6HdWgOqN60Ct
	 ohUGxKHgzOk5TI87xPPl6ASVzUsyHjVQL9RlaWqsMwKJmGYGD4QO0RGo2cDxAjuk3mU8I
	 5d4PGRB2RJ1CIxKNvCPzMRf+MiprocWBC5nYmGdkgYr146PmFPehHWbvAMZFngDyNoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798809995;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6iZdzecTczoZx1QltyF7FT9zgx53g0KKCg09YQpkLUA=;
	b=uXkZHxTizxGHaG8NzAN7dGU4IfLPggyi11hdod93Y/SJS3eyvi4Q3mkEzqdpCT7Y0P2h
	 fvXYqf4Onyunww6P4mP5koM1c3F/ZHN+F5ORFbUv3K1+2O8pdIFo2euHBjrGlluMvSBzS
	 3kEmGVZpS3HqOuOc9GIXzpG1u1Ic81lzMk93prfwQ2hWuf+jEjbm4A+MnaMtdOC6dRrV5
	 fk2w4RzNmWOToMXno/NvUhlvh6Fo43NhMiIrK1r/l6E3e4mtA1LiB3z5NapwEHYDfv5R0
	 ipSYhg9jpHBaRrp1Q9LK8J4j/+vuTZ/YeaEsuTwHOIRsEWuHcpOdJzsR5rNSUzg4vxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=Nhc9Eyqd;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7480606A684
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 13:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7480606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=Nhc9Eyqd
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 4DAE5240101
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 14:26:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798809993;
	bh=6iZdzecTczoZx1QltyF7FT9zgx53g0KKCg09YQpkLUA=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=Nhc9EyqdmoFQDx59n0bhjJuMY0FR15yM3Ym7QCyrlH/Qtn0cpVufTtaTTndSoUw/p
	 W9Ej7p9tvrteDls6dIwCPlNuC9gq8EaiAUfa++qWXaeBhCt6RXcsnjuDGk2IpR4/se
	 QHxT+8uxU4eHGHX2Gz3fOpHW4g+E/Syju8mfH2JDMqqIIq8aBBbl5QQWj/wkqt2j/e
	 5Yk8uacQS42KVxaJeTxsMZf35aluPQaUdcIV57QLC/VjvJE+t0SehEd/bgW9aoQZzW
	 bOvzliw6ixQ8f3me45Im8zLOjKCTSjd5e7+1kBxisK0nL1xsDV2bNQxTp0wqHnlJft
	 9Bns3dSYdHjbQ==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k14Mp5kCxz9rxP;
	Fri,  1 Jan 2027 14:26:30 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: linux-wireless@vger.kernel.org
Cc: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH ath-next 2/2] wifi: ath9k: set EOSP in the last frame of a U-APSD service period
Date: Fri, 01 Jan 2027 13:26:31 +0000
Message-ID: <20270101132616.238434-3-nick.hainke@posteo.de>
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

A driver with release_buffered_frames() has to set the EOSP bit in the
QoS header of the last frame it releases for a U-APSD trigger. ath9k
only sets IEEE80211_TX_STATUS_EOSP: mac80211 ends the service period,
but the station is not told that it may go back to sleep.

Set the bit in the last frame, as mt76 does, and clear it when that
frame goes back to the retry queue.

Checked on an AR9280 AP on ath-next with a station that announced
U-APSD through test hooks. In the groups of frames that the station's
capture shows as service periods, the last frame carried EOSP in 0 of
40 without the patch and in 54 of 55 with it.

The path carries what waits in the station's TXQs and in ath9k's retry
queues. With commit 73db52345163 ("wifi: mac80211: hold frames for
sleeping STAs on TXQs") in wireless-next that includes the frames that
arrive while the station sleeps.

An AI coding assistant (Claude) helped to find the cause and to write
the patch.

Fixes: 86a22acfcb40 ("ath9k: implement support for .release_buffered_frames()")
Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
Test: ath9k has no U-APSD client side, so the station ran test-only
changes: it announces U-APSD for all ACs, keeps its radio awake in
power save and sets the PM bit in its data frames. The AP sent a
saturating UDP stream with TOS 0xc0, the station switched power save
on and off once a second and sent a trigger frame every 30 ms; its
monitor interface recorded what arrived.

The service periods are taken from that capture (frames less than
5 ms apart, More Data set in all but the last, at most four frames),
not from a log of the driver's releases. One of the 55 groups ended
without EOSP; the capture does not show why. With both patches of the
series the count was 12 of 12.

In a first test with little backlog on the AP all groups ended with
EOSP also without the patch. I take those for releases from mac80211's
own power save buffer, which sets the bit itself; the test did not
record who released them.

 drivers/net/wireless/ath/ath9k/xmit.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/net/wireless/ath/ath9k/xmit.c b/drivers/net/wireless/ath/ath9k/xmit.c
index bf07a977047f..14e718df4a5a 100644
--- a/drivers/net/wireless/ath/ath9k/xmit.c
+++ b/drivers/net/wireless/ath/ath9k/xmit.c
@@ -480,6 +480,24 @@ static void ath_tx_count_frames(struct ath_buf *bf, struct ath_tx_status *ts,
 	}
 }
 
+static void ath9k_set_eosp(struct ath_softc *sc, struct ath_buf *bf, bool val)
+{
+	struct ieee80211_hdr *hdr = (struct ieee80211_hdr *)bf->bf_mpdu->data;
+	u8 *qc;
+
+	if (!ieee80211_is_data_qos(hdr->frame_control))
+		return;
+
+	qc = ieee80211_get_qos_ctl(hdr);
+	if (val)
+		*qc |= IEEE80211_QOS_CTL_EOSP;
+	else
+		*qc &= ~IEEE80211_QOS_CTL_EOSP;
+
+	dma_sync_single_for_device(sc->dev, bf->bf_buf_addr,
+				   ieee80211_hdrlen(hdr->frame_control),
+				   DMA_TO_DEVICE);
+}
 
 static void ath_tx_complete_aggr(struct ath_softc *sc, struct ath_txq *txq,
 				 struct ath_buf *bf, struct list_head *bf_q,
@@ -635,6 +653,7 @@ static void ath_tx_complete_aggr(struct ath_softc *sc, struct ath_txq *txq,
 		} else {
 			if (tx_info->flags & IEEE80211_TX_STATUS_EOSP) {
 				tx_info->flags &= ~IEEE80211_TX_STATUS_EOSP;
+				ath9k_set_eosp(sc, bf, false);
 				ieee80211_sta_eosp(sta);
 			}
 			/* retry the un-acked ones */
@@ -1764,6 +1783,9 @@ void ath9k_release_buffered_frames(struct ieee80211_hw *hw,
 	if (!more_data)
 		ath9k_set_moredata(sc, bf_tail, false);
 
+	if (reason == IEEE80211_FRAME_RELEASE_UAPSD)
+		ath9k_set_eosp(sc, bf_tail, true);
+
 	info = IEEE80211_SKB_CB(bf_tail->bf_mpdu);
 	info->flags |= IEEE80211_TX_STATUS_EOSP;
 
-- 
2.98.0

