Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797590906;
	b=3BONrMl/+XTtLDVjMczBnjHTsySztaJIXBB2XxjuAD/Zhr4Y6EIbwHvhx8Blzq+GWuN7
	 PTNRtWd9o9O2YRur/8Qa/kayfXDKKEMMqj42RHIUFzva8ZM/f2/1zUbJZPXT9jSU2OCMQ
	 TwLyI7syTPkZy7wcZ/ixKJ8yS8QSaKk7aGeZB1S/eedD38iBeV13AHUdqHch/aMrpNvcy
	 q8xSxJE9UjJvI+VQkU8Nv96/zCnKOZvTn6sgfpCiyRrVvxu9XcCoSYk15fBLj4ny/VdfH
	 0SOSKsw0lNosAAuMDscKUdh4ypCV3GO6/kcVwe6uQTSk5q3NkdbLvkWoMNQW2M2Amug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Rj4NdVbOXUzzJhlIcyYSAJXzrO52zpSiEpaj9NJ3j8w=;
	b=Pr/ztn5h07I81Wg5O41NtQ4MWgSUu+H76HqF43K413IKSpS7TWtgZd18ozuEy/tXpZzH
	 DA8BL0DfsAi7tvx0HI2TF35If6gcvhKofgc7g3J0pyKMsTv/+fJrPFG3TcaJJ5+kLgbwO
	 4D+DT1hD+tGFuIQNJXOHBF+MwBZyLRC7P4XbIW5GpCDHoMeJaajd0kKuJ/g43Jqs8gAJ0
	 O6D/D7FFw8C5c99PUQB0PaaF2xKPAjnPzNnhXczYV1zWRb+d1jmqtpCcjruL8+xPayr0N
	 Cj99NriSdJfTu61qo0td8Up+gSMX5GZNSOg/AK4kjlCfZ+Aow3nyAYa3Kt+OSQro2HA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CzCq3Yzp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55854606A32D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 10:48:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55854606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CzCq3Yzp
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-921e17ce1c7so1013026d6.0
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 02:48:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797590905; cv=none;
        d=google.com; s=arc-20260327;
        b=YzTlWjUrUX+GsQvuDqK1NmfoDG/KUYbwiFN8IZ3Oa5tJjkugUIb7ZdyA5pjDYLubiL
         Szrb6vt60v5h6d/xdxAIcmhDuUitHQG1Xh2U7a+xbEZmKwcPYLP/KJUjAGgIm2RF3g0q
         0k/NDjj8hxlb4FXgmvj/SHaOZISVbkTNCO53P3HS8aH3UWmxRfoHJsOCUEmFiVEMHU7+
         BFLM0i0rLgHqn+WRBxGs4gCxQHhG7r9hl4VKSxtQB/vi+pF21GS4E42OyqoUXNm4+p+/
         i4mNdGSDW08AoKLMOKJ0sfv8r+olksdNOuEyEhi3eOug7aUFqLyl5aLXVEUjqJCJLEHc
         9hww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Rj4NdVbOXUzzJhlIcyYSAJXzrO52zpSiEpaj9NJ3j8w=;
        fh=JRU9p4NPymZsRfk9BCOBRNR+CXUnCN1/pn4hn9x7eGg=;
        b=bk/81SCyG5NlnEwj00UtOfnrOM6tWkOCBNMuz2ACZtIBcHyB+iBye5PxNsi0Q3Tida
         9uDN9gnkIOxTu3Pc1AKGORkFvsrMC1nMYeLMMvTZXUuaCIrjuYKGQ3yzkgFOVY57zEjB
         0/87fS3e0XQ3ckWHtGtGItiUqomMDzCpsC/2TLN9iCXsMeVeURrta6qBuV0zO7Ir0vAE
         mzfx3PCyaAAL+sw3SKgP5iVsKl+e5U5qLuW2R4T7j1Q80xfSmWo3njgTxTPhfeH6QYR2
         +om17IKeMMjIfYkqZ0qL4WWTdX8CSffBQReKfEl8pUXK1G28VPSAeveYvIZNPzLbj3yr
         bZnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590905; x=1798195705; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rj4NdVbOXUzzJhlIcyYSAJXzrO52zpSiEpaj9NJ3j8w=;
        b=CzCq3Yzp+65jFrKQfshV15RtYxPQvq4QM/3ZR7sX+rvv+MUjwszLRYRcofAayCplhp
         WqIX/WUnBZ3hu/QbkOCFn1dHkAPaEpe4fiaqo+GkaqyG6l7F/SybEmD34uQO/9ptNtfo
         cehpyLYXvpZmauXJE9TG3vvaKO8L6o/hMyjDPvXmR3uPSPb55CHJPcC+Tr06SNXmv17f
         TF0PDSD26UEU+PcHwZsDKDtONq/ofCoeDBvDajefgHMTX5wxdlFKgiuFsG99hjZu7V7n
         PyFDoDSfbYdqtDlV+6HbroaEbRnjl27xRysfnf+mKqXdp5eS15W1J4z0Y/4olrwoTLq6
         Q1uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590905; x=1798195705;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rj4NdVbOXUzzJhlIcyYSAJXzrO52zpSiEpaj9NJ3j8w=;
        b=pODXFgcnQZZx4JxhFixBUnvRsdA+ZL7jfiKtQlo/LqY5B7ai7SEE5qBKRLMtReAP8H
         ajGOqbwb1saZ07G0nkr2+dvxEe6VWOLblu1s+l/IwY5h1McnWsZz3qgsV5wSyQE6/SyP
         QE5275war3T2bmHv13NVO8fpMLa/x4nbRzHGmKA+9zedhKdK/bKJSsAG+fMMpJOVSQ02
         XNApv1o8LzADqymfbUXZOq6pMle2HbKArgqSvooPwdqF31Kom941ePxzV7EVOlOhdk+R
         glp+fOy7OA5Vf2HB1DNPeMJSRokRhrIRYoz0t/13yhfWFQLOSG+x7K7kUmrTPVMI6GeB
         yLOA==
X-Forwarded-Encrypted: i=1; AL+hErGJ3fcnbbgX/0+Zn6bOFv1ra42kOMzVRxc8BonDiJAUyF2oxbayeAEvJYRCCf14EDxo+Klhol6nEBrq6qqxoQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEFDSKUDfZm/4CI/BM8SDqDkPi7lrbvfdLFe9xf6BO6ojNCXecw
	JQG0c2mJvrkx53quFrYLKpIg8usqCaiy3ZwbVZxWPDRif4LSG5q0dKlfllTDkx+4YZRrAUhAC2I
	fzaXfgMgCk6V5mJEshkfK2ziNtjGV8H8=
X-Gm-Gg: AZFdTZcAFZB4nI9+E95o34PRg8/XtZw8k8zlgVDdQ9IsuoCyvodEY0JI7wBidw5Y6EM
	gbv1mF3zv6oaj42+JNCvmZGLEEtcjM8dN/DeK7qEV2zeo7XvKLgwKXicbEbHsIpdUcMO3HKsD8r
	50ZX0aniTgTAmg3Suw1lcQBNP3dc30xNmsqCOzyqEyxcNJ9Wz56uT5dTUwYUFEspceixJf9/wyh
	K3juuP00ZEu0wtCcHGbH7HV7vxUfvOlzO3c6/snEfF8PwctZJQ8rpsAZwnSpZ/JcJ1SCjImJLEV
	cH4o/ev1oxacW9OPVptn8awdzONskWBIcQgH7N8XZ8pTheX5kqFZgo11sKGghog7l1dwJQQCZZv
	sdtoDUBKvOs/h7lbAa8OrWsH+xT8nLI07qb8skwl+u/ls8G2xEh3L0bXB
X-Received: by 2002:a05:6214:29c4:b0:921:11d5:cb93 with SMTP id
 6a1803df08f44-924535e5d75mr110825656d6.4.1797590905015; Fri, 18 Dec 2026
 02:48:25 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-rtw88-lps-beacons-v1-1-ccdc9afee64f@gmail.com>
 <20261217135648.27546-1-luka.gejak@linux.dev> <CAEsGsFnBV6eKN_LkGkaxA6M4+2LUVgwYaOrNc=X5pmgjeSw6Ug@mail.gmail.com>
 <7cb3200b375c4cc79f342d7a9a7822ae@realtek.com> <CAEsGsFneGHawebr4m_GWK9MKNJJrNb1UKJs95gzv4dK9LbLWQg@mail.gmail.com>
 <0bf9e0f987e04234a21c628c3b108bb3@realtek.com> <CAEsGsF=4KTRR8pk54g5b0c7ygBRn54TuP+tDuff3ZLvcgBtaqA@mail.gmail.com>
 <20261218102633.285169-1-luka.gejak@linux.dev>
In-Reply-To: <20261218102633.285169-1-luka.gejak@linux.dev>
From: Mayank Raut <msingh2127@gmail.com>
Date: Fri, 18 Dec 2026 16:18:14 +0530
X-Gm-Features: Aa3M54pmm3xeyJfHU8j3Nm1sLJfjCZLaY576_o7MC9LOn1FxeGFn1pEUJ5Qed-E
Message-ID: <CAEsGsFnZu6FT31w8=cUso9FTeigYYScYUShkHqMu+EFcv1jduA@mail.gmail.com>
Subject: Re: [PATCH] wifi: rtw88: listen to every beacon in LPS without
 firmware beacon filter
To: Luka Gejak <luka.gejak@linux.dev>
Cc: Ping-Ke Shih <pkshih@realtek.com>, linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Luka, Ping-Ke,

> Were these tests with rlbm 0 or 1, and did you see the warning
> "firmware failed to leave lps state" when turning power save off?

The driver selected rlbm 0 on the RTL8822ES (firmware 1.27.0).
I found no such warning in the kernel logs for either test boot.

> Before trying RF calibration, could you count the beacons at the
> RX_FLAG_NO_SIGNAL_VAL check in ieee80211_rx_mgmt_beacon(), with
> and without that flag set?

I added two local counters at that check. RX_FLAG_NO_SIGNAL_VAL was
never set in any of the 12 windows. The flag-clear count matched
the "beacon rx" delta from iw station dump in every window.

I disabled PS before each fresh association to the same AP and
verified it was off afterwards. I then toggled PS on and off with
iw without reconnecting. Each column is a 60 s window after a 5 s
settling period (5745 MHz, 100 TU, DTIM 2).

           Fresh PS off    PS on    PS off again    Still off
Round 1             587      355             586          587
Round 2             585      358             584          584
Round 3             586      355             586          586

The "beacon loss" counter didn't increase in any window. I also
ran three rounds before adding the counters and saw 584-586 with
PS off and 357-389 with PS on.

I couldn't reproduce the earlier 464 with PS off. With PS on,
fewer beacons reached this check, but I can't tell where the
shortfall occurs. I haven't manually retriggered RF calibration.

Would it help to count beacons at the rtw88 RX path next, before
passing them to mac80211?

Thanks,
Mayank Raut

On Fri, Dec 18, 2026 at 3:56=E2=80=AFPM Luka Gejak <luka.gejak@linux.dev> w=
rote:
>
> Hi Mayank,
>
> Two things that might help with the next test.
>
> On December 18, 2026 3:43:49 PM GMT+05:30, Mayank Raut
> <msingh2127@gmail.com> wrote:
>
> [ ... ]
>
> > Yes, I toggled power save with iw on the same association. I didn't
> > disconnect and reconnect between measurements.
>
> Were these tests with rlbm 0 or 1, and did you see the warning
> "firmware failed to leave lps state" when turning power save off?
> rtw88 clears its LPS flag even if that check times out, so iw will
> still report power save as off.
>
> [ ... ]
>
> > If I can reproduce the shortfall, I'll try triggering RF calibration
> > locally without reconnecting and compare the counts before and after.
>
> Before trying RF calibration, could you count the beacons at the
> RX_FLAG_NO_SIGNAL_VAL check in ieee80211_rx_mgmt_beacon(), with and
> without that flag set?
>
> The beacon rx counter comes from count_beacon_signal, which only
> counts beacons with signal information. rtw88 sets that flag when
> the RX descriptor has no PHY status, and those beacons still reset
> the beacon monitor.
>
> Best regards,
> Luka Gejak
