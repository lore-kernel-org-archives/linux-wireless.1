Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156669;
	b=oNf8i4TK6eWov9B2PTQV7YzgTfJa7FKqXUP3H4rCdcFjU+64v7cTElfepC5bec64Lne9
	 TP5H0o4niMqpIgOBxUJnYCSaMP+JdgrovUh6K7Uh176Hkm5KvVPZCFXAP8t+V1H9GaTO/
	 YcUcGhnXiY05uGfn4o0KIl6rDMe/DnAuh7I3eDMMZYstZExFYRxmOjCvNG/B47phBma51
	 0UT8lmuh5aU7V086X73+XR/sbD4ff0MwN1C8AZzK9pVK+4kbqWI8GoAtpYl84LpFNdAkO
	 SGRAoHqeCMK83xROWL79pfT7+TYGTVLyYG0N82VDQacbXNZY11jHQv73WBIzPdgDxYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=hzul6HRL5B3h2iQH08G8ya72dC/7boKYTEebxS/proI=;
	b=H1l55YiCghQP7bSkPNnahLVqU2F3TjlXGdZK9jV13KTMsJffeeBFsxZ5UCLcbjYQ5VGe
	 fVASqWK6WLuzKfcnpS7ADOjLr9+4pCAHpPjX4+iv7YH2dK11er656dnLbYDovV/C24hT1
	 Hzd3+cKxXw4G8H3zuuIyPHAPsHROCYH4sOW5mqXqWkkDbHFrsk1PIYn2OoKxyIIybzwqz
	 OqpF+/0gbUWqK8S6ESX5tRK0RpwMG71or+1oVSyOBRzwM/KbonbcBTqjUde6c8N9uJ6Mi
	 VB5BpNOGsT2GQ4ZsrWU+lcSzwQbjte12sNry4rXdgeM7lst2Z0qZgtJSZ8QH1UE0FRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trailofbits.com;
	spf=pass smtp.mailfrom=trailofbits.com;
	dkim=pass header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=TIYCUP84;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E07606A31A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 20:24:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79E07606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=TIYCUP84
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3869f03af6aso11541707eec.1
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 12:24:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=trailofbits.com; s=google; t=1796156668; x=1796761468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hzul6HRL5B3h2iQH08G8ya72dC/7boKYTEebxS/proI=;
        b=TIYCUP84Ar5DY4bXQOO74ssKKNXZuqRRkP/eKYKZenuDtjqfeexljsMJ7TcPVBD/QP
         209FqPrsgbySeRvYY+t5J0q+xbYD60bGeHwXqRm0YhlVO2li/8EJlDHQRjwEjMeHJlDs
         NBO0sZ6uQvXhkPNq1QWuMxypIhYpXw8PTaCIlUL1pqcgU6wCXrV6eCI1Fiu/yTXdTpaJ
         gevYbCJKMSEoKIToBUanknvXSc/8kjqHlqU9OGUzaRXF0Tho/fq4VTVkWl00Vjrq2+Km
         A7Ua5ZpA8CYtoRpXMz3uutrUtEciNf5eIzKBVySF2hLMvmgdAr5R2bifi2CVY7BtAXum
         jkog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156668; x=1796761468;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzul6HRL5B3h2iQH08G8ya72dC/7boKYTEebxS/proI=;
        b=KeWso2AvjZAVt1noveMPWyaliyfAJRnp6Gys3QVAARRAcrzcEymemdaddl/gfLBwOo
         LG1HN3Pq+vj8lnnkdDfsV7q3o4KfLiBPhxg+dUKg1Izlxn3sh6vi6QYXZxriBer248lD
         3xlhrLKASLsGcrwlD8v7s2lcxFxrDbkmdMjjnJCsbRKDx4ktLhEm1ztQvgwnmBZ/kBQz
         1aKzzh4ovCvrntu5r5kaUShfI4oCKGNhu+aPwWjlDFyQAgwtdpni4iTdVClBZGGcK7Ve
         rfwc05IxOsObrp3SzAJV9RPtNXsyE0iTgMK+5NMiLLUdYuImdj0899oYA60J+KQLLFre
         s7/g==
X-Gm-Message-State: APuU4Z+JxE1gItIMshxhs44Ni981/UifyFSuiQn7N+cDA3UkN/pS8uQk
	MnEsSDckCmvhX77a/xGTDXeCVckrwpz++6yN05RFZYUU+e9ElbaKZ/2sxifGAfWedGN/AWmGYUB
	EisqY
X-Gm-Gg: AZFdTZdMKkkM5Gf6e02nq1pBklBbfdefiS/OkdndatuluanWTw0HO1q2c+cH+IH3lh0
	4aZynVcvf7oVhJSSDJpQ1WLr5cFjCAQxR3K9XqeAVRdciOVOG/zci+xymZgFYhjnJS164O/fFKQ
	+RH8tupOm2t12yeOBNR2N8H9kFnS927rwv4lIExQOtkWamg2R0tzq75ZUJhFgenKFMK2PVnPw9o
	79VHkT9dBkNxCP0Hv+GHfNbrzpWUyPYdXkwqjgxjYXoo70CCiQcGqmXrEe7xfkr9j5F630mnc5q
	HlbImTYG5hRaH4nZ+DAu9aHhmdd8U3CQfjnC8VC9/BiEDoguT6NAxTBVwZWkhow55dnx3RsjGnK
	bNY9D7Qko56wP9kb2jK7twa7s3TyDAzwQe9T3jBZF+TM0Or4y/MTz7gUBpPkx8tZaCZkLGRgyF7
	L7AAyeGmQB5XQs66ckbKaVocLI0vSnv6VOj/xhOFsuMRgUnOMPxxsZiV7O18ErfpAxjBOvcKMY9
	UV6AbHnGqHg5OdZwjodnEGAZcmtu0la0LowtChWrUcV8f60RyPoG6A70GzP1gEUnzGZ8x8aD8M9
	KnNemZjQibGxUqnyJxwgYaty1iSh1s0SlGBx8Keoup/OGu4sMu9V51pPZD4BisB8++Moi5J/0rg
	WPlIc4xeNeL16tHTTm5QyFp+V
X-Received: by 2002:a05:693c:414b:20b0:386:a10b:f709 with SMTP id 5a478bee46e88-386a10bf99bmr35102089eec.21.1796156668312;
        Tue, 01 Dec 2026 12:24:28 -0800 (PST)
Received: from localhost.localdomain ([2603:8003:6d40:6669:64d9:8f5c:3d5:8f62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm117480463eec.6.2026.12.01.12.24.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 12:24:27 -0800 (PST)
From: Artem Dinaburg <artem@trailofbits.com>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH] wifi: rtw89: usb: cancel TX URBs on probe failure
Date: Tue,  1 Dec 2026 15:24:25 -0500
Message-ID: <20261201202421.32470.11331.01-rtw89-usb-probe-tx-anchor-patch@trailofbits.com>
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

Chip information setup can leave firmware TX URBs pending when USB probe
fails. The error path then frees the USB private state while those URBs
still reference its TX anchor.

Cancel pending TX URBs before core teardown, as the disconnect path does.

Found and fixed with AI assistance; validated with a KASAN-enabled
kernel build.

Fixes: 26a42d804aa8 ("wifi: rtw89: usb: anchor TX URBs")
Cc: stable@vger.kernel.org
Signed-off-by: Artem Dinaburg <artem@trailofbits.com>
---
KASAN report from a USB emulation replay of a failed probe:

  rtw89_8852bu ... failed to setup chip information
  rtw89_8852bu ... probe with driver rtw89_8852bu failed with error -110
  BUG: KASAN: slab-use-after-free in usb_anchor_suspend_wakeups+0x1b/0x30
  Write of size 4 ...

A reproducer is available privately on request.

 drivers/net/wireless/realtek/rtw89/usb.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/realtek/rtw89/usb.c b/drivers/net/wireless/realtek/rtw89/usb.c
index 8dc2c93e502e..38d2a92fb984 100644
--- a/drivers/net/wireless/realtek/rtw89/usb.c
+++ b/drivers/net/wireless/realtek/rtw89/usb.c
@@ -1288,6 +1288,7 @@ int rtw89_usb_probe(struct usb_interface *intf,
 	return 0;
 
 err_core_deinit:
+	rtw89_usb_cancel_tx_bufs(rtwusb);
 	rtw89_core_deinit(rtwdev);
 err_deinit_rx:
 	rtw89_usb_deinit_rx(rtwdev);
-- 
2.39.5

