Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991411;
	b=mmPwgofa0bbsKMD+L2HIg58V73CeT55NTQNOdiHGmSgN+nJOKye1VF2orh4y6Mwih30g
	 dVaFJZp29+GOpWKAYFzUvHzGtAhVP7Ka+xnm3Ot6deDwYosiC4HgjWsWirt9DBvift0UY
	 vhPqKmz0mFSKK4wrK8kdyH+LB2ztavhJwz+mL4LufgeMEM3mK2ip0DaCF+uLvivDmh9rd
	 MFiWsEeonXILDmT9WKJuezdcLumlMUfE04ZLqvikWTrt19DckU9LqMN1TvsDYdHxLX4s8
	 BSCmu40GftJwm6Jh/k3+JgF7IHL/PlcKLgBiSaO2ibqUHDy8bnXER9IrWCzmT4fn8cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991411;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=wHA3PfsNp123srTX0YhCTMM0rg7whDCgngYpjcnWdQU=;
	b=0RU2TwixRIFgoKuBspcDx5a9C8aAUzjGGzUIzWCFkLKxRI6BGBKUNZLDkekye2oyzeoO
	 TkqQStK+s+iJnZ8H1aAhA1kUPFxErSq9yzcV4cpv6jtXjKp7dcJKoNZx0avyNVl0+lWcj
	 RN3SAmCQ33jGaRk//HGoV6f0d0sQAeVbUAof5ADJDi03f4g4W4teecjR9sSiFWA39j1Qq
	 ayOX+WitKDBv/O7aQfqhAMzGAxvl0DhAXf6Vnfg3qBtYTGL8lu8h13QprROlyqhs7dMRe
	 VeHQ9n/yqjblVkUmf9z4PSqRg2oCynbhw57H1zvg8L6jBqF7Q3YzzwR+ZIr/JegcffA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=nDLY+vLX;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C42606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 02:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51C42606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=nDLY+vLX
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BN23QrO42192767, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797991406; bh=wHA3PfsNp123srTX0YhCTMM0rg7whDCgngYpjcnWdQU=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=nDLY+vLX+5/LsfxrADAyrWEofqfbyfqiN7soUvxK4HGf8xkrtlJduf0X48wya2sA0
	 b2Seirzwd6EFd5PAPPnxfKCVPadJjH7ej+Lcz1dWDbQ82t3xLAwdJXsFNj1NqX5dt1
	 roiQzdcrEOPv85xdvduULOpcNZgEiJMYkGWjtb0ylTvjVBIHDXlZ2VXqujdquLpkw3
	 UVznwZx3OaK8sAKM/0X++qFaZVFNvIrHvUwPQbbBf5zoWSTAOWfGN1NM5y1mUPiR2Q
	 0/INN5uX81ESvNLosTX8VD/nHv/XmDHGrjdqf7c/m9P9t5Hcubo9j7LarK4qEE1A+9
	 2LcebGKF8pHBw==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BN23QrO42192767
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 23 Dec 2026 10:03:26 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 10:03:26 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS05.realtek.com.tw
 (10.21.1.55) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Wed, 23 Dec 2026 10:03:26 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: <linux-wireless@vger.kernel.org>
CC: <Michael.Bentlage@web.de>
Subject: [RFT rtw-next] wifi: rtw89: 8852b: support TSSI v1 along firmware 0.29.29.19
Date: Wed, 23 Dec 2026 10:03:26 +0800
Message-ID: <20261223020326.20692-1-pkshih@realtek.com>
X-Mailer: git-send-email 2.53.0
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
Content-Type: text/plain

The firmware 0.29.29.19 (and after) uses RF radio parameter v40, which
adds TXA TSSI high-gain settings. The driver needs the matching TSSI v1
alignment to keep TX power calibrated on 5GHz channels.

Keep the existing TSSI v0 flow when the firmware feature is not
available for backward compatibility.

Reported-by: Michael Bentlage <Michael.Bentlage@web.de>
Closes: https://lore.kernel.org/linux-wireless/6697c6dd-10c4-4e99-a486-db5c5f3bd2e3@web.de/
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
---
 drivers/net/wireless/realtek/rtw89/core.h     |   1 +
 drivers/net/wireless/realtek/rtw89/fw.c       |   1 +
 .../net/wireless/realtek/rtw89/rtw8852b_rfk.c | 408 +++++++++++++++++-
 .../realtek/rtw89/rtw8852b_rfk_table.c        |  34 ++
 .../realtek/rtw89/rtw8852b_rfk_table.h        |   2 +
 5 files changed, 425 insertions(+), 21 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/core.h b/drivers/net/wireless/realtek/rtw89/core.h
index 343c092c702c..46902dd9e84d 100644
--- a/drivers/net/wireless/realtek/rtw89/core.h
+++ b/drivers/net/wireless/realtek/rtw89/core.h
@@ -6148,6 +6148,7 @@ enum rtw89_fw_feature {
 	RTW89_FW_FEATURE_TX_HISTORY_V1,
 	RTW89_FW_FEATURE_NO_DRV_BT_TXRX_EN,
 	RTW89_FW_FEATURE_REGD_LEARN,
+	RTW89_FW_FEATURE_TSSI_V1,
 
 	NUM_OF_RTW89_FW_FEATURES,
 };
diff --git a/drivers/net/wireless/realtek/rtw89/fw.c b/drivers/net/wireless/realtek/rtw89/fw.c
index 2eb77d4c29de..c0f92aecefdc 100644
--- a/drivers/net/wireless/realtek/rtw89/fw.c
+++ b/drivers/net/wireless/realtek/rtw89/fw.c
@@ -964,6 +964,7 @@ static const struct __fw_feat_cfg fw_feat_tbl[] = {
 	__CFG_FW_FEAT(RTL8852B, ge, 0, 29, 29, 0, SCAN_OFFLOAD),
 	__CFG_FW_FEAT(RTL8852B, ge, 0, 29, 29, 7, BEACON_FILTER),
 	__CFG_FW_FEAT(RTL8852B, ge, 0, 29, 29, 15, BEACON_LOSS_COUNT_V1),
+	__CFG_FW_FEAT(RTL8852B, ge, 0, 29, 29, 19, TSSI_V1),
 	__CFG_FW_FEAT(RTL8852B, lt, 0, 29, 30, 0, NO_WOW_CPU_IO_RX),
 	__CFG_FW_FEAT(RTL8852B, ge, 0, 29, 127, 0, LPS_DACK_BY_C2H_REG),
 	__CFG_FW_FEAT(RTL8852B, ge, 0, 29, 127, 0, SER_L1_BY_EVENT),
diff --git a/drivers/net/wireless/realtek/rtw89/rtw8852b_rfk.c b/drivers/net/wireless/realtek/rtw89/rtw8852b_rfk.c
index 3abbe5e7b22e..bd2b0b1e88c1 100644
--- a/drivers/net/wireless/realtek/rtw89/rtw8852b_rfk.c
+++ b/drivers/net/wireless/realtek/rtw89/rtw8852b_rfk.c
@@ -19,6 +19,7 @@
 #define RTW8852B_IQK_SS 2
 #define RTW8852B_RXK_GROUP_NR 4
 #define RTW8852B_TSSI_PATH_NR 2
+#define RTW8852B_TSSI_K_TIME 4
 #define RTW8852B_RF_REL_VERSION 34
 #define RTW8852B_DPK_VER 0x0d
 #define RTW8852B_DPK_RF_PATH 2
@@ -82,11 +83,19 @@ enum rtw8852b_iqk_type {
 
 static const u32 _tssi_trigger[RTW8852B_TSSI_PATH_NR] = {0x5820, 0x7820};
 static const u32 _tssi_cw_rpt_addr[RTW8852B_TSSI_PATH_NR] = {0x1c18, 0x3c18};
-static const u32 _tssi_cw_default_addr[RTW8852B_TSSI_PATH_NR][4] = {
+static const u32 _tssi_cw_default_addr_2g[RTW8852B_TSSI_PATH_NR][4] = {
 	{0x5634, 0x5630, 0x5630, 0x5630},
 	{0x7634, 0x7630, 0x7630, 0x7630} };
-static const u32 _tssi_cw_default_mask[4] = {
+static const u32 _tssi_cw_default_mask_2g[4] = {
 	0x000003ff, 0x3ff00000, 0x000ffc00, 0x000003ff};
+static const u32 _tssi_cck_cw_default_addr_2g[RTW8852B_TSSI_PATH_NR][4] = {
+	{0x563c, 0x563c, 0x563c, 0x563c},
+	{0x763c, 0x763c, 0x763c, 0x763c} };
+static const u32 _tssi_cw_default_addr_5g[RTW8852B_TSSI_PATH_NR][5] = {
+	{0x5638, 0x5638, 0x5634, 0x5634, 0x5634},
+	{0x7638, 0x7638, 0x7634, 0x7634, 0x7634} };
+static const u32 _tssi_cw_default_mask_5g[5] = {
+	0x000ffc00, 0x000003ff, 0x3ff00000, 0x000ffc00, 0x000003ff};
 static const u32 _tssi_de_cck_long[RF_PATH_NUM_8852B] = {0x5858, 0x7858};
 static const u32 _tssi_de_cck_short[RF_PATH_NUM_8852B] = {0x5860, 0x7860};
 static const u32 _tssi_de_mcs_20m[RF_PATH_NUM_8852B] = {0x5838, 0x7838};
@@ -2968,6 +2977,8 @@ static void _tssi_alignment_default(struct rtw89_dev *rtwdev, enum rtw89_phy_idx
 				tbl = &rtw8852b_tssi_align_a_2g_all_defs_tbl;
 			else
 				tbl = &rtw8852b_tssi_align_a_2g_part_defs_tbl;
+		} else if (RTW89_CHK_FW_FEATURE(TSSI_V1, &rtwdev->fw)) {
+			tbl = &rtw8852b_tssi_align_a_5g_defs_tbl;
 		} else if (ch >= 36 && ch <= 64) {
 			if (all)
 				tbl = &rtw8852b_tssi_align_a_5g1_all_defs_tbl;
@@ -2990,6 +3001,8 @@ static void _tssi_alignment_default(struct rtw89_dev *rtwdev, enum rtw89_phy_idx
 				tbl = &rtw8852b_tssi_align_b_2g_all_defs_tbl;
 			else
 				tbl = &rtw8852b_tssi_align_b_2g_part_defs_tbl;
+		} else if (RTW89_CHK_FW_FEATURE(TSSI_V1, &rtwdev->fw)) {
+			tbl = &rtw8852b_tssi_align_b_5g_defs_tbl;
 		} else if (ch >= 36 && ch <= 64) {
 			if (all)
 				tbl = &rtw8852b_tssi_align_b_5g1_all_defs_tbl;
@@ -3398,14 +3411,45 @@ static void _tssi_alimentk_done(struct rtw89_dev *rtwdev,
 		band = TSSI_ALIMK_2G;
 
 	if (tssi_info->alignment_done[path][band]) {
-		rtw89_phy_write32_mask(rtwdev, R_P0_TSSI_ALIM1 + (path << 13), MASKDWORD,
-				       tssi_info->alignment_value[path][band][0]);
-		rtw89_phy_write32_mask(rtwdev, R_P0_TSSI_ALIM3 + (path << 13), MASKDWORD,
-				       tssi_info->alignment_value[path][band][1]);
-		rtw89_phy_write32_mask(rtwdev, R_P0_TSSI_ALIM2 + (path << 13), MASKDWORD,
-				       tssi_info->alignment_value[path][band][2]);
-		rtw89_phy_write32_mask(rtwdev, R_P0_TSSI_ALIM4 + (path << 13), MASKDWORD,
-				       tssi_info->alignment_value[path][band][3]);
+		if (RTW89_CHK_FW_FEATURE(TSSI_V1, &rtwdev->fw)) {
+			rtw89_phy_write32_mask(rtwdev, R_TSSI_PA_K1 + (path << 13),
+					       MASKDWORD,
+					       tssi_info->alignment_value[path][band][0]);
+			rtw89_phy_write32_mask(rtwdev, R_TSSI_PA_K2 + (path << 13),
+					       MASKDWORD,
+					       tssi_info->alignment_value[path][band][1]);
+			rtw89_phy_write32_mask(rtwdev, R_P0_TSSI_ALIM1 + (path << 13),
+					       MASKDWORD,
+					       tssi_info->alignment_value[path][band][2]);
+			rtw89_phy_write32_mask(rtwdev, R_P0_TSSI_ALIM3 + (path << 13),
+					       MASKDWORD,
+					       tssi_info->alignment_value[path][band][3]);
+			rtw89_phy_write32_mask(rtwdev, R_TSSI_PA_K5 + (path << 13),
+					       MASKDWORD,
+					       tssi_info->alignment_value[path][band][4]);
+			rtw89_phy_write32_mask(rtwdev, R_P0_TSSI_ALIM2 + (path << 13),
+					       MASKDWORD,
+					       tssi_info->alignment_value[path][band][5]);
+			rtw89_phy_write32_mask(rtwdev, R_P0_TSSI_ALIM4 + (path << 13),
+					       MASKDWORD,
+					       tssi_info->alignment_value[path][band][6]);
+			rtw89_phy_write32_mask(rtwdev, R_TSSI_PA_K8 + (path << 13),
+					       MASKDWORD,
+					       tssi_info->alignment_value[path][band][7]);
+		} else {
+			rtw89_phy_write32_mask(rtwdev, R_P0_TSSI_ALIM1 + (path << 13),
+					       MASKDWORD,
+					       tssi_info->alignment_value[path][band][0]);
+			rtw89_phy_write32_mask(rtwdev, R_P0_TSSI_ALIM3 + (path << 13),
+					       MASKDWORD,
+					       tssi_info->alignment_value[path][band][1]);
+			rtw89_phy_write32_mask(rtwdev, R_P0_TSSI_ALIM2 + (path << 13),
+					       MASKDWORD,
+					       tssi_info->alignment_value[path][band][2]);
+			rtw89_phy_write32_mask(rtwdev, R_P0_TSSI_ALIM4 + (path << 13),
+					       MASKDWORD,
+					       tssi_info->alignment_value[path][band][3]);
+		}
 	}
 
 	_tssi_alimentk_dump_result(rtwdev, path);
@@ -3487,14 +3531,15 @@ static u8 _tssi_ch_to_idx(struct rtw89_dev *rtwdev, u8 channel)
 
 static bool _tssi_get_cw_report(struct rtw89_dev *rtwdev, enum rtw89_phy_idx phy,
 				enum rtw89_rf_path path, const s16 *power,
-				u32 *tssi_cw_rpt, const struct rtw89_chan *chan)
+				u32 *tssi_cw_rpt, int k_time, u16 wait_us,
+				const struct rtw89_chan *chan)
 {
 	u32 tx_counter, tx_counter_tmp;
 	const int retry = 100;
 	u32 tmp;
 	int j, k;
 
-	for (j = 0; j < RTW8852B_TSSI_PATH_NR; j++) {
+	for (j = 0; j < k_time; j++) {
 		rtw89_phy_write32_mask(rtwdev, _tssi_trigger[path], B_P0_TSSI_EN, 0x0);
 		rtw89_phy_write32_mask(rtwdev, _tssi_trigger[path], B_P0_TSSI_EN, 0x1);
 
@@ -3511,6 +3556,9 @@ static bool _tssi_get_cw_report(struct rtw89_dev *rtwdev, enum rtw89_phy_idx phy
 			_tssi_hw_tx(rtwdev, phy, RF_PATH_ABCD, 100, 5000, power[j], true,
 				    chan);
 
+		if (wait_us)
+			fsleep(wait_us);
+
 		tx_counter_tmp = rtw89_phy_read32_mask(rtwdev, R_TX_COUNTER, MASKLWORD);
 		tx_counter_tmp -= tx_counter;
 
@@ -3560,8 +3608,316 @@ static bool _tssi_get_cw_report(struct rtw89_dev *rtwdev, enum rtw89_phy_idx phy
 	return true;
 }
 
-static void _tssi_alimentk(struct rtw89_dev *rtwdev, enum rtw89_phy_idx phy,
-			   enum rtw89_rf_path path, const struct rtw89_chan *chan)
+static void _tssi_alimentk_v1(struct rtw89_dev *rtwdev, enum rtw89_phy_idx phy,
+			      enum rtw89_rf_path path, const struct rtw89_chan *chan)
+{
+	static const u32 bb_reg[8] = {0x5820, 0x7820, 0x4978, 0x58e4,
+				      0x78e4, 0x49c0, 0x0d18, 0x0d80};
+	static const s16 power_2g[4] = {48, 20, 4, -8};
+	static const s16 power_5g[4] = {64, 52, 36, 20};
+	struct rtw89_tssi_info *tssi_info = &rtwdev->tssi;
+	u32 tssi_cw_rpt[RTW8852B_TSSI_K_TIME] = {};
+	s32 tssi_cw_default, tssi_cck_cw_default;
+	struct rtw8852bx_bb_tssi_bak tssi_bak;
+	s32 aliment_diff, aliment_cck_diff;
+	s32 tssi_alim_cck_offset[3] = {};
+	s32 tssi_alim_offset[4] = {};
+	u8 channel = chan->channel;
+	u8 ch_idx = _tssi_ch_to_idx(rtwdev, channel);
+	u32 bb_reg_backup[8] = {};
+	ktime_t start_time;
+	const s16 *power;
+	s64 this_time;
+	u8 band;
+	bool ok;
+	u32 tmp_cck;
+	u32 tmp;
+	u8 j;
+
+	rtw89_debug(rtwdev, RTW89_DBG_RFK,
+		    "======> %s   channel=%d   path=%d\n", __func__, channel,
+		    path);
+
+	if (tssi_info->check_backup_aligmk[path][ch_idx]) {
+		rtw89_phy_write32_mask(rtwdev, R_TSSI_PA_K1 + (path << 13), MASKDWORD,
+				       tssi_info->alignment_backup_by_ch[path][ch_idx][0]);
+		rtw89_phy_write32_mask(rtwdev, R_TSSI_PA_K2 + (path << 13), MASKDWORD,
+				       tssi_info->alignment_backup_by_ch[path][ch_idx][1]);
+		rtw89_phy_write32_mask(rtwdev, R_P0_TSSI_ALIM1 + (path << 13), MASKDWORD,
+				       tssi_info->alignment_backup_by_ch[path][ch_idx][2]);
+		rtw89_phy_write32_mask(rtwdev, R_P0_TSSI_ALIM3 + (path << 13), MASKDWORD,
+				       tssi_info->alignment_backup_by_ch[path][ch_idx][3]);
+		rtw89_phy_write32_mask(rtwdev, R_TSSI_PA_K5 + (path << 13), MASKDWORD,
+				       tssi_info->alignment_backup_by_ch[path][ch_idx][4]);
+		rtw89_phy_write32_mask(rtwdev, R_P0_TSSI_ALIM2 + (path << 13), MASKDWORD,
+				       tssi_info->alignment_backup_by_ch[path][ch_idx][5]);
+		rtw89_phy_write32_mask(rtwdev, R_P0_TSSI_ALIM4 + (path << 13), MASKDWORD,
+				       tssi_info->alignment_backup_by_ch[path][ch_idx][6]);
+		rtw89_phy_write32_mask(rtwdev, R_TSSI_PA_K8 + (path << 13), MASKDWORD,
+				       tssi_info->alignment_backup_by_ch[path][ch_idx][7]);
+
+		rtw89_debug(rtwdev, RTW89_DBG_RFK,
+			    "======> %s   Reload TSSI Alignment !!!\n", __func__);
+		_tssi_alimentk_dump_result(rtwdev, path);
+		return;
+	}
+
+	start_time = ktime_get();
+
+	if (chan->band_type == RTW89_BAND_2G)
+		power = power_2g;
+	else
+		power = power_5g;
+
+	if (channel >= 1 && channel <= 14)
+		band = TSSI_ALIMK_2G;
+	else if (channel >= 36 && channel <= 64)
+		band = TSSI_ALIMK_5GL;
+	else if (channel >= 100 && channel <= 144)
+		band = TSSI_ALIMK_5GM;
+	else if (channel >= 149 && channel <= 177)
+		band = TSSI_ALIMK_5GH;
+	else
+		band = TSSI_ALIMK_2G;
+
+	rtw8852bx_bb_backup_tssi(rtwdev, phy, &tssi_bak);
+	_tssi_backup_bb_registers(rtwdev, phy, bb_reg, bb_reg_backup, ARRAY_SIZE(bb_reg_backup));
+
+	rtw89_phy_write32_mask(rtwdev, R_P0_TSSI_AVG, B_P0_TSSI_AVG, 0x8);
+	rtw89_phy_write32_mask(rtwdev, R_P1_TSSI_AVG, B_P1_TSSI_AVG, 0x8);
+	rtw89_phy_write32_mask(rtwdev, R_P0_TSSI_MV_AVG, B_P0_TSSI_MV_AVG, 0x2);
+	rtw89_phy_write32_mask(rtwdev, R_P1_TSSI_MV_AVG, B_P1_TSSI_MV_AVG, 0x2);
+
+	ok = _tssi_get_cw_report(rtwdev, phy, path, power, tssi_cw_rpt,
+				 RTW8852B_TSSI_K_TIME, 5000, chan);
+	if (!ok)
+		goto out;
+
+	for (j = 0; j < RTW8852B_TSSI_K_TIME; j++) {
+		rtw89_debug(rtwdev, RTW89_DBG_RFK,
+			    "[TSSI PA K] power[%d]=%d  tssi_cw_rpt[%d]=%d\n", j,
+			    power[j], j, tssi_cw_rpt[j]);
+	}
+
+	if (channel >= 1 && channel <= 14) {
+		tmp = rtw89_phy_read32_mask(rtwdev, _tssi_cw_default_addr_2g[path][1],
+					    _tssi_cw_default_mask_2g[1]);
+		tssi_cw_default = sign_extend32(tmp, 9);
+		tssi_alim_offset[0] = tssi_cw_rpt[0] - ((power[0] - power[1]) * 2) -
+				      tssi_cw_rpt[1] + tssi_cw_default;
+		aliment_diff = tssi_alim_offset[0] - tssi_cw_default;
+
+		tmp_cck = rtw89_phy_read32_mask(rtwdev,
+						_tssi_cck_cw_default_addr_2g[path][1],
+						_tssi_cw_default_mask_2g[1]);
+		tssi_cck_cw_default = sign_extend32(tmp_cck, 9);
+		tssi_alim_cck_offset[0] = tssi_cw_rpt[0] - ((power[0] - power[1]) * 2) -
+					  tssi_cw_rpt[1] + tssi_cck_cw_default;
+		aliment_cck_diff = tssi_alim_cck_offset[0] - tssi_cck_cw_default;
+
+		tmp = rtw89_phy_read32_mask(rtwdev, _tssi_cw_default_addr_2g[path][2],
+					    _tssi_cw_default_mask_2g[2]);
+		tssi_cw_default = sign_extend32(tmp, 9);
+		tssi_alim_offset[1] = tssi_cw_rpt[2] - ((power[2] - power[3]) * 2) -
+				      tssi_cw_rpt[3] + tssi_cw_default + aliment_diff;
+		aliment_diff = tssi_alim_offset[1] - tssi_cw_default;
+
+		tmp_cck = rtw89_phy_read32_mask(rtwdev,
+						_tssi_cck_cw_default_addr_2g[path][2],
+						_tssi_cw_default_mask_2g[2]);
+		tssi_cck_cw_default = sign_extend32(tmp_cck, 9);
+		tssi_alim_cck_offset[1] = tssi_cw_rpt[2] - ((power[2] - power[3]) * 2) -
+					  tssi_cw_rpt[3] + tssi_cck_cw_default +
+					  aliment_cck_diff;
+		aliment_cck_diff = tssi_alim_cck_offset[1] - tssi_cck_cw_default;
+
+		tmp = rtw89_phy_read32_mask(rtwdev, _tssi_cw_default_addr_2g[path][3],
+					    _tssi_cw_default_mask_2g[3]);
+		tssi_cw_default = sign_extend32(tmp, 9);
+		tssi_alim_offset[2] = tssi_cw_default + aliment_diff;
+
+		tmp_cck = rtw89_phy_read32_mask(rtwdev,
+						_tssi_cck_cw_default_addr_2g[path][3],
+						_tssi_cw_default_mask_2g[3]);
+		tssi_cck_cw_default = sign_extend32(tmp_cck, 9);
+		tssi_alim_cck_offset[2] = tssi_cck_cw_default + aliment_cck_diff;
+
+		if (path == RF_PATH_A) {
+			tmp = FIELD_PREP(B_P0_TSSI_ALIM11, tssi_alim_offset[0]) |
+			      FIELD_PREP(B_P0_TSSI_ALIM12, tssi_alim_offset[1]) |
+			      FIELD_PREP(B_P0_TSSI_ALIM13, tssi_alim_offset[2]);
+
+			rtw89_phy_write32_mask(rtwdev, R_P0_TSSI_ALIM1, B_P0_TSSI_ALIM1, tmp);
+			tmp_cck = FIELD_PREP(B_P0_TSSI_ALIM11, tssi_alim_cck_offset[0]) |
+				  FIELD_PREP(B_P0_TSSI_ALIM12, tssi_alim_cck_offset[1]) |
+				  FIELD_PREP(B_P0_TSSI_ALIM13, tssi_alim_cck_offset[2]);
+			rtw89_phy_write32_mask(rtwdev, R_P0_TSSI_ALIM2, B_P0_TSSI_ALIM2,
+					       tmp_cck);
+
+			rtw89_debug(rtwdev, RTW89_DBG_RFK,
+				    "[TSSI PA K] tssi_alim_offset = 0x%x   0x%x   0x%x   0x%x\n",
+				    rtw89_phy_read32_mask(rtwdev, R_P0_TSSI_ALIM3,
+							  B_P0_TSSI_ALIM31),
+				    rtw89_phy_read32_mask(rtwdev, R_P0_TSSI_ALIM1,
+							  B_P0_TSSI_ALIM11),
+				    rtw89_phy_read32_mask(rtwdev, R_P0_TSSI_ALIM1,
+							  B_P0_TSSI_ALIM12),
+				    rtw89_phy_read32_mask(rtwdev, R_P0_TSSI_ALIM1,
+							  B_P0_TSSI_ALIM13));
+		} else {
+			tmp = FIELD_PREP(B_P1_TSSI_ALIM11, tssi_alim_offset[0]) |
+			      FIELD_PREP(B_P1_TSSI_ALIM12, tssi_alim_offset[1]) |
+			      FIELD_PREP(B_P1_TSSI_ALIM13, tssi_alim_offset[2]);
+
+			rtw89_phy_write32_mask(rtwdev, R_P1_TSSI_ALIM1, B_P1_TSSI_ALIM1, tmp);
+			tmp_cck = FIELD_PREP(B_P1_TSSI_ALIM11, tssi_alim_cck_offset[0]) |
+				  FIELD_PREP(B_P1_TSSI_ALIM12, tssi_alim_cck_offset[1]) |
+				  FIELD_PREP(B_P1_TSSI_ALIM13, tssi_alim_cck_offset[2]);
+			rtw89_phy_write32_mask(rtwdev, R_P1_TSSI_ALIM2, B_P1_TSSI_ALIM2,
+					       tmp_cck);
+
+			rtw89_debug(rtwdev, RTW89_DBG_RFK,
+				    "[TSSI PA K] tssi_alim_offset = 0x%x   0x%x   0x%x   0x%x\n",
+				    rtw89_phy_read32_mask(rtwdev, R_P1_TSSI_ALIM3,
+							  B_P1_TSSI_ALIM31),
+				    rtw89_phy_read32_mask(rtwdev, R_P1_TSSI_ALIM1,
+							  B_P1_TSSI_ALIM11),
+				    rtw89_phy_read32_mask(rtwdev, R_P1_TSSI_ALIM1,
+							  B_P1_TSSI_ALIM12),
+				    rtw89_phy_read32_mask(rtwdev, R_P1_TSSI_ALIM1,
+							  B_P1_TSSI_ALIM13));
+		}
+	} else {
+		tmp = rtw89_phy_read32_mask(rtwdev, _tssi_cw_default_addr_5g[path][1],
+					    _tssi_cw_default_mask_5g[1]);
+		tssi_cw_default = sign_extend32(tmp, 9);
+		tssi_alim_offset[0] = tssi_cw_rpt[0] - ((power[0] - power[1]) * 2) -
+				      tssi_cw_rpt[1] + tssi_cw_default;
+		rtw89_phy_write32_mask(rtwdev, _tssi_cw_default_addr_5g[path][1],
+				       _tssi_cw_default_mask_5g[1], tssi_alim_offset[0]);
+		aliment_diff = tssi_alim_offset[0] - tssi_cw_default;
+
+		tmp = rtw89_phy_read32_mask(rtwdev, _tssi_cw_default_addr_5g[path][2],
+					    _tssi_cw_default_mask_5g[2]);
+		tssi_cw_default = sign_extend32(tmp, 9);
+		tssi_alim_offset[1] = tssi_cw_rpt[2] - ((power[2] - power[3]) * 2) -
+				      tssi_cw_rpt[3] + tssi_cw_default + aliment_diff;
+		rtw89_phy_write32_mask(rtwdev, _tssi_cw_default_addr_5g[path][2],
+				       _tssi_cw_default_mask_5g[2], tssi_alim_offset[1]);
+		aliment_diff = tssi_alim_offset[1] - tssi_cw_default;
+
+		tmp = rtw89_phy_read32_mask(rtwdev, _tssi_cw_default_addr_5g[path][3],
+					    _tssi_cw_default_mask_5g[3]);
+		tssi_cw_default = sign_extend32(tmp, 9);
+		tssi_alim_offset[2] = tssi_cw_default + aliment_diff;
+		rtw89_phy_write32_mask(rtwdev, _tssi_cw_default_addr_5g[path][3],
+				       _tssi_cw_default_mask_5g[3], tssi_alim_offset[2]);
+
+		tmp = rtw89_phy_read32_mask(rtwdev, _tssi_cw_default_addr_5g[path][4],
+					    _tssi_cw_default_mask_5g[4]);
+		tssi_cw_default = sign_extend32(tmp, 9);
+		tssi_alim_offset[3] = tssi_cw_default + aliment_diff;
+		rtw89_phy_write32_mask(rtwdev, _tssi_cw_default_addr_5g[path][4],
+				       _tssi_cw_default_mask_5g[4], tssi_alim_offset[3]);
+
+		rtw89_debug(rtwdev, RTW89_DBG_RFK,
+			    "[TSSI PA K] tssi_alim_offset = 0x%x   0x%x   0x%x   0x%x   0x%x\n",
+			    rtw89_phy_read32_mask(rtwdev, _tssi_cw_default_addr_5g[path][0],
+						  _tssi_cw_default_mask_5g[0]),
+			    rtw89_phy_read32_mask(rtwdev, _tssi_cw_default_addr_5g[path][1],
+						  _tssi_cw_default_mask_5g[1]),
+			    rtw89_phy_read32_mask(rtwdev, _tssi_cw_default_addr_5g[path][2],
+						  _tssi_cw_default_mask_5g[2]),
+			    rtw89_phy_read32_mask(rtwdev, _tssi_cw_default_addr_5g[path][3],
+						  _tssi_cw_default_mask_5g[3]),
+			    rtw89_phy_read32_mask(rtwdev, _tssi_cw_default_addr_5g[path][4],
+						  _tssi_cw_default_mask_5g[4]));
+	}
+
+	tssi_info->alignment_done[path][band] = true;
+	tssi_info->alignment_value[path][band][0] =
+		rtw89_phy_read32_mask(rtwdev, R_TSSI_PA_K1 + (path << 13), MASKDWORD);
+	tssi_info->alignment_value[path][band][1] =
+		rtw89_phy_read32_mask(rtwdev, R_TSSI_PA_K2 + (path << 13), MASKDWORD);
+	tssi_info->alignment_value[path][band][2] =
+		rtw89_phy_read32_mask(rtwdev, R_P0_TSSI_ALIM1 + (path << 13), MASKDWORD);
+	tssi_info->alignment_value[path][band][3] =
+		rtw89_phy_read32_mask(rtwdev, R_P0_TSSI_ALIM3 + (path << 13), MASKDWORD);
+	tssi_info->alignment_value[path][band][4] =
+		rtw89_phy_read32_mask(rtwdev, R_TSSI_PA_K5 + (path << 13), MASKDWORD);
+	tssi_info->alignment_value[path][band][5] =
+		rtw89_phy_read32_mask(rtwdev, R_P0_TSSI_ALIM2 + (path << 13), MASKDWORD);
+	tssi_info->alignment_value[path][band][6] =
+		rtw89_phy_read32_mask(rtwdev, R_P0_TSSI_ALIM4 + (path << 13), MASKDWORD);
+	tssi_info->alignment_value[path][band][7] =
+		rtw89_phy_read32_mask(rtwdev, R_TSSI_PA_K8 + (path << 13), MASKDWORD);
+
+	tssi_info->check_backup_aligmk[path][ch_idx] = true;
+	tssi_info->alignment_backup_by_ch[path][ch_idx][0] =
+		tssi_info->alignment_value[path][band][0];
+	tssi_info->alignment_backup_by_ch[path][ch_idx][1] =
+		tssi_info->alignment_value[path][band][1];
+	tssi_info->alignment_backup_by_ch[path][ch_idx][2] =
+		tssi_info->alignment_value[path][band][2];
+	tssi_info->alignment_backup_by_ch[path][ch_idx][3] =
+		tssi_info->alignment_value[path][band][3];
+	tssi_info->alignment_backup_by_ch[path][ch_idx][4] =
+		tssi_info->alignment_value[path][band][4];
+	tssi_info->alignment_backup_by_ch[path][ch_idx][5] =
+		tssi_info->alignment_value[path][band][5];
+	tssi_info->alignment_backup_by_ch[path][ch_idx][6] =
+		tssi_info->alignment_value[path][band][6];
+	tssi_info->alignment_backup_by_ch[path][ch_idx][7] =
+		tssi_info->alignment_value[path][band][7];
+
+	rtw89_debug(rtwdev, RTW89_DBG_RFK,
+		    "[TSSI PA K] tssi_info->alignment_value[path=%d][band=%d][0], 0x%x = 0x%08x\n",
+		    path, band, R_TSSI_PA_K1 + (path << 13),
+		    tssi_info->alignment_value[path][band][0]);
+	rtw89_debug(rtwdev, RTW89_DBG_RFK,
+		    "[TSSI PA K] tssi_info->alignment_value[path=%d][band=%d][1], 0x%x = 0x%08x\n",
+		    path, band, R_TSSI_PA_K2 + (path << 13),
+		    tssi_info->alignment_value[path][band][1]);
+	rtw89_debug(rtwdev, RTW89_DBG_RFK,
+		    "[TSSI PA K] tssi_info->alignment_value[path=%d][band=%d][2], 0x%x = 0x%08x\n",
+		    path, band, R_P0_TSSI_ALIM1 + (path << 13),
+		    tssi_info->alignment_value[path][band][2]);
+	rtw89_debug(rtwdev, RTW89_DBG_RFK,
+		    "[TSSI PA K] tssi_info->alignment_value[path=%d][band=%d][3], 0x%x = 0x%08x\n",
+		    path, band, R_P0_TSSI_ALIM3 + (path << 13),
+		    tssi_info->alignment_value[path][band][3]);
+	rtw89_debug(rtwdev, RTW89_DBG_RFK,
+		    "[TSSI PA K] tssi_info->alignment_value[path=%d][band=%d][4], 0x%x = 0x%08x\n",
+		    path, band, R_TSSI_PA_K5 + (path << 13),
+		    tssi_info->alignment_value[path][band][4]);
+	rtw89_debug(rtwdev, RTW89_DBG_RFK,
+		    "[TSSI PA K] tssi_info->alignment_value[path=%d][band=%d][5], 0x%x = 0x%08x\n",
+		    path, band, R_P0_TSSI_ALIM2 + (path << 13),
+		    tssi_info->alignment_value[path][band][5]);
+	rtw89_debug(rtwdev, RTW89_DBG_RFK,
+		    "[TSSI PA K] tssi_info->alignment_value[path=%d][band=%d][6], 0x%x = 0x%08x\n",
+		    path, band, R_P0_TSSI_ALIM4 + (path << 13),
+		    tssi_info->alignment_value[path][band][6]);
+	rtw89_debug(rtwdev, RTW89_DBG_RFK,
+		    "[TSSI PA K] tssi_info->alignment_value[path=%d][band=%d][7], 0x%x = 0x%08x\n",
+		    path, band, R_TSSI_PA_K8 + (path << 13),
+		    tssi_info->alignment_value[path][band][7]);
+
+out:
+	_tssi_reload_bb_registers(rtwdev, phy, bb_reg, bb_reg_backup, ARRAY_SIZE(bb_reg_backup));
+	rtw8852bx_bb_restore_tssi(rtwdev, phy, &tssi_bak);
+	rtw8852bx_bb_tx_mode_switch(rtwdev, phy, 0);
+
+	this_time = ktime_us_delta(ktime_get(), start_time);
+	tssi_info->tssi_alimk_time += this_time;
+
+	rtw89_debug(rtwdev, RTW89_DBG_RFK,
+		    "[TSSI PA K] %s processing time = %lld us (acc = %llu us)\n",
+		    __func__, this_time, tssi_info->tssi_alimk_time);
+}
+
+static void _tssi_alimentk_v0(struct rtw89_dev *rtwdev, enum rtw89_phy_idx phy,
+			      enum rtw89_rf_path path, const struct rtw89_chan *chan)
 {
 	static const u32 bb_reg[8] = {0x5820, 0x7820, 0x4978, 0x58e4,
 				      0x78e4, 0x49c0, 0x0d18, 0x0d80};
@@ -3629,7 +3985,8 @@ static void _tssi_alimentk(struct rtw89_dev *rtwdev, enum rtw89_phy_idx phy,
 	rtw89_phy_write32_mask(rtwdev, R_P0_TSSI_MV_AVG, B_P0_TSSI_MV_AVG, 0x2);
 	rtw89_phy_write32_mask(rtwdev, R_P1_TSSI_MV_AVG, B_P1_TSSI_MV_AVG, 0x2);
 
-	ok = _tssi_get_cw_report(rtwdev, phy, path, power, tssi_cw_rpt, chan);
+	ok = _tssi_get_cw_report(rtwdev, phy, path, power, tssi_cw_rpt,
+				 RTW8852B_TSSI_PATH_NR, 0, chan);
 	if (!ok)
 		goto out;
 
@@ -3639,20 +3996,20 @@ static void _tssi_alimentk(struct rtw89_dev *rtwdev, enum rtw89_phy_idx phy,
 			    power[j], j, tssi_cw_rpt[j]);
 	}
 
-	tmp = rtw89_phy_read32_mask(rtwdev, _tssi_cw_default_addr[path][1],
-				    _tssi_cw_default_mask[1]);
+	tmp = rtw89_phy_read32_mask(rtwdev, _tssi_cw_default_addr_2g[path][1],
+				    _tssi_cw_default_mask_2g[1]);
 	tssi_cw_default = sign_extend32(tmp, 8);
 	tssi_alim_offset_1 = tssi_cw_rpt[0] - ((power[0] - power[1]) * 2) -
 			     tssi_cw_rpt[1] + tssi_cw_default;
 	aliment_diff = tssi_alim_offset_1 - tssi_cw_default;
 
-	tmp = rtw89_phy_read32_mask(rtwdev, _tssi_cw_default_addr[path][2],
-				    _tssi_cw_default_mask[2]);
+	tmp = rtw89_phy_read32_mask(rtwdev, _tssi_cw_default_addr_2g[path][2],
+				    _tssi_cw_default_mask_2g[2]);
 	tssi_cw_default = sign_extend32(tmp, 8);
 	tssi_alim_offset_2 = tssi_cw_default + aliment_diff;
 
-	tmp = rtw89_phy_read32_mask(rtwdev, _tssi_cw_default_addr[path][3],
-				    _tssi_cw_default_mask[3]);
+	tmp = rtw89_phy_read32_mask(rtwdev, _tssi_cw_default_addr_2g[path][3],
+				    _tssi_cw_default_mask_2g[3]);
 	tssi_cw_default = sign_extend32(tmp, 8);
 	tssi_alim_offset_3 = tssi_cw_default + aliment_diff;
 
@@ -3736,6 +4093,15 @@ static void _tssi_alimentk(struct rtw89_dev *rtwdev, enum rtw89_phy_idx phy,
 		    __func__, this_time, tssi_info->tssi_alimk_time);
 }
 
+static void _tssi_alimentk(struct rtw89_dev *rtwdev, enum rtw89_phy_idx phy,
+			   enum rtw89_rf_path path, const struct rtw89_chan *chan)
+{
+	if (RTW89_CHK_FW_FEATURE(TSSI_V1, &rtwdev->fw))
+		_tssi_alimentk_v1(rtwdev, phy, path, chan);
+	else
+		_tssi_alimentk_v0(rtwdev, phy, path, chan);
+}
+
 void rtw8852b_dpk_init(struct rtw89_dev *rtwdev)
 {
 	_set_dpd_backoff(rtwdev, RTW89_PHY_0);
diff --git a/drivers/net/wireless/realtek/rtw89/rtw8852b_rfk_table.c b/drivers/net/wireless/realtek/rtw89/rtw8852b_rfk_table.c
index 0b8a210bb10b..82ce5e097319 100644
--- a/drivers/net/wireless/realtek/rtw89/rtw8852b_rfk_table.c
+++ b/drivers/net/wireless/realtek/rtw89/rtw8852b_rfk_table.c
@@ -685,6 +685,23 @@ static const struct rtw89_reg5_def rtw8852b_tssi_align_a_5g3_part_defs[] = {
 
 RTW89_DECLARE_RFK_TBL(rtw8852b_tssi_align_a_5g3_part_defs);
 
+static const struct rtw89_reg5_def rtw8852b_tssi_align_a_5g_defs[] = {
+	RTW89_DECL_RFK_WM(0x5604, 0x80000000, 0x1),
+	RTW89_DECL_RFK_WM(0x5600, 0xffffffff, 0x21010101),
+	RTW89_DECL_RFK_WM(0x5604, 0xffffffff, 0x80342d27),
+	RTW89_DECL_RFK_WM(0x5630, 0xffffffff, 0x00000000),
+	RTW89_DECL_RFK_WM(0x5634, 0x000003ff, 0x3eb),
+	RTW89_DECL_RFK_WM(0x5634, 0x000ffc00, 0x00d),
+	RTW89_DECL_RFK_WM(0x5634, 0x3ff00000, 0x016),
+	RTW89_DECL_RFK_WM(0x5638, 0x000003ff, 0x054),
+	RTW89_DECL_RFK_WM(0x5638, 0x000ffc00, 0x06f),
+	RTW89_DECL_RFK_WM(0x563c, 0x3fffffff, 0x00000000),
+	RTW89_DECL_RFK_WM(0x5640, 0x3fffffff, 0x00000000),
+	RTW89_DECL_RFK_WM(0x5644, 0x000fffff, 0x00000),
+};
+
+RTW89_DECLARE_RFK_TBL(rtw8852b_tssi_align_a_5g_defs);
+
 static const struct rtw89_reg5_def rtw8852b_tssi_align_b_2g_all_defs[] = {
 	RTW89_DECL_RFK_WM(0x7604, 0x80000000, 0x1),
 	RTW89_DECL_RFK_WM(0x7600, 0x3fffffff, 0x3f2d2721),
@@ -777,6 +794,23 @@ static const struct rtw89_reg5_def rtw8852b_tssi_align_b_5g3_part_defs[] = {
 
 RTW89_DECLARE_RFK_TBL(rtw8852b_tssi_align_b_5g3_part_defs);
 
+static const struct rtw89_reg5_def rtw8852b_tssi_align_b_5g_defs[] = {
+	RTW89_DECL_RFK_WM(0x7604, 0x80000000, 0x1),
+	RTW89_DECL_RFK_WM(0x7600, 0xffffffff, 0x21010101),
+	RTW89_DECL_RFK_WM(0x7604, 0xffffffff, 0x80342d27),
+	RTW89_DECL_RFK_WM(0x7630, 0xffffffff, 0x00000000),
+	RTW89_DECL_RFK_WM(0x7634, 0x000003ff, 0x3da),
+	RTW89_DECL_RFK_WM(0x7634, 0x000ffc00, 0x3fa),
+	RTW89_DECL_RFK_WM(0x7634, 0x3ff00000, 0x007),
+	RTW89_DECL_RFK_WM(0x7638, 0x000003ff, 0x045),
+	RTW89_DECL_RFK_WM(0x7638, 0x000ffc00, 0x069),
+	RTW89_DECL_RFK_WM(0x763c, 0x3fffffff, 0x00000000),
+	RTW89_DECL_RFK_WM(0x7640, 0x3fffffff, 0x00000000),
+	RTW89_DECL_RFK_WM(0x7644, 0x000fffff, 0x00000),
+};
+
+RTW89_DECLARE_RFK_TBL(rtw8852b_tssi_align_b_5g_defs);
+
 static const struct rtw89_reg5_def rtw8852b_tssi_slope_defs_a[] = {
 	RTW89_DECL_RFK_WM(0x5814, 0x00000800, 0x1),
 	RTW89_DECL_RFK_WM(0x581c, 0x20000000, 0x1),
diff --git a/drivers/net/wireless/realtek/rtw89/rtw8852b_rfk_table.h b/drivers/net/wireless/realtek/rtw89/rtw8852b_rfk_table.h
index b4d6e9851ff9..d24ec25b2389 100644
--- a/drivers/net/wireless/realtek/rtw89/rtw8852b_rfk_table.h
+++ b/drivers/net/wireless/realtek/rtw89/rtw8852b_rfk_table.h
@@ -48,6 +48,7 @@ extern const struct rtw89_rfk_tbl rtw8852b_tssi_align_a_5g2_all_defs_tbl;
 extern const struct rtw89_rfk_tbl rtw8852b_tssi_align_a_5g2_part_defs_tbl;
 extern const struct rtw89_rfk_tbl rtw8852b_tssi_align_a_5g3_all_defs_tbl;
 extern const struct rtw89_rfk_tbl rtw8852b_tssi_align_a_5g3_part_defs_tbl;
+extern const struct rtw89_rfk_tbl rtw8852b_tssi_align_a_5g_defs_tbl;
 extern const struct rtw89_rfk_tbl rtw8852b_tssi_align_b_2g_all_defs_tbl;
 extern const struct rtw89_rfk_tbl rtw8852b_tssi_align_b_2g_part_defs_tbl;
 extern const struct rtw89_rfk_tbl rtw8852b_tssi_align_b_5g1_all_defs_tbl;
@@ -56,6 +57,7 @@ extern const struct rtw89_rfk_tbl rtw8852b_tssi_align_b_5g2_all_defs_tbl;
 extern const struct rtw89_rfk_tbl rtw8852b_tssi_align_b_5g2_part_defs_tbl;
 extern const struct rtw89_rfk_tbl rtw8852b_tssi_align_b_5g3_all_defs_tbl;
 extern const struct rtw89_rfk_tbl rtw8852b_tssi_align_b_5g3_part_defs_tbl;
+extern const struct rtw89_rfk_tbl rtw8852b_tssi_align_b_5g_defs_tbl;
 extern const struct rtw89_rfk_tbl rtw8852b_tssi_slope_defs_a_tbl;
 extern const struct rtw89_rfk_tbl rtw8852b_tssi_slope_defs_b_tbl;
 

base-commit: f5a117028015ec3f135673e3c2584df4a1c9a238
-- 
2.53.0

