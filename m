Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796213140;
	b=2mYb0k5CO7CC6ZMC3JzTyMtnM+Q2663xMX+R8GVCkR7yOODqrZCK+CSMe9EkceKIWX1J
	 s6kwE3+217YgcLvwSjDjTGb6CSB6DImxCyROQDH1+ITY9Taeo+LAQdHJJpWsOXMnRHQA8
	 j9UpwNFqaI0btAHL6HjbGfbOmwLEFaVeC0ZHu45UWFeNLWnu8OdriLd0cX6Ixs5fzgIX5
	 OW+YaEIvM7R8IEVJ0FNwvJVs9iJYhDGhM+wtq4YvpFoOgesj8oa45EQM+OWg0LEPcwR7r
	 CoHyFF2ZE5V8XisjRcmzGrN7B6yt9ro6fbbnxdp2DuYIrCqCATlUpG6YwKw9OCEyhBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=0nHVdI67i/R2NgbtCGFQMO3oRvlQhZDodKYN1ABqUDw=;
	b=XYyFVC/fURMVylBroEBGb1UOad6cx7aZ9no1SiYAFHPXOwKQjkQP9XQcH3JVmfvY/AUw
	 6VIYAUWA2giKFs1Fl56KXnHHrvj4kgL+lMvYcmUqBVweipZEql3sEeFp8pnEPVKyV+DYe
	 Vp2iyb5/ZCg5EEnrso2kD9J0mmbK2VCm1MEFKMIp4sHCEuoTDa074uRCfRBkcZcdNVBa6
	 y7flc+H4k6jENEYRvi/udIxOX6WGvmMfpvXp7mAnfthCdrWbpmiRWYTTkp8NXkmmgeeHx
	 bKeXVqzKsrGX8tz8qW7WWLxxLEZ6DOFPShGue9O6QBuUPBWSvA1JcE3eD/dteHXJUxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vanYNkVJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 323E0606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 12:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 323E0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vanYNkVJ
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3acd523a802so109140871fa.2
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 04:05:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796213138; cv=none;
        d=google.com; s=arc-20260327;
        b=eQD1ra9p9DsDNHYZ9bBupdJPviRlrJ76BIMFPalZ1niANHI1FMtUk6ZUeq83qyz2EH
         bdeaNjI1RDiV3bPuQWbP+L5Qtem0zwdhKirCAV7Ss0zxouv1N9ih0jQ2+nag9b01eFYg
         qvUfBFZTLShoNq0iPbO2pshPCneOWkP+adWe8LiZ69wO7e+xysph7uWt7vRjpzvyoeoS
         dYl6AtJS1u48K2tz0arJs/9B/vULM6WwDvLJTWwaqbegQOJRTKVO2sd+Hpjd6DJQfbtX
         s7ie13sabCTS+51aWrPTigjyXZu7v7QA+YUESLSBdgS1cpgPMRMuXnqnfJO/IjoCZv/P
         yd3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=0nHVdI67i/R2NgbtCGFQMO3oRvlQhZDodKYN1ABqUDw=;
        fh=PoKSA7/9fWlzCC5mdmac96PauG5/3YMLyeSLxZj+7rY=;
        b=RywbIpDGNEwZorJeaucc9EGVuBa3x50xvFHYUCVu37tFMMTNB5dyn4hHGV9x/UhcQZ
         66RStPjJzokxQ1FnOhwKEWTk88QlfU+VZPM25qB+FD+mZZDs5ol/hx6DUH85eCBHh9cQ
         Zh/UPQGssDLYIvK6LeiSLrX1PK8UboaNR1jX8t62VFMhoo+Sj1nnIILqXFIyP4ULWWAY
         rtCXT+2xaogB/f0C4b+8mtlZT8gb/VgSii8M1wmodojQHv8dIe2hf5g5XwzIpTggykTl
         ULWlzFL4iSS/J7CQNoUkiEQgaiyVywG80Y8rD0RT3uai4UCJrxs3h8gO5+/RqdytoIp8
         knqw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796213138; x=1796817938; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0nHVdI67i/R2NgbtCGFQMO3oRvlQhZDodKYN1ABqUDw=;
        b=vanYNkVJepC1nZ2bzp63m5TQBZKsal4IB+5/Il+rBnt1niJVwsAPEMkoPzZtfHlOrI
         XcuA8EvwP2iLouGJi1X2WU5F4qOLTHFzvebosxuxLXv/bKKv+Sj8PVAfMHClLXIdrgaY
         xnxJlJMRgiP8Ot6j+f+Gpc0CIicPygQ+qSFgEL83ZcLehkRIn/EtjVGG0OKz39IcoCbk
         fOI3ptdOrcPieRWZGlhgmei7GnBBjgyON8IKJSsXFaJS18XnLpmYg/Zc+BHgeK73oNuq
         JJo/TGL1zB2TnKxzAxAgxwxbw/QtJjJEXfdnGQroQx7Vmy1brbg6a5IAJXVkOFnbrPeh
         siMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213138; x=1796817938;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0nHVdI67i/R2NgbtCGFQMO3oRvlQhZDodKYN1ABqUDw=;
        b=p/vm4iIX/A/mzKx+ZkZKm7bZkM+Icj2rykQvCQdtZk6vZ+a2Dv7r0WcgU012fpB1N6
         d3W83BQ6fi17sFp4w4cMUVEMdPIdAaDrEJlVEYQmm3Dtgz3NZe7z/nPjcpks/+y4s1cD
         1K55BXhq27pWIcosmGPEww850jf9Abbr+jWdBYMzKcb5cRdNkvuI1LVoKdrygHdUZldT
         5AYh2pK79RWW6isjbt9mPZPw1UC3n21gqDVKdgEfeg+IOCViitH36dODk6PJMhpYu/Wp
         egVsu1Wdq5Jz3d6hKAtVxT1catAT0WagoXdQxjfQcgXOu7sLGX666s8iHR/FlrN2d5Ll
         Uaxw==
X-Forwarded-Encrypted: i=1; AL+hErF1ddCyaH3oJm9p1sWZ/ulkupgmZO/uLBGrrOXYPhT5VJL/1jqzYJ0Ekr7PTe5tGijVEz7ZV43pU5NL6AL57Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Mpq7Zrff2Uugn60rxmrKjdxRqbe+rnkvtHyivM8TUmNcCh4dq
	MeJ4AaeXJQjgVKufT8Tkv31308qdLFzPuZK5xG9yE08hxvcXs0nF6PFuCCFwEPIxfvVVPfncXFQ
	oKA57B9pzhMPj/XjvEGjWmGjSOWj17zw=
X-Gm-Gg: AZFdTZelRcuG4C/z1NMjeJPuITUPeDm8vfRhiptB2SrFxF1xx1t/2MWkMBwC++EMoI6
	j0NdJHdmR3awHKqz8AZEFHdQEL4FBHLxaCuoNGLMr9EBKfzYrJwu5TnAFJ71CSBv+8q/x7bgOua
	oVpTdRjKfP5xs8dbRefZRt1vfcm5V0gG/Ab+G+jzSSEooLorIM6XjaNTn3JqsuOdl+AUrrWP+UE
	gUzwmvpI4mSbqsVOXlExS53JdoGt57IQeNwyap5KKf+C0LkcBZK8YLwZNmiU/qXj8YQUnrEBxIT
	a9ckBGz+3ozEFjyFgaDr4EjmJberJ6/bcbq4UCIPqjTRe81S1phF7TCexDg79RNYa0eJPcXCtrz
	V3vBh6Wsm23MT8+NgP6Wl9YD57oPtBuG3GLT6z8HbOZi4Ty+tSk9dlhHJFLdpj7H/2gIYmj+5yn
	kOspmbaHjxD78XCx/fOQB0m3CTvAoNuEFAXNhZ4MsNBmmqornn996Gqo5wJ+DEqt6qBuzB8+5Gd
	zhFKadXucNObV2acsfPVys=
X-Received: by 2002:a05:6512:318e:b0:5c1:5b62:8bb8 with SMTP id
 2adb3069b0e04-5c1bc8c3a0fmr12845027e87.67.1796213138187; Wed, 02 Dec 2026
 04:05:38 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 06:05:36 -0600
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 13:04:36 +0100
In-Reply-To: <aw_RU6W4wGaAr7VA@wp.pl>
References: <20261126065132.971-1-luob87709@gmail.com> <20261202060652.976-1-luob87709@gmail.com>
 <aw_RU6W4wGaAr7VA@wp.pl>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Wed, 2 Dec 2026 06:05:36 -0600
X-Gm-Features: Aa3M54oX2XMZLqQLFaNy-KTUwQEFtlZkWYmm2U1cANxrGUamQ15KdbFlyOQCPHI
Message-ID: <CALa7h7Hnyp6nJGGz2RA+f5TDtWEce8ff6A-J1EKozii-+BCuZA@mail.gmail.com>
Subject: Re: [PATCH] wifi: rt2x00: prevent txstatus_timer rearm during USB uninitialize
To: Stanislaw Gruszka <stf_xl@wp.pl>, 
	"Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>
Cc: johannes@sipsolutions.net, linux-wireless@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 02, 2026 at 09:05:39AM +0100, Stanislaw Gruszka wrote:
> On Wed, Dec 02, 2026 at 02:06:52PM +0800, Bin Luo (University of Electronic Science and Technology of China) wrote:
> > I tested this on an unmodified v7.4-rc4 kernel in QEMU using dummy_hcd +
> > raw_gadget emulating an RT2872 USB device (with kprobe tracing), and
>
> Could you provide link to the qemu driver and tests ?

Hi Stanislaw,

Sure! There is no custom QEMU patch needed -- it runs on a standard QEMU
guest using the kernel's built-in dummy_hcd + raw_gadget subsystem to
emulate an RT2872 USB device in userspace. I put the test program, minimal
valid-CRC rt2870.bin stub generator, ftrace kprobe script, and instructions
here:

  https://gist.github.com/1121984919/2193f0ccb5af3539e96d55e5d43728fb

> > Would you prefer that I send a v2 that also guards stop_reading: with
> > DEVICE_STATE_INITIALIZED and kills anchored URBs after stopping
>
> No, while related, this looks like different issue, I would prefer
> a separate patch with own description for it.
>
> > txdone_work/txstatus_timer, or would you also like rt2800lib_disable_radio() /
> > rt2800_txstatus_timeout() adjusted to flush pending TX entries faster?
>
> I think assuring that tx queues are drained at the point we are canceling
> work would be better fix for original problem presented.

Makes sense, thank you! I have tested and sent a 2-patch v2 series
following your suggestions:

- [PATCH v2 1/2] wifi: rt2x00: set DEVICE_STATE_FLUSHING in
rt2x00queue_flush_queues()
- [PATCH v2 2/2] wifi: rt2x00: prevent TX_STA_FIFO URB resubmission on
error and teardown

With both applied, Queue 0 drains within ~50 ms on both sysfs unbind and
USB disconnect with zero flush or URB warnings.

Best regards,
Bin Luo
