Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548617;
	b=tTT+aKAzQ9Vr9XLIgoB3zRuWk62uFf7J514b1Gvaoqi4FqD89ixG/CoYSOFysTY/9Ryf
	 QRhY09MVfHZ5MS6ZR0LZrbRF9KjOSZQk8GGMWVH5ndLPuzOA1mlGE0fHvqg8JS61M/cSq
	 dVvhGZn9UPOopq2H7LLUKlHl8Tn3H5L56tpyERVqBgE8IvNEG15BDJir2pQhe/69nN/Ms
	 85gYQ+d0JseOa05sTbSYdv1LU8Ykap/dUOtC3r/FCVCpyuO6CRrdcbqlQIOAGoymNlNfW
	 x8AyQbwJNjaZwG56Xca8PTMUGgcYCfBPrYsbP/yjS37AGbgcabmRowEILTi3qiGmNzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LxXSXmMD9Ly9Gc9/JzkXI9UTx1RpVnjgbb05skHngV0=;
	b=EpuXnBe2A6FUhBMTmIeN8JyJyF0zufDyOqVEZskgGKoVdSK6fvPhkcBk0WjZwEP9UWs1
	 zwUiU49QizSde8QQYXTV5r8DYiy+UL2Kqhzm9lX8OxnLf1AOekHbgYy2A73CMeHEgHUGE
	 KC9v3qeYwBprc+IOr8xSJb+Z9jJxhAAxhw4rKgsa7qlzQAxXK8/GvPMjBrtN4nitCmF+i
	 p6pgg9wbKDSNgl5oZ3MTMlUff4O1vqlUG6fcMI264AfwsepZPAHXrUMXEPbUwlAf+JCbL
	 CYgmtbYkrgD2Eb8d1wwKZ27BcoTTKbE9G+UHPBaEw9vGlXVc39jY53OfEXThiedNBhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4wBqJ9T;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC53606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 12:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFC53606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4wBqJ9T
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bc87b5e9dbso722758a91.0
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 04:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798548616; x=1799153416; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LxXSXmMD9Ly9Gc9/JzkXI9UTx1RpVnjgbb05skHngV0=;
        b=F4wBqJ9Tt3OethWDPmS4SPABjZxQJlpZl46qmRZiWMMqe2aY5MBzYXLV+JRdI+8Bzq
         ClQgSHEKEyGlTZKyIh0VlCgKgUbNKuZoLkqsDaReXZkYRTYj+AedHkUkuIgbgt8ZfhqH
         pwi3SFZySkE4iPGA79C5t8AqDs/D1phMlueXYaULaTYSK5V0pBg7lR4F7qhLAogokK7U
         13f1FvjwbyX/iJzmDNZbUZtV9k5j8zZ0Aii5Ga3XJX/KEmfRio8srN7Mz/Yk2zKs2leY
         EINwawe8UmofH6DIze6fXIp8X8zNN2kM/MRGjTg3bh9rnzLabBl5t3R22K3/PON1r334
         sDLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548616; x=1799153416;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LxXSXmMD9Ly9Gc9/JzkXI9UTx1RpVnjgbb05skHngV0=;
        b=sVM3+udJ2zx7/QQFWDp4oNhiniGivaNhY3bstZdGyJtcXd0XE9hgyj+TzrUNhvsj+e
         n7tdlo+gere92IEij0OkUFCxlCM5oDnfjIgR/jFMDIcDTjgQZfU24/w02nDQjyRwLzo8
         8gsIs3FLi6I69LU/PM8Ai79NOiTc06kp1nQvQFLwLMq6BAsAWdIHbG79BqWkxLKHJTzy
         Vmx/X5aY5CaH6/GoYc+OtSt64GuK0K1vRAfmLD3I+O2qWy7d2mrjYzlgdESEkrCbHU6x
         3uvL+u+9sMnE3/FjjL0fo3Qa2hOwUeP79wy2V4qsguWhBKcB/oCOOIK1Bz09VSRQ5XAR
         cPDQ==
X-Gm-Message-State: AB4q+uGs7DpaxCHkrjkDGMmmZ9aFW5psydU6VVNUhTD3nNc95tgWNAZx
	CZvwcgVy1vjYzV2uSMoIxjEVQr1oarAQdfeaDDUiUz8ro/9jrwZKRR4j
X-Gm-Gg: AZFdTZebm1cFl0yEhp0k4r/ALWtA5EWMuIoaQHyG3j5Y9sO8TsBGX6BkEaNAp+MdQIe
	vNbNp8plTmtPjankC89n91NSNzhjOpPaHI0UM5ParHf39bZ0UzLvdjX5rMnpgq8rsAmdBbWze9/
	7B4/vOJtUp88ldDhdxEkS1GHSgT2PpIpdK7yAOEjHU87unJ0fknjWdWHVmHhGevrXjHwt8s1f6R
	i0kqtSSmiKso00lrgBNs7RaT5Xk9qjw+DfJmTKdbn04P0Ju1RyJ5akM2LPmqifyN4WYsYWmClgJ
	osYh0sIAnAUiThSLojQ3WtJ05UEkwu2ANAEvmWAx1HpRymx3IyKVLO1KteKZWb1GVxctxhuvQUn
	maMuYUM6ZSQUpJqcwJ75ED4rz0RqomLcMxsdYUKe2yFpRWa3Ypn/ZkV3xVkNiUVhrIWGhPyaIgw
	aR2AsMVBQKILZm+/5pC8X5uTPTiQiYS79czjWebe7P2G70enSbQD7OuZIXFh8/DrfyMNXcEWcNH
	5YKSYuvvY65+hFi1Hp2Jm7EuzZdEcqqz+fdUS71nYasb1ywHSUditz71Yz5ranPe0aMDCP4ETMv
	E/b7wDOwTmDseb6hjfK8HsPiHo+MEzHSeon7PSLp7EJ/ScOwK1zNlnD2KQ0God1q1aok9WyFY5Y
	+MFdG+AgGoW1917Gi0+rIs9fTeVde5m1l4e9A5yZej3KHgofqWDVWL7RHv56ahPtfYg==
X-Received: by 2002:a17:90b:3843:b0:3bc:99b0:8906 with SMTP id 98e67ed59e1d1-3bc99b08a99mr4186049a91.25.1798548616300;
        Tue, 29 Dec 2026 04:50:16 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm54476201a91.0.2026.12.29.04.50.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:50:15 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH rtw-next 2/4] wifi: rtw88: 88xxa: Report short GI, LDPC and STBC
Date: Tue, 29 Dec 2026 20:49:16 +0800
Message-ID: <20261229124921.699650-3-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229124921.699650-1-hjf3108@gmail.com>
References: <20261229124921.699650-1-hjf3108@gmail.com>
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

The RX descriptor of RTL8812A and RTL8821A has a bit for each of them.

Tested with RTL8812AU.
LDPC was not seen because rtw88 doesn't advertise it for RTL8812A.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/rtw8812a.c |  1 +
 drivers/net/wireless/realtek/rtw88/rtw8821a.c |  1 +
 drivers/net/wireless/realtek/rtw88/rx.c       | 12 ++++++++++++
 drivers/net/wireless/realtek/rtw88/rx.h       |  4 ++++
 4 files changed, 18 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/rtw8812a.c b/drivers/net/wireless/realtek/rtw88/rtw8812a.c
index b7a07ff84a6f..6656fbe05097 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8812a.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8812a.c
@@ -1092,6 +1092,7 @@ const struct rtw_chip_info rtw8812a_hw_spec = {
 	.hw_feature_report = false,
 	.c2h_ra_report_size = 4,
 	.old_datarate_fb_limit = true,
+	.rx_enc_flags = true,
 	.usb_tx_agg_desc_num = 1,
 	.iqk_threshold = 8,
 	.bfer_su_max_num = 2,
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8821a.c b/drivers/net/wireless/realtek/rtw88/rtw8821a.c
index 33500bc7ed5f..732ab5755a54 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8821a.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8821a.c
@@ -1196,6 +1196,7 @@ const struct rtw_chip_info rtw8821a_hw_spec = {
 	.hw_feature_report = false,
 	.c2h_ra_report_size = 4,
 	.old_datarate_fb_limit = true,
+	.rx_enc_flags = true,
 	.usb_tx_agg_desc_num = 6,
 	.iqk_threshold = 8,
 	.bfer_su_max_num = 2,
diff --git a/drivers/net/wireless/realtek/rtw88/rx.c b/drivers/net/wireless/realtek/rtw88/rx.c
index 793e62a68c3c..e9e8feea20e8 100644
--- a/drivers/net/wireless/realtek/rtw88/rx.c
+++ b/drivers/net/wireless/realtek/rtw88/rx.c
@@ -319,6 +319,18 @@ int rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void *rx_desc8,
 
 	pkt_stat->bw = le32_get_bits(rx_desc->w4, RTW_RX_DESC_W4_BW);
 
+	switch (rtwdev->chip->id) {
+	case RTW_CHIP_TYPE_8812A:
+	case RTW_CHIP_TYPE_8821A:
+		/* short preamble with the CCK rates */
+		pkt_stat->sgi = le32_get_bits(rx_desc->w4, RTW_RX_DESC_W4_SPLCP);
+		pkt_stat->ldpc = le32_get_bits(rx_desc->w4, RTW_RX_DESC_W4_LDPC);
+		pkt_stat->stbc = le32_get_bits(rx_desc->w4, RTW_RX_DESC_W4_STBC);
+		break;
+	default:
+		break;
+	}
+
 	pkt_stat->tsf_low = le32_get_bits(rx_desc->w5, RTW_RX_DESC_W5_TSFL);
 
 	if (unlikely(pkt_stat->rate >= DESC_RATE_MAX))
diff --git a/drivers/net/wireless/realtek/rtw88/rx.h b/drivers/net/wireless/realtek/rtw88/rx.h
index 74359f641c76..5449f8ef2851 100644
--- a/drivers/net/wireless/realtek/rtw88/rx.h
+++ b/drivers/net/wireless/realtek/rtw88/rx.h
@@ -39,6 +39,10 @@ struct rtw_rx_desc {
 
 #define RTW_RX_DESC_W3_RX_RATE		GENMASK(6, 0)
 
+/* not all chips have these three */
+#define RTW_RX_DESC_W4_SPLCP		BIT(0)
+#define RTW_RX_DESC_W4_LDPC		BIT(1)
+#define RTW_RX_DESC_W4_STBC		BIT(2)
 #define RTW_RX_DESC_W4_BW		GENMASK(5, 4)
 
 #define RTW_RX_DESC_W5_TSFL		GENMASK(31, 0)
-- 
2.98.0

