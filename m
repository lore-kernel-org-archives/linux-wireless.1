Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296290;
	b=Ys6ZeEsfDUj5oW4H86f+2DhcGZA6amo52dPFWmPkhJlHdbdm/OO/CGEao0HKmlhvoXQH
	 yVvBXchD3y994iXYaPZB6+9U/DxJoB9FkLORJg8WEKZjUyAnkBott/FdQnzHbHUBXbV3j
	 SS6DEuzYn+cqR3PSJPcP+amQhixz8WSq9E6pFBYq1ri08nKOe78B8cGtP+sM/NdjC3fMm
	 PyD1exBxUJKLyBdWMh/YD/ZsseAfT1Eo2uDDSCVWxpyIq3fm6NNoz39NhSTXkFFay2Z1d
	 UqrYmRO+WSQX0QLDiof+IVQiQo3MgR232xknld4Ccsvzx8UXHmAi2u26vrwjo0YN3hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WND3AA78VrNhVLcoS4eh/ZatFTvaWqcA4iYUiqOhk7k=;
	b=vELRGuWOfnldvgN5/f/GC5hjjmyR5pPwBaJDnROZB7y+j40gLZAHGeQGTKqjIRJAT0Dc
	 LRiJI2C8Ls+G84BN+ltwRi7HVtN0bJm0qGXDB5FGyw8A/pHZG5Pc3f9lzL9GUnSiesImd
	 B5Vlf/ZPKCYg+9aQHYkFhyvfj8eSzTYZcqC5xCeXjKr4jYl3a9wPlxHSPOnEaAqApmsgJ
	 LW+DZGYNYJDCvND3HFdoKMZMtWh9A7VYlpLMoRZytbRqRakx+VsZrXRZ+2AUmXprRa1aA
	 kQAkZZDziKomHNki320oAF6+SzPuUaga2m+jg/7KTxutBXCJ8l7wuLS+Jla8k0RabHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ak3iWPu7;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C80606A681
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 11:11:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87C80606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ak3iWPu7
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so93061005e9.0
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 03:11:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296289; x=1796901089; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WND3AA78VrNhVLcoS4eh/ZatFTvaWqcA4iYUiqOhk7k=;
        b=ak3iWPu7hKpjmlXcNf1b6ccoxc5M8f/MqQYY3A/FBvD3MSj1H7RDMeDREjhl8aX1VM
         IoLWg59sxOxsI1AcALxSJqbDaInJvEtVuiwpMb0J/7rGSo1MQ4aYWCGHcT0zXVtnqyVt
         tb/K1ECs91RkBSZnRCqvsu+wvP9AYcnUXlmXpC3E/hSjziF/LdA953dtdRtrQzSPE4sU
         bAmMyMuguWG9AREuU3Gc3NJr4ovujTZdNDQ3qxsyz9tA2W3FFH49UWcSTZE+ontDM4hv
         lvQS1mnvqGn1qGZ14LzHKKAyASn9hHLFi6pM+6iFIKbpKMCn9pcIRbPFtwocQnXBKTtg
         9wng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296289; x=1796901089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WND3AA78VrNhVLcoS4eh/ZatFTvaWqcA4iYUiqOhk7k=;
        b=2PIiqsneQ6qzMZ0zrCLLEVSGJRieFWLgmXShoZZIr5ytxBOzF3msYk7q/5D0pFOnBP
         K/ST390fbHFzADPL2mXLzsjswRkIeGbmJRL6OaKc8Mfczd3qidAdiJfcWXFCbepH8Rw0
         fd2o/XcyQGu598lmfXrGSNXZwta9HTLaA6FjCCX+0w/SKEBqFp8kKzWWryBSofqVd7MB
         4W//O0ERASd+S/qPK1HKtx6poogzAlz/H7pd60ZT5Xc4VgmjRBK1chfaZQGkXcP+zI06
         zgPBw5hlBIxzf+32nTM97PvNxxDm+XVyXEa8LbfB8QLHPOOoQnEQL34GxXKP+DOwjpXk
         X7Zw==
X-Forwarded-Encrypted: i=1; AL+hErHYxnMXzZqxqt5uWxb3LDRfZDFsUiwA+BsdBBIwEbKKRduSMju4u/7bUOw4U0FDB4NiXe8obWKt1fT9bo9LOQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8AUQs6UBJ6Ev4shE9jJl2PfXXK303EkQHfhx3W+8sv7816+obZ
	7s4j48/d2EfjQjHcpsG0whHjk2lTtalFytvfoHinwVPmc+lB5Wf0XJaB
X-Gm-Gg: AZFdTZdbMJnWoij5Qg58w6X0J2PCMEDir24H0e0QXGe1jjA2iz/XRwjvPey1/H+yebL
	WVrWm9JrsUgGG+x0R+dMN49ER5rrnShTBo3HOIZpuerJXISYYQsVmvdcnTWsCJ5xj+cTIcSvgxR
	TO3wKSzw55bNDyMt29D9sODxDtUPP79KBqRciHhkNDNI6xWgYyQAFDqmo4MgUiY6wL7YB6ePBIT
	txNHwq/qEdVSXElVbN1gR/LmOPnrz++Xp3uRDkXJhv8bVrhzSQITksEaN6Uplf2tEnjupeph9rx
	ERTaL4DcGNBM/qZ+cgBD17D9hQV6VaPQ3JL/HMPKryzlyeHDMhO6yXuD4biS6kG3uEdvGucK4I2
	Tak4IywOQrYiwzTKAwV6LfNDdcBrK1/3JpbtOSU5M7UPMafbFtG2IwPMEZMB1IZ11WxOoJCdIN8
	oItLBYRfeaSFscjw2ovLJRjeKGkyWOlXmx6ZEW0ParhpmDhDC/SpV+ReEcD+XiLuekXtux4CwAH
	Hk6fxX0Nhj9oCeRMZJmTdHZZdse7xj6RKWP2lZuO+ubQZqQV4UG9Se6ffgss4qSRjtSrORnVYvi
	3XuPlCyrH5BpGXn9yBh9lciB5Xf/WGolXhhKYPY8smBEAUIXZ1GhraYqALfqgU5MtO6Fx/4hCdw
	Lsfk3TD/Qa28PcTeaLZTSayjRWGdRGjyzrWXiDSDA2JH5fKoDJLU7SoJ5Zv6gEqA/5H6w4msMcc
	oEgDS9FaKTrf+48TD4tE5CEmrrMXvULmRye6hNR1qsU4RR5/cR6lJhpw==
X-Received: by 2002:a05:600c:3b84:b0:4bb:6f45:2a6d with SMTP id 5b1f17b1804b1-4bb888074bbmr1012352035e9.12.1796296288767;
        Thu, 03 Dec 2026 03:11:28 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-44ee-992b-710c-ec8e.ipv6.o2.cz. [2a00:1028:8388:a84e:44ee:992b:710c:ec8e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff50723sm101339595e9.0.2026.12.03.03.11.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 03:11:28 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Zong-Zhe Yang <kevin_yang@realtek.com>,
	linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next v2 3/3] wifi: rtw89: allow AP mode on 6 GHz
Date: Thu,  3 Dec 2026 12:11:23 +0100
Message-ID: <20261203111123.62650-4-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261203111123.62650-1-pepe.schlehofer@gmail.com>
References: <20261203111123.62650-1-pepe.schlehofer@gmail.com>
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

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
v2:
- reuse reg_6ghz_power, drop ap_reg_power
- read the AP power type in rtw89_reg_6ghz_power_recalc() and handle
  the AP in a sub-function of rtw89_reg_6ghz_recalc(), so mac80211.c
  only calls rtw89_reg_6ghz_recalc()
- return an error from the beacon parser when there is no usable power
  type. reg_6ghz_power cannot mark that case, because
  RTW89_REG_6GHZ_POWER_DFLT equals VLP
- drop the P2P GO check, patch 2 gives a GO its HE capabilities

 drivers/net/wireless/realtek/rtw89/mac80211.c |  32 +++---
 drivers/net/wireless/realtek/rtw89/regd.c     | 101 +++++++++++++++++-
 2 files changed, 116 insertions(+), 17 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/mac80211.c b/drivers/net/wireless/realtek/rtw89/mac80211.c
index 98f4b5c98f6..58746776522 100644
--- a/drivers/net/wireless/realtek/rtw89/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw89/mac80211.c
@@ -799,8 +799,10 @@ static void rtw89_ops_link_info_changed(struct ieee80211_hw *hw,
 		WRITE_ONCE(rtwvif_link->sync_bcn_tsf, 0);
 	}
 
-	if (changed & BSS_CHANGED_BEACON)
+	if (changed & BSS_CHANGED_BEACON) {
+		rtw89_reg_6ghz_recalc(rtwdev, rtwvif_link, true);
 		rtw89_chip_h2c_update_beacon(rtwdev, rtwvif_link);
+	}
 
 	if (changed & BSS_CHANGED_ERP_SLOT)
 		rtw89_conf_tx(rtwdev, rtwvif_link);
@@ -828,7 +830,6 @@ static int rtw89_ops_start_ap(struct ieee80211_hw *hw,
 	struct rtw89_dev *rtwdev = hw->priv;
 	struct rtw89_vif *rtwvif = vif_to_rtwvif(vif);
 	struct rtw89_vif_link *rtwvif_link;
-	const struct rtw89_chan *chan;
 	int ret = 0;
 
 	lockdep_assert_wiphy(hw->wiphy);
@@ -841,43 +842,44 @@ static int rtw89_ops_start_ap(struct ieee80211_hw *hw,
 		return -ENOLINK;
 	}
 
-	chan = rtw89_chan_get(rtwdev, rtwvif_link->chanctx_idx);
-	if (chan->band_type == RTW89_BAND_6G)
-		return -EOPNOTSUPP;
-
 	if (rtwdev->scanning)
 		rtw89_hw_scan_abort(rtwdev, rtwdev->scan_info.scanning_vif);
 
+	/* must do rtw89_reg_6ghz_recalc() before rfk channel */
+	ret = rtw89_reg_6ghz_recalc(rtwdev, rtwvif_link, true);
+	if (ret)
+		return ret;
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
@@ -885,12 +887,16 @@ static int rtw89_ops_start_ap(struct ieee80211_hw *hw,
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
+	rtw89_reg_6ghz_recalc(rtwdev, rtwvif_link, false);
+	return ret;
 }
 
 static
@@ -917,6 +923,8 @@ void rtw89_ops_stop_ap(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 	rtw89_mac_stop_ap(rtwdev, rtwvif_link);
 	rtw89_chip_h2c_assoc_cmac_tbl(rtwdev, rtwvif_link, NULL);
 	rtw89_fw_h2c_join_info(rtwdev, rtwvif_link, NULL, true);
+
+	rtw89_reg_6ghz_recalc(rtwdev, rtwvif_link, false);
 }
 
 static int rtw89_ops_set_tim(struct ieee80211_hw *hw, struct ieee80211_sta *sta,
diff --git a/drivers/net/wireless/realtek/rtw89/regd.c b/drivers/net/wireless/realtek/rtw89/regd.c
index 82cf78cfc64..107a7872e68 100644
--- a/drivers/net/wireless/realtek/rtw89/regd.c
+++ b/drivers/net/wireless/realtek/rtw89/regd.c
@@ -1381,16 +1381,73 @@ static bool __rtw89_reg_6ghz_power_recalc(struct rtw89_dev *rtwdev)
 	return true;
 }
 
+/* mac80211 sets no 6 GHz power type for an AP, read it from the beacon */
+static int rtw89_reg_6ghz_ap_power_type(struct rtw89_dev *rtwdev,
+					struct rtw89_vif_link *rtwvif_link,
+					enum ieee80211_ap_reg_power *power_type)
+{
+	const size_t ies_offset = offsetof(struct ieee80211_mgmt, u.beacon.variable);
+	struct ieee80211_vif *vif = rtwvif_link_to_vif(rtwvif_link);
+	const struct ieee80211_he_6ghz_oper *he_6ghz_oper;
+	const struct ieee80211_he_operation *he_oper;
+	enum ieee80211_ap_reg_power type;
+	const struct rtw89_chan *chan;
+	const struct element *elem;
+	struct sk_buff *skb;
+	int ret = -EOPNOTSUPP;
+
+	*power_type = IEEE80211_REG_UNSET_AP;
+
+	chan = rtw89_chan_get(rtwdev, rtwvif_link->chanctx_idx);
+	if (chan->band_type != RTW89_BAND_6G)
+		return 0;
+
+	skb = ieee80211_beacon_get_template(rtwdev->hw, vif, NULL,
+					    rtwvif_link->link_id);
+	if (!skb)
+		return ret;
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
+	type = cfg80211_6ghz_power_type(he_6ghz_oper->control, 0);
+
+	/* only LPI and VLP are supported for an AP */
+	if (type == IEEE80211_REG_LPI_AP || type == IEEE80211_REG_VLP_AP) {
+		*power_type = type;
+		ret = 0;
+	}
+
+out:
+	dev_kfree_skb_any(skb);
+	return ret;
+}
+
 static int rtw89_reg_6ghz_power_recalc(struct rtw89_dev *rtwdev,
 				       struct rtw89_vif_link *rtwvif_link, bool active,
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
+	int ret = 0;
 
 	if (index == RTW89_REGD_MAX_COUNTRY_NUM ||
 	    test_bit(index, regulatory->block_6ghz_vlp))
@@ -1401,7 +1458,13 @@ static int rtw89_reg_6ghz_power_recalc(struct rtw89_dev *rtwdev,
 	bss_conf = rtw89_vif_rcu_dereference_link(rtwvif_link, true);
 
 	if (active) {
-		switch (bss_conf->power_type) {
+		if (vif->type == NL80211_IFTYPE_AP)
+			ret = rtw89_reg_6ghz_ap_power_type(rtwdev, rtwvif_link,
+							   &power_type);
+		else
+			power_type = bss_conf->power_type;
+
+		switch (power_type) {
 		case IEEE80211_REG_VLP_AP:
 			rtwvif_link->reg_6ghz_power = RTW89_REG_6GHZ_POWER_VLP;
 			break;
@@ -1423,6 +1486,9 @@ static int rtw89_reg_6ghz_power_recalc(struct rtw89_dev *rtwdev,
 
 	rcu_read_unlock();
 
+	if (ret)
+		return ret;
+
 	if (!dflt && blocked[rtwvif_link->reg_6ghz_power]) {
 		rtw89_debug(rtwdev, RTW89_DBG_REGD,
 			    "%c%c 6 GHz power type-%u is blocked by policy\n",
@@ -1435,14 +1501,12 @@ static int rtw89_reg_6ghz_power_recalc(struct rtw89_dev *rtwdev,
 	return 0;
 }
 
-int rtw89_reg_6ghz_recalc(struct rtw89_dev *rtwdev, struct rtw89_vif_link *rtwvif_link,
-			  bool active)
+static int __rtw89_reg_6ghz_recalc(struct rtw89_dev *rtwdev,
+				   struct rtw89_vif_link *rtwvif_link, bool active)
 {
 	unsigned int changed = 0;
 	int ret;
 
-	lockdep_assert_wiphy(rtwdev->hw->wiphy);
-
 	/* The result of reg_6ghz_tpe may depend on reg_6ghz_power type,
 	 * so must do reg_6ghz_tpe_recalc() after reg_6ghz_power_recalc().
 	 */
@@ -1460,3 +1524,30 @@ int rtw89_reg_6ghz_recalc(struct rtw89_dev *rtwdev, struct rtw89_vif_link *rtwvi
 
 	return 0;
 }
+
+static int rtw89_reg_6ghz_recalc_ap(struct rtw89_dev *rtwdev,
+				    struct rtw89_vif_link *rtwvif_link, bool active)
+{
+	int ret;
+
+	ret = __rtw89_reg_6ghz_recalc(rtwdev, rtwvif_link, active);
+
+	/* a later beacon cannot be refused, fall back to the default power type */
+	if (ret && active)
+		__rtw89_reg_6ghz_recalc(rtwdev, rtwvif_link, false);
+
+	return ret;
+}
+
+int rtw89_reg_6ghz_recalc(struct rtw89_dev *rtwdev, struct rtw89_vif_link *rtwvif_link,
+			  bool active)
+{
+	struct ieee80211_vif *vif = rtwvif_link_to_vif(rtwvif_link);
+
+	lockdep_assert_wiphy(rtwdev->hw->wiphy);
+
+	if (vif->type == NL80211_IFTYPE_AP)
+		return rtw89_reg_6ghz_recalc_ap(rtwdev, rtwvif_link, active);
+
+	return __rtw89_reg_6ghz_recalc(rtwdev, rtwvif_link, active);
+}
-- 
2.54.0 (Apple Git-157)

