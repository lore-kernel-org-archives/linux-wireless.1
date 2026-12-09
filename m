Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830110;
	b=husfsiSgKrClH1yD18rV8qbswbo+uJFDBTIOt859IR7k2Jcy4sy4Q+yu3381pzyLDilK
	 Z8cFx7X7gIZ5K+bNe1O/Pr/nW0d+xDOrtf8jnYrnDPOGB/lsavipv2ZvUff1aBmL91DjP
	 1D2ZcVJK3+ZD1QQScS8a53mipDTB5qLD6f6DGrin5+UDMomLd0fWQubBI/7YsGXtJUNJY
	 5vRuGbQxvksUFxUguyeJk0ZMz3Vgu0wPtCfJEPrEj0TzhaGIrmLAlsL+IevhZmSQMS+Co
	 SUL7y+HmHNMGk6el7XFV0Gt0VJSu28+4dTOb7ErgH1KqjvnE5KFdJgrzBLDAfx6XKfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PJOfL/ymvF0iPFyj8Kn8hdvJHFw79+mSEx2j1MzsNPI=;
	b=Up1e2SzlfPUMm/zf9waLgd0dyKyTiE34NOxs54PLIN2PNvwYiSy3O5LhUBQ5rM3WrCNW
	 a7ptyhaq0DfIzOr9vL0wtJ52htXnjK1fQ10DSSiNctP8DwhXICzM/+RT8Ye001OG80DmO
	 frFLgmUXidui0mQ93dujNdK+IY1WBKItTZTM5rEEyGFerlU3ySE+6IjGKTpJg+nC/A60f
	 Tf09iL/lGoX/ZNE2VykJQyQGc4vX8e+f0SMLHgbQ+K2EMqpl2+8vEQw0PIWnTPO6AW4Ok
	 mX7bBB8+b0ZdxGF/vniyX1BGJCHKoCC1hgudPAgB0yQvueRvxMTceIDFeqierzRqcIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEYGQNSP;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A37C5606A687
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 15:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A37C5606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEYGQNSP
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo884409f8f.0
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 07:28:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830105; x=1797434905; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PJOfL/ymvF0iPFyj8Kn8hdvJHFw79+mSEx2j1MzsNPI=;
        b=UEYGQNSPyfp/v/9m97jtmpt+sUTAOFn5XbthsSH/B89FZHCrwxur7aX6kJqvWz6Dbq
         RE2Aeo/PI5QQOUtt02NPmRLwNz+Moi3GH5ajcoD3KvF/EvrzUzMee5usfnJIkYwGhK5n
         /KjIji9iwIho1/YZmXgHenHeELDGQb3CqsMpm1b/uRohbalC7GJpQUlw6u4BCRAesx7X
         iiqeWBYnOKe4CoUBR0lyPkmI9LCOkXua1RPFwmnm/UGqA/lrVvBnBBWZEGffC26fU2Xw
         sFup7kwSpwLEV3PfBt8eMIskCD6TOHICzjYoSIfgYeR4igvZY6OO6n+uN83V/O+4md9+
         Gqig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830105; x=1797434905;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PJOfL/ymvF0iPFyj8Kn8hdvJHFw79+mSEx2j1MzsNPI=;
        b=Q2T770FwKEbMOmw5Mq7BqGjqcTwwibrqCpEsim8FZPC8eMS/aYDpbeHa4Yh2cdbZp/
         qMFH6TQ1PxDXgPaj+J0VgfwcJ6UL4vR5E4DxE6CyW+IM4fu8hxtB2OkzH4kuBCScpu68
         /KZvUaoM7hHehgumUqBhteQG/crPuBgmGXYbWFRFQ5STw/mZQf84WtpZimcjibZhXAOh
         sYtc/Pw7rSD7RoRz50N2mkK3jfWUWsU7d5bxFwcSa34I8x0bs9MIDyzjgkVieqyJTbhW
         XyXxWeELZGpxyrjGZ0WmUrMGK25cGq0Uv9dhNclztjbUAg5JjWX9786HLCKc64wFKoAW
         tKNQ==
X-Forwarded-Encrypted: i=1; AL+hErHA8SYKHoyH0y7aO5Ax1kjdxDQQAJAUU3lTlSY2jUVng0YQ0GcRB/Thf9vuIghSL6Empd0/L3eX9NLVGqCyVA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHqfdUIREYi9ARh/ndycfoGva+Vz6Z3AFcLx7UyO1bA+UWu9Yi3
	owbc7dXrN1eT6erSTerEIyuH2vbeqmAYYixD+B+V7zI3/ZYj6vATdAjGpZeniYwe4M4=
X-Gm-Gg: AZFdTZcium96QTj6lNdHyCC8gkU6yYmOfwld2Lwdf/WC94pJW/vRwJ4lq98TgDHZp0f
	TZuups1YXqmH4/tIdr2CrnmIx1hZpzxW9Acvrto/ePtg8Qzqgl2zL6/529btAO81OvL+tsk6O2T
	9Uu9elWJP3FOUkk6mdmNS1bAMTSvYiX/kM+6lvnpM29MrSmyvmae3R2vCc0D0SdwPjq889K1+SX
	BlFa7eVJL3IGvNyR6sq6UAr89Tn1RIDBVzvd4a94w7FVs5zRTU4dBsuGtb5aCxNcDeM1r2iyHxj
	Cv3dcWRXE5Y2I3fq6sCa5DXtMyeP4ZlWdUecNazDe83cH8D57e2rL3bZIjAOOKebl3XEGsbqW6F
	5eVRhBG1HYbaGQymBsKyapX97K6Ooo3odK6ElFdVE4hz14venkdKmck7myqGTZB2pVLurm4GcyR
	c0TGGopLEGFRXRnVLe93dqz7iWq9TkI1mbo47DT9ZXk+KsENMjD1LgDFZ917zI8/DDlKO22pBkZ
	ajPPQC+oJ3EJ0o11uGH3441h07wrS6vHsr2ao71PcSNbTrutVTosPYCQiAXeiPj5M6Ery5Gtor+
	zC0OMhD4gcptlsdj0QvKj2nrJTpM0liHCHkJcIx911OzLgRKdOl3JFk69vkpmIMX+wXz2r3UsK7
	De/bBBtOyAnL23aAY1UxwQDfzqb4Qoq/mhkwbIne4LOjacg==
X-Received: by 2002:a05:6000:461c:b0:4ce:6b61:1405 with SMTP id ffacd0b85a97d-4dd7a539dedmr13586682f8f.1.1796830104973;
        Wed, 09 Dec 2026 07:28:24 -0800 (PST)
Received: from localhost.localdomain ([196.150.128.42])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm7143686f8f.17.2026.12.09.07.28.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 07:28:24 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Zong-Zhe Yang <kevin_yang@realtek.com>,
	linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next v4 3/3] wifi: rtw89: allow AP mode on 6 GHz
Date: Wed,  9 Dec 2026 17:28:12 +0200
Message-ID: <20261209152812.61713-4-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209152812.61713-1-pepe.schlehofer@gmail.com>
References: <20261209152812.61713-1-pepe.schlehofer@gmail.com>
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
v4:
- store the result of the recalc at BSS_CHANGED_BEACON in ret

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

 drivers/net/wireless/realtek/rtw89/mac80211.c | 27 ++++++--
 drivers/net/wireless/realtek/rtw89/regd.c     | 68 ++++++++++++++++++-
 2 files changed, 87 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/mac80211.c b/drivers/net/wireless/realtek/rtw89/mac80211.c
index 801ed6be8d5..aea06272b10 100644
--- a/drivers/net/wireless/realtek/rtw89/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw89/mac80211.c
@@ -779,6 +779,7 @@ static void rtw89_ops_link_info_changed(struct ieee80211_hw *hw,
 	struct rtw89_dev *rtwdev = hw->priv;
 	struct rtw89_vif *rtwvif = vif_to_rtwvif(vif);
 	struct rtw89_vif_link *rtwvif_link;
+	int ret;
 
 	lockdep_assert_wiphy(hw->wiphy);
 
@@ -799,8 +800,14 @@ static void rtw89_ops_link_info_changed(struct ieee80211_hw *hw,
 		WRITE_ONCE(rtwvif_link->sync_bcn_tsf, 0);
 	}
 
-	if (changed & BSS_CHANGED_BEACON)
+	if (changed & BSS_CHANGED_BEACON) {
+		/* a beacon update cannot be refused, fall back to the default power type */
+		ret = rtw89_reg_6ghz_recalc(rtwdev, rtwvif_link, true);
+		if (ret)
+			rtw89_reg_6ghz_recalc(rtwdev, rtwvif_link, false);
+
 		rtw89_chip_h2c_update_beacon(rtwdev, rtwvif_link);
+	}
 
 	if (changed & BSS_CHANGED_ERP_SLOT)
 		rtw89_conf_tx(rtwdev, rtwvif_link);
@@ -828,7 +835,6 @@ static int rtw89_ops_start_ap(struct ieee80211_hw *hw,
 	struct rtw89_dev *rtwdev = hw->priv;
 	struct rtw89_vif *rtwvif = vif_to_rtwvif(vif);
 	struct rtw89_vif_link *rtwvif_link;
-	const struct rtw89_chan *chan;
 	int ret = 0;
 
 	lockdep_assert_wiphy(hw->wiphy);
@@ -841,10 +847,6 @@ static int rtw89_ops_start_ap(struct ieee80211_hw *hw,
 		return -ENOLINK;
 	}
 
-	chan = rtw89_chan_get(rtwdev, rtwvif_link->chanctx_idx);
-	if (chan->band_type == RTW89_BAND_6G)
-		return -EOPNOTSUPP;
-
 	if (rtwdev->scanning)
 		rtw89_hw_scan_abort(rtwdev, rtwdev->scan_info.scanning_vif);
 
@@ -880,17 +882,26 @@ static int rtw89_ops_start_ap(struct ieee80211_hw *hw,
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
@@ -917,6 +928,8 @@ void rtw89_ops_stop_ap(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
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

