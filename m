Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796983243;
	b=h6yZvRn7ZSL52+9soxZfYxWP2okLA9UnZilaebgaU7rZLvK15lDWH/ofnLxj37/7qv2x
	 I9I70UfrCtULywGMxZ557AblLua4YMAbXrzfUPLk6CyLZAI6dhRbFbksWDuxBTbtWLzhL
	 dqmdDr4eO4dLbvv5/wkgJximSs40JY0Hy1TU5CKWf/MOEPk90DtauqFn4ZeKXJxA6I9/x
	 m7aR2vYNvAqSzOyexPWrhUWbXIYcXJrZPFh9178d9LTLSnye/22v4XvEkP/wYu+yJ4PGT
	 tXSQkyGoOMNTv+SIPax+BnekKu2cuGbLMTgYY0jNUS0Q7UH9KQRCc8DwIohmGJ+SEKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=ocWC24quEeWiWpjTlz3GTdD5wpe7n8S9OylxcVJl6/E=;
	b=W01f7iAhRQi0zOcVR00Vgi6H5j/wKPOUHtzxH8KysWwgRZPvC1+3GwRDwGDULY1DLrZz
	 D7lYVTUFuAOfoHK9+TwUYgtN6ZzcXtzN+qaErzd4KZxKlx+d2Tg0GadstWsJgmRSjRqyy
	 2Xqk0WZqwYrsi0EQYLEdGIsCDKepTQb7MB3cKA5+fOVwH5yMOWFRoI8A4E1YCBpqCuW5q
	 hpp8MfiXiSCeEBD7YdTUklZUNpKp1g8M3XsIu0WCDa8ZrRElXRsudvsxf/12hbB0rMjuN
	 xya/acf8Dfe48R8VNCwi/n8fXY5heCF1+KGm+SpuLevfs0QZepNSfbScSE7BEKEKJ9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=REclv5Fu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E90A1606A681
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 10:00:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E90A1606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=REclv5Fu
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-48eee44b908so364907fac.1
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 02:00:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796983242; cv=none;
        d=google.com; s=arc-20260327;
        b=UU5u50geF5aH5KkgBMbVWJVNvh2pmsOzFktnwAMKF3JAJ+5SChLZtOKOMNZogwFmXq
         OIsvJQ0Yq9WI/sf3cAwl5eu6oi2n32CJUmwC7kodRoSoM7+wLRE3giffsNPE3/bB1RO5
         T+PdvmDBZpGZnNThtl8uHGIlZ/Ih1+WhtAf+69ycOIFjFnKAx61tx/z4fEr/0wZdSzxt
         5CPnqTpsaIhwsCqGGaXmDnu77GiEMpX0PShs6n32IPN9rgdLLRMS8oRB26yYnqYF9ZY7
         A7PVolbuwx31/205GNbZkfhy0efc1GuW1gEJZScC+/YEdfo+fpLuu2x6D2XwRRjdaUHM
         Jhig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ocWC24quEeWiWpjTlz3GTdD5wpe7n8S9OylxcVJl6/E=;
        fh=BSOt9/g59z4YCndMXdHoCqYnaOCOftIop8Ul3+13f7I=;
        b=elybSU3AF7Db/kRuD+tNbPN/wZXz8YrPDsp4isBWjL1CPiAhJVL5zbRa/iBjALXr3G
         O51/WZfTJ+ZgeWZBkQNpwjW54Dv2UvNfTI7bTQdWnyb8+HijEXKvqxP5Mn9AreFzaMz3
         QwgkwI5MTW4YgLW47lPrPiDXVX3e6vwn3ymgECumndfTkH/VH/8sllqdhduZMXUz06dZ
         GjKIBskLCQ3iyhzmrPJA1F7YD9nhvA6KMVpNd7dQaws8jdVSHYHibfNsJuQ7oANESO8u
         ygE278QclvxqAzOekBpTY59NoMSe4EXFGHFTgWtPF1FMVdiaGMtDPU9Nynwu/+PIzu8I
         V3xg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796983242; x=1797588042; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ocWC24quEeWiWpjTlz3GTdD5wpe7n8S9OylxcVJl6/E=;
        b=REclv5FuO0TRLvTqI80PxEGkU27bIOGKnXz4yAtMMbmWeTNcQ4mTk8l5yWDQi4MgrW
         0HpU/Umn73f4apmzEKY1vCgGLCjoo6zhdxkQg9YQxU4Ia8g7tHPFfYzibO/sWoSY47f3
         NLbjX22WUFdm0LsYaTAKV4RhqmIuGH5a18/9qo7+61jCMVCWMTAgwNdPdqWIQ6Tut/6Q
         3yJNUu5Q5noPhVSfnIU2chBSlvJwYADZ9VHU+X+hWXgXm3O3QQcsxDP6StLc0oof9UcS
         zX8/oL8/ctvQdRMPBYuLhu/wDobJTAeg6Ked4Z6qIVJt48tfk2PPlrKhyO5xYT7QFXOJ
         Vt3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796983242; x=1797588042;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ocWC24quEeWiWpjTlz3GTdD5wpe7n8S9OylxcVJl6/E=;
        b=RiMc0uAiFTPOzkhC+uihqO/O2bu7f2KCdqsSlfE2o7FV3HONWzO0pi5LjJj2tuSOMU
         8e1caaz1AvS1SmQMRAKS/YF/CoUju/8vHJ9b17sVrx4zbBwAT2lWTNSewNYHj8m3G3js
         tWRghVqWZmmHJAJF3q3UxvUKawlofICQ8EsSjdyBoDjkWPg2aWadBOnimMF6YhJQx+To
         xOrfPZWgYUMteGPhExwaLcudZz2M8vJk4RjtZtYLuf1eM3Y4MpdcxVkapP88tdenv4ZC
         zikyp6YDLSZEwllpgDEusyvS2YZCkSiTI6PiqWUIN2cyqCKT6FbyuLMU238PjNZ91ZjK
         VQog==
X-Gm-Message-State: AB4q+uFzx8B//VctVFX+QLT2xDywcvMCp8eqrifJhll2I4yT++WMl8kM
	7lzLX3wRmXVV22m5tJba0TeIWhNWcw/brQtEEeq1sMCwU1KE/0NnZZ/9L60vvX02vb1Zf0vm8MO
	4Oz9OK0wQD0+w4FXEjxxmHul5Kp7sN9s=
X-Gm-Gg: AZFdTZdwcIjm5H0qdkH33cE6VpLCDKGYARNSZARr93D8uIOR4M2FyEFJM01F0XrlgVM
	J6aUwr3cOcSUivkJC3DstMBn+YxuFRg+bTn68lKFF/OTtMxYpAM7JlneMGPO2EWZOo0aGb61Uq0
	2LH3CN52Z60675UtQr1gIg17Ro3DoaBWq56Q6SBA3wCXjldr4TIq2EkKXIYhURkAwc/rhIyWtWP
	sl3vbyPpGAecXwe8AQCrJyelSWqJZdcZHsqHjD2J4mkCW9VHYq9h2QXZp9hXcBFYGxBXKNXY702
	xiIgHWRUIvZZt8/O++yOmzOBGwSiYb2h1gX0wOJ5h6v6KODtcyE67mON4N6Q56OKaxhLPYvcTfe
	A3SsorBY3jBBYBjEOiwyTgS5uQgjX8h3D7DmlSxmf2i1aK+iNM7XKKBORQndMGgNBqsyck/00K9
	Ro7BC6MNH/oH6bfPfYw/kmDenv3U3zmU57yGtERaS9yXgKPZ8=
X-Received: by 2002:a05:6870:2f04:b0:49e:5d89:be9a with SMTP id
 586e51a60fabf-4fac562620fmr1687569fac.58.1796983241854; Fri, 11 Dec 2026
 02:00:41 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <e2f3fcf0-3d0b-4544-ab8f-8c4be9cabeb1@gmail.com>
In-Reply-To: <e2f3fcf0-3d0b-4544-ab8f-8c4be9cabeb1@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Fri, 11 Dec 2026 02:00:04 -0800
X-Gm-Features: Aa3M54pLav-1kbhCeN3tFDN4-uhyb6AZQk4UVuLmCbQZao2qldHbsnlQmuI5Oas
Message-ID: <CABOQOSW=HLPREAH0t73cLvdR=ArG12aMNn_HcdsPMBvYU077SQ@mail.gmail.com>
Subject: Re: [PATCH rtw-next 0/5] wifi: rtw88: Support Wowlan with RTL8821A/RTL8812A
To: Bitterblue Smith <rtl8821cerfe2@gmail.com>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, Ping-Ke Shih <pkshih@realtek.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 at 01:27, Bitterblue Smith <rtl8821cerfe2@gmail.com> wrote:
>
> So these are mainly to support RTL8821AE and RTL8812AE with the same
> features as rtlwifi:
>
> https://lore.kernel.org/linux-wireless/4c0eae7568334475b3b9a57e50f5c912@realtek.com/
>
> I would like the USB devices to support Wowlan as well, but they run
> into a problem (not caused by these patches): the laptop freezes after
> resuming from suspend to RAM. The screen is still black when that
> happens, so I have no idea what is wrong. After a few seconds the
> laptop's fan turns on and stays on. Maybe the kernel gets into an
> infinite loop? I tried no_console_suspend but no useful kernel messages
> appeared.
If your laptop has an ethernet port you might be able to use netconsole
https://docs.kernel.org/networking/netconsole.html
> The freeze happens ~100% of the time with RTL8822CU, and close to never
> with RTL8811AU.
>
> Adding "msleep(500)" at the top of rtw_wow_resume() or enabling
> RTW_DBG_FW avoids the freeze with RTL8822CU at least some of the time.
>
> Bitterblue Smith (5):
>   wifi: rtw88: Enable Wowlan only for PCIe devices
>   wifi: rtw88: wow: Add firmware status check for 8051 chips
>   wifi: rtw88: wow: Support pattern matching with 8051 chips
>   wifi: rtw88: 8821a: Add Wowlan stub and related settings
>   wifi: rtw88: 8812a: Add Wowlan stub and related settings
>
>  drivers/net/wireless/realtek/rtw88/main.c     |   6 +-
>  drivers/net/wireless/realtek/rtw88/reg.h      |   7 +
>  drivers/net/wireless/realtek/rtw88/rtw8812a.c |  15 ++
>  drivers/net/wireless/realtek/rtw88/rtw8821a.c |  15 ++
>  drivers/net/wireless/realtek/rtw88/wow.c      | 175 +++++++++++++++++-
>  5 files changed, 213 insertions(+), 5 deletions(-)
>
> --
> 2.56.1
>
>
