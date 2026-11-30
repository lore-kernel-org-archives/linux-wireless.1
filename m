Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796031651;
	b=tw5Tr7zq/lNvhugr3DTcwk60RSrXmYEywx4bIl2MxMCtCSH5MMVFEa16VcXxP305pbPd
	 6cQ/zCbnefL3o50ZTSDP2+r4rmwCBD+zD+AyfbdjlMvz52fYrRFw7ATn1Rc4kK05554ej
	 6gOR//mcWQcmc3qXxs3U8e1/Og5HOIW7oKZi6TmTbBk7pD0uRTt9w3RaMvT5cwM8urlCp
	 sFygvoem5Aua7q5G9n/WKbs8bbnH2+htx7I0RyAyYrm/zkTTINIMjfYQ8FDUByw61KMol
	 +/gQchUUykxPwJSkjxhAtiE+GGP6rTR2zKvC9iobktjWJx8R9R93/gidF/bSK4qCNlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=rPtsL2Un0xVftvUWYaDRvtLDorsA6LmS2uxZyyG0v1U=;
	b=N0UGZLxlGgTXFueRa63sJKYr6Z1he+OayrZMbJZEcmnH4a1yIZnZA48DG8UlNXS3xzOu
	 yKrqaeNXC4Ht1ELpYtwJzYsMg0KPDy/Zl9hh4H9uXiCRAag4XmNzPiIa9JqHCP2jgxUMZ
	 681eaboAoWOsoll+MBwjyGLfALeYQhd9s7FpNWEU0T7ib9cXoRTW3LKVQ4+FisrbDWl7z
	 Nv57reYkO9A992j5y4k1Mtd2ESKe7bZeWut/WCOszGqTMQCS184R7/K0ZiidI2LwEzW7f
	 tauUJ/Oq4/60E2rJvMv1zFAtihMmlQtph9CM4sV7a2W4EGGuUZ43aFXtotgE88gfWug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0cPc0DqA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D4A7606A31C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D4A7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0cPc0DqA
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b589050416so3665591c88.0
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 01:40:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796031650; cv=none;
        d=google.com; s=arc-20260327;
        b=dDrjOpGI8su8fi1mPnPIyNTq3Us6g6GtHlGO8usDjYNJWVyGar5KccKFVF7cQpYfhs
         NPzQti5Y0CEjP1AhK1iw+Y7AvDrUER9cFaKxUAyfQePRCjmOL/KCbxBfqe0YgBf+0YOi
         a6Rb+hOZFEJeKhcgZZzlPaL7QiPqiCm0QHNayyILNdQ9fiExku/T9QQ5rJdQx1XeDzqa
         dbU3CXwwVpHwo5Ra+XjvjSqqMhTtaeG0g3sFW62vSyByVGvjMiumPqQT905YhuTX4iS+
         mZ0P5xbvZ7GfIPAyGRUbiamBe+Edd1Sl7o0z4xkbsxrrgahnvhMwhZ02pDofH32oxhNt
         GtrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rPtsL2Un0xVftvUWYaDRvtLDorsA6LmS2uxZyyG0v1U=;
        fh=zFCB9yj6tbPtiNOgT9n/qK9LnQKfgtX1AWhCxXtoerY=;
        b=feUkJjIXBelp73x6zrGXWIChdsTdGW5296AC3Mm/iC8W4MTq7ez1V68ETs/6O2zEVQ
         /igak4pW+iOdLOGyJUhX6d1ur1ojO6APxFp+McZ6uVvq+3Vj8uQ9G70vvloPerKBubVv
         n5Bc7mLqmTYLtOu3phLWmLStUVF8UfQD10USxn02ehDGZexvP2WFvutQ8dCvScFsKxU6
         xzeTlBGfwLlUOdokT0iShj0AVO93fcwHqlzVOHOcOvXuKMc12oPUTP69cZFdwiyEXr8G
         XNhIAMV+proJQ+XKZ12/TkQtfz/NInJne8OnHQYJ78DRaCyThlicEMORBCJLlViJBp+/
         KeUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796031650; x=1796636450; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rPtsL2Un0xVftvUWYaDRvtLDorsA6LmS2uxZyyG0v1U=;
        b=0cPc0DqAPTvJ0ipyb6OVVK9qR3m9JfdtLsd668TXrkM/gKV5M85xMmp4+G5dJT+kWw
         2fPXmJ3qHHOIbYX6PS1DMlQOFcZnhpU5Heal7pUSHY3Bd5xvYOF7IVFJYXkRiUD3YPbV
         2CIOCvBr3h8YPyiwtrmreC3ejOhgzxvtTKIkA6d0AjGbE0QOKBtocSZMWHum/th6a+S5
         zMIw4AKMKna9nGoMV3S9eotzsK8Qc3n+42PGlQCVqMQfTpI9dmfrAphRWwsgLy7dNCON
         GkIzwblt9/G+UKx6W8yxjUidvy0DCes8Pxgcr+V7OSmxVMAY4/7VfOgEX2/i0a/rzEjW
         HDLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031650; x=1796636450;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rPtsL2Un0xVftvUWYaDRvtLDorsA6LmS2uxZyyG0v1U=;
        b=jnZ4ggFBxM3Zmmr1PwryufWyrqg/Ejp2p/3M2ZzAzsMSTrtpywjyC/RdIgqFqpKM45
         yun2PrAyR7ows3RtFs1EwK/mIu4jN4/zlv0lmommcpluOtwv45NjzKlz3OlLr6BTts0t
         WzuXhg/V7NwBcJCM6Ph0mO9J/lHsJPDDdZQl8jDoVxYHZyv1lOc6EUKyMso45rR8K75m
         tu8U1uZabRFvt94TPq3MXekJaQM8JizaArXxmzaJcGtOOzgseWvfymPwyF5aOxG8F4Jk
         QR2xjJH5Td8AJOOOzAlTbMnf7VyccHNqflp2ZEPp4qEk1r38Uy9UFXnAjdT67tp0nRrD
         06Vg==
X-Gm-Message-State: APuU4Z/5/1cDaF7SxbC+9qMQozrAUpjJR3alb3pVg2IUj2yRMOmMMxTx
	W/hxhQGu4rIE6lK8DSeFGurvUe+cgN8nmedyqTRd+L/2NnpH/zLdwytOxwl+vqQ6OyEcc5H/sfI
	UYtyBUUxXq1Twgr5epIT/MkMwAv1yUhY=
X-Gm-Gg: AZFdTZfdfA83SxBJHWpbIvNrPs41THQaMgyoR6UjrOlioStky5lp7ZXGve7Ol/Go2Co
	yy5dxamLblrRjmh7GKa64c9b3Ra7F+ldW0fvOVNHc+IkNIz0q7Yw8824KoesfE2I9t+DmbfnPiW
	4IHpygPrzJAQWZZs1n3DUe2+wI4eY5xVu98pu+f9YKx+uwvrBrWwOlLcQwzg1+EPlmcd59KEh5v
	jh/Mli5vD2Gd0vJCtddczlZvtOf6wFq2aHjMshkJ7MG0SIe99Q6kpOejnFlgeOFUQqhjCiETxAF
	Cg05/tvJmeg1zMpUfzdoi9ZEiemD64AfzEEl1JKX+Er2hUZcjlHfGl+MRmel598SVcCS8tcryzm
	rKy10LF+rkg4TKLPvwcdS2L9bLIQbeBJRZPw=
X-Received: by 2002:a05:701a:cc88:10b0:151:6e80:ba7e with SMTP id
 a92af1059eb24-1b5567dcec1mr29130980c88.4.1796031650330; Mon, 30 Nov 2026
 01:40:50 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130005208.3375-1-antoniomartinezramirez@gmail.com> <bd021df580ef416d918cb4478cf6bb4d@realtek.com>
In-Reply-To: <bd021df580ef416d918cb4478cf6bb4d@realtek.com>
From: =?UTF-8?Q?Antonio_Mart=C3=ADnez_Ram=C3=ADrez?= <antoniomartinezramirez@gmail.com>
Date: Mon, 30 Nov 2026 10:40:39 +0100
X-Gm-Features: Aa3M54qaitSRTDiMwij1Ih2ONUOKC-AGs3YAldnuWxdyBGXJ1TIYDkIKJBQNahE
Message-ID: <CAMy3UiEBo-A-051qCxmx=HZPBBfi-ROdZtTvMFhb3xcqGwDfzA@mail.gmail.com>
Subject: Re: [RFC] wifi: rtlwifi: rtl8192ce: signal validity without PHY status
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ping-Ke,

Thank you for your feedback.

Given your concerns about modifying older chips, I think it would be
better to limit this change to RTL8192CE for now, as this is the only
hardware I have available.

I have reproduced the issue on my RTL8192CE and prepared the patch
against rtw-next, as suggested. The modified driver has passed the
object compilation checks, but has not yet been tested on hardware.

I will submit the formal patch separately.

Thanks for your guidance.

Antonio


El lun, 30 nov 2026 a las 6:56, Ping-Ke Shih (<pkshih@realtek.com>) escribi=
=C3=B3:
>
> Antonio Mart=C3=ADnez Ram=C3=ADrez <antoniomartinezramirez@gmail.com> wro=
te:
> > Hi Ping-Ke and linux-wireless,
> >
> > Would it be appropriate to extend Ho Jie Feng's RTL8192D change,
> > d25adca7a8d5 ("wifi: rtlwifi: rtl8192d: report no signal for frames
> > without PHY status") [1], to RTL8192CE with the two-line change below?
>
> I think it is okay, but there are more chips use similar patterns.
> Should they change in one go?
>
> >
> > rtl92ce_rx_query_desc() skips the PHY translator when phystatus is
> > zero, but still assigns stats->recvsignalpower + 10 to
> > rx_status->signal. The PCI RX loop reuses stats across descriptors
> > while clearing rx_status for each one. As a result, the no-PHY path
> > can assign a seemingly valid signal using a zero or stale power value.
> >
> > On 29 November 2026 I traced the original loaded driver on an RTL8192CE
> > (PCI 10ec:8178), Debian 13, kernel 7.2.2-antonio. Using an entry kprobe=
 and a kretprobe, I captured
> > one RX descriptor
> > with matching entry and return records:
> >
> >   entry:  phystatus=3D0, recvsignalpower=3D0
> >   return: phystatus=3D0, recvsignalpower=3D0, signal=3D+10 dBm,
> >           RX_FLAG_NO_SIGNAL_VAL=3D0, return value=3Dtrue
>
> If you have real hardware, just send out a patch.
> To be conservative, I'm not very willing to touch old chips.
>
> >
> > The capture stopped after 9.1348 seconds. Both probes recorded 65 hits
> > with zero missed; only one descriptor pair was recorded and analyzed.
> > Buffer-loss counters were zero. The probes were removed and the
> > preexisting BPF hook was preserved. Kernel pointers are omitted here.
> > PAGGR/FAGGR were both set; frame type and PPDU membership were not trac=
ed.
> >
> > This confirms the behaviour observed in rtl92ce_rx_query_desc(),
> > but it does not establish delivery to mac80211 or an update to station
> > statistics. The proposed change has not been tested on hardware.
> > All eight rtl8192ce C files compiled and rtl8192ce.o linked with W=3D1
> > and no warnings against rtw-next ae6b9e98b904. This did not include a
> > final .ko/modpost build or any module installation or loading.
> >
> > The proposal preserves the historical +10 assignment and marks the
> > value unavailable when PHY status is missing, following RTL8192D.
> > Does RTL8192CE have a hardware-specific rule that makes reuse valid,
> > or should NO_SIGNAL_VAL be set for every missing-PHY descriptor,
> > including management/control frames? If you think this approach is appr=
opriate, would you recommend
> > preparing a follow-up patch against rtw or rtw-next?
>
> The code was there for many years, just go via rtw-next.
>
>
