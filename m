Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056818;
	b=oHVC+v67QIFkhwdzRz+CWmMuxBZjPse0x91/yjYR5kZaBBmS0CWeL70kNq0GBuvyTyDU
	 l1KRJzPNNYMfQX4kkgGKAHkbZRCpyfWy1UUhhC7PZhazLqsuGlkLjQFnMQMOwLKDp6IIL
	 TX4w68v/7sCQAmLrHWdTH/RnOzrqnLy34ljtVAjpaHMVP5MHbJaCcIzLMltP+kux0IVYR
	 FRqFEuSAIBhmrN2m596hBA1Kuvl94U+QYI3YARUXWYRJmVzRCnUGr2Ysxv8lu7m/H9GIX
	 yOhE67JltOIVbSVheuAq++WEhDEMXI0Kl1jyS3EHib/zv+W/bV7807ymsC5RBEqzNTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BtVZlCw+Kwy8s+biw5XGkgmad5ZcPH47bbb1MBdCdqY=;
	b=MR2VSrAF1b3RGE09uTHWOXf1TzqxS/Im0r5Pfpl9Tsx1jqtEY8N5Ur+RwfZtX7+0C7o7
	 9O/CTRtsg4/bh14enStvjVKiBS/ai9g18gx9YytaYZOyDYQTn8HSrE93GU6FL+UJRbHPJ
	 FIl9DtiJ+0i+twLhk2Cg/hGpjSew+T1/zlAWRPOlwEOmBAoyfFu91GrvL1MVjRfIQ/b4N
	 DrzZvNkvzIJP5pVaCKjQ1uUObyPKqwUItLKoa89qv7dwRL6487cB8pD8Ie6sqRnWSbz3F
	 FAucvzsuZR56mhoquJ7d8ZstbmjG4DafghOnZodzJrMB88MPsQuFdbO1lM+BV+f8xrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z5xforKU;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14EDF606A686
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 20:13:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14EDF606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z5xforKU
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so1461605f8f.1
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798056816; x=1798661616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BtVZlCw+Kwy8s+biw5XGkgmad5ZcPH47bbb1MBdCdqY=;
        b=Z5xforKU35gkUjyBjzpAUgsxsE0Kc5uKznxYkIRI4NEeo2ZLCn+nzJAv4Ar1W39iP5
         SR4G51wCDoGRJgMK+Pmw4wFUTvHOA6wNc9kcJZUxMdL5DjY7FD2WXJmO7M7EzncbwnnA
         Nruej6LPdzgUJ/V4eJi+RnXwWhwq7RSfY3FkwcVpiTtL5OQRWreLLiXwWVT/G81XqFj3
         U8WBtCEXf1f+Vc/xJqGUkFJwTfrObnY6RcSSdVmm7whZlFYF6rwOtH3omfSlp4xZeBCu
         oNpXLHuFZnEuoMSIYEitgDZc6gjZ3ze4WUNYNUB+8EtV44lAGNzUzVF+dVOWdXA3I31p
         pmqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798056816; x=1798661616;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BtVZlCw+Kwy8s+biw5XGkgmad5ZcPH47bbb1MBdCdqY=;
        b=FfRrsTZF10G/3Xovwkth5PeUqDfRclHpvQvLngl3x+cPX0P5FQc3aVWsxuehJsyNr6
         rLQNDGMMGVyZuOhizCX5H4EyQmFSBR7zC9WJ4olVtl+HDNF22F/AvuroBPER6kgbhlDe
         gPOHad+8jH4pFUQeaB1w1iocr2PjGgI4eoQVbW38f2ZJLMTZ9k5KugSf0j7Kvehp41eM
         fYisgeeOR1Cd+itxG9ZsN4GBybcDaEd+Zx6ZJBTpceR7gAXVFDxB5n/Z7Av15vQU7nCZ
         a8fk97oV3IXKgsiULBvMnth4OL6vm5oV2rFWbJg7RhuAZhkHbntgvBaPtcT3O3Toq3aJ
         SvGQ==
X-Gm-Message-State: AB4q+uGfhm9M1zld23ooW3LNbcsNFvNfobCqZ2p79MrU8N/iFQE2yicZ
	sbGhSIfCqkN6USgCfQEjlBGFlumPwCFIVmGxrN9lnVB7ZUB6443crZRCIF3G
X-Gm-Gg: AZFdTZeZf7buJfNDhcQWnLTvSXW5E72647b0frqZu3hCGdIrGCjAhgGfyJqTyV/2xnm
	Lf+SP5ofORcEXFvmC9pMHOZirRR3WEjqaOlgtVO/L5AeZAv3pG8H1qIE8joCAUdyFxIAUyhypoK
	/J6jTV8kasGNWgeBuiY2Y0AGp9a6fSrTz+WnUKEeIAJwyh5pvgDKMp+l3+L9Oz8zGf/u0/bx90E
	x4DTZTaNyXOXAAY+9yY6tZ33/mvyuo4OfQ0KmGlNMwJyzOk4MrErw/jYEuaNPLzTEowwKD+/KPz
	sANHWfNg0iP8C6rtvYL2vlH1qX4jNy2saAOdDslKLW8DwW1Z9HKrpzSQH+hgrJba25OgJDWxN/m
	15MCRrqXElivZZfkjv7oPPlOEdrN3XMHc1l6/OB3jH92zND8Erjbq0MHv0fXCQeC+6FD3z+Zh4g
	Wi7TvI5VXE401YGEQRsAFNFZFyj2kxjt41r87WsoQZA636POooMvjmioOq8hRS40nWDvUJWlXMh
	x2Qfn0ryQ48wRmbDzUSyIUVoc+MwHt9T4agBDMWvr9IjTDnk7j76kA/gTiw/psMOdqbgDZo9ihN
	jTrnA26oqzvRqB1L+/YcrZg0R8ujxolBxe/CSDq/MajNRFl3FA==
X-Received: by 2002:a05:600c:3b8f:b0:4bd:cd79:699c with SMTP id 5b1f17b1804b1-4bdcf8bea55mr106598815e9.11.1798056816409;
        Wed, 23 Dec 2026 12:13:36 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm228805915e9.1.2026.12.23.12.13.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:13:36 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
X-Google-Original-From: Tristan Madani <tristan@talencesecurity.com>
To: linux-wireless@vger.kernel.org
Cc: Christian Lamparter <chunkeey@googlemail.com>,
	Stanislaw Gruszka <stf_xl@wp.pl>,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH wireless 3/3] rt2x00: fix slab out-of-bounds read in rt2x00lib_find_ie()
Date: Wed, 23 Dec 2026 20:13:25 +0000
Message-ID: <20261223201325.3890273-4-tristan@talencesecurity.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223201325.3890273-1-tristan@talencesecurity.com>
References: <20261223201325.3890273-1-tristan@talencesecurity.com>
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

The loop condition checks only that pos < end, but the body
immediately reads pos[1] for the IE length field.  When a
single byte remains at the end of a beacon or probe response,
pos[1] reads one byte past the buffer.

Require at least two bytes (IE id + length) before entering
the loop.

Fixes: 1c0bcf89d85c ("rt2x00: Add autowake support for USB hardware")
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 drivers/net/wireless/ralink/rt2x00/rt2x00dev.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ralink/rt2x00/rt2x00dev.c b/drivers/net/wireless/ralink/rt2x00/rt2x00dev.c
index 4d94b7062f440..887fabefc2824 100644
--- a/drivers/net/wireless/ralink/rt2x00/rt2x00dev.c
+++ b/drivers/net/wireless/ralink/rt2x00/rt2x00dev.c
@@ -564,7 +564,7 @@ static u8 *rt2x00lib_find_ie(u8 *data, unsigned int len, u8 ie)
 
 	pos = (u8 *)mgmt->u.beacon.variable;
 	end = data + len;
-	while (pos < end) {
+	while (end - pos > 1) {
 		if (pos + 2 + pos[1] > end)
 			return NULL;
 
-- 
2.47.3

