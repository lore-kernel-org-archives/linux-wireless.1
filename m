Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028492;
	b=UnO0o9rOSnnPGFO6hoVRZYbpcfsC3NioRslj1dINDNFiIaO6xG0sxdXHcfzOOiu07wCn
	 HPTbILM6p8nuETl5fSyJZFU4osiZPy/2pyQkChj906JFFca8QwkLZMbwGHhtkhzd1ETz9
	 Vo4Hhae+zPWlBcHBHU7dM1McwN2R0u5j8lORb/Pb12i/IOsrSgLOeNvrFt3ZCqrkieB4A
	 Aler2MDFeuOSuOfEEZbHW1StIkS5b7bLSaf53VQ6bbgyaGFw9Er01UBBshH6o7HiPDeH4
	 vNDnfM88j5CXamYUX7dHyDoWY8wzfyxFjqUa1ipbJLLJYgO94BVB11Gj9TEt8h+yOSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CxFM+BlQHH88t6seQSvU+n3DirNodHcJnXAWkczJwIE=;
	b=WqcntZVjWSVX6LwjEKBMsj9VheMm0vJZjurZwZ99Ey9f5a3MZ121eshlYviVkSMXm3jD
	 sDWFmP3wUTDo2/eEdsJBzA0ly+dKXNeM27dHHf0RCKlj9qMQYsAahlGvcj4Fa61j3eZMD
	 ViPEkipG5xSGzYJyXgR5NOy4Vqrtbo05dnMc/YmJ3J7FJ4bje5ZWhIxPdJhGpftw+3dGU
	 VV6tdGM5fFJeiGM2GghiCepJ6BXK4VTmfUK19JqkgA67CqC44sALATeotwc31MMpnunRj
	 vMfTpcj4ZvhxMhv9rJZV8XXxJ6C5XDcuVYKmdXjl/9sFaGButlWO+uVXCsXBZaxpRpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HEsdvgVw;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3315860A2603
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3315860A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HEsdvgVw
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c566eb60272so296140166b.1
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028490; x=1798633290; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CxFM+BlQHH88t6seQSvU+n3DirNodHcJnXAWkczJwIE=;
        b=HEsdvgVwdPtY6Y9cWjdzWS5s32tRCkS0xaLz+HVntde8VLVGP8SV74CzIpmrJnSs2Q
         ZmEuAjUXPUDQr25NDDiNR6H1gjm8M5Yqfmb5NwuB+MtNFunyNwkV1NIgn8JZH0FRLC8D
         1pcUXnpqIBJswdBVAp9R+lvOC7970BaVyaiUvpMYnlJ/wFmqoqHUJuB5x7Zr1v8wDvf8
         q5gJ5YefOn9PHJ5mQVGYLbRb/QVhSZaOJQ3lx+SdMBTZLTaPxTyWkjXMnzt/DSYLYMtR
         p502lJpyBWkhLupQwGSEW+AR3/25N+Hw6EonsclUYHoOwShtdlSXX6YY1d02LC49PsA6
         O/Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028490; x=1798633290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CxFM+BlQHH88t6seQSvU+n3DirNodHcJnXAWkczJwIE=;
        b=Oor0PzgmlawOltIMEiro2FX2F9GJSisBffNjYTExGu25/vXKD7zoe1l1OnSgjWj/jv
         CikmqI6Uhhst9yzRNrM4OFv7PzPsi4fqPBd4VefvVpKOlXg8JFId6Si+DgPgpkj+8VFh
         DMCO/TEkn2FSXaVTZi6wSsvaTHKuGzZS9oxDGRnzsaENwykND7JYZuuUqUVxPvUA57Kj
         Zwq81+xh2iCl1JMSQytgcKfK4qDNa5PgRCm0qEeydkv1y8dlzIN6jM/lhzbOBmz/V+s1
         LR8tlrJfZ3fv8OJ5C8xHwHhXtBgteeMllVHViMp4pk8ClzBZYS7YearVP0+bMrSBXURk
         tqCQ==
X-Gm-Message-State: AB4q+uGDFKJzYKyCIePhcnRijnkqgbO39nCiCo5Q1YlYV+StkADCGj/4
	Gajq+Q7N6Nvop5lssFZ1lMLagM5BSoWE8cb4Gn3vbOnDfBK0hXoUAPaoIPKZNtb8KA==
X-Gm-Gg: AZFdTZfm/irctVwDD7srDUd/OHxh9SHXuFs07rYrG/LuYP6R1+jVrI1khGQjDfjxMav
	zj+0RKkHRb6b9uN9hoth9pXaj8TnaRnwtClydEjaq6d6qP26n7uzCaY/V3HAZzwU3RBu1gPT5IR
	FnzgfbWJIEPxnMYb6uV6eNeRxZmyYFAhzrfGYk3Cxn8H57FS6uygrr0JQha/F6UgYYUY/+8hmyT
	sXxVeMNHz0qzmZ8ejg5l7F0F5gxigsxRJvFoPNgREnKnMfwRaUb+27EypDhLr0Ypl86kmw9+jua
	l9UlVV5fnJaORccoOq2QJw+1gpsn3zGwdr9nP2rVfQ6Iugs58KGzikXHwkIeAwG5BSYbHha5GQP
	lfOo9Pg/2GCcrI/Ne9B0TDHqk3exPV9OZYnxM/r8P2y+sTthFTjMxXGCBCrJHlTTBGsI0D1IvaH
	0igugmnE+zvUrpqHsSjc2pXW59goZQoojJAIC6eKdzKLJCvz8je7YGoH53L0dJM7evL/kzAi6Po
	RQ/rWsIHa+Vz7cR02R8KthVNqsUHCu7tTGwpFr99O6PvTY+JNYCLHQLGEqPknkJe8oOYsuqOm6T
	/3qg8OEx4p9OAJSfdKRPyfw/QG/7lzWevV9kgIpIlAaToJ5gkbdxPhzpyvAmjT3HhCcru9L1sTM
	elUTQlmn8sfNCUm/Ts2vqbqbIaWvn0BiyuZ0NTTO7WU4kF+y5KwvDbHdHsea0mlrt6j/3f4tbIk
	ck13rrQrHc1EA/PNxwUxqvlakMYNc4YyfKlGqBO6NJlBRrvj/4yuyvt094qA9tngjZos7pcBg3Y
	Nay8v45PnrjKrvTbzuUL8aVXDDXkeKJYPXJB7MKhbMzM7rWQGOVi0HYD1o5nZKQvVbKoCJygPHU
	JArkL2pkjYFK5Sc/pJWXLKcF3FIm07YZMg==
X-Received: by 2002:a17:906:7311:b0:c59:8939:43d9 with SMTP id a640c23a62f3a-c59ea82d961mr385677166b.41.1798028490560;
        Wed, 23 Dec 2026 04:21:30 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:30 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Kang Yang <kang.yang@oss.qualcomm.com>,
	Aloka Dixit <quic_alokad@quicinc.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 03/11] wifi: ath11k: restore the filter of the data ring after monitor mode
Date: Wed, 23 Dec 2026 13:21:18 +0100
Message-ID: <1863cca0c22af93efa7686af7e897e0744cf5efd.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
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

Chips without a separate monitor ring, such as QCA6390 and WCN6855,
receive a monitor's frames through the ring for data. When a monitor
starts, ath11k opens the filter of this ring for all frames of all
networks. Nothing closes it again when the monitor stops, so a station
goes on with the filter of the monitor until the firmware is restarted.

Send the filter for data then: unicast, multicast and null data frames
for this device and block ack requests, as ath12k sets it for WCN7850.

Fixes: 701e48a43e15 ("ath11k: add packet log support for QCA6390")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp.h    |  9 +++++++++
 drivers/net/wireless/ath/ath11k/dp_tx.c | 11 +++++++++--
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index 84f66839f0c6d..aced5ad0f4dd2 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -975,6 +975,15 @@ enum htt_rx_data_pkt_filter_tlv_flasg3 {
 		HTT_RX_FILTER_TLV_FLAGS_PER_MSDU_HEADER | \
 		HTT_RX_FILTER_TLV_FLAGS_ATTENTION)
 
+#define HTT_RX_FILTER_TLV_FLAGS_DATA_BUF_RING \
+		(HTT_RX_FILTER_TLV_FLAGS_MPDU_START | \
+		HTT_RX_FILTER_TLV_FLAGS_MSDU_START | \
+		HTT_RX_FILTER_TLV_FLAGS_RX_PACKET | \
+		HTT_RX_FILTER_TLV_FLAGS_MSDU_END | \
+		HTT_RX_FILTER_TLV_FLAGS_MPDU_END | \
+		HTT_RX_FILTER_TLV_FLAGS_PACKET_HEADER | \
+		HTT_RX_FILTER_TLV_FLAGS_ATTENTION)
+
 struct htt_rx_ring_selection_cfg_cmd {
 	u32 info0;
 	u32 info1;
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index d0015ace5db21..f0fbef4e335bd 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -1225,8 +1225,15 @@ int ath11k_dp_tx_htt_monitor_mode_ring_config(struct ath11k *ar, bool reset)
 						       HAL_RXDMA_MONITOR_BUF,
 						       DP_RXDMA_REFILL_RING_SIZE,
 						       &tlv_filter);
-	} else if (!reset) {
-		/* set in monitor mode only */
+	} else {
+		if (reset) {
+			/* Back to what a station or an AP receives */
+			tlv_filter.rx_filter = HTT_RX_FILTER_TLV_FLAGS_DATA_BUF_RING;
+			tlv_filter.pkt_filter_flags2 =
+				HTT_RX_FP_CTRL_PKT_FILTER_TLV_FLAGS2_BAR;
+			tlv_filter.pkt_filter_flags3 = HTT_RX_FP_DATA_FILTER_FLASG3;
+		}
+
 		for (i = 0; i < ab->hw_params.num_rxdma_per_pdev; i++) {
 			ring_id = dp->rx_mac_buf_ring[i].ring_id;
 			ret = ath11k_dp_tx_htt_rx_filter_setup(ar->ab, ring_id,
-- 
2.53.0

