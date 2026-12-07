Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628489;
	b=r8dT5bykdQ7ZtlgbLExwl20hKbz2ilrq7cechFdRsjiaGX551Es6TP2OH6eLgVXHmxuA
	 0+ejJL8YLgjYSi/L97c8iQ9O9P9T3WmPKZMZx+eLSxaC3MTX3KIqOHQMhl36r6qtH4YM+
	 PB4gspYWBxlaSlYO5By0SyA+zteo5t24pG71jGqm97ZQCfsjJfHWTmhZkBPxo2utceoXj
	 Jkt6ghGuN8qPsDJ3Dy6nTYd+ZfCLoptAnPNtLp0pj/dXyNR+w+pPu5sY4aNCSjsQVn/v0
	 F2M/HLZXnuwhjrAlVDgNJT+R23EDlPw/fTHjNfGZDNiU8PWXkURUQ9hp2wFWjp0ZFow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VgdFYWvexpQVr+32wKLQEIIWSeBW2AqO5fIqBX3twco=;
	b=qhOBLLlgt+txwiAk0pSJDGXkyl4CKRbN0gus0y5nTZ6PxEOoyXgAhRExJDY/R5zLXjlO
	 7X7Pe3xNRKbhqsVyeUqCEEnNpNek8rANwdGlU+MUSIXJjDMoRGmAxZx+wWhvvNXTWprVo
	 TJRiNGyFCcEUx8vNhH4ZIkJDixx8TyhAWUEl3xplm8v1x7wcAgCYMIAjYoAhLr75FfvvF
	 U+cg7fTNXwfWyrzvUfeMe3OMfEeRP2GnlfMaGBuBBJWp5uqZIYxu9TEs5pYU8MRo0BYiv
	 2P/n7ljYFNVTdrrkNS+ZNhyP0xz2/to0mx/a/AXIo9TXf2g0kv02rEe56YBGNJ0fq1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nuDwCvHa;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C83606A68A
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 07:28:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24C83606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nuDwCvHa
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c50aaad19fbso357439566b.0
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 23:28:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796628487; x=1797233287; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VgdFYWvexpQVr+32wKLQEIIWSeBW2AqO5fIqBX3twco=;
        b=nuDwCvHaFsUQZBIf7+3qrDWcZlGiw/zw1wFLEeg2uUbzgjZBjZK9xYvnBxDC6piPCz
         2aTFZv+TtMRKLl4lCse/9BKlV2GhGQ6CFEb7Zq/aOWrwNq95WqoHhrgiIgNBYU7TCsnY
         Kl2fLZBpLtYt6VM5pop8GWUABcpFSo91MKGpOGS3kp9feh4darRvwQofOSdiRo+8hfgK
         vHgwRdfOuo0fcOhYEnDrwVUP/WQixMmd3+jdAIIaNr1ikKGlgf/i85GKoI2aAdXmBnI1
         99GqLMYWMA084StqUrwa4ezunZqhNVEH3Jp9SCSFFtLazkJ9hyqzceVR1U91P/+Ez0nN
         WypA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628487; x=1797233287;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VgdFYWvexpQVr+32wKLQEIIWSeBW2AqO5fIqBX3twco=;
        b=jdAXnwggoLapAdMfWKuXbNdlV7TSWbSVeym69c3U+xETaVzjCRGK9tdxnny0eI/C7B
         My0h2qHKQ5Lg2lQFRifO5qQpuSYAB827JYiva79lKr1Vh/8NCGhUPgt5ke/jipvzk50m
         yf605eywerQ6fo80yrL4HIMH18ALMyVwpxgvfFR5muhKhHoTz3t8RLjY7QekwFQuZUtV
         QIOe/PdCdVGYOKCodt7r0cxMYQom+hZhRV0B/AIZ5VJM4YtxmHuStS88bHWBIqFmLjPQ
         s8kLi85hQe95YVW0BtrZF+VRqYkQH6Viai0LotxU8oGX28lV0ELNrEI6NhZn/OaWpXs1
         c2mQ==
X-Forwarded-Encrypted: i=1; AL+hErErgjcCodr7MJXHlPGFNCGVZ3SiraLObU1hjTTH6kknmb8dPkA3mPjE/DrTtkYrY4xmsMHhf+azb67CU3dWcw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+Z8H36+rIGp4rXjVK3py59q45gH8/8Nxtwg/YpccKaJsbJTgmu
	teQKWSLMFipP387ro3hMmvW3Reox2O4VpPYx14CyOmB/CVTiEXxZY7cqAPblf28SAw==
X-Gm-Gg: AZFdTZfuFEfa5Vc1l4m8nBp4dYNk+L53M4PyduyWuBzQszQ980XpkBP/CPAyyue3aCR
	BH7hu8dpgAT0IW8nopcLbDtpUkTcF1RAhqWBqQmzmPLetBmdlY9LVZZ5ImNPogxITDfkHPea+sT
	6P4il280tXUeF1TMA+Pje1oaiT/eNvQjFftzxTorkcSUffC/aZrkyhCDElWUy3azWpyu9LAvJLk
	21h4mjP17lIzgcBNh6q0bKkgW37njnWqZ9UoWP214yRL7jd6q+vEECaGXWsSwfBkfqS9aPskZeX
	pwfzfAKnBVXAIqCL+Mdb+q5USmIELneaA2ZEbjty1UZdITZIPeEUicDVKLqccVSxgj0IbhtK0Fc
	zXuTKOzWApaGFQnrEtht+85bRgdVC6C0YliSC+ZYYByqqPO203fooBGIL46vGYad36vHuXPFzUN
	fc9mhLoqXKW71RbxUs23oHpkcUydJppnT9Iyp15Ng6Na1djZo5npzsaWItnjXebI78OdEq1BQmd
	v2/r6IGzT5uNJfQkC+AizVZ78N67EsLnZNL6Dnt8lKGg5s1eGd3sSaoMolzEyO+rE4fQJAZDnc7
	JhV9Hf3WM5IxDXhr1+uGbyN6rM5/Ajpep24q8uH+uj2C7R9mNBD6DXkwUw6uA/FnIqAHrqRVt0p
	qz/J4a6XQ4zPDVliPWWWTKc1gKMyDmj+HQDwKjWnrb5XWSFRjB6v1sauSZB7RNhyChEDVXLZO6w
	qlytTlX5gij9Rp4LXATjDqw0nLBRdxCGG9krT2ycp6F5HjILxi0OMhRpRw0XI6kCMtzgyJ2JAfM
	IZCQ+0B5K8lTi1PG+9lyOoRH6lEDr6vndq956/KX/fERmcv9gj07DUmxSCJaTboEcvRqVOrZEWL
	u17kmaaZrIEMsFxxdhqFFYiNOebshWj6zgSlBLgXVNY=
X-Received: by 2002:a17:907:3e1a:b0:c52:1ac1:9cbb with SMTP id a640c23a62f3a-c526185ac21mr547389766b.0.1796628486671;
        Sun, 06 Dec 2026 23:28:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff0c6.dip0.t-ipconnect.de. [84.175.240.198])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b92b1sm400830366b.6.2026.12.06.23.28.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:28:06 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Praneesh P <praneesh.p@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Mark Ruvald Pedersen <wabsie@gmail.com>,
	Rosen Penev <rosenp@gmail.com>
Subject: [PATCH ath-next v2 07/10] wifi: ath11k: look the peer of a received MSDU up once
Date: Mon,  7 Dec 2026 08:27:48 +0100
Message-ID: <20261207072751.1536114-8-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207072751.1536114-1-julius@bairaktaris.de>
References: <20261207072751.1536114-1-julius@bairaktaris.de>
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

ath11k_dp_rx_h_mpdu() looks up the peer of each MSDU by its peer id in the
rhashtable, under base_lock, for the cipher, and
ath11k_dp_rx_deliver_msdu() looks it up again for the station it hands to
mac80211, under a second hold of the lock. In a profile of bridged uplink
at 900 Mbit/s (IPQ8074, one run) the lookup and its hash take 1.7 % of
all samples (ath11k_peer_find_by_id() 1.12 %, rhashtable_jhash2()
0.62 %).

Keep the station ath11k_dp_rx_h_mpdu() found in the frame's control
block, and have ath11k_dp_rx_deliver_msdu() take it from there. mac80211
then gets the station of the peer whose cipher the frame was handled
with, where two lookups could find different peers if the peer table
changed between them. The station is used after the lock and in the same
NAPI poll, as ath11k_dp_rx_deliver_msdu() used the station of its own
lookup after the lock. A frame that does not pass ath11k_dp_rx_h_mpdu(),
from the monitor and error paths, still looks its peer up; the mark is
cleared where those frames are reaped and when it is read. For a
frame that takes the station from its control block, the debug message
prints the station's address.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: rebased on the RX fixes v4 12/14: a frame whose peer is still looked
up here prints the peer address copied under base_lock.

 drivers/net/wireless/ath/ath11k/core.h  |  3 ++
 drivers/net/wireless/ath/ath11k/dp_rx.c | 41 +++++++++++++++++++------
 2 files changed, 35 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef24..4eb40e674c14d 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -131,6 +131,8 @@ struct ath11k_skb_rxcb {
 	bool is_continuation;
 	bool is_mcbc;
 	bool is_eapol;
+	/* sta holds the station of the peer ath11k_dp_rx_h_mpdu() found */
+	bool sta_valid;
 	struct hal_rx_desc *rx_desc;
 	u8 err_rel_src;
 	u8 err_code;
@@ -140,6 +142,7 @@ struct ath11k_skb_rxcb {
 	u8 tid;
 	u16 peer_id;
 	u16 seq_no;
+	struct ieee80211_sta *sta;
 };
 
 enum ath11k_hw_rev {
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 06d6bfe15f784..f112a6613081c 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2583,6 +2583,14 @@ static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 
 	spin_lock_bh(&ar->ab->base_lock);
 	peer = ath11k_dp_rx_h_find_peer(ar->ab, msdu);
+	/*
+	 * For ath11k_dp_rx_deliver_msdu(): the station of the peer whose
+	 * cipher the frame is handled with, from the same hold of the lock.
+	 */
+	BUILD_BUG_ON(sizeof(struct ath11k_skb_rxcb) >
+		     sizeof_field(struct sk_buff, cb));
+	rxcb->sta = peer ? peer->sta : NULL;
+	rxcb->sta_valid = true;
 	if (peer) {
 		if (rxcb->is_mcbc)
 			enctype = peer->sec_type_grp;
@@ -2796,17 +2804,29 @@ static void ath11k_dp_rx_deliver_msdu(struct ath11k *ar, struct napi_struct *nap
 	if (!(status->flag & RX_FLAG_ONLY_MONITOR))
 		decap = ath11k_dp_rx_h_msdu_start_decap_type(ar->ab, rxcb->rx_desc);
 
-	spin_lock_bh(&ar->ab->base_lock);
-	peer = ath11k_dp_rx_h_find_peer(ar->ab, msdu);
-	if (peer) {
-		pubsta = peer->sta;
-		/* the peer may be freed once base_lock is dropped */
-		if (IS_ENABLED(CONFIG_ATH11K_DEBUG)) {
-			memcpy(peer_addr, peer->addr, ETH_ALEN);
-			addr = peer_addr;
+	/*
+	 * The station ath11k_dp_rx_h_mpdu() found for the frame, if it ran,
+	 * so that mac80211 gets the station whose cipher the frame was
+	 * handled with.
+	 */
+	if (rxcb->sta_valid) {
+		rxcb->sta_valid = false;
+		pubsta = rxcb->sta;
+		if (pubsta)
+			addr = pubsta->addr;
+	} else {
+		spin_lock_bh(&ar->ab->base_lock);
+		peer = ath11k_dp_rx_h_find_peer(ar->ab, msdu);
+		if (peer) {
+			pubsta = peer->sta;
+			/* the peer may be freed once base_lock is dropped */
+			if (IS_ENABLED(CONFIG_ATH11K_DEBUG)) {
+				memcpy(peer_addr, peer->addr, ETH_ALEN);
+				addr = peer_addr;
+			}
 		}
+		spin_unlock_bh(&ar->ab->base_lock);
 	}
-	spin_unlock_bh(&ar->ab->base_lock);
 
 	ath11k_dbg(ar->ab, ATH11K_DBG_DATA,
 		   "rx skb %p len %u peer %pM %d %s sn %u %s%s%s%s%s%s%s %srate_idx %u vht_nss %u freq %u band %u flag 0x%x fcs-err %i mic-err %i amsdu-more %i\n",
@@ -3168,6 +3188,7 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 			continue;
 		}
 
+		rxcb->sta_valid = false;
 		rxcb->is_first_msdu = !!(desc->rx_msdu_info.info0 &
 					 RX_MSDU_DESC_INFO0_FIRST_MSDU_IN_MPDU);
 		rxcb->is_last_msdu = !!(desc->rx_msdu_info.info0 &
@@ -4664,6 +4685,7 @@ int ath11k_dp_rx_process_wbm_err(struct ath11k_base *ab,
 			continue;
 		}
 
+		rxcb->sta_valid = false;
 		rxcb->err_rel_src = err_info.err_rel_src;
 		rxcb->err_code = err_info.err_code;
 		rxcb->rx_desc = (struct hal_rx_desc *)msdu->data;
@@ -5574,6 +5596,7 @@ static int ath11k_dp_rx_mon_deliver(struct ath11k *ar, u32 mac_id,
 		rxs->flag |= RX_FLAG_ONLY_MONITOR;
 		ath11k_update_radiotap(ar, ppduinfo, mon_skb, rxs);
 
+		ATH11K_SKB_RXCB(mon_skb)->sta_valid = false;
 		ath11k_dp_rx_deliver_msdu(ar, napi, mon_skb, rxs);
 		mon_skb = skb_next;
 	} while (mon_skb);
-- 
2.53.0

