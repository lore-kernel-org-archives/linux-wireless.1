Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575461;
	b=Q/cjS5GaBLRqUIO6sugiCpc3Qyg3UNxsKVLSKSPZcE5VcjY1dsDNPHU+GgnXWPGQGp8b
	 nscr7nvnD6c+0R49QN+Ugf1fUSJD1XvIaSwizyzFc1ion1JS81IoP+Eoupp92VfzuI9cR
	 UMZ+LDQnooQC3S/ZcgsrYg2/03OJhSUJW6XVxssYQT4eOEwXPSsGCeeCmLgTewVnBy/fF
	 6U9WFY+XJsnUrWm6viLDfSQObgEQ/N+8lku2F/wr3GHSNmvNQchQifnBskbiOQpN6xQ7S
	 bog83FzoUo1fEIqyvk0TVdFwpahVTyuOtzcyH2oy1PiftKnThI4ZlUhsN2RwMox6kzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z15cRfyTH9t/DWXROPcJXDHjDDDNcs1J9XvMBp5VCyk=;
	b=UKAaXEQ8bLsDRr0xV0BwYzd2nYFIjOPr3gdGPmUvL9Emk1iaDMWY7GtOum2ssov0j0TO
	 j8R9/CyUwV43YhwLMk/CkoUexm/vBsRjd+06iSM2qJkOkdr9tOhzBrznbbqRyqABZlSFg
	 1Z8qPLmFfeHs/VNdWOH9oHm/H4S7W/NDwZY0Bec2/pIudM9D0HsV0rWIGbO5ezfpvyzSP
	 7eMj6h/uvc5Ua85V3CGqTRcLX6X5RGoiSkJF2RPDOML3ZGYSCkwJ+XlR55OeILW0hwYzl
	 I+J5PYhos3rVWUVgyvaquZIi3xmKS7Xx1n1Ytekb2YV5a1GyGctc+UnbC5ykxMVYKYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=UxRHaLVZ;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EBE0606A33F
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 16:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EBE0606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=UxRHaLVZ
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so2491808a12.0
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 08:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575460; x=1797180260; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z15cRfyTH9t/DWXROPcJXDHjDDDNcs1J9XvMBp5VCyk=;
        b=UxRHaLVZHRxbcZNYmmL5djFTEAhJVhOCrwHP41Syo/23LE3tRYBwHYSyfoKinAgpUS
         RK5grkaqvykm4qNT1j7WV/BGB172uR9YDVGmIx+UB6Is4tYgRYqtGQPwVM51+80LOu3R
         JK9Ofzct6xYDec7emH0/fyjHW4nzRsg404GJnwckhveaAXDbequyhTebfJ5TyoBPRSZE
         ykkP/Z4nW8Ss3O1+e5nro4LT5ZGrbwLXEcmRlw2NTJ+u1qcwlPKvQRZi5P4WsxW+Xdle
         GqXPk1X/Xjk+Ut/V86bL5OXv29AR3D3fXrx+1bhyWT9HkcMa/cy1fYZBY+2hd2bhj6CG
         pCBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575460; x=1797180260;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z15cRfyTH9t/DWXROPcJXDHjDDDNcs1J9XvMBp5VCyk=;
        b=y/InwCospZttURPdtt8PCMtzNTLSFNvnL57AubwEJEwWE5ig8qBiMb5yZsnfW6XRj1
         TpxT5woMHsG1Kb2lqZ1f/ndh7CvLh/oy0odxEfVspYEMcxFKi9aeX2TRTa8AEbEZIhe1
         9Q+Y/c5yrTb/IiaQ34uAWjoz3RLo0XKAkWkkgUUjVVpSsOj/Saw4ZCsh0KuZ9hsRmruJ
         9zC9a2gLnoRd0XaqR+5L9gqyQllalEmBOvkxengxrQYNLx5yvUHg1pIr72IAEz3OTt2m
         21Y+Fyo/0GPyHzDAj2u6bd2FRE8KbDsiQMFrybWhkXZbUpL+nVWkN6697gKz68WRXCjP
         QFzw==
X-Gm-Message-State: AB4q+uEiOxLEo6VaKUQ4kMoN2bRJ1MVPR6jqINkGBdu7MFOTGfnXUB4N
	fU8dE3igZD1+K+GSfGWgC0ndBMG58xm6gxhWUCAhZO0lYmv7Ol3z1rlmcj9/aSOikg==
X-Gm-Gg: AZFdTZeu2nLDXc+U4XUk/CZ+y5pFNxhvJvkzFFrPDO9kqo1nhKar9kLTFIC4R37XwsX
	QlePnRiVsf3POieYDIgEiNLccY7V15uK7h2XnI6WJruJV3RgPR1A3b/YHHIkV9ob9ciZtoA5fdn
	h7O+7+dvFTh2IO7ARXkqXxfg0MECT8qgH+g+7UXfLu5uuwoMJRmSYq69/5eUejTCKUo72zkcsmP
	2EaDMeWaxn+Bz1l8eiEse8KtMa4CUpwmayhSU4yVzjor0yK/h7buNQpl7F7oLSFpUqk3xUWjzx9
	0vD0LFZomHw9TwlKyKQbaUDKZyViXsCliNUmSbjnY/F+bpo5wxgZj0Zw36eB++PKod/HLyX9Zf0
	YrtvCpa2/yPXCVwS63qF3hCPcPYycQO2Bv0MWVysWPJ2mJ+3LO58QArsin++I9ffZcxprv2jq2M
	2EgYrJq+OOxmGiS2yxEjVnHBjSaF1i3CGfjZHJxBrxbk6dnhoEiG3l0scvocXr0XjRRfp+RFxzp
	ZF1QApuHAJFeT3eLtd5BRRMpUGwDUXrJudsys5d03NOpD336t8R2aeDSJ9JFF98hZYSncNdLSHk
	ORF7J0WE94wyzxyT3XXE2vvgbH5P3g3hmPp+CnSKqQsDR9Ahy/HZosz1/gveELRE1QGKv7f1Sib
	qMY0Hf5qwLqekvgcWOGywNY7uPOctEcW5DYAWBCa170ctiEkoIDFaoHDSFJ5az1UqA5bgZgn5wM
	rqbGOQROa4ZstU8sJgYt8BA280EhmsG19c0mGM3ZgrTIiyOOfc2bTXus36WA+yGx/lyN7qyvrMT
	8DGHLLsxGan4ENZIyB2uULZspvtTkxuThhF9z9Pt1n7+UtTvETkeqhEZ10GYWQi7yoLSp3H+jaH
	c3yyRJymGYiCaxu9Unhfgqq3yGU9oC2MM4dS8qX78Vg=
X-Received: by 2002:a05:6402:4517:b0:6b1:da03:d01d with SMTP id 4fb4d7f45d1cf-6bcc1d20301mr4894233a12.34.1796575459393;
        Sun, 06 Dec 2026 08:44:19 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:18 -0800 (PST)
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
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>
Subject: [PATCH ath-next v4 03/14] wifi: ath11k: drop decapped frames with a source other than the station
Date: Sun,  6 Dec 2026 17:44:01 +0100
Message-ID: <20261206164412.2654357-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206164412.2654357-1-julius@bairaktaris.de>
References: <20261206164412.2654357-1-julius@bairaktaris.de>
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

With Ethernet decap (frame_mode=2), ath11k hands mac80211 the Ethernet
source address of a decapped MSDU without comparing it with the address
of the station that sent it. ieee80211_rx_8023() delivers the frame
under that source, and for EAPOL and decrypted group frames
ath11k_dp_rx_h_undecap_eth() writes it into the 802.11 header it
rebuilds. mac80211 compares the source with the station only for the
A-MSDU subframes it deaggregates itself (check_sa in
__ieee80211_rx_h_amsdu()).

On IPQ8074 hw2.0 with firmware WLAN.HK.2.12-01460, the firmware passes
the fourth address of a 4-address data frame through as the Ethernet
source, also from a station the AP has not set up for 4-address use. A
station associated to the AP can therefore turn on 4-address mode on
its own side and send frames under any source address, and a bridge on
the AP learns that address on the Wi-Fi port. An ath10k station sent
200 broadcasts with a forged source this way, and all 200 reached the
AP's bridge.

On an AP vdev, drop an Ethernet II frame from a peer that does not use
four addresses when its source is not the peer's address. Frames of a
4-address station keep their path, as do frames on a station vdev,
whose sources are the hosts behind the access point.
ath11k_dp_rx_h_mpdu() looks the peer up under base_lock already; it now
returns an error for such a frame and both callers free it. ath12k
already hands such 4-address frames to mac80211 as 802.11 frames
(ath12k_dp_rx_h_undecap()), and mac80211 drops them on an AP interface.

Found by an LLM review (Claude) of the code; the trigger above was
then reproduced on hardware.

Fixes: 2167fa606c0f ("ath11k: Add support for RX decapsulation offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 58 ++++++++++++++++++++++---
 1 file changed, 51 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index a2c359cc8e927..516856c531a98 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2291,13 +2291,47 @@ ath11k_dp_rx_h_find_peer(struct ath11k_base *ab, struct sk_buff *msdu)
 	return peer;
 }
 
-static void ath11k_dp_rx_h_mpdu(struct ath11k *ar,
-				struct sk_buff *msdu,
-				struct hal_rx_desc *rx_desc,
-				struct ieee80211_rx_status *rx_status)
+/*
+ * With Ethernet decap the hardware takes the source address from the frame,
+ * for a four-address frame from address 4, which a station can send although
+ * the access point did not set it up for four addresses, and mac80211's 802.3
+ * path and ath11k_dp_rx_h_undecap_eth() take it as the address of the station.
+ * An access point takes no other source from a station that does not use four
+ * addresses.
+ */
+static bool ath11k_dp_rx_h_eth_sa_valid(struct ath11k_base *ab,
+					struct ath11k_peer *peer,
+					struct hal_rx_desc *rx_desc,
+					struct sk_buff *msdu)
+{
+	struct ath11k_sta *arsta;
+	struct ethhdr *eth;
+
+	lockdep_assert_held(&ab->base_lock);
+
+	if (ath11k_dp_rx_h_msdu_start_decap_type(ab, rx_desc) !=
+	    DP_RX_DECAP_TYPE_ETHERNET2_DIX || !peer->sta)
+		return true;
+
+	arsta = ath11k_sta_to_arsta(peer->sta);
+	if (arsta->arvif->vdev_type != WMI_VDEV_TYPE_AP || arsta->use_4addr_set)
+		return true;
+
+	if (msdu->len < ETH_HLEN)
+		return false;
+
+	eth = (struct ethhdr *)msdu->data;
+	return ether_addr_equal(eth->h_source, peer->addr);
+}
+
+static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
+			       struct sk_buff *msdu,
+			       struct hal_rx_desc *rx_desc,
+			       struct ieee80211_rx_status *rx_status)
 {
 	bool  fill_crypto_hdr;
 	enum hal_encrypt_type enctype;
+	bool sa_valid = true;
 	bool is_decrypted = false;
 	struct ath11k_skb_rxcb *rxcb;
 	struct ieee80211_hdr *hdr;
@@ -2322,11 +2356,16 @@ static void ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 			enctype = peer->sec_type_grp;
 		else
 			enctype = peer->sec_type;
+		sa_valid = ath11k_dp_rx_h_eth_sa_valid(ar->ab, peer, rx_desc,
+						       msdu);
 	} else {
 		enctype = ath11k_dp_rx_h_mpdu_start_enctype(ar->ab, rx_desc);
 	}
 	spin_unlock_bh(&ar->ab->base_lock);
 
+	if (!sa_valid)
+		return -EINVAL;
+
 	rx_attention = ath11k_dp_rx_get_attention(ar->ab, rx_desc);
 	err_bitmap = ath11k_dp_rx_h_attn_mpdu_err(rx_attention);
 	if (enctype != HAL_ENCRYPT_TYPE_OPEN && !err_bitmap)
@@ -2360,13 +2399,15 @@ static void ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 			       enctype, rx_status, is_decrypted);
 
 	if (!is_decrypted || fill_crypto_hdr)
-		return;
+		return 0;
 
 	if (ath11k_dp_rx_h_msdu_start_decap_type(ar->ab, rx_desc) !=
 	    DP_RX_DECAP_TYPE_ETHERNET2_DIX) {
 		hdr = (void *)msdu->data;
 		hdr->frame_control &= ~__cpu_to_le16(IEEE80211_FCTL_PROTECTED);
 	}
+
+	return 0;
 }
 
 static void ath11k_dp_rx_h_rate(struct ath11k *ar, struct hal_rx_desc *rx_desc,
@@ -2664,7 +2705,9 @@ static int ath11k_dp_rx_process_msdu(struct ath11k *ar,
 	}
 
 	ath11k_dp_rx_h_ppdu(ar, rx_desc, rx_status);
-	ath11k_dp_rx_h_mpdu(ar, msdu, rx_desc, rx_status);
+	ret = ath11k_dp_rx_h_mpdu(ar, msdu, rx_desc, rx_status);
+	if (ret)
+		goto free_out;
 
 	rx_status->flag |= RX_FLAG_SKIP_MONITOR | RX_FLAG_DUP_VALIDATED;
 
@@ -4056,7 +4099,8 @@ static int ath11k_dp_rx_h_null_q_desc(struct ath11k *ar, struct sk_buff *msdu,
 
 	ath11k_dp_rx_h_ppdu(ar, desc, status);
 
-	ath11k_dp_rx_h_mpdu(ar, msdu, desc, status);
+	if (ath11k_dp_rx_h_mpdu(ar, msdu, desc, status))
+		return -EINVAL;
 
 	rxcb->tid = ath11k_dp_rx_h_mpdu_start_tid(ar->ab, desc);
 
-- 
2.53.0

