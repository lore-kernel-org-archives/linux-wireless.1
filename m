Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919147;
	b=URp1aD9bDVklBoBpNHNdp2zVBtaocd7uZ1hkjdPnv09Z3FX7h/WaAXiCer34wO6CwIlZ
	 Qyt7G6ZAuodNSxXrhUjomCt2xyUVi2r1ZIx+OduLp79A1SJptlVqEhcDXXF1LJdYhdNxG
	 hWYgZCOhc483JzS2L3UhYHFXKmx2DlY+I7lhVHbBRpxNbrcRHbOHUiswl2+ae14Yp1iJv
	 Xw02d74s5eunFHssRWzFyPnFidzGqF9oIZseEm1rHgnwYvIf/spYWVEvhESkB4FI/LFHY
	 ueSo3lFgkhzlNvSUbzuMrLKpAXUnIEv9mg9oFHN/PP1YjLyPNsQdzTxC2Dt8mL54XoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XrZUmogC7ZVLwEtVAHMG2KL460kpXsWmm76aqfBqCdg=;
	b=tnW/v3HbFgSF7RMaM+ZrrN++3+ShZJu/+7mdqWvxRCi201S8h8jFW7+hdn/6495WebWH
	 /M8Hr9no4ZEFEH8nkEkOWghNuyvVB93/n3Ey3GXiCTQRKbsZe/YA0Z8r+hvOqLu2lQ1l2
	 Acepy2FvH1G/yDUJl9weXecAgfUQLJPx+s52T1Y2fs8Q9INjuYuQ06LXmvcT0zbZs0RpD
	 m3enaBJG+8WApDhtiJ1UF+f/zZ5dBKBvXb8ntFuEdJ7EuiA9GaHr653lbNkFPTj3NqcC9
	 cRIYJ0FKkG13UGJ5gBd7Ujy5vYDxTq/Hi0zE+O89d7qY9/CQv2gLM48baKu4osF+uGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R5uvBpIS;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4833606A32D
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 16:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4833606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R5uvBpIS
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso10246025e9.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 08:12:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796919145; x=1797523945; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XrZUmogC7ZVLwEtVAHMG2KL460kpXsWmm76aqfBqCdg=;
        b=R5uvBpISgHXIodAEb9y2pL6X5IIIhg2vjcj4Z7I6JlDH/CzxNROsW4rjRKPQ2X1Bfs
         LZdEBT13Ix51LkruHF67rfyOaembs5gmMpcDGIJgMC0lnD4+WYvxTvdsxTYMGpbV4V5x
         LbQdB5QSuGW3/f6Lf7X1LmCrTMw4VbIMhVrr7377psrX7Pbi72rNBdPl92+ZHGQi4MY1
         bT/DJEZY5HKAlpkJgNiEaUH9TQHgHhaOscrRL9CQEWOe/0hacrb692QE/AL8ePQenQ31
         AIDBg5yvdov5SyAABTgeqG3B9duLpid66nkJusaBukj0g6Fr9XEx2A4RK4EZpyayPqgL
         CALA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919145; x=1797523945;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XrZUmogC7ZVLwEtVAHMG2KL460kpXsWmm76aqfBqCdg=;
        b=hEHQPBmZnyW1egpI+G2l7Iw616IJdO3EkPoaYtiltPk6jU1lZTHnauz+FPdjQm3+a2
         +1TqpdJqjM6ZxhvzfIlv44Ja+FSLCg47Pv78wfMxjK5JWvefzGSNXLIKWZaM9XK35Lap
         wkWDklQtbl5Mv61EfjTd8jCHX3OsdDutLUMfEDVC7js/t9FowqASY2EiC4xNpLNkVUpD
         B3q7MgdSTm2/AVNq6XtSx3K34egGVG47bOysxS9NLh2QJZMAolOyb2oIJFU8WuSwWX9N
         SsIqIjrCK5PxEDGZzO6vXYqgNsdEccjjK25TBsW9a4ua1Z+wpNjccQEhiFPtuNxSC+qv
         7glA==
X-Forwarded-Encrypted: i=1; AL+hErFSFzI7uj8MVEI6t5mefxHQLQg7Y9cSY9MntjcFGserUHJqS8wln/MDRml7TcG8Tqwm5h4wK+aOxEcjvTLL0Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z9I8drUz9jDFZdDET5jf9JUdFeqjcvliqCTzGfLYdhkosPtyZnB
	fa7zWjyh+102VfjhTYGKGyxuPFmXi0C4ah95uzk4t2xhYLQo66kdEPHTcbKWY97B
X-Gm-Gg: AZFdTZdwRxt6X+VxQi7QiH7bv42lw9H6zmsSJ1HwMnm/Sb2Fsm9h9KjvkKyh49gpI5x
	++iaOmeVkmi7Iq0NNmphrtdW018k7DHr9QUNFdqRkqMjb2V+/CKgCOUOfRzo/RdQabMOHu3Rg7j
	m4uDEQdStCBYRSD7nmnOm88KlLQi8A0hmxWRL/hj+G1s3/ziqyFLkGSAQ+OWFx7+rNFRJvBihN+
	yBIvA+ST8Trvn4zMrXpB6hd2R9tk+XEgo5v/fRP4bymPUvNLSUHnoQHs8tWrPAVhqNYDhTzba2b
	xkoa02kcQ3yXKegbfB3c1yXbOcIni7uG5nXTVptzs8ie3U2yjqTLHOzQQ8yVTbqELDCY3eseOfR
	65ZcpM057MR9mHl62YjnmavQRupLt+QRLC48Ba/7y2BfwgEUFypuwNETbJrqSWqBSXCR56EPfsT
	Vpb4vPoPjUdCTmDASwNo/jcI/OJyQleFHslNl/iCiz1l3nnKnZPe9ac49QDFcf4yGZO825urOdu
	aDQH7Wx5RKzhQfuucIqSFMhV6FkKGP7h9TYOCrfA7Hg+lvbftdu+LNKWAKgo8uaA0pfqfSp1l5g
	WSG8nZjT95NU6GbLtP4bQO8J2sVVzil3gBxeF6zMYQnL7xZJ0Ypn5O95
X-Received: by 2002:a05:600c:3e10:b0:4a0:20b4:ba93 with SMTP id 5b1f17b1804b1-4bc19d787f8mr62588115e9.16.1796919145035;
        Thu, 10 Dec 2026 08:12:25 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4b7508sm59461645e9.8.2026.12.10.08.12.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:12:24 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Kalle Valo <kvalo@kernel.org>,
	Taehee Yoo <ap420073@gmail.com>,
	Andrea Merello <andrea.merello@gmail.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	=?UTF-8?q?Georg=20M=C3=BCller?= <georgmueller@gmx.net>,
	Shreyansh Khajanchi <hi@shreyan.sh>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v5 9/9] wifi: rtl8xxxu: Enable AP mode for RTL8188EU
Date: Thu, 10 Dec 2026 17:12:14 +0100
Message-ID: <20261210161214.3325378-10-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210161214.3325378-1-mehmet.fide@gmail.com>
References: <20261210161214.3325378-1-mehmet.fide@gmail.com>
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

From: Shreyansh Khajanchi <hi@shreyan.sh>

With the per station rate control and the beacon fixes before this
patch, the RTL8188EU can use the AP mode implementation in core.c that
the other chips supported by this driver share. Advertise
NL80211_IFTYPE_AP.

Set max_macid_num to 32 as well, so that max_ap_assoc_sta is
initialised. The vendor driver defines NUM_STA as 32, and starts
station MAC IDs at 2 because 0 and 1 are reserved for
broadcast/multicast. This matches RTL8192CU, which also sets
max_macid_num to 32.

Known limits:
- rtl8xxxu keeps the initial gain at 0x1e and has no DIG, so many
  frames to the 8188e are retried and some clients see duplicate
  pings. Station mode has the same limit.
- The DTIM count in the beacons does not change and the multicast bit
  of the TIM is never set, so clients in power save miss most
  broadcasts, such as ARP and mDNS.

Tested with an RTL8188EUS (0bda:8179) on a Raspberry Pi Zero running
6.12 (armv6): hostapd serves a 2.4 GHz WPA2 network, clients associate
and pass traffic.

Signed-off-by: Shreyansh Khajanchi <hi@shreyan.sh>
Reviewed-by: Ping-Ke Shih <pkshih@realtek.com>
[mehmet: commit message: AP mode needs the patches before this one,
 known limits]
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---

Notes:
    v5: Shreyansh's patch instead of Georg's 4/5, with the known limits in
    the commit message

 drivers/net/wireless/realtek/rtl8xxxu/8188e.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
index bea516e49211..9ce3a09cb970 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
@@ -1897,6 +1897,8 @@ struct rtl8xxxu_fileops rtl8188eu_fops = {
 	.init_reg_pkt_life_time = 1,
 	.gen2_thermal_meter = 1,
 	.hw_feature_report = 0,
+	.supports_ap = 1,
+	.max_macid_num = 32,
 	.max_sec_cam_num = 32,
 	.adda_1t_init = 0x0b1b25a0,
 	.adda_1t_path_on = 0x0bdb25a0,
-- 
2.56.0

