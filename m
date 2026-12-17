Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.186
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518756;
	b=tW34qvt6ezlcaogZBYvT461wglj5uu/PL7xkAt4Xto9sLuAEMnQL+cGLlsYdV1yoI9zT
	 LM93hXeAfbC9JvMsFQX34749RzpDw2S7hxwCJS1ZSViyAqx7GMDJeZnEQT8IftH68Kp2E
	 /FEQLnFKO0ryXb1dTkk7ET3HUMTDsAHhK4kOxu2SzU9udAsxzYmqgC6VWYbrnrAeKwNpT
	 ssFLe1+CcMkcbRz+F69ErE8H7ZMhK4NqEUxgdXhBEVCkZd0cfMypBhgnQT+E6OQew+xsa
	 fPOmgc48xI2plWuHUmZvgBF4+dCs4jfh2VNb6V0Lw9TnMhO0o3kgBPyElQUo3LArR4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518756;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NdxOdmAc9dPg5JJHfSq++ZQWyK+TtJJv46PWrTlH+4g=;
	b=G8lD9pcrsFy1FEncujPyW0/OtQdMhjLqc5PAXfFC9i6fG7oQ8Iw4Dc6Mc3tyXovTnNso
	 TgBFLc96YwIiqdPpR0e5qfzVJfEWqdc7/DeW1FITNMYDYYbf5JdwNuJ1ssp1LTZBjBHb/
	 uJl088HHLs7yW8caBdT2lhi/5TxHraxM9GEX1QuJfFhMCcYjqjxjuhwxc4SLvUf5HAqXr
	 eiDrcLMj2haU9wIr1Q20vvFwcJbw42R4KQSdCZ9jNxc4+BfRzE/A5Fe+RMNK5oW+TaLZv
	 UYK9qU4LLgDvqXKORClByU+mFIZdX+63GUw9aaN6d+GCpcPYgyU0PQC2msezNelu3Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nwQGcR5L;
	arc=none smtp.remote-ip=95.215.58.186
Received: from mta1.migadu.com (out-186.mta1.migadu.com [95.215.58.186])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB2DE606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 14:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB2DE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nwQGcR5L
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=DO+dgep2G4c6gDBSJblQrA8kQqQaFKu89HoltAtcyyU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797518753; v=1; x=1798123553;
 b=nwQGcR5LxEDhLL0UqTkTuEM0NjPawNX4I7I1xuPUBVC67hFWiZ4qJh9dJhwCWTAPriU4s77q
 7/9qobm2oXgzbJorV5XWaHxmJFQuFZVTvf+e0N98r3Wv1mzCyigwmNye6ZZWYNHd9uXu4Di+g1Z
 HbMKSwohX9X4hJx9/TpCtlyU=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 592ca68889d187dc;
	Thu, 17 Dec 2026 14:45:53 +0000
X-Mizu-Trace-ID: 592ca68889d187dc
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Bitterblue Smith <rtl8821cerfe2@gmail.com>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	Ping-Ke Shih <pkshih@realtek.com>
Subject: [PATCH rtw-next] wifi: rtw88: make WoWLAN firmware optional
Date: Thu, 17 Dec 2026 15:45:52 +0100
Message-ID: <20261217144552.57502-1-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217144435.56521-2-luka.gejak@linux.dev>
References: <acde9bd4-7bad-4fd5-b740-bd26465d032f@gmail.com> <01566e07-0658-48c2-994a-de4e181b4f86@gmail.com> <20261217144435.56521-2-luka.gejak@linux.dev>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

An absent WoWLAN image prevents the device from starting even when the
normal firmware is available. This also affects devices with WoWLAN
disabled by the driver.

Request the WoWLAN image before registering a device that advertises
WoWLAN. Clear the capability if the request fails and let normal startup
depend only on the normal firmware.

Fixes: c8e5695eae99 ("rtw88: load wowlan firmware if wowlan is supported")
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
 drivers/net/wireless/realtek/rtw88/main.c | 108 +++++++++-------------
 drivers/net/wireless/realtek/rtw88/main.h |   2 -
 2 files changed, 45 insertions(+), 65 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/main.c b/drivers/net/wireless/realtek/rtw88/main.c
index e0aee595e470..98005ab66375 100644
--- a/drivers/net/wireless/realtek/rtw88/main.c
+++ b/drivers/net/wireless/realtek/rtw88/main.c
@@ -1338,23 +1338,11 @@ void rtw_update_sta_info(struct rtw_dev *rtwdev, struct rtw_sta_info *si,
 
 int rtw_wait_firmware_completion(struct rtw_dev *rtwdev)
 {
-	const struct rtw_chip_info *chip = rtwdev->chip;
-	struct rtw_fw_state *fw;
-	int ret = 0;
+	struct rtw_fw_state *fw = &rtwdev->fw;
 
-	fw = &rtwdev->fw;
 	wait_for_completion(&fw->completion);
-	if (!fw->firmware)
-		ret = -EINVAL;
 
-	if (chip->wow_fw_name) {
-		fw = &rtwdev->wow_fw;
-		wait_for_completion(&fw->completion);
-		if (!fw->firmware)
-			ret = -EINVAL;
-	}
-
-	return ret;
+	return fw->firmware ? 0 : -EINVAL;
 }
 EXPORT_SYMBOL(rtw_wait_firmware_completion);
 
@@ -1811,18 +1799,22 @@ static void __update_firmware_info_legacy(struct rtw_dev *rtwdev,
 }
 
 static void update_firmware_info(struct rtw_dev *rtwdev,
-				 struct rtw_fw_state *fw)
+				 struct rtw_fw_state *fw, bool wowlan)
 {
 	if (rtw_chip_wcpu_8051(rtwdev))
 		__update_firmware_info_legacy(rtwdev, fw);
 	else
 		__update_firmware_info(rtwdev, fw);
+
+	rtw_info(rtwdev, "%sFirmware version %u.%u.%u, H2C version %u\n",
+		 wowlan ? "WOW " : "",
+		 fw->version, fw->sub_version, fw->sub_index, fw->h2c_version);
 }
 
 static void rtw_load_firmware_cb(const struct firmware *firmware, void *context)
 {
-	struct rtw_fw_state *fw = context;
-	struct rtw_dev *rtwdev = fw->rtwdev;
+	struct rtw_dev *rtwdev = context;
+	struct rtw_fw_state *fw = &rtwdev->fw;
 	struct wiphy *wiphy = rtwdev->hw->wiphy;
 
 	if (!firmware || !firmware->data) {
@@ -1832,47 +1824,22 @@ static void rtw_load_firmware_cb(const struct firmware *firmware, void *context)
 	}
 
 	fw->firmware = firmware;
-	update_firmware_info(rtwdev, fw);
+	update_firmware_info(rtwdev, fw, false);
+	snprintf(wiphy->fw_version, sizeof(wiphy->fw_version), "%u.%u.%u",
+		 fw->version, fw->sub_version, fw->sub_index);
+
 	complete_all(&fw->completion);
-
-	rtw_info(rtwdev, "%sFirmware version %u.%u.%u, H2C version %u\n",
-		 fw->type == RTW_WOWLAN_FW ? "WOW " : "",
-		 fw->version, fw->sub_version, fw->sub_index, fw->h2c_version);
-
-	if (fw->type == RTW_NORMAL_FW)
-		snprintf(wiphy->fw_version, sizeof(wiphy->fw_version),
-			 "%u.%u.%u",
-			 fw->version, fw->sub_version, fw->sub_index);
 }
 
-static int rtw_load_firmware(struct rtw_dev *rtwdev, enum rtw_fw_type type)
+static int rtw_load_firmware(struct rtw_dev *rtwdev)
 {
-	const char *fw_name;
-	struct rtw_fw_state *fw;
+	const char *fw_name = rtwdev->chip->fw_name;
 	int ret;
 
-	switch (type) {
-	case RTW_WOWLAN_FW:
-		fw = &rtwdev->wow_fw;
-		fw_name = rtwdev->chip->wow_fw_name;
-		break;
-
-	case RTW_NORMAL_FW:
-		fw = &rtwdev->fw;
-		fw_name = rtwdev->chip->fw_name;
-		break;
-
-	default:
-		rtw_warn(rtwdev, "unsupported firmware type\n");
-		return -ENOENT;
-	}
-
-	fw->type = type;
-	fw->rtwdev = rtwdev;
-	init_completion(&fw->completion);
+	init_completion(&rtwdev->fw.completion);
 
 	ret = request_firmware_nowait(THIS_MODULE, true, fw_name, rtwdev->dev,
-				      GFP_KERNEL, fw, rtw_load_firmware_cb);
+				      GFP_KERNEL, rtwdev, rtw_load_firmware_cb);
 	if (ret) {
 		rtw_err(rtwdev, "failed to async firmware request\n");
 		return ret;
@@ -1881,6 +1848,26 @@ static int rtw_load_firmware(struct rtw_dev *rtwdev, enum rtw_fw_type type)
 	return 0;
 }
 
+#ifdef CONFIG_PM
+static int rtw_load_wow_firmware(struct rtw_dev *rtwdev)
+{
+	const char *fw_name = rtwdev->chip->wow_fw_name;
+	struct rtw_fw_state *fw = &rtwdev->wow_fw;
+	int ret;
+
+	if (!fw_name)
+		return -ENOENT;
+
+	ret = request_firmware_direct(&fw->firmware, fw_name, rtwdev->dev);
+	if (ret)
+		return ret;
+
+	update_firmware_info(rtwdev, fw, true);
+
+	return 0;
+}
+#endif
+
 static int rtw_chip_parameter_setup(struct rtw_dev *rtwdev)
 {
 	const struct rtw_chip_info *chip = rtwdev->chip;
@@ -2158,7 +2145,6 @@ static void rtw_stats_init(struct rtw_dev *rtwdev)
 
 int rtw_core_init(struct rtw_dev *rtwdev)
 {
-	const struct rtw_chip_info *chip = rtwdev->chip;
 	struct rtw_coex *coex = &rtwdev->coex;
 	int ret;
 
@@ -2218,23 +2204,12 @@ int rtw_core_init(struct rtw_dev *rtwdev)
 			  BIT_PKTCTL_DLEN | BIT_HTC_LOC_CTRL | BIT_APP_PHYSTS |
 			  BIT_AB | BIT_AM | BIT_APM;
 
-	ret = rtw_load_firmware(rtwdev, RTW_NORMAL_FW);
+	ret = rtw_load_firmware(rtwdev);
 	if (ret) {
 		rtw_warn(rtwdev, "no firmware loaded\n");
 		goto out;
 	}
 
-	if (chip->wow_fw_name) {
-		ret = rtw_load_firmware(rtwdev, RTW_WOWLAN_FW);
-		if (ret) {
-			rtw_warn(rtwdev, "no wow firmware loaded\n");
-			wait_for_completion(&rtwdev->fw.completion);
-			if (rtwdev->fw.firmware)
-				release_firmware(rtwdev->fw.firmware);
-			goto out;
-		}
-	}
-
 	return 0;
 
 out:
@@ -2345,6 +2320,13 @@ int rtw_register_hw(struct rtw_dev *rtwdev, struct ieee80211_hw *hw)
 
 	rtw_led_init(rtwdev);
 
+#ifdef CONFIG_PM
+	if (hw->wiphy->wowlan && rtw_load_wow_firmware(rtwdev)) {
+		hw->wiphy->wowlan = NULL;
+		hw->wiphy->max_sched_scan_ssids = 0;
+	}
+#endif
+
 	ret = ieee80211_register_hw(hw);
 	if (ret) {
 		rtw_err(rtwdev, "failed to register hw\n");
diff --git a/drivers/net/wireless/realtek/rtw88/main.h b/drivers/net/wireless/realtek/rtw88/main.h
index f10733ddfd76..92cc570dceff 100644
--- a/drivers/net/wireless/realtek/rtw88/main.h
+++ b/drivers/net/wireless/realtek/rtw88/main.h
@@ -1926,7 +1926,6 @@ struct rtw_fwcd_segs {
 #define FW_CD_VAL 0xaabbccdd
 struct rtw_fw_state {
 	const struct firmware *firmware;
-	struct rtw_dev *rtwdev;
 	struct completion completion;
 	struct rtw_fwcd_desc fwcd_desc;
 	u16 version;
@@ -1935,7 +1934,6 @@ struct rtw_fw_state {
 	u16 h2c_version;
 	u32 feature;
 	u32 feature_ext;
-	enum rtw_fw_type type;
 };
 
 enum rtw_sar_sources {

base-commit: efc24ec80017ce5a8566aedcf2bb67d2b5d8c4ea
