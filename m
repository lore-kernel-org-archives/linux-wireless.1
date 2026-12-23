Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007910;
	b=atcUFzvjgfAdMMtKjmxrnunFW5+VW+9D++2nfI7z9foD1yiCFagEdRZAHpnfO8N3XD+R
	 FlK3ByU0akpRQaWcEjfUof9tT4nkL1N3mc6tFTMdiK8aqMYJNoYIkmQYl2MvdwUQIVmEE
	 vplPH3apw8Es4T7zo1zjxVnssb+BAtBm6KIPLQ8tpCeY5nuKUQiEmYKN2/xZ+Wgxu14ja
	 UoFwv9ctTHW0O/HUUita4dq0lTP/flH2RWcXBsAVKhJeqbtWlHjvXlBSaeuvBZO+xINy5
	 nNz3tklfFB+bB1Sjc6Vll2Oeuk2stB2IFzdnK3fVYt74PG/rcv4WYcCszUBBJyBPFcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=id5U0ikVEG7jN7t7jQWwI0Ld1l5UlhaEka7UKxTupgc=;
	b=zFJ1hyJooFacNc6KyU/lQ1Kn4vbcdfkagPd1VzLB8CqyfCLAFnKwQAjrk50ERF1OiOAX
	 MqtfHs5de3TXyhs+PXrMQiF+XyMJBoxw/HEEHooYzl1nzArph7DBMfW3VyyRYcB2QZ6Ez
	 6npwivr+rfLeu34uqiANctuO0a6TH8qBcR9YJ5SPxKgmruZ/q++NoAVVLjy0GBF0zinhT
	 xrpcvIEsalGS6ytZ+yj4V07l/p0wEL5LKC+19UD/RUlA4Dl9jYvbyHLrFuJhxhWoXFv7V
	 YlsS2MWbBquTsDIkjvc98ivD+f0Wb1QkMyArgQ4/YFqOnrKCq8zh41MsXjyD8WtTQSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NILbHs8C;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B364606A334
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 06:38:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B364606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NILbHs8C
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso1692130a12.2
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 22:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798007908; x=1798612708; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=id5U0ikVEG7jN7t7jQWwI0Ld1l5UlhaEka7UKxTupgc=;
        b=NILbHs8C3xlPalqQV+FDNE05LW2+DOWrkk0SZwK/GFRIhtMHOnNpp5QbvZAjPalAoc
         oVG9O39B4IkyomnCjgjXVUsGa1UyZTx0JfA6+ci/p7gkSsZIzcOD9J5IiiVtqAoko6LT
         kVeHC/SJ2+i2DomvD2aiKE36kG19VnxMwfd85NAQW+kSNYjTJZTDYGECiezHwdQxakYA
         kea0lXH6hgX7RSt3a2tViygudq8Lsfm2AP1phaV0hiVzs+sK5/RxeFqii8NIByfw6J4V
         TuAgMPg8EjLzNZ0KMGL5SCFKdM4FGTNCoIRx/TpyDQEzu6OfNskXwE7pNJc8aEP2+sH5
         JPxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007908; x=1798612708;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=id5U0ikVEG7jN7t7jQWwI0Ld1l5UlhaEka7UKxTupgc=;
        b=aM9t/keI4OvGbZt06RT4+QLhDX+nEEBKXPI15vl5T1AA1fzWUrDRecBHR39ECREOZv
         4lfRpCnNcXXMn8jPcSslYORQa7Jo3KNPnVTwpd6EyanXO2aORQr44eAoPD8VdldXuYBG
         Gwo9RSy7WrZHDUNVnnTJAwQ4elpEhlK4xz6Pv4dpsv+2orCgBoH14gTXJMbty9LFp8z7
         Jd1Ng1jJhPFFFBrOTNdRdZHBlO8HP69isMcAVQfzuyaAOhAs2sUv5PkF7GnNFNzzhQkK
         Ik9acaMHlme3kn+Xq0ott4dkzxJXK3VgZVXsV9Yji3v0N+Gs0yw9u0vA763QFALUgv5A
         sdfA==
X-Forwarded-Encrypted: i=1; AL+hErGOb9RCLfAnslbXnbnlI0eh5P7laBzd+S5YrfuGYj18giSpKXJQSlZfa5TDAErjfQBypOnrYmoZqHJ5lNmmww==@vger.kernel.org
X-Gm-Message-State: AB4q+uG8dSPk7LS4H14W0TZrAFRWUufk46Q3dNVFLV+f0XjeeXG9curn
	vt6mkHyXjmqbgY/DEq+Vy2I6587JdNPrJ0foKnInRdBjW1Alcu7PcgTInjepQsPBsg==
X-Gm-Gg: AZFdTZfAFbKdlL886ta5yFE3gaqr7g6uxXbLxn77FZANXVE6qfLvEMy78MPYPSB+QjY
	FGJCIP3Mf+tQ5cgRZF0ytOTruvKEl3BYFTJCPvtxxEAj5ic/dmodRV6SxE9KPzsin61/fhZ/wLk
	7eaB4rgfXUK45F3+BnCLNDS0GwMdcV7MGsF4V/xkxRX1lCab08hH5CDw4oHffjQUd9DFJO9Pkcb
	s+e70Z6Ydfz5V71VZ1duuzwv2zaZsPthnu73LUayvsVm7Py1lMsI3Yzq/dVGwBpP8ODX09fWCAJ
	BVAVj74dk9nA2gLrduw65fzsTZysNLH1Co4yF6bOzfk5L+81MBH6JG787Qf2zzqrTUUbVyIsjsJ
	NhnQFuFCLqeZ7ZBrbN3pb6PoDgcT5xHV/G0dTSIrsuF5pmv3GKgWaqkoS43i79PlkMHqsXRM898
	1fQKDMxbozJisHGh349AYbqBrmgDXagcfuUf9qHWsJK19V4JwpQkbtl86EuifINiF395x/vqOSM
	UXyrv5gmbnUC6WCOPQFGchgZSJ/skK+AyJeutRxxeyp6KZl9Bx9KqCOXffg/SU2RKPYut6Qualg
	5glApv8bH1yHgICDmQSP96sbdt2+qPS4rEhQvr75TVp2t3/h6tWIvn2JJwPN6MkQVr2JAck68yt
	fPggNyZ45I4Mhk4TD0jhhIu3M5eCGPTrKDVZOsek0oOp7AD0sPH2cKQUKYw2ceLd/yAd9SBOLXX
	Zoym/2L76UWfqWK58nYUYh7Xcc+hcm8DqEc/PS0vZcNLpWo0F5BDVnFHkd3+Azfg8XEKxBKnmdB
	A4ZIdJNvo1f6xyfNVfVgXB4YM5AgmlsM/E1yaXN/jQPvJiVmCF+AUFcgzM9xIITDMMDXuxC4OfU
	ivdTV4PVKc3VHqbggohtTzeEGscA+gu8Rg==
X-Received: by 2002:a05:6402:510f:b0:6d0:e305:858f with SMTP id 4fb4d7f45d1cf-6d2ffabd002mr2553559a12.13.1798007907789;
        Tue, 22 Dec 2026 22:38:27 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d51b307850sm53328a12.2.2026.12.22.22.38.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:38:26 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	John Crispin <john@phrozen.org>,
	Kalle Valo <kvalo@kernel.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 4/6] wifi: ath11k: support AP_VLAN interfaces
Date: Wed, 23 Dec 2026 07:38:14 +0100
Message-ID: <aaffb718bc90dd3297dbdb78b3398cce080a8f3b.1797994692.git.julius@bairaktaris.de>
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

hostapd moves the stations of a dynamic VLAN, or of a passphrase with a
VLAN ID, to an AP_VLAN interface per VLAN, each with a group key of its
own. mac80211 encrypts with that key in software and does not hand it to
the driver (ieee80211_key_enable_hw_accel()), so it leaves a driver with
SW_CRYPTO_CONTROL to advertise the interface type itself, if it can send
frames encrypted in software. ath11k cannot: it would pass such a frame to
the hardware as a native Wi-Fi one, to be encrypted once more with the
group key of the vdev.

Send it through the firmware in raw mode instead, behind an HTT MSDU
extension descriptor that says not to encrypt it, and remove the
descriptor on completion, where mac80211 reads the 802.11 header again.

An AP_VLAN can be without a group key, after it was set down and up for
example. The hardware would encrypt its group frames with the group key of
the vdev, for the stations of the AP to read. Drop them.

Advertise AP_VLAN on the AP chips: IPQ8074, IPQ6018, IPQ5018 and QCN9074.

Seevalamuthu Mariappan posted this use of the descriptor in 2022 [1].

Link: https://lore.kernel.org/linux-wireless/1641786090-10232-1-git-send-email-quic_seevalam@quicinc.com/ # [1]
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c  |  4 ++
 drivers/net/wireless/ath/ath11k/core.h  |  1 +
 drivers/net/wireless/ath/ath11k/dp.h    | 14 +++++
 drivers/net/wireless/ath/ath11k/dp_tx.c | 68 +++++++++++++++++++++++--
 drivers/net/wireless/ath/ath11k/mac.c   | 35 ++++++++++++-
 5 files changed, 117 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index b58dce1332449..f988c2f711064 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -82,6 +82,7 @@ static const struct ath11k_hw_params ath11k_hw_params[] = {
 
 		.interface_modes = BIT(NL80211_IFTYPE_STATION) |
 					BIT(NL80211_IFTYPE_AP) |
+					BIT(NL80211_IFTYPE_AP_VLAN) |
 					BIT(NL80211_IFTYPE_MESH_POINT),
 		.supports_monitor = true,
 		.full_monitor_mode = false,
@@ -168,6 +169,7 @@ static const struct ath11k_hw_params ath11k_hw_params[] = {
 
 		.interface_modes = BIT(NL80211_IFTYPE_STATION) |
 					BIT(NL80211_IFTYPE_AP) |
+					BIT(NL80211_IFTYPE_AP_VLAN) |
 					BIT(NL80211_IFTYPE_MESH_POINT),
 		.supports_monitor = true,
 		.full_monitor_mode = false,
@@ -346,6 +348,7 @@ static const struct ath11k_hw_params ath11k_hw_params[] = {
 
 		.interface_modes = BIT(NL80211_IFTYPE_STATION) |
 					BIT(NL80211_IFTYPE_AP) |
+					BIT(NL80211_IFTYPE_AP_VLAN) |
 					BIT(NL80211_IFTYPE_MESH_POINT),
 		.supports_monitor = true,
 		.full_monitor_mode = true,
@@ -700,6 +703,7 @@ static const struct ath11k_hw_params ath11k_hw_params[] = {
 		.htt_peer_map_v2 = true,
 		.interface_modes = BIT(NL80211_IFTYPE_STATION) |
 			BIT(NL80211_IFTYPE_AP) |
+			BIT(NL80211_IFTYPE_AP_VLAN) |
 			BIT(NL80211_IFTYPE_MESH_POINT),
 		.supports_monitor = false,
 		.supports_sta_ps = false,
diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index ff1e0b4208587..ca8ae4792a570 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -119,6 +119,7 @@ struct ath11k_skb_cb {
 	dma_addr_t paddr;
 	u8 eid;
 	u8 flags;
+	u8 pkt_offset;
 	u32 cipher;
 	struct ath11k *ar;
 	struct ieee80211_vif *vif;
diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index 84f66839f0c6d..3e4d070b49c1b 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -301,6 +301,20 @@ struct ath11k_dp {
 /* peer meta data */
 #define HTT_TCL_META_DATA_PEER_ID		GENMASK(15, 2)
 
+#define HTT_TX_MSDU_DESC_EXT_INFO0_VALID_ENCRYPT_TYPE	BIT(8)
+#define HTT_TX_MSDU_DESC_EXT_INFO0_ENCRYPT_TYPE		GENMASK(16, 15)
+#define HTT_TX_MSDU_DESC_EXT_INFO0_HOST_TX_DESC_POOL	BIT(31)
+
+#define HTT_TX_MSDU_DESC_EXT_ALIGN	8
+
+/* In front of a frame sent with HTT_TCL_META_DATA_VALID_HTT, at an address
+ * aligned to HTT_TX_MSDU_DESC_EXT_ALIGN.
+ */
+struct htt_tx_msdu_desc_ext {
+	__le32 info0;
+	__le32 rsvd[6];
+} __packed;
+
 #define HTT_TX_WBM_COMP_STATUS_OFFSET 8
 
 #define HTT_INVALID_PEER_ID	0xffff
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index cac970c92806a..10a27aa70cb46 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -79,6 +79,46 @@ enum hal_encrypt_type ath11k_dp_tx_get_encrypt_type(u32 cipher)
 	}
 }
 
+static bool ath11k_dp_tx_is_sw_encrypted(struct ath11k_base *ab,
+					 struct sk_buff *skb)
+{
+	struct ieee80211_hdr *hdr = (void *)skb->data;
+	struct ath11k_skb_cb *skb_cb = ATH11K_SKB_CB(skb);
+
+	return !(skb_cb->flags & (ATH11K_SKB_HW_80211_ENCAP |
+				  ATH11K_SKB_CIPHER_SET)) &&
+	       ieee80211_has_protected(hdr->frame_control) &&
+	       !test_bit(ATH11K_FLAG_HW_CRYPTO_DISABLED, &ab->dev_flags);
+}
+
+static int ath11k_dp_tx_push_no_encrypt(struct sk_buff *skb,
+					struct hal_tx_info *ti)
+{
+	const u32 len = ALIGN(sizeof(struct htt_tx_msdu_desc_ext),
+			      HTT_TX_MSDU_DESC_EXT_ALIGN);
+	struct htt_tx_msdu_desc_ext *desc;
+	int ret;
+
+	ret = skb_cow_head(skb, len + HTT_TX_MSDU_DESC_EXT_ALIGN - 1);
+	if (ret)
+		return ret;
+
+	ti->pkt_offset = len + ((unsigned long)skb->data &
+				(HTT_TX_MSDU_DESC_EXT_ALIGN - 1));
+
+	desc = skb_push(skb, ti->pkt_offset);
+	memset(desc, 0, ti->pkt_offset);
+	desc->info0 = cpu_to_le32(HTT_TX_MSDU_DESC_EXT_INFO0_VALID_ENCRYPT_TYPE |
+				  HTT_TX_MSDU_DESC_EXT_INFO0_HOST_TX_DESC_POOL);
+
+	ti->meta_data_flags |= HTT_TCL_META_DATA_VALID_HTT;
+	ti->flags0 |= FIELD_PREP(HAL_TCL_DATA_CMD_INFO1_TO_FW, 1);
+	ti->encap_type = HAL_TCL_ENCAP_TYPE_RAW;
+	ti->encrypt_type = HAL_ENCRYPT_TYPE_OPEN;
+
+	return 0;
+}
+
 int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		 struct ath11k_sta *arsta, struct sk_buff *skb)
 {
@@ -98,6 +138,7 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	u32 ring_selector = 0;
 	u8 ring_map = 0;
 	bool tcl_ring_retry;
+	bool sw_encrypted;
 
 	if (unlikely(test_bit(ATH11K_FLAG_CRASH_FLUSH, &ar->ab->dev_flags)))
 		return -ESHUTDOWN;
@@ -106,12 +147,15 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		     !ieee80211_is_data(hdr->frame_control)))
 		return -EOPNOTSUPP;
 
+	sw_encrypted = ath11k_dp_tx_is_sw_encrypted(ab, skb);
+
 	pool_id = skb_get_queue_mapping(skb) & (ATH11K_HW_MAX_QUEUES - 1);
 
 	ring_selector = ab->hw_params.hw_ops->get_ring_selector(skb);
 
 tcl_ring_sel:
 	tcl_ring_retry = false;
+	hdr = (void *)skb->data;	/* a retry may find a new head */
 
 	ti.ring_id = ring_selector % num_tx_rings;
 	ti.rbm_id = ab->hw_params.hal_params->tcl2wbm_rbm_map[ti.ring_id].rbm_id;
@@ -190,7 +234,9 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 
 	switch (ti.encap_type) {
 	case HAL_TCL_ENCAP_TYPE_NATIVE_WIFI:
-		ath11k_dp_tx_encap_nwifi(skb);
+		/* The MIC covers the QoS control field */
+		if (likely(!sw_encrypted))
+			ath11k_dp_tx_encap_nwifi(skb);
 		break;
 	case HAL_TCL_ENCAP_TYPE_RAW:
 		if (!test_bit(ATH11K_FLAG_RAW_MODE, &ab->dev_flags)) {
@@ -209,15 +255,24 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		goto fail_remove_idr;
 	}
 
+	if (unlikely(sw_encrypted)) {
+		ret = ath11k_dp_tx_push_no_encrypt(skb, &ti);
+		if (ret) {
+			atomic_inc(&ab->soc_stats.tx_err.misc_fail);
+			goto fail_remove_idr;
+		}
+	}
+
 	ti.paddr = dma_map_single(ab->dev, skb->data, skb->len, DMA_TO_DEVICE);
 	if (unlikely(dma_mapping_error(ab->dev, ti.paddr))) {
 		atomic_inc(&ab->soc_stats.tx_err.misc_fail);
 		ath11k_warn(ab, "failed to DMA map data Tx buffer\n");
 		ret = -ENOMEM;
-		goto fail_remove_idr;
+		goto fail_pull;
 	}
 
-	ti.data_len = skb->len;
+	ti.data_len = skb->len - ti.pkt_offset;
+	skb_cb->pkt_offset = ti.pkt_offset;
 	skb_cb->paddr = ti.paddr;
 	skb_cb->vif = arvif->vif;
 	skb_cb->ar = ar;
@@ -270,7 +325,10 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	return 0;
 
 fail_unmap_dma:
-	dma_unmap_single(ab->dev, ti.paddr, ti.data_len, DMA_TO_DEVICE);
+	dma_unmap_single(ab->dev, ti.paddr, skb->len, DMA_TO_DEVICE);
+
+fail_pull:
+	skb_pull(skb, ti.pkt_offset);
 
 fail_remove_idr:
 	spin_lock_bh(&tx_ring->tx_idr_lock);
@@ -343,6 +401,7 @@ ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 		wake_up(&ar->dp.tx_empty_waitq);
 
 	dma_unmap_single(ab->dev, skb_cb->paddr, msdu->len, DMA_TO_DEVICE);
+	skb_pull(msdu, skb_cb->pkt_offset);
 
 	if (!skb_cb->vif) {
 		ieee80211_free_txskb(ar->hw, msdu);
@@ -569,6 +628,7 @@ static void ath11k_dp_tx_complete_msdu(struct ath11k *ar,
 	skb_cb = ATH11K_SKB_CB(msdu);
 
 	dma_unmap_single(ab->dev, skb_cb->paddr, msdu->len, DMA_TO_DEVICE);
+	skb_pull(msdu, skb_cb->pkt_offset);
 
 	if (unlikely(!rcu_access_pointer(ab->pdevs_active[ar->pdev_idx]))) {
 		ieee80211_free_txskb(ar->hw, msdu);
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 7cd595920c198..db926d1670ff0 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6553,6 +6553,35 @@ static void ath11k_mac_tx_to_ethernet(struct sk_buff *skb)
 	info->flags |= IEEE80211_TX_CTL_HW_80211_ENCAP;
 }
 
+/* On an AP with encryption, a group frame that mac80211 has no key for is one
+ * of an AP_VLAN without a GTK, unless it was injected. The firmware would
+ * encrypt it with the GTK of the AP.
+ */
+static bool ath11k_mac_tx_lacks_gtk(struct ath11k_vif *arvif,
+				    struct ieee80211_sta *sta,
+				    struct sk_buff *skb)
+{
+	struct ieee80211_tx_info *info = IEEE80211_SKB_CB(skb);
+	struct ieee80211_hdr *hdr = (struct ieee80211_hdr *)skb->data;
+
+	if (info->control.hw_key || sta ||
+	    info->flags & IEEE80211_TX_CTL_INJECTED ||
+	    arvif->vif->type != NL80211_IFTYPE_AP)
+		return false;
+
+	/* wpaie_present of a nontransmitted BSS is the one of another BSS */
+	if (!arvif->rsnie_present &&
+	    (!arvif->wpaie_present || arvif->vif->bss_conf.nontransmitted))
+		return false;
+
+	if (info->flags & IEEE80211_TX_CTL_HW_80211_ENCAP)
+		return is_multicast_ether_addr(skb->data);
+
+	return ieee80211_is_data_present(hdr->frame_control) &&
+	       is_multicast_ether_addr(hdr->addr1) &&
+	       !ieee80211_has_protected(hdr->frame_control);
+}
+
 static void ath11k_mac_op_tx(struct ieee80211_hw *hw,
 			     struct ieee80211_tx_control *control,
 			     struct sk_buff *skb)
@@ -6568,7 +6597,11 @@ static void ath11k_mac_op_tx(struct ieee80211_hw *hw,
 	bool is_prb_rsp;
 	int ret;
 
-	/* needs info->control, which skb_cb overlays */
+	/* These need info->control, which skb_cb overlays */
+	if (unlikely(ath11k_mac_tx_lacks_gtk(arvif, control->sta, skb))) {
+		ieee80211_free_txskb(hw, skb);
+		return;
+	}
 	ath11k_mac_tx_to_ethernet(skb);
 
 	memset(skb_cb, 0, sizeof(*skb_cb));
-- 
2.53.0

