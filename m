Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398289;
	b=RUX0ki0yjGcamU/zLZxrA+JGC8UeYnRWSMTOmYkT9KuTj0wYTJ5b7uXYT9oD3KbtjF3T
	 bhgqQQzT/wMXKtKNAN109zJRooik/A5LhdGiSxxhj+vNZ0hlYbRsr40V6ntT9q+LoFfi/
	 CkM8Zj4VL9eRciqqPAkRXVJbP4Q7wbfBAjUvGRq5JGFaaclQXqWxDGmYK0bhaaub/WnLp
	 LAwlPQh2RccILBhabqKPGyJ/FX06tQnhHflskfkJmTLILgDt7qYX81VADkp+vFq7YyOey
	 2A9EIvdzmzThteJCL5qvXDZwsI/BGMfgy2pVcHPNQ4Y0+BWU8HXta3JspG/lt43BhUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I/J4/THUP+6H1VX1iGeNyin6mNA0M+me+ShNGV7vMJs=;
	b=uhi+vJ24QRj7To3qSkQFvEAp60NpziDGhFvTmnUQwIRCnG58Q/XtvxJlI2tayzHUuA/v
	 0bvFPHjxzBS3cmAIUAJN/YzLxJ6AWi2tbtfaiIRMZF4Mm2nq41AlloTMuc3vdXtrUhKI9
	 +RqZwU0XToILvAoodq0cO2cLmKfA/oL9UkbLNTxFcHXSKoMvK0YVhAqL421FmvlQcpA+H
	 A2FjkRM01Q0EekjXoDGJzvL94iH5Le6KFnsqo4Cuwb1oeogocezBZNFnlWpulH6vjcXEF
	 /rZI+Os6vgB9Be3PrBrWDuVWbmzSRTXJqH9MmRyNMakrvz9HqdXQvDtbdWKoDBIwuDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kghk988Q;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA9E606A68F
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 15:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CA9E606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kghk988Q
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so659905f8f.2
        for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 07:31:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398284; x=1797003084; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I/J4/THUP+6H1VX1iGeNyin6mNA0M+me+ShNGV7vMJs=;
        b=Kghk988QOrtV27L/Sfc4ou18+Mk2vXrI5CsOSCVM2UXOv4X4+CrBpl3yjUtz1U1aqU
         KO/IA81DUsqWC1Ef6ON5XXH5Tx9ydYzm/ZbQZyD2/nvq+2+FkjP5XhnWQ3F9ne8w/yeF
         /32KZBdjYG4i36+/WcTt+IpdyHLitjqTcs8JqlabgbixJMHVCAkQNLG+XoTTekplJCOT
         QNBZ00H1P25cmvl0xTMuizb4emAM6y1qqSkcf5obDx9nM+MYsJTlm3i2BhU9ByNw/IIc
         KD4n/VOPTbFCquq1UbVFAIwCyai778mm7DK0wtfjNrBi2ejQ/Gr6KP/8BNXbnzd+eo3V
         fkuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398284; x=1797003084;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I/J4/THUP+6H1VX1iGeNyin6mNA0M+me+ShNGV7vMJs=;
        b=nbYfDI3Z3AAb9tKKreBNOdZzbT4uhLx6ht7TA2mSq8OimYjZYagnGH/N5HurzAPWnZ
         Un9jIUDz9WQxrarKhs/olcRxvD2n5yW7UEtS1BW3F+WE3N0iRssEvrYk/mhJW4Fs+GN6
         mv/rFlgzHaY96qzt/AK7b0/92nlMukbRl6ishOprnzqjBiWHW+LhhJKCXwfw0+f91GFh
         ILauCvcX2VSviD5WSEBDbC8CX5uchDAnuYMa/81lu29qFL9t1JfFYuWex7TP402qFz8R
         Y/QV1li5r1ZN7rsptLoDODoiutzaU0uU36WxHMjMGOWbOq0zEtWmxush86//hY+8qR6J
         /blQ==
X-Forwarded-Encrypted: i=1; AL+hErGZ4B2K2CUzRKGM+Xik3VoHxsg8mhkqM9as1uMJdquxyUOcenQQOftP96xQhrdcA4BL0mqqidC9g8iA/sF8hQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uESHItnjqorCDcu/Fqgo4wNJmipCbWC0SejkB9GZKvbd6N9dSMh
	HtPWFX8cTFPWlUozoM7ayn+0icLVoOlGUeayJCvFXGe8Y/Gh+Lc3LE9D
X-Gm-Gg: AZFdTZeDyn2So80HbHCl20ogo0ZB67RrpukAAi3aBntASCBngtPTE0OGRjtGAnap/xq
	Ukta3XxlX9u5EvdyyuqE2UxLHC8TrtnrUHq+M4IOsObZb81ZJYjq/N2Lo88z3EBICwrRx2RPa4j
	4QhPoWzotkMF1tA6MScmFd3fqerJ1+oPgjxnK/j7UfXC5+c3mbHXoVIbHl9RCYNYrfBqgCg5k5N
	rZ4HzRpBBr/8NW4qxcNeCrS7TX7acPVkzFWiVFS8QBIG6guu9O5tMGLGuz+dP5roVRyaMW+iew4
	eAYmNpAAjX3zXlABKm25+c2sGU+ryrY/wep7eBiEMZtuNKIY9lvo5xnblbUzqXJ58Y9igwgKX7Y
	CXqSGGAMuVdB1ARJR0u5LzmxCtV6FxdY7f8JO6meMQxCcaCP3aTF4v33w5U/QjYrNxyYNp5p/yP
	WElgCV/b0kDXPD45Mn6H9whzrdDqkuy3qc5Er+Cx4wkvZ1F0UtxIseGu2OjYVXHod7DEsj8Xdl1
	DmPPovxxRWzIaj5UQ97FDg1VZOt879gmViloB+Vh16P3MK35ers1UvNIWM/yTNqRq596PPXJ5i+
	5SEXDRDSR1pgbbTajoM5XsS4wPSb737iJjXTdp3YH/5OnDYIEcsibcEKGtdZ8vT8RE6MASSXdpb
	EytP5cnYvFU3d/MPSRqvkUdwldfGht0RJU7gq8vh1k6A7fDphgUznh54BK3/FN8lAO/tcEb4hOI
	VvZuytUJubyu5xhPSH6x11xmekRKQI36yS03qyepFXUIIIDsJzSwU=
X-Received: by 2002:a05:6000:29c8:b0:4a7:518f:bebc with SMTP id ffacd0b85a97d-4d1e909b455mr3438809f8f.25.1796398284157;
        Fri, 04 Dec 2026 07:31:24 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-5dff-fe31-007f-f85b.ipv6.o2.cz. [2a00:1028:8388:a84e:5dff:fe31:7f:f85b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d76sm5839634f8f.23.2026.12.04.07.31.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 07:31:23 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Zong-Zhe Yang <kevin_yang@realtek.com>,
	linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next v3 3/3] wifi: rtw89: allow AP mode on 6 GHz
Date: Fri,  4 Dec 2026 16:31:21 +0100
Message-ID: <20261204153121.55841-4-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204153121.55841-1-pepe.schlehofer@gmail.com>
References: <20261204153121.55841-1-pepe.schlehofer@gmail.com>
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
v3:
- do the 6 GHz recalc in start_ap right before rfk channel. A failed
  recalc and the errors before it return directly.
- fall back to the default power type at BSS_CHANGED_BEACON, which
  drops rtw89_reg_6ghz_recalc_ap() and the __rtw89_reg_6ghz_recalc()
  split

v2:
- reuse reg_6ghz_power, drop ap_reg_power
- read the AP power type in rtw89_reg_6ghz_power_recalc() and handle
  the AP in a sub-function of rtw89_reg_6ghz_recalc(), so mac80211.c
  only calls rtw89_reg_6ghz_recalc()
- return an error from the beacon parser when there is no usable power
  type. reg_6ghz_power cannot mark that case, because
  RTW89_REG_6GHZ_POWER_DFLT equals VLP
- drop the P2P GO check, patch 2 gives a GO its HE capabilities

 drivers/net/wireless/realtek/rtw89/mac80211.c | 25 +++++--
 drivers/net/wireless/realtek/rtw89/regd.c     | 68 ++++++++++++++++++-
 2 files changed, 85 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/mac80211.c b/drivers/net/wireless/realtek/rtw89/mac80211.c
index 98f4b5c98f6..5ddd912577d 100644
--- a/drivers/net/wireless/realtek/rtw89/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw89/mac80211.c
@@ -799,8 +799,13 @@ static void rtw89_ops_link_info_changed(struct ieee80211_hw *hw,
 		WRITE_ONCE(rtwvif_link->sync_bcn_tsf, 0);
 	}
 
-	if (changed & BSS_CHANGED_BEACON)
+	if (changed & BSS_CHANGED_BEACON) {
+		/* a beacon update cannot be refused, fall back to the default power type */
+		if (rtw89_reg_6ghz_recalc(rtwdev, rtwvif_link, true))
+			rtw89_reg_6ghz_recalc(rtwdev, rtwvif_link, false);
+
 		rtw89_chip_h2c_update_beacon(rtwdev, rtwvif_link);
+	}
 
 	if (changed & BSS_CHANGED_ERP_SLOT)
 		rtw89_conf_tx(rtwdev, rtwvif_link);
@@ -828,7 +833,6 @@ static int rtw89_ops_start_ap(struct ieee80211_hw *hw,
 	struct rtw89_dev *rtwdev = hw->priv;
 	struct rtw89_vif *rtwvif = vif_to_rtwvif(vif);
 	struct rtw89_vif_link *rtwvif_link;
-	const struct rtw89_chan *chan;
 	int ret = 0;
 
 	lockdep_assert_wiphy(hw->wiphy);
@@ -841,10 +845,6 @@ static int rtw89_ops_start_ap(struct ieee80211_hw *hw,
 		return -ENOLINK;
 	}
 
-	chan = rtw89_chan_get(rtwdev, rtwvif_link->chanctx_idx);
-	if (chan->band_type == RTW89_BAND_6G)
-		return -EOPNOTSUPP;
-
 	if (rtwdev->scanning)
 		rtw89_hw_scan_abort(rtwdev, rtwdev->scan_info.scanning_vif);
 
@@ -880,17 +880,26 @@ static int rtw89_ops_start_ap(struct ieee80211_hw *hw,
 		return ret;
 	}
 
+	/* must do rtw89_reg_6ghz_recalc() before rfk channel */
+	ret = rtw89_reg_6ghz_recalc(rtwdev, rtwvif_link, true);
+	if (ret)
+		return ret;
+
 	rtw89_chip_rfk_channel(rtwdev, rtwvif_link);
 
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
@@ -917,6 +926,8 @@ void rtw89_ops_stop_ap(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 	rtw89_mac_stop_ap(rtwdev, rtwvif_link);
 	rtw89_chip_h2c_assoc_cmac_tbl(rtwdev, rtwvif_link, NULL);
 	rtw89_fw_h2c_join_info(rtwdev, rtwvif_link, NULL, true);
+
+	rtw89_reg_6ghz_recalc(rtwdev, rtwvif_link, false);
 }
 
 static int rtw89_ops_set_tim(struct ieee80211_hw *hw, struct ieee80211_sta *sta,
diff --git a/drivers/net/wireless/realtek/rtw89/regd.c b/drivers/net/wireless/realtek/rtw89/regd.c
index 82cf78cfc64..dfc827f9802 100644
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
-- 
2.54.0 (Apple Git-157)

