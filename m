Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795954073;
	b=YFBsMdmrjbLYgRaAkoxQs5dpDnv1W2izDXwaEuEZKf3xtsT+gje/sEEYEdk24w712Cwb
	 WM3HfyidQ6K2a446F7eYYkJATlNZQ4LjoJRSJTvuP4jfltRUlMBSIXtbUzNRuE/QfQB2/
	 4toMOMEGXE4n30uZwm+6mb42KPosOSZjqa3EZpciQWMcRTbkrwxC3aFt8RTUf/rLdspgg
	 k6NUXq3+SzrWglcFELKITg56Mx0SsWCgAv28LIOBs2ROtgpcBeu2BXSxw7JFuUmOByKbO
	 rOs25Zu+egB7zzJJwh53TWSNMF+v6eKO34tNeL/xgT+xDLZcUAToNEaMICrOrVrH8PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795954073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5y6wtZ0Pu1uy/rS3sJlDQ6apHQp6jSoxxizK2BXfzXA=;
	b=d8CXGlpnh+01Sm3b/leq0YrtgkWY5PzYxkxQVU9jxuXZfu6muJCqv/Jjz5c+Rj8C9Hh/
	 seRyt5qtmv0UPrFqhBDHGSjgMggY9sR9Sb+17B3ZL7s2kFpIMaHb9OXsV/J+JYRLvSsWC
	 QGU80uY6IXV0hiejnJ34uIXAdgoKIB/1iY7Oi95USLwg3ZhWwJUhxm4CqRexV+7il/I3+
	 fSjyOQ5zyeoUTWy7VgWoW7Oqdmdo9lJuffbNYunoZHbr+TOalwIKf0RWQUstbqB8gg5rx
	 puB+67fiqnIFaywxotP+wvVqq3wjziKJ/iKWqBvjRnTaEDd6Ma5nA0e+rgkCdW9J1Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JbZ3S8qc;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C7D4606A698
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 12:07:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C7D4606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JbZ3S8qc
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so121183025e9.1
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 04:07:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795954068; x=1796558868; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5y6wtZ0Pu1uy/rS3sJlDQ6apHQp6jSoxxizK2BXfzXA=;
        b=JbZ3S8qcmZBIG0C2V0Kp0hGsG1eZ5j4mNEYxAH1tdZAAtjsw3iq3j+P7Xf+a0Rl/aB
         TH8jaMMbGfb2wdsUxeVd/D/n8Iw/4aGBwR2LQhmj0pvkMW4uZwwC/bxOqjmv9vmogUGp
         oUt7eQSoU9OueXr3QZXo/B8Bb1zG0GEnwRDS7r4CkBzqvbQ7ByjmdjslhTgjdebsByQD
         NRfd+pse9QSsLgz6/G4+m7fYMflITe1gM40nPhbotyvkCBqrUobtjD1EnHAcy6/oiyPT
         St3gObiHWr4+g7VDG+xSLyWkz5Ua6c2NwgAJsL52GOPLNXiBt4VzukSr1Ge5H89r/rAO
         wiXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795954068; x=1796558868;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5y6wtZ0Pu1uy/rS3sJlDQ6apHQp6jSoxxizK2BXfzXA=;
        b=PbjMj6V5Ty604+PPaVxQKS7rJWnIXv+sE/RQou4n+OujQA4LHyNkRXlCduXZBuMeDj
         LhGQIU/eNbUTcekYCDW3M/snNfJVQisyR2y6Rmda+NZzFofLuBVID5fTCERN8jinyZCt
         mBTbFiuEnK/fQF+vLJqxXUSsFAJf7Ej6Ml1Vjc/FnksVqEf2i6PFgBVaaTtNlVc9Md9g
         VqtGCxOmwRIdjQN8ua7JxBwPnRyX1u3g2VZPC/7ufsyrFRPVu2uUicxjKDFKX9SPEowW
         tIyuopaSku9t3Q7tiEJSjI/jM+oonRHZtYzOha0yM/Klh4cKJR9k07mqGCxGpjMGuDSn
         JBaw==
X-Forwarded-Encrypted: i=1; AL+hErGbH55FO/xpbR56y+c9jJJIaMb8iKKA8oKALv+C8n1oP8BDVes/kxHByFI9/chv/9huIraGWLtdSl6fE6CZdA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/wZbVc9/aSN33rKkgudxH7FhECM/H07A1eVdKyLrPJ2xrf9I9G
	O3kmnYgPAF3pxWyEeBN1VbHvdbbmkFWHI1IPu++e7g3cERXNQPZfpT8f
X-Gm-Gg: AZFdTZeYM7TdRVjiX7lpJGRuUIJYKRqdR25WwH4cvE7DPLNaXk2DvasXLInCdHQ1CAm
	2Ggtn15C4uPq8tAeIE5/gthsc6RJiOaL6fuumYtUN+FAAdAESzNUX6PkN9BZJ4cTIYVV+wg9bHh
	2aWR0/GGK0H8h/7FA9SnIoGhIjLVh0XGJi+gzt1ACeUTQ4QJd1VZbXTOZ6XAhtHVuHsD3F294A/
	sFiNP5Cqc64Q+l1BSMBb21fBJJCilB4zhc3jXOZhJrrne4Ek1FUZ/UffC8SlC0u0IFSE1xy+wxD
	aDE2GqE5gpvy9cIl41V+Xmmc9MwwxnJ2xZYHWOSXz5QzRVWAOzojU662BT6xxQ5/Mi9Eg5vp+o2
	hsfbv8etvhZJNmNWSeoE5JTBIo3EKtrFpbL/RgDqLD6K67X/3yUlr8sVweLAA7Y4QqNtKpWzzrO
	mijcaxj7FxwkSHSiCznAu7gRe26VrhG+RWpuBOCkRrw7qrjxn5Z+Dp/lvC3rPKLPuBB1yeJclrj
	u56LEOncSJPJfodoDUGFoo5aHqemGmpg4fpuKPXlh+xaeEXBdkcYn9Mx4UrmNvSHaQvxp6Y3tmJ
	/1/g7bh1i914UUtRVaxPalZXQTlvpBNYD3Ek3ba8puLhlAvlpgCV2Nzuq3Tz5mIVIjEX3hTAa0+
	WaELCmiT0AJNmzHc5LGGG7XAjbk1HCTu1dB+w8nmJn549+WYolfx47RUudK8KCJ+NZjhEdPK1o6
	vh0LLOk3vfMkjz3jL9QA1GIyhfFmH1vpL7ab29C9L8ObKEJrL90LPt
X-Received: by 2002:a05:600c:e553:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bb94573c9amr400205805e9.2.1795954067753;
        Sun, 29 Nov 2026 04:07:47 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1080-8fd8-c252-0ba8.ipv6.o2.cz. [2a00:1028:8388:a84e:1080:8fd8:c252:ba8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906d6a13sm501661185e9.3.2026.11.29.04.07.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 04:07:47 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Zong-Zhe Yang <kevin_yang@realtek.com>,
	linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next 2/2] wifi: rtw89: allow AP mode on 6 GHz
Date: Sun, 29 Nov 2026 13:07:44 +0100
Message-ID: <20261129120744.88178-3-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129120744.88178-1-pepe.schlehofer@gmail.com>
References: <20261129120744.88178-1-pepe.schlehofer@gmail.com>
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

Since commit f6baa1d3d570 ("wifi: rtw89: process regulatory for 6 GHz
power type") rtw89 refuses to start an AP on 6 GHz. The 6 GHz power
type follows the AP that a station connects to, and nothing selects one
for an AP of its own.

mac80211 sets no power type for an AP. Read it from the HE operation
element of the beacon instead, as cfg80211 does for its regulatory
checks. Allow LPI and VLP when the AP starts, and refuse other power
types. Recalculate the 6 GHz power type when the AP starts, stops,
changes its beacon or leaves 6 GHz, and undo it when starting the AP
fails. If a later beacon has a power type that cannot be used, fall
back to the default power type.

Keep refusing a P2P GO on 6 GHz. rtw89 has no HE capabilities for P2P
interfaces, and 6 GHz needs HE.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 drivers/net/wireless/realtek/rtw89/core.h     |   1 +
 drivers/net/wireless/realtek/rtw89/mac80211.c | 119 ++++++++++++++++--
 drivers/net/wireless/realtek/rtw89/regd.c     |  10 +-
 3 files changed, 120 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/core.h b/drivers/net/wireless/realtek/rtw89/core.h
index 8425bd0b3b8..a46ba36abd9 100644
--- a/drivers/net/wireless/realtek/rtw89/core.h
+++ b/drivers/net/wireless/realtek/rtw89/core.h
@@ -4872,6 +4872,7 @@ struct rtw89_vif_link {
 	enum rtw89_chanctx_idx chanctx_idx;
 	enum rtw89_reg_6ghz_power reg_6ghz_power;
 	struct rtw89_reg_6ghz_tpe reg_6ghz_tpe;
+	enum ieee80211_ap_reg_power ap_reg_power;
 
 	u8 mac_id;
 	u8 port;
diff --git a/drivers/net/wireless/realtek/rtw89/mac80211.c b/drivers/net/wireless/realtek/rtw89/mac80211.c
index 98f4b5c98f6..44365cb7bb2 100644
--- a/drivers/net/wireless/realtek/rtw89/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw89/mac80211.c
@@ -150,6 +150,7 @@ static int __rtw89_ops_add_iface_link(struct rtw89_dev *rtwdev,
 	rtwvif_link->chanctx_assigned = false;
 	rtwvif_link->chanctx_idx = RTW89_CHANCTX_0;
 	rtwvif_link->reg_6ghz_power = RTW89_REG_6GHZ_POWER_DFLT;
+	rtwvif_link->ap_reg_power = IEEE80211_REG_UNSET_AP;
 	rtwvif_link->rand_tsf_done = false;
 	rtwvif_link->detect_bcn_count = 0;
 	rtwvif_link->last_sync_bcn_tsf = 0;
@@ -771,6 +772,83 @@ static void rtw89_ops_vif_cfg_changed(struct ieee80211_hw *hw,
 	}
 }
 
+/* mac80211 sets no 6 GHz power type for an AP, read it from the beacon */
+static enum ieee80211_ap_reg_power
+rtw89_ap_6ghz_power_type(struct rtw89_dev *rtwdev,
+			 struct rtw89_vif_link *rtwvif_link)
+{
+	const size_t ies_offset = offsetof(struct ieee80211_mgmt, u.beacon.variable);
+	enum ieee80211_ap_reg_power power_type = IEEE80211_REG_UNSET_AP;
+	struct ieee80211_vif *vif = rtwvif_link_to_vif(rtwvif_link);
+	const struct ieee80211_he_6ghz_oper *he_6ghz_oper;
+	const struct ieee80211_he_operation *he_oper;
+	const struct element *elem;
+	struct sk_buff *skb;
+
+	skb = ieee80211_beacon_get_template(rtwdev->hw, vif, NULL,
+					    rtwvif_link->link_id);
+	if (!skb)
+		return IEEE80211_REG_UNSET_AP;
+
+	if (skb->len < ies_offset)
+		goto out;
+
+	elem = cfg80211_find_ext_elem(WLAN_EID_EXT_HE_OPERATION,
+				      skb->data + ies_offset,
+				      skb->len - ies_offset);
+	if (!elem || elem->datalen < sizeof(*he_oper) + 1 ||
+	    elem->datalen < ieee80211_he_oper_size(elem->data + 1))
+		goto out;
+
+	he_oper = (const void *)&elem->data[1];
+	he_6ghz_oper = ieee80211_he_6ghz_oper(he_oper);
+	if (!he_6ghz_oper)
+		goto out;
+
+	power_type = cfg80211_6ghz_power_type(he_6ghz_oper->control, 0);
+
+	/* only LPI and VLP are supported for an AP */
+	if (power_type != IEEE80211_REG_LPI_AP &&
+	    power_type != IEEE80211_REG_VLP_AP)
+		power_type = IEEE80211_REG_UNSET_AP;
+
+out:
+	dev_kfree_skb_any(skb);
+	return power_type;
+}
+
+static void rtw89_ap_6ghz_power_update(struct rtw89_dev *rtwdev,
+				       struct rtw89_vif_link *rtwvif_link)
+{
+	struct ieee80211_vif *vif = rtwvif_link_to_vif(rtwvif_link);
+	enum ieee80211_ap_reg_power power_type;
+	const struct rtw89_chan *chan;
+
+	if (vif->type != NL80211_IFTYPE_AP || vif->p2p)
+		return;
+
+	chan = rtw89_chan_get(rtwdev, rtwvif_link->chanctx_idx);
+	if (chan->band_type != RTW89_BAND_6G) {
+		/* the AP may have left 6 GHz with a channel switch */
+		if (rtwvif_link->ap_reg_power != IEEE80211_REG_UNSET_AP) {
+			rtwvif_link->ap_reg_power = IEEE80211_REG_UNSET_AP;
+			rtw89_reg_6ghz_recalc(rtwdev, rtwvif_link, false);
+		}
+		return;
+	}
+
+	power_type = rtw89_ap_6ghz_power_type(rtwdev, rtwvif_link);
+	if (power_type == rtwvif_link->ap_reg_power)
+		return;
+
+	rtwvif_link->ap_reg_power = power_type;
+	if (rtw89_reg_6ghz_recalc(rtwdev, rtwvif_link, true)) {
+		/* fall back to the default power type, retry on the next beacon */
+		rtwvif_link->ap_reg_power = IEEE80211_REG_UNSET_AP;
+		rtw89_reg_6ghz_recalc(rtwdev, rtwvif_link, false);
+	}
+}
+
 static void rtw89_ops_link_info_changed(struct ieee80211_hw *hw,
 					struct ieee80211_vif *vif,
 					struct ieee80211_bss_conf *conf,
@@ -799,8 +877,10 @@ static void rtw89_ops_link_info_changed(struct ieee80211_hw *hw,
 		WRITE_ONCE(rtwvif_link->sync_bcn_tsf, 0);
 	}
 
-	if (changed & BSS_CHANGED_BEACON)
+	if (changed & BSS_CHANGED_BEACON) {
+		rtw89_ap_6ghz_power_update(rtwdev, rtwvif_link);
 		rtw89_chip_h2c_update_beacon(rtwdev, rtwvif_link);
+	}
 
 	if (changed & BSS_CHANGED_ERP_SLOT)
 		rtw89_conf_tx(rtwdev, rtwvif_link);
@@ -841,43 +921,56 @@ static int rtw89_ops_start_ap(struct ieee80211_hw *hw,
 		return -ENOLINK;
 	}
 
+	rtwvif_link->ap_reg_power = IEEE80211_REG_UNSET_AP;
+
 	chan = rtw89_chan_get(rtwdev, rtwvif_link->chanctx_idx);
-	if (chan->band_type == RTW89_BAND_6G)
-		return -EOPNOTSUPP;
+	if (chan->band_type == RTW89_BAND_6G) {
+		if (vif->p2p)
+			return -EOPNOTSUPP;
+
+		rtwvif_link->ap_reg_power = rtw89_ap_6ghz_power_type(rtwdev, rtwvif_link);
+		if (rtwvif_link->ap_reg_power == IEEE80211_REG_UNSET_AP)
+			return -EOPNOTSUPP;
+	}
 
 	if (rtwdev->scanning)
 		rtw89_hw_scan_abort(rtwdev, rtwdev->scan_info.scanning_vif);
 
+	/* must do rtw89_reg_6ghz_recalc() before rfk channel */
+	ret = rtw89_reg_6ghz_recalc(rtwdev, rtwvif_link, true);
+	if (ret)
+		goto err;
+
 	ether_addr_copy(rtwvif_link->bssid, link_conf->bssid);
 	rtw89_cam_bssid_changed(rtwdev, rtwvif_link);
 	ret = rtw89_mac_port_update(rtwdev, rtwvif_link);
 	if (ret) {
 		rtw89_warn(rtwdev, "failed to update mac port\n");
-		return ret;
+		goto err;
 	}
 
 	ret = rtw89_chip_h2c_assoc_cmac_tbl(rtwdev, rtwvif_link, NULL);
 	if (ret) {
 		rtw89_warn(rtwdev, "failed to send h2c cmac table\n");
-		return ret;
+		goto err;
 	}
 
 	ret = rtw89_fw_h2c_role_maintain(rtwdev, rtwvif_link, NULL, RTW89_ROLE_TYPE_CHANGE);
 	if (ret) {
 		rtw89_warn(rtwdev, "failed to send h2c role info\n");
-		return ret;
+		goto err;
 	}
 
 	ret = rtw89_fw_h2c_join_info(rtwdev, rtwvif_link, NULL, true);
 	if (ret) {
 		rtw89_warn(rtwdev, "failed to send h2c join info\n");
-		return ret;
+		goto err;
 	}
 
 	ret = rtw89_fw_h2c_cam(rtwdev, rtwvif_link, NULL, NULL, RTW89_ROLE_TYPE_CHANGE);
 	if (ret) {
 		rtw89_warn(rtwdev, "failed to send h2c cam\n");
-		return ret;
+		goto err;
 	}
 
 	rtw89_chip_rfk_channel(rtwdev, rtwvif_link);
@@ -885,12 +978,17 @@ static int rtw89_ops_start_ap(struct ieee80211_hw *hw,
 	if (RTW89_CHK_FW_FEATURE(NOTIFY_AP_INFO, &rtwdev->fw)) {
 		ret = rtw89_fw_h2c_ap_info_refcount(rtwdev, true);
 		if (ret)
-			return ret;
+			goto err;
 	}
 
 	rtw89_queue_chanctx_work(rtwdev);
 
 	return 0;
+
+err:
+	rtwvif_link->ap_reg_power = IEEE80211_REG_UNSET_AP;
+	rtw89_reg_6ghz_recalc(rtwdev, rtwvif_link, false);
+	return ret;
 }
 
 static
@@ -917,6 +1015,9 @@ void rtw89_ops_stop_ap(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 	rtw89_mac_stop_ap(rtwdev, rtwvif_link);
 	rtw89_chip_h2c_assoc_cmac_tbl(rtwdev, rtwvif_link, NULL);
 	rtw89_fw_h2c_join_info(rtwdev, rtwvif_link, NULL, true);
+
+	rtwvif_link->ap_reg_power = IEEE80211_REG_UNSET_AP;
+	rtw89_reg_6ghz_recalc(rtwdev, rtwvif_link, false);
 }
 
 static int rtw89_ops_set_tim(struct ieee80211_hw *hw, struct ieee80211_sta *sta,
diff --git a/drivers/net/wireless/realtek/rtw89/regd.c b/drivers/net/wireless/realtek/rtw89/regd.c
index 017e6a2b4b0..a88e14a031c 100644
--- a/drivers/net/wireless/realtek/rtw89/regd.c
+++ b/drivers/net/wireless/realtek/rtw89/regd.c
@@ -1392,9 +1392,11 @@ static int rtw89_reg_6ghz_power_recalc(struct rtw89_dev *rtwdev,
 				       unsigned int *changed)
 {
 	struct rtw89_regulatory_info *regulatory = &rtwdev->regulatory;
+	struct ieee80211_vif *vif = rtwvif_link_to_vif(rtwvif_link);
 	const struct rtw89_regd *regd = regulatory->regd;
 	bool blocked[NUM_OF_RTW89_REG_6GHZ_POWER] = {};
 	u8 index = rtw89_regd_get_index(rtwdev, regd);
+	enum ieee80211_ap_reg_power power_type;
 	struct ieee80211_bss_conf *bss_conf;
 	bool dflt = false;
 
@@ -1407,7 +1409,13 @@ static int rtw89_reg_6ghz_power_recalc(struct rtw89_dev *rtwdev,
 	bss_conf = rtw89_vif_rcu_dereference_link(rtwvif_link, true);
 
 	if (active) {
-		switch (bss_conf->power_type) {
+		/* an AP uses the power type that rtw89 read from its beacon */
+		if (vif->type == NL80211_IFTYPE_AP)
+			power_type = rtwvif_link->ap_reg_power;
+		else
+			power_type = bss_conf->power_type;
+
+		switch (power_type) {
 		case IEEE80211_REG_VLP_AP:
 			rtwvif_link->reg_6ghz_power = RTW89_REG_6GHZ_POWER_VLP;
 			break;
-- 
2.54.0 (Apple Git-157)

