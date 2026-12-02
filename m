Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205553;
	b=H7lIBhAd9qOKpbP77oXNqAqjPTZHELWjutZxF31Uo88Fa79AHJAUDPYmmDHu5Kt7g8gH
	 r6uaIUekzkvOgSZYtiygjDbHHuCymNLTJd0ML6d65ewOS800QWSCzC8LXyPmqu8SHrmzF
	 J5lFJxHZ+KB9hxz6i2qv0nHBemYb9/3wcAlqTi+Iwu5WQ5LFKx37nHwjVGpsp+T1daMgr
	 ZlFDozAith2O2pkzCQ7vcGtV3v0ZdktBv4oqj5tmO5ITfpsLGhLzvj/zLcNjb93Ii+pmC
	 wyqZzdAvuArgzhl70kv2kTbC6U+q7Mazn23G9Qb//VCo4IdmzAaSkKkVv8zQ63OkIEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iK8PrKq8RTnpdbMZMiYNaX0Dng74iDnMAYLzQduhNz4=;
	b=l5ad5PjCsvmb1M6Yzo+F4i8c6I4Hpxsuw+xw5j8s5Bjz1bEh0tcban0HB7njsHQ0jDAO
	 mNfsBir3Rwv2Y83NZ6MoLmxsNcns8oP7l71c0VqM4NsaWgzNMstv22WGIlrcPIsixkePi
	 dXznOBcE1RJyhPN0FkIots5hXl89BG6v/3O5Z+qSdvKT+vNvOCvrSkr8Pu29dIdVXPUd3
	 N70ZEsTsdc947SvYL2QgNGab7S3P8z//MkXDKZtscQX58llzCzDngc28zRSfh9K61dpYS
	 xsJyZ99+dO3YXYkvvxcFxZEJnXgFSwAE5Jc/uhG7Lb9cl9WmsTGfmDaH2B8VusfvhKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kVh5gjww;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 117C4606A322
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 09:59:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 117C4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kVh5gjww
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38699cf08dfso17941934eec.1
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 01:59:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796205552; x=1796810352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iK8PrKq8RTnpdbMZMiYNaX0Dng74iDnMAYLzQduhNz4=;
        b=kVh5gjwwbAOkERYIv1fXDOL7chvA7QoF48W5PKAtqBADcEAgqOdw6Svfz7H02fIS1A
         AJorUcqLA355JP975Jzt1+q6mTJ8XHa+lra2reZH1VqoerU/9xgcFz+456Jeq8Kvj2AE
         satRZYpmFjx7efxZaJloWsbRx1FtHYkrwzjQgC1GbY/dDHTcieVctJMkhpJVIT76PPub
         HxpgFgxaiGTWPS5NrDCwQ2880mUCYtH8xfVFJptLT5nzPToWh5tP6MNTVDFSrjxcEY1B
         DyflYPv/D9iZ3G82eFm451DLk45fxKltt6D6XZA2povtLhyBJpriJ5W8EdeYzslqih57
         Ya7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205552; x=1796810352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iK8PrKq8RTnpdbMZMiYNaX0Dng74iDnMAYLzQduhNz4=;
        b=waJvJEjsyPxVIPpmTY+T636rvqxRM9PxHJpIy8BqFPOEsJh2K1EfLUhqVdfjK1200r
         zRgAZZ5feUFN4Yt0SemZI/4l3An9GARd0S9UvCTCT8X4HSMbjkPGKVs/XLP2IQRtawHz
         BktxbKXUqqBgLwyMm5NNw8sGVcyH9x3qtpkHb1Sh/3zRfKrEhh5oK3WDg2/iBJI7h97c
         i9ysxk6R7JEN/hSgQR6d7qDX5yVUAXIllqX4cTuEmhvILB6MJQsb4YafAf4aV4hwhSuy
         Gmx204b7fVa1qM3pywHhoYeHcRjIysVvrbCluGwIBzs4+D0d4PH2NoMCmZIaUOwCX2+S
         Z5LA==
X-Gm-Message-State: APuU4Z+8qd1hK9lo/ic3tXT/QxJ1fMETxln0RE9S0AK6NZXgIIyIwz1f
	7WNdZRtKGlMUFMjz7/cktmagbVOh82smcvt2qctDg9LUbVGMNI6ja0XZ
X-Gm-Gg: AZFdTZcdpKoaaXa7VOAuoxyiYxE3uPkX2sW33ZfiCkqhvNd/fNOp/CYNHluMmUWT1WH
	g+5Txi4ntWc5zflupcWk6j7msiasousbI4C+D8baO3vmMB73ux74fosnkGWO5ml6r/hk6hAL6JI
	Ut3hlaQOoZ/jmDo5eygfJ4nFhADiEsYcjyG1uU2sFrqJZs2x9va6XYCBuBWUszfo9ognti7ywIJ
	6d5SuVfOfyqWP2IPPOrKLyQ+ySzGxMHp+Mmxws8Trk7P5jRHeVcDLS3lILSgXVZJBOaZzsGR2Se
	UGdZtyxlXOvNrYpOg5EZHsNuhljSEZEhD6pRQmpZbioxBa9hrk/9D0sW0FB6TodvZK/wXGPJsVe
	WuCNjLzmvTlwezvFigG1fxK2Hwy4unY/QBzLWfjQyBt4PnvSj6iAHPngmhgUddktKLiZwDxCSVL
	/ePOtkN6gVCqKt9J2O+TlsH+l7JXwaj8i0RNppai8597F1e/GNsPkVA0OuNAN98SkNbNZ42+hUK
	QzLXgDf+bJ/Lq/J0V54e0oKJ+ngvE1ZTdYp472qrcdj3jBdRiJo3MHy2reCw9h5ZGDy1AH8jZGk
	BRZM09cZ4gB2CZiehV6HU8fxk94QwF3X8kCFKzsLON0+rxp0xo+goim8uP9trh1pi7GX85VK0Lg
	tIxxF92tagCyaN3fLUNMWCT77Ph0=
X-Received: by 2002:a05:7300:d40e:b0:386:bc40:1508 with SMTP id 5a478bee46e88-386cfc4cb54mr22640206eec.14.1796205552048;
        Wed, 02 Dec 2026 01:59:12 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:5050:6cee:f7d0:2faf])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm106006673eec.20.2026.12.02.01.59.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:59:11 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Luka Gejak <luka.gejak@linux.dev>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH rtw-next v6 7/7] wifi: rtw88: 8812a, 8821a: respect peer A-MPDU size limits
Date: Wed,  2 Dec 2026 17:58:30 +0800
Message-ID: <20261202095833.1645785-8-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202095833.1645785-1-hjf3108@gmail.com>
References: <20261202095833.1645785-1-hjf3108@gmail.com>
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

Previously, these chips had no set_ampdu_factor callback, so
rtw_set_ampdu_factor() returned before programming the peer's
limit.

Describe what bit 31 means for the AMPDU length register, with
the information given by Ping-Ke.

Honor the peer-advertised receive limit for transmitted A-MPDUs.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/reg.h      |  1 +
 drivers/net/wireless/realtek/rtw88/rtw8812a.c | 10 +++++++++-
 drivers/net/wireless/realtek/rtw88/rtw8821a.c | 10 +++++++++-
 3 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/reg.h b/drivers/net/wireless/realtek/rtw88/reg.h
index afb6d762a2..34c1bff932 100644
--- a/drivers/net/wireless/realtek/rtw88/reg.h
+++ b/drivers/net/wireless/realtek/rtw88/reg.h
@@ -425,6 +425,7 @@
 #define REG_BCNQ1_BDNY_V1	0x0456
 #define REG_AMPDU_MAX_TIME	0x0456
 #define REG_AMPDU_MAX_LENGTH	0x0458
+#define BIT_EN_SINGLE_AMPDU_QOS_8812 BIT(31)
 #define REG_WMAC_LBK_BF_HD	0x045D
 #define REG_TX_HANG_CTRL	0x045E
 #define BIT_EN_GNT_BT_AWAKE	BIT(3)
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8812a.c b/drivers/net/wireless/realtek/rtw88/rtw8812a.c
index c8008cf43d..b7a07ff84a 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8812a.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8812a.c
@@ -78,6 +78,14 @@ static void rtw8812a_cfg_ldo25(struct rtw_dev *rtwdev, bool enable)
 {
 }
 
+static void rtw8812a_set_ampdu_factor(struct rtw_dev *rtwdev, u8 factor)
+{
+	factor = min_t(u8, factor, IEEE80211_VHT_MAX_AMPDU_128K);
+
+	rtw_write32(rtwdev, REG_AMPDU_MAX_LENGTH,
+		    ((8192 << factor) - 1) | BIT_EN_SINGLE_AMPDU_QOS_8812);
+}
+
 static void rtw8812a_do_lck(struct rtw_dev *rtwdev)
 {
 	u32 cont_tx, lc_cal, i;
@@ -926,7 +934,7 @@ static const struct rtw_chip_ops rtw8812a_ops = {
 	.set_tx_power_index	= rtw88xxa_set_tx_power_index,
 	.cfg_ldo25		= rtw8812a_cfg_ldo25,
 	.efuse_grant		= rtw88xxa_efuse_grant,
-	.set_ampdu_factor	= NULL,
+	.set_ampdu_factor	= rtw8812a_set_ampdu_factor,
 	.false_alarm_statistics	= rtw88xxa_false_alarm_statistics,
 	.phy_calibration	= rtw8812a_phy_calibration,
 	.cck_pd_set		= rtw_phy_cck_pd_set,
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8821a.c b/drivers/net/wireless/realtek/rtw88/rtw8821a.c
index 17d3677ca4..33500bc7ed 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8821a.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8821a.c
@@ -49,6 +49,14 @@ static void rtw8821a_cfg_ldo25(struct rtw_dev *rtwdev, bool enable)
 {
 }
 
+static void rtw8821a_set_ampdu_factor(struct rtw_dev *rtwdev, u8 factor)
+{
+	factor = min_t(u8, factor, IEEE80211_VHT_MAX_AMPDU_64K);
+
+	rtw_write32(rtwdev, REG_AMPDU_MAX_LENGTH,
+		    ((8192 << factor) - 1) | BIT_EN_SINGLE_AMPDU_QOS_8812);
+}
+
 #define CAL_NUM_8821A 3
 #define MACBB_REG_NUM_8821A 8
 #define AFE_REG_NUM_8821A 4
@@ -872,7 +880,7 @@ static const struct rtw_chip_ops rtw8821a_ops = {
 	.set_tx_power_index	= rtw88xxa_set_tx_power_index,
 	.cfg_ldo25		= rtw8821a_cfg_ldo25,
 	.efuse_grant		= rtw88xxa_efuse_grant,
-	.set_ampdu_factor	= NULL,
+	.set_ampdu_factor	= rtw8821a_set_ampdu_factor,
 	.false_alarm_statistics	= rtw88xxa_false_alarm_statistics,
 	.phy_calibration	= rtw8821a_phy_calibration,
 	.cck_pd_set		= rtw_phy_cck_pd_set,
-- 
2.53.0

