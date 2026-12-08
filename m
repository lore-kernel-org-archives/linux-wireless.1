Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734648;
	b=gBwXK6Kdef+fUY7OV7pM8uFd7FRtGFR8qyFwhGL7jsNVPuxV2SegYTypR/9vfdGgch6U
	 xSp3JFWgiwT1sKLP945JLWi6vmopQmon/MdQ/EtSm3vHEhz/JhJl+cNQmlYRBALDoZrmP
	 kPRSVurEpgXHbyC7Jh060occXmgAfgyxinqzn6kv4yS4/L1qwDWp+vVrxF5kbjqCX3VZ9
	 d5bY8//cU+V4OWvYenBwEj2zlFuhVrERzvFLcyTIcqpmo60r6YPXX3z+8pCDnzQLhh1tF
	 g5i/9nbmBG8zVgycwQcq/nTecKoxksKF39Xj72HDxsV7uTTUfamS1pR983Dk6QuT2RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r4hAMbXjoAKULNuIUjSVz5UlttlSFoYrqiXMyE9GbHc=;
	b=3LRxWraycC/95Rf+ixUtwSbaE94d96Bup+y6W136FtOLjvl1tzLRGrrvE8poYGhgBvih
	 GFCOnQ5lcN3I461mwFW8AhdyZIIpWg1TqbYRv3vPk3GtADGkaaZu2dOoO8azW5k7FxP6W
	 PDiWyok62x1nur7B8WXNT7yDNkUV8amoQZrThfG4roPiLxjAiVSM3nIn32t8/yD7n/Odd
	 fPMmZEa5CMBX8wiKHNEi//ffCIeQKT5GCrG2ys1FQxQmb8/xRKmKBEOTyVRMzQ30aIwK+
	 kzBBygsoNhWaW173i5qSFZg24A1JZiRPgbSSalM825JiyBkABJZOZMWfjjfV0MV4G9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QBjTVkJb;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF7DF606A31D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 12:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF7DF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QBjTVkJb
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e47347279so3254738f8f.1
        for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 04:57:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796734646; x=1797339446; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r4hAMbXjoAKULNuIUjSVz5UlttlSFoYrqiXMyE9GbHc=;
        b=QBjTVkJbDwF0r3Hr6ubVvodVioIG3quQtkOF50BoHB0wYh6f0SeS0VLv2xHEfQMNw/
         s3VWg0sKJnpAvv3UvSe/EpdtyoA6FH/6a9j6KZImA3049yDpjV9t4235Isy68xn/mNnG
         j6ZIUsx7erOtKbzl3VpALe0+zELq3YMlmlyRcy7nJ9ldXtV5RyNFe58SbnIOg73WOBWr
         YGxrwFlrQUkQhfQn8CT889QPTK883Yjmk2PqYERQJH8z8t6+WDmS/Sm8H2BJyYUf+7Z5
         aHFzCozMWTEiO+SlwBsHGePPFgVCD/wW8f7A72YJHTGoDWNsThxEWD4b+KKJc36e57t/
         xt+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734646; x=1797339446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r4hAMbXjoAKULNuIUjSVz5UlttlSFoYrqiXMyE9GbHc=;
        b=qQxKCE/LxK59jJ1wrbm7oGXcVPnM2meBfwT7pfIdz18AOirxzmaVL8vx7i8kdAyUMB
         jxyjC7uBxYzbvU5PoKiG89xZMqAFdsELR9Sl0nrnAruWmkziW4bCelUZQLccml3kx/0Y
         N1y5GnuvJTUV2kZkezj2DG/ZLOcHikWj7uOLCLGAeyjrSzd8rUPdshP71QkONQG4bvih
         mCpqLDqYod21fjA2hiedWTLdWAuoDYkN+rAGBJAT9PIm2Fg8b4U9aJEJ6HybOsZ6PEyV
         n86icwnJazeCmoGzHbDUXkas6mPqqhbG5CWCR7/QOBtdSEszSR0bSP7udNJqcneVGKSN
         KC2Q==
X-Forwarded-Encrypted: i=1; AL+hErHZolUpBTEGwNs8/P4L1ieznHdmPZnjy7PvYr7iTnPreXcrf/PpUNmV1PqKdW8DIpVYHIoa4Lra12uSt/4EHw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+Qnos800nr0NP/dHIs2bAZGrx9LJerYl/x2l4+MMbH38q8RoFc
	UzWqSjKdeARes3AwUFUtFAuT8akOZJyu55Z0I0qA3Wfku3Px/XLgzeq3
X-Gm-Gg: AZFdTZceUTAAhlnyQEKI0iSs2W57vrvcG2cRmQ5pGJVRI8Ij8pCcGczFzCEcXDokxj5
	CUQ2eGl+SkSv10e9H0G0GwecHJ0yOjLLOEMSdSIhK1fN1nuLdxDQAlueX2kdUMH0AQSJBIyqYJc
	IAuIxoYgYblFOp3gyqngN0VDxiagjAlBvdOr0M9ILzeYYUihzmVXZmuA8Q5ki9uFChiy57R57pM
	16r5I5HQ6ErTzwoZiflPhjo1yfB4anpmk0PnXYYH9Ety6YHBU6qbbVQi/aD8EpF8fBH3lZTiQvH
	MIvuy0P/5ZRL1WdpPgiCVVWk3Lu2c7isuD60eQq7l4wmJ/wWbNEjH9GiWAXoGlsdoU3ue+Nhv28
	zLHAkmHmu+BEtwzuRoDLzDWXTvJxifTTC6ufqbtMlNV2TAxreGUfdaWXUewTz4ZSB5fqcibqU00
	VkB/MsUVYvKDf141WeQVi4RbEEubUTytF43kL0FyouWM3a5hrIySPb/ephAHO/wR0x6qYZ+k/uH
	r2bLL2dbqAs2LAQorqS3U33xAhS+bGYYqkOqwT+UgG4UkAUAVhD/y4sMBYk5pW27eCB2yhQLkM+
	gya2OwzrLmycQhKslT0nHPO/Tu8MA5u94/M=
X-Received: by 2002:a05:600c:3b90:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bbeb8ef5d4mr274495035e9.24.1796734646059;
        Tue, 08 Dec 2026 04:57:26 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0900e903sm73986545e9.1.2026.12.08.04.57.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:57:25 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Kalle Valo <kvalo@kernel.org>,
	Taehee Yoo <ap420073@gmail.com>,
	Andrea Merello <andrea.merello@gmail.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	=?UTF-8?q?Georg=20M=C3=BCller?= <georgmueller@gmx.net>,
	Shreyansh Khajanchi <hi@shreyan.sh>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH rtw-next v2 2/2] wifi: rtl8xxxu: append the FCS to received frames
Date: Tue,  8 Dec 2026 13:57:24 +0100
Message-ID: <20261208125724.1559200-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261204062750.3882079-1-mehmet.fide@gmail.com>
References: <20261202105800.2584278-1-mehmet.fide@gmail.com> <20261202105800.2584278-3-mehmet.fide@gmail.com> <4788c46f2ab44f57b52275ddd06c4d83@realtek.com> <20261204062750.3882079-1-mehmet.fide@gmail.com>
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

Tested on an RTL8192EU (TL-WN823N, 2357:0109) and an RTL8723BU
(EW-7611ULB, 7392:a611), rtw-next with 1/2, with and without this patch:

- monitor: with the patch all 600 frames per chip carry a correct FCS,
  without it none carries one
- station, WPA2, 190 connects (8723BU), 30 (8192EU): no ARP frame
  shorter than 42 bytes either way. The 8723BU loses one ping in 5
  connects with the patch and 1 without; in each the AP's retries of
  that frame were never acknowledged on the air
- AP, WPA2, one client: ping 200/200 and TCP throughput the same with
  and without the patch
- no warnings with lockdep and kmemleak on

Best regards,
Mehmet
