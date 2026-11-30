Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076475;
	b=zgYuXoJsKiFDPrTRtXH1J3l7kwCAjwoo9lWg5LppOIoYGZaiBHajBp6Uhqk8WDg0ghJN
	 JFeuwPYU0rwfb54xAIjtXY9K6mgMx1gTrPcS6Yi+vXpEIqf35e699Zg/wU0peNmd2NWSn
	 KumjYifTxpoqGMTHrKYclG44xePn+cl3pVDBDogrsk/YxLZvOO0iGj9fw0Xou635IAMrm
	 wg3mb3PjZaOhfKTAQLxCSHePzBkjNKY0AqMS17jxVYRxKZUYls2EhiSWVkhzjfRr0sa1H
	 xSzYoxgBBBkYft+Fv02qNlOr+Pv4HbFFVFywpEAtYd3AMYPHepsuBPfhKFpm1mQyC/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4h1DUo/DUVQMQISweffBfvj2EIwK+6fB0Sj/JPzk9N0=;
	b=mEcpjkWJyiLEEuIe3g/rmNe9NFyrYXoqp8uwEy4F8c/fWl/8sF5h0JBELKKNZ7muDRwM
	 tF3ULSj22+JuFJH6tGHt8WRsHjCDgcFMVED+YC//Qc9l5/ypjt1Ho69WjfaDpZJON9t6D
	 XZoaCvKIdfTG516+cl/o9YioOul8A8MwhViEvEsnxrlq7cfRV5gWXruAVk/1xJsWszvPH
	 MyLsGNZeeBGGUQrF9JGLw+FVwwF07yVEoGL80TYZcymmmS8SIj5Zc8KWYxPoBZc7eiw0v
	 fw21dA2hHai9EISo2TKK/KoHxIKpthe6kCX0MKvOmTQtk5l0WM1A860g3co2nEWyHJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMUZwYA4;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6536A606A329
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 22:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6536A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMUZwYA4
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-49412eb1474so7406146f8f.3
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 14:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796076474; x=1796681274; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4h1DUo/DUVQMQISweffBfvj2EIwK+6fB0Sj/JPzk9N0=;
        b=NMUZwYA4oRIUJWqlOzUeK+eBJo3zU5MG8FRFrHcJGZe2UdFxkYUTiGupXy/G2VRTcq
         YGbmrOlIoUbepa3LO5ndGpCj724Te96fzKJAfkRlBo1byx8eOMSbNJFU4ipApcqm8ooU
         nu3iTsY8feo5q1mNkzY873SWhoBZSTGK34tUwN3BNiOYvJlwIU6rfEPsfKRQ6MAmbspu
         iBKFfqkDV6jVOt+nEnWSulnh0QAI0XQ/22cEPnjiaE9DckAadccHdLK5NJTpjoAKwLnD
         3juGhhv5P3y0O6TmxsgXcnpcokgH9UteeEvO/dAc0PHJBtjymZo8INe4CItNAi6l7wyP
         az0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076474; x=1796681274;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4h1DUo/DUVQMQISweffBfvj2EIwK+6fB0Sj/JPzk9N0=;
        b=AX/1X8TEiaAXPBjivy5ClWDHVpVi9tvThtHA+h1CIqVh3ccu21OA1XaR6VQR8b4uns
         081RRS5AJFJnL1oRZEz0kA34W81OhG/o3gu9D5SS9vtpk55kiqlbQOgRGZBZ+mqWSHaf
         go/EhKtjjB4wYnLCuOnQqEn07krF3FTGpN+96DnxgLt1Cp7jhAz/ysKrJuHSmL9MWd1n
         q/3rH7Ij5vLYVRRWQD/ErlqNkxCulrejU4rDhwolZHxW+Jd2qkwJU9XkVySjtsv/hd/H
         VFdlkHKg2elkahhrlSR9JCdRwIwIoxBNo2wA+m18d0bDYB6xSJNE0ZHm8vo3yA+C3ZJQ
         /Zvg==
X-Forwarded-Encrypted: i=1; AL+hErELLcJKkIh21rqbU+1G0UXGQEKtbqIBuVH7YOVjuZnlfL5SDeyPTabeAcyHGX9V6qszH7r7UshLIQ9rL/DahA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9KLeFOMWatFt8SN6C3PshD9uxl2wt61r4ml8StiVvkG1JAzlz6
	WsXM1ysLZNkEm7tarlxissijyHPdMlWiuM3/JdjYVM7E3kKs5HKaneg=
X-Gm-Gg: AZFdTZeZflxhLeSmwyKnW9YHRMFCKQHSWPSTJMmyly8Lvys8doQlrkly1tGHigZ6Lse
	Slz3FzTOxAgFI8kCB/1uzxN9cn8w3YJ5Uxg+S7UKlq9HpaztqHfdFpMaByiSml4qSXqblhZxr9W
	GiZow1gdYBb9kl5DdMkGj0PFeUrnlCJUqnXH4rxB4jGlpmc9Mt7HRBhp7W8alEuiIKmVww4ML7J
	vVP3nZEEZ9NUpCj6wzHmqKt9ADka3mFW4cHdqXr0i2CTMo9jXWGGcg7ssmlOPnsvFvMakR/qIaT
	C7Gbto/IMBqBPAbZ6cti5ZwkFjE/uy1CvAEExXoguxHCsmLf4VAhw1/LH08hNyb/OY/f28HF9JR
	XtR/iDi4CVimKVx7H9rzd4jZ+fpe9lLB0mbGf+JmDj7mCR6QRsVxlU4Px2wcdUB7jv5XxCGo+S1
	NuSxt5+CoTquGDFaYVKp/JPAppoFN1G4gQVIDfg87O6Ro5wKjHHUsRfkL/tGA15zIPRhDcEHWu3
	Xfl9RP9EwJ+OxsU6/81uvJO0uR2UyMWJCyoijUWFIBDnu/MGeLQNVk2fJ3OmJ2dnRhlQ4ciL6xu
	WWrD6EJR+CwvXTob5T36leU0jSWol7cTyj6WutK6YgI8QWTA/xu1yZRTSc+1jQVPvoN9xFYaij+
	gz5khqNW0ZR/YiuuyxJb/NDurNAQ34bSgIiIE8xwayr4LxFxDUWFXiGrC+e0RMkkBTpmCqKyHje
	YKLJHGIYoPSRJUDpcoUQ/CoCLkU5qNCOxFe02S
X-Received: by 2002:a5d:5e85:0:b0:492:b5d9:f627 with SMTP id ffacd0b85a97d-4abb6eed70bmr60916763f8f.46.1796076473582;
        Mon, 30 Nov 2026 14:07:53 -0800 (PST)
Received: from sissix.lzampier.com (brnt-07-b2-v4wan-169820-cust69.vm7.cable.virginm.net. [81.102.32.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm66589960f8f.1.2026.11.30.14.07.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:07:53 -0800 (PST)
From: Lucas Zampieri <lcasmz54@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org
Cc: Lucas Zampieri <lcasmz54@gmail.com>,
	Devin Wittmayer <lucid_duck@justthetip.ca>,
	=?UTF-8?q?N=C3=ADcolas=20F=2E=20R=2E=20A=2E=20Prado?= <nfraprado@collabora.com>
Subject: [PATCH rtw-next] wifi: rtw89: usb: shorten the RX aggregation hold on RTL8852CU over USB 3
Date: Mon, 30 Nov 2026 22:07:52 +0000
Message-ID: <20261130220752.596129-1-lcasmz54@gmail.com>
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

The RTL8852CU holds received frames for up to a millisecond before
handing them to the host. On USB 3 that adds up to a millisecond to
every round trip. Commit 83de3a16c7b3 ("wifi: rtw89: usb: shorten the
RX aggregation hold on RTL8922AU over USB 3") fixed the same value for
the RTL8922AU and notes that it was carried over from the RTL8852CU.

Shorten the hold on USB 3 only, as that commit does. USB 2 keeps the
long hold.

Tested with a Valve Steam Frame. Its wireless adapter (28de:2432,
RTL8852CU) is on USB 3 as a client of the headset's access point,
6 GHz 160 MHz, power save off:

                              before   after
  round trip, median            3.65    2.60   ms
  USB interrupts, UDP 200M      2070    4880   /s
  irq+softirq, UDP 200M         15.0    15.9   % of one core

The round trip is the median of 400 pings at 10 ms intervals, repeated
with the module swapped between runs. TCP download throughput is
unchanged within run-to-run noise, 1.1 to 1.4 Gbit/s with either
value, and UDP download at 200 Mbit/s shows no added loss.

Signed-off-by: Lucas Zampieri <lcasmz54@gmail.com>
---
 drivers/net/wireless/realtek/rtw89/usb.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/usb.c b/drivers/net/wireless/realtek/rtw89/usb.c
index 8dc2c93e502e..17b88f02ba7f 100644
--- a/drivers/net/wireless/realtek/rtw89/usb.c
+++ b/drivers/net/wireless/realtek/rtw89/usb.c
@@ -808,10 +808,15 @@ static void rtw89_usb_rx_agg_cfg_v1(struct rtw89_dev *rtwdev)
 
 static void rtw89_usb_rx_agg_cfg_v2(struct rtw89_dev *rtwdev)
 {
-	const u32 rxagg_0 = FIELD_PREP_CONST(B_AX_RXAGG_0_EN, 1) |
-			    FIELD_PREP_CONST(B_AX_RXAGG_0_NUM_TH, 255) |
-			    FIELD_PREP_CONST(B_AX_RXAGG_0_TIME_32US_TH, 32) |
-			    FIELD_PREP_CONST(B_AX_RXAGG_0_BUF_SZ_1K, 20);
+	struct rtw89_usb *rtwusb = rtw89_usb_priv(rtwdev);
+	u32 rxagg_0 = FIELD_PREP_CONST(B_AX_RXAGG_0_EN, 1) |
+		      FIELD_PREP_CONST(B_AX_RXAGG_0_NUM_TH, 255) |
+		      FIELD_PREP_CONST(B_AX_RXAGG_0_BUF_SZ_1K, 20);
+
+	if (rtwusb->udev->speed == USB_SPEED_SUPER)
+		rxagg_0 |= FIELD_PREP_CONST(B_AX_RXAGG_0_TIME_32US_TH, 1);
+	else
+		rxagg_0 |= FIELD_PREP_CONST(B_AX_RXAGG_0_TIME_32US_TH, 32);
 
 	rtw89_write32(rtwdev, R_AX_RXAGG_0_V1, rxagg_0);
 	rtw89_write32(rtwdev, R_AX_RXAGG_1_V1, 0x1F);

base-commit: ae6b9e98b9045e47f609ec2a8197a3f3109627cb
-- 
2.56.1
