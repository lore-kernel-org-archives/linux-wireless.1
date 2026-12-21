Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845389;
	b=2bPExcYXywGuQJ2EoXQUs6h3m2+8UmJ1Lqq+/hVlbfmRVpt6mR+VR2x6C5nhvLboz+Lo
	 Pv9thkuWBT6lg8broijOumkKHE1SUEmTHBEiSK4q1b5IPgVM9SCp788s4UANSC2UsprxR
	 z1z6mgQwV8PBxvohygEMukZDIV5QNC6VEoAucVXA6J4T9jCjEAh2pz257mh77AMisN5gR
	 UeLmEKvi5VGI9T4EU6oiCQQaS55n9OXxuAZS5HMNeeW8U7eigzrPLmBByXvhnTFpbF3BT
	 QPsqykKTajQAgGkCbVFkMYD0IkQeyB0WzVpyfIui5SIRg0he6B1Mk1h9kh4MFv0rXqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845389;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=W/5pKLQxvlvngaDvXyhWmHXrOXFUQVu7Ix7/2IFCCKc=;
	b=zIXRL92N81EIZUjOM6c0Q/McE7dl/BCI42DWdEaq84kGrsBY/o0f8pLjipgbb34Z170G
	 Nn39r48bgqSy2wSB4/cl+eXLSIHFX3ZQY8k0ra1mBHH/q8mRRiMrO2R4redr0Gf7p00bo
	 A2kalgPpB4gIwha95rT8d6Xp6sEyN1eZi8tOC7dYoh0DnPKlVBFn55B5+lTkXtmqiA5uo
	 FjF+E0Bcv9yAz/vsLhEouT8wV5rzlps3BWbpIhUT7paF7/gTr0OLRgJdxKKPEY8VMV9fo
	 sbyUEkBsnKMYPczWMb9WxjWJxjNYKtbFHnrF34G/kfw6O/FgUro1wmwk/MEhRp08FLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fdomgss8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C2D5606A338
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 09:29:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fdomgss8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A0EF1F000DD
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 09:29:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797845389;
	bh=W/5pKLQxvlvngaDvXyhWmHXrOXFUQVu7Ix7/2IFCCKc=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=Fdomgss8jB23lFAEwJ/51zBpTv9vKBSl695nfk4vDHBt04JRElEt37nSwrHJdH4A5
	 JPCgpLtzeaLm6ImQF68IfkuRdi67uKU/JyhhVjFz6k7VDz6dnbFzMFu9Is0tLl0EGO
	 ms5MQ9hmBuDHBZS+gfsSH371i0I3t+hrl57Pt0vmoLQfaTqVBMQYzMKrFwmGZF5s5q
	 43wSWZF6YhypHQxnbbDJtYlgNwqx/rQC//HZLfy5H2RX6uS0yEp7OgYXsRAGnrrN+q
	 ra8UCOJJPi3UbCuq4qRN3y1T7//T0b/JuOIZUthIxsIq8XWT1aWywcmYFNSHXxpJjF
	 W6EGjMHKOgyWA==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3be058bbc73so14167241fa.1
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 01:29:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFElueIl5zou4OTJlEoXexdxNwdiyuNMbQZURRZOEhNvqHu1JYCsk6rhsQD0RIevu1frhuMDw2JQlT83xafNQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ2cpGV0NMdxcnvCMK6fpWqQT6VOeMPimThvTdA8V8bGuyuTPK
	Y7tyqn2njNb+L6rKKMAGgM5vJLASAkwvfz4TArsIAtggzMJi8/qj5zEsYwCbGLhi/B82VqFnkYj
	MrWaXoonTKp4m0pfQ4UUFJyu7KA3HraU=
X-Received: by 2002:a2e:9a16:0:b0:3b4:9bfd:b702 with SMTP id
 38308e7fff4ca-3be727149b9mr14852981fa.7.1797845387785; Mon, 21 Dec 2026
 01:29:47 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214074916.1544409-1-wens@kernel.org>
In-Reply-To: <20261214074916.1544409-1-wens@kernel.org>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Mon, 21 Dec 2026 17:29:34 +0800
X-Gmail-Original-Message-ID: <CAGb2v65W9OQYpNoe+ZneiGS80ZDv897=svKWRmQ6p9NKLYCR8w@mail.gmail.com>
X-Gm-Features: Aa3M54ospKSQZjIOa5h_2W6TDJqiKPVyO_19gC0kzPZvEwcagjuDwUREWjevgNc
Message-ID: <CAGb2v65W9OQYpNoe+ZneiGS80ZDv897=svKWRmQ6p9NKLYCR8w@mail.gmail.com>
Subject: Re: [PATCH] wireless-regdb: Add ETSI as the DFS region for India (IN)
To: wireless-regdb@lists.infradead.org
Cc: Ankit Dange <ankitdange37@gmail.com>, Ping-Ke Shih <pkshih@realtek.com>, 
	linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 3:49=E2=80=AFPM Chen-Yu Tsai <wens@kernel.org> wrot=
e:
>
> TEC MTCTE Essential Requirements & TEC 38020 (Wi-Fi Access Points) design=
ate
> ETSI EN-301-893 (Clause 4.2.6 DFS) as India's primary 5 GHz RLAN/DFS
> conformance standard.

This should say:

TEC MTCTE Annexures to Essential Requirements (TEC/TC/DD/TCP-222/2.26,
Annexure-G3 item G3.2) specify ETSI EN 301 893 (or FCC CFR 47 Part 15.407)
for 5 GHz RLAN/WLAN radio conformance.

> Set ETSI as the DFS region for India.

Set ETSI ... since it is the first option.

> Also update the links to the reference material.
>
> Reported-by: Ankit Dange <ankitdange37@gmail.com>
> Link: https://lore.kernel.org/wireless-regdb/cab32383bff0af2e4b31a86422d2=
0d71.ankitdange37@gmail.com/
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
> ---
>  db.txt | 10 +++++++---
>  1 file changed, 7 insertions(+), 3 deletions(-)
>
> diff --git a/db.txt b/db.txt
> index 1116f4b..bdadf46 100644
> --- a/db.txt
> +++ b/db.txt
> @@ -1035,9 +1035,13 @@ country IM: DFS-ETSI
>         (5945 - 6425 @ 320), (23), NO-OUTDOOR
>
>  # Source:
> -# https://dot.gov.in/spectrummanagement/delicensing-24-24835-ghz-band-gs=
r-45-e-5150-5350-ghz-gsr-46-e-and-5725-5875-ghz
> -# https://dot.gov.in/spectrummanagement/license-exemption-5-ghz-gsr-1048=
e-dated-22102018
> -country IN:
> +# WPC Compendium of Subordinate Legislations (2.4 GHz, 5 GHz)
> +# https://www.dot.gov.in/static/uploads/2025/07/84f33f09e137fa81930f44bc=
d5f2d238.pdf
> +# G.S.R. 47(E) (Lower 6 GHz, Jan 2026):

And will drop the trailing colon.

> +# https://www.dot.gov.in/static/uploads/2026/02/88f0ac8c74eb6f6907934d17=
d0015ab5.pdf
> +# TEC MTCTE Annexures to Essential Requirements (TEC/TC/DD/TCP-222/2.26,=
 Dec 2024)
> +# https://www.tec.gov.in/pdf/ERs/downloadDocument_Annexures_to_ER-Dec202=
4.pdf
> +country IN: DFS-ETSI
>         (2402 - 2482 @ 40), (30)
>         (5150 - 5250 @ 80), (30)
>         (5250 - 5350 @ 80), (24), DFS
> --
> 2.53.0
>
