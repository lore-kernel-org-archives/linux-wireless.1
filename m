Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221220;
	b=o6RoqujxHLFDMpIVe1xdtvLlzNE0/HHVPoLEFHac54R9114uUSrVvYuG22rKpooUxM8k
	 jmAU/iKlZDTz2euuS6GM30qAZoYTn9C2cp7JPWZOAjsiOuFJ90d9ixw7ivbCL8ievco6B
	 Phc6wxM+Qh/ERbi83HEkRblF9vNLPDRqcTsf47zO1q6O+zfL/67YvVgmgVslQsOqAhzVx
	 3AAX7XKif7nSQuJIc2lYg2e4+qnrwSIjG8InEtyNMF0JlLQjx2D+5R2PBHa/wv/EG4kZe
	 TYtKidG7maEOSlQr7OcDRO+kFkjwRXAz+sKCZYhIF0nhyRnw/+R0dN4vZh+3qh/8G5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7kqR1l/b5h7Wi99PaJcjcRUmORihko36wA+LNd1GnUE=;
	b=HnZpPoSvG3rXxlQtYorM5uSAg9tKCfKTj07+8WO0+h37/lZ4w65GXV/Ti11Ar039eCUp
	 6PgwdPvQAlb+lT5X8HY6mesclEi8NPxLRJK0jzFJaQbE0hdzhToH8FUYI1AH4L2xLDl09
	 v7dJEbAp3oV9kdl3m94RSuOZrFX4ed73K9CKmTGwh5OwzIytBczLTSvm+NS0wGCvgtKnn
	 HdUJLqdcSv9DC8INTyYpgiMwXVxQSaSfNjW1k8iAyfEntFDdPwfYpwo47wufsYzYZ94+W
	 BBwE6KIxpCoi3JPRHWh0PiZoQ0hRzf5GqVqoBdaaLlDHOqm+D6P4ZVeZwheqWpIMelg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MuUASfqt;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A802C606A323
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 17:53:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A802C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MuUASfqt
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-9248fbc20c1so31081596d6.0
        for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 09:53:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798221219; x=1798826019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7kqR1l/b5h7Wi99PaJcjcRUmORihko36wA+LNd1GnUE=;
        b=MuUASfqtlNfYJ1hE+Z0kMEAmqoUgSCuHlNPF+BsvjOVgBxDFYvYCcCYFbDeftjleOI
         K9fHonwPlyzrz83upDTeRphboCSySC+ICDYX6RVQfxqCEqiLHX61zwzDZE1uLKoHaG3r
         Lxw6GOhxvwUDMaY5QaVdepprLrHdfeSGhMGab7bmW/Z0WAhU4uRJWqqYOoGuKcYk7QMA
         d6Y54RjUyo9Zi70RQYW2YPYraboPBJJNRUAhaBn9HJBqm70V2nRB7fSVx9hhodJPx+ty
         EvqCyNCqstyAu733kon6x6Fr9NbiBd/wczM4+dP7IH3jRAfQUtCMPBVAJrFaYgv3osHM
         Im7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798221219; x=1798826019;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7kqR1l/b5h7Wi99PaJcjcRUmORihko36wA+LNd1GnUE=;
        b=AhAs6Imaf79mLZc1Ww6v7INqs/e9mJE1qcFDxdhBlWueHSc+khv+GnPgTzG8BbiFYG
         9qZWFhdGeP5prAnotyZlQb7L8mnoNcR94L8HIJt2WKev5BjaIy1NA41xc0f0koP0YkTc
         JcNVHaiFPJvRITGXeTV+9pKh8J6ItELHU/cHunIeBd9ox7sM1koL2xgSt2c86QfPYmxl
         5+JCW9/XpRQgyNayYwJXSSOBc6W32tVqUXoY/FUV4Q8NT6EYYEa5rhkbpQrqqmGDJ6cJ
         MvlQtJWTDcv6u29+8wjt49TZfhNqnrjm61kbsK8G3xvdPySIWnMa0l4wmnvXUwyh8NyB
         DNdQ==
X-Gm-Message-State: AB4q+uGUV2ATPSn4AhGhuafdeUwiiikYo/NN+t6Lpdb42rODUvLarQdr
	oH4TkKi2VDXHieI49tpbEwCRo4zicTawI9dPrVLDS3rk6scqdTbjbyR5
X-Gm-Gg: AZFdTZdOynaD0ZWmNCjYsSAbnYwH/f6FFotptkc95fJ2ETGd5UZeNGiSKWG8XN1UwwH
	YmGRPhCDQ02buJw131TDR3Eik6HiYuya0V4wYHg3vwLucnOE0hrGyn4gN4B1DY2AgByJSr6R6ZY
	1qWEFRVmPs5Mo0MSybSvQBg2q5brzBoGr8USlMSvMAgjgNh63ksvvrNlIRp4KiYSip1TWm7uf5e
	HqrGSr43rw9DlTrb8/gvpPdsStq5A93TpfeqowLnTyXPqVew75MyLjkTXUrpTYkhxrNLJeWof7W
	54x9nWXo0XxkaVT5hrcuLlCxQCAtHXejTa2GfcMyB9pyY/AHnNKiAF5oJ0xaydzVK5X8QPs/JvR
	+dTIl4rxmPbz+OEbdKA590Pr8gf337+jf4MHL6+BtxmV9oaa4gzC7fh/9SfkgRn1MKE1kWQZUv4
	VsTnEixMzZHKNh7kxr7U0tAgGspN4VXIQ+qL32kUvvN6goNS3S9EYnyoxgTHkfZBKGXlzhfQuyh
	Bvbh558f+VU7Kumf1y7h80232TvJn2JfopBkBocBWf38DUFd1UvW/xzEgMm/rd18rXt0Bon1TvT
	KvbScb0CoVWekZjiljOF1AXL6clND6pbfe2g1dMWWN0hhIDfIPSPaN4KmxmKsj9wrnlToCnpDIG
	BJp91rUdboVOcstvpQaxKSLzw1aJBfMCNNXDIt2MC8evhYcA6g0i9kf88QXBUtj8GlQfhNVfBeW
	0s5YSqvvTbUe+aGOs8E3Ki0oSZGzJsUUroeGsw1yWfKID9Aw==
X-Received: by 2002:a05:6214:27ec:b0:924:9382:1582 with SMTP id 6a1803df08f44-9249fb7c321mr238828556d6.1.1798221218498;
        Fri, 25 Dec 2026 09:53:38 -0800 (PST)
Received: from localhost.localdomain ([172.58.126.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249eee1920sm104564436d6.1.2026.12.25.09.53.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 09:53:38 -0800 (PST)
From: Dongwon Shin <dongwon.shin@gmail.com>
X-Google-Original-From: Dongwon Shin <Dongwon.Shin@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Dongwon Shin <Dongwon.Shin@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH rtw-next 1/3] wifi: rtlwifi: check RX buffer descriptor before reading the frame
Date: Fri, 25 Dec 2026 12:53:31 -0500
Message-ID: <20261225175333.40665-2-Dongwon.Shin@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225175333.40665-1-Dongwon.Shin@gmail.com>
References: <20261225175333.40665-1-Dongwon.Shin@gmail.com>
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

rx_check_dma_ok() is meant to wait until the device has completed the RX
buffer descriptor. It is called only after the buffer has been unmapped
and query_rx_desc() has parsed the RX descriptor in it, which is too late
to protect either of them.

Call it before the buffer is unmapped. Only rtl8192ee uses this callback.

The problem was found and the patch was written with an AI assistant
(Claude Opus 5.6).

Fixes: 38506ecefab9 ("rtlwifi: rtl_pci: Start modification for new drivers")
Cc: stable@vger.kernel.org
Signed-off-by: Dongwon Shin <Dongwon.Shin@gmail.com>
---
 drivers/net/wireless/realtek/rtlwifi/pci.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/pci.c b/drivers/net/wireless/realtek/rtlwifi/pci.c
index 4c29d9596..269d22529 100644
--- a/drivers/net/wireless/realtek/rtlwifi/pci.c
+++ b/drivers/net/wireless/realtek/rtlwifi/pci.c
@@ -714,6 +714,12 @@ static void _rtl_pci_rx_interrupt(struct ieee80211_hw *hw)
 				return;
 		}
 
+		/* Must come before the buffer is unmapped and read */
+		if (rtlpriv->use_new_trx_flow)
+			rtlpriv->cfg->ops->rx_check_dma_ok(hw,
+							   (u8 *)buffer_desc,
+							   hw_queue);
+
 		/* Reaching this point means: data is filled already
 		 * AAAAAAttention !!!
 		 * We can NOT access 'skb' before 'pci_unmap_single'
@@ -729,11 +735,6 @@ static void _rtl_pci_rx_interrupt(struct ieee80211_hw *hw)
 		rtlpriv->cfg->ops->query_rx_desc(hw, &stats,
 						 &rx_status, (u8 *)pdesc, skb);
 
-		if (rtlpriv->use_new_trx_flow)
-			rtlpriv->cfg->ops->rx_check_dma_ok(hw,
-							   (u8 *)buffer_desc,
-							   hw_queue);
-
 		len = rtlpriv->cfg->ops->get_desc(hw, (u8 *)pdesc, false,
 						  HW_DESC_RXPKT_LEN);
 
-- 
2.53.0

