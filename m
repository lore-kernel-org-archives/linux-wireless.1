Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798321570;
	b=spVdKWdO7eMi63/rWgXDlUoUXXbjvLD3UgXrNmWm9rfl79544Gn70VAfe01XWk88TF9P
	 q/EDmIjAjB6jmtwZ6VqgxjWvotsvqkuY2fzTzf6zDBYja77wMlx1mLhQan7klANi6DyZU
	 zLNJNX7kovLrFtcrzE9G0u8FgdZ4JjzYMqM/jsPVF3QUBAhlXsQ65g+dvJ37OxPuFCS42
	 CIFcsVCBZPiaJbAo4ovTqlV0i+A++gVenXlz61cYm4IxpjrZdbfGPDsPO5UA3LNzc0PDw
	 8Jz57SeC3eDG0deYV2GZgAijgAdm4wF3z8xW/FbZShO908kK6DS6qBjFkYsFjy2wwoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798321570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BT2l0R4DCU45IBRYkoEiJ1i0PbTEe5KROl0rcBs4lZQ=;
	b=bAP/EWX7lbV8+wnJan/VtmcEO/dTCJegEiDXxNjfA2ieNn1rVgCK2rPRd1P5BQgHvPir
	 qXUhNkC+MBUcPklp+aA8jxKXpT7n1sx5eJqbWbFM4kt6bu/T3hUPNVjRnt3IPSM1aY5w6
	 cOKL7V8ZEqnu0u0wkHZCpnVw+wPNWDQUBnYcQ6HA/93IAnLkdbPdCLY+LBDy6xAkvX9l8
	 JOYtREX159YYpaqKwKz5wIhjji4K+wNQyLJzsKQfeB7xAs1+388oo3DCnF6hkSgSWMVfb
	 Au6uSIv4+GQUjyDuYIQtgIEMlzOnIL5G0bkisq8Nj2URyVv0DQHfhJ12YsuEobTjxRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ww1CZfq9;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD16606A320
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 21:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CD16606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ww1CZfq9
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so29093575e9.3
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 13:46:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798321569; x=1798926369; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BT2l0R4DCU45IBRYkoEiJ1i0PbTEe5KROl0rcBs4lZQ=;
        b=ww1CZfq96nmOmDJhGZfT6tQcG3weIZZaifoXXSA85hiEztTNoYDwmF5qT6heyaAJPa
         tODjPHH7GLBOSPJaCVxZU21qtfAEqYGwX9j0n30PzDvT0u6/hdk+8upm4AUKXf23hkrL
         rgTMcUKS5tMmzW+pKuSEC9OJNAIx3IuCkkIcpgo233MZvZOD4KeMBwMDeAbvp6GPtf3u
         ctsY7C0qgR1NGSLPC0RTabMei4ysp3aOykPMRHHTjsQe4lzTPmXq2DjQMBd6LLJf+BOQ
         jotRpSUI85OITEXz9ymQbQ5WUZItNpOTplikRs34uBkp/zKIMyYw5OPOveVRIEEH+rX8
         GiRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798321569; x=1798926369;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BT2l0R4DCU45IBRYkoEiJ1i0PbTEe5KROl0rcBs4lZQ=;
        b=SyKI8UamQzmAZVdyisPbdhkpRyKXbMc9mJRXpti8zwrx3SlhcQvBlnCgUNDU8wy9aT
         Nxv+UkEu/Hc8S7VcLA8VKd42cXsjP/xKrw6y31PN1uqZE+OqCooQ+WAtFS/cRvxIP41b
         Qz2OWofX/hDAYXnzDlBlcZwr8BPiGtzOYd0V699jaHxaHZLsS2YgYv/5/L2j9eLt4kgc
         2gedKzrktVYajA8GTJ3qX/gvpnUry/3NNryK1e6Ya0mxzYKe1qXceQvLFbhaWACxTIV7
         R8wCFp6NrGf8IMBCJokOPJCDMc5uDRGUFAIgX+i9FztvocAi+avtSVR7+24LKkIsbQ/h
         wUUg==
X-Gm-Message-State: AB4q+uGvqoxcn/HDdeUp6ygjGiSgL8Ibih9Wo+uOoWEpdvQ1+hIPn2i1
	SwXCNjhzQkMWbAMY6d6lP8XtCMbnMTkokAYc0PJ9pbp4j52q+C2d47Bj
X-Gm-Gg: AZFdTZf33BRNGi1qQxO6BPNV/zMQZ5O3Q1Li6Phq6GUUURWWIQzc3nZSKbhPk3tav/J
	FBcMp3vT3KjlluGUkkGlHLYYXoQNHPdRTHifYNjRoPwMnx6qYc9Qb5o7WOcK1cYJm+Cdm+Pp8ZN
	6oXMJpvns1lKyO6KdL/mTn7eLdP7TWZeTiFFjibXrqrmba+EdD7S1FQ834jr85ts0qiIFy1nN/j
	VMVFIcMRLtOhEvKFY/19PLVc7T6ZpAH8surqqlQA61jYnlX7JbvM14Ox3BOm8ON7bjkVSGxWbXX
	dwD//+6blI12C25mExXkzhTMH+TQtTzIrQGTpQ21eBcpFEc1A96lTy2EYUCh1JKXl6XIC7giYXa
	O6trmgrCBmFMTC/4woVbBLc0knoCRo5sdftivhfV7pfQQlq1QdXYvLDIJartLWBGZaft2/s81qi
	RnsIcRvGtAcHQXbe0GfW7lJHi0SK+8TpcThy8JkTzaPcfSA9VHrXz8+gCWTGSaU5rC+2XRKbzBZ
	3BCIBMs/bc9fN5/kQD0CAHr3H+aKG8fzuWNIO0lCerOkmhSZfe9Z/ZOXBSPu71tFFIvsPtUmPcW
	8QQZDKCvcKtrXdqGnx4Z/AGtWY5lIZFrKBKsS+BqV5F0oNrhDb2XcHvMbj3OIWBTNV8KGloEewR
	gOO5up+oaKCeKQrZ7oteoCj2rX/Q=
X-Received: by 2002:a05:600d:8492:b0:4bd:cccd:44f with SMTP id 5b1f17b1804b1-4bdcf8b8a7amr165106925e9.28.1798321568561;
        Sat, 26 Dec 2026 13:46:08 -0800 (PST)
Received: from [127.0.1.1] (p200300c8273c0500cf4bd438186579b1.dip0.t-ipconnect.de. [2003:c8:273c:500:cf4b:d438:1865:79b1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm416650525e9.1.2026.12.26.13.46.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:46:08 -0800 (PST)
From: Alex Novak <alx.linux.dev@gmail.com>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org,
	rtl8821cerfe2@gmail.com,
	luka.gejak@linux.dev,
	christianshewitt@gmail.com
Subject: [PATCH rtw-next v7 03/13] wifi: rtw88: preserve upper REG_RRSR bits in rtw_phy_rrsr_update
Date: Sat, 26 Dec 2026 22:45:54 +0100
Message-ID: <20261226214603.244693-3-alx.linux.dev@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226214549.244656-1-alx.linux.dev@gmail.com>
References: <20261226214549.244656-1-alx.linux.dev@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

rtw_phy_rrsr_update() currently writes all 32 bits of REG_RRSR during
the watchdog update, clobbering byte 2 (0x0442, BITS_RRSR_RSC) used for
40 MHz primary channel offset configuration.

Restrict the update to RRSR_RATE_ORDER_MAX (bits [19:0]) so the upper
configuration bits are preserved.

Signed-off-by: Alex Novak <alx.linux.dev@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/phy.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtw88/phy.c b/drivers/net/wireless/realtek/rtw88/phy.c
index b01601d7070c..65ae342b24dd 100644
--- a/drivers/net/wireless/realtek/rtw88/phy.c
+++ b/drivers/net/wireless/realtek/rtw88/phy.c
@@ -661,7 +661,8 @@ static void rtw_phy_rrsr_update(struct rtw_dev *rtwdev)
 
 	dm_info->rrsr_mask_min = RRSR_RATE_ORDER_MAX;
 	rtw_iterate_stas(rtwdev, rtw_phy_rrsr_mask_min_iter, rtwdev);
-	rtw_write32(rtwdev, REG_RRSR, dm_info->rrsr_val_init & dm_info->rrsr_mask_min);
+	rtw_write32_mask(rtwdev, REG_RRSR, RRSR_RATE_ORDER_MAX,
+			 dm_info->rrsr_val_init & dm_info->rrsr_mask_min);
 }
 
 static void rtw_phy_dpk_track(struct rtw_dev *rtwdev)
-- 
2.56.1

