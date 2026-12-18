Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797582956;
	b=fmeRYkhoep97lHBCXuo0WEifrRQ+vbFkKogYrjZhemH/1lEUC0+nYsM8138mf+vM57Az
	 oSVmjg15A3Ejp5IEm2cxcdYz8z00wHe1pGRMSeaWXXtC5OraPLUMYlFiukpBdbBzG0Frc
	 fbTGcyvzCVDjKgHYnQFv6UwJflM7CNkmdhSGw6SN44iTNZHB85DVTclSx9CYudHGc/SMi
	 4lW9whPmdmNs6/j1OamFd5xxSqH7LKWXeYiKE3MoV7kMkD/yBWgj0UL5/N1RH+MWp3ng5
	 C5Zjz7u1tYEC47JZLfQ7GYzGca5xbqqotc93LkkKW3PJtZ9MQOZeUlF2z398AOZ0GXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kW0kvGCLBhr8IOLb50xuiguwTGGRpJZxrqmv9i8dy3k=;
	b=mpkG0w/YKfN/1C+num/WX44kE+y2frJ30EVFqWb+tP4kJF+sakY+W6h5iwHQAP5oPDyt
	 574YaOWl2Wlh1h/B+yp6lIeYXi0hj7E/5u5RQmUSrbg0ucsJQhlpFXP/wNr8rYC3of0w8
	 5uODM88ILHQa21WgTKk34fEm9BTMMpWQMlym+1YRU92njR6hG6Ts5FogdHLmYYK0YiZhe
	 3Nmj1fKNpZSHu5PplIQGKdhCpcINt1bI27etXCJcCBkl6+W7ML0uJbva3rr6LDJbj2vmE
	 0bKyeGj46nm2QAsw4oc9Vmcv5wqrVHDo31dvcHVC7yKqY08QhcmiOte9IGL7RZca+KQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JIDtBqRD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB16606A33C
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 08:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CB16606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JIDtBqRD
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-947821be551so10200085a.2
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 00:35:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797582955; cv=none;
        d=google.com; s=arc-20260327;
        b=lv7gtvRfjpgjZkGrO4k0shbyItVqcZevT75Csy+5g2pRRYn6OyjrHzcmDzkTICZkXR
         E55iUFTnmq6BuIQuIRzhRFjd+NHLG3ckBa5vSw7gpkoRF1OdxudNG2232AS++nIPkCT1
         mEGstGpiSZ/KltuIF2H5AMuXCCWg/ed0PMvK9CG/NiuHrUil3ltk49/V6S0RJw4VrZiv
         2JGGkYeIASoc6lf8FDp/XlYCFzeWtPFr4sGiPznRYIlOzdc7EOoMJ8ePqE4KsQWnDe3I
         EDVevqW5qyxdAVwrvrdofWdQ3E5/O/YWls5NJNH3ldkTRqdeF/OCFERco46chtb1FCcF
         F8vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kW0kvGCLBhr8IOLb50xuiguwTGGRpJZxrqmv9i8dy3k=;
        fh=t5YKX/sxJ3TARiv06q3S2O2f+/oiqpjZVN7cWRTvos8=;
        b=UZJfu1CW8uyU0Eh8JVPWrno0Q65nbknhzz3N0LMnNNMnbtwdXHsC81E/s2lj4GPnWN
         9tY01zN0rPS47W5CHFiS8+B6OQhns+eKvTehJlkGa9pWyhtNyGqbJ8ZXBShiam8ye7Ir
         2n3cdwmjOi6VQYskFzscxl/4c57d67CsN3/CesR60hzzczHGp0zO229ovnqTigKDurNW
         mbHWdtbXFQ5H/UQ1J3Eh5r9oCQ5mOsJxJrvmrw//QSkJOb5RAd9M7dVEC9jEq8BdRliR
         FWmGT83XgBRGimeSe7hwmY+YxjKAzNMNxIOnbJwdo/fPYADALjGP6lCAtG6Hse5ZBUOo
         S09g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582955; x=1798187755; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kW0kvGCLBhr8IOLb50xuiguwTGGRpJZxrqmv9i8dy3k=;
        b=JIDtBqRDvVNd+YJ6JVnz2FiaHdXsuMJJPS/BO2ZI8aYEsj9k79vR3UuiWPIF6xwxpc
         zv2MM8DGjeXW96k9COYKBKLTLPzBZAK1zUz2FBoZ92OmW2rl94/Sd+pNC6gz34Aux1sW
         eKfhHYfZy6nhZv8E3+w/29A5ZBNRiu0MJNG2buUKXWXcye3kKZZ0no7zFlf18f96r3CH
         3Z9SicPMHsiecFDDRxplKTolvKK4oT7zBWsBGA+tcPEx/POALD3QnzgH71BMyH3kV9La
         iS+FSyahT/efx759wfPWHTMHTPIYhm8Qf2Pc+jsVVzJdOVWf+mL33i1ESQfpLrk98xz2
         vJRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582955; x=1798187755;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kW0kvGCLBhr8IOLb50xuiguwTGGRpJZxrqmv9i8dy3k=;
        b=SNDD7buMDN54ABG5aHGPlQCMxpRUpvPcHMtfH95mqaZu73XUL6x88TcDFcHTz4AD+S
         0V/npc7SwGVY3XkExhfpdqDGt6M/NUtTsTB2c3FmYHC3gdR+bQtVdsPecLD3Xq7tDSHt
         U31Iq23KJrh0hOUUXDfFbXc8ct4bqxrKWiOKGODDM2cMNZXxYVI+1WhnBiCfgQvj9WoK
         BPfy8P8Vj/R6dpnos2d5l9fQI+rDtB188mefexeTNIBzxNM2hKTHJBe3XTxKn37PeamD
         3u3Em6sNJTprUXhluVIG1sirTHfWGjXuesCza1nMc2wqJfn2ybLvH8Ca6W6ojVyGSMja
         wxvg==
X-Forwarded-Encrypted: i=1; AL+hErFm9oAHeluPKV+zLHmwq5IUVfRiK2UBENlHUig2HTV8KwpxhqYp0jNjkDD8qQ9CKSgjpiaZdEGiiSgi5Z1h8w==@vger.kernel.org
X-Gm-Message-State: AB4q+uE2yaSHoMrnL+VI9UgHf3e17nIVLsvjDApZGrUPQ114IvrvybX8
	jL5DpuG9ueU5yIzWe9qF+K6OkFLw+/wuY5kcSXKkoRwTeJCabQ2YoeSHQx6K/HMNDxNwa13bUx8
	TXFsfHkn/J5Ept/eZMWr9O41Ssne3pd+29oGM0s801w==
X-Gm-Gg: AZFdTZfRHhjEq159bXykzmaJpTeDTJu3mIFqbQY8I1gxmbIbcFtqlQZVMmZJmHPkYB8
	oQr6/5FB7d59+1mduooMtz+25WgRUvW1MYRRzWfdJuL9QvXTeKMYwWjzzOcjoSewAoj/35nDtLz
	2DJ75IYWkjqJaX2/mLiaGXB6as4LfGg+2b3NEuIIm8iBNgJGrCH27VVdyNhXvYhcMrtf0VQ48yf
	+oWxhNYj5ad45H5ZT2zAWukZ8RCvMd82YUZqyPVLYKGLAV2faz3U1QzGy8NMVsPZLEYVd33suid
	dQGBAX9kAMQ9/dLhAhgFBHpy7Ji3SguQVs3V+CB3Snd6jMmHSITEyCe9sY2c0CDR5Un57kLQGti
	JAe+nXIrbhYbRHp1B1u8R7uSakoKAM9o8+ehoGWclufc4pPvmhhNtJftM
X-Received: by 2002:a05:620a:170d:b0:94c:9538:2f0d with SMTP id
 af79cd13be357-94f12f86843mr1056430685a.4.1797582955051; Fri, 18 Dec 2026
 00:35:55 -0800 (PST)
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
 <7cb3200b375c4cc79f342d7a9a7822ae@realtek.com>
In-Reply-To: <7cb3200b375c4cc79f342d7a9a7822ae@realtek.com>
From: Mayank Raut <msingh2127@gmail.com>
Date: Fri, 18 Dec 2026 14:05:43 +0530
X-Gm-Features: Aa3M54oTcjTyLnm588iEcbcDdGU5lIiO4iXeBYiqJHS7Uh8zZ8GWzX6uUstDu9Q
Message-ID: <CAEsGsFneGHawebr4m_GWK9MKNJJrNb1UKJs95gzv4dK9LbLWQg@mail.gmail.com>
Subject: Re: [PATCH] wifi: rtw88: listen to every beacon in LPS without
 firmware beacon filter
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>, 
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ping-Ke,

Thanks. I'll move the change into the RTL8822E series and limit it
to that chip.

With power save disabled, I didn't consistently see every beacon.
I alternated power save off and on with iw on the RTL8822ES and
measured the change in "beacon rx" from iw station dump over 60 s
each time. The AP was on 5745 MHz with a beacon interval of 100 TU
and DTIM period 2, so I'd expect about 586 beacons per window.

                       PS off    PS on
  Round 1                 586      374
  Round 2                 464      369

The "beacon loss" counter didn't increase in any of the four
windows. These are counts reported by mac80211. I don't have an
independent capture of the AP's beacon timing, so I can't tell
whether the AP sent beacons late or where the shortfall occurred.

Thanks,
Mayank

On Fri, Dec 18, 2026 at 8:37=E2=80=AFAM Ping-Ke Shih <pkshih@realtek.com> w=
rote:
>
> Mayank Raut <msingh2127@gmail.com> wrote:
> > Hi Luka,
> >
> > Luka Gejak wrote:
> > > As far as I can see, this also changes LPS on RTL8822BE and RTL8821CE=
.
> > > With a DTIM period above 1, it asks the radio to wake for extra beaco=
ns
> > > even on links where mac80211 already gets beacons often enough.
> > >
> > > Have you seen the same beacon loss on either of those devices? It wou=
ld
> > > help to know how the patch affects the gaps between beacons during LP=
S
> > > and idle power on a link that was already stable.
> >
> > No, I haven't. I only have the RTL8822ES (on a Jio JMSC200A), so I have
> > no data for the RTL8822BE or the RTL8821CE, and I haven't measured idle
> > power on any chip. You're right that the patch changes them without
> > evidence that they need it.
> >
> > What I measured, on the RTL8822ES only (beacon interval 100 TU, DTIM
> > period 2, idle with power save on):
> >
> >                           rlbm 1        rlbm 0
> >   beacons in 30 s         166 of 293    178 of 293
>
> If you totally disable power save, will it receive all beacons?
>
> It looks like TSF sync (TBTT) in firmware is not accurate.
>
> Can you try another AP? Or move test environment to a clearer place?
> With heavy contention, AP might not send beacon on time, and firmware
> goes into sleep when (delayed) beacon is sent.
>
> >   beacon loss in 30 s     9             0
> >   disconnects in 20 min   19            0
> >
> > So the problem is real on this chip and firmware, but nothing shows it
> > affects the others.
> >
> > Since RTL8822E support isn't upstream yet, I think the better way is to
> > drop this patch and make it a per-chip setting that only the RTL8822E
> > sets, as part of the RTL8822E series. All other chips keep rlbm 1, as
> > today.
>
> Agree with your better way. :)
>
> Ping-Ke
>
