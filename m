Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167265;
	b=urOt/ZOvOPxiM++NLp1+MeqivPe/mQ4Z89FgLH4o31ev0ERG9ihaCarqZI/aef4sEYPp
	 iMZFFYbl9vFhSCA1gWga5ucY0Koh44w/Y1l+Wa0a5w0P/TaTr7lBVpzK8G2wcIYWL5/HL
	 NdVdMyMkBCt8Fv35UkV6Nzkl9FUTG/a49ZJUXWhdjzV/DM0FW/bVr4oSGrxyT+b7sK4nR
	 Oyd/OhWv4C0wD+6+7PuCgGG6+m5a4mZRkl5JP4qDv/njfX3KFuUXg8pgwJ2A0oXNJi+xu
	 qUvtRjJ9vttk1tCO30aY9SCCxkjFlLysWHiac36JRcDu0d01LvBD7mkjXTx7zEChDVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KDw1XsEBFncKO/2dA6Zmxt2XLO5NOjoR95GaWcLfFLQ=;
	b=1XVA1UZK2ILjEA8ycreIsMCcYWiJYTBSNPqexvP/ffjuxOHvA/+gHVD0V6RtqaQ/wPDX
	 LyJje4s3bJ6lSGbM4LiKXDe/uQZtreC+JOCTe6qhEB4JaQ/ftaF5w9RWRZCWz4/q7qekY
	 awqosf0zjvZvh6rAoPii8Zl7Paw3EmsSgXgpL4pRG5lA7qwBJIyjaM7FmXs7OEzcDScOa
	 ZCc3/hYD/u8URr6e1WeEFAOoZxSYSL2dkrTXe//qhpeiehGzbSpu+nSAVOwgJ2XZ2B+PY
	 GnBnt6PGAAzvB5LhP1dMCksaarX2Nt/0JDlRzlg5mE8oM9B5E7mSbBAaxH/5UoVS4yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjnYuDE8;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A34D5606A332
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 23:21:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A34D5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjnYuDE8
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso109700245e9.3
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 15:21:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796167263; x=1796772063; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KDw1XsEBFncKO/2dA6Zmxt2XLO5NOjoR95GaWcLfFLQ=;
        b=jjnYuDE8Q9IpOfWri5JvYu9ATS2CeGHcR+uoyLNIJg+98OxC38ZpJJhVkuLou3Ez2Z
         nRSwh2riGLNevCnmufQBkX33ir2mHNshauVxF8rswEhu0wi5v73KkzMoiV5kF0wwnI6q
         9Y8kB7h2fweJ2DTXSDa/btoSMuiTCDw0SqJvC0DC9+cMQXHZf7E9Hz98pfeYSRhH4m6J
         V1AXzr1IwSBmfOXihUseAr1WZfGufykubs5Xux3p41TDiXvU3E7uxIbu1JFgytBVhU3J
         yruwu3pLsbfCRTbPvCo/RU84fMs3aWpk0hbZXj3/h6Fd7i/1aSs7mVAhXI/wlJ+m0daq
         deHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796167263; x=1796772063;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KDw1XsEBFncKO/2dA6Zmxt2XLO5NOjoR95GaWcLfFLQ=;
        b=HaWAuMyrhmZLjsiPwNqZZQx//FF1eo8sxKF0fg/esjuOnX6vIK5wDbouh6RUMEuiKw
         yNohXXr4SKdr1zbaJOgyQPIbtrT/76+SpL5uDob6YdTiKtEc+4A2zmq9w6AGHjmZwE+v
         304poOP9PbULPQ3QeLkKen9pYY9ciq/QK0/MjIe5NoeyiZ8ozV1sIcgu3x0FGK3nQeOP
         hCTX6HKjRwLU7ADgW0VMyrz1ajII+YJ+Yj7c61wLUk0hTHnKKH4dx6haoLZtzu088LYw
         m1TEiix/Hm9IQ/CMcV1CD7VZNSpc58DVAOt5q/AhHegxrKUJUhbIEgNm85Sv0+6F1Xi7
         pHCA==
X-Forwarded-Encrypted: i=1; AL+hErGElPxoAhTnpVS1QElZzMKoknKutKnF1pN6y8Zb3XywdaNT07DaiVvU3TI6QpzGo2lN/CnfFHWbCbgZaVuHUA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9QPU/3LZpg6gynTWilEEyyqcguH262+X5MM8O/9TvlFpu4ZHM/
	2leVmfi9OgnRCTkLK6IXyiODNvBX/7LP4RqI7TlOyv/Lm/FgWq2bdINw
X-Gm-Gg: AZFdTZeSSExwMVslvYcb+C9T+rPYyTGkaZ3wG2gHj5UqSO/09Na2aVSVgzFrX60lb5w
	1/ZqGTYzymk0botVXhvLyY4CGwRxw6T/I9XuX3ADdB5FiK63okAnUw7VW/07qviPbpCY4xbWWvI
	V5YEYV4RwnNaYmG+Gy/hOAKPRIDV/38MmDexiztn1S/Q1LkvxZHK9Vqg9wQLNZweF+wtBuMEEtV
	SuqdEtDClOEWZwrx+ZWtKRMzDwKRpz6QmfLXjAKKWhoFc2S07CG0lj4IFWxpgAF5RNWt/bZH9BP
	7vGctfZ8oLEQh5urE4KIbRWmOteSv/n8EznOuvJ9xvd5L6uj1JfW6JZcghkpmNJZjeWelvxF1+H
	SC4RxDMer21TEM7Gy1z8Je15Qt1MwW+GQMokbXui0iMFQznhyANpe0FXXK0MuFMqXsdw2BrFWmX
	A3xr7/GuhyOIZELrGx3J7OuVU0UYslkpStag8cV/uxlOnm/Tp9HpWHeuLu3xe+z3zkPhcbKxwCx
	1AG9AEe0bvFjRMFHkn/Ew6HNDEJZyKfwQ0nv7NHW8XqJ3Oi5ayx3wwNMvt4Xe5Mb6mOEAYmoOsO
	d2/F0AUpqXliWF7P/2w04TUqp0PgLlAX/bV8I/7smxi9f4pHZpNk/Sv2Hd0pu6v04cg9gVbpfp0
	z
X-Received: by 2002:a05:600c:a087:b0:4a2:5267:3cd4 with SMTP id 5b1f17b1804b1-4bb887c9fbamr803901885e9.3.1796167263041;
        Tue, 01 Dec 2026 15:21:03 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1171897045e9.10.2026.12.01.15.21.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 15:21:01 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Jeff Johnson <jjohnson@kernel.org>
Cc: wcn36xx@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ath-next v2 3/3] wifi: wcn36xx: enable MFP (802.11w) support
Date: Wed,  2 Dec 2026 02:20:54 +0300
Message-ID: <20261201232054.412368-4-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201232054.412368-1-vlwwwwww@gmail.com>
References: <20261201232054.412368-1-vlwwwwww@gmail.com>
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
Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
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

