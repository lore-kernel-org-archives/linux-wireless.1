Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232344;
	b=bb7pl+eGNxBwgiXZ+DnUa/s0TsYbytUTC288B8Z5MI6FG/vLXCRIecPTpyrtKy0sZ9cz
	 vP1g/kYHISpuRj30EqcqH+vAmJAyf+WZgDizpy9mlppHNSZQLHKXZ2pJC+tOkazC4Hf3j
	 T/0DscmrxJ+2uTArlpVKbx212iGm9R5YkhHEr1Kk0uc5AnNP6c7YPwuFc662r18osrsAU
	 VXf0L0T+edDahMB7cN2GZnrPi4OLrKwM+FkQQ3QqA2lBL31xzmYAvgxPKIBT2Hd/1SF0B
	 LfKB+ERAJ8hojMyivgY9sWWHGtV6YPm+R7AND90CkGiJvfI+g3t1+kwde15lduxztrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T2Qc5mrMtSdQ0Amfgw9fbBKt/N9GDXfXuu9xWOma2Ts=;
	b=RmX13rmWhZZtaKbapR69jh5kItHs+qXxOlp/rjXplCDlpYbKSIyCf5NSJ9/rdj8Zdx/w
	 d9auFn+PIcZNM7twgTBVm39AiiX63qPFyHGavvVfRLofBGWldIFve1O1NYkFxZZcCxRab
	 Xgp+yjx1o+jU14YAO5RJEkziHZDflkIyOSN5SmOmDP3vIcSGe1W/Yib9nYqE11igAAk1D
	 lt1LIcQfvc3rJZwyJG09ebtui9uSAcg9YE5cFVWNoAS+LVnNNY++J4DdEZplvuY1zE+Fx
	 vWFTOaQ+1hCO8KoImTK+h1V+JffLBEpZIG9GAwF1dq6D+ZSPUyMI+zlasuf//4lJLVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ac/7TwQJ";
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2376606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 17:25:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2376606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ac/7TwQJ
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f045b921caso77003805ad.3
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 09:25:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796232343; x=1796837143; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T2Qc5mrMtSdQ0Amfgw9fbBKt/N9GDXfXuu9xWOma2Ts=;
        b=ac/7TwQJFRBlZ2zZO7g/tELE1hZD4vimPFGbED7s/+QVUDQ4NgNVsEIHMRtI6WkOn2
         EF5wXZtRoeb2+39BS2jwGwDxw2dAuCAEyIrLqmBUVeJ2eWl3cxjaXS0wmieEh5GG1Y90
         D3qGTdLuEMIynQO/G9xQKRmpMtL4VB9O9iaP6I/rLFl90wNtr+Cb3qJHu4QeCBx12WQF
         W+c8au3t1DHEsNcoESPKpvue1ACoKLfGXiaHOixqAF8xhHaIQzrz4XI06RQJhfZZIS3p
         bLUfnI77DHq02TMXO7douKIfkt6EIDoK5Tkk/bGBsM2HQTkrZMvRiE4z9SPYkJAQhmZr
         LOlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232343; x=1796837143;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T2Qc5mrMtSdQ0Amfgw9fbBKt/N9GDXfXuu9xWOma2Ts=;
        b=F8ThBx+1CkvViJDfDYAMniSVS78ysyGlpJ43PFmQ7GETy70IEQb9Rlx8Jm/S3wIY4Q
         DY3ty6bIOfrApgjiZ7zJcW075KkFxKxu6QsmTP2wJ+oZsGpSXnfGX196+9G2GSFXbKM6
         7heWIrMcJJ+MWQO8bsrdBsQ/xdn/nxmRkW8eB+mFIxx06QbUQFYTDKAnM3DnJIzi+Ci8
         iZcMYwpLmMPT9Nf7f2mGXCXKnbuxyIMKQQ7whny/C6faNpU45BbfjMteZZPROTTmE+dr
         3pRrLkYMmyz14tlrKfCxildaK5VLyB/oqMsNMyoUaVERgJYT2fhlP/8KHdZzXk3IMQs1
         Wu2g==
X-Gm-Message-State: APuU4Z/eAoNo7odV0vEXlN5KOQYzYSYK6dIGJiabkGMusQur0ozXyLcI
	091vvKSmX8iUO7SVii+ZoWFSs4wA/DvCGgwoDJUvRpFLGulqqUxWu1P5
X-Gm-Gg: AZFdTZcHTxWY78JP5nfX/guLv6Y01t5iJXwAoEEayjqul2agQjuLM9VfwJne424lZdj
	ctX+K/jb6gtQVWTA7T47c8ATZ0rkoXnUwviUyYn1+5CtIvEnY7AZTduJM9UCBGz03XYxmWRr7S6
	c+Tee5/nLWmZAjkzWnUwl+ObZbCM0IEJK+D19+RMt4Fc3H9FedL8LPh5+agzi47rPFwXcz7wwZq
	cEH8PDFKa3iF2c1XOq+Lruo37rK4KOKIqsovzVOS/FNAjSWuIktyzuG+WPO/TSqYeiquKmLNXd+
	ezbSl3kWIPzdHJYOWlsvx63nDFEKrR5Z4H6pjzOKnBy1z0VTGHS4wKwBc3a7oq9nqedbe3s7Lan
	bU3h3r4qeaBCAkan0N9XTs9O9oj5144h7vh9V7wWxbP7uQ2Vi+hCp5vu4fbjdOBPhW+2XfuPeJV
	y0FcXMKKjKaWAl2wtLhJrNzwKQleTbBmHBYZfIVPAXdWKmibZC4sLTheq4JVBOs+YkNVwq8ZHIF
	DRocF8Tr/bR/vpEJVJ+HDR7sfo71Sj+cU36lo6f2StuxfTTl7ORcmhgMuq3xeEAZrabWg8TGrQo
	lNDFnjHLqRtljoI6k3e4im4QvZgWW1oN2kxMaTQxXgpGLIwUMSuvL/5KDWKzNmKZQv4ZViveZ66
	JjefxJkdqsk0UD9u1KAFSSg==
X-Received: by 2002:a17:903:b4b:b0:2e5:4604:c375 with SMTP id d9443c01a7336-2f03f1b6f40mr418274515ad.48.1796232343104;
        Wed, 02 Dec 2026 09:25:43 -0800 (PST)
Received: from acemagic-m1 ([2401:7400:c804:b668:2cb0:9e6f:8e7d:c2f1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b58fce71sm153199695ad.45.2026.12.02.09.25.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:25:42 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Luka Gejak <luka.gejak@linux.dev>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH rtw-next v7 7/7] wifi: rtw88: 8812a, 8821a: respect peer A-MPDU size limits
Date: Thu,  3 Dec 2026 01:24:59 +0800
Message-ID: <20261202172503.1699801-8-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202172503.1699801-1-hjf3108@gmail.com>
References: <20261202172503.1699801-1-hjf3108@gmail.com>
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
Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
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

