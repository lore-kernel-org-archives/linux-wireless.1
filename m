Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007874;
	b=MwV8H6itkWr25oKh/elsIZAYNLUM1PQK91w1GKqMrT23nIFlTRJIK8Zvyu2yuyPkaZAW
	 OeZeIiSe4AFHrSlc0o89rAGvK3wc/AFJ4tD+lXhyQJ1N565GBiBLtKZU5OqQqDtgf5BDw
	 /OEwgpH1xdwpwG0W+ZuzubhOJkrj0HYirKsOaI7CILo+5Sgx0jFIyG1tR6+Di+xAt9M50
	 MAbmBySYGs0L4zGnAu3mqm1Lc9yGcqbz4Ara1ZnyC1UuXuwyvEsccvIbAdMLhUIsaax9K
	 xvupzS9uWN8abM7kcxIVTkeWf2DX8lY4FyygSouZHZmtD6GgJOKpl5lbEhC4Um8RIxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6w5DUpqoSV8w/TU9KNP8eU0Kw01s9/TjBDcdXM62xPY=;
	b=ixa/IKFlmaJ+wy6lqJglVr9YT7WSSk54e5zjjcw+SRQ3/bSSiED6USvK1Tbj0AezDgtP
	 niiAbDoKn5jASFTgj3HMID+6r31bSMEc+ctx6tIbf5dnV6aGfw9kEPb/KzGa9E0OzlQ2Y
	 R5cdoPPNBnqJr0udBWQ++NdYBgibgc9bCUWbkd7ysv+OltbdKNX4+u2WYITwXg2hXQqgE
	 rIG75U+1nPvfkFnjdwcjCTvIU0Rn4ew5FG+g9KrifzBa9sWeULNa3lV6qObgHD9QAcZI4
	 O2YhlmVD48fRQjI4rOLP2bXD3lo01FrFzw53v9Ze0itleBvQzy9hvcPk9lSzPofBDcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=kS3S9B5Q;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE587606A334
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 06:37:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE587606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=kS3S9B5Q
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5552e47aa3so214737666b.3
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 22:37:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798007872; x=1798612672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6w5DUpqoSV8w/TU9KNP8eU0Kw01s9/TjBDcdXM62xPY=;
        b=kS3S9B5QZiBb0KzDM4N1pGPa6xXYioVt17w64hVvf0VBmNMywm20r66C2aYapff90A
         UqBakwdQZTEq2llhNlQQYHfp9tntMx6ODBaf+/NVz5K8N0w7Iv8Q7BzEwDYQP/TtxJ+E
         TmJFgzj8+OdscSEIh02g+5zMmRQrFxUij8K33P1SAO4dkYpFWa72zjZA6kNciMRxU8c/
         4Ro4blQe0n7kT7Pf3HwuS/bv80F4SJLYr1hDTkOM8zLSH6DVhEP0qICQ74qMxZZ0qFy4
         AH2hRZn6ctjz2GSGY9OZ/pFH2Uqkp09CREX8Qh/N2Mo30PQzhogdTHC+S8KGDxpvANl6
         mM+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007872; x=1798612672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6w5DUpqoSV8w/TU9KNP8eU0Kw01s9/TjBDcdXM62xPY=;
        b=u0DzkNKesf2jDl2eWxcqqeOHy8lybxzw2u/aQ8y+zb3coG3OfJ0KNqXJsKUW59Ifx7
         zE4o6clzbfxynrM0i3OJ2DdKRDmOQcvpUgwS5Hp6s5oiL0GabrFooVTsrKe/wsxCmmMl
         lkgjmkHZolaLWHmKsHOATppd0uWKnkjadjzW9q97ckgYGmTrEvjFHfUrIfVpMdYc+zbj
         LKDOHqbGMJkGc6h+QbeP9x3u/aZRxR8O/COxV7JJU4jmJJ6bImJZKrlp5viSuCzwoxNT
         uVPz/05nlNaeBcvdXX2gxg0Y7+yFG0i3dbv2Www6/XopPDmBGEKQeIs2+QU/iaTm/tc1
         XATA==
X-Gm-Message-State: AB4q+uH/xks6M1Q0wRYw1ES25mDr1J8TIjrXbwra4jW9r4kMpJJju85T
	MZjopA7+WvV+IHkdzb0eu1nwvBuRl6J8+0tDTXY5hRYcVgHVoN8dueo+EOWK4delxw==
X-Gm-Gg: AZFdTZfE/yQAYuiYhIO9BIUBLUaz9+TF9QBWXbYwgY2E0aGvKY7VW1/yicoJDdqVCbt
	t5LzgOUfZnd4N+B3vrm1CHydHYcOnjRYYN27/hsm6k9bJ32yVHiphWo7OZR02WBaFQ0zu6KsE8D
	OM3QzqzLeieuPT7gZskic9eiU7CKxH+jCuBxqmnEwfacwgRtiSVcSu6COQ25ktE9GqG8CyHucOA
	adhsJDCDA+g9uxlgGB8qXIREOcCB/cd+U3PFt9Iu8Uh/SPrbEHetzpR8CSGLsXoOVE5/VlAeQIa
	FjMHdXQLIdkFEe/ccOrH+HFUGK4y+i2jRrCvq7hAwGp+/GriLN7vY4PAipJ/xUGfI2Or2FaETot
	LMzo9BWB9MZuwsmJJRnG613QsmpfRyizIe/WAzbn5d65VBz6r0ehQnYqvURSniBKSi9uKgrVYYO
	4Uece5C3ljiAdrU1hFSu60FTX4YO5F6eX4/AfHDqj+gNN0JYAoJGTeXckJxcWzZN5HA0wVUkHCv
	C2UE61GsgwFE2Pf9ylAU8RPRk0ojMuGSmy5v9DZNIURG9j2LLQ1+nYKlCCscQIhZxnY93EJCGFS
	njnA6ddhowwATuX/g10IyCqesgkZWAlcJ7TqnTsiBSEkUpE3oPgfK3md+J274jpUfOucZ2cVa4y
	yGAsLyOL2eNJHeKQDd0aG98rAwFW0D5/vC6ICWXGIz++0Ekk55skiDCJdNmtAUf8Fdu/87E66f0
	KcIy2nyvZ7VmgJZ9ell4mwenw8n+RE8A2ErZfmPfgiwpQ7bEhbfuFakc1mrkt00JJyaAOMpX6HX
	DECEzaK+7I6+rduA8mAZ3y8GgyLXg0pwDzppWR4X+EYnYmPa4VV7W2Si6GsJ7NijjzNyymBiax5
	84wwyRhtziAQLqob24QXfaWYbkeTn+ed4w==
X-Received: by 2002:a17:907:9408:b0:c55:bfd9:921a with SMTP id a640c23a62f3a-c59ea801dbcmr318256066b.9.1798007872244;
        Tue, 22 Dec 2026 22:37:52 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm1447816a12.12.2026.12.22.22.37.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:37:51 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 4/5] wifi: ath11k: give mac80211 802.11 frames of a station without decap offload
Date: Wed, 23 Dec 2026 07:37:38 +0100
Message-ID: <f16199175cf5d22ef3e8dee82d9475e5bd2e2e03.1798007841.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798007841.git.julius@bairaktaris.de>
References: <cover.1798007841.git.julius@bairaktaris.de>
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

With frame_mode=2 ath11k hands the received data frames to mac80211 as
802.3 frames. mac80211 takes those only from a station that can use its
fast RX path, which excludes TKIP, and drops the others. A TKIP station
can connect, but none of its data frames arrive, and a frame with a wrong
MIC is not reported either.

mac80211 tells the driver with sta_set_decap_offload() which stations may
use the offload. Implement it, and give the frames of the others, and
those with a wrong MIC, their 802.11 header back.

Fixes: 2167fa606c0f ("ath11k: Add support for RX decapsulation offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.h  |  1 +
 drivers/net/wireless/ath/ath11k/dp_rx.c |  6 ++++++
 drivers/net/wireless/ath/ath11k/mac.c   | 13 +++++++++++++
 3 files changed, 20 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 23ac48920c442..20ae0683a19a3 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -571,6 +571,7 @@ struct ath11k_sta {
 #endif
 
 	bool use_4addr_set;
+	bool decap_offload;
 	u16 tcl_metadata;
 
 	/* Protected with ar->data_lock */
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 429a3deda054c..2ed46c7c30cf8 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2390,6 +2390,10 @@ static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 			ether_addr_copy(peer_addr, peer->addr);
 			check_sa = true;
 		}
+		if (decap == DP_RX_DECAP_TYPE_ETHERNET2_DIX && peer->sta &&
+		    rxcb->is_first_msdu &&
+		    !READ_ONCE(ath11k_sta_to_arsta(peer->sta)->decap_offload))
+			rxcb->eth_native = true;
 	} else {
 		enctype = ath11k_dp_rx_h_mpdu_start_enctype(ar->ab, rx_desc);
 	}
@@ -4238,6 +4242,8 @@ static bool ath11k_dp_rx_h_tkip_mic_err(struct ath11k *ar, struct sk_buff *msdu,
 	status->flag |= (RX_FLAG_MMIC_STRIPPED | RX_FLAG_MMIC_ERROR |
 			 RX_FLAG_DECRYPTED);
 
+	/* mac80211 reports the error only for an 802.11 frame */
+	rxcb->eth_native = rxcb->is_first_msdu;
 	if (ath11k_dp_rx_h_undecap(ar, msdu, desc,
 				   HAL_ENCRYPT_TYPE_TKIP_MIC, status, false))
 		return true;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 558c2cf6646e3..7aad00d3ff179 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -5323,6 +5323,14 @@ static void ath11k_mac_op_sta_set_4addr(struct ieee80211_hw *hw,
 	}
 }
 
+static void ath11k_mac_op_sta_set_decap_offload(struct ieee80211_hw *hw,
+						struct ieee80211_vif *vif,
+						struct ieee80211_sta *sta,
+						bool enabled)
+{
+	WRITE_ONCE(ath11k_sta_to_arsta(sta)->decap_offload, enabled);
+}
+
 static void ath11k_mac_op_sta_rc_update(struct ieee80211_hw *hw,
 					struct ieee80211_vif *vif,
 					struct ieee80211_link_sta *link_sta,
@@ -9960,6 +9968,7 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 	enum ieee80211_ap_reg_power power_type;
 	struct cur_regulatory_info *reg_info;
 	struct ath11k_peer *peer;
+	bool decap_offload;
 	int ret = 0;
 
 	/* cancel must be done outside the mutex to avoid deadlock */
@@ -9973,7 +9982,10 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 
 	if (old_state == IEEE80211_STA_NOTEXIST &&
 	    new_state == IEEE80211_STA_NONE) {
+		/* Not repeated when mac80211 adds the station after a recovery */
+		decap_offload = arsta->decap_offload;
 		memset(arsta, 0, sizeof(*arsta));
+		arsta->decap_offload = decap_offload;
 		arsta->arvif = arvif;
 		arsta->peer_ps_state = WMI_PEER_PS_STATE_DISABLED;
 		INIT_WORK(&arsta->update_wk, ath11k_sta_rc_update_wk);
@@ -10105,6 +10117,7 @@ static const struct ieee80211_ops ath11k_ops = {
 	.set_rekey_data	                = ath11k_mac_op_set_rekey_data,
 	.sta_state                      = ath11k_mac_op_sta_state,
 	.sta_set_4addr                  = ath11k_mac_op_sta_set_4addr,
+	.sta_set_decap_offload		= ath11k_mac_op_sta_set_decap_offload,
 	.sta_set_txpwr			= ath11k_mac_op_sta_set_txpwr,
 	.link_sta_rc_update		= ath11k_mac_op_sta_rc_update,
 	.conf_tx                        = ath11k_mac_op_conf_tx,
-- 
2.53.0

