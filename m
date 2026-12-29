Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548621;
	b=D0kqasLCAfAXSHOEZCOtGTBabFjzrtQhvqFscsEdxJbwzyEzF1SquLzvAGadk6N46sKn
	 QJig1EoldY4uVJukGVA90QIDc+OPOAHuEpQ1ble5cNXqdB7RxQ5KUtw3GpOpLqRQqxFXF
	 RTf2zXLjn/kiy7RA32m5WIaU2RpTAQ4+D+ZEoQqyY0N+UIOCQOLeE4mZ76XqJ5AM0pYZr
	 WIVJ9BgHRI2qcN6xtRrwQ4QnkVi49gwJCu2heriun3HQ5V8NtRhJ18Qdo/yp6M9o2fsDb
	 2nDXI9I04pANlzcThcjSBI0FLORMrEIoR1Mlfz5AgbQvWx4u1NZuiDEY2OQWsF8B2Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+ZsIHUZVjfo6kJs1x5/N4y/O67qcqGaT/Tqn/qCphkU=;
	b=Bpb1Muf35oFatfAEimm5XLALqmFjIQAy3WMkAM6fYKxnLRq4oauhz1j/NE9hQQcEFigy
	 2Rsy/NcJTgICQjO9QWFf/gA5PLPr7aWYyhsVcbpxIBX88qKLhta9bteIUYYf1CKzL96xB
	 NQUVWyq562VzicbX5wxd474HzYEt2hDoMlAVM7tVuxG4NYWjkXWcIWmqPpbCubWLuRfV9
	 h7hRwzNpS+QCiwNwMkAbk4SDspUdyRYMJtLaIleTsE4wpYYRFwT9mFGTS7rtEQQP2ao8Q
	 HuF0gANXJlN/glLFlLJ7cUxEifPFEMABvMywARC1BjB3yjixhRP3M0XoUKkcEJRXBoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S4xm36e9;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47138606A335
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 12:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47138606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S4xm36e9
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce48a9322f6so1099395a12.1
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 04:50:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798548620; x=1799153420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ZsIHUZVjfo6kJs1x5/N4y/O67qcqGaT/Tqn/qCphkU=;
        b=S4xm36e94LvBoJ8kZ4Ivj9VXyUjiscMUQOPoeEMthx7jxGFLmWZrfskIRJY8u+AFWh
         YCtVfmmU7fLWsRsyNa8fA0ka+e1i2fFuzihvqAqNgNUcPoCNKSx8M7Kd3SH+a9TPXXVL
         Mgq9r5lsuQDZt6tpSO5bThA+XgWwUQQwyIaZ6ZjscNmc3ucTqZYqcfUjRIYaJAwukhb9
         GxI9DfnEFW6Eu5IpJbct4PuQDuBx47BW8Nbwu8Veug8TyiRiPmZsaKYXs6JoeeWqzsYp
         mP3Mz+YvGIWAIOzccE8rOogpb2Rpgs5tuY3ezkB0FYxeiODixH7nlHfAc2+zp4UUrraa
         CJZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548620; x=1799153420;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+ZsIHUZVjfo6kJs1x5/N4y/O67qcqGaT/Tqn/qCphkU=;
        b=snHTOZo/ZRzTWJW+vuB5FENf6LbALP7PgvypiyLftaezTcN/92w4SkA1s8ZZjvqHkS
         o3WFfcXZg2VbmuRJ3MC5yAS5PJ7IwCE/TOBYZ3svpDiZhGcaHarv7ZHoM3cIKdlapPlM
         PUbpdlmyJbyyuqHnjmNjaU3IG3FfO/yTHO/1er6uwgU2mEx0JDpJnAKL89VCwNs3dm3e
         YEQ7tCL4EYTt3o1Mp/xpNctoGHsr9o1SaGgVNLZCY3r2kiNC2/9S+2LmUGRgWL0GMGnY
         nKVq6fleIYgmIDBST2i1EDzxVnk748wbVev3RI+92IcU9huaXfy51WbJ5glco5DGOv48
         B7Vg==
X-Gm-Message-State: AB4q+uHDf4RuZVcNobxyXUk0id0CrezYji54TlgxN9JW7ycqGcwE43Lq
	1QHTydUMABjvX3aG+u9i4rwn3DhRpREliQknL3j6iCnrzB0jLqzDLlUs
X-Gm-Gg: AZFdTZe4F/zMlYZ3HupvSMXe4D3cuvPVrvpLBjdeEPjuk9/bv5Nku+MMZ3R4mW2eqtY
	/ot1PyBBu2qhYQ42abTKibv+Nv6PTkW77p4fw3hh/rib6KcStUbq0k53lLVGwDjWhpGrhY1X0ie
	lAVFHePRgfbdP7dfnPpQtUq4qjf/wkpUNvAiqchfWhfA8crK1ExADLR8Pl8MsPA25Vs04DHBaNL
	VfT2NguLXv8xKRTy7+TqhZ9R/jxuNC7NGoh13AapdkryvFIWy+eNJVLznsnedeCcmyB3p5OSVuo
	HjIQejOdO+aDNXMkqm1iSMNjHhihy3xnnj4XrmDfdGprJ91IeGxXLRPESmZyc81MLJykNfDaz9O
	EGxO4GlsfBTZu/gTdtniMIQB9I57UPb72yOcwJhnZy6B75vK2poiZU0pmGJZW76uTOZ7a7Dfryw
	jNIUnh6fVrfPhnGXVnWsqVNXIwKaeDpicVuiNw7t2wPmH7hytAquw5P/DDHgl+BBwwI4EWDBZmW
	jMfR40MNLrVNN2m6OTMHmHu2LbiPexU43JziJlwsaHhvlpP88bGZp8cOKqEB89zY22Y/L0/cWr+
	iKMR53r/4mHwibeSk1artv8bIh9oLXuhGATFD5b5I6Xrqmi1YUBiGAq+vBH1FJIqzkY9o58Ypi6
	yvWStCFimeMBwTJTTkLUnHdRcbJCCazuQwlDN1gZCfKEaOdisgcgl7SIX4WluHF9RoQ==
X-Received: by 2002:a17:90b:380d:b0:3bc:de0d:4fa7 with SMTP id 98e67ed59e1d1-3bcde0d51c6mr86727a91.56.1798548619607;
        Tue, 29 Dec 2026 04:50:19 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm54476201a91.0.2026.12.29.04.50.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:50:19 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH rtw-next 3/4] wifi: rtw88: 8723x: Report short GI, LDPC and STBC
Date: Tue, 29 Dec 2026 20:49:17 +0800
Message-ID: <20261229124921.699650-4-hjf3108@gmail.com>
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

RTL8703B and RTL8723B also has the bits in the RX descriptor.
Short GI not implemented because it is not known which bit they
report them in.

Tested on RTL8723BS. RTL8703B and RTL8723D are compile tested only.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/rtw8703b.c | 1 +
 drivers/net/wireless/realtek/rtw88/rtw8723b.c | 1 +
 drivers/net/wireless/realtek/rtw88/rtw8723d.c | 3 +++
 drivers/net/wireless/realtek/rtw88/rtw8723d.h | 4 ++++
 drivers/net/wireless/realtek/rtw88/rx.c       | 2 ++
 5 files changed, 11 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/rtw8703b.c b/drivers/net/wireless/realtek/rtw88/rtw8703b.c
index bf2dde05f3a0..f23172280ed2 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8703b.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8703b.c
@@ -1941,6 +1941,7 @@ const struct rtw_chip_info rtw8703b_hw_spec = {
 	.hw_feature_report = true,
 	.c2h_ra_report_size = 7,
 	.old_datarate_fb_limit = true,
+	.rx_enc_flags = true,
 
 	.path_div_supported = false,
 	.ht_supported = true,
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8723b.c b/drivers/net/wireless/realtek/rtw88/rtw8723b.c
index 19bb9fd7417b..c9a7028d088e 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8723b.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8723b.c
@@ -2492,6 +2492,7 @@ const struct rtw_chip_info rtw8723b_hw_spec = {
 	.hw_feature_report = false,
 	.c2h_ra_report_size = 4,
 	.old_datarate_fb_limit = true,
+	.rx_enc_flags = true,
 	.path_div_supported = false,
 	.ht_supported = true,
 	.vht_supported = false,
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8723d.c b/drivers/net/wireless/realtek/rtw88/rtw8723d.c
index a2b3e7a2ad99..6c582cfbca1b 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8723d.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8723d.c
@@ -191,6 +191,8 @@ static void query_phy_status_page1(struct rtw_dev *rtwdev, u8 *phy_status,
 	pkt_stat->rx_power[RF_PATH_A] = GET_PHY_STAT_P1_PWDB_A(phy_status) - 110;
 	pkt_stat->rssi = rtw_phy_rf_power_2_rssi(pkt_stat->rx_power, 1);
 	pkt_stat->bw = bw;
+	pkt_stat->ldpc = GET_PHY_STAT_P1_LDPC(phy_status);
+	pkt_stat->stbc = GET_PHY_STAT_P1_STBC(phy_status);
 	pkt_stat->signal_power = max(pkt_stat->rx_power[RF_PATH_A],
 				     min_rx_power);
 	pkt_stat->rx_evm[RF_PATH_A] = GET_PHY_STAT_P1_RXEVM_A(phy_status);
@@ -2144,6 +2146,7 @@ const struct rtw_chip_info rtw8723d_hw_spec = {
 	.hw_feature_report = true,
 	.c2h_ra_report_size = 7,
 	.old_datarate_fb_limit = true,
+	.rx_enc_flags = true,
 	.ht_supported = true,
 	.vht_supported = false,
 	.lps_deep_mode_supported = 0,
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8723d.h b/drivers/net/wireless/realtek/rtw88/rtw8723d.h
index fba06c9f480e..fa2212e59f38 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8723d.h
+++ b/drivers/net/wireless/realtek/rtw88/rtw8723d.h
@@ -24,6 +24,10 @@ extern const struct rtw_chip_info rtw8723d_hw_spec;
 	le32_get_bits(*((__le32 *)(phy_stat) + 0x01), GENMASK(11, 8))
 #define GET_PHY_STAT_P1_HT_RXSC(phy_stat)                                      \
 	le32_get_bits(*((__le32 *)(phy_stat) + 0x01), GENMASK(15, 12))
+#define GET_PHY_STAT_P1_LDPC(phy_stat)                                         \
+	le32_get_bits(*((__le32 *)(phy_stat) + 0x01), BIT(29))
+#define GET_PHY_STAT_P1_STBC(phy_stat)                                         \
+	le32_get_bits(*((__le32 *)(phy_stat) + 0x01), BIT(30))
 #define GET_PHY_STAT_P1_RXEVM_A(phy_stat)                                      \
 	le32_get_bits(*((__le32 *)(phy_stat) + 0x04), GENMASK(7, 0))
 #define GET_PHY_STAT_P1_CFO_TAIL_A(phy_stat)                                   \
diff --git a/drivers/net/wireless/realtek/rtw88/rx.c b/drivers/net/wireless/realtek/rtw88/rx.c
index e9e8feea20e8..8de1cd1bc85e 100644
--- a/drivers/net/wireless/realtek/rtw88/rx.c
+++ b/drivers/net/wireless/realtek/rtw88/rx.c
@@ -320,6 +320,8 @@ int rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void *rx_desc8,
 	pkt_stat->bw = le32_get_bits(rx_desc->w4, RTW_RX_DESC_W4_BW);
 
 	switch (rtwdev->chip->id) {
+	case RTW_CHIP_TYPE_8703B:
+	case RTW_CHIP_TYPE_8723B:
 	case RTW_CHIP_TYPE_8812A:
 	case RTW_CHIP_TYPE_8821A:
 		/* short preamble with the CCK rates */
-- 
2.98.0

