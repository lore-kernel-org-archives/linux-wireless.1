Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798520657;
	b=Rtp5p4wiVfwTtZ2oOw7v/mpvsqjFgTM2b9xo5qGQ+sqhKFe+kk5u5Ut+5BSv9y9dzRmA
	 sQwLBaf1wEv9aGy2Wy4sSUASEDqPnt4O00T2J0DOaesbeG8NbSOjNbQ2iFFwc69xumh8x
	 MDCahSSJra1W5XJyfNo1ZwS6cAvxXbWM1yoYSi/SWLyMKCx1YNat3Yv3d72R3eMuHJh8z
	 olQawKnMlEqtZ7vy/sawQeTrB2RwzSdl5o15Lfy3uKmj+6v99TZxHGCSZFvnT4nUOVvW+
	 neu+Qm4pM0Tl4HNbGaSjvt2+wFOm6Ez67A3RviPwHHFt/E6OI6bEdERfVMA2mpuo1LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798520657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=nDgaZ1i2mDwtZtAQ9hbKeQc0uiL1cyw2r6VhyVoAs3g=;
	b=Ro4uqxu8j6e3xZPGE4ur5cd8690D/qYp21yuE4xMVbwOA9efiVTi/NM4GPcYN7+X0nCy
	 S/ID5RqhImOF5Ld1gaE/1k397XtYt6i8mxWO2L1rxj8QzcTWWf0xCUtYVg2LVHYa+toDW
	 zAIv54GttVQRDAiBoNzLJLtNPV7rmfs2T/5CrGr4PqH8F4+dfZBXsUr1MaqH6FNrXVIWP
	 jDvq/Bci4kJ6KuCKncJ1s1FgRugogmHReOZsaEe2YoI+X6OtrJ83sLH11Er+MHIQrQtZb
	 3qawzbKH4+eAg77vLMQ5ebU4ybZ9lyOEGxX8ntv2guIAGK/lzk+EWZffMrE/bFI0qPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPsSQRww;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FAAC606A330
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 05:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FAAC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPsSQRww
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c5ae7750ecso3989950e87.2
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 21:04:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798520655; x=1799125455; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nDgaZ1i2mDwtZtAQ9hbKeQc0uiL1cyw2r6VhyVoAs3g=;
        b=vPsSQRwwpqX6RwGqX+KBeBuLzBGA39PmHud82MICxERhoP7nXiA2GDvwriwdlmRkCQ
         xVYBf3jx8mH+/CRKYbXcUkggCvUT1F3j9yi+fQgYsIKa8lBDMdm12s3GoYt/2D3am3lB
         ZMFk+nH4J1b7rOIy6bSvs2FGxyikxE9tdWSLYwm4chriU3cb7UujSXSauyiDzvszXa54
         YnLn9sPympE0Da1Dg792kybk/tSU7YOdTygmLMXAN36mrRonD22SsHMfJalN3eyBR6qG
         ewMzuZmfNdbuSCFcpBAK2R94QXRHcD+q9HX9G+rV3pnnZigjsXqFC3pizVz/6u2HT6UH
         GO8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798520655; x=1799125455;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nDgaZ1i2mDwtZtAQ9hbKeQc0uiL1cyw2r6VhyVoAs3g=;
        b=dRNdS3ZS06wM//cM1or5QrNJgjT2bWPBTxQxxvEBDCXsFqcbVWt9oog9ERqfHxALSp
         ExT2Y4UtOoDp085nqvyKznbqKKqO5a8RBEFSPDeMQc4n6pINkY1WHU59kbKT6MdonXcZ
         ErLN9ALLnJw6Cfg3udqp5gpi/Anw7xrqIcrGygwV/PpNENo4vvKMah9nF/he1XNT6coj
         fa1dVKso4spadwch2a/I9iXqUuP9DzaedMrrks/BuuOcQFn+Dv55MSbJso7CKQNhHN1O
         X64Ga583LW0zAj2pNmpmignvDuMfPXD5oHUD753yrmjuUjj6dJXo/9Dyu1sxtaUg1o6Y
         U4OQ==
X-Gm-Message-State: AB4q+uEgvb5JVJ5v159uM3SjZyCKnZo5PFEo2ofGkprt/7xS1iOygeQL
	RKg8uMI47xjylwuXJ45kDClQMspIZDzRopz7xeeMC1c3m5lcWQx6mMkI
X-Gm-Gg: AZFdTZcT0mYcbs3XUIMfF66SfZQaf8SOZi+plKACc+6ouYmrDcZe6L11eQ7TTDnUCx8
	bsgWZkUADRZ0Bbd1Yo6U7bbDqFoU82FtQKMouAFTmSMfmnln3efYCwt+taStRrWCcpEqGiC6mt0
	vwnEU5++bnMZ97JS+U8SAux2WwdaXlMttxnWwfqYYpShTsGR4L9TOR2JhdimM8EolyB5CwbG5i8
	ioBm/rx3yO/GtgzXi/Sknr/OvSBDy2irOHcXhkSZ89gArst1vZBLEELTYnlbzI2axR/7S7GtePf
	mmDf4wzT8ifuL9PJ8BNBfsZxWamQ/x0HhWwxN0jUmAYVgSizv5rQBgHClRTC3ldvK0FVnkLe43R
	EwfXa1JA3muJ89DTuvlcL6uXxZdYyFGA6NQNgXRtAef7nBBzfY/aOtLTVxXD6ZQkiZ5pbbN11a9
	cSOIT2Vzgkz9JOxNM1f+nYFIUALcrYO9G9U0VOX2YAaG2Ni7zzQysGpYuHR3i/yAEfIahGRm1un
	4s6mes11Hsl2j9LDrrPWRlucfzFcZbcwF7HgyMxGwnDORbMna3KEAUJ4+GlTb+O7utgElp4iJYX
	V2aYm1i+Nfd0G4K0Xr889CQDQ6xzYgy/I4lHeFhimFhSMcP5FtpCr/JZqngjJz8jtXM=
X-Received: by 2002:a05:6512:ad5:b0:5c5:dbc5:e89b with SMTP id 2adb3069b0e04-5c5dbc5ed85mr3897908e87.21.1798520655158;
        Mon, 28 Dec 2026 21:04:15 -0800 (PST)
Received: from localhost ([185.169.100.78])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d8c376f4sm2743368e87.28.2026.12.28.21.04.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:04:14 -0800 (PST)
From: Igor Akhmetshin <i.t.akhmetshin@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH rtw-next] wifi: rtlwifi: rtl8192ee: report the HT rate and bandwidth of received frames
Date: Tue, 29 Dec 2026 08:04:12 +0300
Message-ID: <20261229050412.3056-1-i.t.akhmetshin@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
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

rtl92ee_rx_query_desc() uses status->is_ht and status->rx_is40mhzpacket,
but nothing sets them for this chip. mac80211 gets every 802.11n frame as a
legacy frame with rate index 0, so the reported RX bitrate is the lowest
one, 1.0 MBit/s, whatever the real rate is.

Derive HT from the rate and take the bandwidth from bits 4-5 of dword 4 of
the RX descriptor. The drivers for RTL8821AE and RTL8723BE read it from the
same place, and so does the descriptor layout in rtl8xxxu. The other
rtlwifi drivers set both fields already.

Tested with an RTL8192EE as a station on a 20 MHz channel (big-endian MIPS,
Linux 6.18 with backported wireless and other rtlwifi changes):
"iw station dump" shows "rx bitrate: 117.0 MBit/s MCS 14". Reception with
40 MHz was not tested. On Linux 7.4 this is compile tested only.

Fixes: b1a3bfc97cd9 ("rtlwifi: rtl8192ee: Move driver from staging to the regular tree")
Signed-off-by: Igor Akhmetshin <i.t.akhmetshin@gmail.com>
---
 drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c | 3 +++
 drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.h | 5 +++++
 2 files changed, 8 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
index 658591b..5ea1024 100644
--- a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
+++ b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
@@ -352,6 +352,9 @@ bool rtl92ee_rx_query_desc(struct ieee80211_hw *hw,
 	status->isampdu = (bool)(get_rx_desc_paggr(pdesc) == 1);
 	status->timestamp_low = get_rx_desc_tsfl(pdesc);
 	status->is_cck = RTL92EE_RX_HAL_IS_CCK_RATE(status->rate);
+	status->is_ht = status->rate >= DESC_RATEMCS0 &&
+			status->rate <= DESC_RATEMCS15;
+	status->rx_is40mhzpacket = status->is_ht && get_rx_desc_bw(pdesc) == 1;
 
 	status->macid = get_rx_desc_macid(pdesc);
 	if (get_rx_status_desc_pattern_match(pdesc))
diff --git a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.h b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.h
index 4c6cf4f..bd51dfe 100644
--- a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.h
+++ b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.h
@@ -435,6 +435,11 @@ static inline int get_rx_desc_rxmcs(__le32 *__pdesc)
 	return le32_get_bits(*(__pdesc + 3), GENMASK(6, 0));
 }
 
+static inline int get_rx_desc_bw(__le32 *__pdesc)
+{
+	return le32_get_bits(*(__pdesc + 4), GENMASK(5, 4));
+}
+
 static inline int get_rx_status_desc_pattern_match(__le32 *__pdesc)
 {
 	return le32_get_bits(*(__pdesc + 3), BIT(29));
