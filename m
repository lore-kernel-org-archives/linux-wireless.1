Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339359;
	b=3J/WEHhUD9unAvMycV68r2gTwyDIrsEHqTg4sIURGbU2S7TYu8/6TT7mYh2IcpiyUNgf
	 VgGakXHz2Bd9nCaPKAPYYyXiJ5DMvo9GlyEiDGOmOIyonGFsqZeXeCzZ0OXpavkwkKV64
	 fqCBy5J8Jp9y/N0oRN4IOYQ1J2xMZEVIrFyFjn5tCwS5TKLR2MAme/7nG03mGORFh6Z0b
	 eS0AA/WGVbLneyq7OkNgcLe7SR3DdoL5baT9iT6uQmXnuYSu7HPzGxZT1AUAd6j7hoyBh
	 WpY3SnorH8x1Qn3jwwTw4pZiwb4plD4N96t0SG2RZOoY4JsFwwEnKYXjjc5eeVzpXlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U9ksx3ACfIh2qrKxQHNxXdvOW/U9Zy4562tpPWNhkKM=;
	b=1oa64IENnNgmt9c7GSCbTtEdYzKAnsEHeIbrBnWAwICXXvLQYAD47Bc+qAdBATvBTfta
	 DJ/XND7A8cWYf5KF5g2AtwdXJ9oUotoUNAGTRKCOCsSnFamo98gMa8dS3jpbdRIhlbKXE
	 pNPbyK9TFYu4IycRvr57c0rMv7XYaWRontjr0UjQrvGuVTh/MtT8md39qIZ6oKqkxmG/W
	 uSVDV5vMXL6TWADPRAN9/JDrED625iBpoHdNxqrdxQzURsqEnpSUneeikhQjTwA+Q6XGt
	 T602mOYikqvGNnuLPpXk2jNQSIqZZFkadXn5+FweE4JMDo2hf31vL2+PRbLd9tjTXWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SAm/2Vag";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8046606A32E
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 12:55:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8046606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SAm/2Vag
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so5460785e9.0
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 04:55:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339357; x=1797944157; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U9ksx3ACfIh2qrKxQHNxXdvOW/U9Zy4562tpPWNhkKM=;
        b=SAm/2Vagt0cuoOJOpPR6jWnx4QyFjWqShI8XwFBmz57yElhcbMLFk/vc0xm4TErhVw
         F5n2RpdJ5UvqMwpGw7uAxA12vqhJCLUE7lshQ5n+O0Y1wHy0HNXlCBjfKtSjMleL5c0k
         sGpeOUl2Jsbp64iltMsi370mfexZjpkcR2ozd58BZT5mW2f9cJ2u7IqMzIIcWPRiWXtb
         ud9sjmLLmuoYWYYIqi49WdycnZajJuj+6+lP/UfnyLQQjK9jv8PgAKcrkwhE+v35sOvI
         r/14EB9Pv4EyjAE+AltpeyZDmXAGl7aEwIISqxT4EeXbc5hOq7r60A79CY9tScxRch4M
         R7XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339357; x=1797944157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U9ksx3ACfIh2qrKxQHNxXdvOW/U9Zy4562tpPWNhkKM=;
        b=LkQwH35MlY9mctGsa8QbiuFtGq9rOk1R8ZNDo3pepd9XdbazDp5Ct61JBygYfHnm9g
         nsAZHEOGrHtdzsT2bX+TCWLFZiBk+RvMrzs91k+WMwNttl+EAhqNJucqVEPkwnG6el1H
         Lc3pJK49vBRSyZKotrEkUCoA6tSOPVFSkl5jpyImVwpJ6G/Ar79qDDiw1pSAX/KhEhfW
         1rV0aaJaB9oHLnzTInJv0M31RBidHKe2Gy2edSpyCOXpgigUGsuw8ldnpMFfRce+AaJl
         bETsrOnyRE5HuUq/i5TXTnGYwRs51Vs/4KctkDYpUBsBRi2n2ZjrJ4RkB9sWx/QD37q1
         /UXQ==
X-Forwarded-Encrypted: i=1; AL+hErE3VvzybHz9aA5a9d8/jb1ydF+Q5sFvqqp5nN4gAqsgzSkHHqKCMwrdlfL+e2/MdCUiMeATQN81kPpMuboSIw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHHKL0qzaogtIPFvuzGsFRTcHZa220PJZplWQ7PsfBWX78V0h0K
	eZi3Siixyr7RsYCnlV800MzZ9WIZbTjZd+uw2E/MJum2OnssQFM/Z88W
X-Gm-Gg: AZFdTZcQwXl6rSaFob8lOrBdTBGMeT7f9EkSoIWlGGu2mcrIRbKIaUMX5DLtMX56lfP
	uhUFpkzaG8DAOmrQWlw1Fbcbkzq8ZDfrHGNWiuVbCj6x3qZdIMFYaqPbpxyAVQUoszwVH39b+9c
	NP4bVRqUtsmsV9PwBF2J0R81MDwxX04fpdQmwWbUia8PBSlj4moCTscGauG85FcCgY0P5AlQ3z4
	AXTvP9o9vRQTnNgoTxk09/iMQef3bQb3XsKkRnQdHzW4+MR7dkYOtHAakz1LY13GAKB8JbLDSli
	z24Y+FAq/jK0+i3nRJwe6RX5tlzNdm9tq5yOdwxuWw/21rqpsmPnYtjgBhRlvRLpNHhZ5wxxCe0
	vxMGyoVD3z/W/fzYOhEiRGNfpHvhhaHPcbreQtwfBoq1Wk/bxybBBLCP5DoRYtxMTwhz91SHYTw
	z/PMZGfqcFUAUJLlU80oMgm+2TYGj+w04/09P7oRvFprYKcck1rpRVoRzv9Bnz29S5sRtW6ZYht
	rHSFXZJKVwhaSk5pfK2fBIsInAkt39lPnxxJua0VhyX1wNi/gPRfEdg5kIfpKojz5QgT0Wj5x3e
	l/OEqJ4aAuXR7GyJYw4Ani6BScQUIN3mRSI=
X-Received: by 2002:a05:600c:3b2a:b0:4a2:1612:6367 with SMTP id 5b1f17b1804b1-4bd8c2de06cmr38668285e9.15.1797339357254;
        Tue, 15 Dec 2026 04:55:57 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm80008845e9.11.2026.12.15.04.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:55:56 -0800 (PST)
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
Subject: [PATCH rtw-next v6 8/9] wifi: rtl8xxxu: use the vendor TBTT hold time on the 8188e
Date: Tue, 15 Dec 2026 13:55:47 +0100
Message-ID: <20261215125548.2635981-9-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215125548.2635981-1-mehmet.fide@gmail.com>
References: <20261215125548.2635981-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

With the hold time rtl8xxxu sets in REG_TBTT_PROHIBIT, an 8188e AP
misses 2 to 5 % of its beacons. Use the value of the vendor driver,
0xff in the second byte and bit 0 of the third byte set, which brings
the misses to 0 to 3 %.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---

Notes:
    v6: if/else with the existing TBTT hold code (Ping-Ke)
    
    v5: new

 drivers/net/wireless/realtek/rtl8xxxu/core.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index 54e8241255d4..713ab6760505 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -1154,10 +1154,17 @@ static void rtl8xxxu_start_tx_beacon(struct rtl8xxxu_priv *priv)
 	val8 |= EN_BCNQ_DL >> 16;
 	rtl8xxxu_write8(priv, REG_FWHW_TXQ_CTRL + 2, val8);
 
-	rtl8xxxu_write8(priv, REG_TBTT_PROHIBIT + 1, 0x80);
-	val8 = rtl8xxxu_read8(priv, REG_TBTT_PROHIBIT + 2);
-	val8 &= 0xF0;
-	rtl8xxxu_write8(priv, REG_TBTT_PROHIBIT + 2, val8);
+	if (priv->rtl_chip == RTL8188E) {
+		rtl8xxxu_write8(priv, REG_TBTT_PROHIBIT + 1, 0xff);
+		val8 = rtl8xxxu_read8(priv, REG_TBTT_PROHIBIT + 2);
+		val8 |= BIT(0);
+		rtl8xxxu_write8(priv, REG_TBTT_PROHIBIT + 2, val8);
+	} else {
+		rtl8xxxu_write8(priv, REG_TBTT_PROHIBIT + 1, 0x80);
+		val8 = rtl8xxxu_read8(priv, REG_TBTT_PROHIBIT + 2);
+		val8 &= 0xF0;
+		rtl8xxxu_write8(priv, REG_TBTT_PROHIBIT + 2, val8);
+	}
 }
 
 
-- 
2.56.0

