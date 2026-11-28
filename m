Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909240;
	b=fyofvZ3rFbMziK6D9p4cWxS7AhXtwerM86nzx783cPbppqoERYnqw8bgYkMg7iFDiM2g
	 0IM4/4QD28lLOAWPI48bLwIE7d1gPqRR6WUpHOiGPCpEG0R/tPZ42JhL89sqqfkMBCFbG
	 NmDfhOhhMU3qAxsVpeApI3G+4iDCbIpJttn4p/iubuPhG8oEbmESggrTnxrjPSfMyPVyk
	 PCg18J61FdCe+Qiw6VgJCz6WkBPCnwUKxJm97yyCh/JrxxqcyNjrD6GCMRih14xAEQsv/
	 nY6vB3lhElBaDIaMukpToLWgiorN6oOYK0qY3kWR639i1erZID6i/cQBrG2bqgLs3rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UAbMaEXNTLGpLVQVcTictztrAzXVKPGlqdCvyDozsJs=;
	b=wCgNluvECNTd2n1vtnF5zWQW4rtqYGDT4i422t1mLAUCoeBD8DbA7rbISjb8YWQvxsA8
	 iyWHOfBz9aEBMMB/qBrq1sWbhiHQIpwcTAL3r66xR8Uw8JM/VyCBk4DDIHFBDtwGEBKBm
	 Wj+3Amvz+5zvvVJdJlomktalqofd484f0yciFx8SQ3dVEV9WS9MdaRGWLu1k7y8/FJsvh
	 bDrqXBC4uxoEyc7X2kkOZ+0z43/XgCydGsdaAT7jrtdqnyUBX/ojv6nbVHUOBCLl1Eqj+
	 lQgJYh0DncI2Fe2Xa1az0RsN32HH2+2Ia8yIVjXFlf9EqO21vlm67cltOXPCiMQQyBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=uL+M5Pne;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61095606A331
	for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 23:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61095606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=uL+M5Pne
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5198302d38so790638966b.0
        for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 15:40:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909239; x=1796514039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UAbMaEXNTLGpLVQVcTictztrAzXVKPGlqdCvyDozsJs=;
        b=uL+M5PnebmMIKRtSAN7roUDPX0vCyPfjxMkdZuhIQd/Q+rsrmxUqWj+FJhSJBJTUDt
         bmEUwBrinFwtnY4726qD265qkrpTsg6CNefJHt4GDWzqxJr56bTMUwEapwgbLtkjcmkc
         U+aGbRSosmDCX+qMMTnqyJv0do7jo/ioe7OqUDq8kp9iHx1rgclDZIvt2+mN6b9MAkRy
         AA4cnJlj/+E7QjFvQJKHFwj5fOptImeRH8BS7UaVm8KSkK44SEldOGNVqS3KTRhLE+dO
         tkHDnAwOsVJgtrQSiZgL7sz9Ueuyd8CiHf0OuNsUjJKXM4eoi8VyRi+jvwIiZCppFMno
         tZZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909239; x=1796514039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UAbMaEXNTLGpLVQVcTictztrAzXVKPGlqdCvyDozsJs=;
        b=miYQh7YDGoDvAIV3aZXLSJikmezC5Oj3GU9p0KOo5kupxyVBqNiI+XWMmSP7ogbR1O
         LvHLn6+4A7ZBaoj0CEh4aUP6ESxlSSko1P/rMGteEFA4PPstdBsIsn7LkQS+uX6i4JtQ
         w2vvSaPzqTXZhd89sJAMO99BhopcF2E6KXpOjInfMj18+6BB05cGQ3mBpFCedqra3IyQ
         7FG8RxmVTr954/yEXDibF2eyN9tbCfOI//Rq+5fnglw3XY0jjupufIg01HHuF285qHj2
         +rbKboT0z1/1WAZjYUqi7Nh+iQjBKU1umuKF3JzP922ik4KeEGWa7SXhm6CF7Od9Adv9
         6z/Q==
X-Gm-Message-State: APuU4Z+rZ1R7M1iDl9c2nTrOmt42CfRWtJBKq76nE7tea1VLF7ZQ2wRq
	ILr7o4jMaG4trhkQPmlZOkrX6BHTIK3IoGhRXEGMd/vxE5jDvA84qVGdr22uQ2GFZg==
X-Gm-Gg: AZFdTZfVj/gXQlS0ILRvwhZxmIjpJ3cvtBxC27OU6L3sHfi3+HEcEZ602YlTkwjV7wL
	vmdFZWl9xnPflqCnA52M6LudSbvSLjA9ETHEuAacng9VkdYzxliw+gJwzO3kapHcjkTmbEjWEdg
	6G1R+KLvAO2hrPaySnVX7YPPutqWRSwtAczYqdD/EQhjG3yECLeEDwnvLu1QzeO2bamqfYaCsK0
	DXhI+ESVxDXy9YkgVSlvADY1KyDdtIfBaC2EeNdSwbeivu9e/7Xx5wcrw6Nr02N7jou/+rPBXYT
	/tpCTU7fI8puwj+KYiybVEf4/gat1fYVLBJjATvDyfaBIN5yrCG5kRMysNDv7vsgPKIAxhaBY+2
	fJoppTReyTBZumO43jgitVKoG5HZ3/HRWCYPQX1tULN2W8awKpcFGIx579HRrF62bk5+nsGu1Lv
	13MEQ588VGEfy+cV+g9dvLw083Bk8X7dg3CNEHb1Z67Pczxab/UIx5TfD2WpCe1FcqQgeVnTaOO
	yKQqiCiHY0dvwu6XcYouPYOcqglGz5lEfObxsBKhGVAFeVWfs/WQJxS5nf2WxA2Ez8qFvm/TuOg
	SNApjx21lXmnBeZPWVWx7fO+se9cg2IZaJqKEcXDrLg7w0leSf8jrS6jALagqjL56zKARI/B/Ov
	pIPr+74o2fCm8PIQfL691CnUDZfzkKyXDfmHMylAjp1rtx+ZwcXBfetQJQu9/CsesEdt02eY2XB
	T17e3DXxvAHAXa0JMlNTZMwy6aTo4vFlN+PQLlxN54FQ4Ny29JE8N06cBNsYcUhPveQ3n8+UGUP
	idQ9hfxSXDJkVetiRzrFoStafn0CqQU9IG3xANZE1FrB/PYZXqoaU/5He2tBbEZOJwjsR9nUvMR
	YODnTTMtCvC3tA==
X-Received: by 2002:a17:906:d10c:b0:c2e:2252:6ddb with SMTP id a640c23a62f3a-c513a5ea8a7mr1866364166b.10.1795909238683;
        Sat, 28 Nov 2026 15:40:38 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1011946966b.73.2026.11.28.15.40.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:40:37 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Felix Fietkau <nbd@nbd.name>,
	tamizh.raja@oss.qualcomm.com,
	jtornosm@redhat.com,
	baochen.qiang@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	sriram.ramachandran@oss.qualcomm.com,
	yaojiale02@163.com,
	quic_pradeepc@quicinc.com,
	quic_msinada@quicinc.com,
	quic_vnaralas@quicinc.com,
	slakkavalli@datto.com,
	kvalo@kernel.org,
	sven@narfation.org,
	john@phrozen.org,
	toke@toke.dk,
	Christopher Griffin <christophergriffin05@gmail.com>
Subject: [PATCH ath-next v7 01/10] wifi: ath11k: free tx skbs through ieee80211_free_txskb()
Date: Sun, 29 Nov 2026 00:40:30 +0100
Message-ID: <20261128234039.2255455-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128234039.2255455-1-julius@bairaktaris.de>
References: <20261128234039.2255455-1-julius@bairaktaris.de>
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

ath11k_dp_tx_free_txbuf(), reached for the HTT REINJ and INSPECT
statuses, frees the frame with dev_kfree_skb_any(), unlike every other
tx completion path in dp_tx.c, and so does ath11k_dp_free() for the
frames in flight when firmware recovery tears the rings down. This leaks
the tx status clone and idr entry mac80211 keeps for a frame whose
socket asked for status, as commit 29d15589f084 ("wifi: ath11k: Cleanup
mac80211 references on failure during tx_complete") fixed on three
sibling paths. With NL80211_EXT_FEATURE_AQL, set later in this series,
it also keeps the frame's airtime charge, which ieee80211_restart_hw()
does not reset, and a station whose charge reaches its limit is no
longer dequeued in that access category. ieee80211_free_txskb() returns
the charge of an 802.11 frame to the station it finds from the header;
the next patch passes the station of an encap offloaded frame.

Free the REINJ and INSPECT frame with ieee80211_free_txskb(), and return
the frames in flight to mac80211 in ath11k_core_reconfigure_on_crash()
before ath11k_dp_free(), which also runs at teardown after the radios
are freed. Neither HTT status occurred on the hardware below, and the
recovery path was not exercised; both changes are by inspection.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v7: commit message: the next patch returns the charge of an encap frame
v6: return the frames in flight to mac80211 on firmware recovery

 drivers/net/wireless/ath/ath11k/core.c  |  1 +
 drivers/net/wireless/ath/ath11k/dp_tx.c | 39 ++++++++++++++++++++++++-
 drivers/net/wireless/ath/ath11k/dp_tx.h |  1 +
 3 files changed, 40 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 766ae27306f43..34cfdedea6adb 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2341,6 +2341,7 @@ static int ath11k_core_reconfigure_on_crash(struct ath11k_base *ab)
 	ath11k_dp_pdev_reo_cleanup(ab);
 	mutex_unlock(&ab->core_lock);
 
+	ath11k_dp_tx_free_pending(ab);
 	ath11k_dp_free(ab);
 	ath11k_hal_srng_clear(ab);
 
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 083aca8ff355b..0e3b4e836001f 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -305,13 +305,50 @@ static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, u8 mac_id,
 	skb_cb = ATH11K_SKB_CB(msdu);
 
 	dma_unmap_single(ab->dev, skb_cb->paddr, msdu->len, DMA_TO_DEVICE);
-	dev_kfree_skb_any(msdu);
 
 	ar = ab->pdevs[mac_id].ar;
+	ieee80211_free_txskb(ar->hw, msdu);
+
 	if (atomic_dec_and_test(&ar->dp.num_tx_pending))
 		wake_up(&ar->dp.tx_empty_waitq);
 }
 
+/**
+ * ath11k_dp_tx_free_pending() - return the frames a crashed firmware holds
+ * @ab: device being recovered
+ *
+ * The radios outlive the firmware restart, and mac80211 keeps the tx status
+ * and the airtime charge of each frame until the driver returns it.
+ */
+void ath11k_dp_tx_free_pending(struct ath11k_base *ab)
+{
+	struct ath11k_skb_cb *skb_cb;
+	struct sk_buff_head pending;
+	struct dp_tx_ring *tx_ring;
+	struct sk_buff *msdu;
+	int i, msdu_id;
+
+	__skb_queue_head_init(&pending);
+
+	for (i = 0; i < ab->hw_params.hal_params->num_tx_rings; i++) {
+		tx_ring = &ab->dp.tx_ring[i];
+
+		spin_lock_bh(&tx_ring->tx_idr_lock);
+		idr_for_each_entry(&tx_ring->txbuf_idr, msdu, msdu_id) {
+			idr_remove(&tx_ring->txbuf_idr, msdu_id);
+			__skb_queue_tail(&pending, msdu);
+		}
+		spin_unlock_bh(&tx_ring->tx_idr_lock);
+	}
+
+	while ((msdu = __skb_dequeue(&pending))) {
+		skb_cb = ATH11K_SKB_CB(msdu);
+		dma_unmap_single(ab->dev, skb_cb->paddr, msdu->len,
+				 DMA_TO_DEVICE);
+		ieee80211_free_txskb(skb_cb->ar->hw, msdu);
+	}
+}
+
 static void
 ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 				 struct dp_tx_ring *tx_ring,
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.h b/drivers/net/wireless/ath/ath11k/dp_tx.h
index 9303b5ba6e012..9a26de411e83a 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.h
@@ -22,6 +22,7 @@ int ath11k_dp_tx_htt_h2t_ver_req_msg(struct ath11k_base *ab);
 int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		 struct ath11k_sta *arsta, struct sk_buff *skb);
 void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id);
+void ath11k_dp_tx_free_pending(struct ath11k_base *ab);
 int ath11k_dp_tx_send_reo_cmd(struct ath11k_base *ab, struct dp_rx_tid *rx_tid,
 			      enum hal_reo_cmd_type type,
 			      struct ath11k_hal_reo_cmd *cmd,
-- 
2.53.0

