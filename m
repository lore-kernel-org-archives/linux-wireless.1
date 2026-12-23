Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056817;
	b=uKV3UVUqsjx9TdXwDmxklNAzdSjlR9/E+k3dCr8uoC1U5+buY/gs6oNwNao+1nt8Cvj5
	 +JJVhRL8bAYwktN2HIfmsoOTGHMFjr1Xyj6cDN0HilHffiU0HZzFm0ridE0za5M+akDrJ
	 pPE37saYeDgIHVtGU7hjDtzJNwf0Ma13vaIQDoEH6E8bdJKseB5u7xGoheQRRC97hnDt2
	 fO7H70SRgRRvgF10I7hD0TUfOQxIQKVEuE0hGH6tbksUNhHVczxxK2WuG94E1pC3i21EU
	 1Q93/+IJZeDyzqXyNJQ8uiAhKvutPwWGJ0fCp1XzkOJzg1bMQdpTNOoypAhAol0fVXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=umToZo0qJupbza1DtCmdKIGhW4OCw1uKT0PJmlJDu88=;
	b=P7e92v5WOxnwEgAnG73rUwV1cItmDdEQzCysi5gJtDXELM0pwYwWGap6VMVZmMNqNTPo
	 vc//z0tiACKM4uJdg+LNO7FFOeUY3aeScsUBVGF38JHO4SKDULrKMiCLXN2yH182Jp7PK
	 uDWbdfF9Cl9dFxRNZR0rh45REzyCPJgcxm0P0U0KZr9AmT1Q0PrH6x1efo86twk3Y5Qlc
	 XOL4H+D/i1dRqZrfK18RplWFpoUgxii3J2XTkC9KpflXse1qoeHWHOlGU5iy7pqFyel0e
	 zek4iMiHErbvpYdkM2CjqkDvDC92aO9Qe2DKlBnj6Kwo0cGwykrbDr6juyxmubdlkwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JZ3Lf6X0;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2ACB606A336
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 20:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2ACB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JZ3Lf6X0
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so20671785e9.1
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798056815; x=1798661615; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=umToZo0qJupbza1DtCmdKIGhW4OCw1uKT0PJmlJDu88=;
        b=JZ3Lf6X0pcZyUDdMxSSIs7tin0BU5gTpeF/W8d/20bfR2e96nf+FRGbBEYnO3V7gsC
         Kh+PigICS4zDdfl/lEam+L5ZGg7djwmsbR2yLU7qnPK/EysVsr4u4mf4HLGbAXEfbPMJ
         xMXFQ16Hh2Mz7kylyDhTRlmMhdBd52B9q9vAdDC7lxRv1l9gvQiZ7X209wr0Knh55CX8
         8srdqOcVUMjTFgXOPg9SPYoRWyXkU69owkS9Ydls2JBpbtx/sZsvmQTxrEF7MAyIWfXy
         8OTUwzWWntNIUL9QrdSMPzbiStnU7g/RGcUQQO8PwTT+KvEwYjHbdPIPsD7mA101gPlx
         ykMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798056815; x=1798661615;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=umToZo0qJupbza1DtCmdKIGhW4OCw1uKT0PJmlJDu88=;
        b=jl+mf+Z9IygSxriegfL/uyZ+lpabAn3/Uv2uKblmxKwgotA1M1Rf5fbFrpoLc/Y9xN
         zpAytFtHF8erlrBPBQ6jdCVvddg9kPllnCVuTjEOQ81ZnBm4SFlA9FWSBibxMfcTP5yB
         Is/JZF0L2cLArPRy4qooBBtUvLIxRAcTs27Y5S5m6HlabfvyWXvhvbbufJy5Q+FT9dNZ
         idwVFJFlaW0AtfCNy8f5oVN6R1Yb/59N8SOWo0JftNvgbiVzLmGLGMNWINMiXq947e9a
         ydCVTNQ5VEQpSmniu1JkOARjqD+DQLsfCN+GRCF69xG8Q1Iz3Dh5/0bjk6qPymFRnA2+
         E96A==
X-Gm-Message-State: AB4q+uG1G1/BVbFnQ/fHmL3mBCIVGFOo6S4wnJTGGhKg11QXbzBbViYa
	qHRMgLoZG7lgpW1x5PR/MHZjo3MYlii/PCRba7gWcKwKNGCbsr6eiuptYf4z
X-Gm-Gg: AZFdTZfgMXGUV4MTr4NH8yy15E+nYNprDfgzLzwmKkyBgIgVcjfF8sGa0t4Oid6Kb59
	OtEVI8vRyworSrctY7fCxGMF7Pxwon3O53LjP4t4Jd9QWw7AlnR+dxqQb30LT6hqPYvEIWQtrou
	ty6faFs6Mww0XQ6PX7bD+06DvvSnFFUh1XIXs/N6pqyt+uQbKiMl0MzRtw7CmmifupnvU9awULo
	86bFn7V7oYVlWaqS1La5Y9x7RoRG+Ja0I2CWF+ibQ/ILhVdTFWJLVXUxlzlaD6Qem9F+G8LhPaD
	dEs97Y/J3sQzex8ZTnW3uYV5vHIBuvIHxwRaslAoDbva94q2QvbtAxlCZu8IigxNSvG+iARsA72
	VIr1QrOVwCXpFex9NmiLAKtLMaPVh2UIyIRrcaDRJPHxgdp4IZYzeTg1ph0MMxwomMeRYSnJhFO
	izReta9rQ2UdPG0jBww1CAkZt2QCmpxScLGFS5voQzx/0PENHkAiMx0gc4HzlY2eHX9M0Zzv7rQ
	MInqX/lxm0072F9/Jnr2n+XByFJE33b8FPIock9HBiSaGABGQO+1hnafNVVB8YbXCQbuAeZ1akG
	CdG3hOAAoP5sl3dSyB9jBbvRWv+C9gKhTg83eNa+E8VD18mQXSc=
X-Received: by 2002:a05:600d:406e:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bdcf89557dmr119682195e9.11.1798056815346;
        Wed, 23 Dec 2026 12:13:35 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm228805915e9.1.2026.12.23.12.13.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:13:35 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
X-Google-Original-From: Tristan Madani <tristan@talencesecurity.com>
To: linux-wireless@vger.kernel.org
Cc: Christian Lamparter <chunkeey@googlemail.com>,
	Stanislaw Gruszka <stf_xl@wp.pl>,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH wireless 1/3] carl9170: fix slab out-of-bounds read in carl9170_find_ie()
Date: Wed, 23 Dec 2026 20:13:23 +0000
Message-ID: <20261223201325.3890273-2-tristan@talencesecurity.com>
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

Fixes: a84fab3cbfdc ("carl9170: 802.11 rx/tx processing and usb backend")
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 drivers/net/wireless/ath/carl9170/rx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/carl9170/rx.c b/drivers/net/wireless/ath/carl9170/rx.c
index fbe46a5e4e415..2b8bd01ee317a 100644
--- a/drivers/net/wireless/ath/carl9170/rx.c
+++ b/drivers/net/wireless/ath/carl9170/rx.c
@@ -497,7 +497,7 @@ static u8 *carl9170_find_ie(u8 *data, unsigned int len, u8 ie)
 
 	pos = (u8 *)mgmt->u.beacon.variable;
 	end = data + len;
-	while (pos < end) {
+	while (end - pos > 1) {
 		if (pos + 2 + pos[1] > end)
 			return NULL;
 
-- 
2.47.3

