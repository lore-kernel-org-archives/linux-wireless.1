Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797846220;
	b=KllL5lgqeML+tsJ3255zj/IHao9yAfpGIF/ff/HgK+XF0DJeRydFjbmwMRoAayZH4L4I
	 c09wy3Q2ZF+S86F4SUgJ9bovMG4ivGWYASLjwALS+KCpPDx57Kgls9y3kiRZqLnUQHEX1
	 ciXlcLg1QkujUGgPa7m9Xrwv/ySGFmUC3tQizBjgylteZxVa1Bvq9Bl7tFXMskhj+HqCf
	 716mygh82ZTzPEKYBkHs56OncRimOVtFn3e40/QagqWODQgDPLIC2Hy+tIf9H0GfpiJ1m
	 BQDmDoGabteM2sJkmF9Z3DhtEDnWadJHYwAYvsEJN3+RXLhsf0ccIb/lIzIAnrwiiHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1JE34s2GJE6EuZHEZ2KaeI14Ss15NYssNhUuYZ5vwac=;
	b=HEAwbFvTZ44iRyo0AM7174wEo5J9ntiPl8TokFRPcTb/pnpkaJlpvN2p5lR3lbAYxcqi
	 QW3Lwa3sczlkZS93SKbHXClG9oTi06+xFKDuktZNHXhEKzDoktDhaQ1k9HJre4ctw0HJc
	 fc2az68OxnLgDSnRdHb2fNY2LQK23FBvS7UF8mwkPmo+M/etP577t71ZNTeEF7uhlMvSS
	 /jM5wixOOHsgRo6EYjgk6Rx2b82vnO8Bmvi00ulS2qsXj34J7OmbW8QaZKUTkqckPLoBx
	 WJzyGTwQ9tPfj216DEiuml5OhSAQixdktiiiFI/NKUW0t08s7lZ6qvdRXQ8auOe9Xmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ClCHy5Rb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 938F1606A332
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 09:43:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 938F1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ClCHy5Rb
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso4538473a12.1
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 01:43:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797846218; cv=none;
        d=google.com; s=arc-20260327;
        b=H47KKlu1L3vAu1n3zqts1RhkcHzWyQTe+Xdc+3AwKJqYY94c8tKt0FIHOFwUwTPwof
         MIb0jLQ+x75sP5lYKAPKYIrHPKcEBMKT2Uh6ggdWwTcbEHSLHiyq2UFIVmNMDXOqVoyr
         PeQfMtu2nbt72+Ho3n2uny+CMganoDPs54s35ztSRt5qwbTOX8GfBX+TB6HGGIJYfJP/
         WHzWp729JGzO3i7LVlT3/H/XX1rC8OQvK1InHIJzWR3YuYi08tTCPsCvfJHGz6EIkWmz
         QeSa80ocQSN8+kqRYi5YtGtnpM3m6SRHwpkUIChU2yaXRd5lId60fGkQpndJzfZ1Cz1x
         p4/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1JE34s2GJE6EuZHEZ2KaeI14Ss15NYssNhUuYZ5vwac=;
        fh=dbqgd/dpp9rwxDfhVrnQS4nPVEw8uezRdNBZ0OGadq8=;
        b=Ze1vMgC2BYFZvXjosxgS93vNqjEjTUmyKrYLHRzPp5iZOdakhvs3ajVDpgl+5scL09
         CMAaiuRrg54RTeqfX4KpZP7qeCPEXDVGJ6fcs71gtWqtQWeP3wL/cK9VmZtIWtyIIzlo
         MggDM+ZC0cfHggSrX5NgAOB0TjLue6JHKqwi0V3tsLEDo0qUpxKfg4IrbZ6t6oWsF7ID
         POyex6PnFEu+4dC7Fo1QI3gq4VfOu87WDKtj027cQwK3+tHC23udB08vPyHIJ/ReGnrh
         ZBbirsV17u9Jxspn/3A707EVFKd68XSehlZvTN1/fDn2UVK6ObSIC3UKp6CXlyMOtalZ
         VTmA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797846218; x=1798451018; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1JE34s2GJE6EuZHEZ2KaeI14Ss15NYssNhUuYZ5vwac=;
        b=ClCHy5RbkMXRBnK8Z8Mh1+4VMXcwA1xX7el9TJnH2k4OU0tURa7P19t5+eRd1F2lKi
         peEwVp3gnYQYDC5MAVtpzb6nmjmmh1O0QOje2V+zeXdpqT7j63s3zXdr609FOCvwJ/a+
         Vx0xIw+2EEXJf8cs47yXJdfOHriynONFzKrWDUgtyvpgGm1D0HgVRFbh96LP6Sx+hYsl
         LpqrAK4eO+MmIjQgRt4TgXJAlJICd4U4JRVA8ohhz0ePhpmvQKvVvlXbHmRbCRg8Lspw
         GhFeaRNPT1gtseLJaeAkPWi1vpuH3tf7CUS5qyp1zkwCcr0j/unKfRUFvJhbBF15Zw0T
         nyqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846218; x=1798451018;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1JE34s2GJE6EuZHEZ2KaeI14Ss15NYssNhUuYZ5vwac=;
        b=12sCjiQw09YNYHjBQDimWPeOGUrGBEdPVnZpmSswkvcsNZ+ZqviPAlMfoC89cIPUY3
         b0u8rqPOeGue/KwSYLotDTFfs6I0yIXypZFM4uMlCX1mE78OmGWztvEmAf198VSJH4Hk
         HM7OjX3o1e7WSucENyGq8PrF62Db983Bnea3BJSXTWoPpAW1VZii/OinbVtJqIQd+f+4
         qfUVER2nPLU6iHn+VdkQe8S84dAUnovlRO/ApPhmPwwmkEs/WeD/2LpYOb0/cjTtEaxX
         fy+PKEDceAeQXzCGGCHu1HF44iHpOe1HFXM3DpXWdktfM24Uayrnq4HZ4XG28yv+CHE+
         9UNg==
X-Forwarded-Encrypted: i=1; AL+hErG8TCikqzaccCJgUj42ybcC/khiKChkE7IAcOw1zjgs4aYRhxPx95bNKF8jsn1PsIv/D2j69B7jgLs0qHzMoA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGeXPBgjSGD5H7XbqkUhKApBNT4iPwoevyouMvLcSYoOeASkVHi
	0gRXy5MxpF/uUQaM2N8cY8jCiEqZpxDmTsUlVF0iVjDFhUGx9SmpkYeLU8Q3ZnQBgD6cU98oidY
	DebJ4qnuOPq223YJhsWUTzvia+CDcVGo=
X-Gm-Gg: AZFdTZdt1lselPE96n6lioCE4Hgg8WT9gJ+gTKYSVBUmoQ7TqO4SNaf3kiBLuuK6MKX
	5SdBSGornRPKQQzhSfjYRh73RnIJSTfSrthlY6B1aWsD3mYAvHETpY5rYWLjM/1PFolnIuVfNk1
	Uc+BYZia3iKJpTJE+z6VXFmqIZGE/MFgDphbFtS2TTiBZYtLnIOgF58P+S9LXODZuYixeYmT67e
	2iV3gifA2LLQQ4wq9S7yV8NN/wibr3VMN2L2mdlEL39bvkh2BtgvA3umGU+NAmH1n+j+GpW7mwC
	gV5BJ8rJelgkm36TbVnZfygvpFQrqIQrz5uQlpQPlZwMyNHQ9/dYjUcWoYUVzoMFb5/0dsAPj/k
	hqw1ExGv+bSeVAWkaRadQWOwFbUeivxSUSdw01E8pvkVKKwTNNLv6Ud0pRfJYavctoRQ2tfA4XC
	P2gZDnlD9Ez72qoXwll0w80vv5/eRq2J0Yk6gY6g3OnF9Z5oYEoeFda2or813Y4fWxn1F1RxfaW
	S83fDgEu04BNL0Yi12L05nwi7lgm2UG9A==
X-Received: by 2002:a05:6402:1f49:b0:6bb:579a:c506 with SMTP id
 4fb4d7f45d1cf-6ce613e2e95mr3667781a12.2.1797846217828; Mon, 21 Dec 2026
 01:43:37 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214074916.1544409-1-wens@kernel.org> <CAGb2v65W9OQYpNoe+ZneiGS80ZDv897=svKWRmQ6p9NKLYCR8w@mail.gmail.com>
In-Reply-To: <CAGb2v65W9OQYpNoe+ZneiGS80ZDv897=svKWRmQ6p9NKLYCR8w@mail.gmail.com>
From: Ankit Dange <ankitdange37@gmail.com>
Date: Mon, 21 Dec 2026 15:13:00 +0530
X-Gm-Features: Aa3M54qCxD8DEcSCIfyI7h8MOyqTDOWF4xaFgDQTFwQRyPk1NmVjhJrx_jFGWlk
Message-ID: <CAJ+EMqrF_Wou0RA5m5KVsyTRXNadKgQ_rNuTAXEXA_BdoPkSfQ@mail.gmail.com>
Subject: Re: [PATCH] wireless-regdb: Add ETSI as the DFS region for India (IN)
To: wens@kernel.org
Cc: wireless-regdb@lists.infradead.org, Ping-Ke Shih <pkshih@realtek.com>, 
	linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Chen-Yu,

Thank you for taking this forward and including my report in the patch.

I appreciate your help with the regulatory references and the DFS-ETSI
update for India.

I'm happy to help with testing on the MT7915 platform if needed.

Best regards,
Ankit

Thanks & Regards,
Ankit Dange


On Mon, Dec 21, 2026 at 2:59=E2=80=AFPM Chen-Yu Tsai <wens@kernel.org> wrot=
e:
>
> On Mon, Dec 14, 2026 at 3:49=E2=80=AFPM Chen-Yu Tsai <wens@kernel.org> wr=
ote:
> >
> > TEC MTCTE Essential Requirements & TEC 38020 (Wi-Fi Access Points) desi=
gnate
> > ETSI EN-301-893 (Clause 4.2.6 DFS) as India's primary 5 GHz RLAN/DFS
> > conformance standard.
>
> This should say:
>
> TEC MTCTE Annexures to Essential Requirements (TEC/TC/DD/TCP-222/2.26,
> Annexure-G3 item G3.2) specify ETSI EN 301 893 (or FCC CFR 47 Part 15.407=
)
> for 5 GHz RLAN/WLAN radio conformance.
>
> > Set ETSI as the DFS region for India.
>
> Set ETSI ... since it is the first option.
>
> > Also update the links to the reference material.
> >
> > Reported-by: Ankit Dange <ankitdange37@gmail.com>
> > Link: https://lore.kernel.org/wireless-regdb/cab32383bff0af2e4b31a86422=
d20d71.ankitdange37@gmail.com/
> > Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
> > ---
> >  db.txt | 10 +++++++---
> >  1 file changed, 7 insertions(+), 3 deletions(-)
> >
> > diff --git a/db.txt b/db.txt
> > index 1116f4b..bdadf46 100644
> > --- a/db.txt
> > +++ b/db.txt
> > @@ -1035,9 +1035,13 @@ country IM: DFS-ETSI
> >         (5945 - 6425 @ 320), (23), NO-OUTDOOR
> >
> >  # Source:
> > -# https://dot.gov.in/spectrummanagement/delicensing-24-24835-ghz-band-=
gsr-45-e-5150-5350-ghz-gsr-46-e-and-5725-5875-ghz
> > -# https://dot.gov.in/spectrummanagement/license-exemption-5-ghz-gsr-10=
48e-dated-22102018
> > -country IN:
> > +# WPC Compendium of Subordinate Legislations (2.4 GHz, 5 GHz)
> > +# https://www.dot.gov.in/static/uploads/2025/07/84f33f09e137fa81930f44=
bcd5f2d238.pdf
> > +# G.S.R. 47(E) (Lower 6 GHz, Jan 2026):
>
> And will drop the trailing colon.
>
> > +# https://www.dot.gov.in/static/uploads/2026/02/88f0ac8c74eb6f6907934d=
17d0015ab5.pdf
> > +# TEC MTCTE Annexures to Essential Requirements (TEC/TC/DD/TCP-222/2.2=
6, Dec 2024)
> > +# https://www.tec.gov.in/pdf/ERs/downloadDocument_Annexures_to_ER-Dec2=
024.pdf
> > +country IN: DFS-ETSI
> >         (2402 - 2482 @ 40), (30)
> >         (5150 - 5250 @ 80), (30)
> >         (5250 - 5350 @ 80), (24), DFS
> > --
> > 2.53.0
> >
