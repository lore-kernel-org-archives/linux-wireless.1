Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798543338;
	b=NiBGAG4pykoNWVINE5fUF9aSQADC0EAs+9WC8ykzmhOe7ZyDnUg95oLGX/RuugPB82h+
	 tSDw4QvktTquJkgAtDbhqhkJArWyjS2EvCPFwB4LTIOIQe6JCwjecqAKyU317n0Cjgj4D
	 mAKdIoctYfimPZbxoxZ1WO/fmlWYPORm940bjL6t9B9UNpqV+v6WlMApGTrhnjSpDk6p7
	 mK2cUsXgQHeVFrcuJKK9meLFSalEn6ed/eKiVmp4hbFxCTt4VP+UJIP7SijdzEa+Wg5FA
	 /iOesWhsiJu8EdjP5hkKNedWGuWPvFGeKrppbBCadUkZcGdm7CmpO2i1RQ4hKX6TU9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Gw32MO1xDtpU7XI1ilnRQ3ys4Q2uoFywe8Bze+R0/eg=;
	b=1Ewyofi+x1irsSaam6MAAjwwQt0DvwP4L7vD0hUvEfTs7OO57FAfih1Veasg9RG0vPKd
	 8GHJd+z42CFmCrMcvCY9Y5Ub2SfntL8sb00tZ7hTugshAeUGhu4CbUQErYkfeGwueiLsh
	 V4TT9mtVUI1mpQ73uFo8mxn9Rm6IOMUZ2DVQ9J9kvar1xFlTOMMYxMAGn/epTaCJhigkV
	 huA5vYadaGtGUlPWbIPCtyQBYsrtQ1+LR/wZt7oJBPzp+jwvm8ZHcXywE5ZEdynl9Ws7r
	 EXqnIrP3fRKMfXIijueB4zk07ndlb3EW0PrLXLWAMfeoBrgr/d/4W/bBpDajMAX49zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTEK52Wo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46CD3606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 11:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46CD3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTEK52Wo
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55ece5e9717so81507711cf.1
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 03:22:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798543337; cv=none;
        d=google.com; s=arc-20260327;
        b=MXGu6XHPWzl4/tWCh0YdsLzl/sHZAQpNHphBrP+lX5MH+5eXQ2jZbzWBPBJPgawv9v
         OVE3oYjY6Vp0Q/GPiVpHcMSNcpcc1AZFiNeDHIY6tdOA0egEoihIoNKBNgBKVyOxHfy+
         9ffTfwXsrjqtBuxOCDFKkS8debaysEegpcdwLjShSxI5ce+UubuAc/GzS65Rhj3nokeh
         HxSvHIelsy+6lrC+A8EAGBKGRdYH2iZPShFO8/ydVRCqohuVS9hHvpZuQ68RsRQebfEo
         G88T7yYYeVyPR+6xqhu58VAou9qv2wrrsJz2ATF6U0Nk2Te+P1DF5MWRT/QySN30rqzA
         o/lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Gw32MO1xDtpU7XI1ilnRQ3ys4Q2uoFywe8Bze+R0/eg=;
        fh=dpvO6WP+0fZNAXJP7+qMJEFH5sW9MLINCRL0Bx1Ow1M=;
        b=N7bS/jV1DW403q7ChiFwyu6vUne5iKzXehk1nai2HrC1sOqWz2e/lTk9swVE3x4iFl
         aey/55N/g7T7I2SaiMxB7S6YZ1PgPe8dEesWdxujxiJaGgAgxjU+MS4JjDzCuAYkiK6B
         8/SrMHCQp5Gq2D10WlxqP5upjWqXuySthRVt+VKPnMLTwl8JlQbJkwOWdEECMhuvQs1C
         dXg8oYIGonKGvOU4+I2GQgD0+S1R2QQUw18Ed8eHePCkcCl1BPxZ2GIT2elJb0x+hq7Y
         JF90MuFfHvmHfH2tK4pwdctzw17CWwv9gS81IboP1vZPC7DDa+dQfYlBBN4jdgK8k7rg
         80rQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798543337; x=1799148137; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gw32MO1xDtpU7XI1ilnRQ3ys4Q2uoFywe8Bze+R0/eg=;
        b=JTEK52WoHdQFYu5cUnauHZHYL1Twqz10EbtCAHQ4E3Tt88xIqbwarMaE++j0CN8JD+
         QA65HSCVMv2TcR82lZm1G8WdZHYIRKskAgoJqFmZsfxuEIHV+oinRD+b9IByvtBZp4my
         oywBgiawGXPuBZxK1qG3M5b3U/lejADxj/bb8uXIJvwBtW1txMvn6P74vD9wm5YShaT6
         /AwjGTPxpxYeZd4JjTJ76B6XLSESFyOISsF/WLDiaG+NxOIXbofhkknwAngpIMBKQpDQ
         NnhyPJNJYbAudmVupyWFuDW0uN4jKkjHEi0osK1lX2hTDVd6uuxPfqEmrskpQ9M/QHNZ
         cnTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798543337; x=1799148137;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gw32MO1xDtpU7XI1ilnRQ3ys4Q2uoFywe8Bze+R0/eg=;
        b=ivVnYLhjiKdxrcjgy/aglr10wWyGI2FsBeZBMzB5piBCE59181DBJVSqlL4sfPrgGm
         tD6QwTogAP2Yw1f4Mncc5IHEPlemsFBS+xM29Qbel9glgOvevMQGPnzGRh1MacRDcUcd
         QFky+7yLlfYQ6CNNnCTS+ELBvGeT8uVMinAlY2y5MehZB89eGAPAMJ/CvlsNhsEh4AVt
         wXkIpxOVYAqf4MkgS9C58yAR9IP+67IviPvA3oio766RAdmYaG+fmjDcfn0NlgsAcxkW
         8w5OGsa/3z1/KRnE9TMMdNVryJfF/pVSIcJ4doB6xEwy+rnREYFEqtdYc8bO0g/tGPOP
         Fj0Q==
X-Gm-Message-State: AB4q+uHRYaQAOXmXIeKcjU0Y6J3c/c+m0YBtEHLDhFr0Plu8ybCdc60s
	2O27jZKe04CGiUXtTB9+poMmd3yVGDPUJ7DjQshzcreXcRfL5Ws0N15Jh/f22iIjdb+W0jxYX7v
	w5BFqTgbCouXsg2prf22i1ThyCp++bzo=
X-Gm-Gg: AZFdTZek6XRxEZ/Gt7F066O/MWQiZsQWYvKx88j1rWAEPBhR4xGWi41Nb+yW031lYbP
	e1Q6scFPxmNI3DOiXNiap99YTuXPJtGM811YRSnSIm0/oQxFSzo5wttVGelkqY+SscLMe9XNq+3
	YG4V6Egws1qk95MpjCAlBzLzYB290FSc5GDyDeAdbqm0CSP/3z9t81GjwmvGaDrYaiktsO5Pnfh
	Bzcxzqo1IFQYLKDphFGHpJ/7a3qIaBHIn5zfYfWVDf7MIO4tT5Gicw1ufv6JL7Q13spJnPl/912
	msbJvjP1YYjJ4f6+0Iqix9qnZ7kuroIN8jjuua5vpCuX7siEEKPRyMriIXbTHeRxBEdYQP1oP9+
	sIhU26J5qPtaYMBX69/xzcw2F5Sc6zQKXxpMd0C5j2b/VW1GoLMqkKvE=
X-Received: by 2002:a05:622a:a09:b0:560:7d48:a583 with SMTP id
 d75a77b69052e-5608c93c73fmr382843571cf.15.1798543337148; Tue, 29 Dec 2026
 03:22:17 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229055033.38349-1-pkshih@realtek.com> <73AAB435-8681-45DF-90C8-4B0A91632877@linux.dev>
In-Reply-To: <73AAB435-8681-45DF-90C8-4B0A91632877@linux.dev>
From: =?UTF-8?B?0JzQsNGA0Log0J/QtdGC0YPRhdC+0LI=?= <midimaxicraft@gmail.com>
Date: Tue, 29 Dec 2026 16:22:05 +0500
X-Gm-Features: Aa3M54r8bNKYMvAr6UlJX4PryBeAxm_fcXbQpHSyvmtCPKUst4VQbpD97NiPXU8
Message-ID: <CAKRcyWDS062cwVB8FRVHvJRLSnFti7jMYsrifmG8Q9EJA+Kfwg@mail.gmail.com>
Subject: Re: [PATCH rtw-next] wifi: rtw88: 8822c: fix DAC calibration path selection
To: kevin_yang@realtek.com, Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, Luka Gejak <luka.gejak@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello Ping-Ke and Zong-Zhe,

Thank you for investigating the issue and providing the patch.

I have successfully tested the patch on my RTL8822CE adapter. The
results confirm a significant reduction in hardware initialization
time and RTNL mutex hold time, as well as a reduction in the number of
DAC calibration iterations.

**Test environment:**

- Laptop: MSI GE70 2QE
- CPU: Intel Core i7-4720HQ
- Wireless adapter: Realtek RTL8822CE (PCI ID: 10ec:c822)
- Driver: rtw88_8822ce
- Kernel: 7.4.0-6-cachyos-bore-lto (x86_64)
- Firmware: 9.9.15
- Compiler: Clang 23.1.7
- Linker: LLD 23.1.7
- LTO: ThinLTO
- Wireless daemon: iwd

**Testing methodology:**

I applied the patch without modifications to the corresponding CachyOS
kernel sources and rebuilt only the rtw88_8822c module using Kbuild
and the matching kernel headers.

A/B testing was performed on the same hardware and running kernel,
comparing the original distribution module with the patched module.

Before the first measurement of each variant, the rtw88_8822ce and
rtw88_8822c modules were unloaded and reloaded to avoid reusing
previously saved DAC calibration results.

Function execution times and RTNL mutex hold times were measured using
bpftrace during interface initialization.

**Results =E2=80=94 full initialization after module reload:**

| Metric | Original | Patched | Reduction |
|---|---:|---:|---:|
| rtw_power_on() | 1110.215 ms | 356.501 ms | 67.89% |
| rtw_ops_start() | 1110.262 ms | 356.534 ms | 67.89% |
| RTNL mutex hold time | 1112.603 ms | 358.868 ms | 67.75% |
| rtw8822c_dac_cal_step2() calls | 11 | 2 | 81.82% |

**RTNL mutex hold time across initialization cycles:**

| Initialization | Original | Patched |
|---|---:|---:|
| Initial start after module reload | 1112.603 ms | 358.868 ms |
| Subsequent start 1 | 238.789 ms | 223.147 ms |
| Subsequent start 2 | 225.492 ms | 219.334 ms |

The reduction from 11 to 2 calls to rtw8822c_dac_cal_step2() is
consistent with the explanation of the incorrect RF path selection and
repeated calibration attempts.

The patch reduces the RTNL mutex hold time during full initialization
by approximately 754 ms. Subsequent initializations using saved
calibration results show no noticeable performance regression.

**Functional testing:**

The patched driver successfully passed module loading and unloading,
repeated interface initialization, connection to a 5 GHz WPA2-Personal
network, DHCP, DNS resolution, and basic connectivity tests with no
packet loss.

No new rtw88-related errors were observed in the kernel log during testing.

Based on these results, I can confirm that the patch substantially
reduces the prolonged RTNL mutex contention reported on my RTL8822CE
adapter.

Tested-by: =D0=9C=D0=B0=D1=80=D0=BA =D0=9F=D0=B5=D1=82=D1=83=D1=85=D0=BE=D0=
=B2 <midimaxicraft@gmail.com>

Thank you again for your work on resolving this issue.

Best regards,
=D0=9C=D0=B0=D1=80=D0=BA =D0=9F=D0=B5=D1=82=D1=83=D1=85=D0=BE=D0=B2

=D0=B2=D1=82, 29 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 12:04, Luk=
a Gejak <luka.gejak@linux.dev>:
>
> On December 29, 2026 6:50:33 AM GMT+01:00, Ping-Ke Shih
> <pkshih@realtek.com> wrote:
> >From: Zong-Zhe Yang <kevin_yang@realtek.com>
> >
> >The RTL8822C DAC (Digital-to-Analog Converter) calibration should select
> >which RF path to measure in registers 0x1c3c and 0x1b00. But with wrong
> >settings, path B measured for path A instead of itself. Hence, it failed
> >to converge and retried calibration up to max times when rtw_ops_start()=
,
> >and then RTNL is held over 1 second.
> >
> >Fix the registers' settings by path-select values.
> >
> >Fixes: e3037485c68e ("rtw88: new Realtek 802.11ac driver")
> >Reported-by: =D0=9C=D0=B0=D1=80=D0=BA =D0=9F=D0=B5=D1=82=D1=83=D1=85=D0=
=BE=D0=B2 <midimaxicraft@gmail.com>
> >Closes: https://lore.kernel.org/linux-wireless/CAKRcyWBDs_CZpUUGNzCEuLv4=
GKQ+k-Bv0CLLuQYK-jMLb=3D0d4A@mail.gmail.com/
> >Signed-off-by: Zong-Zhe Yang <kevin_yang@realtek.com>
> >Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
> >---
>
> Looks good to me,
>
> Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
>
> Best regards,
> Luka Gejak
