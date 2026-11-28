Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795908728;
	b=iWMN6K/lWti1jzCFG8ahmKHrv9vv9BPs0OOsMnTY6iqWp4BcW2j33THbFg6qEru0Hb1r
	 MfLydvMxL1KD/GKdC04nzIw9d1olMB61wnBdPkgLv3nwCgYkAO8XDRWbxP0BGKqylqPWT
	 pmz1WVoc7ZwbHW41fY3ZIkBn5344Qo5/XGaaagnTiqSAMKO/2dSh7psiNMvhAc3S01cKY
	 kLlfRHxbdoOZNALiBHemvtkqU8Eg4pcVW58kiit8Aj8+UjwwtYfdyWUKgzAwRYnc5+Urj
	 0yaOIXG1Ofkt0mh5hStSmp5PZX7k7lIX+1MVDkNldjmCydCmUe/mGqbMCsdV65iI8OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795908728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0sJOIclZ9qDMkXfjnmZ5zUNtX2TuAoksMmtGZfqm8lo=;
	b=vY5m0Q851smMvdp5GK/e+75jxp0rWmmDuVa5I3Q70qAJ4a0i1LSwcHvjSDGGSjctHDt/
	 MDnrX/Vkve6WKNGdkbX4cQ4kg66ZiRTc3gRhNNJz/BroHMwk2GRGr2ESikb6aLm2L5poB
	 mM36xh7Rnk09hbSjnDH3A3wkCyOJZUT4QH7QDcxvichrA729LtVYubHxT8K4GWINJ2wNb
	 jHqCRHdsPtN1Sc6u4xAFnRW0VYkVwLeKgrmTuQaiRQ77NgnS4JKV/+p+5U5rg9ChbLB7G
	 t2iH9s9UiSgrNKypgpFmHu1fBAjo/5wnRM7k/JT827014TdP8oPk3ZXgeM1wcrmXucQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tXrvbCdj;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E55E3606A333
	for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 23:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E55E3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tXrvbCdj
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so5036439f8f.0
        for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 15:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795908726; x=1796513526; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0sJOIclZ9qDMkXfjnmZ5zUNtX2TuAoksMmtGZfqm8lo=;
        b=tXrvbCdjhhGr54G88EJquyM4WHyiRMPvBmULZq3zGwjTjE6tPdy4vWKduKA8fbm1AR
         k88910OIpLatUHTut/mOgMr1sQQvcJPn3qV+claKfot683HlGcK7JueoRAGURPXhQjo8
         dLgJbsL7DrazvQvsbgWGvOJJKZHiHpDbY7KitB4Xum2nplZUPpP/aIxPgWxgIP+K02cv
         mv6hyHHFo5j0sNOUuzzkfEI118vhbE7+6MuGss45jdP4NulhQkB5dshN0AgWkSt8tCWK
         mBqKSdkHECfeHSJt/YEhbuR8f1pktJwN6HQZEzoVioqwcLsxptSs/jCi+46xSeoZE/rC
         1Oyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795908726; x=1796513526;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0sJOIclZ9qDMkXfjnmZ5zUNtX2TuAoksMmtGZfqm8lo=;
        b=Sp9w+u4J4WNWwcuetwk6P2It5etS3i/vssYYhn/dnKvDlDxR0qNQr6edrr662+Yvv9
         TiK21nY2SUTChziMxX7+lyN1fKzXzpx4xjrQVwtNvW/B3W8xi7+GtBvw2NC19WOQNhhT
         hgHioAFf62veUb5css6FIrayi3WAjTSxZxSnoRi3CiYG3xx53FR0fZ8b1tkDWhHSj2kr
         tcCO6JxC4oXM6dEh5EA+8GGSc9sEvPl8HwUc02aXqmztxLxj04BVIDDWS3xK3uzwRhHu
         lCBqE/qqnOjc/zK1dQyl6PyYVzDtEJ0/ju6RZXNciM0njFs0tSp8IdSHrTIu2xTwQCxY
         qVHA==
X-Forwarded-Encrypted: i=1; AL+hErFw1PxTwnCsHPfTrRvSTyEMgdGYEPVfHhdJ6e5LbTrBAenjKsn5Y/167vitk4IYBsMualsdzmQcBLLsV3UAkg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/I0DdqyGg4hwXOyK4TtaY7pGXhQPzsVJNL13rfCAH1Xu3m6p4A
	pmfsUnaUZYOfYUAZXpS+B+MfVhUt/cHnydNK2FnVepw3+2qLpyj0SKmh
X-Gm-Gg: AZFdTZeBNrOnKuzJT8IT/Ztki8KkPWcAMVqiijcYNlkdkENSxj9+BTBiR0kuAVhfmed
	7bFO5CtDn4m+1UEITCAq0uTavPAL83i1Un4eOH08bbcvFnl8ToMVyV6QkyfupPl34cvAbedQSh1
	4iN39Ws0T45rqcXj92VZsEULm7SWwv6iKSYBZNZNRWdiUAbsAbtwNPRIb5vyFFcSzjvqqxPWoSA
	GtVKBsMsC+swQBgaVC1c+TsOHKokbT4MgtcTgRfrgOdOXewxWU7BGAbCvv3PviJieK2GGs91pGk
	pFcSBoDY8jxpBqDC6zQ0RXP0/6RvfpJE2RLwrCeH9TpZzjecQk2kiogWyw+ap4ecAM7zlCv5A7d
	BE35pel7y/HXvKR9kmIoM+sI1CyaGrd10rMDKsZe23cvnlfGaxhb7IfK1sidX95WKNacagbvXqy
	A13MoW4giHxON+SXTmhmKPUuH3S2Kqt4woZJMU6u0umqzyazkoyQwT7ECzQXefBTHvy42jg6z4J
	sLNXI26gJcctD5JhvypkTLoC4XDdEghbfZGL1cI3hDIPHIhWRnZldR6eDYO2VG3WvWItFht/8sU
	3oPqqv1Yfqqs35rNzt9T+IkXt6wGC3DPHaKhb6x6U5dOFSa6sVdHQqrqC/QA9+4VYgkPgxicTGY
	=
X-Received: by 2002:a5d:5d0c:0:b0:4c4:64b0:9379 with SMTP id ffacd0b85a97d-4c464b0954bmr519775f8f.57.1795908726256;
        Sat, 28 Nov 2026 15:32:06 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4bef07f9e0dsm10540130f8f.53.2026.11.28.15.32.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:32:05 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Jeff Johnson <jjohnson@kernel.org>
Cc: wcn36xx@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH ath-next 3/3] wifi: wcn36xx: enable MFP (802.11w) support
Date: Sun, 29 Nov 2026 02:31:57 +0300
Message-ID: <20261128233157.966718-4-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261128233157.966718-1-vlwwwwww@gmail.com>
References: <20261128233157.966718-1-vlwwwwww@gmail.com>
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

wcn36xx does not currently advertise IEEE80211_HW_MFP_CAPABLE or BIP
cipher suites, which prevents connecting to networks requiring 802.11w
Management Frame Protection (MFP), including WPA3-SAE, OWE, and
WPA2-PSK-SHA256 with MFPR (cfg80211 rejects IGTK installation with
-EINVAL).

Enable MFP using mac80211 software crypto for protected management
frames while keeping data frames on the hardware DPU, following the
same pattern as ath9k, ath5k, carl9170, and rtl8xxxu:
- Advertise IEEE80211_HW_MFP_CAPABLE and the four BIP cipher suites
  (AES-CMAC, BIP-CMAC-256, BIP-GMAC-128, BIP-GMAC-256) in
  wcn36xx_init_ieee80211().
- Return -EOPNOTSUPP without logging an error for BIP ciphers in
  wcn36xx_set_key() so mac80211 installs them as software keys.
- Set IEEE80211_KEY_FLAG_SW_MGMT_TX on CCMP keys during SET_KEY so
  mac80211 encrypts unicast robust management frames in software,
  matching wcn36xx_set_tx_mgmt() which always sets bd->dpu_ne = 1.

Note that WCN36XX_TXBD_SSN_FILL_DPU_NON_QOS in wcn36xx_set_tx_mgmt()
does not invalidate CCMP or BIP MICs, since the 802.11 sequence number
is masked out of CCMP AAD and excluded from BIP AAD. Using software
crypto for low-rate management frames works uniformly across WCN36xx
firmware versions and supports all four BIP ciphers.

Tested on Samsung Galaxy A3 (SM-A300F, MSM8916, WCN3620, firmware
CNSS-PR-2-0-1-c8-00048) across Open, OWE, WPA2-PSK-TKIP,
WPA2-PSK-CCMP, WPA2-PSK-SHA256 with MFPR, WPA2/WPA3-Transition (both
PSK and SAE), and WPA3-SAE/SAE-EXT-KEY networks, including encrypted
TX/RX Deauth and AddBA Action frames as well as broadcast BIP Deauth.

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 drivers/net/wireless/ath/wcn36xx/main.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/net/wireless/ath/wcn36xx/main.c b/drivers/net/wireless/ath/wcn36xx/main.c
index f7e0a4aa8..f31a55f4e 100644
--- a/drivers/net/wireless/ath/wcn36xx/main.c
+++ b/drivers/net/wireless/ath/wcn36xx/main.c
@@ -530,6 +530,13 @@ static int wcn36xx_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 	case WLAN_CIPHER_SUITE_TKIP:
 		vif_priv->encrypt_type = WCN36XX_HAL_ED_TKIP;
 		break;
+	case WLAN_CIPHER_SUITE_AES_CMAC:
+	case WLAN_CIPHER_SUITE_BIP_CMAC_256:
+	case WLAN_CIPHER_SUITE_BIP_GMAC_128:
+	case WLAN_CIPHER_SUITE_BIP_GMAC_256:
+		/* Handled in software by mac80211 */
+		ret = -EOPNOTSUPP;
+		goto out;
 	default:
 		wcn36xx_err("Unsupported key type 0x%x\n",
 			      key_conf->cipher);
@@ -539,6 +546,8 @@ static int wcn36xx_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 
 	switch (cmd) {
 	case SET_KEY:
+		if (key_conf->cipher == WLAN_CIPHER_SUITE_CCMP)
+			key_conf->flags |= IEEE80211_KEY_FLAG_SW_MGMT_TX;
 		if (WCN36XX_HAL_ED_TKIP == vif_priv->encrypt_type) {
 			/*
 			 * Supplicant is sending key in the wrong order:
@@ -1447,6 +1456,10 @@ static int wcn36xx_init_ieee80211(struct wcn36xx *wcn)
 		WLAN_CIPHER_SUITE_WEP104,
 		WLAN_CIPHER_SUITE_TKIP,
 		WLAN_CIPHER_SUITE_CCMP,
+		WLAN_CIPHER_SUITE_AES_CMAC,
+		WLAN_CIPHER_SUITE_BIP_CMAC_256,
+		WLAN_CIPHER_SUITE_BIP_GMAC_128,
+		WLAN_CIPHER_SUITE_BIP_GMAC_256,
 	};
 
 	ieee80211_hw_set(wcn->hw, TIMING_BEACON_ONLY);
@@ -1456,6 +1469,7 @@ static int wcn36xx_init_ieee80211(struct wcn36xx *wcn)
 	ieee80211_hw_set(wcn->hw, HAS_RATE_CONTROL);
 	ieee80211_hw_set(wcn->hw, SINGLE_SCAN_ON_ALL_BANDS);
 	ieee80211_hw_set(wcn->hw, REPORTS_TX_ACK_STATUS);
+	ieee80211_hw_set(wcn->hw, MFP_CAPABLE);
 
 	wcn->hw->wiphy->interface_modes = BIT(NL80211_IFTYPE_STATION) |
 		BIT(NL80211_IFTYPE_AP) |
-- 
2.43.0

