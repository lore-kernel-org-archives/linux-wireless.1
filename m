Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674524;
	b=qiZfoXXmlOSajLPS1KsdLgMVyNGvunDj/juIBmc68p7uuvXevNCXQ1mc4wQEaZltz+yl
	 GL6Jq0nnAizqzYOf5U1XoEN+Ehuj466GvCk1aJ4ZHlMvTn//Q6wfJW9ySRe9Ljw2YiHko
	 zMNXqNlXIs11AXPn0yyAIBi1vwzGxX1QZDSni5KUjrMb4kUHSkBu1dWwfUMI+ZQa6cyRJ
	 di0480EY+30d9pLJ9fqzJYzP44436tho9Copa4jl/W5cHHrAFM7uctSuEvNpQacNzEzk8
	 D0OT5Cu5v8vf4OXPzwdEz+VZBNYC62rC3GZWP+iVhwo+uewBFemH4faI5NLGuPa0pfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TIzeOb4CzpbGqhUg2Ca2HRi+xj57833H381HXJxq2Hw=;
	b=QkYGKAQVQZZcVV0SF/zf6jEAAuEmGjgeCcfcu/NOZoNlNoqmMsnBuNMaLjaPSmwsbKfN
	 Qlg7co+smhlZTkmgQZ9BDUtle7DPgDx++/+fvCZHyoOtskVwx+81svJxTl4fS/tw/imJT
	 tSSwfVPwSsZSJIJQ1lrHZk21JAIEiszxVXdYelJ8TwsosKQqdu1W1IwYIbzeYo639Kb+A
	 KHYdELyoNJ/t2VF/+nYQ3yWQzZ5bA5i05FYq3ECZhYN41lBnHm4UmMVkDkbJXlwjqrblZ
	 FXyrw201WTB/QvUdRgoiM040fxuGZgneCJAa24Ha1XKJhYPrBQ0Gf/pkXo0h5rOEBFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xr/9pNah";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA81606A335
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 20:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CA81606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xr/9pNah
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387609bc451so197302eec.1
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 12:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796674523; x=1797279323; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TIzeOb4CzpbGqhUg2Ca2HRi+xj57833H381HXJxq2Hw=;
        b=xr/9pNahtjsc4QxhKzsHkv2MmD1ElU1EBEevUL7JU18iIdSFvI/Hb2NAly1DaqXZUi
         ER/ZRjdBKPJnQzVU8UtFo6sCDdiqlBcBIMgJl3/rv5hAfsYgTHh1XAVMGDU+lol+Pv7L
         Y62PCtuIeRakcOAhUo75Eclqfveqpkpa2ZeRu+vknaG8XB+lSab9tyyom3LTJYdwJFIK
         /HeptayjCeQzUvI7UoqR/sReUEUf5FMlrORJfhrg+OJ8JCpL9NRG05xm2jxSKzWaZbwV
         nJ4Tdo3YDfFXFkTCjaSMgK5WiVum9IFQANOcPU0aINjwuVBl5GfYOoHNAjPITnRyQoZC
         4wcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674523; x=1797279323;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TIzeOb4CzpbGqhUg2Ca2HRi+xj57833H381HXJxq2Hw=;
        b=FLRpJaRyR+Bpm5Hfd9SJDQzQf6ul5AeUxWkQzIp+wTHuoWPHPl/4/XjnFCnErbDbAp
         rNPNWgyn7TQqTMHsgDqDoZ6a4O9/5gWOtQUgExn8UKLfdoWCFV1/ZH+7w5DAP1840rr5
         4pQ3IbqjnOHHD7CPHM6I9wehkkcpPnEaLSbB+Br53qF8OAqiBSMP5lMy/KCx4/nsezLw
         7vI5RtlN5uBhi/tSujK20bDTBx/fSXJC0hnWt8Xwp0slg9c0nsvOUFgkOu6h/J6tgcoT
         ncJ2tapIaCyJ2EvOtHbpToGmLNUkI4Dwy8FR+x7EDPNIVrBcNd0WScBu2S7D+2RWpqFJ
         mUXA==
X-Gm-Message-State: APuU4Z9pxqjl5TUgnzeOLMLJUQFra5hen1EJJElVfI1QM9YnTf00KY4R
	KTNMO6nlU1zBkZ1B0jdQsIr8t+8CikTPLvnGimPd4j4Iq6vu4iXV3NF1/GWRR8e8YHI=
X-Gm-Gg: AZFdTZchZXZqX3N73403rN44c1RsH4FELgCcgX8oVsnymkA5BngVKtnuz2WBKlp5vN3
	26vjqBdQ13FQtZy4wv7080waOMGifnyU84uP+4AHsppRWLKlfvNaMiyxtuntfrwkRca8KFeUW4t
	q9MJXXOleWt6fYWteEBiYOnSlVVdX5wNa+axJ+wyaSiVJNjaiPHXtsXcc3fJiQLZQTQPZrLw58s
	L7vlXjzmqykK62W6BQEn0SFmjX3V24ILMclKcndJqc+3BlKEuisrylGNSoScSvLslyLssKauA9+
	PMy8sGrMqqch59MIvejs1bw2IL1/Xiu6RlhWJMs1YGXrCExgqhX0BRebumtvl26VVIBf0dcN9h7
	Gqdx3lQJ5gguRDLj/7kEIWAAdzBkAqfxbBQRTJPEp0vePDuspVTXuEt/jSbONd6XxIyzUO32GM5
	tpb7mpjnUYeZwyx9YYLexbHDDuYdla5N1+5ujAHkUwdxqsMrOrtLaM2PpVQlcs1DT/w7iRtuxVh
	WhIupNV+kEpsJrnXHblNJO1JfuhgKA/OVhv9soMryZo3/AdQ/YxpHDq98zJYo9TGlaPeFsRF7xV
	QGagXC5dQKB51eIP5EBUKAV1UpXQySY=
X-Received: by 2002:a05:7022:b190:10b0:1b5:d0f7:1ab3 with SMTP id a92af1059eb24-1b5f37291c3mr531262c88.1.1796674522924;
        Mon, 07 Dec 2026 12:15:22 -0800 (PST)
Received: from penguine ([157.15.88.34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm34911988c88.10.2026.12.07.12.15.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:15:22 -0800 (PST)
From: Swapnil Shinde <shindeswapnil028@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Swapnil Shinde <shindeswapnil028@gmail.com>
Subject: [PATCH] wifi: rtw88: coex: improve Wi-Fi throughput and A2DP coexistence on RTL8723D
Date: Tue,  8 Dec 2026 01:45:14 +0530
Message-ID: <20261207201514.33435-1-shindeswapnil028@gmail.com>
X-Mailer: git-send-email 2.56.1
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

On shared-antenna RTL8723D combo adapters (10ec:d723 / 0bda:b009),
Bluetooth coexistence currently degrades Wi-Fi throughput in four ways:

1. In rtw_coex_action_bt_a2dp(), shared-antenna devices select TDMA
   case-13/14 (0x51, 0x08, 0x03, 0x10, 0x54/0x55) with 4-slot timing and
   PTA table 9/12. Both TDMA cases restrict the Wi-Fi window to 0x08
   (~16% in 50 ms frame) and omit Power-Save Null-data notification (bit
   0x20), causing AP transmissions during BT slots to fail 802.11n HT
   CRC, collapsing RX rate control to CCK_1M (1 Mbps / ~40-500 KB/s),
   and triggering firmware TX report timeouts.

2. In rtw_coex_action_bt_idle(), shared-antenna setups enable TDMA
   time-slicing (tdma_case 3/7/17) and BT-priority PTA tables even when
   Bluetooth is unconnected (COEX_BTSTATUS_NCON_IDLE) or connected-idle
   with audio paused (COEX_BTSTATUS_CON_IDLE), needlessly throttling
   Wi-Fi downloads during passive BT states.

3. In rtw_coex_action_bt_inquiry(), passive Bluetooth discovery while
   Wi-Fi is busy selects TDMA case-18/26 (0x51, PS-Null disabled) and
   PTA table 12, causing severe Wi-Fi packet drops whenever a desktop
   Bluetooth settings panel is open.

4. In rtw_coex_limited_wl(), clamping AMPDU aggregation (ampdu_limit_en)
   truncates 802.11n packet bursts during Wi-Fi's TDMA window, while
   relying solely on wl_gl_busy (updated every 2s at >100 packets) misses
   short web-browsing and media-buffering bursts.

For RTW_CHIP_TYPE_8723D shared-antenna setups:
- Use PTA table 2 (0x66555555) and TDMA case-0 in rtw_coex_action_bt_idle()
  so Wi-Fi retains full throughput when Bluetooth is unconnected or
  connected-idle without active audio streaming or paired HID devices.
- During Bluetooth inquiry/discovery while Wi-Fi is busy, use 2-slot
  PS-Null TDMA case-1 (0x61, 0x45, 0x03, 0x11, 0x11) and PTA table 14
  so Wi-Fi maintains ~69% airtime with AP packet buffering while BT
  discovery still completes cleanly.
- During A2DP streaming (outside initial Wi-Fi connection), react
  immediately to traffic bursts (>20 packets or wl_gl_busy) with 2-slot
  PS-Null TDMA case-3 (0x61, 0x30, 0x03, 0x11, 0x11) and PTA table
  14/12, falling back to PS-Null case-4 (0x61, 0x20, 0x03, 0x11, 0x11)
  when Wi-Fi is idle so Bluetooth retains sufficient airtime buffer.
- Keep AMPDU aggregation unclamped (tx_agg_ctrl = false) during BT
  coexistence and apply tx_limit only during active ACL_BUSY streaming.

Tested on an HP Laptop 15-da0xxx (RTL8723DE, firmware 48.0.0, BT FW
0x828a96f1): standalone Wi-Fi holds ~5.0-5.8 MB/s with BT off and
~3.6-5.2 MB/s with BT on/connected-idle, while simultaneous A2DP
playback + downloads sustain ~2.4-4.7 MB/s (up from 40-500 KB/s) with
zero audio dropouts and zero firmware TX report timeouts.

Signed-off-by: Swapnil Shinde <shindeswapnil028@gmail.com>
---
drivers/net/wireless/realtek/rtw88/coex.c |   58 +++++++++++++++++++++++------
 1 file changed, 46 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/coex.c b/drivers/net/wireless/realtek/rtw88/coex.c
index 37c336d..3d12c95 100644
--- a/drivers/net/wireless/realtek/rtw88/coex.c
+++ b/drivers/net/wireless/realtek/rtw88/coex.c
@@ -102,8 +102,13 @@ static void rtw_coex_limited_wl(struct rtw_dev *rtwdev)
 	bool tx_agg_ctrl = false;

 	if (!coex->under_5g && coex_dm->bt_status != COEX_BTSTATUS_NCON_IDLE) {
-		tx_limit = true;
-		tx_agg_ctrl = true;
+		if (rtwdev->chip->id == RTW_CHIP_TYPE_8723D) {
+			if (coex_dm->bt_status == COEX_BTSTATUS_ACL_BUSY)
+				tx_limit = true;
+		} else {
+			tx_limit = true;
+			tx_agg_ctrl = true;
+		}
 	}

 	rtw_coex_limited_tx(rtwdev, tx_limit, tx_agg_ctrl);
@@ -1747,7 +1752,11 @@ static void rtw_coex_action_bt_idle(struct rtw_dev *rtwdev)

 	if (efuse->share_ant) {
 		/* Shared-Ant */
-		if (!coex_stat->wl_gl_busy) {
+		if (rtwdev->chip->id == RTW_CHIP_TYPE_8723D &&
+		    !coex_stat->bt_hid_exist) {
+			table_case = 2;
+			tdma_case = 0;
+		} else if (!coex_stat->wl_gl_busy) {
 			table_case = 10;
 			tdma_case = 3;
 		} else if (coex_dm->bt_status == COEX_BTSTATUS_NCON_IDLE) {
@@ -1817,7 +1826,10 @@ static void rtw_coex_action_bt_inquiry(struct rtw_dev *rtwdev)
 		} else if (coex_stat->wl_gl_busy) {
 			rtw_dbg(rtwdev, RTW_DBG_COEX,
 				"[BTCoex], bt inq/page + wifi busy\n");
-			if (coex_stat->bt_profile_num == 0) {
+			if (rtwdev->chip->id == RTW_CHIP_TYPE_8723D) {
+				table_case = 14;
+				tdma_case = 1;
+			} else if (coex_stat->bt_profile_num == 0) {
 				table_case = 12;
 				tdma_case = 18;
 			} else if (coex_stat->bt_profile_num == 1 &&
@@ -2069,15 +2081,37 @@ static void rtw_coex_action_bt_a2dp(struct rtw_dev *rtwdev)

 	if (efuse->share_ant) {
 		/* Shared-Ant */
-		if (coex_stat->wl_gl_busy && coex_stat->wl_noisy_level == 0)
-			table_case = 12;
-		else
-			table_case = 9;
+		if (rtwdev->chip->id == RTW_CHIP_TYPE_8723D) {
+			bool wl_need_wifi = coex_stat->wl_gl_busy ||
+					    (rtwdev->stats.tx_cnt +
+					     rtwdev->stats.rx_cnt > 20);

-		if (coex_stat->wl_connecting || !coex_stat->wl_gl_busy)
-			tdma_case = 14;
-		else
-			tdma_case = 13;
+			if (wl_need_wifi && coex_stat->wl_noisy_level == 0)
+				table_case = 14;
+			else
+				table_case = 12;
+
+			if (coex_stat->wl_connecting) {
+				tdma_case = 14;
+			} else if (!wl_need_wifi) {
+				slot_type = 0;
+				tdma_case = 4;
+			} else {
+				slot_type = 0;
+				tdma_case = 3;
+			}
+		} else {
+			if (coex_stat->wl_gl_busy &&
+			    coex_stat->wl_noisy_level == 0)
+				table_case = 12;
+			else
+				table_case = 9;
+
+			if (coex_stat->wl_connecting || !coex_stat->wl_gl_busy)
+				tdma_case = 14;
+			else
+				tdma_case = 13;
+		}
 	} else {
 		/* Non-Shared-Ant */
 		table_case = 112;
