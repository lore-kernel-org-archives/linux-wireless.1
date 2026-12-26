Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798316968;
	b=kg216GiLCMP6I0pxJHv6U7SKjQzeg28oGqCtN9GiLvnb6gzXmsgAaEzGcB1l7leophEh
	 bZ4osFiROAvxyMOl6LYPzAcCyhf/YZbl9mRSUrNklSrOVnh694vMPBSv3qoIzkDvj5z21
	 Wz4M2p4acJ3lGTKX4mh05KDt8qEC0nn3sd2nDnBGMylU+efkOVtnC0umX+5ZXv4ypUoIc
	 AafQ9cNlS/eKZmLH5w5Xug+c5bhk77M+QbuBKHsJHJ/LRU7PtWtVq94i82kZQ/vRosY/i
	 sm1/ZbNs4KSmfGmTUpYODBXJ2pWG5G/pPf2l4IOq9BkrHkIOSUp5O3cTSc2n04iMmqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798316968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Content-Type:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2HNJk6SLFhfoLvAKAag991cJ47p0kU6ftjZrQPfuHpw=;
	b=GfAmSF5i562cM67YMYhuCltYhae3A9ov0szrwNMhav6U/GdUrG7HXcr2UbZpP3htZYnP
	 aMTJmwClz7Y6KlVkXncFd4StWKbbZDiT/D8q2dgdUKL4m141EXgVBHsn3umnod/nJCuJK
	 s8Ol9rorR9xwrAqwyKqIBX6nQZfyft0rk1XJCirMGq1OcIi/7I5sUs/KfvtPyQfH1C4gB
	 X5MORhkOiRizt7RTCmGwEydULazmydTHD4g/7YVodoTYJlYzSc9fLJABWZBeLqd/8/iOJ
	 oBNdsNRH0QErw/ys4ZagvSQEosK1QlS1KkIEtTBwVaxVunFQwCEl53MDPd0ciKUyY+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rRsUrULE;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15EE606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 20:29:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E15EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rRsUrULE
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5588e01920so674615466b.0
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 12:29:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798316966; x=1798921766; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2HNJk6SLFhfoLvAKAag991cJ47p0kU6ftjZrQPfuHpw=;
        b=rRsUrULEmKOFFEUErG81ThP4I2/T9OwU46aKui1BsBxFs6kcdOUyR8zhdDggR8Fega
         2BA8+yof0nlIh5SAKEPlYkGXioftLaLC5GiEyEV/GzW9Q0uV2So8uZLLtL0baYbp6DBq
         8Hf9PvEXm14pjMwfCBmHWE8YfNV3nO/TWXksh2uOANrBuzJjX6CKLY8xRqno84tTGxkq
         tl+gE46s31j0nOoySXePdMCB7xwL2N+3e2cho1FzI4QDaX/WmLbhao/HdAT6j1N/0Fh+
         3i483cjhaXamI+7fOAoRTZOcyIlLImOwY5SBeNNFH5aZaagrvpX3u9MoDy5xpp4Vz4qz
         80pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798316966; x=1798921766;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2HNJk6SLFhfoLvAKAag991cJ47p0kU6ftjZrQPfuHpw=;
        b=sO6yTnvUpLUj0keGSawhXYzvY1k0naRupkUH9GmyIbrOMRjA6uJYRM0IUOJkOAca8D
         4128CvzbWPmygl4jmuF7rbsmdyGy8IQ9ixHifShBpm/3SwyfKUgMpx4CNTUyov9xCSVK
         XdATnOYZNgWMqXjGEfUeBIFGPuS+0xEYxd+SFm9yi8Z96hg5Eid0Y9WxkaSQbO4buYWg
         mfT076qmuYllptB1gAnvstCrFqgJyj6D5VLpLIT1n8hPIAnCUO1PtYyRofuN4+6Ug2WR
         FGjELW6pK/gXUmkFGi9GBCQiY7r/X8f3YzXXa7OMS/hVhHq5/53LvezbFOWSiFquPlI9
         7EKw==
X-Gm-Message-State: AB4q+uHwKLoeX/3ojtR4P33TV8IHqfx4fTncGcD8RiLy5AMztEmoSapz
	9ow6xgm7JN/9e02AEvW0iynB1KuMUFFgudSABS2zF4hYcHZH569xzGGRcAh0VF8XbiP7AGGZIhI
	/9OI=
X-Gm-Gg: AZFdTZe80aAsYO0Y/t8zlFme+5lnXby/ILXRLKFsGJGXookH3X4V1BNdL0sDBw//5v5
	6ab1BDLXEGXLOqTlMDew7h+bM5bxaNWbJ3Qs03G1ihE+7zcz9svhugU9FPlh2knof8mV+QZIAa3
	KgEG/xP8x21piaCsJgcqwvbRm0Kwf9GyP1VxN5VkLX2i8mRpKHZu+7GX7yPlfKdojLCPHZQ0jgp
	5PsTzv2fA8pVpiFXdM3mnkFZ9KoANkRAVHhabc2PY+TsmNaJmpYK/BNH1Gy3Ft6iVV7zmQH8WzE
	ikIplCE16OFHBheryOZD6XYWdmqOVjnRg07pMvJln1290BjLnNgFgEo4vF5QF5jBtl3BHmsOUB6
	Cc/4SldtAaVH2ijkYEFPHRehF4HhEeJjVTB5lTaEFEvHNdAd2jnY7ZGG9mMjUcE024p0NGVInh2
	zsI7kyFpISqEdITBl+wT34t0aP5xWMVIekw5VBqrn7R+cfqnbT0N72/zHarRXw6IYimI9V7SD7B
	JR/pjkMeWbmyhxKl90w1r5QqE2EwE9hdjeqsHUifwZMX0080tiLe573MskjcZrRSUESC1c6NElA
	xshBpqWbhiSVCBrNbdmPaH4i81E08zC7thse0ViaS+OiW3tIe2CGuSG7C4jwD+KujbZ/SqJDrPY
	jJm0arbCoP+P6eQn4Ny1Mvkf0iYcHFs7/hhb51cp9htvPhYb9Vqe8315PsFaV8bnBDF4RxIyQju
	xNFg92LHTEaYnoSLj3yZvOAFuzYKhdxuTSGyjEJZG3ld+mF7duvKfzygwCRxepkQoCPNbumpygZ
	ef4LLqQfXObUFNOK9+uX60gJI8dDSXdBvSBguBr/1hLSUV/dZArBseeePIfKYvjycpC5AtyWM0Q
	YTJ8RSty5v8zGhk4JvWuJiF5BlTF6kZbzITFhTsx4YrOxQxL46+M7PmlX37zmhWhgXx6j9el+gc
	=
X-Received: by 2002:a17:907:5189:b0:c55:88ad:b4 with SMTP id a640c23a62f3a-c59ea5d5942mr960291866b.1.1798316966318;
        Sat, 26 Dec 2026 12:29:26 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c59db6310e9sm460828266b.70.2026.12.26.12.29.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:29:25 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next 0/2] wifi: cfg80211: fix the per-TID rate and a background CAC race
In-Reply-To: <cover.1798014513.git.julius@bairaktaris.de>
References: <cover.1798014513.git.julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:29:25 +0100
Message-ID: <20261224-05-1252095-julius@bairaktaris.de>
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

On Wed, 23 Dec 2026 09:30:31 +0100, Julius Bairaktaris wrote:
> A fixed rate for one TID never reached a driver, because nl80211 refuses [...]

I withdraw this series. Too many of my patches are pending. The fixes
will come back as part of one bundle.

Julius
