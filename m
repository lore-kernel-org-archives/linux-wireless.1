Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008375;
	b=UwUQe5ZzcVnIzNjO/IqVPbbvTCT6lq9wN64oy7b+B2zjNoKZwenKsL5xV0ZwMvJTdSKJ
	 L6O+hbnh5ir13udV24CmD2TuxVbJ2yfcTmI43TPM1qZgZhngwKaVYqq28ctVjL5urKNpl
	 8m/MNfTXHtNpHAZp0s9w2mt2xPcbpnzS/d62QANl/Xa8Xoe8h+Mra7GKbR45/6O8IHCzA
	 UPnmf6C2QAW8TKmc+xPPpncrSJYeCOQvsTYN2A3JUtRANDPGByQw7LgiUeeiSIDLFNdYk
	 fqUgo+05ReqLlRJud0+ev8vNm6vbq471aQIipK5KIwEM2etOweh5W4UztBhFKO9wZUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N0Q3XvnUNWUtz70mQsWMoOCL7A4TZ3M25dts+WQHVPg=;
	b=CS9Fk5dl8z4boxIGSc4KPAyedUg10HAL8miX22xUnCMOjlN0E9hV2xopJ8GEZkFSG5oH
	 0MeroAsejPz12vhNxR3T183w6W3qejtUY6OWOHVKHnykf1PPtlFax+z82YEdVymyB5rd0
	 fR+DODCY1moV4MADMv1KuCbJ7mFf6aqoPlb+xeQZ+7p6IttA4miykealR4CHOVoJYxdGi
	 5q7zEmxAgYBjNtSDblNyd4jC+kZEQ7qd8I+uwhI515W4lenM/QbtfcAux6+ReZO0GTT5V
	 IOY1MadZPgEwm49mp18y/1/nQeBYou9oCzQXt0oD2Te1MtOiWHp324dPh/a0b3BKCxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pCmuaX4A;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1617606A33B
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 06:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1617606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pCmuaX4A
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c598e30a5a8so230217366b.2
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 22:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798008373; x=1798613173; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N0Q3XvnUNWUtz70mQsWMoOCL7A4TZ3M25dts+WQHVPg=;
        b=pCmuaX4A/Qhkp7AhjpzF7U2Yu8hAfbWrJCva49SATvy/oX3ddMaAumNqbhZ+maw4UK
         YoAbVTyYuzgZv3CVUXvVXlltzezIhcqmi8EfwNXdfnQNyC8oYgZfRRkoApGZN+N38x/J
         CvFVzFCY6leze4g8vUidpAci3VZi8Lq6Tu0lk0DpsxQwHhD7arK3qFt8TBdnbEkrDaJH
         MuM7svHbhtVvDOzNaRn1rIXwwr+geWNOZH3hnRucxK7li6g9x4+e57MIjB8OGczxmKBd
         suteZGsLb4FUok+WmNJzDxcCzh60MjpuMXIsSfBgqpmOl5rgRsYCfuOtHNZF4FHYY20h
         FaWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798008373; x=1798613173;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N0Q3XvnUNWUtz70mQsWMoOCL7A4TZ3M25dts+WQHVPg=;
        b=JPaiAWnAHN2jME8A1uPIrLW7tq3xyfk+MG0aXfQIp22Z0hKrSF6iLUXb9RP5vRtfgL
         bap2pcWEp96sexd1c2HY+Xo3/zbaNR/D9Lhja6nNWyeSRxjdefEShmgfsKc3qFrgy64E
         kCH+HhaXmuzsqoG5RbocrI64yiEKQ57R09uWyVolIvqBzVO2xnerj9MCqMdRvxjCfnar
         1SHXyF9CJtGWgSlsJEc9E6fMSn3RSjFSthQjKiqgYU6w8JnaITnwNZzvyJyntqkOwgUq
         JqUY6iRI+sAKY5Ac9pV8wiqhi0oVXKPJhW0wNTTx3lVIykJnqWSzgWrd0PAgYq/Ftagr
         4Qzg==
X-Gm-Message-State: AB4q+uElifcvNXHMwGuRy8rklK/yX+Ewq2tY9p/zyvNi5o5sk1fqS1Tw
	AnQVAlGFKdRZC4AYnDOwoc9xl0Sk3Kw3SL6yTaUlg+KHC//dHUOWGUaYJpQcCVVXsA==
X-Gm-Gg: AZFdTZffasgT/xt3MHBOva5SMya0fe6HOCopRu3GrvaZVhSf10467SXZIgiB5br2hP+
	FzNHlq3giEQkyJw0R9etF2P7DeHqg1Um8JreKpjDUo8jjsnZOzaoW3ZqxHdUeDMKc7fKStocOb2
	UCntbkmV/n9+rjSTCplWIFNigMtjrzqnmNGQHhlx1sM3BBhGVTSbnwtd0gwFgnMx8Y29gdT8NKA
	0OWhItbgT8MwZi40C63aH7urGoJv7qlVwEzR/AkVNjTKyWGM+0k9h6moKU6urSyCKeNjVehpXsi
	0QeJslJprZ2o5ABCPEVbb/XHNOC9d55nqMQQCJyGaRwLEfSQr7B+N3IRxDiiR3qVuwriqZQGXVN
	Sn9RYOSqAu1bfnrjk4oprsKEL/FccFciWEgYcaNMMU3BpBTax+W343ccddwH0C99o+DQtMkbPzu
	I6CyOJRF1NR8y1IvKfeKhODV6kbed+IXRcGjIMXCRnPFBbniUZaMkP4iJPWpe6QXvMs8StaUbDu
	LQyGPadNlkpYPI9wetA0TIY0WwtuPAx+r/jRn6xyuarU5hD6hMfEQH0ZW1uv55kLQL9NqtfBqli
	s1add7VTfy4APXqG8EOskSorJyVoA7M4oBNWrZ6akrbW/GZm7S50HWOAwKUFxru6RCd9X6IOauh
	e6HZytGihqgNvje42xTXdlmIIY/X2xMwH0o8qOY7uc2TWpurGVJiaGaAhUXbjTIzF0t193fash/
	WLb+901W8z2CKMCVXsntqHT4wt9aglfPOj1GnJvZCJlJNw1xf0DfAhWEcz6bWi+kFLhBmBspQ+f
	8rUi7t8BOzaWAJowNsFKNbP3byzZYRZGQiehrJ96QPFU7enQwbFJP4OtyhQbvJhquYrPQHgsjwo
	J32mkId3KqHXlikTcV3GMfb1lAJWo6Adpg==
X-Received: by 2002:a17:907:608c:b0:c55:8bbc:fb with SMTP id a640c23a62f3a-c59ea7f07bcmr325518566b.9.1798008373374;
        Tue, 22 Dec 2026 22:46:13 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a660d0asm303738766b.83.2026.12.22.22.46.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:46:12 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Alexander Wetzel <alexander@wetzel-home.de>
Subject: [PATCH wireless-next 3/4] wifi: mac80211: let drivers encrypt the group frames of AP_VLANs
Date: Wed, 23 Dec 2026 07:46:07 +0100
Message-ID: <fe1005a072beecb1a71c9d1fb9beb49b96b8ce97.1798007919.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798007919.git.julius@bairaktaris.de>
References: <cover.1798007919.git.julius@bairaktaris.de>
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

The GTK of an AP_VLAN interface never reaches the driver, as it could not
tell it from the one of the AP. The broadcast and multicast frames of
dynamic VLANs are encrypted in software, and take the 802.11 transmit
path, even where the hardware holds several group keys per BSS.

Add IEEE80211_HW_SUPPORTS_AP_VLAN_GTK for such drivers. set_key() then
gets these GTKs too, marked with IEEE80211_KEY_FLAG_AP_VLAN, and a frame
names its key in control.hw_key as any other frame does, so the driver
still needs to know nothing about the interface. With a key in the
driver, the frames can use the multicast encapsulation offload as well.

The driver may refuse a key, for example when it has no slot left; it is
then used in software as before. A frame of an AP_VLAN that has no key
reaches the driver without one, and must not get the key of the AP.
4-address interfaces are left out: their group frames go to one station,
with its pairwise key.

Multicast to one VLAN on an IPQ8074 access point (ath11k, four Cortex-A53,
CCMP with the crypto extensions, 54 Mbit/s basic rate, mean of three
runs), key in software and in hardware:

  frame size           1316 bytes        200 bytes
  cycles per frame     80.6k -> 68.6k    74.2k -> 61.0k
  CPU busy             4.9% -> 3.9%      6.3% -> 5.0%

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 include/net/mac80211.h | 12 ++++++++++++
 net/mac80211/debugfs.c |  1 +
 net/mac80211/key.c     | 15 ++++++++++++---
 net/mac80211/tx.c      | 29 +++++++++++++++++++++++------
 4 files changed, 48 insertions(+), 9 deletions(-)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index a825801fda50e..9c925c974407f 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -2398,6 +2398,9 @@ static inline bool lockdep_vif_wiphy_mutex_held(struct ieee80211_vif *vif)
  *	(set by mac80211 from the sta->spp_amsdu flag)
  * @IEEE80211_KEY_FLAG_CIP: This key is used for the Control Integrity
  *	Protocol, and is either a pairwise key or a CIGTK.
+ * @IEEE80211_KEY_FLAG_AP_VLAN: This key is the GTK of an AP_VLAN interface on
+ *	the given AP interface (set by mac80211, only with
+ *	%IEEE80211_HW_SUPPORTS_AP_VLAN_GTK).
  */
 enum ieee80211_key_flags {
 	IEEE80211_KEY_FLAG_GENERATE_IV_MGMT	= BIT(0),
@@ -2413,6 +2416,7 @@ enum ieee80211_key_flags {
 	IEEE80211_KEY_FLAG_GENERATE_MMIE	= BIT(10),
 	IEEE80211_KEY_FLAG_SPP_AMSDU		= BIT(11),
 	IEEE80211_KEY_FLAG_CIP			= BIT(12),
+	IEEE80211_KEY_FLAG_AP_VLAN		= BIT(13),
 };
 
 /**
@@ -3108,6 +3112,13 @@ struct ieee80211_txq {
  * @IEEE80211_HW_PER_STA_AP_GTK: Install GTKs to the AP STA entry instead
  *	of with %NULL sta.
  *
+ * @IEEE80211_HW_SUPPORTS_AP_VLAN_GTK: The driver takes the GTKs of AP_VLAN
+ *	interfaces, marked with %IEEE80211_KEY_FLAG_AP_VLAN, besides the ones
+ *	of the AP interface, and encrypts a group-addressed frame with the key
+ *	in its control.hw_key. It may refuse such a key, which is then used in
+ *	software. It must not encrypt a frame that comes without a key with
+ *	the GTK of the AP.
+ *
  * @NUM_IEEE80211_HW_FLAGS: number of hardware flags, used for sizing arrays
  */
 enum ieee80211_hw_flags {
@@ -3170,6 +3181,7 @@ enum ieee80211_hw_flags {
 	IEEE80211_HW_STRICT,
 	IEEE80211_HW_SUPPORTS_NDP_BLOCKACK,
 	IEEE80211_HW_PER_STA_AP_GTK,
+	IEEE80211_HW_SUPPORTS_AP_VLAN_GTK,
 
 	/* keep last, obviously */
 	NUM_IEEE80211_HW_FLAGS
diff --git a/net/mac80211/debugfs.c b/net/mac80211/debugfs.c
index 1a472e9d8cc90..081dc3a7f3b97 100644
--- a/net/mac80211/debugfs.c
+++ b/net/mac80211/debugfs.c
@@ -468,6 +468,7 @@ static const char *hw_flag_names[] = {
 	FLAG(STRICT),
 	FLAG(SUPPORTS_NDP_BLOCKACK),
 	FLAG(PER_STA_AP_GTK),
+	FLAG(SUPPORTS_AP_VLAN_GTK),
 #undef FLAG
 };
 
diff --git a/net/mac80211/key.c b/net/mac80211/key.c
index 56ebaa9d1b2e9..fd24a490e263b 100644
--- a/net/mac80211/key.c
+++ b/net/mac80211/key.c
@@ -189,11 +189,20 @@ static int ieee80211_key_enable_hw_accel(struct ieee80211_key *key)
 	if (sdata->vif.type == NL80211_IFTYPE_AP_VLAN) {
 		/*
 		 * The driver doesn't know anything about VLAN interfaces.
-		 * Hence, don't send GTKs for VLAN interfaces to the driver.
+		 * Hence, don't send GTKs for VLAN interfaces to the driver,
+		 * unless it can keep them apart from the ones of the AP. The
+		 * group frames of a 4-address VLAN use the PTK.
 		 */
 		if (!(key->conf.flags & IEEE80211_KEY_FLAG_PAIRWISE)) {
-			ret = 1;
-			goto out_unsupported;
+			if (!ieee80211_hw_check(&key->local->hw,
+						SUPPORTS_AP_VLAN_GTK) ||
+			    sdata->wdev.use_4addr ||
+			    key->conf.keyidx >= NUM_DEFAULT_KEYS) {
+				ret = 1;
+				goto out_unsupported;
+			}
+
+			key->conf.flags |= IEEE80211_KEY_FLAG_AP_VLAN;
 		}
 	}
 
diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index ed12ceb05b216..facc2042f3754 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -4779,6 +4779,11 @@ static bool __ieee80211_tx_8023(struct ieee80211_sub_if_data *sdata,
 
 	control.sta = pubsta;
 
+	if (sdata->vif.type == NL80211_IFTYPE_AP_VLAN)
+		sdata = container_of(sdata->bss,
+				     struct ieee80211_sub_if_data, u.ap);
+	info->control.vif = &sdata->vif;
+
 	drv_tx(local, &control, skb);
 
 	return true;
@@ -4810,6 +4815,7 @@ static void ieee80211_8023_xmit(struct ieee80211_sub_if_data *sdata,
 {
 	struct ieee80211_tx_info *info;
 	struct ieee80211_local *local = sdata->local;
+	struct ieee80211_vif *vif = &sdata->vif;
 	struct ieee80211_chanctx_conf *chanctx_conf;
 	struct tid_ampdu_tx *tid_tx = NULL;
 	struct sk_buff *seg, *next;
@@ -4866,7 +4872,9 @@ static void ieee80211_8023_xmit(struct ieee80211_sub_if_data *sdata,
 	}
 
 	info->flags |= IEEE80211_TX_CTL_HW_80211_ENCAP;
-	info->control.vif = &sdata->vif;
+
+	/* the key of a group frame is found by the AP_VLAN */
+	info->control.vif = sta ? &sdata->vif : vif;
 
 	if (key)
 		info->control.hw_key = &key->conf;
@@ -4898,11 +4906,20 @@ static bool ieee80211_check_mcast_offload(struct ieee80211_sub_if_data *sdata,
 {
 	struct ethhdr *ehdr = (struct ethhdr *)skb->data;
 
-	if ((ieee80211_vif_is_mld(&sdata->vif) &&
-	     (sdata->vif.type == NL80211_IFTYPE_AP &&
-	      !ieee80211_hw_check(&sdata->local->hw, MLO_MCAST_MULTI_LINK_TX))) ||
-	    (sdata->vif.type == NL80211_IFTYPE_AP_VLAN &&
-	     !sdata->wdev.use_4addr))
+	if (sdata->vif.type == NL80211_IFTYPE_AP_VLAN) {
+		if (sdata->wdev.use_4addr ||
+		    !ieee80211_hw_check(&sdata->local->hw, SUPPORTS_AP_VLAN_GTK))
+			return false;
+
+		sdata = container_of(sdata->bss, struct ieee80211_sub_if_data,
+				     u.ap);
+		if (ieee80211_vif_is_mld(&sdata->vif))
+			return false;
+	}
+
+	if (ieee80211_vif_is_mld(&sdata->vif) &&
+	    sdata->vif.type == NL80211_IFTYPE_AP &&
+	    !ieee80211_hw_check(&sdata->local->hw, MLO_MCAST_MULTI_LINK_TX))
 		return false;
 
 	if (!is_multicast_ether_addr(skb->data) ||
-- 
2.53.0

