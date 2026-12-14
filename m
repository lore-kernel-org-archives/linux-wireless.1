Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797277216;
	b=eXPCCwmPC6ZT0sHLGiOEEXmq06uEMiSpWrxxg73DHt1vu+u+s+9+DUR/J8qZJCMk5tff
	 rV5G7VyrfMw2/bPUygdxrxSYZXZXpv34LiCMynblLnCXHcADcYl0cVZ28lgVVKBMnetkh
	 NDA/5slvpt1ypPAjJZ2UK9bKNuAmGNVraYpUJ7L8TETOpFJY2mNkx8IlGS70B6uuKqz3R
	 w/7EwB2JSaGDTF4iQj5JvObWqUH5KrbVMZ9Pz9Sjv7H4ghrsMk5/5RsP21jT+FXAscx9J
	 EM+tnm+d1q7X0K/SFrcxQcshVPXVtgE6MEd4adiKbOerDi9X17cYCSuA1n5p7BEjRJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CiSY34kXJzHuIxV/9mNTO4TZtlHcyI64Bj+NC3mtzUU=;
	b=gegA0Oe1QoHuLCemVe7o5aBbl7aN9QuweQH+/nNgQQ5N/WthOEJbcl627hdgvQIZxlPq
	 RplA48NZ2++6JNuKoRfLRzAztb+whjlgw6W0OoqgF/ulHnuLqB9isDElXhKxYagzxnxZ0
	 2lvPbnVacpQuUPNfFcxPB6ErabrckrmDuVaMrCi0fpYggVPkQ6B9GuceDryNjob7uDEAW
	 f8LDYTXAxzsSCu4iG8KntHpoRHMShUWGsiDm5znCqgezjAPtxUI3J260+Gvs7s6YpCs1q
	 Ht1XW3pFyxzAwUib9eKfxrk+L4sY5w422kdiAg/vUIDMxE0Wc1fRI09FwHOrqwvNX3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="e/+Sny3K";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC617606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 19:40:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC617606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e/+Sny3K
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b76a7ecf59so26067867b3.2
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 11:40:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797277215; cv=none;
        d=google.com; s=arc-20260327;
        b=n/uzK98mSl1KI8dJfrE9vxUhDtKstr56fKfi19nv69ho+7pn4kKBK/bScc+Zbbjbr1
         pLpspKvTolYkRmnaSPqxkKkI+R5SpZiPJjHyJmbvTz1jZiPS3VpI2dC+gWrf+yR27Ke8
         /45QUjoF54pubsT5uJjm60WTL5i68Y9SI1BVSoKt9dNmsitH6bzGo4Z92zqet8wSXEmY
         OsWDXT1mxAv0j/Js4Ox8aRH9Ac7WKoL+GXKDYX53gkJi5UZxZleqAN2jjyVtUtu5Pqi0
         kIClickG9g/jPtFVADYvrZJGPB7z7NFnUCLJmZmxac/O08w6RWk12emOo5Xy5tvWSJbh
         Dqpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CiSY34kXJzHuIxV/9mNTO4TZtlHcyI64Bj+NC3mtzUU=;
        fh=XzzHX0RK5h/t2S+3r58WWc2IBrBD06QLPVqbWun4+ls=;
        b=fSu3UlY5yhjxvXfBs9eatpXy9KEn5N7127YOVEH72RdzUGvYdq/q2snEwIEZ4kTOYa
         GXCFIzxamILuISL/85T150VcA8Ey4FGOt3DshXsgxLs13hCFFrAVeZ2fDzFHKI3fne+H
         Nzewz69iZwF8e0kBGRsWLj9OYSRKVamQphzwkP4wy/JHw4GuKSo2wC+pVth2ysGq2Hdk
         BqmVrhzLdHUtFMs01ugDVFbRRxjLkbrWknOfNtSYoe6JUTaV+G9Sjin6lSrekYqGMsl2
         SL9mx58oNQZtdUAgcSbN8+J2FOsMohb6Pa1BCUl8bt8QKHLfyY/m3sYuQcT7ad/g/YiM
         6ZEA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797277215; x=1797882015; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CiSY34kXJzHuIxV/9mNTO4TZtlHcyI64Bj+NC3mtzUU=;
        b=e/+Sny3KOXSmtUIF1keYdT0Y+pUnEKgtrz46NVoZ2jb3/VeSXWEbvpOQkGFGwOJh7H
         Y1uUAmBs0Ms9t90qMg1Whzhhil9+EhKj1UQJnXRDLmnehFtFPrsimr86qOLeoFN2tM45
         dt3X2WtSdrAVDkT5lupEmN8gQrA3ue942Ualr5jDurIcwie5FYT9dQUzkdTxajUdcUbF
         xs6tnmnT29wSFkLkFbHdEEb94i7wGU4vxWvnPWJnIArHrWaeZPKroEfJ2RkAzjnTeDw1
         6YFUft7GsbR6yozpkoPQF4tj5MPyNT2ZgKbLaBNTeuwubEAdD9BasuGyY2agc5kRO4OI
         l3SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797277215; x=1797882015;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CiSY34kXJzHuIxV/9mNTO4TZtlHcyI64Bj+NC3mtzUU=;
        b=2D/61ggfjl9mxmfGNnNlMH6Id+N2On8lZ9bYpD30oWra2bMuS0he+fecN01yN8p1Hb
         3ikfzffx/zs9eqm2KzbMQDfyThkIHbXuGqCf2dMOPcN/oshr3zHyIxYmN4r9nta08jQ9
         AdPoRSWVkRPC2JItz46FPHk8q9Jlc6PIW7XllDwhMHhd8EnYBSviwgWHk05j2xqBwL8m
         pgfJ37SzvDhx8gHLKoKnzM9lE6I8SzZyA5iMd1Pl4doqnRofpJXWq2OLPMEwfOxRDMxU
         iRLhUJ3DGs+6dErwweNlDZlAfqnQEg++O3dpoLAe85I6Uykx0iFzqAd0/hcAzF8zxUQR
         a5xw==
X-Forwarded-Encrypted: i=1; AL+hErFqpKG3DFw4ZuH96wdAMgc0jFGDRWufacAvDo+5Al1akWx3XaR8Tuy8JWiYWXSVbJi2zx/o+DM6s/9WhBP/hA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEpAIFgBKHSf4WCa1WfqA+vKCi1AenN62BjPOcg9HuH29StNl3K
	VAaCJkDpa+rfDC9l/CKur0gtZGz/2DVPVFl3WSptk+PrWocA8/J5dC8QRuVe7fgfRRmMJyC85tJ
	DAPkaXjvsSKaIA0lH2z/5lK1udFt6F9A=
X-Gm-Gg: AZFdTZfSmZKCBA2UGMhep1LpeSGOo2qPwios+oiWtKO7dfFxeLKOjfv0A811jv6saXO
	8+ZVJn2tJPVxqQQpWxXfCYN1QGJkpRSF4DGqraXbxA9HBhjtM6gYVj9ARnsSw4bqEZ15ifItYMQ
	Onlc5UbkQpUYicqJ8mH5aOUAp3dPtGTRfCbh7Lxm8PjDPFiu/0NK7RLuuLwyDkL6vXd8pdFjwxw
	zB0LUAs6IP51slbHH9t2v7zFOU4+JhwNLaiUEZbWOiqKoY1Jb6jmP2Y7IG8wJVoWyXey7ZZfCWA
	6TfEleR/dQHhiK6YRSs1YFrGqZFbiif770rR99v3xPFr1jzxm0PfG5w07+VE8jzmxRunE7uSb6s
	6KADVTQM2BHKmckeszykFIJtZJy6vWsz68UiBVYo=
X-Received: by 2002:a05:690c:39d:b0:8b7:71ac:d634 with SMTP id
 00721157ae682-8b7775d56f1mr30342407b3.38.1797277214693; Mon, 14 Dec 2026
 11:40:14 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207073351.774514-1-luka.gejak@linux.dev> <867332f3-5605-41d0-b9b7-fd2da00357f5@RTKEXHMBS06.realtek.com.tw>
 <CALTviDkHCR6ZP9XfD2prjMPo5uZ1=BRPXY3he83fcVVj5OnDaw@mail.gmail.com> <276310066216b4db13d4872d3d26b198e3ef2993@linux.dev>
In-Reply-To: <276310066216b4db13d4872d3d26b198e3ef2993@linux.dev>
From: =?UTF-8?B?UGFibG8gTWFydMOtbmV6IFLDrW9z?= <pabloriosmartinez@gmail.com>
Date: Mon, 14 Dec 2026 19:40:04 +0100
X-Gm-Features: Aa3M54rmGWm9kzW987s68-jSnBtfvL-t-tnPamE_0V8UnFMnhMOhhKX3qqj9Uo0
Message-ID: <CALTviDnREgFr+bpJEx1f9V2au0docYB7ka7qHH5EX-oiGfg1cg@mail.gmail.com>
Subject: Re: [PATCH rtw-next v2] wifi: rtw88: fix coexistence setup for 5 GHz authentication
To: Luka Gejak <luka.gejak@linux.dev>
Cc: Ping-Ke Shih <pkshih@realtek.com>, Kalle Valo <kvalo@kernel.org>, 
	Yan-Hsuan Chuang <yhchuang@realtek.com>, linux-wireless@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Luka,

Here are the runs you asked for (Ubuntu 26.10 live, 7.3.0-9-generic,
the 2.4 GHz BSS, upstairs, same spot, coexistence left enabled, power
save on).

Method, identical in every run: reconnect, then 20 s of UDP from python
to the gateway (port 9, 1400-byte datagrams, about 45 Mbit/s offered,
same receiver every time), "iw station dump" fields once per second,
coex_info at t=3D5 s and t=3D17 s. Bluetooth was blocked/unblocked by
writing 1/0 to /sys/class/rfkill/rfkill0/soft (hci0); the script printed
soft=3D0/1 at the start of each run. Delivered rate =3D delta of "tx bytes"
in "iw station dump" over the run.

1) BT as it was (soft=3D0): the association dropped in the middle of the
   run (station dump empty from t=3D9 to t=3D12; coex_info at t=3D17 shows
   "Network Type =3D 0", no peer, TDMA case-0, Table 1(1)), so the tx
   bytes delta is meaningless (-0.07 MB). Before that: tx bitrate 1.0 or
   6.5 Mbit/s MCS 0, signal -65 to -107 dBm.
2) BT blocked (soft=3D1): delivered 0.39 Mbit/s (1.07 MB in 22.1 s); tx
   bitrate "1.0 MBit/s" in 20 of 20 samples; rx 6.5-19.5 Mbit/s;
   tx failed 0; "expected throughput: 0.875Mbps" in the station dump.
3) BT restored (soft=3D0): 0.46 Mbit/s (1.21 MB in 21.0 s); tx bitrate
   1.0 Mbit/s in 19 of 20 samples (5.5 once).
4) BT blocked again (soft=3D1): 0.42 Mbit/s (1.08 MB in 20.6 s); tx
   bitrate 1.0 Mbit/s in 20 of 20.

coex_info in the blocked runs: I did not see "(BT disabled)" anywhere.
"BT status" stays "non-conn", the "BT Rpt =3D 0x00000000 (Mismatch)" and
score board fields are the same as in the unblocked run, and TDMA was
case-7 (Table 11(11)) at t=3D5 s and case-3 (Table 10(10)) at t=3D17 s,
exactly as in the restored run. So blocking Bluetooth through rfkill
changed nothing I can see: not the reported rate, not the delivered
rate, not the coex state. I do not know whether rfkill powers down the
BT side of the combo chip in a way the Wi-Fi firmware notices.

Other things in the logs: the station dumps at t=3D10 show beacon loss 7 /
11 / 21 (runs 2, 3, 4), signal avg -87 to -80 dBm and beacon signal avg
-112 / -112 / -113 dBm while the instantaneous signal is -67 dBm. The
per-chain values often differ a lot ("signal: -67 [-94, -67]"), and the
signal reading jumps between about -66 and -115 dBm from one second to
the next. The live system clock jumped back about an hour during the
runs (14:38 -> 13:39), so ignore the absolute times across runs.

Full logs attached, with the router BSSID partly masked:
up24_resultado_enmascarado.txt (the earlier run, you asked for it) and
bt24_resultado_enmascarado.txt (this one).

If you want anything else (for example a run with coex_enable=3D0 and
Secure Boot off), tell me; otherwise I will stop here with 2.4 GHz.
Thanks again for the fix on 5 GHz.

Pablo

El vie, 11 dic 2026 a las 11:53, Luka Gejak (<luka.gejak@linux.dev>) escrib=
i=C3=B3:
>
> Hi Pablo,
>
> Thanks for running those tests. The rate does come up beside the router.
>
> On December 9, 2026 7:00:39 PM GMT+01:00, Pablo Mart=C3=ADnez R=C3=ADos
> <pabloriosmartinez@gmail.com> wrote:
>
> > I do not know if the TDMA slots upstairs are a cause or just a reaction
> > to the low RSSI. If you think it is useful, I can repeat the upstairs
> > upload with coex_enable=3D0 (Secure Boot off) on this kernel; just tell
> > me. The full log is available if you want it.
>
> With Bluetooth disconnected, the driver turns TDMA off when the signal
> is strong and WiFi is busy. That fits what you saw beside the router.
> Upstairs, it picked case 7 while busy and case 3 when WiFi looked idle.
> Those settings could still affect airtime. Writing 0 to coex_enable
> pauses policy updates and can leave the current TDMA case in place.
>
> Would you mind repeating the upstairs upload with Bluetooth as it was,
> then blocked with rfkill, then restored? Please leave coexistence enabled
> and use the same receiver and upload in all three runs. Could you check
> whether coex_info shows "(BT disabled)" and TDMA case 0 during the blocke=
d
> run, and send the full log you mentioned?
>
> Best regards,
> Luka Gejak
