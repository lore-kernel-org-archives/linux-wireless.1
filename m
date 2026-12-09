Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796815705;
	b=fv4IE/AkZzBop0GQu1yxi0iTK5CdESHrx8JVNuJoolOoQ+BAlnWahDMYOrUdhp4MeEPq
	 jbKPTJR7NQixEcEMMA44I9KgMSo4MWVhWCd/rksPWslFlawiw5B4TzCvrXmKIWBZ5Q3mK
	 WtoqXP9mV3xGtOcBdb3gfiwDbqcYwC/ZHogQ7Z4fqNuFOPQlLN6xr9YFu2zRQ+dn96lvF
	 gp+EpaxaHS8l2r3a7jufJ1gMih8i4bVLvL7xePvUA8JHVEgqCD2xfjHk1K2LlMAtzerkG
	 BLfqUqpJwixgNTPTepyI85dDV/6RtsnhQhHcftbg5n66kHnTd1joY7hukTqFL8u/lNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+UnWJsWsqiW/yaBGsYNpA/rlJacWIMGrM9tvG4RnBow=;
	b=U8599Zu/6r01BKJSRrUEcy8wC+UGX6ZW/Gp01BMM7myAceWMAYVvN3GXNtL6XmEbm70h
	 +doxOUUTz2T3h7c1LQJ86YBZEN+3hP5syEsHAXxmLqkw1jDH9xHtLuUqFAekKAF400ys9
	 EWtR8ng3knl2TQf+sE3OM1rUUou/1pkmHDcxT4cnX779JeQYLb5zdjFo34iG+uOqdAccE
	 esqlnHQuQGKsoZzIrAwtq2BduEn3ba+TTRkQ7fI9CTx/0kKswJQEBuYOedVR4yg1PJlHo
	 ULwJU11ClmhHNBuJV93y/L7Hx6I0ZFVRADgl3Wr0Bf3ZTrB2Ji07NwvJf/XomsxK0hA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nagashi.ma;
	spf=pass smtp.mailfrom=nagashi.ma;
	dkim=pass header.d=nagashi.ma header.i=@nagashi.ma header.a=rsa-sha256 header.s=ggle-ngsma header.b=TkfTaKpg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E9A8606A335
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 11:28:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E9A8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nagashi.ma
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nagashi.ma
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nagashi.ma header.i=@nagashi.ma header.a=rsa-sha256 header.s=ggle-ngsma header.b=TkfTaKpg
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5552e47aaaso98241166b.0
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 03:28:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796815704; cv=none;
        d=google.com; s=arc-20260327;
        b=pfQEzKAZBMWMdookThs/0b89ikIoX9LIt+j+F+g7ImMFRmhdutVEcMuZYT+oJdqX3c
         flXBg0VPTQAeefovOIk8nfZNDDkU9CsT7h3/3ALfSayWogvGUYpMznhi/utYSwKTgwvt
         +7f3b+V5UpKl7lHG2DOdZIhyiizCsAZFVvg6r1j0P3Ig5lGFReHYLIEXDIa2IusW9uGh
         2I2L2ZwGVRBZPjm+DA8Bg3XQ1V3n4LBr+vYAFagjyDcvkw9pCQF+tomYme+kM6wjhyKe
         PenwG3A1iQkm046U1lCQcgyyXJ/7yKkmtbb5HibofN/kRTU/z5pN0ZJQbJ8AR7u9+tsK
         nvYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+UnWJsWsqiW/yaBGsYNpA/rlJacWIMGrM9tvG4RnBow=;
        fh=EMcqdLIiFYB3T9X1FxMNZlKYb2skMC2Vt3kPkR+Ekhc=;
        b=qtf7oRFd6bD5V2ihfXJoR95zFj31Z7acddtcmNq7rxwZ9GeaZ29yPczJWUy/0ZkOFK
         hycH8IlaNAsm4YS1tUg9XbVN/40btCK7u9ItRXWsCdDSICDSfbagD/Tk4NaVcfcXGWTQ
         vDQLTrnRNmQFkQdTedKfUQ02mQAttOWKiofH3NueNbfP+Y3obsQBTUuFmTfAjEeaxkWo
         QbC7IIOmhKaRTF+N8dPjGRSN4Go+KHGV5eETvNHPdc+2N0OmgpzLQdqx3Mh4r/kQbIfH
         0qy0EtBZzMh2995YJwspiD0aQgnAlOnhnwkUoe2yhNiwU2AyRq7J6GgbEuD0kaqv9DeJ
         u3Iw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nagashi.ma; s=ggle-ngsma; t=1796815704; x=1797420504; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+UnWJsWsqiW/yaBGsYNpA/rlJacWIMGrM9tvG4RnBow=;
        b=TkfTaKpgC6Bym8R/oNL04TtGb5KMjoh5QfL1Ql7l16orivd7A2R/CLoShTIlEyZoud
         vgx7PwFQTpkMUolLkDUghPNiplNUemflq0BMZshxcW2cWEdjSXR0mZmXr9nSeIiQ2Qmb
         hBaLrvgL48Pyu5vUZhkl2/7PeC/7HSvW7nGbZ3EK7UPjhO23/3bTDidixzO7aV+5AX3y
         A6CENQ59lEVRisKABNZ3c2fzjUmUl8riLbZo/YHI4crxIGFDxqLzN/Gan8oknEWMx6Dr
         u3hvdLk1kDKFCeMdgf8TUPIuT6A8JCQNz+X1Tq1CImrQGokkRKWvulaQmJu4+5wIA7hm
         NPfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815704; x=1797420504;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+UnWJsWsqiW/yaBGsYNpA/rlJacWIMGrM9tvG4RnBow=;
        b=mAGQKWAXDWkE6QEi75tpBk7HAX5By/rMOtMWuPBPEt6NpupxVzX2DqRamWtwvRmY4i
         KaVdruWQ1tBds71y0TLJG4an2tGZ1cNE1B1k8bjer44z37L7owRHfisQLTvfKDo2RTJc
         LoBguaeEyUokgk7gqvtpoxweJXtZ8gTx5XuhvZ24WXNgI1VQjEY9luv0nEP+npO17TLN
         NeR6y9nGdp465TkM59ym51iAVd1TPM00Yk11Xm/pLLzvlS1BIg61+xFxNLZ+1ORktNNX
         gA7agCCCpL4KXMqQMtDwN8cec7UVOaWxm+SNr1DQYv317waPwnJWtuIBaUybgFF78rMI
         8caw==
X-Forwarded-Encrypted: i=1; AL+hErFzsMXTdl94TxOs2p2fpd22p1ueD1y6XHiCVguFnQ2ex2HJ5SyMHQChbf7DhHdKiVjg6PmhIY2kwXt0lY0VbA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+tnTHW0UiDv7btSjW02ZWI9IY4gwOJdQkh/ARWJzn2lcvjGzos
	RKslkglD8h5xh51hW0UQ5AwuuJRduW4nwpfhiCtVa9X2Gj7K0CUYU/GXu+QRCBiLo+IOouSLIEh
	231OQyRiKqZg7WUCUjTQhQvWjXO0o2RPOQJ/Ww8zX
X-Gm-Gg: AZFdTZcHE37BAcMZQ5HsZYZpzICkurgprMOkQOA+ETCxdt1b1GVJL2H2HZOekDLvLtM
	9n8dVMzC/n/gt3eikAZWRuscRe1ddLjh91Iw6o97moQLf2FVHQ9Ss8bmUlOBl8AjQsU3MB6rYdX
	oe2o4HKPwNUtGqXCKeM/LQ27B91gkqr0ozuoYVWZdApbVoBzJ0+wncfKi2rddCzVuHLV0oZnQ1t
	xH9GM+vuhMwsZ7dp6ZgOA5RfwNWDIZF52k5wheXUWYEJ20SL82/KyP0T7bV0su+js/PXGijdFxI
	parYOblf1p4zJX32v2XmcNgQzZ4ndL7KZ+t0TAZOD3h2/oMsRN1+AvSdQDmKZkfX8Mi9QG0qH2d
	CzWDwFgW4hD9i2plaEVeMABo2KgTnvKEkReCpcTziOWahqQazH40xnCyqDThZJDcJk/xFQIuSYl
	aTT7gOwy8hBt6DXEdUmsrkxyhG10JedzBXmeOECw7JnN7XpICQmm2gOw==
X-Received: by 2002:a17:907:9582:b0:c41:e0c0:e6b7 with SMTP id
 a640c23a62f3a-c55960995famr176851466b.12.1796815703935; Wed, 09 Dec 2026
 03:28:23 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261016-ath10k-series-v1-send-v1-0-c847697b3558@nagashi.ma>
 <20261016-ath10k-series-v1-send-v1-3-c847697b3558@nagashi.ma> <20261121202416.841461-1-mick@yoxcu.de>
In-Reply-To: <20261121202416.841461-1-mick@yoxcu.de>
From: "Nagashima, Shunsuke" <shunsuke@nagashi.ma>
Date: Wed, 9 Dec 2026 20:27:56 +0900
X-Gm-Features: Aa3M54pSchE9knQ9DTR6ARHPvbEY9k_5hT-vFxUpLl79YPctWHGMPBFn5ild1YQ
Message-ID: <CACB3TCK9uCuJ4vJgu19-c6fnH77EU4mq7OD8saqQ5MmHv8e4FA@mail.gmail.com>
Subject: Re: [PATCH ath-next 3/3] wifi: ath10k: bring down a station vdev that
 never came up
To: Michael Auer <mick@yoxcu.de>
Cc: Jeff Johnson <jjohnson@kernel.org>, Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	linux-wireless@vger.kernel.org, ath10k@lists.infradead.org, 
	linux-kernel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
	Fabricio Akio <fabricioakio@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Michael,

On Sat, Nov 21, 2026 at 9:24 PM Michael Auer wrote:
> Aborting a connect before association (Station.Disconnect right after
> Network.Connect in iwd) now logs "down (never up)" after the vdev
> stop. In the 20 minutes of suspend after it, the modem was in sleep
> 77 % of the time. Without a fix it never slept after such an abort
> (0 %, the phone drew 103 to 205 mA in suspend instead of about
> 20 mA).
>
> Tested-by: Michael Auer <mick@yoxcu.de> # OnePlus 6 (WCN3990)

Thank you for testing, and sorry for the late reply. I had only looked
at reconnect times, so the suspend numbers are new to me.

I will send v2 soon. It drops 1/3 (the PMF fix moves into
firmware-5.bin, as Loic suggested) and is rebased on current ath-next,
where ath10k_bss_disassoc() now resets TXBF before the down
(0517d60096ee, Orel Fichman). v2 keeps your Tested-by on both patches
(2/3 and 3/3, which become 1/2 and 2/2). Their code did not change;
the rebase only moved the context of 2/3 after the new TXBF reset.

> Normal disconnects still keep the modem awake on this phone until the
> next connect (0 % modem sleep in the same test). As your cover letter
> says, the series does not change them. I have a separate fix for that
> and can send it on top of your series.

Yes, please send it. v2 1/2 also changes ath10k_bss_disassoc() (no
down for a vdev that is not up), so please base your fix on v2.

I worked this out with Claude (AI), and AI helped me write the English.

Thanks,
Shunsuke Nagashima
