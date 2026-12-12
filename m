Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051344;
	b=2p4r6VNhbMHh5sucgicnysDna9SCHEX7az2Rmx3WT711MNdzjIAQ6dLmPdfknPGIt5L6
	 h0koJBWV6OBHHvN2Bu+nZWljDQZIGc0jUPO11XsXqISbCWJD5JbGN4x7WX1gmoe6KkaV3
	 HfuG+uxlId8kRgiFvIc/qQdJfO1b5dOZi8cztYX8t6Die0aE2aZxlmmfQq2PJK1b4fwAa
	 UBVuKPkD1AGKReNhoxNaLVcH9a8ZyRRCzskSPczSXO+d2qwgLEdY6e32C/u/93ync8piK
	 iNUmQLfmrGAQNBXkIO42brX2Ppp13MOW3j7PwMmRvvOfM8KgxSVSolOBDqACiAxmepg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MU7k/AtFvEx2Dt6vkKlO/Nb7EYwTOLGS7UAyksqsd08=;
	b=pq+JhGi4aQpgmOeYtSviJUuBObJ/fevgNXBVCVZ7wDC+UkP5k4dFhtlhkGs4ujMfBp4p
	 4lwgTdFKp2bCEXUpZzX2qY1GaJExdqkNlUOpaf/fdJx3gqNdPue2fm7VIoFuG/6lUs+bk
	 gR61tTQmjqK0flekHa4irdAUgPrM8Phw1PrElcL/XGrCqfeDpPQ6vil/ypNIyRynyTXx1
	 v/kZufYVAU1bRSd7EmczBfZvwvxMefKkTUnnxU0Cb5s+1AlJUJRiCkfRnEtc3kfDOl44/
	 7u4lKrfypn5YmoRXOpj06BqZNHSS56CRkaLplAmEqGFtF2CQiwjks7Xccw5l6Wo3rQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4NkHw8I;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6B5606A69B
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 04:55:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C6B5606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4NkHw8I
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f49818eafcso3781025ad.0
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 20:55:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051342; x=1797656142; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MU7k/AtFvEx2Dt6vkKlO/Nb7EYwTOLGS7UAyksqsd08=;
        b=J4NkHw8IHrvrF6hTmWRCb5BvgDq7M+nxirmM0H75kilLOuw5U05BKscUdJ1eWjZsJ4
         eDRVUBpQdoQ8X8sVt0XXj0hEJrJ9vLZS0s8/am2yM/ON0kr89dYlVFjPiono4dlUCRNK
         BkZZAak4EZscEi6GrvEeDWpS/qaAPlk6rZeOrcLUnYHBPAv2sxVnvs924hYPrZv8OxOr
         leDUwd1ylJkzokN5D9prXD4tVM31TwKqHBFGXHsmOpFr54MvRQpowp24auWYXBv4hatD
         HvxtsPlIVvR2IO7HkzjW9oCMSUMiIiXEXRiBxw/XAt8LR2cuA69EZjgFEevBIba7IQj4
         ecwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051342; x=1797656142;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MU7k/AtFvEx2Dt6vkKlO/Nb7EYwTOLGS7UAyksqsd08=;
        b=oH9nhFdiVcGdFUm+V3tLuqBN9HbLgAr7HWuCRS9lF7D2RdCReVZIVtX59xSBEtbjID
         QJgKdLYgd7VC3AWQ6L1pjB+A/7wT26/sjmXYsV+3aSDa5ZrQpnk7KFkvSdZS/UD+aTLh
         jGI6zGyAOzrUNnFH5B6qXNt7masnDfk7YRnxHQ9HPk1drny8GnVRdJS7O7ChWHnorJWQ
         lspIX5pjzJMD7B2rjw4QNFYBielS6I6RmuXWLq8q0PNlzcspDVtlD57G4h7a4Isu08iT
         TbB3sdCt8Y8Of7wQlMWqOjPRtfE5Vy44JR/paCEroaiCv0ml3dGr+9F16LlZWzG4ZR1r
         o56g==
X-Forwarded-Encrypted: i=1; AL+hErFqmaZ8YoQTN91KwfszAg3pVouqVaSsShQqk/XK8YlNNBwop/IkM9TUlLSWQGewnrqDg770h/21CaZzBqnIIA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEsVl8Cu4Lgm1mnyu8Uxumd2tjIC+ZmQZNXyStWXwA/oUII9PN3
	whmk9ATDK9LoRW2M3kDRO8P20Llyg++fytohSj+IEzDfeLJwZOZdS8D54lguuw==
X-Gm-Gg: AZFdTZeh0dnMc5bt1fHetupFndIRdw/wLVT4RStXJJHejoTei4KQNF3APL3ZupOCJ0g
	QBIwoR8l5eCUeYiTmCUguiRHW5qnfjQfpcqmgXKfXQkFhKY98wtGDpKdndtgZinpfdVRoW6M+yX
	p5VvI1Rq325g0ljTFLGkUs8CYHnKCtTBwLZDL+2dKuLqth2gTmHlQWR5T9OiJY9CBWqyt4g62fN
	SQNFPk3zYaTWF/IKQ6c0W7zFmoUXx7zBM28v4WVagb/2Kx/18bzZH1e5j1D7LU4ckv/LxD+qF8k
	htJ5ElM15Vm7PaDvU9Z7iF4PdkPrjIelP087vw0YtJ1BKKyo05CMPg5cwuPyMvJMMRO6JQmghlK
	zZj+HlEAhZZKTaxsYFmF/pnSMe55dTIeytkgb6l/LHP0OQWwrhb+MZYEZhBZEtZic4o85cTQQGF
	Vcoq4gL1Tf12bjJw0WpLvvcnKBsh7kQaZD7FjGB8fZAdB3zzxaOdrKsMbIDBGWrasCkybDnP75k
	lH8CYx0eksbXkhHvvseC7r1NsnBT16EC804M9hzv4TUQUsOaBKRZzW8Dzu4SvJoJM1w8h3hieoo
	w05GXlP6EPLzgK6yk9tXgXenvhWECDvbEFC/0eJNIs+u03e4BFwqa1aULSaeG7lX00VNECrwLii
	nv+CfYW71yX7soS2/ZYJaJ1qimGmBu4pBGbA31cg2YFVhi1SM6yxhdjViseICXst0h1gshXK6f7
	d9li0RGjVAk4Rg1sRtHMB5HMHniKbmfvn+34uHx/0GcTx2wzw161KneIbSk1UJBbo14MHNDzqMm
	VTMDpnq
X-Received: by 2002:a17:903:37cc:b0:2ef:fcd8:df75 with SMTP id d9443c01a7336-2f4a92cf805mr58715ad.36.1797051342506;
        Fri, 11 Dec 2026 20:55:42 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:42 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v3 05/10] wifi: mt76: keep skipped txqs scheduled while off-channel
Date: Fri, 11 Dec 2026 20:55:22 -0800
Message-ID: <20261212045527.1437149-6-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212045527.1437149-1-rosenp@gmail.com>
References: <20261212045527.1437149-1-rosenp@gmail.com>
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

mt76_txq_schedule_list() takes a txq from ieee80211_next_txq() before it
checks whether the phy is off-channel or in reset, and skips it if so.
ieee80211_next_txq() has already taken the txq off mac80211's schedule
list at that point, and only ieee80211_return_txq() or a new frame for
the txq puts it back. The txq is never returned, so the frames it holds
stay queued after the phy is back on its channel, until another frame
is queued to the same txq.

On an MT7612U station, any frame queued during the off-channel part of a
software scan was stuck like this. With a single ping running, that took
the link down for 4 to 27 seconds after every off-channel scan: one
frame sat in the TID 0 txq for the whole stall (mac80211 debugfs aqm
backlog 1), no data frame left the radio (air capture), and ping's
sendto() failed with EAGAIN because the stuck frame held its small send
buffer. mac80211's QoS Null probes, which don't go through the txq, kept
going out meanwhile.

Return the skipped txqs once the scheduling round is over, so that the
tx worker that __mt76_set_channel() schedules after the channel switch
finds them again. They are not returned right away: with airtime
fairness, ieee80211_return_txq() puts a station txq with frames back at
the head of the schedule, where ieee80211_next_txq() would find it again
and end the round. On a device with several radios sharing one wiphy,
the txqs of the radios that are on their channel would then never be
reached. Keep the skipped txqs in an array on the stack rather than on a
list through the txq: the reset paths of mt7615, mt7915 and mt7996 run a
scheduling round while the tx worker can be running one, and both can
get the same txq. If more txqs are skipped than the array holds, the
rest are returned right away.

With this, over six off-channel scans with a 10 Hz ping, the longest
gap went from 27.3 s to under 0.9 s.

Fixes: 716cc146d580 ("wifi: mt76: add multi-radio support to tx scheduling")
Link: https://github.com/openwrt/mt76/issues/1144
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/tx.c | 37 +++++++++++++++++++++----
 1 file changed, 31 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/tx.c b/drivers/net/wireless/mediatek/mt76/tx.c
index b022d3843473..3af99475671b 100644
--- a/drivers/net/wireless/mediatek/mt76/tx.c
+++ b/drivers/net/wireless/mediatek/mt76/tx.c
@@ -572,17 +572,21 @@ mt76_txq_send_burst(struct mt76_phy *phy, struct mt76_queue *q,
 static int
 mt76_txq_schedule_list(struct mt76_phy *phy, enum mt76_txq_id qid)
 {
+	struct ieee80211_hw *hw = phy->hw;
 	struct mt76_dev *dev = phy->dev;
+	struct ieee80211_txq *skipped[16];
 	struct ieee80211_txq *txq;
 	struct mt76_txq *mtxq;
 	struct mt76_wcid *wcid;
 	struct mt76_queue *q;
+	int n_skipped = 0;
 	int ret = 0;
+	int i;
 
 	while (1) {
 		int n_frames = 0;
 
-		txq = ieee80211_next_txq(phy->hw, qid);
+		txq = ieee80211_next_txq(hw, qid);
 		if (!txq)
 			break;
 
@@ -592,8 +596,22 @@ mt76_txq_schedule_list(struct mt76_phy *phy, enum mt76_txq_id qid)
 			continue;
 
 		phy = mt76_dev_phy(dev, wcid->phy_idx);
-		if (test_bit(MT76_RESET, &phy->state) || phy->offchannel)
+		if (test_bit(MT76_RESET, &phy->state) || phy->offchannel) {
+			/* ieee80211_next_txq() took the txq off the schedule,
+			 * and only returning it or a new frame for it puts it
+			 * back. Return it once the round is over: returned
+			 * now, it could go back to the head of the schedule
+			 * and end the round before the txqs of other radios.
+			 * Keep them on the stack: the reset paths of some
+			 * drivers run a round of their own while the tx worker
+			 * may be running one, and both can get the same txq.
+			 */
+			if (n_skipped < ARRAY_SIZE(skipped))
+				skipped[n_skipped++] = txq;
+			else
+				ieee80211_return_txq(hw, txq, false);
 			continue;
+		}
 
 		q = phy->q_tx[qid];
 
@@ -606,8 +624,10 @@ mt76_txq_schedule_list(struct mt76_phy *phy, enum mt76_txq_id qid)
 
 			ieee80211_return_txq(phy->hw, txq, false);
 
-			if (unlikely(n_frames < 0))
-				return n_frames;
+			if (unlikely(n_frames < 0)) {
+				ret = n_frames;
+				break;
+			}
 			ret += n_frames;
 			continue;
 		}
@@ -636,12 +656,17 @@ mt76_txq_schedule_list(struct mt76_phy *phy, enum mt76_txq_id qid)
 
 		ieee80211_return_txq(phy->hw, txq, false);
 
-		if (unlikely(n_frames < 0))
-			return n_frames;
+		if (unlikely(n_frames < 0)) {
+			ret = n_frames;
+			break;
+		}
 
 		ret += n_frames;
 	}
 
+	for (i = 0; i < n_skipped; i++)
+		ieee80211_return_txq(hw, skipped[i], false);
+
 	return ret;
 }
 
-- 
2.56.1

