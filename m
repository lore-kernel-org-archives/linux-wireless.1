Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798745889;
	b=a7U7/IwEsDT21vqRWD8Sn+s0vtVzuZGDsY2YXqqMEDuSwJllT4ZIXY0KYndutj7oAHlC
	 LksvbdSifUbVJNbYOKLEQdoGMytfVpZDgaT1BEn46BCSIS5nqVd82BmzS5Y6UuBxb0/Jn
	 s211qY8P3SI+w7GpWzFSZyALr9v18dAfCfyK4H5OtlG7K8MSoKq1ykAy8kzU1q8al9bt0
	 iakvtIZ93mjuDmmjCUIX0cDqkKA3nkC5EhRuKktWHGhDleuwocdDwaJ4KYBaAmT/qH8dR
	 PJzVEwxp84m6VpeYl+Fr0fbwIvSkjV2z33DRSy0LyAQEKY1bZKZXw+wp+TQSNVW3ECg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=AhWacjY/dLrN9hQF8Btv79MhsC2dvb3TY8FbXsWaA6E=;
	b=KXItYonQJS9eaov2DY0ispvdAbztVxvykpxrtjXsbBrQVDGdCEalVI9Metibn1+gJCfU
	 YMwnEuUMqOAcndDeUOcjMpTG3S8cqAOxY4ZcpUGHVXhZFf4+RiuQGx23TGwYobEjb6DNc
	 onfDqDtGcc2IsJPZSsLPM42BhIozruhrW1NvQyGOrtiW9/0ssOBIMZWn3FHMMtELnW+mO
	 6mgkUThDtltz4djCE7kKivhKzdE+LXNcp+BiE1YXwrxFSCA2LnZ+yQZQXwPvLqzVTjigU
	 YjYccS9mhKQW9PZhvQYDFIEwu9sIcXR+tcXT0ReEbYK1xw/jWIwTZvgwWw9ROSJe4NQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGM3qmWB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C80606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 19:38:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66C80606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGM3qmWB
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38af265f23cso18361313eec.1
        for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 11:38:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798745889; cv=none;
        d=google.com; s=arc-20260327;
        b=mi1WeZAO1/B+4YdKZNPsqhRBiJf8j2dlbAwKeyNEiS+2PIsl48RLsrX3lhDmCcKOIN
         JZj4HwcWiGllFe6+DJX98nicr6e/esXwFdSq1J7mPRy0DyXWA3UO4mY3C3BDVeRhiAM4
         rK506GfhZUuEIQKay27sPBdRdsRlZI0JRdF2JGMk+8Rnyp53nQ4a85d0E0S95KKkDtWB
         OVQezEQ7EDy9yOzU4gYdKq3SrO4Icr2w4ZIV5dwrUzpDmdDwpZeFIoPgYersEkmg7rlN
         tCYe17KO7t6FJOEa7Fqx13UeMg/Ha0fkcxj8B3O0HQC/0J7kZ2MgQ5o6a8MNdX1FkVyl
         xZmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=AhWacjY/dLrN9hQF8Btv79MhsC2dvb3TY8FbXsWaA6E=;
        fh=tTLLH7Le/Y/cSE7Z25q9YS5bCAMmMytRNRbMapq64/Q=;
        b=sizV4cVH2RZw0GPFsgsT+TLkog/lPoywGujjcXa1ATCzIEC8SE2n1bZExcvc40gOSH
         kUmSxH7WDuvW5pRMkwA5am0vvGDQux+CWMiYq/rML8g1luxbM0uKBdxyNgwxTYuQlOMc
         rB2732Kwl1xwacEEh80207q2gFHSqDLodOHzj5Y36ytwFulblyfsLjVs2QyFer3OZUr3
         4FTpWStKPriEk1cecuJqKALwUHfHuvIFCEkpuXGINtzxYeaeAM6tLHPkoCbw+0gkzqxf
         lcjjhFyUUj1yAn9ktyPAwcz63iOWfUC1yDsOrKiYwmNlpJO5L2BgQ58PyCZYhHjGEDXX
         knxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798745889; x=1799350689; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AhWacjY/dLrN9hQF8Btv79MhsC2dvb3TY8FbXsWaA6E=;
        b=aGM3qmWB4mFid4FkrhoikmDKo2xl7Dkxp+AxRbH4MWgHeRVXIDlnWsBbgo4T1EAxu0
         2Sar8+PHSBwvy7qZiZqXeKT4XqABPkVm3blmadFGLEUKQEDnVC1wfFVwLR+b1GvA2y/w
         AvPMKvmB2goMDSey+UkjGo20XUzPauKWPz3Gt55FgjyRdkyJ+DiljpY2pizdVJOZMlxQ
         VC4x2fFSH0uAVoY5zdzFzFvyOsc2bfz5J2W5hM8kn98ufEPwCE76zHecjPPLo4gTb/oi
         BIvL1pucMXmkxexJR0Lqg732WEHdUm6MlLBijmuEnkKXEwpXVlcFsi990YD9hzzajFW7
         y67w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798745889; x=1799350689;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AhWacjY/dLrN9hQF8Btv79MhsC2dvb3TY8FbXsWaA6E=;
        b=lboq89UrUNtu3PPeOqfTPd6yuHhqHObnv6kXoUm0mKjO2oCu7DB4kTxr1FbvmQVG7s
         Ih+0DLTsxGI8+khyVAsd/mPZqiXCqnECx0e+Ukyk5BemkJcpt72OpDNQW0S60xS0gbRR
         Q2qX/TC1TrW2TZp/iyYZENipj396LBnHmjw6AGu8UDkp8I5ULLQBI8IHcKacfVCDsGsc
         OmLFVuWd/ZP5LLIXYlzVhRbsYwwI0GC53LQJfRU7zCOle+O5I/eW7rAI7yZKn7S/lUsh
         Iqcka/VVdp34Tu7Dtbsqgz5sRc533qd1p56wg760NTvW2zIniwL3o2lriWOKki5UOIS7
         NXWw==
X-Forwarded-Encrypted: i=1; AL+hErHS579m4ypQBZJyTZU9YhNFhWQtllw37QOYXiOhlazSb0Z0KYF3QtRZWcnMZr7XzBhQdwQWG4/lolvDURlJCA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEkV2CK23IPtpG4Y5uaAqmOGIX5XS+tAN5zZdwbabsrhAzKvRFi
	qpCzuCQm9R96gBIAUaMao8bndbKszbKV0NKIph7Wa8TZxUo3orcNxc0BZOtJ1RenEBpOymtGvR5
	+pthgAhg8N0eAoKEExMKWPbEs0jcnH5A=
X-Gm-Gg: AZFdTZe/XMIJBWkNpEbrz3ik1ub6076SlxCLfYcrNyZIfIOKOXo3iOZZ8eQyiD4iohx
	r1OaRuxXZJ44mEPk4LrBk7L4ApXCz4z7waxqYF42vC+4CdCBIad+Qq1YiZ7j6Q1XGexuN7F5xuZ
	MJXSKAV8jWfN/BpbjE9/hPTLP+C5InNaIj/TTBpijlK2U6mYlwzKiQa/IaIIFs6BiH4Kq2SjNKo
	h5OCXYkRRqaRRx8HmxB9dgx4G9MPwi+Ouuv3wyXBXRdWBo0GwDPRe89WCWe/8VkngtyQQKhJ8J/
	mBxlAlPUiTUrWEl+WMKxzQueZQkuZDAkb0mzRIBqgoh5T39++1x+Clcj7km5caxTH5AwY5rDmn8
	A1MgKnlpmWtL8D+2opauZO7RK1ApJeloQrOvs3TsNRhlSwNbDNvFPp78EA3CB6+PVcDRo3QhpCy
	aEM4i5XdGcpqrFQiXa6UnFlTpVH43LgVcprleT+3wc
X-Received: by 2002:a05:7300:2d06:b0:375:ed63:5f12 with SMTP id
 5a478bee46e88-38b277ec329mr45168612eec.22.1798745888580; Thu, 31 Dec 2026
 11:38:08 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261231080504.1061191-1-MeiChia.Chiu@mediatek.com>
 <CALSZ6VZEdF5yu6swRwCihDUeTWnVPbo-eiFkGDZtPJvfxEK9oA@mail.gmail.com> <CAEQ_PoyvkT7qxAFHje2sq7iwe0b3o5+q2Qyn=NGvZ5jroKkJvQ@mail.gmail.com>
In-Reply-To: <CAEQ_PoyvkT7qxAFHje2sq7iwe0b3o5+q2Qyn=NGvZ5jroKkJvQ@mail.gmail.com>
From: Petr Wozniak <petr.wozniak@gmail.com>
Date: Thu, 31 Dec 2026 20:37:57 +0100
X-Gm-Features: Aa3M54rAUHUeC-gf6RxeCS6duZVVDaGb0_UMJvoiwhePWac7pVbRbjoUKl_8HLw
Message-ID: <CALSZ6VY4nhMT1tkOxsX5xF+XqshcA1hDyPVRfMf_S2oPgKMsNQ@mail.gmail.com>
Subject: Re: [PATCH mt76 0/3] wifi: mt76: fix the per-band LEDs of mt7996
To: Christoph Krapp <achterin@gmail.com>
Cc: MeiChia.Chiu@mediatek.com, nbd@nbd.name, lorenzo@kernel.org, 
	ryder.lee@mediatek.com, shayne.chen@mediatek.com, sean.wang@mediatek.com, 
	evelyn.tsai@mediatek.com, money.wang@mediatek.com, 
	linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi Christoph, hi MeiChia,

Christoph, thank you for picking this up and for keeping my patch in the
series.

My reply from this morning was rejected by the lists because it was HTML,
so here it is again in short, now with the test results.

Christoph is right about the mistakes in my original patches: the wrong
trigger for the second band of DBDC devices, the LEDs of the additional
bands that were never unregistered, and the LED of a stopped band that
stays lit. I have read all three patches of this series and have no
objections.

I tested the series on a BPI-R4 with a BE14 card (MT7996, 2.4, 5 and
6 GHz on one wiphy), backported to the mt76 version we use:

- All three LEDs are registered.
- With a separate AP on each band, stopping 2.4, 5 or 6 GHz turns off only
  the LED of that band, and starting it again turns the LED back on. I
  read this from the LED registers. For 6 GHz I also checked the LEDs on
  the card.
- With the old patches, the LED of the stopped band stayed on.

One case is not covered: with an AP MLD configured on all three bands,
the 6 GHz LED stays on when 6 GHz is disabled. From reading the code,
mt7996_add_interface() starts every band in the radio_mask of the
interface, so MT76_STATE_RUNNING stays set for that band.

I did not test unloading the driver or the blinking under traffic.

Best regards,
Petr
