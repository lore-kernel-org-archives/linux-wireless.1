Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786643;
	b=L4wkAyemXsHkgCIKeCGTNEsNMev2AWRMAJMCVd3mPdRT4dJXjaeXh/QcEKXqtAF3l5J+
	 9onLbQXvoPu1xkCiW0Dw7u3op0R7HzzDf0uPRW0vnnDxywEDRxym77qDgYPhrWGI+3f3c
	 RybXI/0B7gMfZ9xPRFhR9PTj7qMh8Xed8KfwhaXPSRcnZk8TpxpEhHPu0pszXr31Hq389
	 yZderfWL6eMGkNNHgt/2MVGX6pQIWc5ylrYeRZ+x4HRwcqdhPSJx+83vxKziY79cXJ64M
	 Vqdwg7vfJCe8LjQiE30q8+PSAgOrJ6nbX3PKg1SWnYUcfyVS7VPQXGoZ9XQfpA1p4Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dFSmkctIA9acs1A735MnNV6MPQimNjyD3EwG6C97nTc=;
	b=FDef3wedwrXr+/r25NMJH1bX+Mih5m7TDI3gulVH3D0ftjXMf5G22H08e36BTAYR2a6o
	 WIdRUrN/vca0QL8oBckfxCzT39WzFLTLfhmRqrgb2zAWpGjnrxflpUsUGqCG1dFCxeR2u
	 C4pWLgBs9heJPgr8wbF2dR8oX1fKdjoyh8myoJDrm3GhelxV6RYgK+jelM+b/gg4fwMT/
	 0MSONsARWlyQnmjhcvhEI9dceyq70creriBr4TAhIOu2Q9Pr8jsE7DHF6JPQU9TXOeeze
	 NNkhim30GnnAL7pAea/toklKCFGbbced8XV94xLp5rK2ikkr7gASh+/OQ8D5JuVQN6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vEnrviMF;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F4F606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 17:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46F4F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vEnrviMF
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b2f59de176so2465557b3a.2
        for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 09:10:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786643; x=1798391443; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dFSmkctIA9acs1A735MnNV6MPQimNjyD3EwG6C97nTc=;
        b=vEnrviMF7wCXYNjU7XfZD27Aa+v/EX0SPWGLDNEYmAbc8g5dSRyeK6St209qf3j8g8
         DnvpjzPt4O14v3M2Mq+H4iUFVwGTOofSE4PHwyKFZ9KsveBgALO9QoMnzHL2DWSHNy/x
         hyELbYt16SM/vZPoI31dhXl8VcvcZd/HbSUjIy3B394At04gYXMITD+dPpPiXBee8jp6
         ANijf3mHMsXIOd+SrkRbJDwUqNsE9OkPAs3fKJsuwMfTjhr5ySHfyITVramXipRwFO66
         Pb1FNSMR76mJs1AsWq2OLJEeFXoPBPB4YDFX4XBc+NbJN1mqCaGHbXe7M3kPtP1Dd8uh
         8JFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786643; x=1798391443;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dFSmkctIA9acs1A735MnNV6MPQimNjyD3EwG6C97nTc=;
        b=s4KsLz8KULAF2u7KqGrrRsoqF9fl3W2gsuu1KmUKPFlNrQjsX43uzVHUBaLyhOHhgP
         wHYCjK2p6Kbq3qqy/i/eilMJLhy6wy5tv36Rx5r0FWGoSjfF7WrYFzguUjpedT4QfW8p
         GSLc34FQD7b8sIhS6mec1Os3bVVmLVsvoX8kok0gSkkATCfseR/w+oUBsj+9Ekgy1AuD
         zR+cfle896oMjCAfJnhapak2CJohucrt0ouLImAZuScu6SkbGRAxfEvWlvc+fH76f2Q7
         d9Nfzz0kMQhbZeWcwWtTOJlFq5TDBmELqnJJDO69O4WdY/jv14WEdh6GpWqxxWN7+SkM
         3ouQ==
X-Forwarded-Encrypted: i=1; AL+hErFN6c8MVdZrlXRxJef1M/85SD936Bd/1JjS54TbSDH4Xg7yk8T4w3EJyof+NeaqNRGkwhh4iDflbVNEN3ak/g==@vger.kernel.org
X-Gm-Message-State: AB4q+uE0Gw1b1Ofcx/VMWiJ06sIY8NdfL2A/DN+XfeybiCnIIIpHn9lR
	IEEOEQjL0Q/Vo84MD2/zWClrGh10JVjDJQxMCGv34/Z3EAQYiMNeZ3nU
X-Gm-Gg: AZFdTZcnJfs9RZmtxsHh6x1wmsyGdzu5SltgNx1XtIgY4eO8q+P2SnjwDlC78RJs02P
	iiXotONwe+qOwqW2Yvr3+qT42o+gOaTTcZ30zCqi/Kbq6tcO/5yah5d5vzkaP6eSmtLLqkj6HeZ
	eY48675eyZt4i4qbhsakurbRLeS54SUBNTjDRB8aCI/WT/dIfaoQd+icYJKuzWEmGY7D69PxH0Y
	s33Uli6bE5FfNzrOaTfle+Ttd5svXlhXMOUqkv8MHlm9mBqMGAVGI1h4nPBIGEMkcz49V7CTASe
	E4AyqqECW/5P/ZeQWeQWENqI+mwVo52zyetJhIxE3G52eU1vynFECzdT0NUnuqvCvsOxGEVSqnJ
	46XIcoej1zPrDHHQHHNbXovCYx8/vL/QUQtAob8m0tbiajKxrG3S8x5FM9e9iDes5FVta3Z2MyD
	1Y+HwTXzqn+CnoBIwciP6K1XAU8YvS7jnQec1vSw/jbayB25Z88iTXzZXshOlNgK7wv255ntCAg
	8aYR7MilXBHv84wQcEk+DjwqLmXOjibi945I8ovA4SsUhzzyCoZGHdRkbThBXy/CQTaU//OOsf2
	OkPp6z7un3RdT4D8eBdroL2BDQKquJJ9KIt2uVLygw==
X-Received: by 2002:a05:6a00:e08:b0:8e0:5ce4:8088 with SMTP id d2e1a72fcca58-8f245eea494mr3069747b3a.6.1797786642483;
        Sun, 20 Dec 2026 09:10:42 -0800 (PST)
Received: from localhost ([140.213.7.10])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246294ab8sm3443835b3a.52.2026.12.20.09.10.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:10:42 -0800 (PST)
Date: Mon, 21 Dec 2026 00:10:39 +0700
From: Reandy Nur Haqi <furutu54@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: wcn36xx@lists.infradead.org, linux-wireless@vger.kernel.org,
 Kerigan Creighton <kerigancreighton@gmail.com>
Subject: [PATCH v2] wifi: wcn36xx: fix packet loss on WCN3620
Message-ID: <20261220-wcn36xx-wcn3620-v2-1-24904fad@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the current configuration, the WCN3620 of the Xiaomi Redmi 4A
(MSM8917, WCNSS firmware CNSS-PR-4-0-412-128484-1) loses most received
unicast frames once associated: 60-100% of pings are lost through a
phone hotspot and 5-60% through a router, while "wcn36xx: ERROR
SMD_EVENT (312) not supported" repeats.

The WCN3610 shows the same loss, and the series adding WCN3610 support
fixes it with ENABLE_DYNAMIC_RA_START_RATE 0, as the downstream prima
driver uses, and BTC_EXECUTION_MODE 2, PTA-only Bluetooth coexistence.
These two values fix the WCN3620 as well.

Give the WCN3620 its own configuration table, as the WCN3680 has: the
default values with the dynamic RA start rate off and
BTC_EXECUTION_MODE 2 added.

Signed-off-by: Reandy Nur Haqi <furutu54@gmail.com>
---
Changes in v2:
- Give the WCN3620 its own configuration table, as the WCN3680 has,
  instead of changing values in the loop. The firmware gets the same 46
  values in the same order as with v1.
- Commit message without the test report and links, which are here now.
- Signed-off-by with my real name.
- Link to v1: https://lore.kernel.org/linux-wireless/20261220-wcn36xx-wcn3620-v1-1-392fc347@gmail.com/

Tested with v1, which sends the same values, on the Redmi 4A with a
7.1.3 kernel: no loss in 50 pings each to two hosts; a few percent are
still lost while Bluetooth is in use, as both radios share the antenna.
v2 is build-tested on v7.4-rc8 (arm64, W=1). Bartłomiej Litwin reported
that v1 also fixes the loss on motorola-hannah, another WCN3620. Not
tested on MSM8916 phones with a WCN3620 and their older firmware.

WCN3610 series: https://lore.kernel.org/all/20260306004344.10968-1-kerigancreighton@gmail.com/

Prepared with an AI coding assistant (Claude, claude-opus-5-5); I
reviewed it and tested it on the phone.

 drivers/net/wireless/ath/wcn36xx/smd.c | 56 ++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/drivers/net/wireless/ath/wcn36xx/smd.c b/drivers/net/wireless/ath/wcn36xx/smd.c
index c0b4773..7259640 100644
--- a/drivers/net/wireless/ath/wcn36xx/smd.c
+++ b/drivers/net/wireless/ath/wcn36xx/smd.c
@@ -83,6 +83,59 @@ static struct wcn36xx_cfg_val wcn36xx_cfg_vals[] = {
 	WCN36XX_CFG_VAL(LINK_FAIL_TX_CNT, 1000),
 };
 
+/*
+ * Without these two changes to the defaults, the WCN3620 loses most
+ * received frames: no dynamic RA start rate, PTA-only coexistence
+ */
+static struct wcn36xx_cfg_val wcn3620_cfg_vals[] = {
+	WCN36XX_CFG_VAL(CURRENT_TX_ANTENNA, 1),
+	WCN36XX_CFG_VAL(CURRENT_RX_ANTENNA, 1),
+	WCN36XX_CFG_VAL(LOW_GAIN_OVERRIDE, 0),
+	WCN36XX_CFG_VAL(POWER_STATE_PER_CHAIN, 785),
+	WCN36XX_CFG_VAL(CAL_PERIOD, 5),
+	WCN36XX_CFG_VAL(CAL_CONTROL, 1),
+	WCN36XX_CFG_VAL(PROXIMITY, 0),
+	WCN36XX_CFG_VAL(NETWORK_DENSITY, 3),
+	WCN36XX_CFG_VAL(MAX_MEDIUM_TIME, 6000),
+	WCN36XX_CFG_VAL(MAX_MPDUS_IN_AMPDU, 64),
+	WCN36XX_CFG_VAL(RTS_THRESHOLD, 2347),
+	WCN36XX_CFG_VAL(SHORT_RETRY_LIMIT, 15),
+	WCN36XX_CFG_VAL(LONG_RETRY_LIMIT, 15),
+	WCN36XX_CFG_VAL(FRAGMENTATION_THRESHOLD, 8000),
+	WCN36XX_CFG_VAL(DYNAMIC_THRESHOLD_ZERO, 5),
+	WCN36XX_CFG_VAL(DYNAMIC_THRESHOLD_ONE, 10),
+	WCN36XX_CFG_VAL(DYNAMIC_THRESHOLD_TWO, 15),
+	WCN36XX_CFG_VAL(FIXED_RATE, 0),
+	WCN36XX_CFG_VAL(RETRYRATE_POLICY, 4),
+	WCN36XX_CFG_VAL(RETRYRATE_SECONDARY, 0),
+	WCN36XX_CFG_VAL(RETRYRATE_TERTIARY, 0),
+	WCN36XX_CFG_VAL(FORCE_POLICY_PROTECTION, 5),
+	WCN36XX_CFG_VAL(FIXED_RATE_MULTICAST_24GHZ, 1),
+	WCN36XX_CFG_VAL(FIXED_RATE_MULTICAST_5GHZ, 5),
+	WCN36XX_CFG_VAL(DEFAULT_RATE_INDEX_5GHZ, 5),
+	WCN36XX_CFG_VAL(MAX_BA_SESSIONS, 40),
+	WCN36XX_CFG_VAL(PS_DATA_INACTIVITY_TIMEOUT, 200),
+	WCN36XX_CFG_VAL(PS_ENABLE_BCN_FILTER, 1),
+	WCN36XX_CFG_VAL(PS_ENABLE_RSSI_MONITOR, 1),
+	WCN36XX_CFG_VAL(NUM_BEACON_PER_RSSI_AVERAGE, 20),
+	WCN36XX_CFG_VAL(STATS_PERIOD, 10),
+	WCN36XX_CFG_VAL(CFP_MAX_DURATION, 30000),
+	WCN36XX_CFG_VAL(FRAME_TRANS_ENABLED, 0),
+	WCN36XX_CFG_VAL(BA_THRESHOLD_HIGH, 128),
+	WCN36XX_CFG_VAL(MAX_BA_BUFFERS, 2560),
+	WCN36XX_CFG_VAL(DYNAMIC_PS_POLL_VALUE, 0),
+	WCN36XX_CFG_VAL(TX_PWR_CTRL_ENABLE, 1),
+	WCN36XX_CFG_VAL(ENABLE_CLOSE_LOOP, 1),
+	WCN36XX_CFG_VAL(ENABLE_LPWR_IMG_TRANSITION, 0),
+	WCN36XX_CFG_VAL(BTC_STATIC_LEN_LE_BT, 120000),
+	WCN36XX_CFG_VAL(BTC_STATIC_LEN_LE_WLAN, 30000),
+	WCN36XX_CFG_VAL(MAX_ASSOC_LIMIT, 10),
+	WCN36XX_CFG_VAL(ENABLE_MCC_ADAPTIVE_SCHEDULER, 0),
+	WCN36XX_CFG_VAL(ENABLE_DYNAMIC_RA_START_RATE, 0),
+	WCN36XX_CFG_VAL(LINK_FAIL_TX_CNT, 1000),
+	WCN36XX_CFG_VAL(BTC_EXECUTION_MODE, 2), /* PTA only */
+};
+
 static struct wcn36xx_cfg_val wcn3680_cfg_vals[] = {
 	WCN36XX_CFG_VAL(CURRENT_TX_ANTENNA, 1),
 	WCN36XX_CFG_VAL(CURRENT_RX_ANTENNA, 1),
@@ -632,6 +685,9 @@ int wcn36xx_smd_start(struct wcn36xx *wcn)
 	if (wcn->rf_id == RF_IRIS_WCN3680) {
 		cfg_vals = wcn3680_cfg_vals;
 		cfg_elements = ARRAY_SIZE(wcn3680_cfg_vals);
+	} else if (wcn->rf_id == RF_IRIS_WCN3620) {
+		cfg_vals = wcn3620_cfg_vals;
+		cfg_elements = ARRAY_SIZE(wcn3620_cfg_vals);
 	} else {
 		cfg_vals = wcn36xx_cfg_vals;
 		cfg_elements = ARRAY_SIZE(wcn36xx_cfg_vals);

base-commit: 1e61db4fe7c354e8414e0ea90424301678ab0d41
-- 
2.43.0

