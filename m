Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797588841;
	b=L3pQAfxw4kW5FBp8rMO7PRyWrslzEa+OlpcTmq+A/J2IBPAo7Y5PDgCffxyfxk+xi8hl
	 vWzDqrgt3v60aW9gBaeA3qBC0qgz6jS+YvUkNUMO7sC773/C00f2m0UvOzkPw2y0WmCE4
	 763dO1gO7AGhSZou5wJsvU2vnfVKcSbOtr4Pl1JYpc1HXN8HT11txQifYnFh6gDKdONYC
	 p9dWyP6o1EvqoVhaoiaoA6xBpvDm5rh00PMUgLuMBKhxPwiz+24goEopX7ymR/4jquzuk
	 dp4wwOnkFJ75p+zM4tdXE62tEIGgY0/9li4apVE2Fx4C4GnjUPBxNgFG+/Bc1tPWW9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oHDHqq1TE15JBFemlqeB6ttB82v6YhRDBLHk1nbPrW8=;
	b=Af3AISURTPFbiIb9FYALXiaZKBQ5zJzVQJcBG0PRhvZLKxI7xvKzrQsKYH+R3SEUf80B
	 +I8XHPNGwP6YgKSqvxGXEbQd87PUGCr6Z54cQ9NYCYOmp2YHznqrGVUjFufqCYQmAcX7c
	 NPnwsprQW/gz+1DixQqcnNMrAEzr8eh3T8Mb78Y7QRyq6PEYPPgYlUyfqSOxoqkr506Mz
	 cKDZozZ9So1dZUl3a547mhqRg5fx+xnBRM/nlLtV2/s3UjIg6nwTmlx7P/E6EIvAAlHdx
	 fQyq32Myg8c9asFxzyv2ZBs/b6Logp0RAjXhBBiLLjFqT8PPkaJodJt673BgLoHNulA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="a/jAOOd8";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40CF6606A32E
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 10:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40CF6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a/jAOOd8
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94b03f9ec90so27666285a.0
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 02:14:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797588840; cv=none;
        d=google.com; s=arc-20260327;
        b=NAl70wRHVYXIYd3njBxAy+6AhXmWYV1o27Tkoa+mXI32zlPBktY1Mjq0pCpLQyf3p8
         mH4/EhRQ5IES43qlFKQ25+mEvCSH5iFS2SwGVoMc2O68Mvl+gsr6c9r0bbiuTjmPfjur
         KIdC4ln33rY11y1bjiNdfG6BGMejkTsrlgi12ppFYxg/fuRwj5aPSXlymVT//ZSHw9i8
         BVidGyV+ZC04rNzU8a9gNd6vfO3e+vf2Eh8yFyMvgKyso4eVOTWeLjf+tmRD/Ov86NSA
         fYTatGg8jOHVsPVQfdAndo+rl6l8sjlPKq1nGPs+Ie/dgXIajUhFt548th88tu3lFrVM
         gsJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oHDHqq1TE15JBFemlqeB6ttB82v6YhRDBLHk1nbPrW8=;
        fh=TprNKUn6HSaa6L5/Y1vhuNCSct1jUOaqL6Z7DJEDA+o=;
        b=lBow3f36+QHEaNOez3jdfD3BuO65E6uUgsqvb8WINgm/5gpVvEl9u/lATl60Tsw0cj
         zeHWikMDFp4JKA61XBGRE94B9br9FUmaay6KaHZqwN3xJSE0RUoWI8GOIUiXU7ZKr6HP
         HCApPQ4mEgfGRRonHTNOO71FqU6U1X+V7lZ8cLlc9LKIyfvpyfDlSbWXeLH7pfRfmuNz
         0PVf2VBwY+OIdHT1J9Y+o+YiV3f2Otid9XVz09CfQmYtR2uYx9PFt47xWzhOlRJsW+fF
         Xkl6zf78GDFLrnkNqqZr4VDHrMabu8CveL4HS1ohbI6YsfFLk4mRBens6RmwpUlQ8h4+
         a5ig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588840; x=1798193640; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oHDHqq1TE15JBFemlqeB6ttB82v6YhRDBLHk1nbPrW8=;
        b=a/jAOOd8pm3bCyShzBc7xPxDJCqTsP12qI526JdCdUP4I+5d28wbyhXUiOXLU/y1SP
         OGCa3SouNa0vXrAO8nU5zkjD/3qtsqaBEJyjx78+N46NBOmrJ3usOSNBKnGiAA4uYBs8
         /dRN3sP21KhayXNHJ3PUvRTnqBVp+BNoZQ3iDmbrcpraKe6eKXCf8LjkMt/E0s5NiVwm
         ey2x2FLXP9Lr0YSr2ePcv4wCH9Zisa2jDLL9wKYYuPm8mG1EMkBNEgr1QMViFvhxo0AQ
         JaqCMrf73hLcZ21IvG9fEINqPviP9Q+8dZW3NBavtFIz1kRxmCedeJ0McaBSmLvbEdd0
         aLTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588840; x=1798193640;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oHDHqq1TE15JBFemlqeB6ttB82v6YhRDBLHk1nbPrW8=;
        b=fF2SdQV/47dCJcehUm+QmbBFB6EDUffgT6P/WQTp327zBkVDu2YHsud/05wX5EeBpW
         Zyo2j9gDmsS+LPla2l/bX91Fu+Fs1uejwCbS1iu0iEn+5oVRKbJSScvtTWTb2nHFGfOs
         LCs0s6BttT2lNYYx/oaHf+M3z9vlvAVPLQonUDNIBL4vB1qrMOjq5B/HzC/EUtBZlU1T
         JEjKP5E53QCPoUxU7R5sZ6HibBw7tul1bCrwfDNq6N6xwORQw5vZ61/NeoF4/rUUHra3
         QKGBp09HNd288xbvn3fkxcxPz59oPuoAqYSATpaSBB1j8Y516KvQZhwXlyms3ON9Q2EW
         LUSQ==
X-Forwarded-Encrypted: i=1; AL+hErHeLqgGGkDdjpvPJ2gBjx4BW4ZkLtniOoofUanjDVYA0/QlXaGlkJvaaHHEqo8FB6RQkSm/WQkMlB7ioeudHA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFF3Th2EOC2sgpH4Wj/1h0ZrY0QmdVQ1W4/dnYnh8w5JgKr3BBC
	VoIZXYTmPedJXo9LfZQmVu0O6SyYZnyCwz6dktTnndQK4Qen7xvy3Lp+XqRey8BelaQ9Mf3Z/Dd
	SInEJSyEaAZXikKvHqWjJgzsytkFnzPc=
X-Gm-Gg: AZFdTZfSfGpGxGdFLAV9ydpE/LytOEgP516iRnOj4Wrnr+ZM9JrooMIIj2G3FPN/g3z
	TuUuvWU3zggiTwwUzd6OyfvpB9pkkuHf7Dhe/R0cnZ/W0UZK7XEQYgghbmbafv5syPTO1mbK211
	b1unHB4Ws7m9rN6oul/duE+i26CtHXXSAwqfUZ2bijIYTqlQajBX5Vo1m3IL7zW20fMrGRkN4NU
	h+NadlopwiG/6WA06Djh6HW8ozw022iENgMr7oo7u0WPK+rRcwIaIsyUI+jyXZNpi5t4Xjm19aa
	57IGofxop0UuqNnC6NUocZBAm/vp+u4WEFpqXxZV8Ldxf/sHOAKJosBAVzOeIha9iD8f1OiqWTs
	URcPBlfrwNpU+64P03AmZBkJLR4CyZZ8cOVFFftMlLCYVysy98rwUYK99
X-Received: by 2002:a05:622a:95b:20b0:560:56cf:4921 with SMTP id
 d75a77b69052e-56056cf4bbcmr64793871cf.4.1797588839295; Fri, 18 Dec 2026
 02:13:59 -0800 (PST)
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
 <0bf9e0f987e04234a21c628c3b108bb3@realtek.com>
In-Reply-To: <0bf9e0f987e04234a21c628c3b108bb3@realtek.com>
From: Mayank Raut <msingh2127@gmail.com>
Date: Fri, 18 Dec 2026 15:43:49 +0530
X-Gm-Features: Aa3M54oqmPG6FoY6V1672AosWLyOLEeBT-mqbpd4QUp3b0KjDKqGQcbxekF5axY
Message-ID: <CAEsGsF=4KTRR8pk54g5b0c7ygBRn54TuP+tDuff3ZLvcgBtaqA@mail.gmail.com>
Subject: Re: [PATCH] wifi: rtw88: listen to every beacon in LPS without
 firmware beacon filter
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>, 
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ping-Ke,

> Did you just power off and on with iw without newly connecting?

Yes, I toggled power save with iw on the same association. I didn't
disconnect and reconnect between measurements.

I'll repeat the test with power save disabled before associating and
verify that it stays off after connecting. I'll compare that with
turning power save off again on the same connection after enabling it.

If I can reproduce the shortfall, I'll try triggering RF calibration
locally without reconnecting and compare the counts before and after.
Is there a particular calibration you'd suggest trying first?

Thanks,
Mayank Raut

On Fri, Dec 18, 2026 at 2:43=E2=80=AFPM Ping-Ke Shih <pkshih@realtek.com> w=
rote:
>
> Mayank Raut <msingh2127@gmail.com> wrote:
> > Hi Ping-Ke,
> >
> > Thanks. I'll move the change into the RTL8822E series and limit it
> > to that chip.
> >
> > With power save disabled, I didn't consistently see every beacon.
> > I alternated power save off and on with iw on the RTL8822ES and
> > measured the change in "beacon rx" from iw station dump over 60 s
> > each time. The AP was on 5745 MHz with a beacon interval of 100 TU
> > and DTIM period 2, so I'd expect about 586 beacons per window.
> >
> >                        PS off    PS on
> >   Round 1                 586      374
>
> The PS off of first round is expected.
>
> >   Round 2                 464      369
>
> Did you just power off and on with iw without newly connecting?
> If you reconnect to AP with PS off initially, the count may be
> expected.
>
> As the results, I'd guess you may do RF calibration again (need local
> modification) to see if RF performance can become normal.
>
> Ping-Ke
>
