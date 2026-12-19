Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682917;
	b=RMST46ZHIWDC97QMMIveigO6J49ApG7Yq8iWEESQnafrn7Mydccs9b/hcsoI149VBWXK
	 1vAgLnVHhm+n+vb1y5dEhL4liOI64Rm2qk+KCx+XDA/sHZpRpIllT7GVnlboYUxCb8gUU
	 pwypLi9E5uEqs5Gxh5qhK6IjOoy6zNxOjWoZvg3cnS39y4ur1XynBBFShQ3aE3jwumGgn
	 wRr9+/bNG66Jfjg6u3Ck01PF5Qo/SqwA0RsNMcpRHXHLsg5F0V0O6Z5MXp1at6NKX68yx
	 d8Fp/g1dh/nYmxSFZvUXMAu8PCPsIXbGTDWHxXHmSFuUJrJXdKTp3h80x435SaWO2lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=tW+AOe8pRJASc5XhiP4t2nblTrxHepd63Dx55LM+yls=;
	b=kHDnSl+DNFPZgrr+aMMfy7XiYjsf/9O/CzY6TXagxZ/LzArHrhvJHsOcKAW09VDHKudU
	 j0EEPtuXGfcsdzXr8bg7VIMuicoxHSQQbfunNxkqC2FlrSI7XhfQJP4dFqF/osmVpVqAj
	 WNtfiQ2wtCmew9gY5wSN7u1JIczPoJxRuZA1Uj/KRUYVkLuoU82zQ9aWBAuayFmkg6+Om
	 KKCbqHOI8Wk1EmkY9C4AlDM9IMweq5AYBQ3AXcZm6bseIpIZgZkibWX6jt6LwH1p3YoCL
	 CfIDebY7hGFzyKmfAXod9qFK+Wwe3DdWjSabA8E+anyqE03x1XID37WsKdAMXXkIO2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CmC59L8u;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C7D9606A33C
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 12:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C7D9606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CmC59L8u
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so24497055e9.2
        for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 04:21:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682915; x=1798287715; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tW+AOe8pRJASc5XhiP4t2nblTrxHepd63Dx55LM+yls=;
        b=CmC59L8uGpRx4tDvptWx2rjizESZEjbUng/VwTFGGSABlA7UvwjngNi2DEq4+CNQvZ
         2B94tiRpVXndIhGK3ZPigGh8z77Yhnalvsh+rvgxrN5eO3cTTF8VbpB21bbPHMLI/bhl
         2Sw6BCt+yaSJdIaXJSGk/iitm7cQMmgbmFBniFrCH4lOrXb2isknuITpOq+NXLZmyj8e
         +u8sRo7EnR+iReQnT+a6OXq7w+fFfix/b96e0LKG+GYyfXZSU4a96gUpsvu/Mw8NIpg+
         kVij4i3fkW77Gglsb8EQQsY4cNRrPd5z8BmNzLlWVudGZc1BhmCxIk0FChJsFlG4HJt8
         JzxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682915; x=1798287715;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tW+AOe8pRJASc5XhiP4t2nblTrxHepd63Dx55LM+yls=;
        b=wcK9y5sXRK2L1PP5bLZqKPFjc+qIVDMokqc/ITyplDsoz4KoEDrFQHAYpo4/sT5033
         okDAhMGgYxOTsHYRTZq89c5PsTq7VbzVkBAI79Oh++b0xRc7B5VawIDba8JGQ8A5zr8s
         vQm/nxPZI+0Y6Yf+9EjK+Kd1yuqbE/xgtWsu/mMt3K4xE7itjC9PbNcyExYFeFgS5LDp
         Lm+FFpkhHF4IfPeOAmv3b4WxXuRhcR3BuSo7+DkZht2/U66L4UZl9nCajuBrVLErps8z
         SMvVpD2iHpXaiOgZlSyGxsjLGQ3CRtiqhTCVoO2jHT6hYCvMPVGpvrOhoFqmc/EfK/ri
         o90Q==
X-Gm-Message-State: AB4q+uFr12zIphU39Otwgt830fkLn09hBmw0oK0EGXHeVmDnid6kLYTs
	t8FABbnqsa2WUX1MB1i1fr0C6xpXfw1G6aHDPgymacOhEQsTbnTixbQ=
X-Gm-Gg: AZFdTZfLJoCHbrPHJbE7oloChV9OGNNTzVQXpnc2l21BLfkEUAZAEqvKGHKAQhK70xe
	zboc8k1d5lno+ZyBaC4CZP+r2OxZVltlVOKOsHArHGZ889laMDuk70VGcSYA1IyEtJ2ubTpAVBe
	2Um3Q7CETHiQ6ZQWeru1k72D1s0FOBkMa5zFy3bJsEbsaBtBTmSY5ytmfGIpD0DwAeVH/yFiQvd
	qMNeyrDRu8oN7IQzc2YoV8skPBViSeHaSYRqkTQQD4QY9zWJMTOKz9Hw07ykZJASacnrCCQctxY
	heh59faldDxJ2jNw/IEWFyaPFvNdIlrQygG2mExDNJo5EBnsUBtD5u3/4iPq40q97ibGLN6LHIT
	0mHlSQJpRBReDfpVKGpPGfgu6GXJYzEdOHh9I+uoXyLYT0Zzfj0txqbBxo9yV3WbZcYeWiqxTdv
	oT8H92RVvIEiVfSqfvu5kU16k+wIE6m1nvwbiFFatBFgCHC2ZOFwbObsvVJGnDnxny4wYq1g5I2
	1sObpbVAQAcdOvPS32cm9lTM/Vq2f1XkKtNV1zJFVPLU2ka33Xw9ppmWmvf7AjLkiN7y+b1AsGk
	QKYiUyuplFABwPFwD/mIMNBXa6TEmP97rH9uZD3XEqR5CcdSWaN3UsiP5DbKYqYbKZVIrL1VsMK
	Dk4AmM0FF7SsGWRHehY7C85VK3wAOQ9SA6J/SYzqtX6jDGzkH7a1Syle07ziuEI/X7Q==
X-Received: by 2002:a05:600c:83c8:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdb28a92d4mr21615635e9.11.1797682915368;
        Sat, 19 Dec 2026 04:21:55 -0800 (PST)
Received: from nn ([2001:1ab8:1003:0:5454:f357:ba89:4e22])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm12213235e9.3.2026.12.19.04.21.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:21:55 -0800 (PST)
Sender: N B <gen.benner@gmail.com>
From: =?UTF-8?q?Nerijus=20Bend=C5=BEi=C5=ABnas?= <nerijus.bendziunas@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	"John W . Linville" <linville@tuxdriver.com>,
	Simon Wunderlich <sw@simonwunderlich.de>,
	Oleksij Rempel <linux@rempel-privat.de>,
	Kalle Valo <kvalo@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Miko=C5=82aj=20Pisula?= <mikolaj@pisu.la>,
	stable@vger.kernel.org
Subject: [PATCH ath-next 1/7] wifi: ath9k_htc: shut the tx cleanup timer down before the device is freed
Date: Sat, 19 Dec 2026 14:21:39 +0200
Message-ID: <20261219122145.2089392-2-nerijus.bendziunas@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
References: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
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

ath9k_htc_stop() deletes the tx cleanup timer under priv->mutex and
cancels the fatal work only after it drops the mutex. A fatal work that
is already waiting for the mutex in ath9k_htc_reset() then runs to its
end and arms the timer again. The timer re-arms itself, so it is still
pending on the stopped interface when the device is unplugged and
ath9k_htc_disconnect_device() frees the wmi and the ieee80211_hw.
Forcing that order on a kernel with debug objects gives:

[    6.465364] ODEBUG: free active (active state 0) object: 00000000ddc0b99b object type: timer_list hint: ath9k_htc_tx_cleanup_timer+0x0/0x1a0 [ath9k_htc]

Shut the timer down in ath9k_tx_cleanup(), which runs after the hw is
unregistered and before either is freed.

Fixes: 859c3ca1e460 ("ath9k_htc: Add a timer to cleanup WMI events")
Cc: stable@vger.kernel.org # 6.2+
Signed-off-by: Nerijus Bendžiūnas <nerijus.bendziunas@gmail.com>
---
 drivers/net/wireless/ath/ath9k/htc_drv_txrx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c b/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c
index 31ddbc1c7c03..f22a6c1bc417 100644
--- a/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c
+++ b/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c
@@ -828,7 +828,7 @@ int ath9k_tx_init(struct ath9k_htc_priv *priv)
 
 void ath9k_tx_cleanup(struct ath9k_htc_priv *priv)
 {
-
+	timer_shutdown_sync(&priv->tx.cleanup_timer);
 }
 
 bool ath9k_htc_txq_setup(struct ath9k_htc_priv *priv, int subtype)
-- 
2.56.1

