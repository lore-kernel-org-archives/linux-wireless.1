Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207680;
	b=M/tE4DfBaxEbw2ADCyQNBxDj9F5CywpndgtjkjrXfD0wjNOZKh/PVTQybKOW7BbHdeGD
	 jlMw9G/ySm9Fh50AXK3ju3OZZIQGBNipov6+SK048hgJ3vo0cZuTrEqxpBnjlmQ61PBN7
	 a0ntB9Zc6qgn5MOG1RxJfbb94YAXcX8+JhdhS7FXyiS+Ti9KiVY7quqrl7aXJ7PKHdp7J
	 1NXP0wpjXH/y7WYSEctg2ePzgrcpOIytfN0PWt61AZ7exopDW3H0rT+o0pBMx6D55PJTp
	 b6VfKl1l1769d+plphwQcNn/KNiELcTu7P2RqyA5tsH3GqvVTVvSFMLkjpIPPyvRZDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GUPvyDmBkwqmMNmDGIqrl9JRzLug58d1ciU0NoNK0LY=;
	b=dXxxnEj4+bZWgqEgFNdEufOg/s/4DukRQ3VjwO2iO2O+vkDvzRbuEpujvHg3CIaJEpms
	 mUwg4BJVtYS5hFm1UlR8RfY6C6a609qca7/d0/EO8grvFqEHlKTYrrnYqgAOmbSdcsuPJ
	 +rDkxeZvJVykHGwjwhsebvoXSz96/76JgeratxAcBkx1ScdyoPRK009Hntv4BNx5rwCZ3
	 BqinTfCXw4ZrKLKJ9JT/0EFz35AuuSM5oM/ddbvZbBF8I4OepXLGHbWuXDKldYWJx3gXn
	 fG7qXZEc6WjWvkhkA8u0ypDd2Q9KQZmJMB7LyvEw857ARPnyKoeEWtAgI/mEx5YKnvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pfuep8F9;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DE47606A6A3
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DE47606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pfuep8F9
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so8198150f8f.2
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:34:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207679; x=1796812479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GUPvyDmBkwqmMNmDGIqrl9JRzLug58d1ciU0NoNK0LY=;
        b=pfuep8F96WAlvCZTt1Mkn3GqD1nkFpS7Ia4bY9f0pr+WdiSWolJKQcAXR+c1z7CnEE
         ToWtse+RZBoKIfqN2qV9Al1dMMzJWJ9w/bfunB4CPmr6Go3vZCytXeWIg3RxEhhr1ZKz
         j0Hh0V9F8CCgkcUNTDEWvV07dwYqxMDDjwjbFpuRHOnmF9cCxer2VQGyemiq0Wvam52d
         WZOHcCPFx3Y5RZB95ActQfxyDqE4MFJc4Liom3giYNEBYcbQKoLo/M0I2xHd3GovqOBL
         YNUBueWzoL9slDQ8drQw28Pv0+58mdWZga3+EY2yWI8zJLL9njObhcv3L5sSBv7V/XfK
         cpwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207679; x=1796812479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GUPvyDmBkwqmMNmDGIqrl9JRzLug58d1ciU0NoNK0LY=;
        b=AkYw41jOWif3bfMnP/HISCvAHFXxO1p4cqxCYabRsoYzdSjyLWGmhUdtnK29m1Vbtu
         FAimmcPcDyWR8zgE30AqOgxKD6uOLJ/XxyyMTN1rQ89EZLIPkWXiO2WeIYS4qljWzMqo
         rFIwkPkujniWQgB2UdvjQKl4ezsU65NWjHeKRDqzrdcJjtcqATkgDINCStR0eFpbTyYV
         Nlv33stWjhnQ7G8o+U6C09Q5OAgksWaG0C/4ezbUPgA/8L3eFMgcnHjQl5fVz3zKcz23
         5hrWTOpbq0ghcmMiJxW+NKN0ikzf4A6AvwYamamSjbDBW/N5xCK9T3OUeQEyJ5BHeA8A
         nrGw==
X-Gm-Message-State: APuU4Z9q/OKxiI1y/slPPQjcXUZ/a2oDrZuLhRlmk/XgXiEN0Sj3tXA2
	janbZQ6cHwm6tOsvFa/7f+fZ1qWBElFI5oJ0iyRFXfmmh9YNUiU76QJTKNeC11eENqHwrNEMrje
	/5GDqgTo=
X-Gm-Gg: AZFdTZcEWQJXqmOH4M1OWe5/sgdM9EeiG1M/sv08Os81uVoVmVUJ60NXZYnwgOGnuYU
	ZVnA2n9yrAdVt312PqoM2XPHi9sK40bVdQwJdIZ/f52TrEen1FRyG8cQrp7hYFD7uoVmjJizJwN
	/sb9d+gX+EcGhkJtN9H44gP5ELUB1QsZCCjJ4+nc12DrNnyvW5GAL8yItdW59NaL0wL4Pu1NwOI
	Gm6yAxo708yqkJ9ub1dE4pwWioyrg2nIPlm1D4RD+JxA12d+KYxqeSQmHR2GrsObcvtCzPmC+K9
	Zb2RBtr7HVkmyRbAraDOdnFUGSxljUHh6ENHFbf4RfZMry/l348IZXwF82U4Fkn7sSYRWJ/pLS+
	qxzycR7yZlyMjGgm5zX4GB42kFTTc+m/+jU9s+hPEMahmwKKjBPNzppDnj8U6soUze5fYq1R7ro
	gg+FSU1hOi6/l3Edn9e4Q9hqWDpynOyvBaGyt3Qar86wUZCqVrtcLph7DVA7Pj+UJHRHPoGjOqZ
	aTvIplgWVT6bWoA+MQB2QKL+jDLYxLZ1vbjScCNkcArgF8RBaE2p+yeg8o9oA+XY6tdY2NZ6Z61
	/+bwy8+rY7uoMV/NgtRWfNwAY3R8dQBin99qJKT0nwdnGFLXPzvgonwDgXxIqKM0HQ/NEo7jOPk
	8FaratS93QrEDmBWjJFzrydBa+/xrldd+et8yPcq2GuzdkrKflcGNPmkQ3/yWt3135jSE7lEpGM
	MlrBNUnJwaNI/xy7jMLP4xn1+Hos/b8QOECtM0jtFOsnNOJyPr7EFHK6X5Ydyi5pfUCw==
X-Received: by 2002:a05:6000:4617:b0:4a9:760f:1824 with SMTP id ffacd0b85a97d-4abb19c153bmr75770395f8f.21.1796207678886;
        Wed, 02 Dec 2026 02:34:38 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ad6403fdbbsm64538348f8f.15.2026.12.02.02.34.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:38 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 09/12] wifi: cw1200: copy platform data into per-device storage
Date: Wed,  2 Dec 2026 11:34:28 +0100
Message-ID: <20261202103431.3727508-10-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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

Instead of pointing self->pdata directly at global_plat_data, copy it
into per-device storage in struct hwbus_priv so probe can override
device-specific parameters without mutating global state.

Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/cw1200_sdio.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
index 4f4bd668ebd2..2f25cf0028eb 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
@@ -50,6 +50,7 @@ struct hwbus_priv {
 	struct sdio_func	*func;
 	struct cw1200_common	*core;
 	const struct cw1200_platform_data_sdio *pdata;
+	struct cw1200_platform_data_sdio pdata_storage;
 };
 
 static const struct sdio_device_id cw1200_sdio_ids[] = {
@@ -324,7 +325,8 @@ static int cw1200_sdio_probe(struct sdio_func *func,
 
 	func->card->quirks |= MMC_QUIRK_LENIENT_FN0;
 
-	self->pdata = global_plat_data; /* FIXME */
+	self->pdata_storage = *global_plat_data;
+	self->pdata = &self->pdata_storage;
 	self->func = func;
 	sdio_set_drvdata(func, self);
 	sdio_claim_host(func);
-- 
2.56.1

