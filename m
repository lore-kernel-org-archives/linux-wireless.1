Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056817;
	b=oM5BcEmJcRjr1V+ygc6Xm4Wb/lPx7TCSbVVUd31KWHUaEQdxGpIfh+2C5JoydBQ3ACEC
	 duNs1v9OCta57WrO5sCHsZ/5suo9HKQGBwKUW0TT/lr5B02276BTzAI0OqQ2cLD0XOmOu
	 v2cwN+n+EEGrUXfpoUgZ5g9mdh+L37yLTB/Xvceyqfvxu5cmtJU+/Awcf7Mk7UL0hGtfa
	 QBopT4LUaZneiEC6bXxLCTB3uIL+hn7qvczlqjd98A8aZsTnxH26KMa287TFobNK3dZZX
	 jeedESSZxsN5JJvJa3AxNmPBAiXo/eDUnA8lEEzXJJdWQL+BAkZZLT6c36Z+tR7FGLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=khSltaMf7RW0x1cU2a0AEFo/T9ZrxGDvIeyjIhR/MJw=;
	b=Wa572cK3UXomcP8Pv1EQ0l3zPumKuBUZ3zeRnPtWJrlpA/pVF8HSFtRwBg5gUV9rtdGF
	 jj6DM1H50t4PzicggxHfl3EWK9D/aBy2tG3AKcV5Nivs50o8V6GZWTfwyDxSpWrMC0eVr
	 HIMYaj2Hvw8SM/SvxPjwRBMnhLg65VI/UONhrD12qTFSGBhKxoEHdJ0TcgLrir1rfCjpK
	 nqAktXsOGZ+Y3BK2mHtpLun/UXDi4ABwsNf+NlcgzW/EAyDpOKOQwy/iVaC7r5qq8S7PS
	 FHbyEAO/O+JNQYQOQ3HWYi698fGzZ9rrlEV/vyxdH70vaNl/E3/XTGvMcZSAjMScKyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MMlqrJ7N;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B9BF606A33B
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 20:13:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B9BF606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MMlqrJ7N
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-49d05d51553so16376125e9.2
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798056816; x=1798661616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=khSltaMf7RW0x1cU2a0AEFo/T9ZrxGDvIeyjIhR/MJw=;
        b=MMlqrJ7NJluPxwyXXdkT5yMaDa+BQVBCGqjxVkr20ihRztrIe4Fy6Fk0qlR4DROUSx
         mtslXY4TAvFi6HbYnFo4Kqgg2lZsVjmpozNpETePIDPVCDzG9WEBL1qOT4Dtiw0z4pSs
         vOWM9Gv5p2WWGfjIhupWrsVFK/CjtI0zkV6oWGhqYCHgOBRbFh07BuQEFRhwsi4snxF/
         lVzA67jxRvhvKNzATLQa+uNdskQ4ugobAXe9lOzlZu6o4Zj0so6yv7IjSAkJH+jhu8g7
         YBsUI0YAnwZMARMay2fkW+fEn9jZ7PDdAVXePp+JmKg1p7e9LD77RO+5BvCEr4ve3Isk
         i19A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798056816; x=1798661616;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=khSltaMf7RW0x1cU2a0AEFo/T9ZrxGDvIeyjIhR/MJw=;
        b=qdNuAkFMS0Fu6bXX49wGpVrK+v2iE0WASzPAU+4MGEjrQbfgUcWEYZgoxYK6kwgg7w
         BHRnlcKUpvJmdrdA/hKrJmAqSlH2n9E1zvEmC345oZQ7B/mZrowTDlL6woo0h0N4crP8
         vvfxgA3sSGgaIciDanMT1j0MYi20sKyOcR7Ufjn3HMumzo5iJcmKGHJ4qHV+LqNcjHhf
         C5AHVWgolkkKhtswML9jvX0+dt/XTvIKbBltNLUm4fLer7r8v+DH/sdwSfcUXIDJGzON
         csm3w4Xoeskpi6JU+HDHnZn8+yIbh4dpEFnSO8RGuUZx/ROtrrWJLI5ww9F/PO0hMk54
         nPvg==
X-Gm-Message-State: AB4q+uEIk+MuUnlJRMSPwkn00ETcI2pNyluviLhehppiSBbTo5zOLCN2
	qI4EpUSik9d0r3rZ2nJWW8L229cnVetcgfNX9efyQOwYFTtPf8/ZCBvd6o0U
X-Gm-Gg: AZFdTZfYKiNPIQmxmWUG3+FUxsNuWj3+D6bQmV7DDdsk3wKCzStSJkwjg7dMYOwcFhM
	r7cdpUWVj+YaTznE0HrFfsUBwAGhNJLFkOr+spZhUecME8sGRmirbXR73xxP7MaOSoIQtfTe4L2
	n9q48boSEXpXIsr7Co6+rAPDEyvEOnLV2TQj3ZczjSZYO7ZMbydMuAB+h7ZwxSXpiQJhTXjdQw8
	JWTldcLWDzsbpeTSmcgGOuKyrLSIjte6uylxnoxDIUVrKj7QrAYqSLvTZ6HJJTXivPccVS3/lsy
	GAKGhsZWnMHrx00P3whvKNUzSnhfLt9NgLEhm3ualqXWcH+knXNrYsTjaBkUfbu28r8b461IX9J
	7HRmC/0PTcEOFyjqXgW02qinMBqb5IfLwHjQOqCWSlJY0OvRjbfzEaInsiDCnMx+Nzmm9nL5BGr
	hdXrqCoGJSxzSfXq4B0uVTjB28OPwqVsAXnI34keM69aWvZPSsCTAQbTvztOjlp3PDQc1AcEhBq
	khuZHex11uDf11EO8kP3GRPEIyOrRXeTT0JD56dD0IsBtaEaeyP/FOAwBkX7vkzsOxkqd22epKm
	BQG5jAYVYksZp9x8cUrUYCSVwAuF2jaLFb1zwFT3SmITGnK4pw==
X-Received: by 2002:a05:600c:34c6:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bdcf8e36d6mr114986855e9.31.1798056815853;
        Wed, 23 Dec 2026 12:13:35 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm228805915e9.1.2026.12.23.12.13.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:13:35 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
X-Google-Original-From: Tristan Madani <tristan@talencesecurity.com>
To: linux-wireless@vger.kernel.org
Cc: Christian Lamparter <chunkeey@googlemail.com>,
	Stanislaw Gruszka <stf_xl@wp.pl>,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH wireless 2/3] p54: fix slab out-of-bounds read in p54_find_ie()
Date: Wed, 23 Dec 2026 20:13:24 +0000
Message-ID: <20261223201325.3890273-3-tristan@talencesecurity.com>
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

Fixes: e0f114e82e37 ("p54: re-enable power save feature")
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 drivers/net/wireless/intersil/p54/main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/intersil/p54/main.c b/drivers/net/wireless/intersil/p54/main.c
index 57a62108cbc35..0fb395fcdf971 100644
--- a/drivers/net/wireless/intersil/p54/main.c
+++ b/drivers/net/wireless/intersil/p54/main.c
@@ -81,7 +81,7 @@ u8 *p54_find_ie(struct sk_buff *skb, u8 ie)
 
 	pos = (u8 *)mgmt->u.beacon.variable;
 	end = skb->data + skb->len;
-	while (pos < end) {
+	while (end - pos > 1) {
 		if (pos + 2 + pos[1] > end)
 			return NULL;
 
-- 
2.47.3

