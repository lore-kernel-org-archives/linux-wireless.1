Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846334;
	b=WR5nVRxXKueZP8otafLzd8ACbwEPgKQIxrIaAqU478McdlFxT+KQyHw8/KwPifqxMst8
	 wtl5qRh0I4SdVRJ41G8BqrpZnkSNpJi1S/iUMMHHIXxcbqI9GGt10nbgMsF9dTAN5Smh/
	 0zaOpTX1pKieJGRCyD2Cc8XGosKgLMKlOu4k5IYKwNCYH0kWjmd13tBkME5GmC8pq8Esb
	 AYuphY9ld0Sf3L9u2iP4ex0EHqTWRKTIZE33Davc5FQ+x2y4isSrBPLAX2MgIz4N4Shu/
	 wwDwZ5+awDOETig4epA6MP6ROAaSY2QD3aPXEnFHfdDOTGqW+1LEm67XOMV9/grOSgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846334;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7dii3A563mEfZXxgOGOHiDOUQ7QJBcAyQ0Uqznr3v+c=;
	b=nm7PQpBG2w+W1L+3JG5L7+y/cget9YeBCdmqos/5X683n0Pc+4EhRYIvDtjcLYYZ2tpl
	 aHW9/0zN7N5WL8xhFZ3w1d+8ZC3bFGXZ171PLmUF/eUUgbp/oHXsSrSSb8yo6oBxWZhRl
	 3Dbu1GroHSiBnDVETa3eKA/UyMlterBRzxL1qBqwhCtohzThvUnvFW5QhSvSmaJcsmupW
	 w44w2Tla/Hkj+dWljJS9KjLtVnMhL2rTUspYn2DBaaK2Gd9Sg1zge6myaNNQP/6qVyjng
	 TzdHbBfCfr8hsXCW8tHXBSCSozJVDgnzkTSx7oz0ztFR9n/6IdDbFkJmo5/TEVKz9hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBoE2S6y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD354606A332
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 09:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBoE2S6y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 718111F000DE
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 09:45:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797846334;
	bh=7dii3A563mEfZXxgOGOHiDOUQ7QJBcAyQ0Uqznr3v+c=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=FBoE2S6yl4gArcrqmKX53hvMjncm5UKk1b1OC2cN7a7aUP/RPQqqWECs27ehCr//F
	 /mjgFOzh6m/Vs36x7263ebeXigk/ahNg7Afb63QHk4ce+73mOZIlaXKebErIfag/qm
	 p/Gb6jUft5ffhxrJE487NQh0nddIjwq7LXCVKYewRHwXV6u5eMYn+hOeJui9gQfmwQ
	 pS8YtjP6GFxK5DQxa7E7PokCpo7HbOcJxi0ZqNPFv00Jn9yCDzbIKUBp4oYETrn5lt
	 cBtIaQWPfzaEm1c/PK/V7J/epIGtj4CNKFrzeUf6HEUSVlz1X8YE4MqZkttYZalOpe
	 YZi8lbRZWrAYw==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3bf6c16c956so10465081fa.2
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 01:45:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErENo2+78iQWP+ubgbLVgbfb9A3OhMksaFSQRxmiY+HtaQkoR5OSv2YU3WxtO44ZMVo28IVVIVMX0gAlesmKsw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEUKPZi/731QbvgZ55Xq8umVAo97ob7EN0nE377dDypFGsl6Oas
	xA6bApnqSb+x3Ljqb+y9+BbUx81R8wtLjoKkch+RlGajv0xED626rpk3GrjcfWczgPOwpXiHVcU
	WVv8+F1Pro9eocx6pHEy9OC5fITJk4GQ=
X-Received: by 2002:a05:651c:1a08:b0:3c0:d19e:a130 with SMTP id
 38308e7fff4ca-3c0d19ea4d0mr3660541fa.8.1797846332771; Mon, 21 Dec 2026
 01:45:32 -0800 (PST)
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
 <CAJ+EMqpS0tenb-rbMgBkD7Jt-XvOP8z468frtZJiQ6_fPvYnuw@mail.gmail.com>
In-Reply-To: <CAJ+EMqpS0tenb-rbMgBkD7Jt-XvOP8z468frtZJiQ6_fPvYnuw@mail.gmail.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Mon, 21 Dec 2026 17:45:19 +0800
X-Gmail-Original-Message-ID: <CAGb2v65=06LXcPwf27CwbXH5c7cv73z4dUDFMp7GgHaFeUwbRQ@mail.gmail.com>
X-Gm-Features: Aa3M54rXAxC3bxEzfSTX8fh8gkuEUb43YdDH7hHeBP9dloKcqSIfD_LWjd3yhag
Message-ID: <CAGb2v65=06LXcPwf27CwbXH5c7cv73z4dUDFMp7GgHaFeUwbRQ@mail.gmail.com>
Subject: Re: [PATCH] wireless-regdb: Add ETSI as the DFS region for India (IN)
To: Ankit Dange <ankitdange37@gmail.com>
Cc: wireless-regdb@lists.infradead.org, Ping-Ke Shih <pkshih@realtek.com>, 
	linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 5:39=E2=80=AFPM Ankit Dange <ankitdange37@gmail.com=
> wrote:
>
> Hi Chen-Yu,
>
> Thank you for taking this forward and for including my report in the patc=
h.
>
> I appreciate your help in clarifying the regulatory references and propos=
ing the DFS-ETSI update for India.
>
> I'm happy to help with testing and validation on the MT7915 platform if n=
eeded.

Yes, please give it a test. Honestly I'm not sure which one applies,
since India's regulations list both FCC and ETSI as references.


ChenYu

> Best regards,
> Ankit
>
>
>
> On Mon, Dec 21, 2026 at 2:59=E2=80=AFPM Chen-Yu Tsai <wens@kernel.org> wr=
ote:
>>
>> On Mon, Dec 14, 2026 at 3:49=E2=80=AFPM Chen-Yu Tsai <wens@kernel.org> w=
rote:
>> >
>> > TEC MTCTE Essential Requirements & TEC 38020 (Wi-Fi Access Points) des=
ignate
>> > ETSI EN-301-893 (Clause 4.2.6 DFS) as India's primary 5 GHz RLAN/DFS
>> > conformance standard.
>>
>> This should say:
>>
>> TEC MTCTE Annexures to Essential Requirements (TEC/TC/DD/TCP-222/2.26,
>> Annexure-G3 item G3.2) specify ETSI EN 301 893 (or FCC CFR 47 Part 15.40=
7)
>> for 5 GHz RLAN/WLAN radio conformance.
>>
>> > Set ETSI as the DFS region for India.
>>
>> Set ETSI ... since it is the first option.
>>
>> > Also update the links to the reference material.
>> >
>> > Reported-by: Ankit Dange <ankitdange37@gmail.com>
>> > Link: https://lore.kernel.org/wireless-regdb/cab32383bff0af2e4b31a8642=
2d20d71.ankitdange37@gmail.com/
>> > Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
>> > ---
>> >  db.txt | 10 +++++++---
>> >  1 file changed, 7 insertions(+), 3 deletions(-)
>> >
>> > diff --git a/db.txt b/db.txt
>> > index 1116f4b..bdadf46 100644
>> > --- a/db.txt
>> > +++ b/db.txt
>> > @@ -1035,9 +1035,13 @@ country IM: DFS-ETSI
>> >         (5945 - 6425 @ 320), (23), NO-OUTDOOR
>> >
>> >  # Source:
>> > -# https://dot.gov.in/spectrummanagement/delicensing-24-24835-ghz-band=
-gsr-45-e-5150-5350-ghz-gsr-46-e-and-5725-5875-ghz
>> > -# https://dot.gov.in/spectrummanagement/license-exemption-5-ghz-gsr-1=
048e-dated-22102018
>> > -country IN:
>> > +# WPC Compendium of Subordinate Legislations (2.4 GHz, 5 GHz)
>> > +# https://www.dot.gov.in/static/uploads/2025/07/84f33f09e137fa81930f4=
4bcd5f2d238.pdf
>> > +# G.S.R. 47(E) (Lower 6 GHz, Jan 2026):
>>
>> And will drop the trailing colon.
>>
>> > +# https://www.dot.gov.in/static/uploads/2026/02/88f0ac8c74eb6f6907934=
d17d0015ab5.pdf
>> > +# TEC MTCTE Annexures to Essential Requirements (TEC/TC/DD/TCP-222/2.=
26, Dec 2024)
>> > +# https://www.tec.gov.in/pdf/ERs/downloadDocument_Annexures_to_ER-Dec=
2024.pdf
>> > +country IN: DFS-ETSI
>> >         (2402 - 2482 @ 40), (30)
>> >         (5150 - 5250 @ 80), (30)
>> >         (5250 - 5350 @ 80), (24), DFS
>> > --
>> > 2.53.0
>> >
