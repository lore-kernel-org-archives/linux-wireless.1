Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007912;
	b=Y9+HkLwhEnm5YI6fDKqcId/nz5PmVjdKPK1fO2v24F2sX4Pzs6tDb8YRq+AEn1g8C06B
	 ncoaSBaD0GSfPRmo0A/B7gL7Jk0nJdhVO40iUlzJ1kMgAHplfT9Qt4M/BTLNHhcD2mIT2
	 6Vap5HtyEcDL0u6hQ/H3tRmfPOycWBD2g3jtBdIiEHruQkwsTkDQvg4nVgr8hb++JyBeC
	 oXcpWigkKD37ncE7DAfzAqkGhKTfI9JYCIXl57ljYuY+GUmkxZLTUVJNfl6PT36ID62Tz
	 pwWItIW0t7SlNymszm9oPTeIzEtJZpaUFQxZEFYlgVJFORUh03y5ppezodK1H7t/CvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UUgc11VOv4X8Tkfn6abg8IaiGbi7HAio/1lsGZMZJSg=;
	b=KBrNDgHuDNTPe3MhK1qFRSsVHvJgpetpKBHFzpVhLJjiGyo9wJFB0Nkg4bvBX3VJ6AgW
	 oYVUwX3Siw4HWC+HnXNnS/NQR4UBVAf9JXbY52nqv8e+ss48cctZUgsp83DR6VWRkz/sx
	 j+LR2OwBcxNy5tPAtMdEedla38iAEkzbC9cIga4HODT0ijya9h6ePiU+WERk62mtYmxKg
	 NEN91jqn0+AaK4x5gZSGJPNg7lzyQFFw01St0RRj1E0iTGjvhPgC6s6+ixVcNdMhr734M
	 PW8jzVI8s+XqTUuLbDp67KFs6sFTAdK7LSUZX3wR2OIgDCSisjeDPOuVTUq5YNJAOrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=beB9o15k;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA23C606A336
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 06:38:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA23C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=beB9o15k
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcc8so2064162a12.2
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 22:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798007910; x=1798612710; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UUgc11VOv4X8Tkfn6abg8IaiGbi7HAio/1lsGZMZJSg=;
        b=beB9o15kcA6Sr9BAP15dxkMLOTQVqnCUpvZUu/Vwc/YAAzRAPbXAd6hieZZKpEC+UH
         pmGebZuPQu0NZpi5H9J6dTZcQPOPZB2ESscafL66UGnjcF6kROV0eGq4e1DPTRAm+vaj
         /55sVsOJMeZ25DZyV6XZZTU5ADkE1lPyD+V0O6MMhXTojTa74IOBP9kwyQdN1hYBOyXa
         LiMBThxTp68JMx+oTGrcoC4blniQM+nSWX34BNYQDlAePQyxnF2qqcXYpiOsyo54tu4S
         bMDWEfeV5f08Ft8ptT2ddqEzzm4oJNnKoMrWHMaDI1CUQpJbqCuY86GvnETi4DvAkl3b
         0JGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007910; x=1798612710;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UUgc11VOv4X8Tkfn6abg8IaiGbi7HAio/1lsGZMZJSg=;
        b=V4p+zjx1YlvxDECn4qUiw5/iiMl3u4W4/VEeZUWr6p7T18clwJVWnvBzEg3u/A0fmz
         BBbnRII//QfJZyVyVbX2d2the2Cf8j2RrHxbkmEQ6mml29RVmO92qf7p53qmnTXohlHb
         kIhCnrFshXmoBYXDKH5oqd9iYE5tZolbW7S/m37S3zgF6I+7KS9GTNGCs9AsC4m0qW3Q
         dhHSaog9PF3XE1/78kxRTZccXsJwe8/I6cqMhOhlgWDNP608SO3Vuzw+GtLn7aZKSs+n
         ZFDdMkN1LcmFEdvp+PsZaMS9LDxJsNtnWjfNtW5+7/4bvG7GfPDOGnKfWacrXUHtHmhq
         hCGg==
X-Forwarded-Encrypted: i=1; AL+hErEQk8vKdW2qDwGk071Blj4SV38VizHBza2ZL4jBh0y+t+HVwmwQ/uBllcbE2joHNjlnShGKZUOYEJ0BokFCSQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGJVVrp4ltW0Cg8J4iiWcE2V1vab5R8zkb5xRkKZbxV2HqobdIR
	oD3RFdRUWGCNAIIwLgqgr9n0/Sh5FppJuDPkKP1NUU57sm++knr0UcIExNhl9MDyhw==
X-Gm-Gg: AZFdTZcrhjlQ7AvXwb22YBxaon/tpExtIfYFNlQuVXDaqNNYezU73YINtftk54UDngi
	ms0csr3C39rFDedHUZic2FynMN4i2+YUVMRZM0KruNJzQ9dAV+wyCy6raB6LMQiMiQSS+Cr98ji
	ax3G/XoQuLv6YmokST2r2h/3SYeDyCqXLGW+kDOuTG5IY8hBi4gl9yCB684eVGr0INoRbHAdNk7
	RjaupAs4y+73UYyuNZUd/mdzplmWFgv+/fqPmuRalZufWWH39xw2EK1hhjQA4Dp6UytHqLyEZHe
	EnpUwB1a5HPZvrjhT8JMgs3C6XgJhv+s/gWK/RPLPPGqeeIln4L6GJluoLH8FSSnpyB6VcGcv1a
	seQtpsykG18WsGZAFzXejONuztnu0hKX+oGTkFFVV+8jWd/97j4B1EBlKN9f+rEQrC26mjc0Nqc
	7NGFfX5wi1NQBvXZYjSb2HuOtcg0RZWYPOtaZif5O36zfHx6LRhw///WfaBn/kH/D7ey40zYZpP
	0eVit6vEJoRYhzCPQ5jAXPE/+9e1ca7FYlkShZK5ChgrsaE1SB59mcvJgxH0gSdJxXs+N1rja8y
	Q4Q7Lpe/A0d1flxRoZZV8Rp6Cq1UdfAwK+pPcEe93SyXCHoPenmv7VJ6c5JLLxnDgEWLPkatJZT
	pwMuLY0K7Kz0YHrU2rLTrdH6WNAi9EC5DzKE3VcVy9EFtIZeYdn4tMKsWPSDeCgPKnvZuc3PHPp
	QFq4q/Afpan7jEm7mijioQNGvmA5f3bIaJaBifjCLNnUq1rpfhYEaEuZ0BvWQs1RouKSXWUZQxI
	mB/Vjc5uXkEeru8AkueVki0vUwAk/A5L8Dn3bDtKsY4rBGiiP3faiCm8Nik9NaE5DSiZyY/MBN6
	TfQ1mCu5DfvE+OtgfCDNif5vmgq/G4Og0w==
X-Received: by 2002:a05:6402:ce53:20b0:6d1:60fe:af68 with SMTP id 4fb4d7f45d1cf-6d2fed37c7cmr1950851a12.10.1798007910094;
        Tue, 22 Dec 2026 22:38:30 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d51b307850sm53328a12.2.2026.12.22.22.38.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:38:28 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	John Crispin <john@phrozen.org>,
	Kalle Valo <kvalo@kernel.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 5/6] wifi: ath11k: offload the encapsulation of 4-address frames
Date: Wed, 23 Dec 2026 07:38:15 +0100
Message-ID: <6501105d5577c42441d12156df9c8d6fe41d3f1a.1797994692.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994692.git.julius@bairaktaris.de>
References: <cover.1797994692.git.julius@bairaktaris.de>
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

With frame_mode=2 mac80211 passes Ethernet frames to ath11k, but not on a
4-address interface: that takes IEEE80211_OFFLOAD_ENCAP_4ADDR, which
ath11k does not set. Every frame of a WDS link gets its 802.11 header in
software, and the firmware marks the ARP frames among them as A-MSDUs, as
the change to give an Ethernet mode vdev Ethernet frames describes. The
hosts behind a WDS station get no ARP reply and have no connection.

The hardware looks up the peer of an Ethernet frame by the destination
address, which in 4-address mode can be a host behind the station. Look it
up by the AST index of the station instead, as is done for the access point
on a station vdev. The hardware sends with four addresses to a peer that
has WMI_PEER_USE_4ADDR set, which ath11k already does.

Set the flag on chips that use the peer map v2 event, as the index search
is limited to them.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.h  |  2 ++
 drivers/net/wireless/ath/ath11k/dp_tx.c | 26 +++++++++++++++++++------
 drivers/net/wireless/ath/ath11k/mac.c   | 16 ++++++++++++---
 drivers/net/wireless/ath/ath11k/peer.c  |  3 +++
 4 files changed, 38 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index ca8ae4792a570..a3d458704b0a1 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -570,6 +570,8 @@ struct ath11k_sta {
 
 	bool use_4addr_set;
 	u16 tcl_metadata;
+	u16 ast_hash;
+	u16 ast_idx;
 
 	/* Protected with ar->data_lock */
 	enum ath11k_wmi_peer_ps_state peer_ps_state;
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 10a27aa70cb46..5ed7b9346a9ee 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -139,6 +139,7 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	u8 ring_map = 0;
 	bool tcl_ring_retry;
 	bool sw_encrypted;
+	bool eth_4addr;
 
 	if (unlikely(test_bit(ATH11K_FLAG_CRASH_FLUSH, &ar->ab->dev_flags)))
 		return -ESHUTDOWN;
@@ -148,6 +149,8 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		return -EOPNOTSUPP;
 
 	sw_encrypted = ath11k_dp_tx_is_sw_encrypted(ab, skb);
+	eth_4addr = info->flags & IEEE80211_TX_CTL_HW_80211_ENCAP &&
+		    arsta && arsta->use_4addr_set;
 
 	pool_id = skb_get_queue_mapping(skb) & (ATH11K_HW_MAX_QUEUES - 1);
 
@@ -186,9 +189,12 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		     FIELD_PREP(DP_TX_DESC_ID_POOL_ID, pool_id);
 	ti.encap_type = ath11k_dp_tx_get_encap_type(arvif, skb);
 
-	if (ieee80211_has_a4(hdr->frame_control) &&
-	    is_multicast_ether_addr(hdr->addr3) && arsta &&
-	    arsta->use_4addr_set) {
+	if (eth_4addr) {
+		ti.meta_data_flags = arsta->tcl_metadata;
+	} else if (!(info->flags & IEEE80211_TX_CTL_HW_80211_ENCAP) &&
+		   ieee80211_has_a4(hdr->frame_control) &&
+		   is_multicast_ether_addr(hdr->addr3) && arsta &&
+		   arsta->use_4addr_set) {
 		ti.meta_data_flags = arsta->tcl_metadata;
 		ti.flags0 |= FIELD_PREP(HAL_TCL_DATA_CMD_INFO1_TO_FW, 1);
 	} else {
@@ -208,14 +214,22 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	}
 
 	ti.addr_search_flags = arvif->hal_addr_search_flags;
-	ti.search_type = arvif->search_type;
 	ti.type = HAL_TCL_DESC_TYPE_BUFFER;
 	ti.pkt_offset = 0;
 	ti.lmac_id = ar->lmac_id;
-	ti.bss_ast_hash = arvif->ast_hash;
-	ti.bss_ast_idx = arvif->ast_idx;
 	ti.dscp_tid_tbl_idx = 0;
 
+	if (eth_4addr) {
+		/* The destination address is not the one of the station */
+		ti.search_type = HAL_TX_ADDR_SEARCH_INDEX;
+		ti.bss_ast_hash = arsta->ast_hash;
+		ti.bss_ast_idx = arsta->ast_idx;
+	} else {
+		ti.search_type = arvif->search_type;
+		ti.bss_ast_hash = arvif->ast_hash;
+		ti.bss_ast_idx = arvif->ast_idx;
+	}
+
 	if (likely(skb->ip_summed == CHECKSUM_PARTIAL &&
 		   ti.encap_type != HAL_TCL_ENCAP_TYPE_RAW)) {
 		ti.flags0 |= FIELD_PREP(HAL_TCL_DATA_CMD_INFO1_IP4_CKSUM_EN, 1) |
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index db926d1670ff0..7627df5ae5e08 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6517,12 +6517,14 @@ static int ath11k_mac_mgmt_tx(struct ath11k *ar, struct sk_buff *skb,
 /* On a vdev with Ethernet encapsulation the firmware marks an 802.11 frame it
  * queues itself, such as ARP, as an A-MSDU, and the receiver drops the frame.
  */
-static void ath11k_mac_tx_to_ethernet(struct sk_buff *skb)
+static void ath11k_mac_tx_to_ethernet(struct ieee80211_sta *sta,
+				      struct sk_buff *skb)
 {
 	struct ieee80211_tx_info *info = IEEE80211_SKB_CB(skb);
 	struct ieee80211_hdr *hdr = (struct ieee80211_hdr *)skb->data;
 	unsigned int hdrlen;
 	struct ethhdr eth;
+	bool use_4addr;
 
 	if (info->flags & IEEE80211_TX_CTL_HW_80211_ENCAP ||
 	    !(info->control.vif->offload_flags & IEEE80211_OFFLOAD_ENCAP_ENABLED) ||
@@ -6535,7 +6537,11 @@ static void ath11k_mac_tx_to_ethernet(struct sk_buff *skb)
 	     info->control.flags & IEEE80211_TX_CTRL_PORT_CTRL_PROTO))
 		return;
 
-	if (ieee80211_has_a4(hdr->frame_control))
+	/* The hardware builds the header the station is set up for */
+	use_4addr = sta && ath11k_sta_to_arsta(sta)->use_4addr_set;
+	if (ieee80211_has_a4(hdr->frame_control) != use_4addr ||
+	    (use_4addr && !(info->control.vif->offload_flags &
+			    IEEE80211_OFFLOAD_ENCAP_4ADDR)))
 		return;
 
 	hdrlen = ieee80211_hdrlen(hdr->frame_control);
@@ -6602,7 +6608,7 @@ static void ath11k_mac_op_tx(struct ieee80211_hw *hw,
 		ieee80211_free_txskb(hw, skb);
 		return;
 	}
-	ath11k_mac_tx_to_ethernet(skb);
+	ath11k_mac_tx_to_ethernet(control->sta, skb);
 
 	memset(skb_cb, 0, sizeof(*skb_cb));
 	skb_cb->vif = vif;
@@ -6981,6 +6987,10 @@ static void ath11k_mac_op_update_vif_offload(struct ieee80211_hw *hw,
 		vif->offload_flags &= ~IEEE80211_OFFLOAD_ENCAP_ENABLED;
 	}
 
+	if (vif->offload_flags & IEEE80211_OFFLOAD_ENCAP_ENABLED &&
+	    ab->hw_params.htt_peer_map_v2)
+		vif->offload_flags |= IEEE80211_OFFLOAD_ENCAP_4ADDR;
+
 	param_id = WMI_VDEV_PARAM_RX_DECAP_TYPE;
 	if (vif->offload_flags & IEEE80211_OFFLOAD_DECAP_ENABLED)
 		param_value = ATH11K_HW_TXRX_ETHERNET;
diff --git a/drivers/net/wireless/ath/ath11k/peer.c b/drivers/net/wireless/ath/ath11k/peer.c
index b30a90698544d..36370991a1e4a 100644
--- a/drivers/net/wireless/ath/ath11k/peer.c
+++ b/drivers/net/wireless/ath/ath11k/peer.c
@@ -453,6 +453,9 @@ int ath11k_peer_create(struct ath11k *ar, struct ath11k_vif *arvif,
 
 		/* set HTT extension valid bit to 0 by default */
 		arsta->tcl_metadata &= ~HTT_TCL_META_DATA_VALID_HTT;
+
+		arsta->ast_hash = peer->ast_hash;
+		arsta->ast_idx = peer->hw_peer_id;
 	}
 
 	ar->num_peers++;
-- 
2.53.0

