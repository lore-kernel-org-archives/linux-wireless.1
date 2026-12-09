Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796842852;
	b=IGPxeWwZQUdG3OUBrizEf/gWXuOKY50UUEQbeYZAFEVqSubQB4TjKm7bmXw0r3CTJQQV
	 pH4lCg9SK6urga5GWY/G7GriT2SrAUd4Ti4NlOhANOu5Dxxthj6DHMD0LvIa73lllVTTD
	 EYzf8cLb5u8KgAFOKhWqRlhQRzwh2CtFusmxA5BCzuY/c98La704d1nUJfWXm821aSXrY
	 znVbxwMHGh6Q+++V04jkv4z4u1GyHwRlWh9NRwAhdApY9L9sdWAlIzlwu77t0rIcj+0Mg
	 CRGBra2kpNhk8rMQ0GnQNS+uTkk17D+ErbMOt1F/W7rz2T3wayfyxQ+yuDLv8kGBK/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nlIlubv19BvZi3xjdLTNy6WNhk9KP/Nup1/TNRLjKCY=;
	b=1ySBTirWoZ8Jlg+fZB6TKaNiyN/VboaAL5zE0VDjSAlLsnWhbYiC/MmGW0TYI+HIont+
	 /eK3Xvah7xpsCDguUqsmdiUU+Q0wRwJccBSxIRtveQArEG8uJQyzTH3EoGLY4xANTynmB
	 ALi7mi+BEHO+kjZENe3SuP67+oQW8smFygV9/qaNG3BsfmnYRN9KM/vfQ2eM/L5P2Kmjg
	 hZrsiiG5mW/rAl2t7klbwwsVWsIeVpwoJ1SClDaalaHUAIjPpbyyf/JJxE5xTbFKTpn9p
	 usV/bJC1lsYWEcidViXx6RpVe0xmoYyxq6UjUxr6xyyecCCwWRerJ25ZGapYvq7lzkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtt2sT+L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C4F606A68A
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 19:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31C4F606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtt2sT+L
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4dd5cb4f6so9884507b3.2
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 11:00:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796842851; cv=none;
        d=google.com; s=arc-20260327;
        b=jWYjIqsQiW3xTNrwnPE0KKEE3xLGEq83xPxyI0yy+moq5mEo65JlWQ7Yz32JIiZ5eA
         B/ZnsMzrHltcGuFeX6jCKEFmPv6nYmYxvpUsq1+CNgN5VkAkSTose1K4hnFAWofCYAOd
         z6z4cFMm8aW2Q0+r/2RWiSitjNEz60N/Zfhxu6xdhpKY09gOL/4TlFdtCbW9sWdMYsS1
         Lx04bZ9yNHWkMRHYaKvdT8pca5HqgueZNXLBxyofm1l6PKZXS1nsPbcOv+RGN7Q1Puu7
         ZJhGoKIOkHQNdIUzaFm3bN60I5XzC5r3COfNEu12vSLXc0w9IzHin9y7CJ403vXCj2Zv
         u3cQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nlIlubv19BvZi3xjdLTNy6WNhk9KP/Nup1/TNRLjKCY=;
        fh=JH60kyZith9fkNC23CvAhPpN0nl1Gm+4XzuVYV+c46I=;
        b=ACVV3MWhReXfCDnL5dXyi6GkQcX66OMpVSpGQje0xusGyB3B9JlZI4kFPXIl/3tM0d
         FL+p+3RDJxKrPxD7Mppb+2pmRQX0syUSa2CvOw24ULCYiYb74FgpPE/2SjLky3SR7EP8
         24pUvgbVw/u1zX2dC3yLzKpbO2wCqgZxn60Q5Jm2NfDza9IYS2e6nvmQYEhNqBKxzaB2
         Fk4fZG+CjGq6XCRetb3OY8PbOSCLAtQ33kjeYmcIYziQv5htVqli8xMD4szy718kVW8v
         xBJ6v19I+Odomw7q/2soCRYCoQUE4g5uTf33sn/mGFITpun/S/Nj8hVT8XS+gjLV5xuP
         w+eg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796842851; x=1797447651; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nlIlubv19BvZi3xjdLTNy6WNhk9KP/Nup1/TNRLjKCY=;
        b=vtt2sT+LKo+5JErq5KDI62o9UySqbdyEKE2VsdWInE5X/OTcZC/bWZXgfea1sCOwQy
         +4Qo4hjsnLev8JtqBz8W3kVSW/zcMxjqHJvSn+euj27jJnVI2+KDroj4cv+YdJ7HDkz/
         7gafP/82KoIyA90qi+pBHPRjpUdgh+izoJOeAkkeMuI6ZnElCirfWExIFM+e4Y9C3FCJ
         FjAiOI6gH9RSJHPDIThCiMFnYoe6XyY/T4F8TF91eA9Uku1GeUVrfPqkK2Cwgo09auGW
         7IblFGtJCofRkpBvNIBKGRl69FBhidhXyTzPKl1Ysl2rGko9fTwlr8vdLlTGz7DBCklQ
         GhfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842851; x=1797447651;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nlIlubv19BvZi3xjdLTNy6WNhk9KP/Nup1/TNRLjKCY=;
        b=EQ3FxNWnwBHtXNv75sXrLcCmMGRQVISAEmjonLtu1bMQNX/bTeSM4aS/ZAwuVpLTq8
         /ibitmXfo/dabef9w2fJ4SsiyAXLnqzWTWib3QftJAbh0wjbm7OzAbFnteWzYlSNQjvO
         q/ZUU2UXjiGndz9oRv6NOLZIPvkvcfxYeIsDKi+JzVjRAsCvp4HQ6nsxjuvaXEjLLJBG
         5ZxBu8xZkpa0wBzsWyhtSUOv4pu/y2OdCnKzJ38mloUbHe57qsupGs65SYENHOttN9No
         v4DGFjDuS22RNOzFVWHa5kIIcecIoDIW2xD7ZKxcCWwkwgVBnDc18+VkKp79ETSlf/Ys
         EAPA==
X-Forwarded-Encrypted: i=1; AL+hErGWOmLvNU6OG3vJpXSgWcycsqVMO4aaoKb8/8G3KDU1V68wksv6KS/GeLxwhVV2YY+JF4q1enRnbXpGSHFpBQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8m3FKS994H/ULV8HM532Sx0sDwC9JqAR9GBmxwZR0qcBb1PYsE
	249jMZG4O/m/DVmihk7yr70QdQI8bZGBNzAap21OhnEcc3s5awqIuaqc64iaGNa9zgjcLlx4qAX
	ZjJtyzfN/OXiTwBt6+V4Cg5i2V3vzcTA=
X-Gm-Gg: AZFdTZfME0eVod1WUEKH1zb4MY7Kbp7T3UdLj20VroWKDGKQp+srqd4XOVC/VA+U+n0
	ymRG155oCEeppOgVng78CO5Kr3nfFsFr1aIgfCwgHXjkfa3/oVOljiNAP/IHvBpCoefQEtA16Ob
	ax3J2dKpTMgf3lzoS1ZS7YT5tQiYdJEon/PeC2rJ3udz2szd4tdcG7v9AyFDdMRScXrU1+ygmBL
	YOdCLfsNsjElcw0G7yQOhxepnrWZPSqOTwHlWBLST7+CfDjfM/bn1sJUxUsiLtIG5TnGeehJ6pq
	lIJiQviCEAYsh+sJ1F5jmrhDP4I4+h6phtL41XkxEPyOuIOm5hIzfB7bI4/lvlBthL5Cx/y/87P
	+6nVuMgLuS8u88T2MSaCcjMJIZdAOSx95HyEkdLc=
X-Received: by 2002:a05:690c:7001:b0:8b5:6e9:2182 with SMTP id
 00721157ae682-8b735bb8ccbmr20957887b3.58.1796842850995; Wed, 09 Dec 2026
 11:00:50 -0800 (PST)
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
In-Reply-To: <867332f3-5605-41d0-b9b7-fd2da00357f5@RTKEXHMBS06.realtek.com.tw>
From: =?UTF-8?B?UGFibG8gTWFydMOtbmV6IFLDrW9z?= <pabloriosmartinez@gmail.com>
Date: Wed, 9 Dec 2026 19:00:39 +0100
X-Gm-Features: Aa3M54rhI4qAhMeZgrJJE42f6F9vmb2Qv3B_kIDLRjYxt-WcBjFKu7uJbbS8EkM
Message-ID: <CALTviDkHCR6ZP9XfD2prjMPo5uZ1=BRPXY3he83fcVVj5OnDaw@mail.gmail.com>
Subject: Re: [PATCH rtw-next v2] wifi: rtw88: fix coexistence setup for 5 GHz authentication
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>, Kalle Valo <kvalo@kernel.org>, 
	Yan-Hsuan Chuang <yhchuang@realtek.com>, linux-wireless@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Luka, Ping-Ke

Here are the 2.4 GHz uploads Luka asked for. Ubuntu 26.10 live,
7.3.0-9-generic, stock modules, Bluetooth and power save left as they
are (iw says "Power save: on"). Order: upstairs, then next to the router,
then upstairs again (the live system clock jumped back about an hour
between phases, so ignore the absolute times in my log).

Method: 15 s upload on the 2.4 GHz BSS (a TLS POST to
speed.cloudflare.com/__up from python; if TCP fails it falls back to a
UDP flood to the gateway), while logging "iw station dump" once per
second. Throughput =3D delta of /sys/class/net/wlo1/statistics/tx_bytes
over the run. coex_info was dumped twice per phase (t=3D5 s and t=3D13 s).

UPSTAIRS #1: signal -66 to -95 dBm (changing second by second); tx
bitrate "6.5 MBit/s MCS 0" in 14 of 15 samples ("1.0 MBit/s" once); rx
mostly 6.5 MCS 0; tx failed 1. Upload: the TLS handshake timed out, 0.08
MB in 18.5 s (0.03 Mbit/s). iw station dump at t=3D9: signal avg -76,
beacon signal avg -91 dBm, expected throughput 5.7 Mbps.

NEXT TO THE ROUTER: signal -32 to -54 dBm; tx bitrate "78.0 MBit/s MCS
12" in 11 samples, "104.0 MCS 13" in 3, "117.0 MCS 14" in 1; rx
VHT-MCS 5-8 NSS 2 (104-156 Mbit/s); tx failed 0. Upload: 98.4 MB in 15.9
s =3D 49.6 Mbit/s on the interface. iw station dump at t=3D9: expected
throughput 68 Mbps. coex_info: "TP {Tx,Rx} =3D {38,0}" and "{53,0} Mbps".

UPSTAIRS #2: signal -67 to -90 dBm; tx bitrate 6.5 MCS 0 in 9 samples,
1.0 in 5, 13.0 MCS 8 in 1; tx failed 0. Upload: TCP write timed out, UDP
fallback, 0.39 MB in 20.1 s (0.15 Mbit/s).

So the rate the firmware reports does rise next to the router (MCS 12-14)
and stays at MCS 0 / 1 Mbit/s upstairs. For comparison, a browser speed
test from the same spot on Windows gave 15.8 / 21.3 / 21.6 Mbit/s down
and 5.4 / 5.8 / 6.2 up on this 2.4 GHz BSS.

coex_info upstairs (all 4 dumps): Coex Mode 2G1PORT, "TDMA =3D 61 3a 03 11
10 (case-7)" with "Table 11(11)" at t=3D5 s, and "TDMA =3D 61 30 03 11 11
(case-3)" with "Table 10(10)" at t=3D13 s; reason "WLSTATUS" (once
"LPS"); "BT status =3D non-conn", Hi-Pri/Lo-Pri TX/RX 0/0, GNT_WL/GNT_BT =
=3D
1/0; "[Tx Rate] =3D MCS0" and RSSI about -88 dBm. Next to the router:
"TDMA =3D 00 00 00 00 00 (case-0)", "Table 0(0)", [Tx Rate] MCS12/MCS13,
RSSI -52/-59 dBm. Also in all dumps: "Mech/ RFE =3D Shared/ 5", "WL FW =3D
30.20", "BT Rpt =3D 0x00000000 (Mismatch)".

I do not know if the TDMA slots upstairs are a cause or just a reaction
to the low RSSI. If you think it is useful, I can repeat the upstairs
upload with coex_enable=3D0 (Secure Boot off) on this kernel; just tell
me. The full log is available if you want it.

Thanks,
Pablo

El mi=C3=A9, 9 dic 2026 a las 8:23, Ping-Ke Shih (<pkshih@realtek.com>) esc=
ribi=C3=B3:
>
> Luka Gejak <luka.gejak@linux.dev> wrote:
>
> > rtw88 selects the 2.4 GHz coexistence path before authentication even
> > on 5 GHz. This can prevent authentication, as seen on an RTL8822BE.
> >
> > Select the start notification for the current band. On completion,
> > COEX_ASSOCIATE_FINISH clears the connection flags and runs coexistence
> > with COEX_RSN_2GCONFINISH. That reason uses the current band, so the
> > finish path already selects 5 GHz coexistence on 5 GHz.
> >
> > Fixes: 4136214f7c46 ("rtw88: add BT co-existence support")
> > Reported-by: Pablo Mart=C3=ADnez R=C3=ADos <pabloriosmartinez@gmail.com=
>
> > Closes: https://lore.kernel.org/linux-wireless/CALTviDkEWERPrtc51WFB1K3=
Sn7wLdt6YhB=3D_Ck4PwBPdLcojBQ@mail.gmail.com/
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
> > Acked-by: Ping-Ke Shih <pkshih@realtek.com>
>
> 1 patch(es) applied to rtw-next branch of rtw.git, thanks.
>
> 37ef90f47728 wifi: rtw88: fix coexistence setup for 5 GHz authentication
>
> ---
> https://github.com/pkshih/rtw.git
>
