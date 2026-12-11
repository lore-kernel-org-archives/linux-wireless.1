Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986898;
	b=sSRAHRYlmoF5YU0DWK2DoonO+Xeep04hhb2E0tdB7mWg+hw5h7qghFtyblO/rJiLSsar
	 5hreOiahRHESirMKDWDKxuOxBRe4/iX+C2dDEkZLjKkGHIZEk1kTj0rR+UO0YU46HZQtr
	 YUKOjUe1xVitBDBhVs1SsKHNRhvUAUCwKjaaN8j0WC2BLawERCk2j6HUKYbvT3Ig7ErXn
	 sLJ5ExyIUtuUCtZpwaigZLAlqz/VaRlwEyMYSjJU3UItg7Sn0wbaVkUBAs7hqVc0Oh7sR
	 2lgiE68qzizw8WmTZFjp9ObnwIAjSLdy3wv14bEcsCASZa6UTrRdYPWOschImYltodw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Xoi2mTErUT5VaZhCjdphhqfvPr4cfgcIQWdb47MDHCc=;
	b=t36R23j0ayMgdFXH9n77mFllzgh3a4h8EeFRGG6TDsDO5EpAlnY+miE2CKuc0UmtrOfC
	 OICXl1UOUBpN0/qdKXV4JXyZkOPxa7x8rYL/BcpxtjZ0aF7bUg9A2bZmbmvU6erIM92Zw
	 FX5CpEKaayqLIVV6UWueH6RZq/3z34+1ip0O6kC6Tt5EO2tSB2eqfTArZ4dH6swQXqgSJ
	 Mp4DxTU/uRqVFzRWbwitgOnjw9UHI783t2iVUNQlLuO2zV1ep/oZr/hLtxQ9vvO/nQoYM
	 oRbz+kmok9XrqeYnQzWasPO7M6VBeeuy4VW29O9juqC/y2nhL1z8Ze2SGK/slrtirPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=adbeFVF9;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E4B606A330
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 11:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E4B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=adbeFVF9
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso766883a12.2
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 03:01:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796986896; x=1797591696; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xoi2mTErUT5VaZhCjdphhqfvPr4cfgcIQWdb47MDHCc=;
        b=adbeFVF9oNA7HYmZiCMM7/0pltZ6PRAcLcxDk5o+TvUOFmOBcfZ3I4kPkhVYWV204v
         7KSkyH8MonWq9uo8n3Oj6EyQrsH7NhIgDC0V+9A5S8HqtArQimT3W2LJVjXNtjurmoT1
         LN70+ovyXvsWu6+Se/EEjmXRHHVd1TlEfA2pbZGjqz906pYnHaJXxVrbJTv4iJXJlS0+
         u33hBzaqJ2+jBnIJLOA/lf5jEedvpObjr8uWlEauad0eP3qNM5vjGcSVFS0V8xgXOw0P
         qOddTSoQVC1BVEv3rVP8nJZmrfsDo/WMFZPnCS9WhZdxt/TOLo+2h1yVXs6vFlsJj4JH
         4MiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986896; x=1797591696;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xoi2mTErUT5VaZhCjdphhqfvPr4cfgcIQWdb47MDHCc=;
        b=hM/4d/tLsPSGH1WH8kteW+OdEivfDB72ytmJHHHeo4F+ZozJuJYhf41jWS1cKdbavo
         h+LRrXC6xUMQ0yoeN2qtV9c67xd+57NTzvSfBSnsDN1Xg++QLEvfwVsF6x4foQt+4CTZ
         ZG5bo4MK+p84TfxXuBX2D6esihqpnarRxCJI6NPnvaSdPEj0YiKcQlJ7RQtYCAWO0QRg
         38GvDVyDCB4zGp+PDz/PzsSJPvbgp0ZBeAVp7D6pLG8XYCD0c2wNp2FlKhjIq6NE6SPG
         gx8lMRrKyLCU2AxkFtBtVTaEKJAQ+khqDVC/ep7P6sBIljO48ADXmYmQDHd1FZfaKgxX
         CKaA==
X-Gm-Message-State: AB4q+uEHk0cI67a0hBiC9IhCtfnWumNxTlroBysOOxbeNpX1TqcMCbUJ
	tCowLxh3ywK9oRPgOoFN9j83zeyaSchl6uynuaYrT2NnkwDqsOk6aMpA1j37rnH6
X-Gm-Gg: AZFdTZcEu5WB+/gCzu5dbhqVDVYjTsZAPwRFZys61uXOXtP7568Y01SOk/hGGl5tCMP
	jTPEgjCEWFKG5lbDprCZ7GYOGPmrlbHjbkpDF/LZe2TMSrTr9Ko8j75cOzAOe0/f1FUDs4yM9Z3
	M7RusfD0cRwAlq5Ix7W34muLdmAdDlsb60qgKPEsf73RsBQTacDFS1d7UPZ1XDY4D60KtSq6jfr
	FIwXl8wfmiFSceSf6YCrXvz3a9EX2rm0Vy3mZOm2fohFZjkVWNIYbyLOGGS3hzWgW7VUSPCooTB
	Vr4hSBLON9p3eYXK9tngpcOFELRrnKHsf1bYrtIiDH3lmkbqDj4YBoZ5pfQ1jJMsYkpnXHNGGkb
	s3Q3r3rrNxZAvQHRVWX5N2i1uAYE6xAg2kXKEv2BknkwdXyRE5nbCawVrTelQTU7OG9eIUD+Ora
	5Xs+iIZKi6AaSwrlBIcO7VndjnprWOtPpdgSrnKRrWD9vWbRtotyomi01csAtadU7lp3EsoX2Ii
	FCplD4E/ZJUZj7J6CSIdl9wwA+RWuq0UddDG5zpS1u58krWr+s5e2PoAGHKwm5jMUfQAe5YZiGy
	ydyfU5N4SrJzqJO6Xc5mUdNah7xFvtTAbBgcYf8RGvvAQdha4FLt/GsA9/Mv9+eiWA==
X-Received: by 2002:a05:6402:f06:b0:6b7:b12e:1638 with SMTP id 4fb4d7f45d1cf-6c16ce85d53mr999149a12.37.1796986896135;
        Fri, 11 Dec 2026 03:01:36 -0800 (PST)
Received: from zenbook14 ([212.104.185.38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243ce3esm6371793f8f.39.2026.12.11.03.01.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:01:35 -0800 (PST)
From: HexTheCode <alopezgarcia380@gmail.com>
To: Stanislaw Gruszka <stf_xl@wp.pl>
Cc: linux-wireless@vger.kernel.org,
	HexTheCode <alopezgarcia380@gmail.com>
Subject: [PATCH wireless-next 1/3] wifi: rt2x00: rt2800pci: don't put the MCU to sleep while the DMA is busy
Date: Fri, 11 Dec 2026 12:01:12 +0100
Message-ID: <20261211110114.21557-2-alopezgarcia380@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211110114.21557-1-alopezgarcia380@gmail.com>
References: <20261211110114.21557-1-alopezgarcia380@gmail.com>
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

On a RT2790 (RT2872 rev 0200, RF 0003) with power save enabled, bursty
traffic such as video streaming hangs both DMA engines after a few
minutes (1.5 to 10 minutes in my tests): WPDMA_GLO_CFG stays at 0x6f
(TX and RX busy), no more interrupts arrive, received frames pile up in
the PBF (TXRXQ_PCNT) and mac80211 drops the connection. Reloading the
driver then fails with "WPDMA TX/RX busy" until the device is power
cycled (suspend/resume).

Power save is off by default on rt2800pci since commit 93b6bd26b74e
("rt2x00: Disable powersaving for rt61pci and rt2800pci."), but
NetworkManager enables it for every connection, so users still get it.

A trace of the PS transitions and MCU commands, captured with debug
instrumentation, shows that the hang starts when MCU_SLEEP is written
while WPDMA_GLO_CFG reports the TX DMA busy (0x67). About 150 ms later
the RX DMA hangs too. Of 47 sleep requests in one trace, 43 found the
DMA idle, 3 found it busy when mac80211 asked to sleep but idle a few
microseconds later when MCU_SLEEP was written, and the only one that
wrote MCU_SLEEP with the TX DMA busy caused the hang. The same sequence
was seen in every hang that was traced.

Before writing MCU_SLEEP, wait up to 2 ms for the DMA to go idle and
for all TX rings to be drained (CTX_IDX == DTX_IDX). If that does not
happen, stay awake: it only costs some power.

Tested with video streaming in Firefox and power save on: no hang in
37 minutes (with an equivalent debug build; the wait was needed 48
times out of 2344 sleeps, and the DMA always went idle within 2 ms),
41 minutes and 34 minutes (this series). The "stay awake" path was
never taken in these tests.

This patch was developed with the help of an AI coding assistant, see
the cover letter.

Fixes: a9b3a9f7214b ("rt2x00: Implement support for rt2800pci")
Signed-off-by: HexTheCode <alopezgarcia380@gmail.com>
---
 .../net/wireless/ralink/rt2x00/rt2800pci.c    | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/drivers/net/wireless/ralink/rt2x00/rt2800pci.c b/drivers/net/wireless/ralink/rt2x00/rt2800pci.c
index 2596b9fcc..9bf4b4023 100644
--- a/drivers/net/wireless/ralink/rt2x00/rt2800pci.c
+++ b/drivers/net/wireless/ralink/rt2x00/rt2800pci.c
@@ -21,6 +21,7 @@
 #include <linux/delay.h>
 #include <linux/etherdevice.h>
 #include <linux/init.h>
+#include <linux/iopoll.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/pci.h>
@@ -214,14 +215,47 @@ static int rt2800pci_enable_radio(struct rt2x00_dev *rt2x00dev)
 	return retval;
 }
 
+static bool rt2800pci_dma_idle(struct rt2x00_dev *rt2x00dev)
+{
+	unsigned int i;
+	u32 reg;
+
+	reg = rt2x00mmio_register_read(rt2x00dev, WPDMA_GLO_CFG);
+	if (rt2x00_get_field32(reg, WPDMA_GLO_CFG_TX_DMA_BUSY) ||
+	    rt2x00_get_field32(reg, WPDMA_GLO_CFG_RX_DMA_BUSY))
+		return false;
+
+	for (i = 0; i < 6; i++)
+		if (rt2x00mmio_register_read(rt2x00dev, TX_CTX_IDX(i)) !=
+		    rt2x00mmio_register_read(rt2x00dev, TX_DTX_IDX(i)))
+			return false;
+
+	return true;
+}
+
 static int rt2800pci_set_state(struct rt2x00_dev *rt2x00dev,
 			       enum dev_state state)
 {
+	bool idle;
+
 	if (state == STATE_AWAKE) {
 		rt2800_mcu_request(rt2x00dev, MCU_WAKEUP, TOKEN_WAKEUP,
 				   0, 0x02);
 		rt2800pci_mcu_status(rt2x00dev, TOKEN_WAKEUP);
 	} else if (state == STATE_SLEEP) {
+		/*
+		 * If the MCU is put to sleep while the DMA engine is still
+		 * moving a frame, the engine stays busy forever and no frame
+		 * is transmitted or received anymore. Wait for the DMA to go
+		 * idle and for all TX rings to be drained first. If that does
+		 * not happen in time, just stay awake: it only costs power.
+		 */
+		if (read_poll_timeout(rt2800pci_dma_idle, idle, idle, 10, 2000,
+				      false, rt2x00dev)) {
+			rt2x00_dbg(rt2x00dev, "DMA busy, not entering sleep\n");
+			return 0;
+		}
+
 		rt2x00mmio_register_write(rt2x00dev, H2M_MAILBOX_STATUS,
 					  0xffffffff);
 		rt2x00mmio_register_write(rt2x00dev, H2M_MAILBOX_CID,
-- 
2.56.1

