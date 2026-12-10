Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893861;
	b=c7HwWCwsbE3W9AvRPDawzhdZpmGwEV03RGxFdmTEe5asyotVAU/Lh7S6dEUoNFS9WNkF
	 d3tJgHVItolkmC+KI9r6Edzzu+IBwi5mLZw35D+fJUD0DFpJbNn7M4KWL7/Fwb+EtAq1K
	 O3OHRmR82XPaZSLMVAodoGjD2NIInQY7eonlklIR057/s4hA4mvBe/JLnvNB2CyXm/OCb
	 MtiX9/VYWwRSmquYkhJedpEIkKb+56hPryg3h7vL0kFoGi0rIEImDC48PtTMqg1afYjWx
	 09UitJClL3RjAdTFwMnOiKMM8WwBOcc5D8W6TrsQNr05H97dfWZV/1Crm16sfSr2Rvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=k9BJII93RM0RE+9IEdDCGns0zqssuSelRlC83iYktbE=;
	b=NMWgKXenPX068rZ7JFoyZ03yRW4GASKo0NQNhgEqg/x0yS2OLJcxJjte95PEM+YJQOCP
	 ngdTBuPl28xnc2FNOqbOq+gNOO4IEwxK6lAwRJCu0i3QkCoOS17hrDMDioM0e+kYVq5ub
	 Hg9fMbki08ejh/mMGW/ocmS2vzHimdSL9n+faF/gCVnpcb8dzpJMMckgcE8pcIivGmxjs
	 lQDnOxgTwmqSmDg4alERhNawMlznYWS9KnWtXjoXi/LkNQSTkQPQFFenZyJXObeFXBwsi
	 Zmngnx2jvADW5D+ldGsrIPmLNqGQdapj1jH8WRjfTbgWVdddYtG08mxGMLnEIzbJHng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ltVj07jG;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA9A6606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 09:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA9A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ltVj07jG
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso6054935e9.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 01:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796893859; x=1797498659; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k9BJII93RM0RE+9IEdDCGns0zqssuSelRlC83iYktbE=;
        b=ltVj07jGHjHMtlwmNS6TAb/YVbbQlFJI5OBJmDt3sf1nHdTXaI1uei3tN9Gmx22as9
         ROsUT2Lw37miavWs3I/t323sa4iaVQW1pGnpuXVRD/uH/duaUE1lvn3ZSwaEGXnGkHZK
         OIivEd9NsuIQUgZEDTg2D9MJLOEIODznzi8ihFsvTp0xmLaeP0J043GCG8eR/07pxNaD
         l47Tl5rNiasVi0xl8MpejRdvu79BEEjnE9lhNllcAeoLBGqN23y+d4YtfbfSY1t5bOXL
         hPa9qs7aS9s4T+xHE3tlW6GCfA7KbIW9C5Hv47ptYqbsJ0YHq++okMzzAIvtyJrYPqmX
         qkUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893859; x=1797498659;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k9BJII93RM0RE+9IEdDCGns0zqssuSelRlC83iYktbE=;
        b=m6hjBbT01lTRP3aXZQy+sLp+5lhX0LXXEnl0Se+ZvzgKg7rNS2j1UbPvGPndBmPSPv
         Vqb2oF0jfcMx8JIjeI34iL1oMjhcX8VJPsa3LM4yXTIc0zhp9Y+UbAzFyOTtKiqigqkG
         H4WMFCWPhEI+vE/WuJas1T94aWOzbUExQOC7CdCymbdVSAOTg65bDir3H8qq66+WZiXt
         bcDIYjoARsPYywpZRy5hVljVZoLPtxasBadv3SPFBJ8De1cCVC2LMdK8kLriiBQdm24R
         NREiJMQdcvueaIl+x/Bm9rRFMY1RSW1lASrGU0C5G2mw09JbmiNs9DEKvcaaNKniCiG2
         4fQA==
X-Gm-Message-State: APuU4Z/ZhKkq2iPVBSZ6YKCGCjh6X/ZH+AmvcnU8+JZTVpgcWtKuh6Su
	eDnkCv39t9wdJTY1SDgjZdqe/HIEdYhMEABOB0icAiXPkQwU+jQWW4wR
X-Gm-Gg: AZFdTZcr3Ae1t8gwfcPT4lENWdvTjtftEfeYHTnCgBd1AReKaJrCMvWKhZfeAkeXjuu
	Y0iwFZmolzvPBPR2NjrUgeCuqNsddNuxP8d4wqRGkKzzPF38mZP9kFZeyMUB3hnzgQvGiHg26oc
	qLn2vAaSuPIkzdM7jkqh6AIJLraer1+Bx08nDYd2TuElsHVih/qoe2ehgBkeYdtQJaXHti6pdgN
	iVfGuqpl2t5WInKk6a92eErfSnXvdTWA2vqHFKCBDh2yQrRxDPMO15lax+OOgXyq7PuWAe9navr
	ArnPtoflvzWMdffqh6KgnSXA4KuGEGnu0guG9v++cM1Oqwhuz0lsuGesYIEIcpwOYXvCJMw/w6s
	2zaaITUcvUFVZi+JUFZKkcMGNQD5zsZjPiEepmBOr2xxLR8qwRHDsFUP0kh3t5wDPDUY8YbldbQ
	JWtUpIzWIUaE/2PkmyrdXV1grChDAEQ445hZoctsZtcFQE37vJOVUryDmegGvFRBsreh5/aoW8R
	CYnXzcHiubROScYOKNjY4a98Ajn6fm+siOKW6ic0MUQ4YITV3qgBF/IE7mZF2BkjroNUlV69YRL
	sb9jhMHDH71DWWJKQpLhZfrJzZZyU85+lUfVRXWMVToHR7ypnQLCuKPUj1J6oNqlhApPEBK1sbX
	f7Bwkv3VeTLsLcJhC96cXQhggcorpHfNqXNMGilAC1Po5hY7dy2EzhbI=
X-Received: by 2002:a05:600c:470a:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bc19d60ae7mr36894545e9.8.1796893858888;
        Thu, 10 Dec 2026 01:10:58 -0800 (PST)
Received: from localhost.localdomain ([131.175.147.7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a00f40bsm39952445e9.5.2026.12.10.01.10.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 01:10:58 -0800 (PST)
From: Daniele Martini <dani.matini@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH] wifi: rtlwifi: rtl8821ae: cap unlinked DIG to avoid auth timeout loop
Date: Thu, 10 Dec 2026 10:10:57 +0100
Message-ID: <20261210091057.98478-1-dani.matini@gmail.com>
X-Mailer: git-send-email 2.54.0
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

While unassociated in dense RF environments with frequent false alarms,
rtl8821ae_dm_dig() leaves rx_gain_max at 0x5a and allows the BeforeLink
DIG step to ramp the initial gain index (BB register 0xc50) all the way
to 0x3e.

During a scan, IO_CMD_PAUSE_BAND0_DM_BY_SCAN temporarily lowers 0xc50 to
0x17, so beacons from moderate-RSSI APs (-63 to -69 dBm on a healthy
antenna) are decoded normally. When the scan finishes,
IO_CMD_RESUME_DM_BY_SCAN restores the backed-up 0x3e immediately before
mac80211 sends Authentication. At 0x3e the receiver is desensitized
enough to miss the AP's AuthResp, leading to indefinitely repeated
authentication timeouts.

Limit unlinked rx_gain_max on RTL8821AE to DM_DIG_MAX_UNLINKED_8821A
(0x20), which sits above RTL8821AE's 0x1c floor so false-alarm stepping
still has room while keeping management frames decodable (compare
rtw88's unlinked DIG_CVRG_MAX of 0x2a; 0x20 was empirically verified on
RTL8821AE hardware at -63 to -69 dBm). Also clamp the post-scan restore
in IO_CMD_RESUME_DM_BY_SCAN when unlinked to cover a link drop occurring
during a scan before the next 2-second watchdog tick.

Leave RTL8812AE (2T2R, untested) unchanged. Note that while unlinked on
RTL8821AE, abnormal false-alarm counts (>10000) will also be bounded by
rx_gain_max (0x20) rather than 0x5a.

Fixes: 21e4b0726dc6 ("rtlwifi: rtl8821ae: Move driver from staging to regular tree")
Cc: stable@vger.kernel.org
Signed-off-by: Daniele Martini <dani.matini@gmail.com>
---
 drivers/net/wireless/realtek/rtlwifi/rtl8821ae/dm.c  | 5 ++++-
 drivers/net/wireless/realtek/rtlwifi/rtl8821ae/dm.h  | 3 +++
 drivers/net/wireless/realtek/rtlwifi/rtl8821ae/phy.c | 7 ++++++-
 3 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/rtl8821ae/dm.c b/drivers/net/wireless/realtek/rtlwifi/rtl8821ae/dm.c
index 0e8547a29..7ad0614a5 100644
--- a/drivers/net/wireless/realtek/rtlwifi/rtl8821ae/dm.c
+++ b/drivers/net/wireless/realtek/rtlwifi/rtl8821ae/dm.c
@@ -689,7 +689,10 @@ static void rtl8821ae_dm_dig(struct ieee80211_hw *hw)
 			dig_min_0 = dm_dig_min;
 		}
 	} else {
-		dm_digtable->rx_gain_max = dm_dig_max;
+		if (rtlhal->hw_type == HARDWARE_TYPE_RTL8821AE)
+			dm_digtable->rx_gain_max = DM_DIG_MAX_UNLINKED_8821A;
+		else
+			dm_digtable->rx_gain_max = dm_dig_max;
 		dig_min_0 = dm_dig_min;
 		rtl_dbg(rtlpriv, COMP_DIG, DBG_LOUD, "No Link\n");
 	}
diff --git a/drivers/net/wireless/realtek/rtlwifi/rtl8821ae/dm.h b/drivers/net/wireless/realtek/rtlwifi/rtl8821ae/dm.h
index 137ed735d..de248220b 100644
--- a/drivers/net/wireless/realtek/rtlwifi/rtl8821ae/dm.h
+++ b/drivers/net/wireless/realtek/rtlwifi/rtl8821ae/dm.h
@@ -156,6 +156,9 @@
 #define HAL_DM_DIG_DISABLE			BIT(0)
 #define HAL_DM_HIPWR_DISABLE		BIT(1)
 
+/* Cap unlinked DIG on RTL8821AE above its 0x1c floor so auth frames decode */
+#define DM_DIG_MAX_UNLINKED_8821A	0x20
+
 #define OFDM_TABLE_LENGTH			43
 #define CCK_TABLE_LENGTH			33
 
diff --git a/drivers/net/wireless/realtek/rtlwifi/rtl8821ae/phy.c b/drivers/net/wireless/realtek/rtlwifi/rtl8821ae/phy.c
index 13a05066e..171866b71 100644
--- a/drivers/net/wireless/realtek/rtlwifi/rtl8821ae/phy.c
+++ b/drivers/net/wireless/realtek/rtlwifi/rtl8821ae/phy.c
@@ -4635,6 +4635,7 @@ static void rtl8821ae_phy_set_io(struct ieee80211_hw *hw)
 	struct rtl_priv *rtlpriv = rtl_priv(hw);
 	struct dig_t *dm_digtable = &rtlpriv->dm_digtable;
 	struct rtl_phy *rtlphy = &rtlpriv->phy;
+	u8 igi;
 
 	rtl_dbg(rtlpriv, COMP_CMD, DBG_TRACE,
 		"--->Cmd(%#x), set_io_inprogress(%d)\n",
@@ -4643,7 +4644,11 @@ static void rtl8821ae_phy_set_io(struct ieee80211_hw *hw)
 	case IO_CMD_RESUME_DM_BY_SCAN:
 		if (rtlpriv->mac80211.opmode == NL80211_IFTYPE_ADHOC)
 			_rtl8821ae_resume_tx_beacon(hw);
-		rtl8821ae_dm_write_dig(hw, rtlphy->initgain_backup.xaagccore1);
+		igi = rtlphy->initgain_backup.xaagccore1;
+		if (rtlpriv->rtlhal.hw_type == HARDWARE_TYPE_RTL8821AE &&
+		    rtl_mac(rtlpriv)->link_state < MAC80211_LINKED)
+			igi = min_t(u8, igi, DM_DIG_MAX_UNLINKED_8821A);
+		rtl8821ae_dm_write_dig(hw, igi);
 		rtl8821ae_dm_write_cck_cca_thres(hw,
 						 rtlphy->initgain_backup.cca);
 		break;

base-commit: d366bccd01cdf2c712a046a55a75b3227b3ec298
-- 
2.54.0 (Apple Git-157)

