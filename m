Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672958;
	b=MUbT/TlP+MLqq0iQ88QDUrPGJjeypUeOSkvH9hkV4F69zYCrmL+/Q2pymarII0TP14oE
	 7sjGEL/2fTYbaZHidxMqYG931clW9/uEoNNKAVMLpk9vW5Z4C8xPlG4QPC6NAfdkV9xj/
	 hia1yWsua/gbhHVDs5YKjxrUJzZsT5cmd5THB0B8sWRO84w+sbP3jjDpH7I54yLNlwRnk
	 EyzanGer61waoVfqVh4CeMHqZUmXL3z2Kh2YpXlxtyUGaGz04D+Ex5v/PH3FC9+0IkKdZ
	 UjuUxoKQHhI7+JL3JrggTPawMfreBxTZ0Vp4tWIm1O7LTeQggL6qMlwvZkLw2cS5a+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=73ZsxSf5Gm5Eg9mxgdlplWT4RvdMp3ZytZE2lZVT7Cs=;
	b=Ob6ldxcizn4O75YJg9aK9CvHIYSFRYzcvVMjjxgLE/q00DLgCRMjYQSozjdLoecGGe20
	 LxTZN8BgF1dHpPPsDIx7xlLAqLhRHaK/2RyyYNSSMiIAf3a/KZtIKbqjHk/H3wxBGI/Fr
	 T8IMcG/pCRSfc8PJfXdIi0Q54m8XGpfDUUEjalkV1g2RDlktdBcyx8CFMPOfabzx1IqMh
	 Ja3mbgIdupi/s947JIR1tMZjOY5+fcMKsjDeDf84lAjO9YvcAQ/Z3J/7yC8YTojmbUdf9
	 Np7VrmYtgWSiP2F2ZpmY4kFfcoF7Rorp0VSwq//R9HpAgZWr3eZjUxpN4QrnTxw/pUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ty5oQb1n;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0206A606A31C
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 19:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0206A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ty5oQb1n
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38692f62b22so7713014eec.0
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 11:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672957; x=1797277757; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=73ZsxSf5Gm5Eg9mxgdlplWT4RvdMp3ZytZE2lZVT7Cs=;
        b=ty5oQb1nSoduqNXMwVvKgksy5FhNt9kiE4PiR/5rJYYXrV60soEppaIlzzJh4kTwvB
         yBbDF2Uelb/VOQ6zF9rvipdaDBYrHSgdmSJizfnxhdfMgzEGUqFLOGBSJChppQXgvP3G
         CEgkHeIMhz699xbkA52Y/p96xmjFsuH2CKHA23bV4AlM/6zTJGfDau6LpDTV8WkingEB
         ZlIMb1NwtqjyCRgdu3iy7OpRrp4fpnQt7cV0r7X6U/RnbPJspn/lqPOMsbMEBaRKuIrd
         GY/JKcSDpVyhKbCiAeXNZC8v4EKbLm27pKe2KqFdhjonPeKPtCjWQOuwXLzLEcOXrvhi
         E54Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672957; x=1797277757;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=73ZsxSf5Gm5Eg9mxgdlplWT4RvdMp3ZytZE2lZVT7Cs=;
        b=hO5lm4FQB5pDINIDvR8iYSXQwmCdRLgEZdDw4Ghfg4plxuTyhN10bvT/p9zhOkAxUz
         UtF3hzqUKyV1UDzyPww6dTuWTxyY05SSy6ucGMi5h7o6+cySCL4EgmzYIDlxKOy1+K42
         2AgO89coUEhAGJ6vt84i2hBenlK5Q0zO0kpo2OTY4qmQqdtSYmDZaRgeTgDHOb2s/qN/
         bFFhG+OzI1cdfc2Fepsv3Qk8J+MSprYsTC29Fg1LsI7Abf8L6ilZTTfu85U6ZuBjz5gB
         fEw5zJSdg2tZ5BIkmTb9pvlO1/qJXQPZ83DTSbTnNP5gL3pficVZZlToesaRz4ar/AF0
         69sg==
X-Forwarded-Encrypted: i=1; AL+hErFygGSyRVzgo868AZyFaKoJ/kWDGrZfg5no4kYFhE6ApotnTPqIkB60I3V0BJ4ylgy3nuVbUMK0CeoEpcvkaw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHzcgAO0wBJjsEYX3iFlw9nXQZ4nnteW9AbGq2lFqnx8vy58bkA
	PzvVONC1VrS8ZQYkEbkVYTJALNIDx6kAHvHw8ntiR/Sb69kzUuRRTo369f2VbP0P
X-Gm-Gg: AZFdTZfbuAPGHCWbAxlely+vSP7g4cKfYyOgjilQSBKBe3n7kKeSrq35qXj5I7iwK2X
	5N/0EYhftu4omqq+0vWbPjYxLx51x1kfB4nGH22rtYPQsLu8iE+ycVliIzgeDwag3ytkQjGZbr3
	eAhPm4ISKOFcEeQYGixTH2rJuacSeCOXIrt4SeIUauW2IykfxEOd3t6mqxOUnU5QeJ+uwcLZs2z
	bllnn5oX6MvlDNksuahJQJUlE1i0xPMjuEpGHM6nVcben0M2SRlJPKU/xRx0wVKBu50Q68plUS0
	qMDZ1UpVwPJUZb3zmyzU+9e9GnfeY5uAeJ5Ij/81f5sqag97b79g2cUyrjRjmpldZE9pX9F99if
	g9qJTwnrGoD2AHOX1yTCo9nxJbJhKVFzHRyTaPUGDAs1CnoTi25MMGGz4HEmnyH5nKNQ0N67Yd4
	KzyatOqrvcQ5FPMfexPbT2keW87DHYeT3oHpWC5mBwmmm8lo5ua8xSrfE8rVX7rVDRVFhnmo0OX
	xqA/86kZcXgYInFEOltqJJ7Zk7adbYwhBL+aNxjf5wHgNhuM8eE1dUdLuJnjSaCoMNTB2XodbcS
	VqPysIPsHwP0IwsT+ILkqYaAQYml6p9lh4kx6k4gvtlLmmuSzA==
X-Received: by 2002:a05:693c:60c6:b0:385:774:fb23 with SMTP id 5a478bee46e88-38752169a4fmr11664092eec.6.1796672957002;
        Mon, 07 Dec 2026 11:49:17 -0800 (PST)
Received: from Mac.lan ([2409:40d2:10e5:5fa9:c8f6:b74a:12ee:e81d])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875220c35asm46561908eec.22.2026.12.07.11.49.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 11:49:16 -0800 (PST)
From: Tanuj Sharma <ertanuj96@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: Kalle Valo <kvalo@kernel.org>,
	linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] wifi: ath9k: fix out-of-bounds read in ath9k_hif_usb_rx_stream()
Date: Tue,  8 Dec 2026 01:19:10 +0530
Message-ID: <20261207194911.67934-1-ertanuj96@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <87v755sznc.fsf@toke.dk>
References: <87v755sznc.fsf@toke.dk>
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

In ath9k_hif_usb_rx_stream(), when reassembling a fragmented USB
transfer, the code copies rx_remain_len bytes from the new skb into
remain_skb without first verifying that the new skb actually contains
that many bytes.

If a short USB transfer arrives, the memcpy reads beyond the end of
skb->data, causing a slab out-of-bounds read.

Add a bounds check to verify skb->len covers the expected
rx_remain_len before copying. If the new frame is too short, discard
the stale remain_skb and account the drop in the RX stats.

Fixes: fb9987d0f748 ("ath9k_htc: Support for AR9271 chipset.")
Cc: stable@vger.kernel.org
Signed-off-by: Tanuj Sharma <ertanuj96@gmail.com>
---
Changes in v2:
- Added RX_STAT_INC(hif_dev, skb_dropped) to the error path to
  account for the dropped frame in the RX statistics, as requested
  by Toke Høiland-Jørgensen.

 drivers/net/wireless/ath/ath9k/hif_usb.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/ath/ath9k/hif_usb.c b/drivers/net/wireless/ath/ath9k/hif_usb.c
index 7d2f292e20c5..3f1c57453055 100644
--- a/drivers/net/wireless/ath/ath9k/hif_usb.c
+++ b/drivers/net/wireless/ath/ath9k/hif_usb.c
@@ -568,6 +568,14 @@ static void ath9k_hif_usb_rx_stream(struct hif_device_usb *hif_dev,
 		if (remain_skb) {
 			ptr = (u8 *) remain_skb->data;

+			if (skb->len < rx_remain_len) {
+				dev_kfree_skb_any(remain_skb);
+				hif_dev->remain_skb = NULL;
+				hif_dev->rx_remain_len = 0;
+				RX_STAT_INC(hif_dev, skb_dropped);
+				spin_unlock(&hif_dev->rx_lock);
+				return;
+			}
 			index = rx_remain_len;
 			rx_remain_len -= hif_dev->rx_pad_len;
 			ptr += rx_pkt_len;
--
2.53.0
