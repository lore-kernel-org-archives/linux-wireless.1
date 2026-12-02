Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205543;
	b=cuntjSj2GAnkW3hisCukIpmjnpZHFc4DN00io5SRDMMv+QKzlDUGux1qnSGlwx0YKPK+
	 VVtnQ9D1jYwBJLdOy0vYLm5y/O9SwNR+nMaQKsmv4aQa51DjglDtLe7fNUC//6GMhmgix
	 9rDQX1W3Q9dZ6v5MwgGrm//gAO8gM9yHvdvvB8NTgQ4O44/RLc1DQrR/fr6BBRF08B38O
	 Xe1bvpPSM7hVNANBYU0J/T5ha/QP+rCCxYggTmHbzJM6D8VI0PxAf9GDfqfIhT6ughIkq
	 j/jyrZzGCQT3Gwz5G38uo4cPWPa4pqtQb0id04pxZmaMZacFrxURRoETWFiyFBOztdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XqL9kkDcv1C9c85ebx2EbghHpGxpvZDaG8l2Gr8P/0s=;
	b=NnLvDxujfxzkBt4+Y52AxhXwah3d9jOKOIfBQh+LMR1bhbsBeJaACE4JTDpwDjxHP8IN
	 JU+0wv6nhAU569+9UV3+UtmAuwdZEUqotZblV6AJ6DLmpFG3LMnKmynllnYIATtpewHPl
	 26kC66FQ+2M1uPkm2SdoA4pasxKzDPvEnBQt9FtwOgOzRA6hEWYnS5wnsl47O5vs1mUjG
	 YAE+EeBGk21oJgWpjvtidO8q4r1C1dvBLNWzKbbtliWbRs16MAKqnSv4dcY4oquH52+h0
	 v6mM5VHI1Pcrs41mNQ+OAd+nhe0G3daos5H89xcX6u3JlPNsyQ7UBxOFc5VDe1OY/Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0D2fj+6N;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6332B606A339
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 09:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6332B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0D2fj+6N
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386c336eab8so10417985eec.0
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 01:59:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796205543; x=1796810343; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XqL9kkDcv1C9c85ebx2EbghHpGxpvZDaG8l2Gr8P/0s=;
        b=0D2fj+6NYsE0XBhEQFB1kUOEzyA3Z/5NtammlvvmivRcnT45HXJeLxbvbayoerzTKn
         xML13Dw/y+pfWUk8SseVho+HNStpuVAluGJvmpOqhPKhCy+/l2mDKgyXX4BSefWBeqbQ
         c+BalRO/I+8YzHOcn60Eefq1r/XG1K0Ogya42xPXTKLWZr8FO/tlbxU9g+/K6x+/T+Vy
         mljtNrrR6kc1u6w3uMqirFdZQT4fenw6HRTtEFJKiHyR1ntNIcxJnfT3sjs5gMsm/c0b
         BfDPaF31Smxvn20zq0QEwYe6JAP8jTZgA/S7G6YWyfBH38w6IF9oWiQuqpIaZciFK4jb
         zxAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205543; x=1796810343;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XqL9kkDcv1C9c85ebx2EbghHpGxpvZDaG8l2Gr8P/0s=;
        b=oNg7YHzUKlBGCj8Pe6zCGXoj+yYXxJyOR45AdAL8HLjV8CdGDOwH3ffz665cpDP8E3
         pYC7dozP7ATAk1dFt4PzwZH1e41QMo2mljLN1DqVrvRRSQ2gDG6PLkZf9FNZr7GKudjj
         gseF4ffYq5OL26dl/5z2V5D14RA8YsHTt2KAG3DL8U7qv6WkT61IPjfQwEcCpntHz24a
         IYkh08sL6RUJJbHqcC3t/SWyc3vVfyHzIdKktHFU8iYYoKqhSOiA9DSiByQMUJj8MxE6
         RaiIWUTjzKjDlILW+NUTrbzAzdvDjQgdiIuqYf/vXkrFqzB5SlRwXY0dMp1aLsppZTGL
         XIqg==
X-Gm-Message-State: APuU4Z9UUXAa9MLyxh/4yYXQIB5fym48FF2u/6D+4JhvF/jZ58AsT+Lb
	KPN+0ZSbnnQGBI3uccZ3m/EGrR6a4JpyxwPBOxogP8uXgj7EFZkPdv53h7WSV4fd+7Q=
X-Gm-Gg: AZFdTZf6XAUguO+jrWjiD0XSgt/5u++lG1i7ZOguUfyrroe82B7psAnEQ0g4wW8ftLZ
	5CkaNZOyv1bTziilVmxrt1qmD3RhwjGBhjxoC2f7L/jQVVGEHk+THa3qXeanIZd0WNi6GwyEvrq
	zHNAQc39N/Vpngkvh94wFsYs+5Fj50aD1IU9hurgD138CjeCIR22TeL3WID4N/YdTrakwgoJ9bm
	qPEgsEKiG3wOtBOh20ion3fOe4Hh6JHe3yDP3/0YuWSnF/PGsdIHlf2+y/GEETySWSRIVklLiY/
	lOEUkMPouhO7yDBnPlVDbBb7c3oSZmsfqjaoPAiCP4R+zQ2svSVvnVmZxzmXey+Qc//A4OM2Yoz
	kZFZGB1p9rgUxbI5WrtdGF+n4UKoqP49rOGbUUoVE7JLop3QXcPr+qTTKFSOEzEkQnzisva75FR
	J9SfFw11k9C3OMp750KE5MLfl7H6HwZyW7dAh42Ej46PuTB8rAnwz4n6mSt6GHi040FJLJVc26e
	4S+YFf2KRDl9aKH2VFqppnLnnBtWBwNjEoVHzEmjA+ul4eQt6UigKKAqwPQN7MKKPL0fIn2FefN
	4RJSL88SFUOvrMvjvweti9Jyw2vC7tNitY0unmAb5yPJvxBljR/hAxTh2EaMYGVZzXgf5V1IxSI
	a/diFcfVTWp7Fii+9/TSo3L5D2C0=
X-Received: by 2002:a05:7301:6490:b0:386:9618:309c with SMTP id 5a478bee46e88-386961832eamr39452782eec.22.1796205542476;
        Wed, 02 Dec 2026 01:59:02 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:5050:6cee:f7d0:2faf])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm106006673eec.20.2026.12.02.01.59.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:59:01 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Luka Gejak <luka.gejak@linux.dev>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH rtw-next v6 4/7] wifi: rtw88: 88xxa: receive VHT SU beamformed transmissions
Date: Wed,  2 Dec 2026 17:58:27 +0800
Message-ID: <20261202095833.1645785-5-hjf3108@gmail.com>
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

RTL8812A, RTL8821A and RTL8814A can be a VHT SU beamformee, but they
have no config_bfee callback and bfer_su_max_num is 0, so
rtw_bf_assoc() never sets them up.

This adds the SU beamformee setup for these chips, for up to two
beamformers. This is done by enabling sounding to the AP and
setting the correct CSI report parameters.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
---
 drivers/net/wireless/realtek/rtw88/bf.h       |  7 ++
 drivers/net/wireless/realtek/rtw88/reg.h      |  1 +
 drivers/net/wireless/realtek/rtw88/rtw8812a.c |  3 +-
 drivers/net/wireless/realtek/rtw88/rtw8814a.c | 42 ++++++++++-
 drivers/net/wireless/realtek/rtw88/rtw8821a.c |  3 +-
 drivers/net/wireless/realtek/rtw88/rtw88xxa.c | 73 +++++++++++++++++++
 drivers/net/wireless/realtek/rtw88/rtw88xxa.h |  2 +
 7 files changed, 126 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/bf.h b/drivers/net/wireless/realtek/rtw88/bf.h
index a5d3010e6b..3a53e69d01 100644
--- a/drivers/net/wireless/realtek/rtw88/bf.h
+++ b/drivers/net/wireless/realtek/rtw88/bf.h
@@ -12,9 +12,16 @@
 #define REG_ASSOCIATED_BFMER0_INFO	0x06E4
 #define REG_ASSOCIATED_BFMER1_INFO	0x06EC
 #define REG_TX_CSI_RPT_PARAM_BW20	0x06F4
+#define REG_TX_CSI_RPT_PARAM_BW40	0x06F8
+#define REG_TX_CSI_RPT_PARAM_BW80	0x06FC
 #define REG_SND_PTCL_CTRL		0x0718
+#define BIT_USE_NSTS			BIT(7)
 #define BIT_DIS_CHK_VHTSIGB_CRC		BIT(6)
 #define BIT_DIS_CHK_VHTSIGA_CRC		BIT(5)
+#define BIT_BFPARAM_SEL			BIT(4)
+#define BIT_CSISEQ_SEL			BIT(3)
+#define BIT_HT_NDPA_EN			BIT(1)
+#define BIT_VHT_NDPA_EN			BIT(0)
 #define BIT_MASK_BEAMFORM		(GENMASK(4, 0) | BIT(7))
 #define REG_MU_TX_CTL			0x14C0
 #define REG_MU_STA_GID_VLD		0x14C4
diff --git a/drivers/net/wireless/realtek/rtw88/reg.h b/drivers/net/wireless/realtek/rtw88/reg.h
index 877b82640e..afb6d762a2 100644
--- a/drivers/net/wireless/realtek/rtw88/reg.h
+++ b/drivers/net/wireless/realtek/rtw88/reg.h
@@ -672,6 +672,7 @@
 #define REG_IQK_COM96		0x0984
 
 #define REG_FAS			0x09a4
+#define REG_CSI_CONTENT_VALUE	0x09b4
 #define REG_RXSB		0x0a00
 #define BIT_RXSB_ANA_DIV	BIT(15)
 #define REG_CCK_RX		0x0a04
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8812a.c b/drivers/net/wireless/realtek/rtw88/rtw8812a.c
index 55f1d3d324..5d58dff4fc 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8812a.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8812a.c
@@ -931,7 +931,7 @@ static const struct rtw_chip_ops rtw8812a_ops = {
 	.phy_calibration	= rtw8812a_phy_calibration,
 	.cck_pd_set		= rtw_phy_cck_pd_set,
 	.pwr_track		= rtw8812a_pwr_track,
-	.config_bfee		= NULL,
+	.config_bfee		= rtw88xxa_bf_config_bfee,
 	.set_gid_table		= NULL,
 	.cfg_csi_rate		= NULL,
 	.led_set		= rtw8812a_led_set,
@@ -1084,6 +1084,7 @@ const struct rtw_chip_info rtw8812a_hw_spec = {
 	.old_datarate_fb_limit = true,
 	.usb_tx_agg_desc_num = 1,
 	.iqk_threshold = 8,
+	.bfer_su_max_num = 2,
 	.ampdu_density = IEEE80211_HT_MPDU_DENSITY_16,
 	.max_scan_ie_len = IEEE80211_MAX_DATA_LEN,
 
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8814a.c b/drivers/net/wireless/realtek/rtw88/rtw8814a.c
index e35c57c9d1..13c22d2e50 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8814a.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8814a.c
@@ -4,6 +4,7 @@
 
 #include <linux/usb.h>
 #include "main.h"
+#include "bf.h"
 #include "coex.h"
 #include "tx.h"
 #include "phy.h"
@@ -115,10 +116,13 @@ static void rtw8814a_init_hwcap(struct rtw_dev *rtwdev)
 			   BIT(RTW_CHANNEL_WIDTH_80);
 	efuse->hw_cap.ptcl = EFUSE_HW_CAP_PTCL_VHT;
 
-	if (hal->rf_type == RF_3T3R)
+	if (hal->rf_type == RF_3T3R) {
 		efuse->hw_cap.nss = 3;
-	else
+		hal->bfee_sts_cap = 2;
+	} else {
 		efuse->hw_cap.nss = 2;
+		hal->bfee_sts_cap = 1;
+	}
 
 	rtw_dbg(rtwdev, RTW_DBG_EFUSE,
 		"hw cap: hci=0x%02x, bw=0x%02x, ptcl=0x%02x, ant_num=%d, nss=%d\n",
@@ -2039,6 +2043,37 @@ static void rtw8814a_led_set(struct led_classdev *led,
 	rtw_write32(rtwdev, REG_GPIO_PIN_CTRL_2, led_gpio_cfg);
 }
 
+#define RTW_NDP_RX_STANDBY_TIME_8814A	0x40
+#define RTW_SND_CTRL_SOUNDING_8814A	(BIT_USE_NSTS | \
+					 BIT_DIS_CHK_VHTSIGB_CRC | \
+					 BIT_BFPARAM_SEL | BIT_CSISEQ_SEL | \
+					 BIT_HT_NDPA_EN | BIT_VHT_NDPA_EN)
+#define RTW_CSI_RPT_OFFSET_VHT_8814A	2
+#define RTW_CSI_RPT_OFFSET_HT_8814A	2
+
+static void rtw8814a_bf_enable_bfee_su(struct rtw_dev *rtwdev,
+				       struct rtw_vif *vif,
+				       struct rtw_bfee *bfee)
+{
+	rtw_bf_enable_bfee_su(rtwdev, vif, bfee);
+
+	rtw_write8(rtwdev, REG_SND_PTCL_CTRL + 1, RTW_CSI_RPT_OFFSET_VHT_8814A);
+	rtw_write8(rtwdev, REG_SND_PTCL_CTRL + 2, RTW_CSI_RPT_OFFSET_HT_8814A);
+	rtw_write8(rtwdev, REG_SND_PTCL_CTRL, RTW_SND_CTRL_SOUNDING_8814A);
+	rtw_write8(rtwdev, REG_SND_PTCL_CTRL + 3,
+		   RTW_NDP_RX_STANDBY_TIME_8814A);
+}
+
+static void rtw8814a_bf_config_bfee(struct rtw_dev *rtwdev,
+				    struct rtw_vif *vif,
+				    struct rtw_bfee *bfee, bool enable)
+{
+	if (enable)
+		rtw8814a_bf_enable_bfee_su(rtwdev, vif, bfee);
+	else
+		rtw_bf_remove_bfee_su(rtwdev, bfee);
+}
+
 static void rtw8814a_fill_txdesc_checksum(struct rtw_dev *rtwdev,
 					  struct rtw_tx_pkt_info *pkt_info,
 					  u8 *txdesc)
@@ -2068,7 +2103,7 @@ static const struct rtw_chip_ops rtw8814a_ops = {
 	.phy_calibration	= rtw8814a_phy_calibration,
 	.cck_pd_set		= rtw8814a_phy_cck_pd_set,
 	.pwr_track		= rtw8814a_pwr_track,
-	.config_bfee		= NULL,
+	.config_bfee		= rtw8814a_bf_config_bfee,
 	.set_gid_table		= NULL,
 	.cfg_csi_rate		= NULL,
 	.led_set		= rtw8814a_led_set,
@@ -2231,6 +2266,7 @@ const struct rtw_chip_info rtw8814a_hw_spec = {
 	.rfe_defs = rtw8814a_rfe_defs,
 	.rfe_defs_size = ARRAY_SIZE(rtw8814a_rfe_defs),
 	.iqk_threshold = 8,
+	.bfer_su_max_num = 2,
 	.max_scan_ie_len = IEEE80211_MAX_DATA_LEN,
 
 	.coex_para_ver = 0,
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8821a.c b/drivers/net/wireless/realtek/rtw88/rtw8821a.c
index 6096d3b8e4..6d106ae70d 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8821a.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8821a.c
@@ -877,7 +877,7 @@ static const struct rtw_chip_ops rtw8821a_ops = {
 	.phy_calibration	= rtw8821a_phy_calibration,
 	.cck_pd_set		= rtw_phy_cck_pd_set,
 	.pwr_track		= rtw8821a_pwr_track,
-	.config_bfee		= NULL,
+	.config_bfee		= rtw88xxa_bf_config_bfee,
 	.set_gid_table		= NULL,
 	.cfg_csi_rate		= NULL,
 	.led_set		= rtw8821a_led_set,
@@ -1188,6 +1188,7 @@ const struct rtw_chip_info rtw8821a_hw_spec = {
 	.old_datarate_fb_limit = true,
 	.usb_tx_agg_desc_num = 6,
 	.iqk_threshold = 8,
+	.bfer_su_max_num = 2,
 	.ampdu_density = IEEE80211_HT_MPDU_DENSITY_16,
 	.max_scan_ie_len = IEEE80211_MAX_DATA_LEN,
 
diff --git a/drivers/net/wireless/realtek/rtw88/rtw88xxa.c b/drivers/net/wireless/realtek/rtw88/rtw88xxa.c
index 5ffa29d181..698d2cc249 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw88xxa.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw88xxa.c
@@ -138,6 +138,7 @@ static void rtw88xxa_read_usb_type(struct rtw_dev *rtwdev)
 		efuse->hw_cap.nss = 1;
 	else
 		efuse->hw_cap.nss = 2;
+	hal->bfee_sts_cap = 1;
 
 	if (rtwdev->chip->id == RTW_CHIP_TYPE_8821A)
 		goto print_hw_cap;
@@ -197,6 +198,78 @@ static void rtw88xxa_read_usb_type(struct rtw_dev *rtwdev)
 		efuse->hw_cap.ant_num, efuse->hw_cap.nss);
 }
 
+#define RTW_NDP_RX_STANDBY_TIME_88XXA	0x50
+#define RTW_SND_CTRL_REMOVE_88XXA	(BIT_USE_NSTS | \
+					 BIT_DIS_CHK_VHTSIGB_CRC | \
+					 BIT_CSISEQ_SEL)
+#define RTW_SND_CTRL_SOUNDING_88XXA	(RTW_SND_CTRL_REMOVE_88XXA | \
+					 BIT_HT_NDPA_EN | BIT_VHT_NDPA_EN)
+/* REG_CSI_CONTENT_VALUE from the 8812a (2T2R) and 8821a (1T1R) bb tables */
+#define RTW_CSI_CONTENT_2T2R_88XXA	0x00000000
+#define RTW_CSI_CONTENT_1T1R_88XXA	0x01081008
+
+void rtw88xxa_bf_config_bfee(struct rtw_dev *rtwdev, struct rtw_vif *vif,
+			     struct rtw_bfee *bfee, bool enable)
+{
+	static const u32 csi_rpt_regs[] = {
+		REG_TX_CSI_RPT_PARAM_BW20,
+		REG_TX_CSI_RPT_PARAM_BW40,
+		REG_TX_CSI_RPT_PARAM_BW80,
+	};
+	u8 nr_index = 1, grouping = 0, codebookinfo = 1, coefficientsize = 0;
+	struct rtw_bf_info *bf_info = &rtwdev->bf_info;
+	u8 nc_index = rtwdev->efuse.hw_cap.nss - 1;
+	u8 slot = bfee->su_reg_index;
+	u32 addr_bfer_info;
+	u32 csi_param;
+	int i;
+
+	if (bfee->role != RTW_BFEE_SU || slot >= 2)
+		return;
+
+	addr_bfer_info = slot ? REG_ASSOCIATED_BFMER1_INFO :
+				REG_ASSOCIATED_BFMER0_INFO;
+
+	rtw_dbg(rtwdev, RTW_DBG_BF, "SU beamformee %s slot %u\n",
+		enable ? "enable" : "disable", slot);
+
+	if (!enable) {
+		rtw_write32(rtwdev, addr_bfer_info, 0);
+		rtw_write16(rtwdev, addr_bfer_info + 4, 0);
+
+		clear_bit(slot, bf_info->bfer_su_reg_maping);
+		bfee->su_reg_index = 0xff;
+
+		if (!bf_info->bfer_su_cnt)
+			rtw_write8(rtwdev, REG_SND_PTCL_CTRL,
+				   RTW_SND_CTRL_REMOVE_88XXA);
+		return;
+	}
+
+	if (rtwdev->efuse.hw_cap.nss == 2)
+		rtw_write32(rtwdev, REG_CSI_CONTENT_VALUE,
+			    RTW_CSI_CONTENT_2T2R_88XXA);
+	else
+		rtw_write32(rtwdev, REG_CSI_CONTENT_VALUE,
+			    RTW_CSI_CONTENT_1T1R_88XXA);
+
+	csi_param = (coefficientsize << 10) | (codebookinfo << 8) |
+		    (grouping << 6) | (nr_index << 3) | nc_index;
+	/* same parameters for both beamformer slots */
+	csi_param |= csi_param << 16;
+
+	rtw_write8(rtwdev, REG_SND_PTCL_CTRL, RTW_SND_CTRL_SOUNDING_88XXA);
+	for (i = 0; i < ETH_ALEN; i++)
+		rtw_write8(rtwdev, addr_bfer_info + i, bfee->mac_addr[i]);
+
+	for (i = 0; i < ARRAY_SIZE(csi_rpt_regs); i++)
+		rtw_write32(rtwdev, csi_rpt_regs[i], csi_param);
+
+	rtw_write8(rtwdev, REG_SND_PTCL_CTRL + 3,
+		   RTW_NDP_RX_STANDBY_TIME_88XXA);
+}
+EXPORT_SYMBOL(rtw88xxa_bf_config_bfee);
+
 int rtw88xxa_read_efuse(struct rtw_dev *rtwdev, u8 *log_map, u8 *phy_map)
 {
 	const struct rtw_chip_info *chip = rtwdev->chip;
diff --git a/drivers/net/wireless/realtek/rtw88/rtw88xxa.h b/drivers/net/wireless/realtek/rtw88/rtw88xxa.h
index 6597ca0dfc..150e86ea74 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw88xxa.h
+++ b/drivers/net/wireless/realtek/rtw88/rtw88xxa.h
@@ -170,5 +170,7 @@ bool rtw88xxa_iqk_finish(int average, int threshold,
 void rtw88xxa_phy_pwrtrack(struct rtw_dev *rtwdev,
 			   void (*do_lck)(struct rtw_dev *rtwdev),
 			   void (*do_iqk)(struct rtw_dev *rtwdev));
+void rtw88xxa_bf_config_bfee(struct rtw_dev *rtwdev, struct rtw_vif *vif,
+			     struct rtw_bfee *bfee, bool enable);
 
 #endif
-- 
2.53.0

