Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861803;
	b=LTS0y/HkVXe5vCgCFKOuUs0c4Z/+X11xyt6sYKMNuSwRc9B35TK6tSjNbXdkoJi53+sZ
	 wbbulVoGVxA11LcdxI8VepC5yE4SS2+a+ktGCXjA9vOwr8ACmgjYeHlcPyYCK2GlvbyA+
	 dsjbLYuEH6lZPS9GKvagljjI3Z9zBVbeYEkcOx7vB/riViEPYpPPfGKVAsbe1kTDS6kDk
	 MiwH6GU1pYGYu5ORzVgooE7QykowlUmZ0fmCaD63XacZDvlq4qjthJI9RFpbDx126zosa
	 SsCFU/e7a3KliDZW7MrALpQJiNsHqk3ofaloZP8rmO3WQjLIs/JqyAz5fv/GAgGU7SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nMOo+97cyxYYbD0aG9S5Q/yIjR1hc4mnuR5BJvF5ORc=;
	b=gXMIgW+WiawabsPhXuA3sOcDqJor3zocTQtOMWokbHSvudpajp4StZDoqM3rwLXHLKM/
	 FfY+5JHMrBk+FP1sHry9aMxaTXWEr5A+cejFFEh9V85qOKxlhXFeFn9gT1GR89PhEzA4y
	 zzmVVdNpgTfkkXot/AF8lDFRTxN3PNRLUSDrFwjB4XEaWfTqXWM4m5g1LRS97NSSWhrpF
	 xencQl8ocRiwWZElniRs6dPc4HdNhQF0bjgyo0rCxeUvnwIzv34G7bxP/7PW1vFRxQ1mi
	 VbPmjVjZqa5VcbT7ZaARMO0Z5BLELd0BqZ4gKHvdCaNCkhLF/eT8k+RRJYosRKpCt4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s6xb8QK3;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54069606A681
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 00:16:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54069606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s6xb8QK3
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3282db206d3so141956eec.0
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 16:16:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861802; x=1797466602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nMOo+97cyxYYbD0aG9S5Q/yIjR1hc4mnuR5BJvF5ORc=;
        b=s6xb8QK3NlC3eNYhwQBL5ncICQlwGhsFImxExMCjzGdGU98eB6GJTggeXRts3chAi7
         MkRCx2T/ba7hNAUILrKRlfVZe5RdDkIC3z8cSM2vdgrpeKrbgM937QirFIveuGifdKQi
         mx7uZo2yGP4Mxs5G8kKuv5C3lEYCwOL0mStlCWLTC/cbtmrvRIOk7jb4dCg9CnWtd7CW
         B6HHxbmcZIK28eQVQNcxYIkyDHj6HkCNVgIRmk1dUpCVrYpJyS8lmwphInN+PACxSO89
         hiSA8Q0a9c1Z9lLl8cRkHtzDcL+o+2zt+OpyvVUI8e0WXDagwNrZW8ORuZRJ0WttSniV
         3I2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861802; x=1797466602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nMOo+97cyxYYbD0aG9S5Q/yIjR1hc4mnuR5BJvF5ORc=;
        b=tBkhRip34hloq7QVIC3IBpwQeoIipJ8J7P8jGwa42suMgGvAnzuyi/JN7i2QXfYRht
         xCyvXbDnKgcc3CoxF2fYlSsJKddyHk9ekUCC6rjba3MXEJupKYwxNPjqXd74Pqm05jvS
         u4wWjk+SzEoHb6CQSypV2PciEGZ6VtQ+93cs2DNBPmHcVEmmb+mG2dBpaM7cQeWHfjrz
         JFFw2QmZk/or/IvVWw1C25dgbPA5I9+waZy+EOmSNIFk4E+qyCL+YJV1p+o6mkBlKT9G
         477I+KqGaUtK1fmQdWW5121XhFZNaSSuzJUqLZEA2s37C9OKujtoJL8GYsMX3txEns78
         xhWQ==
X-Forwarded-Encrypted: i=1; AL+hErHDCZ2GTeSPW78tlbTPT2U2463dM3/p7+kdGgiVYom129HTYKXlrFv0xuOAQXt4CwLmtoTDdKCXRWfJL1bbkg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEq820EOyInIBx30w0UiqfgCN+qa6mhTHloI+Bs3WnLz3PdSpnY
	uxHUVlj6qAbt2QIx6/p/zPR+9u/JOneiJAtyf8IgWTib2cXdMv0391me
X-Gm-Gg: AZFdTZeCCbARkTUG2JFKAS0CzUZQOn+zTYIc1cBPHLlV0CITcXEWnQhcD32cs9uCBIM
	c6M7n0wAMNlib9AVpCKt3k09JqUG0KNno3Ef0TvM0UvJwAhYtq7z2dk41PFLBCjwdpJIEuOotJb
	LsbEQzsTQ2E+oxs8yBwuhe7ME5knOg/0aB7AwvluCIHoLKK2gdL53YxYb9C6Qzp47tzUOJqYMMf
	r+5npAEVorAvHGTuxN8LtB38PcnKjGgWStxiTOx75BOLmE9teGUHlo1Bw/5/Mg7tlDQ7kGQt+7/
	TmQsITNrQqF1LeCoifJUGtJz42UTyo+W/ISoUYjqYmwwt0iw1FiBDY8HEU2MizhYUm7o7/Pm5z7
	71C4fOAmOtAGWHkGcpAuQ8Q2pyCs8ntkYS6gyFqW5CMd5/u6QfZY1cWUB4eCbFI/MdIr68xr0M7
	0jJjivnGOD2buIDkyebm6S7JUPT791mVroHRsIcXeOoBMeNswjHSrdhWE+d4S1x0/Jwdj2T8CWR
	HUt2oKBL98Y20wArTwoQITkn7Rf2gSHEJkTafsrqB+Ll6xKKjryUQaOFcH8y+Oox/67pegV7YKV
	0hx5kHD+0b9Mj07FGcT7tajHDyT2LwodXdfJJ0VhgvCy86vhlzc3gF3n29absdIsCtndF0FHMuc
	wjHob3kSdgvG9qXU38ayKVdtadJ5Ho1qlLaudzuAwM+hgNDJZUWEQ1VsPXk1fqWwBRx9L/jNSJQ
	3WZY8er5LjXD5V+xgOc1cpHG0=
X-Received: by 2002:a05:7301:1f0d:b0:386:3817:354e with SMTP id 5a478bee46e88-389bc3199a0mr5676641eec.9.1796861802327;
        Wed, 09 Dec 2026 16:16:42 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:41 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v1 2/9] wifi: mt76: mt76x02: report TKIP MIC failures
Date: Wed,  9 Dec 2026 16:16:12 -0800
Message-ID: <20261210001619.110708-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210001619.110708-1-rosenp@gmail.com>
References: <20261210001619.110708-1-rosenp@gmail.com>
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

mt76x02_mac_process_rx() ignores the TKIP MIC error bit of the RX
descriptor, unlike mt7603, mt7615 and later. Report it with
RX_FLAG_MMIC_ERROR.

That needs two more changes. The ICV and MIC error bits form a two bit
cipher error code, and with both set it means that no valid key was
found, not a MIC failure, so report a MIC failure only when the MIC
error bit is set alone. And mt76x02_set_key() ignores key removal, so
the hardware key slots keep the last key programmed into them. When a
later key with the same index falls back to software crypto (CCMP-256,
GCMP, a group key in USB AP mode, ...), the hardware still decrypts the
received frames with the old key. With a stale TKIP group key, the
broadcast frames of the next network then come in with the MIC error bit
set, and two of those would start TKIP countermeasures: the client
disconnects and ignores the AP for 60 seconds, on a network that doesn't
use TKIP at all. Clear the hardware slot when a key falls back to
software crypto.

On an MT7612U client of an RT3070 AP, after a WPA2 network with a TKIP
group key, no MIC failures are reported on CCMP-256, GCMP and GCMP-256
networks, and the client mode shared key mode register is cleared when
the software key is installed. As a client of a b43 AP, no MIC failures
were reported either, over WPA2 networks with TKIP, TKIP group,
CCMP-256, GCMP, GCMP-256 and CCMP keys in turn.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Fixes: 7bc04215a66b ("mt76: add driver code for MT76x2e")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 .../net/wireless/mediatek/mt76/mt76x02_mac.c  |  7 +++
 .../net/wireless/mediatek/mt76/mt76x02_util.c | 49 +++++++++++++++++--
 2 files changed, 52 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
index 2a9b51c8e251..c25c4616f1cb 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
@@ -809,6 +809,13 @@ int mt76x02_mac_process_rx(struct mt76x02_dev *dev, struct sk_buff *skb,
 		status->flag |= RX_FLAG_IV_STRIPPED;
 	}
 
+	/*
+	 * ICVERR and MICERR form a two bit cipher error code, where both bits
+	 * set means that no valid key was found, not a MIC failure.
+	 */
+	if ((rxinfo & (MT_RXINFO_ICVERR | MT_RXINFO_MICERR)) == MT_RXINFO_MICERR)
+		status->flag |= RX_FLAG_MMIC_ERROR;
+
 	/*
 	 * Frames with a bad FCS only come in with FIF_FCSFAIL, for monitor
 	 * interfaces. Keep them away from the station and its block ack
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_util.c b/drivers/net/wireless/mediatek/mt76/mt76x02_util.c
index e5d9d1bc9415..52dc596343a1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_util.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_util.c
@@ -403,6 +403,41 @@ int mt76x02_ampdu_action(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 }
 EXPORT_SYMBOL_GPL(mt76x02_ampdu_action);
 
+/*
+ * Key removal is ignored (see below), so the hardware slot a key falls back
+ * to software for can still hold an older key with the same index. Clear it,
+ * or the hardware keeps decrypting the frames of the software key with the
+ * stale one and flags them as decryption errors.
+ */
+static void mt76x02_clear_hw_key(struct mt76x02_dev *dev,
+				 struct ieee80211_vif *vif,
+				 struct ieee80211_sta *sta,
+				 struct ieee80211_key_conf *key)
+{
+	struct mt76x02_vif *mvif = (struct mt76x02_vif *)vif->drv_priv;
+	struct mt76x02_sta *msta;
+	struct mt76_wcid *wcid;
+
+	/* management frame protection keys have no hardware slot */
+	if (key->keyidx > 3)
+		return;
+
+	if (sta) {
+		msta = (struct mt76x02_sta *)sta->drv_priv;
+		msta->wcid.hw_key_idx = -1;
+		mt76x02_mac_wcid_set_key(dev, msta->wcid.idx, NULL);
+		return;
+	}
+
+	/* don't clear a group key that is still in use at another index */
+	wcid = &mvif->group_wcid;
+	if (wcid->hw_key_idx == (u8)-1 || wcid->hw_key_idx == key->keyidx) {
+		wcid->hw_key_idx = -1;
+		mt76x02_mac_wcid_set_key(dev, wcid->idx, NULL);
+	}
+	mt76x02_mac_shared_key_setup(dev, mvif->idx, key->keyidx, NULL);
+}
+
 int mt76x02_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 		    struct ieee80211_vif *vif, struct ieee80211_sta *sta,
 		    struct ieee80211_key_conf *key)
@@ -422,7 +457,7 @@ int mt76x02_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 	case WLAN_CIPHER_SUITE_CCMP:
 		break;
 	default:
-		return -EOPNOTSUPP;
+		goto sw_crypto;
 	}
 
 	/*
@@ -434,7 +469,7 @@ int mt76x02_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 	    (key->cipher == WLAN_CIPHER_SUITE_TKIP ||
 	     key->cipher == WLAN_CIPHER_SUITE_CCMP) &&
 	    !(key->flags & IEEE80211_KEY_FLAG_PAIRWISE))
-		return -EOPNOTSUPP;
+		goto sw_crypto;
 
 	/*
 	 * In USB AP mode, broadcast/multicast frames are setup in beacon
@@ -444,11 +479,11 @@ int mt76x02_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 	if (mt76_is_usb(&dev->mt76) &&
 	    vif->type == NL80211_IFTYPE_AP &&
 	    !(key->flags & IEEE80211_KEY_FLAG_PAIRWISE))
-		return -EOPNOTSUPP;
+		goto sw_crypto;
 
 	/* MT76x0 GTK offloading does not work with more than one VIF */
 	if (is_mt76x0(dev) && !(key->flags & IEEE80211_KEY_FLAG_PAIRWISE))
-		return -EOPNOTSUPP;
+		goto sw_crypto;
 
 	msta = sta ? (struct mt76x02_sta *)sta->drv_priv : NULL;
 	wcid = msta ? &msta->wcid : &mvif->group_wcid;
@@ -481,6 +516,12 @@ int mt76x02_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 	}
 
 	return mt76x02_mac_wcid_set_key(dev, msta->wcid.idx, key);
+
+sw_crypto:
+	if (cmd == SET_KEY)
+		mt76x02_clear_hw_key(dev, vif, sta, key);
+
+	return -EOPNOTSUPP;
 }
 EXPORT_SYMBOL_GPL(mt76x02_set_key);
 
-- 
2.56.1

