Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551697;
	b=4+ntMC5EQu7UHitZdo9rY5e+ku+h63GGdWjxDgyfu/IwRD1eSu22GVKIzpyiGVTH3y1/
	 izU4Lx6VPlHA4Oq/Dd+ODs5C+EY7lrwyuVlhJZyFBB/OMmZnKT2ZijEIBCV3HopKRTmlg
	 pB9YXv6EQCkguBPMyZLzp8tDOMJS0IlWh6I+y9v9zktvHCoSXx4T5VahA/NTTYf/SNjx3
	 VVi4qW6jxt2WrlAeCydJ2K16PVNd2FhKbxNXVCtW5kM2h/jno1/e3HameZV7yd8aMtPmT
	 P6q9qh6KBQt/nwbwXy5Yz5Z4mlrihTPzLvNabRuSO0hHu5P9YIfo++QPPPXDtzP8QmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wMaKbeoiSfPyRm4tCanVKKLSeGAuz4xassP7NrmJm8Q=;
	b=z16Y8vfBszvCPJVUCJYn97P1pNp0b4LaXabe5zpbFXeJkN9lKhRwi/nMrjjYncR8kr4Y
	 DAFWMX2JqLsWq/vwT3xjkzC8W7XGgv3Waswnb9EJ7wMDiVAKjZ42n4GD2+rX2rcxa3kEM
	 miBG9PjD9b4TabyVCX/c2qPf5ajnAkRhGZaDJFWXHwa6f7sKAhxMNrCE+UEFRsFPSLfoo
	 Wr+hNAKTSA6dbmkqelfs5o7jtGfsonLVAIKMa1rIZl063xRIse9KeOOIodz8DB6A3/jYy
	 wQoV6uslRpZa6JqoFtQQ8Fy9rRh6ZFPcry3UbgClqdxzJgQxl6Ua5oOVPU0BsXR8p0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ddn1E78o;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D730606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 13:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D730606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ddn1E78o
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f723cd65f8so26781235ad.0
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 05:41:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798551696; x=1799156496; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wMaKbeoiSfPyRm4tCanVKKLSeGAuz4xassP7NrmJm8Q=;
        b=Ddn1E78o8Bnzs7nDqTwMeE5m1gtyiBsWHaFr7nId7I+bojMf/KvM9Wt7xmLTR4U/Fy
         zAnh02WxgE9AqntCo6RWDNlbcIi+IGAryxycJpFPXRxgv7z3D6WuQK/z7b3drRMLp6eS
         /yqnkVTNUQBNKPvB6a7ORzbE2CI8lM6r9Z1XRino4IeyXHOvTxrHoZ3lzma5WZNz8a1J
         UT4ajVVl7Z2jgPBT822rGgAUOh8iqxTb8D+yuZbzH6NxmVUrYJXysHTaEApeZwq4WQFx
         3403pcjq/TsKHNdApW379Ynupu6CgRB8WUvuhCoxq1dsmtvoujMyjcI4EsQZs6sNVebd
         agVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551696; x=1799156496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wMaKbeoiSfPyRm4tCanVKKLSeGAuz4xassP7NrmJm8Q=;
        b=0IOh35OoyoU1wVCT1F+N5EohtgxKUVJPiuHdvzXhh2Z+/3XIz13bGGpQTwnt4CkSHH
         lXrQInOVL+vE2JR8h/2ipPa/RLr9/s7ZvQ/rqEjUzXQLJkkJrSPsTBKYXZ78mWhRcmk6
         k5HoceSjykAzRjQfs/KSUgxn+MP3JD3qVNfBtC+BPP71608fChM0ao4BEIThX7wzx5Lm
         EmtzV4PkLjdfD/fqTp7yKjDumXLDEudfMAv54syJzeMXhoqY3mZdU6R240450aNoVIl1
         8P5xsZ8mGxmu/JIpdxF0B+FxOhLtnIVqsxtDyZDcauIjijTmW9gHNf6TfHx3gPbjDsUL
         9H0g==
X-Gm-Message-State: AB4q+uFCnU8MZRCKyKWGE0ncEBeduP3475rz0aMSF0L/rfUX+3M7kx1Q
	A7sotvsLUPCHVfcpi12fKy1lnbH10bVGppqG6OWbb1c00KJtXtJeD04vtmRM6VvX
X-Gm-Gg: AZFdTZeLs5IGm/baqPPhUwZn4RNs7JA0q0EEIxz2y/GHtx8s0rudGlkCPWDL3QUP+HE
	m2nr5SGrV07PqKN55pPEWO+cqt82Abe+cLKUSKTiHohr7j9UyCOp/wcqAEGQazdeCvN32nKrMmc
	0o1tykSnKWBcMniEaiAQ27C6Lr+tKbZ6Ie5ycAe6xjzzyYC05n84KJ1hcmvjS6S69I56A0u669L
	IOsEfUZsgwG+fU4eF6yzwHPOSdFNm0h7H2KLBYgQvI21e4EI1rGhqnccvhfs01/Xn6xgEzd5TED
	lYqddZEkoI9Y0ElGnM4nDk3m5zBv3cRpPO4Ce300ievahnLKYrsWs6VltdvWDMukQvi6VEyC7vj
	xuJ0olmPF/tvQqKO8AeSW9ShnkN87AFOdbfnc1/c9G8o5Y30Tsn97DeFujq82nRXinklyNIcTI6
	TzraO6iomAAmHG9jWB3eLQbVLkE9Nirh+VTlgC2WbtQ5JITkVvTeaxdd4o2nlLcdeZpl6HATorX
	HrX3el+BIinufic4At7y4OdFjuh4AC4zShDIuhJzXVbRc9w/Qa1qMTUZX3JO82h+F0j682v8t4+
	E7RaRrnABWx/zZW9Ue/wBru6VxFyXdj0Rm/7KRBZwfEp3NT2rU/5O/BpTfhzZtOf4SCHvTvbXRs
	CeshIhzlf0iMiEZOeriIXLQdpRE3vM+7B6ZrWA1DVG+Lg821Pk9wBjZU8WVBnNyUQ5A==
X-Received: by 2002:a17:902:e54c:b0:2f7:2f17:a46d with SMTP id d9443c01a7336-2f77225912amr155187735ad.25.1798551696380;
        Tue, 29 Dec 2026 05:41:36 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7779d1692sm150787195ad.24.2026.12.29.05.41.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:41:36 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Ping-Ke Shih <pkshih@realtek.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Kalle Valo <kvalo@kernel.org>
Subject: [PATCH rtw-next 2/5] wifi: rtl8xxxu: Report the TX rate on RTL8192CU and RTL8723AU
Date: Tue, 29 Dec 2026 21:41:07 +0800
Message-ID: <20261229134116.810383-3-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229134116.810383-1-hjf3108@gmail.com>
References: <20261229134116.810383-1-hjf3108@gmail.com>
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

The TX rate of RTL8192CU and RTL8723AU is set once at association, to
the highest rate of the rate mask, so iw always shows the same rate.

Read the actual rate in the watchdog.

Tested on RTL8192CU. RTL8723AU is compile tested only.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/wireless/realtek/rtl8xxxu/8192c.c |  1 +
 drivers/net/wireless/realtek/rtl8xxxu/8723a.c |  1 +
 drivers/net/wireless/realtek/rtl8xxxu/core.c  | 25 +++++++++++++++++++
 drivers/net/wireless/realtek/rtl8xxxu/regs.h  |  1 +
 .../net/wireless/realtek/rtl8xxxu/rtl8xxxu.h  |  1 +
 5 files changed, 29 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8192c.c b/drivers/net/wireless/realtek/rtl8xxxu/8192c.c
index e31bf16d0ee5..a031f354184c 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8192c.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8192c.c
@@ -723,6 +723,7 @@ struct rtl8xxxu_fileops rtl8192cu_fops = {
 	.tx_desc_size = sizeof(struct rtl8xxxu_txdesc32),
 	.rx_desc_size = sizeof(struct rtl8xxxu_rxdesc16),
 	.has_c2hevt_tx_report = 1,
+	.has_inidata_rate = 1,
 	.supports_ap = 1,
 	.hw_feature_report = 0,
 	.max_macid_num = 32,
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8723a.c b/drivers/net/wireless/realtek/rtl8xxxu/8723a.c
index 18e038b82f49..d8113f7cae1d 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8723a.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8723a.c
@@ -632,6 +632,7 @@ struct rtl8xxxu_fileops rtl8723au_fops = {
 	.rx_agg_buf_size = 16000,
 	.tx_desc_size = sizeof(struct rtl8xxxu_txdesc32),
 	.rx_desc_size = sizeof(struct rtl8xxxu_rxdesc16),
+	.has_inidata_rate = 1,
 	.hw_feature_report = 0,
 	.max_sec_cam_num = 32,
 	.adda_1t_init = 0x0b1b25a0,
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index f426b7e20a04..9691e2525a5a 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -7557,6 +7557,28 @@ static void rtl8xxxu_track_cfo(struct rtl8xxxu_priv *priv)
 	rtl8xxxu_set_atc_status(priv, abs(cfo_average) >= CFO_TH_ATC);
 }
 
+static void rtl8xxxu_gen1_read_tx_rate(struct rtl8xxxu_priv *priv,
+				       struct ieee80211_sta *sta)
+{
+	u8 macid = rtl8xxxu_get_macid(priv, sta);
+	u8 rate, bw;
+	int sgi = 0;
+
+	rate = rtl8xxxu_read8(priv, REG_INIDATA_RATE_SEL + macid);
+	rate = u8_get_bits(rate, INIDATA_RATE_SEL_RATE);
+
+	if (sta->deflink.ht_cap.cap &
+	    (IEEE80211_HT_CAP_SGI_40 | IEEE80211_HT_CAP_SGI_20))
+		sgi = 1;
+
+	if (conf_is_ht40(&priv->hw->conf))
+		bw = RATE_INFO_BW_40;
+	else
+		bw = RATE_INFO_BW_20;
+
+	rtl8xxxu_update_ra_report(&priv->ra_report, rate, sgi, bw);
+}
+
 static void rtl8xxxu_ra_iter(void *data, struct ieee80211_sta *sta)
 {
 	struct rtl8xxxu_sta_info *sta_info = (struct rtl8xxxu_sta_info *)sta->drv_priv;
@@ -7566,6 +7588,9 @@ static void rtl8xxxu_ra_iter(void *data, struct ieee80211_sta *sta)
 	priv->fops->report_rssi(priv, rtl8xxxu_get_macid(priv, sta),
 				rtl8xxxu_signal_to_snr(signal));
 	rtl8xxxu_refresh_rate_mask(priv, signal, sta, false);
+
+	if (priv->fops->has_inidata_rate)
+		rtl8xxxu_gen1_read_tx_rate(priv, sta);
 }
 
 struct rtl8xxxu_stas_entry {
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/regs.h b/drivers/net/wireless/realtek/rtl8xxxu/regs.h
index 508f1b042b1f..a5381c15d446 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/regs.h
+++ b/drivers/net/wireless/realtek/rtl8xxxu/regs.h
@@ -625,6 +625,7 @@
 #define REG_DATA_SUBCHANNEL		0x0483
 /* 8723au */
 #define REG_INIDATA_RATE_SEL		0x0484
+#define  INIDATA_RATE_SEL_RATE		GENMASK(5, 0)
 /* MACID_SLEEP_1/3 for 8723b, 8192e, 8812a, 8821a */
 #define REG_MACID_SLEEP_3_8732B		0x0484
 #define REG_MACID_SLEEP_1_8732B		0x0488
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
index 293cd5dfee84..e2093e02f751 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
+++ b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
@@ -2015,6 +2015,7 @@ struct rtl8xxxu_fileops {
 	u8 has_s0s1:1;
 	u8 has_tx_report:1;
 	u8 has_c2hevt_tx_report:1;
+	u8 has_inidata_rate:1;
 	u8 gen2_thermal_meter:1;
 	u8 needs_full_init:1;
 	u8 init_reg_rxfltmap:1;
-- 
2.98.0

