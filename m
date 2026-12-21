Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797865733;
	b=5Ub2VMZTUWbLW93uBoNg3x4rYOeEIExkuSWREMW5HDtwp8vMLdPNbEjBtw4QLjWuA7hj
	 BmvYGokef2pnmUJx2/u/Iw/FnFIyYrgaCpQIqb9CUPv/dymQWwc/zwy31/IPQjHf388RZ
	 8L0JBr/24XNE/3OqzECa8f7PxgJSjiBTPBMS04iQd6LiYxgsAXEjcaVp15QNtFNeC5ni0
	 MaqKEBkiFVwFxcAGFqz5V6nFxNgUrsAw2CyNHwumh6hOCSACvG4lmCNpyYS/wNJaP+3d/
	 RCavSLk8I0iDmCtKVVT0KvaUepiEoLpn2Wocfj5iN8z1Jxk/EL2/c2I8gHOWGFkv3CA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pWo6e/Gzm2y1yjduvMr2Fdxv3jiqGhiu/hqryCjabQg=;
	b=qAum7v4Aa6wRqJf8V3K7OI6e194bbfDccYyhPHl9yOZRfeXeyFOFj1VXCFKdPGLMKUFF
	 fL88rdnucxHbU/FgcgY933pcn/ICLJxmCvUjh8p0FWg0v8nStnZIKLVmncFhlf5A1W18b
	 qZgwnCnkf1yuLVCJJp4yxpQylmlOqzTA4KylAIuK/vdzV8g32LAcx6PFbc19YtPBUgagV
	 9U+U2W6aPg3z7aq5C1ko4zTdX9tYcNUH5q7vgblaAUFilBM0myLGNPOcbPqDGRMpWuBqz
	 nWF20lVO1U38WfKyYg8T9ZrgN1lfPU/mtj2JcetBtRkvyS304N1qofhR3UGjg++NE7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jIfOSXfB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C47A606A334
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 15:08:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C47A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jIfOSXfB
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so4759620a12.0
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 07:08:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797865731; cv=none;
        d=google.com; s=arc-20260327;
        b=j5bzTJJqcyazIGYp7soXEGrLNPEkPWpjC3yANf64lO1sfqKnp2rND8GPKW0upLNtll
         zJtPQ/+Ccu9L6Iju859FPvVXKo4LVLJ7RBhjCVyufKXUg9SujqgZqawBvSds2vU7jwYB
         xetcH0Ud8T7thQx6YZ3dbW7XQ2qpuxCDEjaSwCEcgGUs72ZA3y9bpm8mRoJCgoXHngM6
         zrfSSWPM1xVeiP5VQaJmjH4VQUMwg38AWsLyX8S967DwZvYFXNwfYr84P50icVb8hg6k
         v1OauMn4u5gMhuIUaEYMGe9EHglsz7vkKiSme0EGovWWFnGcNCEjAdwfVjoMQulszsQ0
         L93w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pWo6e/Gzm2y1yjduvMr2Fdxv3jiqGhiu/hqryCjabQg=;
        fh=SA6OTJj8FF2J2TbFQXDkGTLGbKbOz5k1Ul8kIlf3a64=;
        b=IQP0Rh6tPrTeJagr0UArMc19Wfgv2hrXRHWos4VlNzlUuGTPH8jQy08kMqyV1ulXsA
         IH4U6Q1kxVfBOp6WGHxEhAYJ8ugOObyRWdusMY4ySNktY3+Y4Js6eexyMZrE5ScJ1MxE
         TucxqUlmw2IXP8iHT+TrcY8L8IbJh++sLiTo5ZD/QYPqokENQgGEa12+ZTrVZFTHThBi
         WpkUr02cQvoddqYH0xajjIWD8kaKaQKJsNsUEZoOHmJA2nRh2mDWBQ2nXD4Gh8M3qZQM
         zAeLjY1ubqJtCrJA+9PFPqc682V1m6US8l8CupuDvrJWhe/dECSLLaePVBKAHRa9jWvN
         nQrg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865731; x=1798470531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pWo6e/Gzm2y1yjduvMr2Fdxv3jiqGhiu/hqryCjabQg=;
        b=jIfOSXfBKni0U2vh7E2AGzMBxvtmY9h+RAq4dRzKmo8h89bJ5B6v37wVxFIJjZ2Lfl
         tMQGggGtGDZMvs/e9nqgjlfo66y917FYu0vxbJFRiXlyp3GyUMGomfO17V8U9Wusxsqk
         rs3alG1PsNdfpD0Po53bVuDoODHjrJkR0EPG+LLzi85kexz+yUz4Ak2nFfOr6kCYHYMk
         STCUpl6Cf0wJAcQ3IxHKRChQ3tC/0TJ511Rb2ypoUkRXY+bEKdFStzd7IvSmvGRQxejC
         6y4sq1J83YGtnJl5kOZdJsh0pVUVmhTSjs59DvAbqe9rL1EA9ECRoXm/rndjIXgH9hku
         j57w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865731; x=1798470531;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pWo6e/Gzm2y1yjduvMr2Fdxv3jiqGhiu/hqryCjabQg=;
        b=ZCSl2Uu6BLU0w2gl6pfLTqB/tMGBLvXMxzLrtl+8NUvzakDmKx+BfNhY8ViBwtSCDT
         TaToqx212r3BDO7oZodqukytUubpZ/a5Zo46uoSYJhHyhg7S6RCf67A5Yfr3vpmkNb9+
         d0DczpMG7ku6mw5OHE6NZAn1Y/GLvuuu3ZnzAxtUHd7SvkO+H3gRs8PrRpTRdz8JYLRI
         Dm0wjnzTZXOgTcQwbb8AFK0JwWT58Uwr45x8x96vLqiNYfgQRk37PPhHudBNzVJdExOM
         z8vhDBWo6mhcohzGD0NCmLivfXAIAcPV+9OJ5JPn0SiwtxvUVJky8CC9KA0OIEi63sHt
         aV6w==
X-Forwarded-Encrypted: i=1; AL+hErEqQlKWeZUZWZHT0tiSFvRkUxRIj93ql4VDCEU5649RUucbxX7GPkBMmff3FpjJu08ZC3Axb8U72QPLuM5Xxg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHg/ZdoAhWQtN+BcUnMzakebckRi4z1PaMtUPydrNGxR4De9Qov
	cYpYL0T4geaKVnIYK+K8Ax/HAnqrAt18bveNPxZD1QwolI01yvS/d5//tMM8p2bgejKsdJzonEy
	sxPZ5Y/HmKvvYM8H/q0FoxpfSKr9ehb4=
X-Gm-Gg: AZFdTZfj6F1ikrKMBxC8dqwn9jUOt+g7MxJDt3iC3HTX9sw3Ol45ovJLSFaY6qMLBR6
	3dAlpUU3H8hF5tEmO5uc+7lCJiE2YFN9ugKMWcBVjvxGpoh46G+QvlDFX4aOfpfPwEVfzZB90QI
	Fuc80s3vDXosE/fGujHLTaoBb8UBZNfEFjTBz8WCSE66j0t4lrWc5Dq5VTxSU2imDeJwsjq4htq
	9ZozHpdVxFRczTe8koj62jV5Qe9t6AfK2DtIqTjdMXfLjtNSCuM7Qudd5QcwovNWQBodudcEuWs
	qmkSRAcjXEIQy/it051DTYmE/c3mbS0Phi5Ozz/cTV77EFOFExz8VRN2iU/7QLSdIQ97m0r/qZ+
	adUL8fJWZuv/ahxwEVYb0tZm9+GjNDJwQknPuONtPl2attk/33C5Sgyll
X-Received: by 2002:a17:907:9688:b0:c33:ca5e:8ddb with SMTP id
 a640c23a62f3a-c599c6deca8mr437107466b.28.1797865731242; Mon, 21 Dec 2026
 07:08:51 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207201514.33435-1-shindeswapnil028@gmail.com>
 <42667082cd4f4d1586b99281dbc23e55@realtek.com> <20261210090036.9497-1-shindeswapnil028@gmail.com>
 <a5c90df86a504391b59afd4b803c964e@realtek.com> <179698597897.29609.2738398192824527015@gmail.com>
 <18483f46ec7440ee9fffbea3c38928f3@realtek.com>
In-Reply-To: <18483f46ec7440ee9fffbea3c38928f3@realtek.com>
From: =?UTF-8?B?6qeBU3dhcG5pbCBTaGluZGXqp4I=?= <shindeswapnil028@gmail.com>
Date: Mon, 21 Dec 2026 20:38:39 +0530
X-Gm-Features: Aa3M54rZMDqjZn4y8V6zaZ67up1batdCCC6cVoECqoKiXMg26XoeA3YFtv0m0-A
Message-ID: <CAJEWX7964kf=8JHDSONwcR_H2gWP5g0wnsFQe_SzQtGCut1jJQ@mail.gmail.com>
Subject: Re: [PATCH] wifi: rtw88: coex: improve Wi-Fi throughput and A2DP
 coexistence on RTL8723D
To: DeanKu <ku920601@realtek.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>, 
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, Kalle Valo <kvalo@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dean,

Thanks for the update and for spotting the AFH map issue. Received,
and thanks for looking into it.

Best regards,
Swapnil


On Mon, 21 Dec 2026 at 10:14, DeanKu <ku920601@realtek.com> wrote:
>
> Hi, Shinde:
>
> Found some unexpected point: AFH Map not working,
> =E8=A1=8C=E8=99=9F  150: AFH Map                                  =3D 0/ =
0/ 0/ ch-(1)
>         =E8=A1=8C=E8=99=9F  219: AFH Map                                 =
 =3D 0/ 0/ 0/ ch-(1)
>         =E8=A1=8C=E8=99=9F  288: AFH Map                                 =
 =3D 0/ 0/ 0/ ch-(1)
>         =E8=A1=8C=E8=99=9F  357: AFH Map                                 =
 =3D 0/ 0/ 0/ ch-(1)
>         =E8=A1=8C=E8=99=9F  426: AFH Map                                 =
 =3D 0/ 0/ 0/ ch-(1)
>         =E8=A1=8C=E8=99=9F  495: AFH Map                                 =
 =3D 0/ 0/ 0/ ch-(1)
>         =E8=A1=8C=E8=99=9F  564: AFH Map                                 =
 =3D 0/ 0/ 0/ ch-(1)
>         =E8=A1=8C=E8=99=9F  633: AFH Map                                 =
 =3D 0/ 0/ 0/ ch-(1)
>         =E8=A1=8C=E8=99=9F  702: AFH Map                                 =
 =3D 0/ 0/ 0/ ch-(1)
>         =E8=A1=8C=E8=99=9F  771: AFH Map                                 =
 =3D 0/ 0/ 0/ ch-(1)
>         =E8=A1=8C=E8=99=9F  840: AFH Map                                 =
 =3D 0/ 0/ 0/ ch-(1)
>         =E8=A1=8C=E8=99=9F  909: AFH Map                                 =
 =3D 0/ 0/ 0/ ch-(1)
>         =E8=A1=8C=E8=99=9F  978: AFH Map                                 =
 =3D 0/ 0/ 0/ ch-(1)
>         =E8=A1=8C=E8=99=9F 1047: AFH Map                                 =
 =3D 0/ 0/ 0/ ch-(1)
>         =E8=A1=8C=E8=99=9F 1116: AFH Map                                 =
 =3D 0/ 0/ 0/ ch-(1)
>         =E8=A1=8C=E8=99=9F 1185: AFH Map                                 =
 =3D 0/ 0/ 0/ ch-(1)
>         =E8=A1=8C=E8=99=9F 1254: AFH Map                                 =
 =3D 0/ 0/ 0/ ch-(1)
>         =E8=A1=8C=E8=99=9F 1323: AFH Map                                 =
 =3D 0/ 0/ 0/ ch-(1)
>         =E8=A1=8C=E8=99=9F 1392: AFH Map                                 =
 =3D 0/ 0/ 0/ ch-(1)
>         =E8=A1=8C=E8=99=9F 1461: AFH Map                                 =
 =3D 0/ 0/ 0/ ch-(1)
>         =E8=A1=8C=E8=99=9F 1530: AFH Map                                 =
 =3D 0/ 0/ 0/ ch-(1)
>         =E8=A1=8C=E8=99=9F 1599: AFH Map                                 =
 =3D 0/ 0/ 0/ ch-(1)
>         =E8=A1=8C=E8=99=9F 1668: AFH Map                                 =
 =3D 0/ 0/ 0/ ch-(1)
>         =E8=A1=8C=E8=99=9F 1737: AFH Map                                 =
 =3D 0/ 0/ 0/ ch-(1)
>         =E8=A1=8C=E8=99=9F 1806: AFH Map                                 =
 =3D 0/ 0/ 0/ ch-(1)
>         =E8=A1=8C=E8=99=9F 1875: AFH Map                                 =
 =3D 0/ 0/ 0/ ch-(1)
>         =E8=A1=8C=E8=99=9F 1944: AFH Map                                 =
 =3D 0/ 0/ 0/ ch-(1)
>         =E8=A1=8C=E8=99=9F 2013: AFH Map                                 =
 =3D 0/ 0/ 0/ ch-(1)
>         =E8=A1=8C=E8=99=9F 2082: AFH Map                                 =
 =3D 0/ 0/ 0/ ch-(1)
>         =E8=A1=8C=E8=99=9F 2151: AFH Map                                 =
 =3D 0/ 0/ 0/ ch-(1)
>
> We are planning to fix the issue, maybe it will help to solve the issue y=
ou faced.
> Thanks.
>
> Best regards,
> Dean
>
> -----Original Message-----
> From: Swapnil Shinde <shindeswapnil028@gmail.com>
> Sent: Friday, December 11, 2026 6:46 PM
> To: Ping-Ke Shih <pkshih@realtek.com>; DeanKu <ku920601@realtek.com>
> Cc: linux-wireless@vger.kernel.org; Kalle Valo <kvalo@kernel.org>
> Subject: Re: [PATCH] wifi: rtw88: coex: improve Wi-Fi throughput and A2DP=
 coexistence on RTL8723D
>
>
> External mail : This email originated from outside the organization. Do n=
ot reply, click links, or open attachments unless you recognize the sender =
and know the content is safe.
>
>
>
> Hi DeanKu, Ping-Ke,
>
> Thanks for looking into this. Here are the answers to your questions alon=
g with stock rtw88 captures using dump_btc-rtw88.sh:
>
> 1. Platform:
>    - HP Laptop 15 with RTL8723DE (10ec:d723 / 0bda:b009)
>    - OS: Omarchy (Arch-based, kernel 7.3.6-17-omarchy, x86_64)
>
> 2. A2DP devices tested (three different devices, all on stock rtw88_core)=
:
>    - OnePlus Nord Buds 3r (TWS earbuds)
>    - Realme Buds Air 7 (TWS earbuds)
>    - boAt Stone 650 (Bluetooth speaker)
>
> 3. Background inquiry check:
>    - Bluetooth settings / scan UI was closed during all three runs.
>    - Kernel logs (with debug_mask |=3D 0x40) show 0 inquiry/page events
>      across all three captures.
>
> 4. Capture timeline (attached in rtl8723de_stock_btc_logs.tar.gz):
>    - OnePlus Nord Buds 3r (65s total):
>      * 15:34:30 - 15:34:50: Connected, audio paused (conn-idle) ->
>        stays in TDMA 61 30 03 11 11 (case-3) / Table 10 instead of PTA-on=
ly.
>      * 15:34:52 - 15:35:34: YouTube stream + ISO download (~2.0-2.5 MB/s)=
 ->
>        switches to 51 08 03 10 55/54 (case-14/13, no PS-Null).
>    - Realme Buds Air 7 (46s total):
>      * 15:50:22 - 15:50:42: Connected, audio paused (conn-idle) ->
>        stays in TDMA 61 30 03 11 11 (case-3) / Table 10.
>      * 15:50:44 - 15:51:02: YouTube stream + ISO download (~2.5 MB/s) ->
>        switches to 51 08 03 10 55/54 (case-14/13, no PS-Null).
>    - boAt Stone 650 speaker (46s total):
>      * 15:57:50 - 15:58:11: Connected, audio paused (conn-idle) ->
>        stays in TDMA 61 30 03 11 11 (case-3) / Table 10.
>      * 15:58:13 - 15:58:35: YouTube stream + ISO download ->
>        switches to 51 08 03 10 55/54 (case-14/13, no PS-Null), with RX ra=
te
>        dropping briefly to CCK_1M (15:58:21) even at -38 dBm RSSI.
>
> In these short ~45-65s runs there were no firmware TX report timeouts yet=
 (those appear over longer sustained playback/download sessions), while bot=
h the conn-idle TDMA lock-in and the 0x51 (no PS-Null) A2DP selection repro=
duce consistently across all three audio devices.
>
> Thanks,
> Swapnil
