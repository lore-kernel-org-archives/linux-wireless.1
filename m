Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797602386;
	b=aO2b49Hw7LmVpDww+n9TzcexNUwL1mrmslgBw9ZqelFZWRkyCRNhDOgFv891hZodDqxw
	 doQ/+LXYs5Ig+m8d5pvRKXY52Nbbq+LPIR0xcI1zr7aEqaj8urOLklbBmkvjAolTexA/f
	 AMrVvxF0Vg6gfstcph+5GcO6YmAW7NTa6/ZlxwENURDOEBYztJFcV0ezOj8X+Oie7j/zv
	 /Cx7xemwcA8g8na0SSnx9WbYPwgVWbSGllUnx7JjlCJYoU3cE17NfQwB25BIB8GsRl7PU
	 luEgKkZawki3kZTvAsrmih6Up3z7zextBsY6m5NHp6+2F7yLTq4BFhbShJPDmVOuS8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xPdlRA26rNOdEqG04VscH+zPNEBfJ2vx5icLVN3TikY=;
	b=IQcaqxolKOcqqRaAFiWqLgYKOqIeqcPheX9qKiI8HUHRVcOAYBatdAnlcDKRkwyPRt5d
	 NdkCz+4LJs3bUJXKA3DTMr+PphrsWq7T5w9ev+ZXGhgxGu/tG2GqlnTgwoN8ktRch0f+v
	 zblbFM2GEvxwuJv2UtSWemu2MJazXHbpCRVoCyVPCqYYz2daRSb7NYohhoYLhWtO1/0vB
	 iq9v/xsmRZhgSoTs6xU/foLzolslX6T1R/oNL7FayH1LQrarhANHf+Mw3MsCKn/5vRk13
	 ghFw5o76M7117SyDe8xlkcvmnje/8u3Mpxr+rwqqm2YWM21bgoLJ/PvDMW7l4fRb/Fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cDnnI1iQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A53E606A32D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 13:59:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A53E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cDnnI1iQ
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-92467d42199so327866d6.2
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 05:59:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797602385; cv=none;
        d=google.com; s=arc-20260327;
        b=giYjn6McBeEf5pLb57yNp3UmuCu9xNKPIM5CdpKNPT6HXhaMms7EK3rtDP62RAh+1R
         8PmVeSx5GP0apdaBJCyR+KaIL/Oy2caR+pqnNrUXqA2RI4gyye8kcX5dAOx8+FdLhCgu
         LyXBCqkzni8EBa+qi2lCoeo0DIqGwR36Q5EEJHhUkLK2injUrt/xa8qgTXyORTJsqzi7
         NTzUoVHQfTwq/ia5eYNxyhaOPXQiX8YjimEp7HBYsKUkyKPcvNn4i4uiqJrQzgNB4EAd
         rA5Y09Ec/mqFkDFyJlEc9uIpqZlFdPBZzVdjrejNz9DZzBzTMCWf74uil5nwTFhRuOVe
         34RQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xPdlRA26rNOdEqG04VscH+zPNEBfJ2vx5icLVN3TikY=;
        fh=79LC3gyGZZqc6evGibuJbzgypOu9ThjcCj3yZ7AG/a0=;
        b=Yh6RCp+11Z5bOxtu0hNXTmd/n1bofCCW/KKLJLPCDoIOwEL57FrYQkQr2Dq/naHP90
         CQwb/CuQ2z0ld4Vn0E7xDb8dwlHYC8FLaRCiViO+aWuDRTDBtwH+vNB7cI7h4O9OZyHo
         vIu+B30SBHgCxF/6ZmaRsWhw9a0u1XYgSFtZm4BXMmEASCsc/N9XW2ePWDOItn1Sus/A
         gybAdBNXi2xXzqL7FT3jKXCeAgjYH/AW7efnImBD83Jha3RcHEiHSrnoeC8d06yX3JwR
         FLc6iRvTHrdkkgZZp9ytJUjTLmhML+LLbkQRiqeXgx6bqZwwuFl2kvmXNwLieX9QGYJj
         wgFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602385; x=1798207185; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xPdlRA26rNOdEqG04VscH+zPNEBfJ2vx5icLVN3TikY=;
        b=cDnnI1iQ+JqINGybsbhvi/OrSeB42J2bWPSJ/J2h2aA5xajIs9HvAURAkqEjiLdN0x
         luxwg5Uaj2pQWjufMoT8Vg7nTu7AahHNsuxRl4JYofCd+35jtDzi8o9ezmqPDbzAVyjZ
         tb+2tVnV1ImR0sgqznV3Q5ig2oP1lnpd7OhP/IGLQtRHd5eggm+Uw1AZTgbjTpPjlwtT
         /8vCj/UNCdwnRWH+R8wBOze+6QKoWkEKf6xf/2jdItaYGo7NRflejoQ98qq/UpufJUuh
         Z72a8ABQkNvM11ikA6p3uYedgSKUwch6D0qtKrqWx7AxbrxzKSKDhv7/meU8TZgMt7Am
         1NJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602385; x=1798207185;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xPdlRA26rNOdEqG04VscH+zPNEBfJ2vx5icLVN3TikY=;
        b=ZDtTawf7ZQp5/thKuIV9MLR7+CjBxWNjvUrJOwQNbnQBE4mGsgbl7+7yyOoE8sN8d8
         R3tcnJISrO3TO5dPB/vebhQ4qLu1J0DRoY+BbYLIvIzqcOhCRJSuNfHiFvctabUoP1OQ
         2GnxLpc/XL3bGI5UNjuXITx8NSo3O+O20ZE9Okgnlzz3iy7zBXGFCyJRTaQaIxmixhka
         zGYHx6odqR+fcmOL8YbBD6uTQrlncPgp2XRbARPm1ms44O+plJEmTadmnTu8A9GECgTb
         ZyE+9txMHW2NkddJD9yYZdzI4i1xvmO/vd6JRAs3xPydWXPNbHrk/kpHKiptYfI02m6n
         ZfAw==
X-Forwarded-Encrypted: i=1; AL+hErGvgkz0Az4JugMca0pIsYCpT1secDHAxh5D6KcLxzbxJt003kIy7L71jKsw8OQQQ+lU5T0IxYo2VV+TgE8dcw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHInlT2S+EpY3caJ3tnU0LmnsydR351Mr1AWceot1PD4eHFM34O
	IlT7QieUVUegt0CbGan5J2qbW3LlAScUO249IrvgUkcci0PeowsxYwgeeCAInFO+vERkDMTj1z7
	elkpmFxJUQ4GdoCxAsokhx+Ij1tvVstI=
X-Gm-Gg: AZFdTZeNDsHAC5CAHYaxs7rDyt7bLOVtnZ47gK0dY5X6MOAO5PH9FhKuOCT4RtmUqmr
	MR8l+jzoPM1dWtYPcfCDc40l9U8tDGQUGPdgrs4sP1qRs6ItvTl8VjodWZqK5M7qxskFBk4J+M9
	KR+Jf9t/AQhrl/7ncDpwtvLZSBuoCBi7RBr1XBRaVt1qGLsiZsVByIprsW9y9mL/80sENG5L2bs
	rUL0nfPZgGKg4VNIRJsfc6IXNwcyMFbu4NDCdLas7B6cmH7WsaPkKxys1ikX216ssiTfw1qY2j/
	IToBBKGxXdBpS49IbzCBl9xdiItZGfAuy6kngUJG62V0kxhszeaDB0eRrE/PXWagLaZ6jzDtCm9
	NEH26Ji8mwzFYOn4hPGoXLs2fbo+ffjPUgTFplEJrq9yMwe6oGveo6xgN
X-Received: by 2002:a05:6214:2627:b0:921:de0b:11b1 with SMTP id
 6a1803df08f44-924600194b2mr52173766d6.0.1797602384693; Fri, 18 Dec 2026
 05:59:44 -0800 (PST)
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
 <20261218102633.285169-1-luka.gejak@linux.dev> <CAEsGsFnZu6FT31w8=cUso9FTeigYYScYUShkHqMu+EFcv1jduA@mail.gmail.com>
 <20261218122030.332592-1-luka.gejak@linux.dev>
In-Reply-To: <20261218122030.332592-1-luka.gejak@linux.dev>
From: Mayank Raut <msingh2127@gmail.com>
Date: Fri, 18 Dec 2026 19:29:34 +0530
X-Gm-Features: Aa3M54rEP4twgnYdtz8OS8gSodSQVVmeZnzrAzrDLstIVtEpTU5SrtEANnWqc9c
Message-ID: <CAEsGsF=tA_w11GnK15boF=ZEc7Sz3GHK8YRp=g12378tU=u5pA@mail.gmail.com>
Subject: Re: [PATCH] wifi: rtw88: listen to every beacon in LPS without
 firmware beacon filter
To: Luka Gejak <luka.gejak@linux.dev>
Cc: Ping-Ke Shih <pkshih@realtek.com>, linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Bitterblue, Luka and Ping-Ke,

> Does the vendor driver have the same problem?

I also see fewer beacons with power saving enabled on the vendor
driver. I haven't established that it has the same disconnect issue.

On the same RTL8822ES and AP (5745 MHz, 100 TU, DTIM period 2), I
traced OnBeacon() on the stock 5.4 driver (v5.15.0.1-36). I filtered
by the associated BSSID and counted distinct beacon timestamps as
each TSF appeared twice. Each column is about 60 s:

    rtw_power_mgnt     iw PS off    iw PS on    iw PS off again
    0 (default)              586         586                584
    1                        586         523                586
    2                        585         302                586

At the default setting I saw no rtw_set_ps_mode() calls even with
iw reporting PS on. With 1 and 2 I saw the corresponding mode
requested during the PS-on window and mode 0 on disabling PS.

> Could you also
> record the DTIM count and the timestamp from the beacon so we can
> see whether it is mostly the beacons between DTIMs that are missing
> with rlbm 0?

I counted CRC-clean beacons from the associated BSSID immediately
before ieee80211_rx_irqsafe() in rtw_sdio_rx_skb(), with rlbm 0.
I used the same NIC firmware as the vendor driver (1.10.0), then
repeated with 1.27.0. I alternated PS off/on/off/on/off without
reassociating within each run, waiting 5 s before each 60 s window.

    NIC FW    PS on    DTIM count 0    count 1    max TSF gap
    1.10.0      560             287        273      205.1 ms
                573             289        284      205.0 ms
    1.27.0      353             178        175      716.8 ms
                353             178        175      716.8 ms

With 1.27.0 the shortfall doesn't look specific to non-DTIM
beacons. In each PS-on window I saw 25 gaps of about seven beacon
intervals. With 1.10.0 no PS-on gap exceeded about two intervals.

In all four PS-on windows the SDIO counts matched the mac80211
signal check and iw. I saw no RX descriptor rejections, split or
FIFO buffer allocation failures, or RX FIFO read errors.

For completeness, the three PS-off counts (SDIO/mac80211) were
584/584, 587/587, 547/542 with 1.10.0 and 584/584, 585/585, 543/539
with 1.27.0. The last window in both runs included the five-minute
mark after association. I didn't trace scans, so I can't say why.
The beacon loss counter didn't increase in any of the ten windows.

Thanks,
Mayank

On Fri, Dec 18, 2026 at 5:50=E2=80=AFPM Luka Gejak <luka.gejak@linux.dev> w=
rote:
>
> Hi Mayank,
>
> Thanks for the new measurements. One thought for the next test.
>
> On December 18, 2026 4:18:14 PM GMT+05:30, Mayank Raut
> <msingh2127@gmail.com> wrote:
>
> [ ... ]
>
> > Would it help to count beacons at the rtw88 RX path next, before
> > passing them to mac80211?
>
> Yes, I'd count beacons from the associated AP without CRC errors in
> rtw_sdio_rx_skb(), just before ieee80211_rx_irqsafe(). Could you also
> record the DTIM count and the timestamp from the beacon so we can
> see whether it is mostly the beacons between DTIMs that are missing
> with rlbm 0?
>
> If the count matches mac80211, I'd also check for discarded frames
> in rtw_sdio_rx_aggregate() and failed reads in rtw_sdio_rxfifo_recv().
>
> For the vendor test, the source I checked already counts beacons
> with pmlmeext->bcn_cnt in OnBeacon(). I'd try to use the same
> firmware for both drivers.
>
> Best regards,
> Luka Gejak
