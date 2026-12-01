Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117587;
	b=h3fCsAb7xvF9+vf+Zc8Cq/JMXzNcApkR1QvVwV0jlT8gAgdQqg+mClGWd1LrmYS9eGfx
	 Tj/2caBR/FTjySk8HzXse6UntH/nvEmw7/1Is4FpgMkD/K7YXTxHxsfm8la+dSyk+7Sk0
	 8aA8QkYoMMGreCBoUw5dOW0qeXiT+B+WVdly+9dRolqXAjJ/3qc7Ma4hA1yXTPOCB6l0H
	 k7H1dF53vyHS8gKP1FKge1FEFk/wu0NL6na7l6pDQH1ta/7mIabVPheYi4ck8e5OIeqfH
	 2XNFsLYPdFKnQBzKU5E1rA90awY5Oiik72oaimptqI50yXMI2ZiAROxy1V+nYxFavfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JkDnRsAF9FDsV4K66NF9ZkPEsao4NvG5A3RwKTyjHtQ=;
	b=GSvTCvEU6R4Tou89WRztMC3sRNGwfk29crgaw1icCemb4ZIzM5Ev8RVFYktr55PbmjTn
	 WEAXXDj/0VYHlrCfPvtU6syIADqamN2rv+DSeVTdQiUvDHkp1JLEMnAUAXMQffi0ZqZ+2
	 eEUGJEG7OnF52xUWJXeVJLGcvgKHrzIC65JnntYzY6Fhdf95HxdUuLSzpQjf9QyFroySB
	 huNjqlCe1qGzUAGWJ0D1qnD2gWi5iZ4sKdNf6rABIpfycMSJtquFakBgwlJeG0lhjDEHX
	 7pRhkcqWUyqTZx+IEsBUtJ/ekYs4Gf0YyuXVjKga6ao94yxXIpzinayiLdbq53vACyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjvdOXVa;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 083BE606A320
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 09:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 083BE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjvdOXVa
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so85039515e9.3
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 01:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796117585; x=1796722385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JkDnRsAF9FDsV4K66NF9ZkPEsao4NvG5A3RwKTyjHtQ=;
        b=fjvdOXVa67gcDN8EGDezChl2r++JzE4sSuqIOANEbtPLRqcDg7v+nA6SjE8qQlcr28
         Uw8OG42HH/to5IuZtdXKqwQ2aKVN4PDRRi94ug0bp1I69+0Otnpy/ejwTAzhzuddO8er
         rySt1Xc7vgnQw+ELmA3Z46MD0laqKkKKu+UQypXHa04WPTfOQo2SsbDT6czHwc+IHWYa
         0oVi47lY99N5Kc6cF0qgmVBdhMkXou8dggCqd1J+jtXi1ERZIV9/jYy2pMxG1FOsFKJe
         y0xzfIiA3NWMw3c0lxMH42LRWypFxCjd24gycE+LRFxV8Nq6OEbOyanyhPfv8Y+nq4am
         Q3ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117585; x=1796722385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JkDnRsAF9FDsV4K66NF9ZkPEsao4NvG5A3RwKTyjHtQ=;
        b=p9C0gtvMfQDIIAWgzHrd8DoS//5knl7JNgF/2igDCLywUUTlYQdTwWI6GC23HiU5kZ
         Hr09KjROanT2UKkD8T/JmyxV1tYvXLXrIeKVI6437Kyz4Yf96gfqg9iXf9e7A3QkleK7
         PyPFEZ3nDw1awopgTh+05PKkOtxM7vWTcl1juO17XyLvjeFRhVT+oztxyZtcH3kbPR2h
         yNIm3QOOeGMOjVGmacZrHOJEL0o/HTCbADKcLf/oebT247ewkGi7kP0WQ+eb9l4mpunU
         ht0oCQcobiaPFDq0WIXWGJ+H/nWMpje0341J3f81JXFaozZI4tlr+lCc2eh0JqWHNl2M
         NTxQ==
X-Forwarded-Encrypted: i=1; AL+hErGf7QZxj5wN0UqQKFGVbHiM9yDc6y+15DJY+gtYSMYJzpIgPS8vywc1dqB6uUk6H3AxqqpBLzSdF4joPaIvBw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8ID6LbH9hONyzlZMBH1eXBSnzsO0bQ+3wrnmSdQKql78Xj4iOg
	4EuBhXc67cNB8oayUxAQ+XKpqBs1Q/Dpn8Fob2/rI3PvWfVFgWjKJV7Wrv2AT5Wo
X-Gm-Gg: AZFdTZfGOq0vaj01BY/acl/klTGXTUseefmsCFPF1u79NYHC39iG5f5Yg2N/zS2Z+Kc
	5GCY+q9jJBJHKo3BViKOqLBy5lOq7iLeEb4Bs0VKC4puOwrWe9rtSuw7fl1pn5Fg2n9kM25FlPx
	co6m08XGFS0YPztHv+w8MHfom3VSIYOZNPyXOyaUbvWupJb08KM2Eplo/1A+irbr3mgnTN9Ry5z
	M3E6z+EesL/FAkpEV/QG2bKu2VntjLYUvg6S6MLHrtZbq2ZXOauCehxiwRn4CnWYj1nwYvecAN7
	wkbz76m+xjR2KFqRXeOkLSkzFQmTQS7eUgb3xGJnl4BfVuuIv7rJX6JsiKnM8qWwk/BjVBC4/eL
	IoYfx6ERU2Rv0oHmEVherFNo4p9VholIrp9qxdR6IbJPdNGUrGFjb5KAUWTCM7UA3t+YYiJouXw
	oZ7V6/IoZefD8ZKPElgStROmLKqXS3Qz99rX590kmKZRGKjehIoYFcdlPRDEX4ybVbJ9xxw5pFr
	AxMtnOBU9wXlDkrIM/rfj0LUG2v0Hwv8gJdkDNl/nRsPsqILFXri9cx5JptLOi+uVuUHi01XHUv
	jMfiIK3kNUiE2wydo2MvfQP71/uOYulJsUE=
X-Received: by 2002:a05:600c:a115:b0:4bb:a5e1:7257 with SMTP id 5b1f17b1804b1-4bba5e19362mr307531785e9.33.1796117585182;
        Tue, 01 Dec 2026 01:33:05 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865b1sm1019392205e9.5.2026.12.01.01.33.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:33:04 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: =?UTF-8?q?Georg=20M=C3=BCller?= <georgmueller@gmx.net>,
	Jes Sorensen <Jes.Sorensen@gmail.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Shreyansh Khajanchi <hi@shreyan.sh>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [RFC PATCH v4 2/5] wifi: rtl8xxxu: handle rate control per mac_id for 8188e
Date: Tue,  1 Dec 2026 10:33:03 +0100
Message-ID: <20261201093303.1770563-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <f5fd26714d214ba2a5f32dd4b8178c8a@realtek.com>
References: 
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

Hi Ping-Ke,

> > -       struct rtl8xxxu_ra_info ra_info; /* 8188e specific */
> > +       struct rtl8xxxu_ra_info *ra_info; /* 8188e specific */
>
> Can we move ra_info into struct rtl8xxxu_sta_info?

Yes. I am preparing v5 of this series, as agreed with Georg, and it
will keep ra_info in struct rtl8xxxu_sta_info. The TX report handler
then looks up the station by the mac id of each report item, and the
array allocated in probe goes away.

Thanks,
Mehmet
