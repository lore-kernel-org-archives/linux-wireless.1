Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798297140;
	b=w1tm41kARKbzUTlHhS41v+wQRykDgi6W3YFEG+54UFY4ZwaHcZNKhivsb/6H1Uf0t9pe
	 HYnjWMKS63xzXwZ0MP6QKFLjIYUYyFIWoF2gJiGMDxxh7CxtKDfYXcw2x3LE6YLxd8I9d
	 xctFLMPkZ9hk39YtBE3Qhgoajrvw1I/J898VCLoV92/aJCsas3ZLp+ZDI1BRU4qIgp+HF
	 SiuDrqQIXghQBZv2epF/sGODOrBQMyGyNC51ZXxLbCOEMWEkFWHRuSm33esuE7VdR/KUB
	 P3ySkV2Dme5pxLyWhh425danVsDgIlh8immCAJZlaRIfwM9Xzhc0EgSBrpT36PUcsxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798297140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Delivered-To:Received:From:To:Cc:Subject:In-Reply-To:References:
	 Message-Id:Date;
	bh=uWhmOcwri34b3Bs6cA+kAllwYoi17QtLZgf+m04IeIA=;
	b=bFRgqArKA4sHkxN4FTg100LIUGRGy5y4Y7GyiFCz+P6F25wBF1Biq/IcSVDf/ald6cs8
	 UgMPrUy0Kho87hxf/tkOj5zJJoyqFZSpRMVT/9+jiGgAhhsutjWBNSoglUO25AFETNLdZ
	 IHhGGu2DDXEkE5iWMTyyt5yUa3vlG/wvMSe016NCqt8oQJ/RVjMhHD7Xk7sN5i90Hv8r4
	 O85cUyco/4eVrfxouRCsGul+WIJYjFqei8uPkDhYcDQ/ZAWj9a9UISvPdLubEkw35EuHp
	 OSTLxGsj59H8VTadefG7gboyABQml3ZVTOQEtat+j/uvVKHyc90nZmx3Z7RIvvIT04Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GU2N6CAd;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7E8606A31F
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 14:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F7E8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GU2N6CAd
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38aa699ce1cso6863319eec.1
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 06:59:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798297139; x=1798901939; darn=vger.kernel.org;
        h=date:message-id:references:in-reply-to:subject:cc:to:from
         :delivered-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uWhmOcwri34b3Bs6cA+kAllwYoi17QtLZgf+m04IeIA=;
        b=GU2N6CAduBE2ZmX4/lnqjGLyUGqPFRVApejzxXmGhRbu+ytkvZH3qtNx1Zu48qUlZf
         j5VJzdRhxw5aZVNAp5phgtFZwm78Z3/KOMfGvCtjFskicnk3cjNRy1HXAN4fe4GDGvqC
         GDpRssLLG9KlklkwzNV8Dy9qFmADoL1t5ySoUmHZidtbCDT1aNnnJOpJIphE09FmDTyS
         0W8mN1vMZu9m3s5uxkxbunZcV7AbPDjUCf9aUcXP+Y/po+ctgI/DlhjJNwLwVrwOnDyI
         D8NM9oDEXS7uArjbHRA7DMXaXQniVCotQHFnUXQ2fZkv/n+P151XFYYtM/uV1/kenva7
         rk+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798297139; x=1798901939;
        h=date:message-id:references:in-reply-to:subject:cc:to:from
         :delivered-to:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uWhmOcwri34b3Bs6cA+kAllwYoi17QtLZgf+m04IeIA=;
        b=ge/bn38znp5Qhm6IWrYFpE79eSGiYsWglpj8//dzBkCiE8xBmEny+4Zzl5dSKtaene
         zg0dEBaZIFDIN6ZxhDFaoTBUUbgPbJqVcXR4OITjdwyhq/gVUXLoNH0o6LDAbcconF9W
         d1tgAJuEsMSmovHq6e5xRCXQNIuY+hwS/RPrF+6ZUqCR9IC9BtPpY3wOXaLmpM1l0btz
         QZOYk68MXCNJruuw7Xro6KAC/4uOtdxGiglqqq58TiB+l6Hvp8J1eM6TWGmI3wHXNdQo
         kfmZKK+lVu1Oc1mCut+2ZJIBtfj/QR8u32s29qOBhrVqMt+VlV8XYCC9V+oZycFyMrcx
         tdVg==
X-Forwarded-Encrypted: i=1; AL+hErHWhe2OcO4rgyvdQ4EwkTi93XasD7EgBy1uNQ7rPl6y7wxAxLSIMoZMokb+7PZr/m4dTjjgmTafVefh4E2EeA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHsxyFQCG+m3iOpdlm1HnLpzCJOUO6SoWQ5S/Qt1GZczhn1jI67
	yT2FDx3TlQd8yOwjyVNDqSViDuglRv202VcyHI6y/LXy4OuUMTpSRFUKcvOpQA==
X-Gm-Gg: AZFdTZcMnz7TaMQ23WGye1mFsqkLqhvJ4xSUl/sL1HxHtGlp0ITxnaxAcgsBcspUzeF
	EGFfip3ymQNkZ0s3aoo/y20t/V03whZCX4iJj88ymzOa2ms8FZG92JzcB0PLHf6VYdS4yp1YHO5
	E5J9Bxwfz3l9bcdO5GhLw7MI3c+Wop609h4X4VeSiVNafyJKOwHPmQshYvIyJtLal21gknKABsR
	0R3Vi2r1+p3n0BJOXs8si3gkMBTqfbF3sZjlEvU85rY6nkKH3e7eYlpeyc9q1VUrhgsk8zJTlDF
	T26sIvqJoVAa+kiVd3f0IX9atlsGtuN/BkkPljA+pIX+9nCRKCu4yxQMqxPsJULm1atKY11Zt2c
	hJ5RjwTg4zfbDxUnLInWewGqprb8EoVo3RHWk4OBpEbxigz0nquUlDZ5Hyrz0c+d8PlsmhH9YmO
	V6sFJPLTStf9tkh9qPwU7bFi9C3wbVYkO4LQ1N85yf6EcRK+z9zBcCh9xlsT0C2DbyyZz94HfmR
	j6Ql/4iLroBamqzCbWEtu4N5f45YHwvByfIuvLpmrTYHL5Ww+6qzDCOiSB2orTYq/ZPN5I5prTN
	VNbvmcqdoFyEU6npLLjvtdYz5Xq4+SN8AZb0CzuhkowS+A==
X-Received: by 2002:a05:7300:6c20:b0:38d:19f9:e12b with SMTP id 5a478bee46e88-38d19f9e2bbmr13435823eec.21.1798297139109;
        Sat, 26 Dec 2026 06:58:59 -0800 (PST)
Received: from localhost ([240b:10:ff26:df00:72f2:1d28:94d2:41af])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm8887287eec.6.2026.12.26.06.58.58
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:58:58 -0800 (PST)
Received: by dl380p (Postfix, from userid 1000)
	id E8C8DA1AC24; Sat, 26 Dec 2026 23:58:56 +0900 (JST)
From: Yasuaki Torimaru <yasuakitorimaru@gmail.com>
To: ajay.kathat@microchip.com, claudiu.beznea@tuxon.dev
Cc: johannes@sipsolutions.net, jeff.johnson@oss.qualcomm.com, linux-wireless@vger.kernel.org
Subject: Re: [PATCH wireless-next] wifi: wilc1000: use unsigned types for the WID length and payload
In-Reply-To: <20261201112149.1848632-1-yasuakitorimaru@gmail.com>
References: <20261201112149.1848632-1-yasuakitorimaru@gmail.com>
Message-Id: <20261226145856.E8C8DA1AC24@dl380p>
Date: Sat, 26 Dec 2026 23:58:56 +0900 (JST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list

Hi Ajay, Claudiu,

A gentle ping on this patch. Any comments, or shall I rebase it on
a newer wireless-next?

Thanks,
Yasuaki Torimaru
