Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796313409;
	b=pU5q61TNXl0mCo76ZCiIPbpyycWmxDg1q4vUuWO3kfY6eRGJDGJagPz3nKHJFEC+qIVZ
	 6qxkDUzbBLGYgm+1ZBUN3oJ9bkK8jQDPQAwH7iEcOpKrsFLGr9lYYkNe+0h/OfmSofFgU
	 G8lY1FVvyTGd/Qgr4D62LgnLVQjdNK+aGu5FcRzur1jOZeWHXtQ3Ofwesw1Cb0CfK0Z1U
	 sq1RdKCNgB0I8Fl46mNc/T8bY89vYp/STn2Sdu4etQ985BBGQUMKPS2hcaY3traw9L5by
	 1pEiTDbyOi9465STTjgAVq235pMTuXY8scDXLB9cfkWOjzwb63yl5S3DumcNX5R+SdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=nbYFnQ1CwTluVhg2EC7C2OC4/FBiGNBo6A2FSBQc7EU=;
	b=CSwfRD2HclKCeC7mKQ5gFplqytUe6IJ0+Zg0cRuk5CDepSqRYa5yv5iGjmPyBJuouFar
	 lAqsTcViJZmWDMUF1uAtsAJAINv0ZdbmLrrPzXICK1FI/fGXgwED45xiW1tpVxrBlH3oR
	 dPf3YzmzUr2FL71HblBrOICN/l9b2zZy69la6KgQ27uzZBuWYOj46nTvqJnCplSvC33+3
	 HCh/uGdnaVve/gjF+y40n8t0YTDfriBu7kEqeDjCgBIRLKRsjbYGnnsptK62qFaWpUwmW
	 UyBTezPqqfy4Amy+/vh/74DwfRC++TPgUcgyQGErFSfbr8EaHUeLbevm7Hj8DMmEhyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHPSN8xL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0928A606A322
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 15:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0928A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHPSN8xL
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-4d37b7b345cso3236914fac.0
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 07:56:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796313408; cv=none;
        d=google.com; s=arc-20260327;
        b=VFSFSaBpfGVVIZi/5HNHelJJFys1ycQGGFWCqPcSzy41Qrrh7mutimFn47TCpFA4gO
         9E16l0K02LTsbN3kAWx9+6HbgJeUWPUWvjlmPXvZ10+e+hwotjgUwidqlUsXK1nrYK6K
         B0+yc5oKN52WXKh11++rLZWrBVleSAWuOp839/Up7lYfuWsF7aPRb1KZyO9/OBsRw/BI
         zYQC5KRUaWahOMeC8ifwmaj5WlAyprTyQDMVOmXfSQ+o9ClxXyeRyfmYQsAqiA6h+gcB
         5+JfUtz2WO7ShQt7yV1m2Fr8YjCU8wEEMdY3duSvqVS43gg+etWW/7osTDpQa83QYoO1
         p5Gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=nbYFnQ1CwTluVhg2EC7C2OC4/FBiGNBo6A2FSBQc7EU=;
        fh=SpUTogZWMoxk5GHu5/dV2Nw1xNlbjNoIJPM/0bctFUk=;
        b=IqZWf/f4Vm+fLi+BA4r/qdhUu9d80ofx8dbuRV+vyO9KfXMew23KuPb3JllAPikmuv
         eofbYcMAeGcURNeR+lIm0Kk8YmFcRi6tIp3iKemdc6kaSFjK1Bhl/KhX8RjTltblQNQo
         NU/EFOIL8iQup652fXeAieQkxTG29p69qbtv07em0qzunYsCSxI969AgufYqk3Ym9kLb
         5L0MqTbxiHUF33dS6M5Ttkq2OFbq0wjVFs/J3HPOQvs+Dqj+d1ifH4lgaaRyGfgLNKcE
         gxNG5aMEU6gaxluhUYu0IqxO+oZZ9kd2GDZly+rAse4PNhYhhMvdPve9Kwp+1hBKHhmb
         zhOA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796313408; x=1796918208; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nbYFnQ1CwTluVhg2EC7C2OC4/FBiGNBo6A2FSBQc7EU=;
        b=NHPSN8xL1upqHBkJtCgbP4ISU8+bVB9MVlu4JIk8vKl3jJ6R54xN660iJuBooxuFUH
         poC/sYxri0XeOmWZZYVPIECcr7MxBGuwWvpZsh8LMItx3luTeqSN1Rudq7rKZC9e3wGN
         puF7Q6b5+lDzGbLBC+zT5OoDV2DJsmLjzW0YiWMwCC+op/V3Ymc46CG6eFP4B3iPGDqG
         wSiBC0Kt/jqj355wM3swKKWNBdZs6454qIDIkEkzr26Is3DMNIZKfI19UFiGaJYwEHwU
         t/XpSrCZkQ3GWwJDKCzPb6VuVOS9NRWG/D5Y1haLpWwuftLCjSRHA9gNk9q/738eIIWv
         3YQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313408; x=1796918208;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nbYFnQ1CwTluVhg2EC7C2OC4/FBiGNBo6A2FSBQc7EU=;
        b=pgYXfIWnyGdZhaFBoYDR7/6JqNIo6RFepTr6R5nJgU2tVuwOZoBMIyqcZjEUnaCY1w
         PYs6+D5pTQlqUwlU8FLUg+WUmBVwckobpqjDvkTH8ZqUg3qmVs5UWHv6G3XgdWXmCPsa
         7ihK+DU9x3/As49axz4tWzfAmtPP8FaoBEKxS5HoAnVpFj4NkYkXubjRhlK5E3PuLLMs
         NSPLeCd/G0YtAbh4HnaOVOOVbRrFO3sMf1hGfc2v1GFEr3+wUOa3Hcc2J6Xl0cr1so68
         zGB9FupiuESIS16rsBsKEo1BMlVVlp4UjxvoHVEkvrHX3Xq1HbuFsAcVofTSwzKvwKTW
         A1XQ==
X-Forwarded-Encrypted: i=1; AL+hErFcGP/Mf6f5VZfzi1uO7EFtCuit5pKYu1tRd4rAmM36rjVJwYW3sh13A2wxKS8ufXdBxe9+N1A4ALzG6zYSiA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Yp/QFshpDb90U+RJb43rywpOijV86Hs6TEpRY8n1K+cSkWDef
	D4ZD+5i7eT1nEeqqrdDsds+gM2ZcNxjod8xKeDhyCLyLpxq/UjAP/Y8IslWoBrTgpneiPQQeKKG
	/OU2IwUm9ouXTUtAfVVrEzj4oNQ2aTn4=
X-Gm-Gg: AZFdTZdbLGxDKjOneZR3lUO6atOF8YMvHRGrLGtit8LdExYSN8Dey9OBzT2sx4SQWQo
	31o3dOwd6AzSb5I3NB1p3hgaEUZ0jOZwH9Mlv4QqrziF/TOvfSrob4BjdrO+laKW1puxIjIzKz9
	cALB/PzYk4dT6n5wUSMjP0FfiXRK38zvWbC0scsuT7kHnL/HVi5C2RuYr+leJ3fZdfXndyrfuvm
	++l02IZ2zJ0GsChpI2gApiQzNlZB8cKnRb2UKJqXcW/xhRyMMbr292qfrt2ud8Iub3R4kULFiO3
	axOMmkUxZpWrb1rhCBZ1zb+HDNpnQBAUY/hdC9ANEPjHr1akxH+aCxbJkBpOylHqfRsmGj8U9VD
	2SMM2o/p4SVjwMvEBaVDPsRbe6ITa/GI6te5+EaAaFn6rrlGiUKxXQEVPiKWeCoM5UAl9C6i+nY
	wqAV2jgsQRzGDicsfRf6uTkiJhnTA5eTaqnt2v74EAm7fvXo+U1qMG
X-Received: by 2002:a05:6870:1764:b0:485:d31b:775b with SMTP id
 586e51a60fabf-4bc835713c1mr39158218fac.25.1796313407836; Thu, 03 Dec 2026
 07:56:47 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203050057.1768294-1-hjf3108@gmail.com> <20261203153322.41139-1-luka.gejak@linux.dev>
In-Reply-To: <20261203153322.41139-1-luka.gejak@linux.dev>
From: Jie Feng <hjf3108@gmail.com>
Date: Thu, 3 Dec 2026 23:56:11 +0800
X-Gm-Features: Aa3M54rRfr4EOBsrbUQ5fCN7e_JFXvvAjHPX-d9RGjRG_2QrFFsDiQvs2HhIIYM
Message-ID: <CABOQOSWYc5Qx3w8Urzn16OCe0E0QioY31t0Z0FizU6j2aoNj+A@mail.gmail.com>
Subject: Re: [PATCH RFT] wifi: rtw88: usb: use a threaded NAPI and GRO for RX
To: Luka Gejak <luka.gejak@linux.dev>
Cc: pkshih@realtek.com, linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Luka,

On Thu, 3 Dec 2026 at 23:33, Luka Gejak <luka.gejak@linux.dev> wrote:
>
> Hi Jie Feng,
>
> Thanks for posting this. Two comments below.
>
> On December 3, 2026 1:00:56 PM GMT+08:00, Ho Jie Feng
> <hjf3108@gmail.com> wrote:
>
> [ ... ]
>
> > +     while (done < budget) {
> >               rx_skb = skb_dequeue(&rtwusb->rx_queue);
> >               if (!rx_skb)
> >                       break;
> >
> > +             done++;
>
> As far as I can see, done counts completed URBs. With USB RX aggregation
> enabled, the inner loop can pass several packets to mac80211 for each
> increment, so one poll can process more packets than its budget allows.
>
> Could the poll count packets here and resume a partially processed URB
> on the next call?
Yeah this is a known bug. However, making it count packets here will
make the patch more complicated, so I used this instead.
This patch is mainly to let people test the RX speed with and without GRO.

> [ ... ]
>
> >                               rtw_rx_stats(rtwdev, pkt_stat.vif, skb);
> >                               memcpy(skb->cb, &rx_status, sizeof(rx_status));
> > -                             ieee80211_rx_irqsafe(rtwdev->hw, skb);
> > +                             ieee80211_rx_napi(rtwdev->hw, NULL, skb, napi);
>
> I think this can change the order of RX and TX status in AP mode.
> rtw_tx_report_tx_status() still queues the status for a power save poll
> response through ieee80211_tx_status_irqsafe(). Before this change, a
> later RX frame went behind that status in the same mac80211 queue.
>
> The next power save poll can now reach ieee80211_sta_pspoll() with that
> status still pending. If WLAN_STA_SP is still set, mac80211 ignores the
> poll. Could we preserve that ordering when moving RX to NAPI?
That would be a bigger change, possibly to move both TX and RX status
handling into the napi thread and put both in a queue.

Another problem with GRO is that it can reduce speed for forwarding,
such as the common case in AP mode. Possibly fraglist GRO can help
here.
https://lore.kernel.org/all/20240423094117.93206-1-nbd@nbd.name/

> Best regards,
> Luka Gejak

Best regards,
Jie Feng
