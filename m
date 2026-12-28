Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798446470;
	b=y1II/iBej+FXzpZHZEj6+/tDBIyfaaPxlwJfrX//4jMuEGjmwkKHR81qqfjLP9CdbhXq
	 9jizG9cr6jfQPT4jCT6LKV3S/U7HPPorQrntSctTmUsEmmYaTzjFwlP3TSTe9ZIMLEToK
	 Tq/kgMciJ6e94FAegSO//Gu715IEuzbkoerQ//slclNMBSDEDHEcdDtSOIwU0eZGo61Ns
	 l7wMNAwgLFloYxmAm6a2k4LBKyE4H+HZtBjZ8rZTTS2+Da72FIUWB52aSNKqWUhP35WEy
	 chb/cd8hJ0HCwM36xccwcvSbNnisAGYZio3oHuFYQDgj5oc52buAVL8T4boigUWu0QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JRmX9poVxItQgZtFt7GkUvTNSzIo/Tcg77jkLGFvUr8=;
	b=CcvrjKI8jGnpex1tuhm90C4rXTjZK7jXZB36D1aLkxhBzm81nvjif4MxcwIOMQ30a7+U
	 j9kAf69ljpzCKCHAX4ymDbCVtysPfiHxr6L4ItJE7rPWYK3cHUZWqQR607aqWBZGPuTu+
	 BghrBLfkraom7PFYSCRX/z2oMv1DYgbAp1B7I2ONCP+sZsrZi4+3KLJ7QddedsPC2l+t4
	 gcmA0ISxqDwQjIzAbwl/9ZxZ6pWAAvSkFNTXrQ0ZepFWz1EcQVq5Nrmrq5mP/uSnZZxHH
	 4B98hT2QKkifSuXn0gSRuT3Vw2JQ5/30D72tTkOlFsIyHVw32nagbtGOo1MJdBbFhTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iaG8FHbl;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0DF606A682
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 08:27:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF0DF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iaG8FHbl
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38aa42d64daso8584023eec.0
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 00:27:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798446469; x=1799051269; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JRmX9poVxItQgZtFt7GkUvTNSzIo/Tcg77jkLGFvUr8=;
        b=iaG8FHbl5YyjZ0MRkKB4/RCm5N47t9IbfyvLlx9QDvBdxGtnkbrZzaBsmslB7aPFQ7
         zjlQOtdtli1OWxNYN/dtFOF0yb3h4icEux9w9w9z1TTzywlrDj/VFPNmZc3ssvL+uTiL
         BQIpxZNIrChBC1dcAWt9ar9GCzPWkm5EeNod3bkv9N7Nf98OKci0Ic7nUEKWjqQ8/J0L
         hJSrJa92jv+lF17YEM4epGqjYQyiqxBmrLUDxkXZXCXT4WWZcABCqFHBKdLGNGv2UYZN
         16l0XgxIkjvvuDZ9gXLeR6JWlaXudZYmfrxMp0ilxNGz6pLh2LCbnpz6Qm1CwQ4R6Dev
         T6mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798446469; x=1799051269;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JRmX9poVxItQgZtFt7GkUvTNSzIo/Tcg77jkLGFvUr8=;
        b=SPBBecMV4LdxT7yEEmj2sv8cjaESfcnQeFTpDyPWvw7TE63L1K3Gd6nSPBjbp9QH7h
         Avxp2Go9TFUraj98ILXZLz6ctwFtrnTNsi9JaV3DO3dQrPNKWKyc5YOAxODHgva0zsJI
         ZH56idgDvfS5d5uLaHon8pSVDvFsA/4tQ9EhuI+JqR2gLzzu3YWYa+zj08jHDaU/m6DW
         Hh0TN6pbTEWBiLC2jeHIGo3Zd5R8sAqcmsqxTXKcBAA3Lxiya3bjHqMNUHZG/e6IH4gm
         9eEd0S/Je+3jig/7lY5Ay23Rdt6SNUr+ppQ+ohfBSEnJeCEzITftVOxU7+sUAe4goQ8O
         q0Tg==
X-Gm-Message-State: AB4q+uF9w+Vu4XNTvh6vnbVwwif5NC5e64V103e5RCDwG4w0B0jLj2qv
	8SkJMcOH7EgIbIKKKD3HZycHnB1tn8wHy7fx5hcDJfBs6xRwtWK2BCiN
X-Gm-Gg: AZFdTZffrAISvm5a8wnbN2VCzqVXbFtjBq9O5Wh7H42piL10jtFHqr2JnKJ7CFUfmzm
	eE3HasnUsG5Erw7+ogBdYLQVVycq0qJakOFIDLc+PrAVkcD5Q39goCBe6Gha9CB78tzQNoVKy4/
	H2wzYRwZ0LB+U59UauiKPecCOhMPN29izb4VukViOFfmPHaK1mCVaUjpncpyo+vSNIsSwZXzjSV
	0q5Vzooe2yZ20YTal4GGkaMR93uRx7wtoEl8sIUuRg0oqswAZ0kBlAVZZD++sZZDPKYWO2nz/XB
	6AG93uosaQPUDmyJENdraGU3blN0rWsp66g9zmBDmnGi1u3jDqq03XVPMDJiZtwj/lknfttFxrz
	94zJDVOQWnIjLOBAJLa29Ez5DmHj3ztP2pxLPaG6+jOcJHNn2GStiDiNq+ifkXn1XTSYuURftF2
	LSnOvcusl9Ef5nqEQ0b+AWN7Ha4r77JlFp6VqU1iU0d4qaJR8UdMBjo2f4oPujqrtXPtoGHWJ83
	C8NIdQLP5VMbA+kYyZUbUQC9IB7Oh/nMjjx8XzQ/MAXEkCSLGLaSKCYlwIuBofCVQGwc9/MU/7Q
	vMxx1UddgOTDidh0uhM9vm/GQ57gVVvclWs4e3DrTKRkdFQzmEerDIJSCAVt9KIwrx4yjCu/kOw
	im4ZinErvRSWxbkXOeU/AQhk5ZZvyaQ==
X-Received: by 2002:a05:701b:2304:b0:1c4:b62b:d6c4 with SMTP id a92af1059eb24-1c9b8b325f9mr21459717c88.25.1798446468688;
        Mon, 28 Dec 2026 00:27:48 -0800 (PST)
Received: from tofu.. ([2407:8700:0:53ab:15a4:6025:1837:c459])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm78889684c88.12.2026.12.28.00.27.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:27:48 -0800 (PST)
From: Alan Almeida <alan241093@gmail.com>
To: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	=?UTF-8?q?Krzysztof=20Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>,
	Mehmet Fide <mehmet.fide@gmail.com>
Subject: [PATCH rtw-next v2] wifi: rtl8xxxu: keep the group key slot when another key is removed
Date: Mon, 28 Dec 2026 13:57:14 +0530
Message-ID: <20261228082714.5882-1-alan241093@gmail.com>
X-Mailer: git-send-email 2.43.0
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

In AP mode, broadcast and multicast frames are sent with the security CAM
entry in rtlvif->hw_key_idx, which is set when mac80211 installs the
group key. DISABLE_KEY resets it for every key, so removing the pairwise
key of a station that leaves also drops the group key entry. From then on
group addressed frames are sent without a valid entry, and the remaining
stations receive none of them until a new group key is installed.

Only reset hw_key_idx when the key being removed is the one it refers to.

Fixes: b837f78fbffa ("wifi: rtl8xxxu: add hw crypto support for AP mode")
Signed-off-by: Alan Almeida <alan241093@gmail.com>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
---
v2:
 - no code change
 - move the test details and links from the commit message to these notes
 - use lore links, the patchwork link to [2] was wrong
 - drop the Assisted-by tag and disclose the LLM use here instead
 - add Acked-by from Ping-Ke

v1: https://lore.kernel.org/linux-wireless/20261227204019.830523-1-alan241093@gmail.com/

Tested on RTL8188EUS (TL-WN722N v2/v3) with the pending AP mode series [1]
and group key fix [2] applied. A station joins, leaves and joins again,
then the AP sends 40 broadcast frames: 0 of 40 are received before this
change, 40 of 40 after it.

[1] https://lore.kernel.org/linux-wireless/20261215125548.2635981-1-mehmet.fide@gmail.com/
[2] https://lore.kernel.org/linux-wireless/20261220-rtw-next-v2-1-cd1e04506a1b@gmail.com/

LLM disclosure: Claude (claude-opus-5-6) was used to find the bug and to
write the patch, the commit message and the test scripts. I ran the tests
on my own hardware.

 core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index b332d28..9b13fbf 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -7258,7 +7258,8 @@ static int rtl8xxxu_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 		val32 = CAM_CMD_POLLING | CAM_CMD_WRITE |
 			key->hw_key_idx << CAM_CMD_KEY_SHIFT;
 		rtl8xxxu_write32(priv, REG_CAM_CMD, val32);
-		rtlvif->hw_key_idx = 0xff;
+		if (rtlvif->hw_key_idx == key->hw_key_idx)
+			rtlvif->hw_key_idx = 0xff;
 		clear_bit(key->hw_key_idx, priv->cam_map);
 		retval = 0;
 		break;
-- 
2.43.0

