Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994862;
	b=FA629sksIickZlHCPIBI2L53rp3atTn+dG3j5EF/8mf3pmfakQE597sPsG4eUu5LsiAq
	 aW8B7F7eHsM7tdBpE0DTDHKKuMrpLx5ms9tCWQJlBpxhqcw+hpR2FmlVXzXlaQ7m3SeNe
	 FfyYZivR8fHseZ6ZRoCRHnzyQEz/mrpE7CW1zpGrwFgoJIlLYtU+tewCczc1TKv/zJFQq
	 2l+HL9lJlTX2FyONmvGpA3pIxBA+VD38QgiYbZDNDlDT4sT9fJ6Wud4Sk7hm7V/t1p0QH
	 oAsHZum1BZxW3t6b2Z0PZS6DWdmXLClZ0tICbWFhU8Qfj60ZuMcql2VF7+3A4tC+GkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DdLme77Ivx9YGmXCr3WP2+eE7TX2J1QxcaRHSqjWCj4=;
	b=yhwsgiy5/WrebY8tM5ha7gV4MDeVvXwyUYLMCquwmCSBvp/XyO/LRedQQIJRNkNIDsBJ
	 7l2orZNN7p0bQk16LPZTvPyPTl95cokBlAQOCk+bBCdp2T5Rnzeu4qKgcX9p6jz5Ch4pO
	 srkbtHiHjE6/smawruQwhsrxqsGoDpNRh2fIHy1raFX3hqMfsRCRXFvU/+eXikE1xkqK5
	 IihoYiy8LfBjNEsts2pKXEMltWpYwHZu190RnuIvGpoCUaqDGaBq4R/m9y8w34lI1oU++
	 QEjxfh95Ks8lEL1QqMiCbp/2RrC8Is4Lo7dlBPPrmgxsMPRIXLVZH0C3alk7MNoMMnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yaAvNZ1N;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F3FD606A6B5
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 03:01:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F3FD606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yaAvNZ1N
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c59f8a10782so77573666b.2
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 19:01:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994861; x=1798599661; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DdLme77Ivx9YGmXCr3WP2+eE7TX2J1QxcaRHSqjWCj4=;
        b=yaAvNZ1NooJPdnNVcVVyjRXZ2rT9lOvXTDdH7gF+0jPQsUg05+QhhhnnXGf8C7v+Gm
         a3bH1gh7fgfjZZnu8D+Nv+DAEyIatW/6Aykx9Y+2PlPG+qM/TcIjes/CdZ1UHm8h7ZRL
         ImyYO1eMvBIykhqGkUFZXOHsDLVP3hHcAIMkLGzAgpMzPmk9/UgYerlvvdt4oe9nhpNi
         VwrTj8fl4AgjOShlWIyP0NApoM9GCULR4pKeSRvqemY6XzXhgWSD0BRxL4eUft+bM/Pi
         3xXoBVlEhsp26aQjRERsFbemd+APdKDGaCgmIdKXR0llalFV8Sf8NB+z6v3rF3jLQSyW
         2GBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994861; x=1798599661;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DdLme77Ivx9YGmXCr3WP2+eE7TX2J1QxcaRHSqjWCj4=;
        b=EfQo8gJ4LPhPV9O/G1+GUYxJCMOWU+0kasN+tEaOObG0B4wggRGzz/YwR0RMVd8pXa
         rP8RvwLF4TdfAYh/v7zOb0XDdchs2rqtkVG0X6kl8bBYHxUr9W43xglH6KnMLe+UtYne
         VNPvJ7+rxS7DofbJ9zR5XxRYlqh1cXsOAdNPSTJaF8c6YXvFHVBZ1jkL2PJpey118lSP
         kJ52hDDide51h7ofY0F418NIhDVJUg5HkzyB+fegk7Bgi92TtvPkp+IZZi2Co/t2doDS
         YhJiz34/CfPVtAnUxBDHZfHgKdE9SP88ukWZ9aUvEIRZBTUt0QflkGdsHrBHBncUQB9u
         ZH+Q==
X-Gm-Message-State: AB4q+uEIzqb+C/Wsa/dIla1rQ+Fk4yNJf5j4qLNxfPR0SJH8W8bwpWMK
	Qr+0ObMuT7fxbSHZLwufMvyeu8SOV1cALFcu7KQkk1JOLstQk0UIFebr9u7DGxZHcw==
X-Gm-Gg: AZFdTZfpxEtt4oR/zFOwBeOE/zqDRAbddOQ5gFobOhLhJS/NG2YhTOQ0++2MugXUxcR
	aynEYQC4iwRvwYKYZkeA6AVGy2+cy72Y2b/6EWJHu4Z6fvvaSvYsCdTXYzOrVg60Z72x+h84Zme
	n61kco1bZAxf3yhUDo09F53r+SzqVM4JLa99m6lPKxepe13rA+JI4/lsxgguhoHalcq6RC6502p
	ct2l0Gr5ZNBOp52MTHsTrGnDC6PqWisOZRyyRj8bXPPgkb20fFJt59Spoh5PiYmx3UMoK1Y5DZE
	Zo5Yx/Pvqkvl41GRS3oSXvKR6xrlhJmbm285/KoHjVb1DqAuQBXQ1FqS9Y+SR6cnmKj0aN9gwyJ
	d63q1C00hqVLCaOHwOBvEDEPhm1ZGFR754HkQ/HWdLPfXNtwTbrh0Bnms6WX/+e1NUbK4e05U44
	axuPkkT1SIWBh0bHdCXfUdQoCMA/X0NgdWwAq8LqYRHRSkU5lPnhFeLRUblNEjJVKGwjKv1OKw0
	feXc55x3bXhyJK2FzOsuHmXyA6VCThnaFCRoWRtJiz2eP7ikVgfIrx8vYvyZDZ7IIAStIzSFtTr
	P0eHFutkplH7VC2OqBnwfmnBfLXjwo8H9GeFmqguRA2LO5EtTyHU1K/G0qaX99OZdk9isS6mLxP
	X1+BeLtTAlz8DbpnZ6ZqS9ieQMCKD571rd/tIhyfIxa9xgNBx8szxO5lGYM33m5goGfGKPHywvk
	yQQ7/7W8mlejikNrUTDQtCTh4sjpEI3VsjdR8rWF5FPVnUvOH+sNSDefzFUEmsHnyVH84jlRjKB
	ZJvXmXJqijIuRYFzxF56087Xw8nTlURq589uUiG6Gw8rQKNOl8RTjq0HLYyG/Kkz4eyTca13T8W
	bgy/N2GF3P86vbCHvgDaqPSWBdDE4Y00GQ==
X-Received: by 2002:a17:907:3e9d:b0:c51:5f6:cf70 with SMTP id a640c23a62f3a-c59ea5d4b49mr279723866b.1.1797994860581;
        Tue, 22 Dec 2026 19:01:00 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.00.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:00:59 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next v5 03/15] wifi: ath11k: drop decapped frames with a source other than the station
Date: Wed, 23 Dec 2026 04:00:37 +0100
Message-ID: <17001b3b6693f90fc782564b3f0a19d776f45c8a.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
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

With Ethernet decap (frame_mode=2) ath11k does not compare the source
address of a received MSDU with the station that sent it. The firmware
passes the fourth address of a 4-address frame through as that source, also
for a station the AP has not set up for 4-address use. Such a station can
send under any address, and a bridge on the AP learns that address on the
Wi-Fi port. mac80211 makes this check only for the A-MSDU subframes it
splits itself.

On an AP vdev, drop a frame whose source is not the address of the station,
unless the station uses four addresses.

hostapd sets up a WDS station when mac80211 reports a 4-address frame of
it. Hand that frame to mac80211 with its 802.11 header: on an AP interface
mac80211 reports and drops it. ath12k does the same.

Compare the address after base_lock is dropped, because it is the first
read of the payload and TX completions take the same lock. The RX and TX
paths do not hold the lock use_4addr_set is written under, use READ_ONCE()
and WRITE_ONCE() for it.

Fixes: 2167fa606c0f ("ath11k: Add support for RX decapsulation offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.h  |  2 +
 drivers/net/wireless/ath/ath11k/dp_rx.c | 90 ++++++++++++++++++++++---
 drivers/net/wireless/ath/ath11k/dp_tx.c |  2 +-
 drivers/net/wireless/ath/ath11k/mac.c   |  2 +-
 4 files changed, 83 insertions(+), 13 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef24..23ac48920c442 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -131,6 +131,8 @@ struct ath11k_skb_rxcb {
 	bool is_continuation;
 	bool is_mcbc;
 	bool is_eapol;
+	/* converted back to an 802.11 frame */
+	bool eth_native;
 	struct hal_rx_desc *rx_desc;
 	u8 err_rel_src;
 	u8 err_code;
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index e31cb1099d260..c5ba68a233522 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2243,7 +2243,8 @@ static void ath11k_dp_rx_h_undecap(struct ath11k *ar, struct sk_buff *msdu,
 		/* PN for mcast packets will be validated in mac80211;
 		 * remove eth header and add 802.11 header.
 		 */
-		if (ATH11K_SKB_RXCB(msdu)->is_mcbc && decrypted)
+		if ((ATH11K_SKB_RXCB(msdu)->is_mcbc && decrypted) ||
+		    ATH11K_SKB_RXCB(msdu)->eth_native)
 			ath11k_dp_rx_h_undecap_eth(ar, msdu, first_hdr,
 						   enctype, status);
 		break;
@@ -2275,24 +2276,73 @@ ath11k_dp_rx_h_find_peer(struct ath11k_base *ab, struct sk_buff *msdu)
 	return peer;
 }
 
-static void ath11k_dp_rx_h_mpdu(struct ath11k *ar,
-				struct sk_buff *msdu,
-				struct hal_rx_desc *rx_desc,
-				struct ieee80211_rx_status *rx_status)
+/*
+ * The hardware takes the source of an Ethernet-decapped frame from address 4
+ * of a four-address frame, which a station can send although the access point
+ * did not set it up for four addresses.
+ */
+static bool ath11k_dp_rx_h_peer_is_3addr_sta(struct ath11k_base *ab,
+					     struct ath11k_peer *peer)
+{
+	struct ath11k_sta *arsta;
+
+	lockdep_assert_held(&ab->base_lock);
+
+	if (!peer->sta)
+		return false;
+
+	arsta = ath11k_sta_to_arsta(peer->sta);
+
+	return arsta->arvif->vdev_type == WMI_VDEV_TYPE_AP &&
+	       !READ_ONCE(arsta->use_4addr_set);
+}
+
+static bool ath11k_dp_rx_h_eth_sa_valid(struct sk_buff *msdu, const u8 *addr)
+{
+	struct ethhdr *eth = (struct ethhdr *)msdu->data;
+
+	return msdu->len >= ETH_HLEN && ether_addr_equal(eth->h_source, addr);
+}
+
+/*
+ * Only the descriptor of the first MSDU of an MPDU holds the 802.11 header. In
+ * the others the sender decides what is in its place.
+ */
+static bool ath11k_dp_rx_h_has_a4(struct ath11k_base *ab, struct sk_buff *msdu,
+				  struct hal_rx_desc *rx_desc)
+{
+	struct ieee80211_hdr *hdr;
+
+	if (!ATH11K_SKB_RXCB(msdu)->is_first_msdu)
+		return false;
+
+	hdr = (struct ieee80211_hdr *)ath11k_dp_rx_h_80211_hdr(ab, rx_desc);
+
+	return ieee80211_has_a4(hdr->frame_control);
+}
+
+static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
+			       struct sk_buff *msdu,
+			       struct hal_rx_desc *rx_desc,
+			       struct ieee80211_rx_status *rx_status)
 {
 	bool  fill_crypto_hdr;
 	enum hal_encrypt_type enctype;
+	bool check_sa = false;
 	bool is_decrypted = false;
 	struct ath11k_skb_rxcb *rxcb;
 	struct ieee80211_hdr *hdr;
 	struct ath11k_peer *peer;
 	struct rx_attention *rx_attention;
+	u8 peer_addr[ETH_ALEN] __aligned(2);
 	u32 err_bitmap;
+	u8 decap;
 
 	/* PN for multicast packets will be checked in mac80211 */
 	rxcb = ATH11K_SKB_RXCB(msdu);
 	fill_crypto_hdr = ath11k_dp_rx_h_attn_is_mcbc(ar->ab, rx_desc);
 	rxcb->is_mcbc = fill_crypto_hdr;
+	decap = ath11k_dp_rx_h_msdu_start_decap_type(ar->ab, rx_desc);
 
 	if (rxcb->is_mcbc) {
 		rxcb->peer_id = ath11k_dp_rx_h_mpdu_start_peer_id(ar->ab, rx_desc);
@@ -2306,11 +2356,24 @@ static void ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 			enctype = peer->sec_type_grp;
 		else
 			enctype = peer->sec_type;
+		if (decap == DP_RX_DECAP_TYPE_ETHERNET2_DIX &&
+		    ath11k_dp_rx_h_peer_is_3addr_sta(ar->ab, peer)) {
+			ether_addr_copy(peer_addr, peer->addr);
+			check_sa = true;
+		}
 	} else {
 		enctype = ath11k_dp_rx_h_mpdu_start_enctype(ar->ab, rx_desc);
 	}
 	spin_unlock_bh(&ar->ab->base_lock);
 
+	/* The payload is not in the cache yet: read it without base_lock */
+	if (check_sa && !ath11k_dp_rx_h_eth_sa_valid(msdu, peer_addr)) {
+		if (!ath11k_dp_rx_h_has_a4(ar->ab, msdu, rx_desc))
+			return -EINVAL;
+		/* mac80211 reports it to hostapd before it drops it */
+		rxcb->eth_native = true;
+	}
+
 	rx_attention = ath11k_dp_rx_get_attention(ar->ab, rx_desc);
 	err_bitmap = ath11k_dp_rx_h_attn_mpdu_err(rx_attention);
 	if (enctype != HAL_ENCRYPT_TYPE_OPEN && !err_bitmap)
@@ -2344,13 +2407,14 @@ static void ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 			       enctype, rx_status, is_decrypted);
 
 	if (!is_decrypted || fill_crypto_hdr)
-		return;
+		return 0;
 
-	if (ath11k_dp_rx_h_msdu_start_decap_type(ar->ab, rx_desc) !=
-	    DP_RX_DECAP_TYPE_ETHERNET2_DIX) {
+	if (decap != DP_RX_DECAP_TYPE_ETHERNET2_DIX) {
 		hdr = (void *)msdu->data;
 		hdr->frame_control &= ~__cpu_to_le16(IEEE80211_FCTL_PROTECTED);
 	}
+
+	return 0;
 }
 
 static void ath11k_dp_rx_h_rate(struct ath11k *ar, struct hal_rx_desc *rx_desc,
@@ -2487,6 +2551,7 @@ static void ath11k_dp_rx_deliver_msdu(struct ath11k *ar, struct napi_struct *nap
 	u8 decap = DP_RX_DECAP_TYPE_RAW;
 	bool is_mcbc = rxcb->is_mcbc;
 	bool is_eapol = rxcb->is_eapol;
+	bool eth_native = rxcb->eth_native;
 
 	if (status->encoding == RX_ENC_HE &&
 	    !(status->flag & RX_FLAG_RADIOTAP_HE) &&
@@ -2543,7 +2608,7 @@ static void ath11k_dp_rx_deliver_msdu(struct ath11k *ar, struct napi_struct *nap
 	 * eapol packets are sent in slow path.
 	 */
 	if (decap == DP_RX_DECAP_TYPE_ETHERNET2_DIX && !is_eapol &&
-	    !(is_mcbc && rx_status->flag & RX_FLAG_DECRYPTED))
+	    !eth_native && !(is_mcbc && rx_status->flag & RX_FLAG_DECRYPTED))
 		rx_status->flag |= RX_FLAG_8023;
 
 	ieee80211_rx_napi(ar->hw, pubsta ? &pubsta->deflink : NULL, msdu, napi);
@@ -2648,7 +2713,9 @@ static int ath11k_dp_rx_process_msdu(struct ath11k *ar,
 	}
 
 	ath11k_dp_rx_h_ppdu(ar, rx_desc, rx_status);
-	ath11k_dp_rx_h_mpdu(ar, msdu, rx_desc, rx_status);
+	ret = ath11k_dp_rx_h_mpdu(ar, msdu, rx_desc, rx_status);
+	if (ret)
+		goto free_out;
 
 	rx_status->flag |= RX_FLAG_SKIP_MONITOR | RX_FLAG_DUP_VALIDATED;
 
@@ -4040,7 +4107,8 @@ static int ath11k_dp_rx_h_null_q_desc(struct ath11k *ar, struct sk_buff *msdu,
 
 	ath11k_dp_rx_h_ppdu(ar, desc, status);
 
-	ath11k_dp_rx_h_mpdu(ar, msdu, desc, status);
+	if (ath11k_dp_rx_h_mpdu(ar, msdu, desc, status))
+		return -EINVAL;
 
 	rxcb->tid = ath11k_dp_rx_h_mpdu_start_tid(ar->ab, desc);
 
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index cac970c92806a..3e8e419b8f799 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -144,7 +144,7 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 
 	if (ieee80211_has_a4(hdr->frame_control) &&
 	    is_multicast_ether_addr(hdr->addr3) && arsta &&
-	    arsta->use_4addr_set) {
+	    READ_ONCE(arsta->use_4addr_set)) {
 		ti.meta_data_flags = arsta->tcl_metadata;
 		ti.flags0 |= FIELD_PREP(HAL_TCL_DATA_CMD_INFO1_TO_FW, 1);
 	} else {
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..558c2cf6646e3 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -5319,7 +5319,7 @@ static void ath11k_mac_op_sta_set_4addr(struct ieee80211_hw *hw,
 
 	if (enabled && !arsta->use_4addr_set) {
 		ieee80211_queue_work(ar->hw, &arsta->set_4addr_wk);
-		arsta->use_4addr_set = true;
+		WRITE_ONCE(arsta->use_4addr_set, true);
 	}
 }
 
-- 
2.53.0

