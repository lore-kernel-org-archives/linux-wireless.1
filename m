Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461104;
	b=stZi+KDzDrWPX3vZLf+z4TWUTH7aansy6sh1D8Zq6m+5UskSmsLH3/8PoFX+G/zjtI/Z
	 n2XAbf8nOb4FXG0SD1hk4r/LJpzfCIiVLhu8zSOvrKw4U0zYl7QlqzJ/rTmCDjvnFi9xw
	 trxS6gAAKHeCfqm/aejVKAE+YkjrDLLwPK4faJosGlMYxuVfzNSG5eE/khMo+KFJqZRqE
	 r+s7tQ15mpqPtRbX02BGjB16bOE3vMVdSmv89Gr+pHUt1VCV6juexrCWknGd3++5vJr8p
	 NZZH2v43ikOnrBPlloQsQeky0Zp1Rvnhm7CEL9+wJ0fK3BcTeYPIpji61CT1Rl6lNFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=nS6mxcfGIZyfQaI73Gxuq/fhuwbrNlm6ouiq5sEIlV4=;
	b=rhOH0kZil3dXfYjgj4c+jSv3Yc6HA2ssKDXpnpPP8SthQ62xU2gDPNFGLxkYzFlAulYe
	 ytShbmqbogcaJ+RG19+psum6dYbA3XkJdGVbubJFWqts97aspArytdXRjb1xz3qGlrmy6
	 SowjCTYGK6HlbVew1oiKAStRfE+ONZvMWaGuBkk/3QnCOdPJNGVq9np4BZUlvUqg/EzzI
	 9EQUFVTmbSM6Ko1xTLSuzrQEsFCWl3ZW6ddqnv3NodzaWjJAToD2BfN9A2fQ+1AUKOje9
	 Ft21FtutQeyOH4kBu1IoP7HmRwsM3JEnpmWL9HBz4npMRHoa9g44WvV8H+0UA+G89IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EQVh+H3H;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC1E606A321
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 22:45:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CC1E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EQVh+H3H
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5198302d38so28424466b.0
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 14:45:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797461103; x=1798065903; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nS6mxcfGIZyfQaI73Gxuq/fhuwbrNlm6ouiq5sEIlV4=;
        b=EQVh+H3HBcuLRDneu0Rsmonof+L8VZ5+yysluYU46BI2mcAFRa5QwPsm1mQHZ+BDSj
         PDrZA2sUigBLSGiuVwKr+ACceV7tEW9uY/LZDustSv4PdScrYWwct4LMnEdNP3tCrez/
         zMSqOHBDMu//1cJyILM4ZAWwXlbswU0ats0UxO/aXQ7kmNqtGOe9PDDw/cQ0TiNu/4UZ
         IWFE6gqVK9yza7lR1czQSF6KB0Ezb3csxMKJaPbmaLUj6F/ggyK6KLOYnm8FiJmtErze
         NsrK0b7UHm/jZsntJHoYcf/9k9/H5vlcep86HGTqOXshlFVJgE/0Ezb7PCRXwMX2xqlk
         U+yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797461103; x=1798065903;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nS6mxcfGIZyfQaI73Gxuq/fhuwbrNlm6ouiq5sEIlV4=;
        b=NCN0O7iJGMl66poGL9KeyfL0WkbJJylnZPVT570+lTOVMc+bAox1i2ZU07XHtLpeSV
         m/Lsft9MfkQgNUnFkRfCFJ/DFGkJMKKtIbat/LSAITPp0eNLobv8vLBXEvsBkCio+bak
         8G2X/JJefc+NRCnLudFB8ZQ1l3M9Vhcdc7bCpnmO+JYtJE2LRtACmsv+YANHbQoGIEru
         NaLc78EPx0tvsT45tuMZA7h9AzQoW8c+QAY8ERK3rCP5zw4QK7GbIxI+CVxYQaLp3kVq
         dPcOGvn3hHnbIvOe7FsYybK7nRlDtoy8zVKjtj6kanqoFDKaUlHgtolFpr7qs0kJVfZa
         CzQA==
X-Forwarded-Encrypted: i=1; AL+hErE+/OYtkXMrdTx7j6tyF4h4aAfS/uaFpeKiKZcQP1OY1fxUPi8Em239ZLVkPufNE/7UpjvuskuduMEAEuQN0Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uF2Af7/r0yCbUq01pek07Cw3mTQ2T3co6O9UTdrzDavp+XIi7va
	a4uBsD6k80etXM8zNGmMsfK+BKscCBEA45t8cB5PAhQG5YMDDxttLV9R
X-Gm-Gg: AZFdTZejH2CAD/zhS7rbSaX0wGwmmrMVSCMCr7iEwPODOF5kgiYzx0a6bxLKSFFeNNc
	qp0jaKgKA49tUc+byvqYUHUnUHIxaHO5a+4ngsGnkG0V+KjyBWcvf61l4ZNpsyM9kj1sRiJ+fhg
	87zE1fbd1z5OMrQfl7M+e0Yf0UeMeyFbGsIrNTPy0Ia0bTK4cCKflYQDNvSfonMmGrszDN623rk
	xMI3WvpiGIOc4bW5sHPrkyFUgfj10Emz+WRRtbl/6x+FruYTcLctn73UYbd8lwWr8bPKVVGdqOd
	vNSbGBc5aKgqlhAbMLKN+K9GF5I98D0y+Z/ibZ61l5gZNZIV/jelNC1K/hhvECSfdhPH0xT51Qn
	98MxgwCBStzn5CUu8KKD3UiZGgUj71ucOFgeNnVeKw763uAscwCe1eYtn85gSkBnmlGXosgFIyS
	M8qHVYrIMl9od04xkNrCgyeMg6gWa9prrC7OqUBXuZCqypaAi89kQRZhv1isj5SZsRzHFQs67Iw
	0v8aG3FKAtNWO66y7SjHNbrWXQn8JIDNvfyRJ0vJiFlFjZMqfikT+qECTFKqWGg7KsDfqpH+vVc
	Wec36eduTT02HAwPZGI/3ofm+WIb7IMHj9L1lb1AO7s/Ahcm60res5mXFzL+0fVoVijToCs8qhi
	1ZgnuzPsdJIjXSPxfQarGqbPJKnw4ZJ+LaTD13KTrZ0purJIbxQFY7XpcwCrO364SRbVDg29lCZ
	jrrY4Zg736a4g3fiS7LOa31yYNYhAWCS1RfLmKtEJskSzLrA==
X-Received: by 2002:a17:907:1788:b0:c3f:d8f2:f08e with SMTP id a640c23a62f3a-c569fc6373fmr10029866b.44.1797461102604;
        Wed, 16 Dec 2026 14:45:02 -0800 (PST)
Received: from ?IPV6:2001:9b1:4012:dd00:7078:c9a5:6da6:c135? ([2001:9b1:4012:dd00:7078:c9a5:6da6:c135])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0a00sm122636866b.62.2026.12.16.14.45.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 14:45:02 -0800 (PST)
Message-ID: <ffebe6f4-e8a2-4e5d-918a-d7e27ccddb68@gmail.com>
Date: Wed, 16 Dec 2026 23:44:53 +0100
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: =?UTF-8?Q?Fredrik_S=C3=B6derstr=C3=B6m?= <tirithen@gmail.com>
Subject: [PATCH wireless] wifi: rtw89: 8852a: correct reported RX freq to
 prevent mac80211 drops
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Benjamin Berg <benjamin.berg@intel.com>,
 Johannes Berg <johannes@sipsolutions.net>, linux-wireless@vger.kernel.org,
 regressions@lists.linux.dev
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following commit 6d531b9af16e ("wifi: mac80211: rework RX packet
handling"), mac80211 validates rx_status->freq against the active
link's primary channel frequency and drops frames that report another
frequency.

On RTL8852AE (firmware 0.13.36.2), polling R_MAC_PIN_SEL (B_CH_IDX_SEG0)
during hw_scan on an 80 MHz 5 GHz link (primary channel 52, center
channel 58) shows that firmware writes the center channel (58) instead
of the primary channel (52) into B_CH_IDX_SEG0 during scan home-channel
returns. As a result, rtw8852a_fill_freq_with_ppdu() reports 5290 MHz
instead of 5260 MHz and mac80211 drops RX data frames (44-60% ping loss
across every ~4.3s scan).

Extend the chan_idx_code center-to-primary channel remap introduced for
RTL8922A/RTL8922D by "wifi: rtw89: correct reported RX freq to prevent
dropping by mac80211" to rtw8852a. Since RTL8852A stores raw channel
numbers directly in B_CH_IDX_SEG0 without rtw89_encode_chan_idx(),
compare and remap the raw channel numbers. For the MCC case, return
early to leave status->freq unset as on RTL8922A/RTL8922D.

Fixes: 6d531b9af16e ("wifi: mac80211: rework RX packet handling")
Signed-off-by: Fredrik Söderström <tirithen@gmail.com>
---
Based on pkshih/rtw (rtw branch), on top of Ping-Ke Shih's Wi-Fi 7 fix
(commit 2e57a53c00d8):
  "wifi: rtw89: correct reported RX freq to prevent dropping by mac80211"
  https://patch.msgid.link/20261207071006.45778-1-pkshih@realtek.com

Tested on my laptop (Lenovo Yoga Slim 7 Carbon 14ACN6 82L0), RTL8852AE
[10ec:8852] subsys [17aa:4852] (CV: 1, RFE: 1), firmware 0.13.36.2
(52acc807), 5 GHz ch 52 (80 MHz, center ch 58, country DE, WPA3-SAE).
Testing v7.4-rc7 (regression from v7.3.8, taint=0), gateway ping during
hw_scan went from 270/540 (50% loss across 12 scans) unpatched to
360/360 (0% loss across 7 scans) with this patch.

Untested: MCC mode was not tested on hardware (only SCC 80 MHz 5 GHz),
and other AX chips with chip-specific fill_freq_with_ppdu handlers
(rtw8852b_common.c, rtw8852c.c, rtw8851b.c) were left untouched as I
only have RTL8852AE hardware.

Disclosure: An AI coding assistant (Antigravity/Gemini) helped analyze
debug logs and draft this patch and commit message; I reviewed the diff
and built/tested it on my own hardware.

 drivers/net/wireless/realtek/rtw89/rtw8852a.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/rtw8852a.c b/drivers/net/wireless/realtek/rtw89/rtw8852a.c
index 5207df4f9c..aa43db6e0e 100644
--- a/drivers/net/wireless/realtek/rtw89/rtw8852a.c
+++ b/drivers/net/wireless/realtek/rtw89/rtw8852a.c
@@ -2,6 +2,7 @@
 /* Copyright(c) 2019-2020  Realtek Corporation
  */
 
+#include "chan.h"
 #include "coex.h"
 #include "fw.h"
 #include "mac.h"
@@ -1354,6 +1355,8 @@ static void rtw8852a_set_channel_bb(struct rtw89_dev *rtwdev,
 				    const struct rtw89_chan *chan,
 				    enum rtw89_phy_idx phy_idx)
 {
+	struct rtw89_bb_ctx *bb = rtw89_get_bb_ctx(rtwdev, phy_idx);
+	struct rtw89_chan_idx_code *code = &bb->chan_idx_code;
 	bool cck_en = chan->channel <= 14;
 	u8 pri_ch_idx = chan->pri_ch_idx;
 
@@ -1371,6 +1374,8 @@ static void rtw8852a_set_channel_bb(struct rtw89_dev *rtwdev,
 		rtw8852a_bbrst_for_rfk(rtwdev, phy_idx);
 	}
 	rtw8852a_spur_elimination(rtwdev, chan->channel);
+	code->center_ch = chan->channel;
+	code->primary_ch = chan->primary_channel;
 	rtw89_phy_write32_mask(rtwdev, R_MAC_PIN_SEL, B_CH_IDX_SEG0,
 			       chan->primary_channel);
 	rtw8852a_bb_reset_all(rtwdev, phy_idx);
@@ -2177,12 +2182,19 @@ static void rtw8852a_fill_freq_with_ppdu(struct rtw89_dev *rtwdev,
 					 struct rtw89_rx_phy_ppdu *phy_ppdu,
 					 struct ieee80211_rx_status *status)
 {
+	struct rtw89_bb_ctx *bb = rtw89_get_bb_ctx(rtwdev, phy_ppdu->phy_idx);
+	struct rtw89_chan_idx_code *code = &bb->chan_idx_code;
 	u16 chan = phy_ppdu->chan_idx;
 	u8 band;
 
 	if (chan == 0)
 		return;
 
+	if (chan == code->center_ch)
+		chan = code->primary_ch;
+	else if (rtw89_get_entity_mode(rtwdev) == RTW89_ENTITY_MODE_MCC)
+		return;
+
 	band = chan <= 14 ? NL80211_BAND_2GHZ : NL80211_BAND_5GHZ;
 	status->freq = ieee80211_channel_to_frequency(chan, band);
 	status->band = band;
-- 
2.56.1

