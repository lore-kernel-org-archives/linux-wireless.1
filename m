Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994887;
	b=WTh0vt9NAAMZlMR7Rif5EAQew3jy2XB8aXTA+ihS5y+amJtuqnkRj7R7nrZyacfbbpGR
	 xEd2xGxaXv2LghLW3yULEsdS715IO5OBI374tXb50mJ3ngB5yIPaK41Gi77RTQNuTZsXM
	 PQkC7xQyJC9a1bJmtKeFQyL9POlC2KONmiBT2RcA0O0IpEvfTTaMgZaKYPPYhJvNqZMoN
	 t7WD80+BxW6yA7IR3JrB8O+9J1CScXmeaaPbRMaZ+6qDor4PJVNxxCqLCEkpR1u+68SeM
	 qrCxqINgOnWmnrV+S1gaTjDAxpNeiIrlcScLJzQf0korTGhzhvpBztUWKlFfjlJpeCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5MUE5VsKDv0D64ZEknmmDZqJ/KzGAcCMz+HKiC550K8=;
	b=JGr+jYczc1AMo0i9eoS4aZyJuedRXbGBoo2upjPevehmsG0u17P/htWR6CD09gL82f90
	 5HpsBgyCX7DEiDyGFFjXpxY3CkR9rVRcNPyv0s350Da7K/eicmWYRSFj9AJIm+5exiC5c
	 YpcuuYFf60ffR8m+I9Nj3KMWmXLJrLZPlEIxolZBIk+IldTbM1QCqBlCfLY/RsrUKOf9i
	 k0Y1HEy7c+l74IacAaFGfneLfO1FeM/RMPEWAM1SchVwKQAkRr/aQb/QvzIryJGE9xVFQ
	 ozqqJLtugbfWDHKk1EoKZ7Xros+N1HS9LoDROyhA6S4PNpTlgLNXBk5943prV7mZgag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yvlM2Rn2;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B3F60A5BDE
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 03:01:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9B3F60A5BDE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yvlM2Rn2
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c566cf8359cso235776666b.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 19:01:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994885; x=1798599685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5MUE5VsKDv0D64ZEknmmDZqJ/KzGAcCMz+HKiC550K8=;
        b=yvlM2Rn21fWTTvXNN8OiMllDlJADHlfehGi+F591+IdCYOQhoNOtfKRgRAts4PofPU
         U8vpeUhmb+tdcSiDkfyEQcgIIoXGtDBFYcass7qzobBbNsOF13HOSAct0rD1UgQNmiXw
         D5ikV4vFo7gH9JmtSRw/qBt7EOxfkA2PZmOgUEp62NALQyfiWFV5j4pSK4+FQmPk7vRr
         Qc3gnfkTdKpRZIpZWf2uwuILuE/e/Y0aHWyr8E7aR2RnEA9ZwmgkFswo+wd28YY6DTDD
         CrGUXfcUWYQSlQ8IGUHc50XGZBlKmKODOqKmSTfFoezulgwHKhgvNTpAZUQv0Wx0nER+
         ksFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994885; x=1798599685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5MUE5VsKDv0D64ZEknmmDZqJ/KzGAcCMz+HKiC550K8=;
        b=S0sa9u41Xyr57TP1rJyUvEJfllcncpEmfsc9ig8Mm428xp+im5JIrSkNLYeeyUrJYY
         RLF3Om4pOhgEEciRANPjJyuzLoAkLO62c4nHtOzBFcN2ZDAjzo89H1VFa2SjKhjIISnM
         AIrzr4IPjNQn7WxePuKTIvAdb930NzV/cdjZAPeuIjN1yvk67Glh2OYWlIbgjbT4BAAo
         yXMYQ23wyMSbkby4FczdMj2wZnNYY17bU0+9D9eYxxeLMqmarEisS0zvHx9AfQF/XS5/
         7QzYagedujVmAwnF255ZEpQT0Ujitdx+DKyfGXpyzz3xUOiklR+jBZ/tBxg27i8dWsuU
         sOXA==
X-Gm-Message-State: AB4q+uG7pZzMbid3tFqOrvNMphhjOdDfCOWpthU9NazDeFXqFCLyL3tY
	vRvlJwpAVnxaXmHQxrFXuOhlv6sLHFOnWe7X8SiWBrW4Vuek9jRlyuNs/+iO1UNThg==
X-Gm-Gg: AZFdTZdcLF0dNh78skZn0VNlj7La3sQJELdFkdJ9AM0DpVnTufjMhW/ADdecQ4XM6yS
	yaswvyjwDurOdP/KM4sgasbBu+zoUMl6YWGiaIqdeOzC1TPoC5Qr/B2H3MDZYhpyphV+0KUrrTk
	cAsyvBI4/CjoZ1wr3Sn2Xm4xIjfGAQpsPWVs5zHPnVbFkK852uzwzcl3RrykTZdoAvQmTR0aKQO
	yBa7ZqO31LMZCaWG+w3e68+29dju780+OtSDDqmExglDG+iXJeh5ToIpIMogFAMspntNmw37P7g
	ltgv1NZPkkOnocQVBtz/imDJHFXDP1EKNrzNnOooIeFFRDzVQlKHa/PyjMUBzihwgqQv2NXhPF8
	mTXB4DWtGLVF9Pt+beOOkEAhMELY/PmfEAioVJduH8UcqLn3kq7Afc+qHQqmWrdswQeGMv7Bgs5
	niWovTPQmzv2PRDQw2mSIVmmZCOI4C+EI7LccaNNdUPMSvy6J41NAUHn8RqBTozI6be25GIvo7S
	I8rpdgo2/u4qXmHyt2+7opouBhfRjLamjsKqwNYtLXgFap3DD8NTTBqF3td1ZCZAK3Y4weLU1XP
	a0jO0hKBFHScHFNPCyOjqL30ysuSJvo9qhNHpF3JcnRF0CPZshcAR7JARK+K64gLL20TMA2pZkg
	tP46Q7LWlpkjXm4IRa8CCBU+Km5zcII3Nw/JKWkKUOkBuk/lLWChxTSeZDzeTExPLK5f53m/170
	JuCLhcS3+CxDHyAL1JtmyFycoqMY8/8Bq6/lYWiBtZQzmOjeizMsBD85TIsZopQ+pSrWyeKhr9L
	NYqTJxvB0A5syBy/vT7FA8iCF99Vx2zWn+2CkoCq83QsG0YxjKf4ZrTBuN+WFQ3uhGVyiPEEhSC
	BXexaq/CJznP/pRYpoL9U9MQe9vNBh4EJQ==
X-Received: by 2002:a17:907:3f04:b0:c59:dbf5:ea21 with SMTP id a640c23a62f3a-c59ea80f02amr254660766b.36.1797994885354;
        Tue, 22 Dec 2026 19:01:25 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:24 -0800 (PST)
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
Subject: [PATCH ath-next v5 15/15] wifi: ath11k: drop a raw MPDU that comes in several MSDUs
Date: Wed, 23 Dec 2026 04:00:49 +0100
Message-ID: <40712f3d78c1469a90e6b5795491df8336d3ae74.1797994596.git.julius@bairaktaris.de>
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

With raw decap, ath11k_dp_rx_h_undecap_raw() expects the whole MPDU in one
MSDU. For any other it warns once and returns, but its callers go on and
hand the MSDU to mac80211 with its FCS and crypto trailer, or without an
802.11 header.

Report the failure and drop the frame.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 58 +++++++++++++++----------
 1 file changed, 34 insertions(+), 24 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index c0f83ca786492..9bb86a1a368b4 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2093,26 +2093,26 @@ static void ath11k_dp_rx_h_undecap_nwifi(struct ath11k *ar,
 	ether_addr_copy(ieee80211_get_SA(hdr), sa);
 }
 
-static void ath11k_dp_rx_h_undecap_raw(struct ath11k *ar, struct sk_buff *msdu,
-				       enum hal_encrypt_type enctype,
-				       struct ieee80211_rx_status *status,
-				       bool decrypted)
+static int ath11k_dp_rx_h_undecap_raw(struct ath11k *ar, struct sk_buff *msdu,
+				      enum hal_encrypt_type enctype,
+				      struct ieee80211_rx_status *status,
+				      bool decrypted)
 {
 	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
 	struct ieee80211_hdr *hdr;
 	size_t hdr_len;
 	size_t crypto_len;
 
-	if (!rxcb->is_first_msdu ||
-	    !(rxcb->is_first_msdu && rxcb->is_last_msdu)) {
-		WARN_ON_ONCE(1);
-		return;
-	}
+	/* A raw MPDU is expected in one MSDU; there is no 802.11 header or
+	 * FCS to strip in a part of one.
+	 */
+	if (WARN_ON_ONCE(!(rxcb->is_first_msdu && rxcb->is_last_msdu)))
+		return -EINVAL;
 
 	skb_trim(msdu, msdu->len - FCS_LEN);
 
 	if (!decrypted)
-		return;
+		return 0;
 
 	hdr = (void *)msdu->data;
 
@@ -2150,6 +2150,8 @@ static void ath11k_dp_rx_h_undecap_raw(struct ath11k *ar, struct sk_buff *msdu,
 			(void *)msdu->data, hdr_len);
 		skb_pull(msdu, crypto_len);
 	}
+
+	return 0;
 }
 
 static void *ath11k_dp_rx_h_find_rfc1042(struct ath11k *ar,
@@ -2227,11 +2229,11 @@ static void ath11k_dp_rx_h_undecap_eth(struct ath11k *ar,
 	ether_addr_copy(ieee80211_get_SA(hdr), sa);
 }
 
-static void ath11k_dp_rx_h_undecap(struct ath11k *ar, struct sk_buff *msdu,
-				   struct hal_rx_desc *rx_desc,
-				   enum hal_encrypt_type enctype,
-				   struct ieee80211_rx_status *status,
-				   bool decrypted)
+static int ath11k_dp_rx_h_undecap(struct ath11k *ar, struct sk_buff *msdu,
+				  struct hal_rx_desc *rx_desc,
+				  enum hal_encrypt_type enctype,
+				  struct ieee80211_rx_status *status,
+				  bool decrypted)
 {
 	u8 *first_hdr;
 	u8 decap;
@@ -2246,9 +2248,8 @@ static void ath11k_dp_rx_h_undecap(struct ath11k *ar, struct sk_buff *msdu,
 					     enctype, status);
 		break;
 	case DP_RX_DECAP_TYPE_RAW:
-		ath11k_dp_rx_h_undecap_raw(ar, msdu, enctype, status,
-					   decrypted);
-		break;
+		return ath11k_dp_rx_h_undecap_raw(ar, msdu, enctype, status,
+						  decrypted);
 	case DP_RX_DECAP_TYPE_ETHERNET2_DIX:
 		ehdr = (struct ethhdr *)msdu->data;
 
@@ -2272,6 +2273,8 @@ static void ath11k_dp_rx_h_undecap(struct ath11k *ar, struct sk_buff *msdu,
 		/* TODO: Handle undecap for these formats */
 		break;
 	}
+
+	return 0;
 }
 
 static struct ath11k_peer *
@@ -2357,6 +2360,7 @@ static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 	u8 peer_addr[ETH_ALEN] __aligned(2);
 	u32 err_bitmap;
 	u8 decap;
+	int ret;
 
 	/* PN for multicast packets will be checked in mac80211 */
 	rxcb = ATH11K_SKB_RXCB(msdu);
@@ -2426,8 +2430,10 @@ static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 	}
 
 	ath11k_dp_rx_h_csum_offload(ar, msdu);
-	ath11k_dp_rx_h_undecap(ar, msdu, rx_desc,
-			       enctype, rx_status, is_decrypted);
+	ret = ath11k_dp_rx_h_undecap(ar, msdu, rx_desc,
+				     enctype, rx_status, is_decrypted);
+	if (ret)
+		return ret;
 
 	if (!is_decrypted || fill_crypto_hdr)
 		return 0;
@@ -3442,8 +3448,11 @@ static int ath11k_dp_rx_h_verify_tkip_mic(struct ath11k *ar, struct ath11k_peer
 	}
 
 	ath11k_dp_rx_h_ppdu(ar, rx_desc, rxs);
-	ath11k_dp_rx_h_undecap(ar, msdu, rx_desc,
-			       HAL_ENCRYPT_TYPE_TKIP_MIC, rxs, true);
+	if (ath11k_dp_rx_h_undecap(ar, msdu, rx_desc,
+				   HAL_ENCRYPT_TYPE_TKIP_MIC, rxs, true)) {
+		dev_kfree_skb_any(msdu);
+		return -EINVAL;
+	}
 	ieee80211_rx(ar->hw, msdu);
 	return -EINVAL;
 }
@@ -4223,8 +4232,9 @@ static bool ath11k_dp_rx_h_tkip_mic_err(struct ath11k *ar, struct sk_buff *msdu,
 	status->flag |= (RX_FLAG_MMIC_STRIPPED | RX_FLAG_MMIC_ERROR |
 			 RX_FLAG_DECRYPTED);
 
-	ath11k_dp_rx_h_undecap(ar, msdu, desc,
-			       HAL_ENCRYPT_TYPE_TKIP_MIC, status, false);
+	if (ath11k_dp_rx_h_undecap(ar, msdu, desc,
+				   HAL_ENCRYPT_TYPE_TKIP_MIC, status, false))
+		return true;
 
 	return false;
 }
-- 
2.53.0

