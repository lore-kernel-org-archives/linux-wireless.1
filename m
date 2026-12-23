Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032398;
	b=D36B72qfb9qLanHetrwx5Udm2zeniPWCfFMIB31XqWFchMPeSfanpa2GTHUXDI+XXuC3
	 ix8vla0yrg66EgrerIg8oA4S/xT3B9bdzvhHFm29JArSgXHRS04VhOjuJR85zYZcD1tyJ
	 UV+RffwzgDcSMBFqfS2cqL864zqHxEzlhyjwNitOdMzlVs8hb9+xpEsn/A9NqLIrZ9Cqa
	 y+mxTKy54nd6z+K6rYl42G2DcQy+uMo6bjVc+DdCIf/xGKD3mU8KSM86TYv+roDFEqwZj
	 XM1ykTlb2Xr4hiU5mkdVgnpC7mWCNkQ1f2reS6mHqkqSCguYkYu7rvDz30whXtHsqog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VYtvi0JRomgOGOCqymsA/q/UP6GickazPw/1g9jN/zI=;
	b=nHBt1uZ9WIyG/If+4tTcPJjRPqFRwrNONGUtD8d5FX8H8WBOy50ligjGkVM7e4xmjTEj
	 0Cguq4SQ/LdyfrZ1GYdJtd6Pbu3qFZ5SRJAm7747OYAqybNQ9Gti03iXU/asocJ26AtWD
	 PZO+n+our/5yeQx7bVoALBHQefLZEUv6zZepqoBuIqfT9sm1TcsKai/oOryqIcoepq3jq
	 KStdzPzLMqo9kpsGdsGDhphGvmRunxRq5EjjGPHk56F/miq36MHHT/QcUXbBECEo81BIX
	 Aqu+6f7rCtllzzaAMfGg/wzcFTeuBHKv0Jk+nwbyB/2dYZcbJasDdwe3/MVJSKpfP9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=bUkN8HBn;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8488E606A682
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 13:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8488E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=bUkN8HBn
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso2146022a12.3
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 05:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032396; x=1798637196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VYtvi0JRomgOGOCqymsA/q/UP6GickazPw/1g9jN/zI=;
        b=bUkN8HBnMTIxTytJslcb9K3/vBC5VVzH1LdfLQ9K2cyvUXX+wOQ9icXxcGfSXl2H8X
         GKy081ZKsuPiGbVpViPeig8eit+bduxzLwPfMqYTATv4JeM2wShqtdNQlIvu23inkR7y
         ci7FDaPIHw/Jj6lQDLwbySrUModbvs6+2FMUtdjVk5OQjJ9dRh72U20t48QZKKLOMkuw
         jUqp9Xrf2vbu2eSzKpXyD+ToDfWHS7jLv02FGrzLpiFpJTzqMpH8BRJF4hj0P9p7gxNH
         bAoCv78ElYzivdya4hCUT/E/GlO4wDGeOd+/BDIn+TukCCPAd61BlawRI8KO50LrNqGV
         yxBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032396; x=1798637196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VYtvi0JRomgOGOCqymsA/q/UP6GickazPw/1g9jN/zI=;
        b=VvC3rnnpXeUCdfOV3mxd2TEK5V5Ssf9Y+ikihRJIeOkcbVFFCeuLYUtT9+a3E4OsmW
         9n35YtaVzvWWApagpHqY+vAbhNnW1J057TTu3uxIMwtcQb8GvsUxYulb1A9cJplZ6a+p
         TOjr0cSnz1atk6hpIl2L14BMSpACjw0zWN0ZrRsdXBxl8/CayC+/WHV6OQBjjkt8NI7F
         vHMc/k0KUqvYBw3zdzH/Ir4nLNgxZ0RhSYAK99ri58MYhNUoVLP5jf5CKd4VDlwwZTXF
         idW1NW+Np0WJqjwBGWQ7aa9to/idXztDmK46Fdz9Jb2kbSRcDoevhSDJWJHlv9WzWgyB
         y2Dw==
X-Gm-Message-State: AB4q+uGyZXMVOjdsNOoMQ1UrYiCjN4jLOZzE40uFTPZhi892yp1DSqsW
	fuMPurlWsvCXXcKVtckbnW6iuU4IRF9ZgCAMG0gbEKNOglML2d5/sT8uUinu83ZbPg==
X-Gm-Gg: AZFdTZdCcyHIQ7VM0cdEPk7H9pceac2TA0IIT42/8VLSrLyK5eB6k2xZlEQJ4ye4ae6
	cf0kfoahKsz0OR0yqbS9xKp/bq5s59F8pLP6YIA2mR/3TYIiCgH7M+RXJwlE9WitjvR5DxbIm8b
	bc/H+pmW2rP3eYE546kzYCAkqzWB+hTjFxkN+bhFWkWyfYPlShnK0tSb+v46oA34vAivXi9jvHS
	/gWudDlQGgZsURFoZRMrj1ucm9/86BWYVGad+maIAvTBRBBnoAlQafTqWUvBSIkptFbcnU2r6W4
	aumqOc2pewpyIVzDxKTfa2aECsyWvywtYPAUjpu85YSnoBjHBjeHYEw2tCAUWUggdaO93SPNrVx
	HibE+Eqeaa42irwy2fBxpw+Zq+HtdhLsinXQVU0w1DVaMFEep3sIVpNYToIeg3gvwquyHxhC2PX
	pD5t1O5bP1Hq5U1e+UbbQWL6GKajg42R08Md2iJ/ypIfyp31QlexFF9aZf4NQYvdsnSdRH+9FKa
	1fXHXNsBa8I8R12nLV2uLBRFiARblpA04LONmZKAkpS1FydBHfklT6IFfYkg6zrLokGy+AXbVJ2
	+lJ1ncSEafgrWGuocvvPE1g9n27xjb+78YzmTTlUzn/QWi7wjSCswkiGQzEv/vxXHa+Gd4Yk/jA
	/bdab4JEZzFiJXKFduj/pDHCfYMC2yYCvfSIcl8AqgNmGXA79dhyi4FwAAbEaYkYU5bXkH24t6f
	pl9vYQoAcoKev8Kf7xnlwSsPu1YgaU5LCa+Mat7AMg8SOL7eNNJklIZ73dJAaUoumSK5AyqcN4/
	c2ijOqgi5xTdt2xKTcbwZjgeiOMNjZyd0md62tL3rm0gsLDKmzU2XEADbAUrpqzwljnp1pTKOJB
	mO3c6zW7cl5p1NIb7xBSIVH78Os87HUB6A==
X-Received: by 2002:a17:907:b420:b0:c55:46b8:c9d1 with SMTP id a640c23a62f3a-c59ea802039mr372821466b.10.1798032395828;
        Wed, 23 Dec 2026 05:26:35 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:35 -0800 (PST)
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
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 01/14] wifi: ath11k: set up a TX frame before a completion can find it
Date: Wed, 23 Dec 2026 14:26:20 +0100
Message-ID: <6e0a020dca94a9db0077c6a127f5a14e302bf923.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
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

ath11k_dp_tx() puts a frame into the TX IDR first and encapsulates it,
maps it and fills its control block afterwards. Until then a completion
that names the new msdu_id finds a frame without a DMA address and a
radio in its control block, and frees it while ath11k_dp_tx() is still
working on it. No firmware is known to complete a frame that was not
queued to it.

When a TCL ring is full, the function also starts over for the next ring
and encapsulates the frame a second time: a protected frame in raw mode
grows by a second MIC, and a native Wi-Fi QoS frame, whose QoS control
field the first pass removed, is taken for a non-QoS frame and loses its
TID.

Set the frame up once, before it enters the IDR, and repeat only the
ring selection for the next ring.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Fixes: d687275b268b ("ath11k: Add dynamic tcl ring selection logic with retry mechanism")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 82 ++++++++++++-------------
 1 file changed, 40 insertions(+), 42 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index cac970c92806a..057230da71f61 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -110,36 +110,6 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 
 	ring_selector = ab->hw_params.hw_ops->get_ring_selector(skb);
 
-tcl_ring_sel:
-	tcl_ring_retry = false;
-
-	ti.ring_id = ring_selector % num_tx_rings;
-	ti.rbm_id = ab->hw_params.hal_params->tcl2wbm_rbm_map[ti.ring_id].rbm_id;
-
-	ring_map |= BIT(ti.ring_id);
-
-	tx_ring = &dp->tx_ring[ti.ring_id];
-
-	spin_lock_bh(&tx_ring->tx_idr_lock);
-	ret = idr_alloc(&tx_ring->txbuf_idr, skb, 0,
-			DP_TX_IDR_SIZE - 1, GFP_ATOMIC);
-	spin_unlock_bh(&tx_ring->tx_idr_lock);
-
-	if (unlikely(ret < 0)) {
-		if (ring_map == (BIT(num_tx_rings) - 1) ||
-		    !ab->hw_params.tcl_ring_retry) {
-			atomic_inc(&ab->soc_stats.tx_err.misc_fail);
-			return -ENOSPC;
-		}
-
-		/* Check if the next ring is available */
-		ring_selector++;
-		goto tcl_ring_sel;
-	}
-
-	ti.desc_id = FIELD_PREP(DP_TX_DESC_ID_MAC_ID, ar->pdev_idx) |
-		     FIELD_PREP(DP_TX_DESC_ID_MSDU_ID, ret) |
-		     FIELD_PREP(DP_TX_DESC_ID_POOL_ID, pool_id);
 	ti.encap_type = ath11k_dp_tx_get_encap_type(arvif, skb);
 
 	if (ieee80211_has_a4(hdr->frame_control) &&
@@ -193,10 +163,8 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		ath11k_dp_tx_encap_nwifi(skb);
 		break;
 	case HAL_TCL_ENCAP_TYPE_RAW:
-		if (!test_bit(ATH11K_FLAG_RAW_MODE, &ab->dev_flags)) {
-			ret = -EINVAL;
-			goto fail_remove_idr;
-		}
+		if (!test_bit(ATH11K_FLAG_RAW_MODE, &ab->dev_flags))
+			return -EINVAL;
 		break;
 	case HAL_TCL_ENCAP_TYPE_ETHERNET:
 		/* no need to encap */
@@ -204,17 +172,15 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	case HAL_TCL_ENCAP_TYPE_802_3:
 	default:
 		/* TODO: Take care of other encap modes as well */
-		ret = -EINVAL;
 		atomic_inc(&ab->soc_stats.tx_err.misc_fail);
-		goto fail_remove_idr;
+		return -EINVAL;
 	}
 
 	ti.paddr = dma_map_single(ab->dev, skb->data, skb->len, DMA_TO_DEVICE);
 	if (unlikely(dma_mapping_error(ab->dev, ti.paddr))) {
 		atomic_inc(&ab->soc_stats.tx_err.misc_fail);
 		ath11k_warn(ab, "failed to DMA map data Tx buffer\n");
-		ret = -ENOMEM;
-		goto fail_remove_idr;
+		return -ENOMEM;
 	}
 
 	ti.data_len = skb->len;
@@ -222,6 +188,38 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	skb_cb->vif = arvif->vif;
 	skb_cb->ar = ar;
 
+tcl_ring_sel:
+	tcl_ring_retry = false;
+
+	ti.ring_id = ring_selector % num_tx_rings;
+	ti.rbm_id = ab->hw_params.hal_params->tcl2wbm_rbm_map[ti.ring_id].rbm_id;
+
+	ring_map |= BIT(ti.ring_id);
+
+	tx_ring = &dp->tx_ring[ti.ring_id];
+
+	spin_lock_bh(&tx_ring->tx_idr_lock);
+	ret = idr_alloc(&tx_ring->txbuf_idr, skb, 0,
+			DP_TX_IDR_SIZE - 1, GFP_ATOMIC);
+	spin_unlock_bh(&tx_ring->tx_idr_lock);
+
+	if (unlikely(ret < 0)) {
+		if (ring_map == (BIT(num_tx_rings) - 1) ||
+		    !ab->hw_params.tcl_ring_retry) {
+			atomic_inc(&ab->soc_stats.tx_err.misc_fail);
+			ret = -ENOSPC;
+			goto fail_unmap_dma;
+		}
+
+		/* Check if the next ring is available */
+		ring_selector++;
+		goto tcl_ring_sel;
+	}
+
+	ti.desc_id = FIELD_PREP(DP_TX_DESC_ID_MAC_ID, ar->pdev_idx) |
+		     FIELD_PREP(DP_TX_DESC_ID_MSDU_ID, ret) |
+		     FIELD_PREP(DP_TX_DESC_ID_POOL_ID, pool_id);
+
 	hal_ring_id = tx_ring->tcl_data_ring.ring_id;
 	tcl_ring = &ab->hal.srng_list[hal_ring_id];
 
@@ -250,7 +248,7 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 			ring_selector++;
 		}
 
-		goto fail_unmap_dma;
+		goto fail_remove_idr;
 	}
 
 	ath11k_hal_tx_cmd_desc_setup(ab, hal_tcl_desc +
@@ -269,9 +267,6 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 
 	return 0;
 
-fail_unmap_dma:
-	dma_unmap_single(ab->dev, ti.paddr, ti.data_len, DMA_TO_DEVICE);
-
 fail_remove_idr:
 	spin_lock_bh(&tx_ring->tx_idr_lock);
 	idr_remove(&tx_ring->txbuf_idr,
@@ -281,6 +276,9 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	if (tcl_ring_retry)
 		goto tcl_ring_sel;
 
+fail_unmap_dma:
+	dma_unmap_single(ab->dev, ti.paddr, ti.data_len, DMA_TO_DEVICE);
+
 	return ret;
 }
 
-- 
2.53.0

