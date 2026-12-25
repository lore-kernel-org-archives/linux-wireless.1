Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209497;
	b=EFLABleUJJRTvEpsm7ILlbJa+S+sN6qn5PLF2KopdOI++EWZUTHn1pzGth5A/6A30Ga4
	 x+csCACbPluLBb7qKUUKzGSSYR4igrOm7e37K+JQXZxIC6WhlY9C3xxgVyLatXZyza0y2
	 uDWg4jHNsKyLAcAttgxqHe1kWPwmHVDwFabhMC5JojTCflHShCGZuOskWbvHMmZq6p5/X
	 1a00MtlUIXSCK887412Ax+6/59M7tjBeL2J2B7RAHm8uycgM1J3r4WTN5jvCrMLRdXjMb
	 H9yMzVehj4V7pdUkbeyym1ugxCDcKD5uF0F7llPiJsGmAgIYYJuVlUAXuASKFq5YNTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FOu9BXY9R/EYhA20Ic3eOUlBXLV0z+mcnV6eb9AUqCI=;
	b=qsgelCx8rBPOMh408G6SeSat67ANtiCxAhiF1cbZe2LuMYY5Dpt5Oqa1tv8wc51SyrJk
	 W9buOr3KCiYwbx0cyCRJOavoNvogWRb/cbNcKa+o/ogmhJ9UlsDWzrNQhT6MTyG9nexYr
	 YBCt44YVhx1o5zvmKoEUXoWSltmn2l7vSm/u7O3jzVqv9SWsKGhTvXjrkSVKK4xNaHluP
	 k0GaEYzDGXUo4aB3Ea+xTmZooTEBBCuiG+6lSfNrcUflgGZWqU2ZCTC5b2EmYhL7IKtmC
	 NI5XXcfg1I8/499xdtlrQHdf/mZViB3xH/v8esq3Jc+bgXfTV197afflSBVSAODEykA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rEQy3qJE;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF4B606A322
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 14:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AF4B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rEQy3qJE
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so1759112f8f.2
        for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 06:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798209495; x=1798814295; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FOu9BXY9R/EYhA20Ic3eOUlBXLV0z+mcnV6eb9AUqCI=;
        b=rEQy3qJEcr8bpGEgP395Ut+gY8dfI7IA/stfTJZTl2UQGL2XXRUlodyMkPWhAlHTo8
         SVPsYYsiFeku6vczjrmEcgAwBt2ZVQngSR/wCSFcp1svTa1aE+cIWoRQbQ/+KSZ+jkDC
         vw3fiiVs+7/D4eLb46lpCeSJFYUQT4I5UIB61ZxwmgwJEokkLPiaZjOWx8wzxHZKTRQW
         RSyEywBqBjdvQNHgDtXDaOyMjt/wbibbZItQewxaIvGBKBEgl4idfybbgWL4TGqC7gbx
         OtD6CqM9WIsC9ia1eMjNy+kv6sFy8lQPxXPRPx/2l/grjAMy7j8VArDtc8hwgS3FfvSI
         5wDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209495; x=1798814295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FOu9BXY9R/EYhA20Ic3eOUlBXLV0z+mcnV6eb9AUqCI=;
        b=20fp258ywjayLj4yHKDdcNaGXr73wbnbKbryiDYt0v/I01Ka1fxd7V0ShqZZwfgQVM
         l6WgmEgzBWHkjurN9SO0PX2qGhv3HSHqqAYfH+pvu8ENI9oLTSxQ11Kn01lVo0P/hn2n
         A4JVRFm7MFYZuvS5pzz10TsenckNLrMELPIC7yXelNZ6dRgAbgdM4MrIEVsMhYttjx+M
         D/nPp/hV5WU8IImQtBJxrOkg7fO1oAzp17wT2OXxKAYHfFT6GuTgFIkkq9lYv7cYsUXZ
         qJn1AKEjAj6NtcNzeJRbfGNbgTeHlTgvl5ryAW9CaN8w3RrpLAlMyPGqcvEkGY7Nq7tk
         U4Ow==
X-Gm-Message-State: AB4q+uET/PrUchBwooV+nsaZGn9tAzrbP5y/TN4VSc7tasJqtdXO1r9k
	AVDBxJ7WxGzuOPikG8RVwmLYPMA2RMk9FxKp6nS95XxeIBS9gwHXfjjz
X-Gm-Gg: AZFdTZfnEHkW/7for5afbTrVkzDh16eGxhgXFhodwHUoxUOa209xCkIXVKV0YTomXvx
	Vin5x2ns7fN32qWfZO/CqP6Iom3jK5pM6vSzmgZR2c5AQa97E974N4eeSjAWr1lF7avxBTmWyaK
	MVdBIo4aFB9/DZqf/1sasO9MoZjpZ4aYzog6koqMgfX6aNf+V12jjotC1O1V5t2SJ04WOPuG5Hm
	G4179vtKgWtVkym9++ddJ+7t1I3nk129sfJs9FeYLwCaszmR0TTdhJDaveWyNbWKFvsb14EEFgg
	vEABFtgHBEhZlofMe2pei+Lc9vG5SoWBZMQePdvQdc2+Tev13SgtnI/tuahCaNzvKBGRFdepaau
	BcjuCuoHebN9QZe1+84KV3gP4ZfXhUuMTE3bE1LFT84VNjkOGZlpfVCcU+8KPgyRIjoSmCZ36Z6
	Kg3VpJEkMpg0nr+Kp1rZT0+AZBElx6/KoLsVHPKK9tQbb1ajWJMZJRCxJCON1RVVq6bmnHMfb6a
	ezkzT8ugSVhJjLQrO38+jwDp2KmCECWDNjx5/kP0jXWjHe4UH9+vleMTY+gUEnkXSArdhXAE8ne
	SSmowEYorOb8s8ladQmz2Nxpbzh4m7OBmD3WTcuKPedvKafkrxRbXmGUSNkwWPjT8JdTFmzlYFk
	VSpPiS9MU3j3uqbJpz3agG0tD+bpfPLJG3OdpFHSzgDWRIEAhQ81sb3ZV9PHUL9fOvBWGVTk7z+
	CjpV0XCZ4oqYnBjLJMROjfcnKdTphEVyBWN8lOrjvm1enKB2JLjgiF5d92lbqiXAaxApARFv6wb
	0o=
X-Received: by 2002:a05:6000:4555:b0:4ce:4963:cbe3 with SMTP id ffacd0b85a97d-4effbcc8e12mr14212579f8f.17.1798209495520;
        Fri, 25 Dec 2026 06:38:15 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-19f7-25d3-f5b2-5961.ipv6.o2.cz. [2a00:1028:8388:a84e:19f7:25d3:f5b2:5961])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm33979241f8f.46.2026.12.25.06.38.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:38:15 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: stable@vger.kernel.org
Cc: linux-wireless@vger.kernel.org,
	pkshih@realtek.com,
	rtl8821cerfe2@gmail.com,
	mehmet.fide@gmail.com
Subject: [PATCH 6.12.y 1/4] wifi: rtw88: usb: Copy instead of cloning the RX skb
Date: Fri, 25 Dec 2026 15:38:10 +0100
Message-ID: <20261225143813.23176-2-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261225143813.23176-1-pepe.schlehofer@gmail.com>
References: <20261225143813.23176-1-pepe.schlehofer@gmail.com>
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

From: Bitterblue Smith <rtl8821cerfe2@gmail.com>

commit e9048e2935f7d797c2ba047c15b705b57c2fa99a upstream.

"iperf3 -c 192.168.0.1 -R --udp -b 0" shows about 40% of datagrams
are lost. Many torrents don't download faster than 3 MiB/s, probably
because the Bittorrent protocol uses UDP. This is somehow related to
the use of skb_clone() in the RX path.

Don't use skb_clone(). Instead allocate a new skb for each 802.11 frame
received and copy the data from the big (32768 byte) skb.

With this patch, "iperf3 -c 192.168.0.1 -R --udp -b 0" shows only 1-2%
of datagrams are lost, and torrents can reach download speeds of 36
MiB/s.

Tested with RTL8812AU and RTL8822CU.

Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/8c9d4f9d-ebd8-4dc0-a0c4-9ebe430521dd@gmail.com
[ 6.12 has no rtw_rx_query_rx_desc(), so the chip pointer stays. Context adjusted. ]
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/usb.c | 51 ++++++++++++++----------
 1 file changed, 31 insertions(+), 20 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/usb.c b/drivers/net/wireless/realtek/rtw88/usb.c
index e1df0ad..94e2a36 100644
--- a/drivers/net/wireless/realtek/rtw88/usb.c
+++ b/drivers/net/wireless/realtek/rtw88/usb.c
@@ -9,6 +9,7 @@
 #include <linux/usb.h>
 #include "main.h"
 #include "debug.h"
+#include "mac.h"
 #include "reg.h"
 #include "tx.h"
 #include "rx.h"
@@ -666,48 +667,58 @@ static void rtw_usb_rx_handler(struct work_struct *work)
 	struct rtw_usb *rtwusb = container_of(work, struct rtw_usb, rx_work);
 	struct rtw_dev *rtwdev = rtwusb->rtwdev;
 	const struct rtw_chip_info *chip = rtwdev->chip;
-	u32 pkt_desc_sz = chip->rx_pkt_desc_sz;
 	struct ieee80211_rx_status rx_status;
-	u32 pkt_offset, next_pkt, urb_len;
 	struct rtw_rx_pkt_stat pkt_stat;
-	struct sk_buff *next_skb;
+	struct sk_buff *rx_skb;
 	struct sk_buff *skb;
+	u32 pkt_desc_sz = rtwdev->chip->rx_pkt_desc_sz;
+	u32 max_skb_len = pkt_desc_sz + PHY_STATUS_SIZE * 8 +
+			  IEEE80211_MAX_MPDU_LEN_VHT_11454;
+	u32 pkt_offset, next_pkt, skb_len;
 	u8 *rx_desc;
 	int limit;
 
 	for (limit = 0; limit < 200; limit++) {
-		skb = skb_dequeue(&rtwusb->rx_queue);
-		if (!skb)
+		rx_skb = skb_dequeue(&rtwusb->rx_queue);
+		if (!rx_skb)
 			break;
 
 		if (skb_queue_len(&rtwusb->rx_queue) >= RTW_USB_MAX_RXQ_LEN) {
 			dev_dbg_ratelimited(rtwdev->dev, "failed to get rx_queue, overflow\n");
-			dev_kfree_skb_any(skb);
+			dev_kfree_skb_any(rx_skb);
 			continue;
 		}
 
-		urb_len = skb->len;
+		rx_desc = rx_skb->data;
 
 		do {
-			rx_desc = skb->data;
 			chip->ops->query_rx_desc(rtwdev, rx_desc, &pkt_stat,
 						 &rx_status);
 			pkt_offset = pkt_desc_sz + pkt_stat.drv_info_sz +
 				     pkt_stat.shift;
 
-			next_pkt = round_up(pkt_stat.pkt_len + pkt_offset, 8);
+			skb_len = pkt_stat.pkt_len + pkt_offset;
+			if (skb_len > max_skb_len) {
+				rtw_dbg(rtwdev, RTW_DBG_USB,
+					"skipping too big packet: %u\n",
+					skb_len);
+				goto skip_packet;
+			}
+
+			skb = alloc_skb(skb_len, GFP_KERNEL);
+			if (!skb) {
+				rtw_dbg(rtwdev, RTW_DBG_USB,
+					"failed to allocate RX skb of size %u\n",
+					skb_len);
+				goto skip_packet;
+			}
 
-			if (urb_len >= next_pkt + pkt_desc_sz)
-				next_skb = skb_clone(skb, GFP_KERNEL);
-			else
-				next_skb = NULL;
+			skb_put_data(skb, rx_desc, skb_len);
 
 			if (pkt_stat.is_c2h) {
-				skb_trim(skb, pkt_stat.pkt_len + pkt_offset);
 				rtw_fw_c2h_cmd_rx_irqsafe(rtwdev, pkt_offset, skb);
 			} else {
 				skb_pull(skb, pkt_offset);
-				skb_trim(skb, pkt_stat.pkt_len);
 				rtw_update_rx_freq_for_invalid(rtwdev, skb,
 							       &rx_status,
 							       &pkt_stat);
@@ -716,12 +727,12 @@ static void rtw_usb_rx_handler(struct work_struct *work)
 				ieee80211_rx_irqsafe(rtwdev->hw, skb);
 			}
 
-			skb = next_skb;
-			if (skb)
-				skb_pull(skb, next_pkt);
+skip_packet:
+			next_pkt = round_up(skb_len, 8);
+			rx_desc += next_pkt;
+		} while (rx_desc + pkt_desc_sz < rx_skb->data + rx_skb->len);
 
-			urb_len -= next_pkt;
-		} while (skb);
+		dev_kfree_skb_any(rx_skb);
 	}
 }
 
-- 
2.54.0 (Apple Git-157)

