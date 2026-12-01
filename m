Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129524;
	b=MM5iUSwR/OXJEobqAwthbyGgPadWYcdI5QVARYTfQ+bG7/hufMY2xA3JOOlYYUtjlIS3
	 ey+UOX+iciqAtxdBZf8JPZ5wFA74QNychc/d18dA8m+Kl0h8YH/LxvFaxG9c+ZRY7X4rq
	 DlLcAkIwCVvg6wBwMB718MRp2gmzkVSg72PffxB7n1fF1pwEgb9GnwHInKkwu9JZCgdmO
	 asTrXQxaT+hfFJb6ofdPwHOpxOYbwVzea3vEd2lMOFzOd3K+njiidHqNNHPXRGgjCxWs/
	 4IROqRAfisYhPbsSgaPtk7ylN5T2BUYcfjX5C7zdNiHGmBSMWjWel1A43YUHwZWOziw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ULnQmgYnA3R+yRTo92uzM6NffXyJCUQOzKDckSEqS1k=;
	b=fOMri2ATM01tWZ7wcKcG7yn/Sjo2gmdaXM9f6Ve0wfAKhSdAz+2p4iYvfzqpRziuA0qa
	 UEkqsUHrVdSAQj26MW8Bmb2Lg4lQjEmOEbL5ukdZA2h4V7lpaoFiruYjhR4H6s61pQ8cZ
	 X/H8wFYZU3mK0OPpFF15HV1GjLzvgoHzq3UVr/hzh5/mX9T7dbgSXcoHPtC+Leh9nfeRh
	 9d6DgysamnrIzkpjrzuj4eU2bHRxqWAxlFJxG23kva0FH9N2IG+2D2WGdX+Ao1gLpPG4d
	 EbOijYuEQgcqtIFzuDIHVYrHD0AergEBHn+WwM49bzw5PGVnbNqwNrBB7Eh6JQyppDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJ0uF30n;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B42A606A69A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 12:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B42A606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJ0uF30n
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso108006455e9.0
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 04:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796129523; x=1796734323; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ULnQmgYnA3R+yRTo92uzM6NffXyJCUQOzKDckSEqS1k=;
        b=CJ0uF30nay/LJ2dCnC4HtKvpWcJJj2ULDj4GcSYrzkVmel5wwfPrFmEaf7wDiw7uxG
         4S07qdFLv7Qo3/G7ScvQxui4sm5GgfEcKthxTwEIRa8qDtn+P1RZ0CpmeQGCmWtQ/AG/
         aT+wgbcePRmoid08IW9T2JJ9TAhbjaXUXK0/zLB2vEyDKwUTrt3eLnPsZwOOJ2A+ICAH
         BHyphg6Q9PXmBy4/fQT9nvTEhS75yxoskT+sHKtgzqFII51xHaqtFzcjLQ1nh8BbfJ2N
         x43xDChbZppWmoDIeMVb9NvznYkNxnZuPkK+2++THaoer1i50m6qo/rdiDY0T6VL1tsz
         NKmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129523; x=1796734323;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ULnQmgYnA3R+yRTo92uzM6NffXyJCUQOzKDckSEqS1k=;
        b=W/55/tDJRPlRD3NPAaVnwX5NlktLHYcWbfuwqyMSFJUxKPObeUlkgwuTCSuXHkasb9
         jL7w76Oaumk/xj/4iaVGSf+oCuwdZLVvtNCdnvaQbkhJoLidCmFw575Ptv0a/KManEIM
         od6v6pcBa3mfsF9NSnT0HFXw0fJcioomOJBlXNdQoM5nPFD5nIcGOlCxm7ox4cHq8OiG
         8vi+HKWuMOkOOOgHay1qG/cm0jUg0Cwo02jRRuuMydXgM3UKuFEtU4DwI4fdNXOOihAz
         IoYJixtdWzPAhYMmJKpzzEvIgLRs07H722il/jkbE+DEHgJuObuSGluLI6gjlp38B3lI
         1K8A==
X-Forwarded-Encrypted: i=1; AL+hErGN8fv9dQijmVjOKoBal3Syg7yhSxTeFS1/2BDTdGPJ5MWH67wdMu5vmNJZj9lT/MU0D2SO+6QtdKu5YkqyrA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+EnLLrBqeY4UGNAY3oAe5xcS2TowyudwRsrAuRY0bMgQ/vK3oQ
	3B2cmkZUWaS12Gy1ZaHUTFBrKnNKpI76pxEB1p/2RVGtAfzkDuNWXRN6T1HC2A+B
X-Gm-Gg: AZFdTZchoa+6XVf29nrh0nVUKmtfVFaF60em5wHciXfOBVg1mXcKb6EjPXr/gZ+k2Eq
	zXixEOlzkkbDXZ/WdzrZvKm3jP7c+kJdEK+wRVXgx+wVn5SeifkWkgiqnpsm6seRjBoP+KrWImF
	ejg8iEPNUS3oF+1+EFNiwnFJciHDMXfht7xuJ/ibk181+0EQvV9w56PHp9GLkscr6Fq4Krn++9S
	mEXUFbaN3q0L321QLm5aMpIszMNX1yeygkpgx4HhK7ZLSXY0reIODXIhsL4rcOM2/f0gH3TuYY4
	yQsLjI/nQSqK4GWjbkAELknRUzFndWHz9QHXc6i9VcEGU8Yt00b2ugeGnn06WzAEMXPZIZxrWnN
	jRzDOeoTZ8WmYKiAwcYveOVvuzJ1i9tWAJiZA1f43/5QV8OSCdeyPXAhWQn8C4djfYDuO9MI8zg
	/Y4XaigbX6NrCu4CVLJaY5GYHK8mRBMUH/IckD/3rC7zleUkSUxHXg7Q/DuydhuL71yKBnl+Xb+
	HqM++4mXSfy7gWP2YEjbXAb/z3dRpce5IXQWFw+V3fjBGkA7qczSV5xkdspzVTf1f3t57sm9GoC
	rqiX9nPNKKAxdtsnn30ShEx9t2mFjvz7TVmoy2ZtTOVReqF4IGQ8BOaW
X-Received: by 2002:a05:600c:3511:b0:4ba:73f:ef5 with SMTP id 5b1f17b1804b1-4bb88828304mr783324185e9.34.1796129522564;
        Tue, 01 Dec 2026 04:52:02 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbbaeb1e4csm294755755e9.13.2026.12.01.04.52.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:52:01 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Bitterblue Smith <rtl8821cerfe2@gmail.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	Jes Sorensen <Jes.Sorensen@gmail.com>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	=?UTF-8?q?Georg=20M=C3=BCller?= <georgmueller@gmx.net>,
	Shreyansh Khajanchi <hi@shreyan.sh>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH rtw-next 2/2] wifi: rtl8xxxu: let the 8188e append the FCS to received frames
Date: Tue,  1 Dec 2026 13:52:00 +0100
Message-ID: <20261201125200.2279815-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <16b1d1b0-4e83-49c2-ac6a-9d52c07c81e0@gmail.com>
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

Hi Bitterblue,

> There is an old bug report about this:
>
> https://lore.kernel.org/linux-wireless/bfe732f4-60dd-4d78-1259-5f9f6c11adbc@gmail.com/T/#u

Thanks, that is the same bug: frames 4 bytes short inside an A-MPDU
at HT rates, and only with some APs. Here it shows with an MT7921AU AP
but not with an RTL8822BU AP. v2 will have a Closes: tag for it.

> I think you can add it for all the chips...

> ... and set RX_INCLUDES_FCS instead of removing the FCS.

Agreed, that is cleaner, and monitor mode then gets the FCS too. But I
can only test it on an RTL8188EU, as a station and as an AP.

Thanks,
Mehmet
