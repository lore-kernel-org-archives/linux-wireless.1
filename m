Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548624;
	b=xXRTZ50LaGu632GCW9oV2eJoZ4X1GFv11PJ4D2/xL2HpLRxJvaRL3zAqJzkT5Cqt+uEB
	 eSOj07ICkBybZVM5sLpr1sX1mjQOTnMKnrJIXcH+wQIyRSChs/4Oa6/kZYamcXSJowCZn
	 RdyqK8ue6uHdKNxPy55loJ9GCbUR3Q4ML6iuAD+i3PzUq+l74Xih85Nh0vEDTYjJpHCbu
	 9NMT6xcjAS9Ms32kLFd3o4HZBkFWbP1Eg5fccsiszU40MqwzAk2cGzJmNsIh8hkSYJM3f
	 Bgsh1FL/UsGgHYpGJNnc8GIl88ldvkdd2XzI+2MGEM9/lY3VllHlM/K3hoh/65yYPkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rZiPwj33t9M/gbzX1Ae2pD/m9MzV7rGcnh23yzvX8T0=;
	b=ZebnbU6qKhKAnnLf0iuBdAMUpLzqbc2UbelDZwur3s3EivvCiZ6PIEy6s+v3atC3CmHL
	 X+Yb0bESr7n+32ry4oTuad3SmVgylOWkvnf1xdPKHbCjLmbCqUQqactdULYE9KziTCSVB
	 jGIerBhxQfslTrbzXLe0YxkDobZbGdSrsyI5YwShtTwsxegXRTsTB90Um/w0RWADYJzUB
	 foALemfC7Xd+hg2pchqBtHgdS83QmaqIVcw0awvLIwu8Ih1VrL8cbb4+oelUYt8ZXV4gH
	 zlkqNXVlabVqzoGlePVoiB0S3P3dy3srD+IrB6u4IyQ9hxP5tTSzEe4Vg/+Kz/VAspQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HAUttz0l;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3AEF606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 12:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3AEF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HAUttz0l
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bc87b5e9dbso722791a91.0
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 04:50:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798548623; x=1799153423; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rZiPwj33t9M/gbzX1Ae2pD/m9MzV7rGcnh23yzvX8T0=;
        b=HAUttz0lzuWK1+BsyQ/ZYd6GPpct8y3uxKuZs8UTaXQJ051Zc5iOPaGaZEbkeyhLJs
         N3dvRGqweVUsyoFWVZe5FBd8L7qhlea1pjTYJpkaIzR3s3hvYAFWmw/s50PryDnLysyw
         kpKpw0OYzFjz98icidgliXeKZrTJF0MjETnyPm4H50Mh7kWRIfLKJOc1nDunV2/XNWX6
         YsjcRnho9TzJ025278HPO9Yb8Yr7MK1/RDh0RpXJEo1LLCjHchPwiHhko6IoFMzx6FrN
         QWv39lXEDVzKeUHAE6MvGDvYBj1MdrnFlYqE9tXr4NEnCYYsEPJub9rMaPIDkeKekjZo
         1Abg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548623; x=1799153423;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rZiPwj33t9M/gbzX1Ae2pD/m9MzV7rGcnh23yzvX8T0=;
        b=byxktAfLJFavgeM7Oscr43dn6BN2Nwog+ElyHJ3nmcwcq8NmU0IvGO8LEg9ikvwDUI
         MD2MAL+GTIFwK9xmslyDD8bai/P6M0NbPgxMPue+HCyPS2RItD0Gj0AxrSBYDi8LKPID
         NVh4jJi3OjNwYxek679UIwbWjeaX4/920Apd4a+P1kvoSXAHBGiXbJjBGMGQX9P5RWnP
         FXFDWgRBR6mjt0e4+wnaT+tHkMztAa6pNSphCiZNleJIcuX6vFkeTIQAZ8WgGLF1vEnj
         G8CjD+kbmJs5S8pV8ze7Ki2GGZm0MDiZyuEZHiXW1AfEr0g5STKDPtPxOIMJXevjFzTS
         UxEg==
X-Gm-Message-State: AB4q+uG5eqx+115IIaoxT0fErPXXyw74nZhPj6sbQbqcSw0imWwuuqkJ
	YXvtAukW2jxRdtdwtukuYTqpdZC4XnlKtVDq0HkO4Oujbq0QLZDEmIpf
X-Gm-Gg: AZFdTZdgk7nj/KEUUw/jfLn44kwIGNXPkaAQt1Uf8V4jyxVtqI9Xpg2jWJCwfIvZlKH
	1oIf9llpA8XeZ0PKrlzq/FxhY3qjxaosF5cyTj74N3HKGdhyao2bGIutltqRbSBOF23Paco3Ti7
	FtJcVXCaF81W0HqFkHIB5DbG4KBN5e/nhTy8BNReAj82v34dt34/b9E9Mnp/rsaOSJkVFo+3kWq
	0YVGkFpgiQ8mAcicv/0cNU2Pi4lG1MMR34WmAJ2jpI9Rd+Xe6AWFIOZGJHgwK+c62Z2d+QDhqZs
	JhxQZZK8ZdSgvlYVtc+e1EaWEVF05u62PVycozS0LMLTUcznhqBEJV6nUqmLqm3dbNhrIZtLHMn
	Vvtj1pL7B5QHUoJUOlMwIp1tumoLyN3GlkAxFaFk1KqZ/grUB1dMyMF9cVlqdNAr55R4wj3gEeq
	/LpPcINSL9BBTh5zUPQ5Y8gPzvY4urbN+lk3QEsQVcpquLir1KFIGS/9uSBARmFdjhPc0MUD37d
	aPfZ65COGmcC0UqsTSk5TC5bRR4f3ybFOqzelcaqJSeBMa7UNj+akOTIphm7Y0sZCgF+9queRTQ
	V2K96IEO1k4YewrLefKRt5FtzUcIeyI8kXOXexF5QotkGmE7zDfHF18Uc5h1kGlpNcyzRhCIQcC
	s964yPWFU5Np79gB405/c+NW1sIu3CMMiXe4RhWw9xktpv9c86yIo72KZrxvSNcd+8w==
X-Received: by 2002:a17:90b:4b04:b0:3bb:abc9:bdd5 with SMTP id 98e67ed59e1d1-3bbbb226fadmr17676632a91.15.1798548622848;
        Tue, 29 Dec 2026 04:50:22 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm54476201a91.0.2026.12.29.04.50.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:50:22 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH rtw-next 4/4] wifi: rtw88: 8821c/8822b/8822c: Report LDPC and STBC
Date: Tue, 29 Dec 2026 20:49:18 +0800
Message-ID: <20261229124921.699650-5-hjf3108@gmail.com>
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

RTL8821C, RTL8822B and RTL8822C have them in the PHY status.
Short GI not implemented because it is not known which bit they
report them in.

Compile tested only.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/rtw8821c.c | 3 +++
 drivers/net/wireless/realtek/rtw88/rtw8821c.h | 4 ++++
 drivers/net/wireless/realtek/rtw88/rtw8822b.c | 3 +++
 drivers/net/wireless/realtek/rtw88/rtw8822b.h | 4 ++++
 drivers/net/wireless/realtek/rtw88/rtw8822c.c | 3 +++
 drivers/net/wireless/realtek/rtw88/rtw8822c.h | 4 ++++
 6 files changed, 21 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/rtw8821c.c b/drivers/net/wireless/realtek/rtw88/rtw8821c.c
index 83ac6b732e80..42cb1e324b73 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8821c.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8821c.c
@@ -657,6 +657,8 @@ static void query_phy_status_page1(struct rtw_dev *rtwdev, u8 *phy_status,
 	pkt_stat->rssi = rtw_phy_rf_power_2_rssi(pkt_stat->rx_power, 1);
 	dm_info->rssi[RF_PATH_A] = pkt_stat->rssi;
 	pkt_stat->bw = bw;
+	pkt_stat->ldpc = GET_PHY_STAT_P1_LDPC(phy_status);
+	pkt_stat->stbc = GET_PHY_STAT_P1_STBC(phy_status);
 	pkt_stat->signal_power = max(pkt_stat->rx_power[RF_PATH_A],
 				     min_rx_power);
 }
@@ -2004,6 +2006,7 @@ const struct rtw_chip_info rtw8821c_hw_spec = {
 	.hw_feature_report = true,
 	.c2h_ra_report_size = 7,
 	.old_datarate_fb_limit = false,
+	.rx_enc_flags = true,
 	.ht_supported = true,
 	.vht_supported = true,
 	.lps_deep_mode_supported = BIT(LPS_DEEP_MODE_LCLK),
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8821c.h b/drivers/net/wireless/realtek/rtw88/rtw8821c.h
index ea85b7e73050..30a664c9af08 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8821c.h
+++ b/drivers/net/wireless/realtek/rtw88/rtw8821c.h
@@ -199,6 +199,10 @@ extern const struct rtw_chip_info rtw8821c_hw_spec;
 	le32_get_bits(*((__le32 *)(phy_stat) + 0x01), GENMASK(11, 8))
 #define GET_PHY_STAT_P1_HT_RXSC(phy_stat)                                      \
 	le32_get_bits(*((__le32 *)(phy_stat) + 0x01), GENMASK(15, 12))
+#define GET_PHY_STAT_P1_LDPC(phy_stat)                                         \
+	le32_get_bits(*((__le32 *)(phy_stat) + 0x01), BIT(29))
+#define GET_PHY_STAT_P1_STBC(phy_stat)                                         \
+	le32_get_bits(*((__le32 *)(phy_stat) + 0x01), BIT(30))
 #define GET_PHY_STAT_P1_RXEVM_A(phy_stat)                                      \
 	le32_get_bits(*((__le32 *)(phy_stat) + 0x04), GENMASK(7, 0))
 #define GET_PHY_STAT_P1_RXEVM_B(phy_stat)                                      \
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8822b.c b/drivers/net/wireless/realtek/rtw88/rtw8822b.c
index cb05891c1627..64cba978c6d5 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8822b.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8822b.c
@@ -884,6 +884,8 @@ static void query_phy_status_page1(struct rtw_dev *rtwdev, u8 *phy_status,
 	pkt_stat->rx_power[RF_PATH_B] = GET_PHY_STAT_P1_PWDB_B(phy_status) - 110;
 	pkt_stat->rssi = rtw_phy_rf_power_2_rssi(pkt_stat->rx_power, 2);
 	pkt_stat->bw = bw;
+	pkt_stat->ldpc = GET_PHY_STAT_P1_LDPC(phy_status);
+	pkt_stat->stbc = GET_PHY_STAT_P1_STBC(phy_status);
 	pkt_stat->signal_power = max3(pkt_stat->rx_power[RF_PATH_A],
 				      pkt_stat->rx_power[RF_PATH_B],
 				      min_rx_power);
@@ -2554,6 +2556,7 @@ const struct rtw_chip_info rtw8822b_hw_spec = {
 	.hw_feature_report = true,
 	.c2h_ra_report_size = 7,
 	.old_datarate_fb_limit = false,
+	.rx_enc_flags = true,
 	.ht_supported = true,
 	.vht_supported = true,
 	.lps_deep_mode_supported = BIT(LPS_DEEP_MODE_LCLK),
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8822b.h b/drivers/net/wireless/realtek/rtw88/rtw8822b.h
index 1083953e0f82..6ef9a84d46f0 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8822b.h
+++ b/drivers/net/wireless/realtek/rtw88/rtw8822b.h
@@ -136,6 +136,10 @@ _rtw_write32s_mask(struct rtw_dev *rtwdev, u32 addr, u32 mask, u32 data)
 	le32_get_bits(*((__le32 *)(phy_stat) + 0x01), GENMASK(11, 8))
 #define GET_PHY_STAT_P1_HT_RXSC(phy_stat)                                      \
 	le32_get_bits(*((__le32 *)(phy_stat) + 0x01), GENMASK(15, 12))
+#define GET_PHY_STAT_P1_LDPC(phy_stat)                                         \
+	le32_get_bits(*((__le32 *)(phy_stat) + 0x01), BIT(29))
+#define GET_PHY_STAT_P1_STBC(phy_stat)                                         \
+	le32_get_bits(*((__le32 *)(phy_stat) + 0x01), BIT(30))
 #define GET_PHY_STAT_P1_RXEVM_A(phy_stat)                                      \
 	le32_get_bits(*((__le32 *)(phy_stat) + 0x04), GENMASK(7, 0))
 #define GET_PHY_STAT_P1_RXEVM_B(phy_stat)                                      \
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8822c.c b/drivers/net/wireless/realtek/rtw88/rtw8822c.c
index a224a30bbea3..5ba5d6073a5f 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8822c.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8822c.c
@@ -2632,6 +2632,8 @@ static void query_phy_status_page1(struct rtw_dev *rtwdev, u8 *phy_status,
 	pkt_stat->rx_power[RF_PATH_B] = GET_PHY_STAT_P1_PWDB_B(phy_status) - 110;
 	pkt_stat->rssi = rtw_phy_rf_power_2_rssi(pkt_stat->rx_power, 2);
 	pkt_stat->bw = bw;
+	pkt_stat->ldpc = GET_PHY_STAT_P1_LDPC(phy_status);
+	pkt_stat->stbc = GET_PHY_STAT_P1_STBC(phy_status);
 	pkt_stat->signal_power = max3(pkt_stat->rx_power[RF_PATH_A],
 				      pkt_stat->rx_power[RF_PATH_B],
 				      min_rx_power);
@@ -5277,6 +5279,7 @@ const struct rtw_chip_info rtw8822c_hw_spec = {
 	.hw_feature_report = true,
 	.c2h_ra_report_size = 7,
 	.old_datarate_fb_limit = false,
+	.rx_enc_flags = true,
 	.default_1ss_tx_path = BB_PATH_A,
 	.path_div_supported = true,
 	.ht_supported = true,
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8822c.h b/drivers/net/wireless/realtek/rtw88/rtw8822c.h
index c27e4c394a43..0cbceaf66048 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8822c.h
+++ b/drivers/net/wireless/realtek/rtw88/rtw8822c.h
@@ -164,6 +164,10 @@ const struct rtw_table name ## _tbl = {			\
 	le32_get_bits(*((__le32 *)(phy_stat) + 0x01), GENMASK(15, 12))
 #define GET_PHY_STAT_P1_CHANNEL(phy_stat)				       \
 	le32_get_bits(*((__le32 *)(phy_stat) + 0x01), GENMASK(23, 16))
+#define GET_PHY_STAT_P1_LDPC(phy_stat)                                         \
+	le32_get_bits(*((__le32 *)(phy_stat) + 0x01), BIT(29))
+#define GET_PHY_STAT_P1_STBC(phy_stat)                                         \
+	le32_get_bits(*((__le32 *)(phy_stat) + 0x01), BIT(30))
 #define GET_PHY_STAT_P1_RXEVM_A(phy_stat)                                      \
 	le32_get_bits(*((__le32 *)(phy_stat) + 0x04), GENMASK(7, 0))
 #define GET_PHY_STAT_P1_RXEVM_B(phy_stat)                                      \
-- 
2.98.0

