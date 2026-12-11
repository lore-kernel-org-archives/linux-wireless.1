Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951119;
	b=Hy700kgCpqElpE3VzZewmozjNLZcLKMRKA6Z4NP+Hbe/GCg1HFglGWhbwquabizhcoKM
	 fsFihrFXvoxQr9DI3vzMnj5NWCQT+rdEINAo1ASz0MMGFT2CVgDZBiNjzBndpdJ802RJC
	 C387vcBlO5DcrtBkiRVdJ/pHNDf58rOzAzmAvw42RXNwOxCis277BoFL3y72xOUOLEc/0
	 uFaYsWxgLi6+g8mu6pR9FhSvaVcLroUsAk/6t+KZASWZKBS2WJSzu/0ljS4CNUWUww7uq
	 J3NTlfrJVFm9N2t/vYa0ALtaRHW39VEp6NgKmNWgUTZVuiZyeNPIrceCVWbSUpUOJng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1/c++dTDoVM/upvX6DXYJu3VxDkZDSvHiXPKEG+1ikg=;
	b=rEafCRchcILPPCwpsHD9VZzxFfmqt271YJsX/4+hPbzbA0T8Hw+SDQaEBAXkyt/4cJvk
	 ott2m9RqfVWjHSL/ySGHY/RwBDhEzm0PCCm+FIpWynEAAyM9+0iXuX3uKjY+v3N7QhVZD
	 PVHswfThvlWmyluFfJiSRVTddDeK0qlisKww2ESRC5cURe7yRtqHvDcBmM4NTbDIH5Yh/
	 3hxqdCpvpLkXDOqp2XuwD8s9OdHDOPo4IYvoLshzm0J8/nkTubn7KPbV7/KzVJM4YJgmr
	 v0a8OlGj31CSNnxc0/tq4RgBVfGEszqJCM6Y39WC7x6bTq0RUNERQ3V8j1hxwDJWAVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oh8V6gCs;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A4D606A681
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:05:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3A4D606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oh8V6gCs
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cc751eddf25so304731a12.3
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:05:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951118; x=1797555918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1/c++dTDoVM/upvX6DXYJu3VxDkZDSvHiXPKEG+1ikg=;
        b=oh8V6gCsYsQBXfWI3azLNo/C5OjsFzYLwlgcggmJ3CBaAt+jtY7pshGlYHhAExRcZW
         U5jrKDDV3yeT9evv+Hc2JpS4oHKzE5jbfGbW7+jxkfZQYGgXUBX8oCosXpphANALj0zg
         UWlG+Pp4kkMEJscpm/lUhiYoC1SyaaIVNPg3Z489Yu4nhid8bRWC8gCLzs+a8QLUhqYl
         iwiL7+jNGE9t4UtYeeDSzHrj3hCYA0kSbRLh97JZOx5RBXV3K5aS6vMFJdcMiQafhY+E
         GgcZ1hnO2rQUWquWCdDZb3mw19XZT5HRWx+42F+ipJXG2OjpeZGDyAO0MzSg7kDT0Kel
         w3FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951118; x=1797555918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1/c++dTDoVM/upvX6DXYJu3VxDkZDSvHiXPKEG+1ikg=;
        b=L7a4uv144wRYUeDx989zqoJFAo94sOTFZ4t2+D3Tl3rHxf/GZRk5YlBx5wwNRWS3PH
         T9E1LL7eHTGJlhJiQKOE7xJv7qGCrg5TEmn0s45HozzuzC9itGRQB6MiuLYqnmlVLNQZ
         y/VY8ucW5fj0K7HBzCtaWR+FF9/elBtgqOfU4wJFelHuRn8WGC99KXacsstb5KU3my62
         UJ9LcvDUUSKc3Y1GbsU6IrJJhvaDVg+OpAO92n1QTfOlgm2epGmeO5lMV7mIdPd0/Tsq
         U3F4Tw0sxrJfCBR3PkF/072mCvOrns4REK4M7dLF3f690JJXG5yOnjBaeEktgtzEXb+2
         KMRw==
X-Forwarded-Encrypted: i=1; AL+hErGZcqIwXFozm5ZQQytejpEsCzu76p9UmafZ5g95YvTybcqrDleBZjE+vZhpuWEqphn950MGc1dK95GTBYUofA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/LbxHCXwjgtxhouU7rmyxL2mO20nbwWLPFaNYIVTO+bo5mnUJH
	NTCEar2Jkrr+F7op8KVuK8Iz1EsDHGovwgjuqgSe3PjgujPtxtokxujo
X-Gm-Gg: AZFdTZf5hYtGXiXSZTR50zGYFSM9NaHYqp7FEyMpNG/ZeRtUDTn486kBSPVYgUa7Nul
	b20rfEOv4GIBHIsCSURFAPn4cDIhS5P7SXOkj+8b2Fdc3c+Rw2z3agOhz8vaKXLckbt9TKMbUsU
	1BkxMX8q9kmL3DwrMB0cUL7jzh7jAy+Ng8rb7qhrpqwVMSKqeBwGxcFR7p0ju5s4S9VKIek6J29
	306gDSepjXRb57QBYpsNm6Oiezkbx4rgKlc8OkeRNu4qfc5rBzy1MbmqgB36ERh0yl2doLNhDbn
	5LeTVgYTIJDOX9O7j4WfQbeUke4yi2iH5oj2I5Wgb++1Ojinm1ReKg2gUgW4nriAQQCHJ8+rGHi
	SHdMeVKDv43kHVhILYBG4M2jzqOZYSH/OZRMfR4tpH6C54nKQzlJa3URdTvyYaAzKNkceJZAnWE
	YKA6sOVwFkWBEZGelwARCHPITT9iuSe24BZoI7xnuNjS5hN1v/lNyIHW3YQWDZal2iU80e2DX95
	zQ9Mzxo75to1rrTYATWxoBEIE2p+auU01IqxTcPhfKlRcCKzMLIYakPd8oK3UrFkZ6gNOfi0Enl
	v9tNcGPFSxNi9HE99LbvldSIoZtHjlmgoKKTihmJcqx73AQNQQ0TIoxQDqeASatwGtuH3zpw4jA
	tb/VJpuN9Pohp4wN+aHp9ZJ/+TnAvnn6sllWTFho/6HyHOJH3+ChMAPm4FhCRHRGsVbglLzljQI
	g1vlt+CqfbhH+FIT3pXttLTjicLfRGPA2IXWhKjA==
X-Received: by 2002:a05:6a20:c905:b0:400:a999:d213 with SMTP id adf61e73a8af0-41f3138646emr1093919637.23.1796951118005;
        Thu, 10 Dec 2026 17:05:18 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca9578sm331872a12.23.2026.12.10.17.05.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:05:17 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v2 5/8] wifi: mt76: mt76x2u: don't wait for TX pages when draining RX in mac_stop
Date: Thu, 10 Dec 2026 17:05:02 -0800
Message-ID: <20261211010505.625785-6-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211010505.625785-1-rosenp@gmail.com>
References: <20261211010505.625785-1-rosenp@gmail.com>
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

mt76x2u_mac_stop() disables TX and RX and then waits for the RX page
counts to clear, reading 0x0430, 0x0a30 and 0x0a34 every 50 ms for up to
200 rounds. It checks every bit of 0x0a30 and 0x0a34, but the TX page
counts checked just above live there too (0x0a30 bits 7:0, 0x0a34 bits
31:24 and 15:8, as in the vendor driver). TX is already disabled at this
point, so TX pages still queued never drain, and the loop then always
runs to its limit: 10 seconds with the MAC stopped. A reporter's
MT7612U read 0x0a30 = 0x37 throughout, and stalled for about 14 seconds
after every off-channel scan, as the channel calibration that follows a
scan calls mt76x2u_mac_stop().

Leave the TX counts out of the RX check. Also poll every 1-2 ms instead
of every 50 ms: the loop still needs 11 clean reads before it gives up
waiting, which took at least 550 ms even when nothing was queued, and
the limit drops to well under a second if a count never clears.

On an MT7612U whose counts clear, mt76x2u_mac_stop() now takes 250-290
ms instead of 715 ms. That card never left TX pages behind, so the
masking was not tested against a stuck count.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Link: https://github.com/openwrt/mt76/issues/1144
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x2/usb_mac.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mac.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mac.c
index d0cb511ac6a2..740af3a1a834 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mac.c
@@ -147,14 +147,16 @@ int mt76x2u_mac_stop(struct mt76x02_dev *dev)
 		mt76_clear(dev, MT_BBP(CORE, 4), BIT(0));
 	}
 
-	/* page count on RxQ */
+	/* page count on RxQ, without the TxQ counts checked above: TX is
+	 * disabled by now, so TX pages left in the queue never drain.
+	 */
 	for (i = 0; i < 200; i++) {
 		if (!(mt76_rr(dev, 0x0430) & 0x00ff0000) &&
-		    !(mt76_rr(dev, 0x0a30) & 0xffffffff) &&
-		    !(mt76_rr(dev, 0x0a34) & 0xffffffff) &&
+		    !(mt76_rr(dev, 0x0a30) & 0xffffff00) &&
+		    !(mt76_rr(dev, 0x0a34) & 0x00ff00ff) &&
 		    ++count > 10)
 			break;
-		msleep(50);
+		usleep_range(1000, 2000);
 	}
 
 	if (!mt76_poll(dev, MT_MAC_STATUS, MT_MAC_STATUS_RX, 0, 2000))
-- 
2.56.1

