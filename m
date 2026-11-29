Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795912248;
	b=fFddtfnzYREUfJpZA357cKTzuBL84Mi72B/sZ6yI+oIXh8V7b5aVN+GjUb7HrQfXllWI
	 Ega2mmF+F7d1PR9WgXowRfhilC7xKNE5uiS+7vBdoDpPn4xqq+7cHSImLAdPrh+R4R5LC
	 Xqud7/EPUAbB4XVzjhXpEl+H/whCn/jVYpZ5vDfAkY70eDZpsMilOGOWXzoAgCv6yK9kt
	 OutDPH4uF4Lx8qlH+wD/zRNp9hOBdcmFsTnEY+FsJils1K3Q8OHXd0x1mac+7EW7Aq1L/
	 fnfh2pwLmDC9IVvc1RFf4KstWirsbdffhSHFNpgWv+Jb7EsB9+AAmkmQsADkXCjzdlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795912248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TQkbM1KeVKhni4/PdT9tFsqFf4P5uyelvkKwTq3pz9g=;
	b=RNjufP4WcY3xOMPPSUA4ULEXPG+R6eaEsiomS/L6pwjiF565dyefgH0iY/yc1AsL9k7/
	 /jMR9NPiuaQTc6huKXrGisSZMSnEHmVinZYNJhc+iJr8lv/9V+5PiF+TDRHERf52GyPJw
	 e20TxfcBb5SKMVbvgr0C1L0wo5FqG2dUI3jVBOt0aML8k27Am/3C7/CJ+VHdrD/VwrnHa
	 8DXFmwkg8wkzuvkNYoljwmdInp0VYEuOUMplvOLd6aJDjOdNhnTStEikxJGhgMcRT9wss
	 ePOmkKTmCLZC5zGWdBmY/tqYJkKuxEZpfOtSTMMIMzbO3WJwq39cfQc/vOMV0xSQyMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=v1g6h6Ep;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C72A6606A329
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 00:30:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C72A6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=v1g6h6Ep
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso12285486a12.3
        for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 16:30:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795912246; x=1796517046; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TQkbM1KeVKhni4/PdT9tFsqFf4P5uyelvkKwTq3pz9g=;
        b=v1g6h6EpEKk3fNzsnudELw2rYV5sXA+U6xrqhvUpxLLzXFHZN3jaK71FTBmQd7oOc2
         kGppK8Pemba/PesVONaedgWQmQAND4DitFWgJHxYoHHJukD1RnZEe733fW1UG4fGcW64
         1QXEcs1B8jLo7pLQ+54kinufkwhq0M/qeEWihWGWYXmK2e+T0V67krLOkUDaceYwgBFs
         eywKk3Dyd50CrtnlPxuK3oBJhMew4Iwcz9ryDKq81QXcXGm0kjOwY5JLnRi/0TNVy1uU
         M5GQS4icHkKLOM2dwAVXL3dkgbvcdhn45S9BjwBMgqCcgZW8BUgvOWPQSDvZYBUuaKHx
         S2jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795912246; x=1796517046;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TQkbM1KeVKhni4/PdT9tFsqFf4P5uyelvkKwTq3pz9g=;
        b=A8fSAUoAjjU/ORXodhwjqPE5YO8ZMPJoHmONfJPuJk/jfMdS3hYdOIEJ1nPG/AIWix
         BtSypavcjYmCVZQqd7W7OurSUOYHD+no7yEcF8SUus6ZLb54/aSNbd2d6XIcEHY6H8en
         baGp6NLKMBSAt4iCQ4l2TKY5lvTEcEynVqIgYNnTE9RA2aSR/6VBXf6BbPGvtbfEFgj9
         aZouR9Kz7ePxFkohc6aREqkqA1JIMh4zfP5+rUvlqRMPJefdhduRm+37/wPdIUWTq9ta
         NSjna9DCHxTUDo+T6cY9nxmq9R+25zXMZMPWkEnavWpnrymf5S+ISer4+gBZKfYPIIaO
         fVkw==
X-Gm-Message-State: APuU4Z9LizUjnxEJrZxSyBPV2kARJocmgtvZLqJDYvXRdVe6nE5GswHz
	h90LjP7UP8TNmJtz1pydu0Od/6WtlHOTqy/jYgYSI3VyR7uymOlpI4c7szIyQSzt5w==
X-Gm-Gg: AZFdTZeZ+FMPmuxzVxk1objjkGEpepnstkitoEYvYVWWoC2sY9Yt4ZY3/NdKE7ZBpek
	BVldE8Rvxgs4baMAEXNARWq4nXl1ocdMUNxFa5oMwkIKwge3XF0ludAICCp4GWXkArQUOBdaGAA
	OawqmY2q8mCSPn3VVah6LSmElVguSBlbTjgwTp2Gme7v+LKWW/uTqS8JpwRg72Z2qTu0mxTKg0Y
	ef0teGjk0s6qlMzVyHORoKKhTMDRvO8B0ujIUkUS2bDer4exsA2Sc70zNe6tktTML2yZ7rLHKd2
	3i/67kC2fu1AmHrGd9lYir2R/I2VLSuqAGhDWwyNghD1rMof/md95mjGep8IUUl0IlntwTKLTxe
	US9kN7DLuGufUB2nWUT+3m/bTmezJMC9g0M6w1VxImvFfbsCTSxZrrG7E7Cl0vqPh+QQl3Nq1m5
	kGyDlZKSVNcghgF7prypRwgJRLqrgpnxhQkY2Z5I1qGr5W7z6qkcWO4GGrxhQNtQWFibsIyAPtg
	u+qpfscd2c4Pfw6zf5e01GlNba+9y1mFwtpFUM1/MomRN9C1XJZiDVHcvhugW7zutgTpbC1tNj1
	lEkY8fyabjQaUH8bLHhGGl/8E8PHKha5a+Wpz1OQ5S3GFysYALn4T+/ghNOAJdOeTTDhAoho96r
	bkXq0eYbPrX09OWEJWAfmqa0kpZR0E0igZV6bv9SujAlK562XoG3YUHLhq/VWpkdVw5wPDOpPfv
	O09N/S3DcHAjGmVPOra6OFhKzJtTi9jgEuQQrKFdcCRJ33ASzYrS25EOOw34jgzvwDwgOVrIWFt
	BlVFJiGSRzcaWZtVhbCdc5dWKjp3w4R6ZQg88aClAF2XG91navJcrTcV1iCG6vmLlTfqtk5Vumx
	WIBmfVxEaFUQvHRP4841Z2qpenSiHwdX7w==
X-Received: by 2002:a05:6402:13c8:b0:6b5:8695:f839 with SMTP id 4fb4d7f45d1cf-6ba37ed815dmr21344896a12.45.1795912246231;
        Sat, 28 Nov 2026 16:30:46 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1ca4ff7bsm5891713a12.8.2026.11.28.16.30.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:30:45 -0800 (PST)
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
	quic_vnaralas@quicinc.com,
	yaojiale02@163.com
Subject: [PATCH ath-next v2 6/9] wifi: ath11k: offer scatter-gather and TSO with Ethernet encap
Date: Sun, 29 Nov 2026 01:30:32 +0100
Message-ID: <20261129003035.214349-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129003035.214349-1-julius@bairaktaris.de>
References: <20261129003035.214349-1-julius@bairaktaris.de>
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

Tell mac80211 that the frames its netdevs send with Ethernet encap may
be TCP batches with fragments (NETIF_F_SG, TSO and TSO6, up to 16
segments), on a device whose TCL takes them (IPQ8074). mac80211 segments
them in software on every other path. As ath11k enables airtime queue
limits, mac80211 also segments a batch whose airtime estimate is more
than it can charge to one frame, or whose station has no known rate
yet. A batch that is dropped returns its airtime charge to its station
through ath11k_dp_tx_drop(), as the other dropped encap frames do.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: commit message: mac80211 v2 sets the encap features on every netdev
and takes them away from frames sent without encap, so the message no
longer names netdev types; it segments a batch for AQL because airtime
queue limits v7 enables AQL in ath11k, and a dropped batch returns its
charge through ath11k_dp_tx_drop().

 drivers/net/wireless/ath/ath11k/dp_tx.c |  6 ++++++
 drivers/net/wireless/ath/ath11k/dp_tx.h |  1 +
 drivers/net/wireless/ath/ath11k/mac.c   | 12 ++++++++++++
 3 files changed, 19 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 2c73c794ae1b9..9f11c41ab3898 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -15,6 +15,12 @@
 #include "peer.h"
 #include "mac.h"
 
+/* Whether the netdevs of this device offer TSO and scatter-gather */
+bool ath11k_dp_tx_tso_wanted(struct ath11k_base *ab)
+{
+	return ab->hw_params.tx_tso;
+}
+
 static enum hal_tcl_encap_type
 ath11k_dp_tx_get_encap_type(struct ath11k_vif *arvif, struct sk_buff *skb)
 {
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.h b/drivers/net/wireless/ath/ath11k/dp_tx.h
index 53b5df344ef3e..def2fc77031ac 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.h
@@ -22,6 +22,7 @@ int ath11k_dp_tx_htt_h2t_ver_req_msg(struct ath11k_base *ab);
 int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		 struct ath11k_sta *arsta, struct sk_buff *skb, int held_ring);
 bool ath11k_dp_tx_idr_has_room(struct dp_tx_ring *tx_ring, int n);
+bool ath11k_dp_tx_tso_wanted(struct ath11k_base *ab);
 int ath11k_dp_tx_gso(struct ath11k *ar, struct ath11k_vif *arvif,
 		     struct ieee80211_sta *sta, struct sk_buff *skb,
 		     int held_ring);
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index a2fd2d1fea6f1..b6077f0e39a62 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -10731,6 +10731,18 @@ static int __ath11k_mac_register(struct ath11k *ar)
 	if (ath11k_frame_mode == ATH11K_HW_TXRX_ETHERNET) {
 		ieee80211_hw_set(ar->hw, SUPPORTS_TX_ENCAP_OFFLOAD);
 		ieee80211_hw_set(ar->hw, SUPPORTS_RX_DECAP_OFFLOAD);
+
+		/*
+		 * The TCL takes a TCP batch whole, with its payload in
+		 * fragments, when the frame goes out with Ethernet encap.
+		 */
+		if (ath11k_dp_tx_tso_wanted(ab)) {
+			ar->hw->encap_netdev_features = NETIF_F_SG |
+							NETIF_F_TSO |
+							NETIF_F_TSO6;
+			ar->hw->encap_gso_max_segs =
+				ATH11K_DP_TX_TSO_MAX_SEGS;
+		}
 	}
 
 	if (cap->nss_ratio_enabled)
-- 
2.53.0

