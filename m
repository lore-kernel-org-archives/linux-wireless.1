Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796205665;
	b=lS1w8NtoTXVWATttTS72skftqgsXKT5e2HupF1d4NL8gJaChFyJQmqwEp+Jbs/RO0w8R
	 RLW/f93nhUDGmsFfBdOZ9PLnc1dvsnOLKYheobHjP4ewvBwr4mUPjU5kpPwV6dNRVjxIT
	 mzNElUahBywmKU01j9R9yKiaie+NVbkBnCwjixYzzszP6lp7+jH0AMuY8zarMsydHzgQ2
	 taJKE4JZ20iPfVdqR8tqpGI6lX9mvaWKLzN3WmuJSRtMhKOGGgjXkJV551KhwhBTWkoVr
	 gi9oSHWEagAtgMSx8z7lKHiTG8SjhS83psfJazxiA/Ny0g0z/NBwsvf1rEM0V+dEJdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=IUy7C3LfEWZ/gM67JZkgJxu9M8CSj6UpgtxZHc/p1Sk=;
	b=K1gyA79Y1vx4zWAiis9I+f3C1mQtyLv4eusyJhSTi+VziNeEIyt1GEvB+c1mUJtuEHeL
	 pLu3oRcOMS6wzwnRBeNLu83oxlTvvhvfWDmbgi27/bhbWMH95A0AyeS6uMngwX4cbZn64
	 8qHj4rGjheD50dSFypXZ/U5oOrY7X0+kQHgQbr88kjw1xn4OsU2cSQmXzQXWS4IPm2A/4
	 kMl4TnbB1cAk3XMg0zRGg0ObEfVGUOR9N0DPxzFbt2V6j4RlmYvq0Kg3v5G04bnVVWmKV
	 N4E4qik0/xIkSZVZKZvr0qOzKqzriU1Ot5IuLE32VsMF13wwmMLlUX0TyS/Znv9ZZ7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yHCU095k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 194C6606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 194C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yHCU095k
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6bc4867022dso1832010a12.1
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:01:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796205663; cv=none;
        d=google.com; s=arc-20260327;
        b=gvon87ZmRe4wEJ9WFV87Lnp0SzxK8DsInFDQpl9+8l8wgifUeb6Im9BervCbj3tKFb
         hbtgalI5WM4ci/iePl+ejKJL6mwFcUY41fvLZrqrDCvtnoJ3+coSoJthMj4VO9VFOyuB
         1HxHo5DGnQ5gr8IzhS8GXSrePEnqyzAwCISzK0b9nsZdTNUTEjbI7JAmDO922vfPMPsi
         nT53xqrtPzQT42VPMo3AX1Lv2yPL+ywZ6f3J4EnSElgcsTP9o2nbb9pNjYecviHqbpN8
         71II2ANUd/cRwBrLQ1QVNUpmAghmh3lk32Uo2BbksE8Y9pATVnUYlM1DNHAgd3m3kvbr
         Ax7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=IUy7C3LfEWZ/gM67JZkgJxu9M8CSj6UpgtxZHc/p1Sk=;
        fh=zFCB9yj6tbPtiNOgT9n/qK9LnQKfgtX1AWhCxXtoerY=;
        b=WAfJLux0WUwe/tYcUtMkVvf+4g7hU86MSrMJLU0QxmBPHW7Nehr1bWRmc+60Ec+GN8
         AQLlUl6TjWhwfqWbRvdI4Yy3ohBRgjaS5cyapZQBHDhnt8795cbDtX+BGAd+wiPhkQsR
         Ekm0747zPts3K+UjX84B/c7k+SGC8YBb/IVya0mlMAwrL+oZ4KcHvJ9LJoGy7/YOj3Ku
         2PyPqV59it85cPJiroNPqnll8Zgz0oXCu6dSDYsDN2Hrm+nJ4qwVSWBYXInDP6DHwAJg
         1DuE2Q0/DA3ScNzBSLGkwSzu3dAryH/QgvX/ndGXB20+4421zxGgTMGx3IFeTFXjIneT
         crxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796205663; x=1796810463; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IUy7C3LfEWZ/gM67JZkgJxu9M8CSj6UpgtxZHc/p1Sk=;
        b=yHCU095kT9T+J0qhPl9fSUrDhWYdge5dWru0PwKCOWLM/93iR6cRuZHQTdB+kF+rs0
         O2DyMck4nj5DEMwtJK0AXaHiLIr+w0FN0xQwMxxbMpgDby5siJB/uoHXCDjbCvaM1aOB
         +3c+xYrjuqTA7n953vnCowCuYu0EboW1Nd0RbAkMyCs+0odIzwqvCEaMHtw51dei1WXv
         jmu1Uzx/BI1ARs9j7MRT4RTLlEgAr0nvwjfcNGljdm6JPhuaUC+FovC+7jNpPFRqgSvi
         TBnniy8He4FmBdwNqebfZYMMw6oS2XYgFDHqeUzptsDhGkSRTDCORIdCkLS6EQCX7Ps9
         VhrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205663; x=1796810463;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IUy7C3LfEWZ/gM67JZkgJxu9M8CSj6UpgtxZHc/p1Sk=;
        b=NV7NWjxieW8fD7DXsIaWaY+cuYcbkK67atLgajVxCd7KCRXLLdivaB/ZFB1MvAnDxr
         vAPtCs3k4uQmdX302mFMIHGv6en66FCQHveHWnZJBDHfo2Jz8NfGaeYsmz03F4A53QVY
         BZ01u/42ouJNRPGwB5S3JZhawPJQaJGTPqkM0y1FCmMA/kB2gsFvIj6ugfxO3XXCBdV6
         mH8zszyel40EXwj0SZjICln7vTAujMyqd4aDsqIx9rH/OF3oTW2AxPQpNWA6oJpRttO1
         84yNByiboz1KN64BNs0x4rDN4ttWIq70Ihh+j6Lv6bBf3whSzUhtsy/wdXpgRhCM7jiS
         bSlQ==
X-Gm-Message-State: APuU4Z+23fghB6kxRnxUVS55d/mA1CBQ8yNIA7PE5w9Il0yGgfzyltFx
	vAq4GEKf3lcXz53JAX9tylWYZhqOXip84lNSqXENZvfqWyINS7qZkwJOTATOnHvlX9q/hSeKFYH
	gyqhW0xmECT6EXESt2NxyIAjcvN7m5oywwSRD
X-Gm-Gg: AZFdTZe36v33WYQvfH6HWq6dslXZgRySyhF57mAk2pPHdaTsV0PNj0HBWu8ceKBLA2/
	FGY2wVAVrvGPHJYNT1Vih5l+RS+ae9XB/R+LYBdsmnEbq5SaaB47oFIv5qU0SFV92nblkozXYDL
	vB2o9dLuyQaxLKXpVDokWdxaB2k3aHQtpy8E7yJM6HL230Geg6y27+Yw9y9/CEvC8BZT6vcppyy
	qCnRiYif9UowhuwkydwWRSYnFcJbK2sDQnJEsLNFnJjCftMQg0izTVWz2dWBaHUMPovN6c4j+Bj
	tBPUe52iyFLEog4izDGSjUXPx4UhZZoI5F74ALDFuGH8A7K1K4fYYU+gR8qTQU1zQs9SnAyuLWN
	iwt2UTDl27qf9AVq3gYoRLOrXK/8vOG2+1UQw0sdOmzcoCNiijA8ERgYr9jdB5f9dBVjtSw==
X-Received: by 2002:a05:6402:51d2:b0:6ba:4a8b:96ca with SMTP id
 4fb4d7f45d1cf-6ba4a8b9b95mr24170012a12.8.1796205663225; Wed, 02 Dec 2026
 02:01:03 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CA+qHB0qP9Bm2noNr2Z0M2mCE0YwGOL5tjFFCkjOGT8EsLxF9hw@mail.gmail.com>
 <3d030a22c7c14c158e45daf6f30bd0f0@realtek.com>
In-Reply-To: <3d030a22c7c14c158e45daf6f30bd0f0@realtek.com>
From: SXM RULEZ <sxm.garbage@gmail.com>
Date: Wed, 2 Dec 2026 11:02:21 +0100
X-Gm-Features: Aa3M54pANKLEYwc1YXpGFCJnsRN-Yp6voWFVI5Ax7jApbyZ7-exZwp6VvwgPbgQ
Message-ID: <CA+qHB0o-4kDYkCsQS1kXmKA6FxsHjAhA135yBrk1pBsE0bZHFw@mail.gmail.com>
Subject: Re: [BUG] rtw89: 8852ce: firmware 0.27.138.1 crashes (SER 0x4000,
 failed to leave lps state), 0.27.129.4 works
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Ping-Ke,

Thanks. I tested the attached firmware:

  md5sum: 5438c1e3225effb71f6648ea91454635  rtw8852c_fw-2.bin
  (loaded from /lib/firmware/updates/rtw89/, reported as 0.27.138.1)

No module parameters set (ASPM and PS at defaults).

With the original 0.27.138.1 the SER 0x4000 / "failed to leave lps
state" errors appeared within a few minutes, and an RDP session could
not even be established. With the test firmware, after ~1 hour mostly
idle with an RDP session kept open, there are no SER errors and the
RDP session never dropped.

Tested-by: Stefano Molino sxm.garbage@gmail.com

Thanks

Il giorno mer 2 dic 2026 alle ore 02:08 Ping-Ke Shih
<pkshih@realtek.com> ha scritto:
>
> SXM RULEZ <sxm.garbage@gmail.com> wrote:
> > Hi,
> >
> > After updating linux-firmware on Arch Linux, my RTL8852CE started
> > crashing repeatedly. Downgrading only the firmware fixes it.
> >
> > Hardware: Realtek RTL8852CE PCIe (rtw89_8852ce, 0000:09:00.0)
> > Kernel:   7.3.6-arch1-1
> > Package:  linux-firmware-realtek-20261124-1-any.pkg.tar.zst (bad) /
> > linux-firmware-realtek-20261019-1-any.pkg.tar.zst (good)
> >
> > Bad:  rtw8852c_fw-2.bin  Firmware version 0.27.138.1 (3e6fe838)
> > Good: rtw8852c_fw-2.bin  Firmware version 0.27.129.4 (3f1a5302)
> >
> > Log with 0.27.138.1:
> >   rtw89_8852ce 0000:09:00.0: [ERR]fw PC = 0x20150b6a  (repeated)
> >   rtw89_8852ce 0000:09:00.0: SER catches error: 0x4000
> >   rtw89_8852ce 0000:09:00.0: firmware failed to ack for leaving ps mode
> >   rtw89_8852ce 0000:09:00.0: c2h reg timeout
> >   rtw89_8852ce 0000:09:00.0: rtw89: failed to leave lps state
> >   ieee80211 phy0: Hardware restart was requested
> >
> > Reloading the module with 0.27.129.4 makes the errors disappear.
>
> Please try if test firmware [1] can help you.
>
> [1] https://lore.kernel.org/linux-wireless/cdea0ca0e1f3435fae220b1a624adb98@realtek.com/
>
>
