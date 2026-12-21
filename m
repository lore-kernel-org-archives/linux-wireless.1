Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873328;
	b=Jct9VZhXOk0hj3FLVoZl8yhfR40Urg6K/wQpcZvZYmMgR1jgr0H7JroY0rp2Yh2BFoYb
	 P29Y4/fWV0I7ihwl8FEcnXGvtGPhVPEC6EOaeWzAb5N7B22+Hy/leaVYWAITdafz6KmHH
	 mVwBsqeYma5oKoHXbHy42BgZeZmINl6la4q1pMQSKb7kOaqx09KTK1HGL7KbRHZVMS62z
	 7nc/6jVAoe2XgCdAyeWaUmiparwn/V6w1qiu2gSw2p/7yzBdW39BexZZONKws0fltXamr
	 oMvcJaDtdLSxDNMjX/leX7MTOytkUE2mxDD8uUrCo/i2z5+QSN+vgx+Rnwc/XuGmJvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SmPqgxKvXqntf41QstBt3cLOoNHEfj7ZYdLuzFwMSNM=;
	b=OzB4p07DNTidKYOW6iuhSSipDMepPaiYZJZwrSYS0QguhgjwQnUCS36VW6DlLhXyrU8V
	 QhaEowdYEhtJ1mFnwlm1GbDSioGTtJqxsjfKEb/Ufctfd2UinqrGUaU2aMhHYp2SYytcD
	 bBDbqqJkxB7p1PgNV7Eb4bvXWp1RdZel6bam84190ve9NAhJSx13X5IRDRNPFJVj4cvF0
	 4+e/W81f9fxyiGN+4omDEI7xanKm4IOvBb2aFqDP8p7mhx16wv09y98ACJQCPT4FrW45/
	 z7Cz2KvvH0NV7MDW5SEz9rXQMqw9xNiESY/zPvZ6Rm7sva1sxQGCeuCjfUg+JG10C5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vVCbh/Mf";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 237CB606F9C2
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 17:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 237CB606F9C2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vVCbh/Mf
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-49d05d51553so29672375e9.2
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 09:15:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797873326; x=1798478126; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SmPqgxKvXqntf41QstBt3cLOoNHEfj7ZYdLuzFwMSNM=;
        b=vVCbh/Mfq7myXEO5WdOynthPIBwYtW8i7xFwItjGZDbtY9Zp530nGuAiwup3GntFpu
         YV4osvTwHxZV0rA6iy2jLsdSZkM6iZdSCwADBVj797oPg8M6W/kcPv1nE3oz2SnTb47b
         NnfxLz66EDDNewjwmnJSQijA4b4Q657N+qVuRrj2XRK5mZipSyJpINPCbIm1T/zUbBH7
         9LbQJr/XcxhVd5M9Bn9286uux05QTVbiYMm1inH8tsNvnr61kO1jijJmNR/Uq4HnSlcD
         ynr0nvz/mtMmneH1oOUoAaw9W9fAGYpw9uvEheu5jjm54ub9rAufr8K7uGBh+IAR0ek3
         HNEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873326; x=1798478126;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SmPqgxKvXqntf41QstBt3cLOoNHEfj7ZYdLuzFwMSNM=;
        b=Ol+F4wYscIwS4zSQRU5TefomSbr1vL3vyXkLv1ZyoS79/HwOjxZrOBXbg+IS9ippPr
         PDHnrI7UrHj9z0VNX2dyAvT8zpV+VWSvxri9Gk0UbkKXNfn35AouJkkE5e9VeSjiFFQR
         8ZHXAF57G9F68T++HmnQ9y6FV9DJz/XI7QZtBjjkxtqs7Srgp6lfb1fXt9bBsKIjukx8
         kozj4O0558gf9jGDFx0yztxJnSZIjE98cZ4q5EBo4wJCIHMRNslZamBlMFpisWS4LOVN
         K9a+WCMxhLgAwjmcT3xlSWoqMNYomnNHUvinUH2PxoXulBD+ZxbpsvsBSJOEZD9e1O2Z
         57sQ==
X-Forwarded-Encrypted: i=1; AL+hErG+hRrwviaH7QRRvIRRPakByr4MhuaXI221jYiEUqif7VkCafMK96rxOy2UlTRS6YTyFJ4cPFoSp+mb7J2l9A==@vger.kernel.org
X-Gm-Message-State: AB4q+uG05xboRIMQyGPOPkJige1YuKP20NwbjtyyTdymwQRS/lLOC8ZZ
	56e+mllA0fYg2eyRUf8pPujRE4aslQwh/u05kNEIeue6fQCBlKHXiZmFbRmxDT0+
X-Gm-Gg: AZFdTZeImMWIt+1wEIp5F7P8pCTKgZzvzxGqmqyg1YjIO1oUqJCkWUSA5IZ2Z9lG2D6
	t3GgGXe8WlA7qXXS8mazzcLwENUEr3jqf/nupoOCM2KzzdkeXgexzdiG4LfV0J57NS5HHvMj18Q
	yAO2ZQ3+c95hQyaT8jBnN079HxregPe0NfayswPSvB7jOV9OMqctvlIEl/ouoN8HK2HDL7c421u
	+us04cOVIhSkU+RKp5r2z2YikFMO9H+3UHO2rHL8W7tYM3q9i6KRcln2BuoF/nSOfRpdJH/kiA1
	lq2h4kMoGhzYoS+cAK4jOdlJ9jPNIhq6hBqTEfgg7XMY3NXgm8xnWI//5/1T3zhpGeV2587B/Sc
	xePtNBpg0JhB40SqckNVgULcOiOLC11R7TVArCKaTrZ6gsdOeJkIHAR5w+BKtS8J8sI8Xpck+tJ
	DHI6YrMfWFuxLXCtzEQt0elit/bQseFyBER8LK8dT1r3TFYqNrPi4Mxs5fBbTG3gt9MON3nrNrE
	7b84SKgFaHvL5bqDxVSjIm5cr8IHnAvb2Kyy15RCtGHIaeeJy++Lcc+Sb7FX9u4XJ1YXjkVtZtO
	2r9KufNaOr4nH2wwI1gBdyJ8N4i42noaqga6/jvLwqX8XuCHKj5m9svrdK7lpLOe0mxu7R5i7Ku
	3fZ8+74DuWJ39lZtT1FLYHyD6x1XMkcbqyRFK1zVHrbNZjd9CPU4qpb8mdA8xlNNqe14JlHkJMs
	4G1Prq6Qm7FNddzf3UwEd/T5cB4vbCgsZwT/cIgEZGsxDXBR66hhW2loCv1A+z/o+Lo+/xDpBf+
	IA=
X-Received: by 2002:a05:600c:828c:b0:4bd:b82a:3f3f with SMTP id 5b1f17b1804b1-4bdb82a41b1mr95477565e9.3.1797873326362;
        Mon, 21 Dec 2026 09:15:26 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-5c8c-ca53-4fb6-d200.ipv6.o2.cz. [2a00:1028:8388:a84e:5c8c:ca53:4fb6:d200])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm218320795e9.2.2026.12.21.09.15.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 09:15:26 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	linux-wireless@vger.kernel.org
Subject: rtw89: 8851bu as AP on 2.4 GHz stalls, station RSSI stays 0
Date: Mon, 21 Dec 2026 18:15:25 +0100
Message-ID: <20261221171525.98755-1-pepe.schlehofer@gmail.com>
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

Hi Ping-Ke,

I use a BrosTrend AX900 (RTL8851BU, 0bda:b851) as an AP on a Turris
Omnia with OpenWrt main (kernel 6.18.64, backports 7.2 plus a few rtw89
USB patches from 7.4, firmware 0.29.41.5). On 2.4 GHz channel 1 the
client connects, but pings take seconds or get lost, the client reports
beacon loss and the driver logs "timed out to flush queues" when the
client leaves. The same adapter works fine as a station on 2.4 GHz and
as an AP on 5 GHz.

In AP mode the driver never gets an RSSI for the station. phy_info
shows "RSSI: -110 dBm (raw=0)" on both bands. With rssi_min at 0,
rtw89_phy_edcca_get_thre_by_rssi() falls back to EDCCA_TH_L2H_LB and
the driver logs "EDCCA_th = 66", which I read as -62 dBm. The EDCCA
report on channel 1 here is around -60 to -66 dBm with the FB and p20
flags set, so the AP hardly transmits. I don't know where this energy
comes from. The client is an RTL8922AU on USB 3 on the same board.
5 GHz is probably just quieter here. When I disconnect the client, set
bit 0 (RTW89_DM_DYNAMIC_EDCCA) in disable_dm and connect again, the
threshold should stay at EDCCA_MAX, and I get 20 of 20 pings and about
100 Mbit/s both ways. With disable_dm back at 0 the threshold goes back
to 66 and the delays return.

The RSSI stays 0 because the PPDU status packets from this chip come
with the short RX descriptor (long_rxdesc 0), and
rtw89_core_query_rxdesc() returns before it reads the mac_id. A debug
print shows mac_id 0 for these packets, while the station has
mac_id 1, so rtw89_core_rx_process_phy_ppdu_iter() never matches. In
station mode the AP has mac_id 0, which is why it works there.
rtw89_core_rx_process_mac_ppdu() takes the mac_id from rxinfo_user
only for RTL8922A and RTL8922D. The RTL8922AU works as an AP on
channel 1 in the same box, which would fit. As a test I did the same
for AX chips:

--- a/drivers/net/wireless/realtek/rtw89/core.c
+++ b/drivers/net/wireless/realtek/rtw89/core.c
@@ -1989,7 +1989,7 @@ static int rtw89_core_rx_process_mac_ppdu(struct rtw89_dev *rtwdev,
 		/* For WiFi 7 chips, RXWD.mac_id of PPDU status is not set
 		 * by hardware, so update mac_id by rxinfo_user[].mac_id.
 		 */
-		if (chip->chip_id == RTL8922A)
+		if (chip->chip_id == RTL8922A || chip->chip_gen == RTW89_CHIP_AX)
 			phy_ppdu->mac_id =
 				le32_get_bits(user->w0, RTW89_RXINFO_USER_MACID);
 		else if (chip->chip_id == RTL8922D)

With this, channel 1 with the normal dynamic EDCCA gives 20 of 20 pings
(avg 3.8 ms), 102 Mbit/s up and 109 Mbit/s down, and phy_info shows
-30 dBm. It was one run with one station, and I only have this USB
adapter, no AX PCIe card. The code looks the same in v7.4-rc3.

Is the mac_id in rxinfo_user valid on AX chips, or should the short
descriptor case be handled in another way? If this is the right
direction, I can send a proper patch.

Thanks,
Josef
