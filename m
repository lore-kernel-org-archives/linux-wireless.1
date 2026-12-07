Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612553;
	b=SyiqEDnxDS0duLoeEA2VM/wDJ3R/rrA533cFsPEmo/kITrcEJcYegCEjx1hPXTsR3/0p
	 CRnaNXtDP78Xdo4HO4kaIBsMZU5hRuaRyNnqhxbgkU396pIvoo4OaO9GUUBMBlpXiZhRU
	 8tkw1H63HAp+a4W0yfiyq97KlJFKGGvBXVyF7MtroX82/JKsVLVLti8BXK0EYxMtacEj8
	 R4v9ccobPoJw8JWrrDe9XUCbPGp3XK4HrjjkTTilQ+mr9JCNCNc880J/xnDzKl5pPy9d2
	 u9P9K+KovSvQkRPA7cErm4rYCm2c1SFVCndlpwmV9FjKbbtslUCx77jjB89KnHZTe8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HPeJfaOrNMp03txUMgdWGY0jG9HPRAzHMxfNHbLW/mc=;
	b=0eOipjTWlXEFl04dza6uj05mM3qs7DqdyI8SwSAqm5K1TUsta9bdfEyj1v9Ixdv+7HB6
	 7PFK5Pt7wIgNaUY9Zedf9BLRPK5LII8JrMAjKsw4h06E44tCAd+umIpGzRapah/ocBdzn
	 QKCuX2TnG0EJt126K/rm2hPZH39lEm/01GAijc+XBMrBJeAELGykB7azlCxrhqK2pjHu4
	 f2BBZRlEhtwEkL9Lqxalo2ftYgI8u+VWyWu6IuJZRImgxGIVKhBRbvRP6zRM2IZXGWezI
	 6EtRTn6LfJHuq3c9k4km17bwM/MuI2o28iwM+TGIylTCseo/6uW8iEJxI6UP499FgaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ihzgRECR;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E124606A6AA
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 03:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E124606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ihzgRECR
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so229408366b.1
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 19:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796612552; x=1797217352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HPeJfaOrNMp03txUMgdWGY0jG9HPRAzHMxfNHbLW/mc=;
        b=ihzgRECRXmPA5a58lv2Rmr5OOUnYiMbZVGe5sMK8U5y5DWZDk77A4o5hU5Su8YCj/d
         Of785RhccKyHdIf99KjuZE7XFruQpKEG3os9MpNLZhMnBNxB4ApNCN65Zd7Xm/OC2mIO
         1DqUBWcC+sngaP8tPGaCy50gZ8G8RGMXN/2QGKNpFGwkSxCtGoCVcs2AEEPY/dQyavuu
         J7fsmCWYB+AnmfQzRW+dkqhWdMeue3ONt11pHIfS09jssv8EooLPJ4fLNnZVRi/X5F5F
         djYMe9O/h96qp2ZojFtMRSiEOF2vPYB9Xc5lNx/F4AV4xLuV2h8ee7rb9jgvozNBrM2R
         FVtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612552; x=1797217352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HPeJfaOrNMp03txUMgdWGY0jG9HPRAzHMxfNHbLW/mc=;
        b=b+yLF3lvY6xu60QEbuOHnyL9atQKF7EimyOWcxix77ErfwmvZAhVT4exJljkHvId8v
         PBlDymQ2KoSsqbaLfuftBujtnXn6losZ9ZiOLwFTagAeQT5vusxOgeQqYHMUSydJiEva
         68z4juo9X9mQMsRY8lI2e0qw2ykwFo3M25OMh6qTdNgHlRZVLy0NNMuzF7CtjUkuB8cu
         v50lAN4qZmc4yauW03lH3gZdxP04w95H31dq+iSNHnt6z0vrtmDVC3PN+SWkqSw2gN9/
         RQs7YCIwcq3NAUWntzqXbpNsSi4Igw5bgxAmQuBo1v7srJkBOWT6AWHlcHpqkiYisRew
         0/Pw==
X-Gm-Message-State: APuU4Z/aDdp7nfmxytg4wC41M9oeEShKC/4GxYhc934AmdqqjUFHC7hI
	/KmXnp1cIE9SbAcB39SGCY8xGsGNwKlvoNJ5M/zZLra11dJbAzeOw/Fj0EZM0GCiTQ==
X-Gm-Gg: AZFdTZcCROzbLIilJPtGFNtmixx99q/D7hIlEzsgAtChedjVPtKHWm4WOFT4YeTp+OJ
	kKnJX5QMEm5DrhoxMTx2Jabten0BMufzZDG7PxhRm38NKr2RQqXgdM8msoZ0a+cYGo8CqHTy4HV
	GjkTj3dtsYoW6WWd+Db/QM6KAWX4FTIARwch9UB6qPpxI9lRY97vnlssRnMh3dsZrgF4WB+gNIO
	UVV9XQaWbiCLHYh9ifQFYIFkQsUEtYvOv0+YxfZt7OSweyMGh9TPUeLPxsVp0LWm+Q4rfLmOo4i
	6L94yH5gRu3Jk7E9ty4Ej1ko+ltVqwbzKWKC1IMOPGBIUPik+KnD+GrdX658GMrDz2278uBW3az
	TQrWmGBaXS1WSLbCn7WTnYnAuw3YEXbTdiBRmf+QI84sY/ZDlgOQ7+c8ieD/i/p7ogs1M8mXYoi
	YZyHTI5NlLV05V/Q+D3f1NgvDBg2hvrSXzhHpW7HKVqynS4MR69Wod/edytW9ng/latg5MJnqiB
	r+rxuiS4qnNNdk9kS0q4fbvn8rcqu4Xc7RB3vxDovmvHo/ySZZxRxknK/3lq2Xulyz0AT5UBpU3
	F0n9+mwDZWNWtEU3daeALIXiZzzOK+u76/kzU1NTShSvQC7IPBk0XGtKWdJsy36AnwHOPLazU0t
	OIyqNlRQHOPvy7xtqepxMnb5HOk132+pDNrySIQzXSSs31jz0ArQ8oyAuZKcsfdXm0mPiKMYV8x
	j98wLCQ+4qBJWKP880bndVElCpfJyGNUCYfXvN5hoBk2gx+IlZnIb4aCqSafNsVk5A25bnszZX9
	FhLVMfJTEo0sHl00D9n9PLv1GVEhyTgeEpky0ofQ9co/mLyjwfJf5CkV3/0ZTtnxGKRkhk7AcEP
	UVsYUNW1zM4=
X-Received: by 2002:a17:907:d16:b0:c55:4633:c219 with SMTP id a640c23a62f3a-c554633c38bmr260777566b.25.1796612552109;
        Sun, 06 Dec 2026 19:02:32 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.22])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64bf15sm386684666b.75.2026.12.06.19.02.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:02:31 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Felix Fietkau <nbd@nbd.name>,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	miaoqing.pan@oss.qualcomm.com,
	mr.nuke.me@gmail.com,
	rosenp@gmail.com,
	yaojiale02@163.com
Subject: [PATCH ath-next v3 9/9] wifi: ath11k: count the segments of a TX batch without an atomic
Date: Mon,  7 Dec 2026 04:02:13 +0100
Message-ID: <20261207030213.849855-10-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207030213.849855-1-julius@bairaktaris.de>
References: <20261207030213.849855-1-julius@bairaktaris.de>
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

A batch the TCL segments from extension descriptors holds one reference of
its skb per segment, taken with refcount_add() when it is sent, and each
segment's completion drops one with skb_unref() in
ath11k_dp_tx_buf_put_id(). That is an atomic on the skb's reference count
line, which nothing else of the completion reads: in a profile of routed
downlink at 900 Mbit/s (IPQ8074, one run) the instruction after it takes
0.44 % of all samples.

Count the outstanding segments in the frame's control block instead, whose
line the completion of the segment reads anyway. The send sets the count
before the first descriptor is on the ring, with the frame held only by
the driver (its reference count is 1 there), and every release of an id of
the batch decrements it: the completion handler and the firmware release
paths under the id lock, and the teardown, which runs alone. The send's
failure path gives its ids back before any count exists, as it gave them
back before any reference was taken. The release that takes the count to
zero returns the frame, as skb_unref() did for the last reference, so the
frames of a batch complete and are freed in the same order as before.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3: no change.

v2: no change.

 drivers/net/wireless/ath/ath11k/core.h  |  5 +++++
 drivers/net/wireless/ath/ath11k/dp_tx.c | 17 +++++++++++------
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index cd59f79f698d5..20fec1cff4436 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -130,6 +130,11 @@ struct ath11k_skb_cb {
 	 */
 	u8 tso_try;
 	u8 tso_bad;
+	/*
+	 * Of a batch whose segments are counted here instead of in the skb's
+	 * reference count: the segments whose completion is still to come
+	 */
+	u8 tso_left;
 } __packed;
 
 struct ath11k_skb_rxcb {
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 614ca9389299e..4fe01d1e6227b 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -245,7 +245,7 @@ struct sk_buff *ath11k_dp_tx_buf_put_id(struct ath11k_base *ab,
 		ath11k_dp_tx_tso_unmap(ab->dev, map);
 		tx_ring->ext_free[tx_ring->ext_num_free++] = id;
 
-		if (!skb_unref(skb)) {
+		if (--ATH11K_SKB_CB(skb)->tso_left) {
 			*more = true;
 			return NULL;
 		}
@@ -701,9 +701,9 @@ static void ath11k_dp_tx_ext_unpad(struct sk_buff *skb, unsigned int len,
  * its segments, and the payload in the fragments. A TCP batch has one
  * descriptor for each of its segments, which also gives the segment's IP
  * length, IP ID, TCP sequence number and flags for the TCL to write into the
- * headers; every segment holds a reference on the batch, and the completion
- * of the last one reports the batch to mac80211. A frame with fragments has
- * one descriptor, and is a batch of one segment.
+ * headers; every segment holds a share of the batch's segment count, and the
+ * completion of the last one reports the batch to mac80211. A frame with
+ * fragments has one descriptor, and is a batch of one segment.
  *
  * Returns -EAGAIN, with the frame untouched, for one the TCL cannot take
  * whole. The ids, extension descriptors and ring entries of all segments are
@@ -892,7 +892,12 @@ static int ath11k_dp_tx_ext(struct ath11k *ar, struct ath11k_vif *arvif,
 	skb_cb->ar = ar;
 	skb_cb->tso_try = 0;
 	skb_cb->tso_bad = 0;
-	refcount_add(n - 1, &skb->users);
+	/*
+	 * Each segment's completion gives back one share of the frame,
+	 * counted in the control block under the id lock every release of an
+	 * id holds.
+	 */
+	skb_cb->tso_left = n;
 
 	ti.encap_type = HAL_TCL_ENCAP_TYPE_ETHERNET;
 	ti.meta_data_flags = arvif->tcl_metadata;
@@ -961,7 +966,7 @@ static int ath11k_dp_tx_ext(struct ath11k *ar, struct ath11k_vif *arvif,
 		ath11k_dp_tx_ext_unpad(skb, hdr_len, pad);
 	spin_lock_bh(&tx_ring->tx_idr_lock);
 	for (j = n; j--;) {
-		/* no reference was taken yet: release the id only */
+		/* no segment was counted yet: release the id only */
 		tx_ring->bufs[ids[j]] = NULL;
 		tx_ring->ext_free[tx_ring->ext_num_free++] = ids[j];
 	}
-- 
2.53.0

