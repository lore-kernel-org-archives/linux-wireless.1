Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.149.83.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637890;
	b=Vnhu9Yj2NXNDZB2uiN+V1D+vSQVzz2X1d9q3Oii5MzbjtHg0x5l4WTs/p5GCwjOfQvTf
	 UvX2ktC6FUGggdWHDt6f9XHr4FN+1pIeu1Tk4hk6hVSEylmXLtvEDQtEbKujdH0vlmslx
	 b0GaV16qL6/CXAIeQ9wLZuTuzIViqVSm0Bp+wK+mkun9RRGuX/5AhCo1YhJ56YJRRS0JG
	 6fc0n+LuSAiSzQ082/bbcYCSIBa7FsqQtrqKKavDCUvO2UALeXK7N2wf0syUGb5vqnOQJ
	 cSJjLP4wVWneDR1CBVHoWPWK3Ei2r9qfbCzxhGHr8bI3gS5F1Nwp6vchBYPC8GqvhWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637890;
	h=DMARC-Filter:X-EHLO:X-David-Sender-Ip:X-David-Authenticated-Sender:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=RFTD3mUGHOYP/+kvWtgr1HwHgpdAm9phbhp5Wb63GyQ=;
	b=P1kJegDycyv7bCfeTjZueIN7yH7WAtDZFeGxJdCbr1/T3FNuMomuUU9s08kesOiAaE9C
	 LQoxgHqiNmahVVcUBCU/yihAU4vhGyvi6zHshNvmANoS/Yq4jteYpljsrqSjXhNscVnwP
	 Z9VOWwn85CPkKFjtaQv/wU5aUYwdJXePz5jlsS0eSxKHFYN13v10Oiyn2VSs6Lp3HE1Zh
	 XvSnABBNnrmZS1wHh//DUgLOofAAA2I3c/KpOhMRcKGKUjclIKIgQGHsgWMuyRKXiAn6v
	 JqaXrWPIxfO5jmaBx4hV0wdXED2sJcIM5oyphA8kxF9n+Ry9DjhWWRskKbepQkARc1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hertz.st;
	spf=pass smtp.mailfrom=hertz.st;
	arc=none smtp.remote-ip=80.149.83.69
Received: from mail.hertznet.de (mail.hertznet.de [80.149.83.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80EC2606A683
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 13:38:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80EC2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hertz.st
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hertz.st
X-EHLO:localhost.localdomain
X-David-Sender-Ip:10.1.1.254
X-David-Authenticated-Sender:1
Received: from localhost.localdomain [10.1.1.254] by mail.hertznet.de with Postman by Tobit.Software (0751.4649434C4547474D4F51) (TLS (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256));
 30 Dec 2026 13:38:00 UT
From: Sancho Dauskardt <sda@hertz.st>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org,
	andre.lintelmann@hertz.st,
	arno.willig@hertz.st
Subject: [PATCH rtw-next 2/2] wifi: rtlwifi: rtl8192c: fix poor RX after AP start
Date: Wed, 30 Dec 2026 14:37:45 +0100
Message-ID: <20261230133745.18193-2-sda@hertz.st>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261230133745.18193-1-sda@hertz.st>
References: <20261230133745.18193-1-sda@hertz.st>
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

With an RTL8188CUS as an access point, clients have a very poor uplink for
the first 40 to 55 seconds after hostapd has started. This happened on
every start. After that, the uplink becomes good within a few seconds.

The initial gain starts at its most sensitive end. On a busy channel the
receiver then sees about 16000 false alarms in each 2 second interval and
misses most of the frames that are meant for it. The gain is raised by 2 in
each interval, and rtl92c_dm_write_dig() takes 1 off again, so it needs
more than 20 intervals to get out of this.

Raise the gain by 8 instead of 2 in AP mode while there are more than 10000
false alarms. This is the limit that this function already uses for an
abnormally large number of false alarms. Station mode is not changed.

Tested with an Edimax EW-7811Un (7392:7811) on channel 13, HT20, with an
iPhone that sends print jobs. The success rate is the share of its RTS
frames for which the iPhone received a CTS. Time is counted from the start
of the access point, one run each:

                                        before        after
  time until false alarms are < 2000    43 s          9 s
  RTS/CTS success, 20 to 30 s           -             96 - 97 %
  RTS/CTS success, 35 to 45 s           14 - 24 %     90 - 92 %
  RTS/CTS success, 60 s and later       68 - 96 %     84 - 96 %

In both cases the gain then settles at 0x32 to 0x36.

This problem was found, and the patch and this description were written,
with the help of claude-opus-5-6.
Tests were made on real hardware, with the debug output of the driver and
the log of the iPhone.

Fixes: 796e453436b1 ("rtlwifi: rtl8192c: Update dynamic gain calculations")
Cc: stable@vger.kernel.org
Signed-off-by: Sancho Dauskardt <sda@hertz.st>
---
The step of 8 was chosen from the measured values. It overshoots by one step
because the counters are read after the gain has been written, and settles
after about 35 s. Tested on 6.6.159 only, see patch 1.

diff --git a/drivers/net/wireless/realtek/rtlwifi/rtl8192c/dm_common.c b/drivers/net/wireless/realtek/rtlwifi/rtl8192c/dm_common.c
index e016f4c..5073ec7 100644
--- a/drivers/net/wireless/realtek/rtlwifi/rtl8192c/dm_common.c
+++ b/drivers/net/wireless/realtek/rtlwifi/rtl8192c/dm_common.c
@@ -285,6 +285,7 @@ static void rtl92c_dm_ctrl_initgain_by_rssi(struct ieee80211_hw *hw)
 {
 	struct rtl_priv *rtlpriv = rtl_priv(hw);
 	struct dig_t *digtable = &rtlpriv->dm_digtable;
+	struct rtl_mac *mac = rtl_mac(rtlpriv);
 	u32 isbt;
 
 	/* modify DIG lower bound, deal with abnormally large false alarm */
@@ -344,8 +345,13 @@ static void rtl92c_dm_ctrl_initgain_by_rssi(struct ieee80211_hw *hw)
 			digtable->back_val = DM_DIG_BACKOFF_DEFAULT;
 		}
 	} else {
-		/* Adjust initial gain by false alarm */
-		if (rtlpriv->falsealm_cnt.cnt_all > 1000)
+		/* Adjust initial gain by false alarm. An AP has no beacon RSSI to
+		 * start from, so leave a false alarm flood in large steps.
+		 */
+		if (mac->opmode == NL80211_IFTYPE_AP &&
+		    rtlpriv->falsealm_cnt.cnt_all > 10000)
+			digtable->cur_igvalue = digtable->pre_igvalue + 8;
+		else if (rtlpriv->falsealm_cnt.cnt_all > 1000)
 			digtable->cur_igvalue = digtable->pre_igvalue + 2;
 		else if (rtlpriv->falsealm_cnt.cnt_all > 750)
 			digtable->cur_igvalue = digtable->pre_igvalue + 1;
