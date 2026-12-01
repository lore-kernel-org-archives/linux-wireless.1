Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117624;
	b=kO9iEsjxiwIsNn2YSpj9PVgUeF3riIb3ONsef9NH6nEP146kz9c9u7IZlhQ00+IeFYEB
	 3A9jpLAGlvS7GGI+xixbjVLacjz2ql4I8HvfIvsIjrTDPvkRVdcRz+9tYlYpE90l8qKB7
	 rZYzZ1SrSqZ/1ahGPJRcTlWR4f9o+JhhNsYC0UXU2dj7Rai/m7AqaCobxnPwYZ/9812st
	 LCX0yd2vtEuB3MeegXNu04WKDCklAj00plfLm82lmVk9Hg2fqdrRWdnyIB497QcKN3/q0
	 QCn+s+a/AgTrCAXFqm3gBUxjbmLGbpUFN91d2JbqtbhQdVkrSVMeaoxuXSOfNMePHsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jfB1r1wAGKcdlT8g9Da1ekSGGYhVPPKpBQJR5enHsp8=;
	b=Eap4UH8V/po5/YbxeeWDQptYU2WfwLWiJy6lU2TZU03E8vdifCTehSIkqjdhk+pQomTF
	 gWutSfi3lWhqmWX7ty5N4rr/stZbssFPkJrOpTdJUiBnF4NFnAsV0KTgQTBGlzYs08kc5
	 kKNRWmO2jKQ7gySfaLCGeoT/bVCtmH+ZuwcpiNNdrBru89sJ74jWX4t63agM2mi/tTEvE
	 Bqda6QIhdKiyu3+HkTCej6Bs/9Nw8tzOTAjmgFcpwelF8lgHNmnbMQEFARWTqX7T5OSFt
	 PmeXdSBk+Zhy8lcBeI853C/Lm4hLGFezVqY408w4Tp2gf9bNx4Qjl6jB2mzNx+0BVbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wTImzvrW;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95FC5606A325
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 09:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95FC5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wTImzvrW
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1550600f8f.3
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 01:33:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796117622; x=1796722422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jfB1r1wAGKcdlT8g9Da1ekSGGYhVPPKpBQJR5enHsp8=;
        b=wTImzvrWquBcYUJmvd9EobTLQv58MbgNiQXOytHZCi25T11Htd93imfTmh/MzZmEb0
         v1s9ItGRyVV5hEEvu9rulF5wFgXmAzc+9+xNz3OOrIteI+01NaI9dw0hM3oEGfWMmZr/
         +1d+JzFYhZWn5QJFH9vuHW/59DzwBDpqeZ351+2WL6dP9mtJ23hDGThqRXDRdsc2e+1v
         Bq6LyLf2/05bUkWt7h5/7FyvoUNmUQdxHvsLvMFbwdcnkTRy/oJva9/nKAHpa7yF4sAR
         HL8i6vu3e5iYB3JPCR+Nmajslkl2jTcNwK2LpzpWtO8mCQCVeeF2Dvk5/GIrDAhpuhhl
         wrDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117622; x=1796722422;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jfB1r1wAGKcdlT8g9Da1ekSGGYhVPPKpBQJR5enHsp8=;
        b=Yrg3upW3CpGOlWkhpxNqfSPr3RgE4rdN0b0rWCITTFiLUVPOxoH3DihGgeGyVbAZ8/
         BkQeeIVsjaOIQRG/VtkNkdBrCG33QB1ETIks5usEs5wYIQHhdERrLJ7F3QedV4dZx2eu
         nN/cQs+PalXI470b8VUQX9G6w0H0Z7j/ccWxsHvWbSitOA2GZVxzbVU2YvMs4Wibasoa
         4DkCMsJ79ECwipaAltk8jzJUIz4b+qw4ATyc0xWsAi6Ls9VCxSpR2JHCbfIUooXRrgqZ
         fHwYtpHu9aFclnFYi4A8CjwRD3g88n+fcwm5yMAE1Mu0QUS08mZ014mB3oE8wD3w8JW7
         ISjg==
X-Forwarded-Encrypted: i=1; AL+hErH/N+V1U6N5PaJ8E2hSZ/YdIUpRjk0syNSqz4QQrY/Klc/617rAgy2Qu9d4gvhpv55YXkGaIpFiET0NUFkpXg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9fbMW0K3wDGBESeuxq59hyo7rY2S2klwc5mMsEiKx5Zl2biKvi
	LjtH3KtSXtgjslGhh1aWAj1WFUOHkLXONMyyCA47GJHAEyqmuapv6piD18O2VsKP
X-Gm-Gg: AZFdTZfpD+H45FcSQNvdp+jusOewH8Ds6/XLfuTEDkpSDOULBplKDbUxhosGWN70sBQ
	Sd90P7VtKzP+m6Nz5Vg9H1nwG2EmThZgKeeHDW+RUcv5k2Oo0cveHsb6fdS1zirNr4SUmkjc8R1
	4ouxmfgtIx7zi9miwVzIp4CgrJH5iwruyHRr1s+QZub5Y0wB4wjIqhi5cEYIJ/WtoT1UPEkERXb
	hOxBc3xYcRTrkOB2HKvbbjFK9uaFQ0xrBbWNaKD3Xd5KYJ4b2DqdvdcTvqNOTjLRdjwegETaXyL
	N9jxAY41iJxvRXkuSaJunfE228J8ygVwS2ca3dnhD4rRTVPbOddnnD1yYrn+J7DnwGzyhb/R8fX
	80xusg6ZkdRNbx3VRl952EJtxmMsQqbtEI1LTS+ctJMEHVIBt41kTEfMH5LdX9u/lXFjyTtz/BL
	wqbRp1wexCX22p7Z9EiX3KbshsKgO3TyXCY3t08aV2rFMG9jhL4JwimtH3J9DpHnuWucOMSojVy
	Lx4btlwKY9EapjdWw7SiaCk04R3K6KSpL6d/E2DH84cJeaRabvAKunWL4WdUEeH2MJQhQadcrc4
	zTvQkT1PqnCz7JpubjktNATq7AzISNN89KJFsDq4klrWkNetw52UJ1yZ
X-Received: by 2002:a05:6000:2282:b0:4a7:bde4:4d15 with SMTP id ffacd0b85a97d-4abb71cbb96mr69494072f8f.33.1796117621880;
        Tue, 01 Dec 2026 01:33:41 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3c4dsm58758737f8f.46.2026.12.01.01.33.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:33:41 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: =?UTF-8?q?Georg=20M=C3=BCller?= <georgmueller@gmx.net>,
	Jes Sorensen <Jes.Sorensen@gmail.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Shreyansh Khajanchi <hi@shreyan.sh>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [RFC PATCH v4 5/5] wifi: rtl8xxxu: set macid in TX descriptor for 8188e
Date: Tue,  1 Dec 2026 10:33:40 +0100
Message-ID: <20261201093340.1771084-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <c4de3be293ce44df8ef51a3af2291597@realtek.com>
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

> > +       ra = &priv->ra_info[macid < RTL8188E_MAX_MAC_ID_NUM ? macid : 0];
>
> If ra_info in struct rtl8xxxu_sta_info, the logic can be simpler.

Agreed. In v5 fill_txdesc_v3() takes ra_info from the station of the
frame, and the fallback for the security CAM index is gone.

Thanks,
Mehmet
