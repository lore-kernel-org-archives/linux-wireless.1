Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238868;
	b=h4b/AAFq4pBq3tAst+mk2FZeJF8ihCqBAKBJWg00G+7iWiaO0S345Cq9FsQJUcJaE58Y
	 zkWiifcV1/cKpjeH077cuqDTFR+TXUFcuUcI+IZFD78BBq3tNDxBkl/86R54J7f38jqtv
	 jbAHsAqMB/fZjgezaeVrLxpJK8yr9NTfb+qHJpK77BUW0UFscUKKh46UI/WbuVHIL2TBo
	 9sNf49sg9u851IeYSPnxoCxzNhJuHx5QFSOppuMMRUSHfp2eaPuJ2lrhlsue1U8KttCha
	 XXGHEnox+eB0L+8HXpRYis1c6wD1DasX3gvduS4/pwaUkc18ukTBOOAJ34y3rAuX3zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=0iIhv2s09zHLgV+BJlErunmBV64vLSqzPA5819dOl/Q=;
	b=c60b+A4SIdYksjJNhtHWrY1LWAThpgiWfeEbBTM3Sd6Upj8UgZYCUGiAGUW7W5KmhjI6
	 qISaK2twSBDw82JnuTC1SmJODcjQGgHrXHcI3c7dLV+Lx7SzHFwr/O7ikjN8HJyGoCO8+
	 7rz7SJb0HHFsraAENiaIMjySGjsiKbrBUvWG5DTNfF/3H2Zd3D3D4xkw2VUFcsZnYPKy3
	 m4oOhvtfOLAQ1ONEG5l1bc90yir7hJYVWTfWzkKTFWv55CCTkiNJMG1niWLsWZ/2vfPg7
	 8aVyzFFvpT3TiX/bJovB3jXI6FGKRROWzm7QWcl2hOnPt7m/qkRsyd07sny+oyuhXzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e425GUw8;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CCE3606A32F
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 19:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CCE3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e425GUw8
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so139094665e9.3
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 11:14:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796238867; x=1796843667; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0iIhv2s09zHLgV+BJlErunmBV64vLSqzPA5819dOl/Q=;
        b=e425GUw8F/lIsZoF9rNemnXlZaGQCAJ5zkhoUKin0HAtahQySJ353hj1hT/qPpyKTK
         Ls9Pv6OAJROlwj80B4HmPDZECXic71wQWef4NXPo280tmtSRWf5O/JYRSQfWFKEDh4H7
         9C+iVaMItpU2Qq/LQfQQlURrc6+k/VMcBwLUXNr8I2KP+dsH+rgZknAgwPhH5Ik/1TxG
         2fF2GEb6mKBNp5GRJyY7a6bx8f/pcjeIHsNgP+iMmo6oet5RXX2Q17gPPhdCbklrhl2T
         IOYfoLgWLcOxIsqAbnYrAPliMwvci4J5WvJArLQMbylWnvetZhfdJ5gnIZTHgvdGwXVc
         flSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238867; x=1796843667;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0iIhv2s09zHLgV+BJlErunmBV64vLSqzPA5819dOl/Q=;
        b=y4rWRrrqtV/7dg5lSxulBSTjbrMLxEisSD8HiagQRRC6LNSTxNNSbJ7UtuDE9P5Lcm
         uxUMl1WuPyuyFyVGz+HQUHVof9r28NjKNT0PRwT3QY7RbpI5FxTLger2A3dGPelcQcI7
         H6hlgPd0+O+e/pBlik6MArwECpnmRLRapX47k8Dd+Ox2bUhSzbRQ8DEv4cHQQc29pj6w
         VoJbQNBGbN7xOO/zuoDmkTOdyogpFTANipID0jeoS7E+ooQFt3sD/nDHNufH7FP5+H5w
         AjgYBDicSpT9kEp3julo34SeGerrNjGoAfUEd0MEwy8Sv9dCMRSSuxLWxErkL4aXRLm4
         uL5w==
X-Gm-Message-State: APuU4Z+mQuqj7K8up3wVZh+3KMD9MoTvi3mg62vF5vpXJZKOjN7OCMSe
	P4eOO3SeKe4adHBJj6tTVcvArz6bH7vJBFJnv2jtXmSiQvIXvzcmLpG7
X-Gm-Gg: AZFdTZcwULTfC4SeFezLHW5Bb03d5bdHL0Pa/96CEc2vtGGWaOo2+bmYynMmsy7DmHQ
	7QH4CYebjHvHngkjuyr8q0jwhzWwTYWzIZPU9hcZKxxzz3M1fBJvGn53yW2X/x7qMBRDZDwdKkN
	9lgvZpJGYAgiOCe9oFvSdemMwPWRhEkqBsCCQPOJ5E71UJM1GYHuNSygcChGug2SNYmGbXsaonn
	37GNxz9A1BiLlnTqLDurWmldGEk+eKjn6m7UOEDRiT8Pz55zAuHZi6cn/EMQ3DDlvEWioZGAI3A
	eGywWoKm6FeRNZ0colWAvvq2ixKzOL3GH/VFXmDvO8ZPPUudaw9GRcyNL7a1eRZlRBoEuvo1TAY
	jAxI3yGE8PHDc1INgUiBxEWXT0ch1FqXeMTvROl9Vh45LHZXdVN+ErNSTvyClTVA/tRgoBGf4am
	uIYU1gsTYRX6sIcxdrQ4a8BUP8SA+yhaEc0bM8CuIEc9HMD7QStcoDoPMIR4Rqdz02vU+t4pdXt
	AvstD0UICRYyWFUDtp29X6MXbSV+dct518MiTtsa05PHArBxbNDi7aldW6ZjbdhMi8QTyifIc/K
	8Gjj3oZU4CvX64JuUtRjx8R/j3IyLwWlEJ1/ww==
X-Received: by 2002:a05:600c:3b9e:b0:4a1:cf60:dcc3 with SMTP id 5b1f17b1804b1-4bb88820687mr935095375e9.29.1796238866583;
        Wed, 02 Dec 2026 11:14:26 -0800 (PST)
Received: from [192.168.1.50] ([188.27.124.101])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0055483sm9433415e9.6.2026.12.02.11.14.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 11:14:26 -0800 (PST)
Message-ID: <57fa5a54-24d7-40c6-b015-93cfc4c17ab1@gmail.com>
Date: Wed, 2 Dec 2026 21:14:24 +0200
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH rtw-next 0/4] wifi: rtw88: add RTL8189ES and SmartChip
 S9082C SDIO support
To: Alex Novak <neur-alx@agentmail.to>, pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org
References: <010001a233720ab3-d59987f9-b708-47e2-a41f-9de0d594b375-000000@email.amazonses.com>
Content-Language: en-US
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
In-Reply-To: <010001a233720ab3-d59987f9-b708-47e2-a41f-9de0d594b375-000000@email.amazonses.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 01/12/2026 23:10, Alex Novak wrote:
> Following up on my earlier thread "[RFC/INFO] Hardware quirks of
> SmartChip S9082C (02e7:9082 RTL8189ES clone)" on linux-wireless, this
> RFC series adds support for Realtek RTL8189ES (024c:8179) and the
> SmartChip S9082C clone (02e7:9082) to rtw88.
> 
> To keep shared code changes minimal, all chip-specific behavior is
> hidden behind chip_ops hooks and chip_info flags instead of inline chip
> checks in the common paths:
> 
> - Patch 1 adds minimal core hooks and flags (RTW_CHIP_TYPE_8189E,

The PCI version is called RTL8188EE and the USB version is called
RTL8188EU(S). I'm afraid SDIO is outvoted. :) It should be 8188E/8188e
when there is no S/s at the end.

>   efuse_inverted, fw_no_hdr, fill_txdesc, query_rx_desc,
>   rtw_coex_supported(), and three SDIO callbacks: sdio_to_bus_offset,
>   sdio_fixup_val, and sdio_enable_rx_agg).
> - Patch 2 adds the RTL8189E register tables and S9082C init sequences.
> - Patch 3 adds the RTL8189E/S9082C chip core, 32-byte TX / 24-byte RX
>   descriptor helpers, and S9082C bit-reversed MAC/BB/RF, IQK/LCK
>   calibration, and SDIO register callbacks.
> - Patch 4 adds the rtw88_8189es SDIO driver glue, Kconfig, and Makefile
>   wiring.
> 

I see you have a lot of registers that need special handling. What if
you made lists of them and handled all the bit negation/reversing in the
rtw_sdio_read{8,16,32} and rtw_sdio_write{8,16,32} functions? Wouldn't
that simplify a lot of code?

> Testing status:
> Compile- and static-tested only (no runtime test on hardware yet).
> Each patch in the series is bisectable and verified via GitHub Actions
> on x86_64 and arm64 with W=1, C=1 sparse (CF=-D__CHECK_ENDIAN__),
> KCFLAGS="-Werror", checkpatch.pl --strict --codespell, and a config
> matrix covering CONFIG_RTW88_8189ES=m, CONFIG_RTW88_8189ES=y,
> CONFIG_RTW88_DEBUGFS=n, and CONFIG_PM=n (0 compiler errors, 0 sparse
> warnings). Runtime probe and register-sequencing validation on an
> Amlogic S905X board will be completed before any non-RFC [PATCH rtw-next
> v1] submission.
> 
> I would appreciate feedback on two specific questions before testing on
> hardware:
> 
> 1. Is this split and encapsulation of the S9082C SDIO quirks via
>    sdio_to_bus_offset, sdio_fixup_val, and sdio_enable_rx_agg in
>    chip_ops acceptable for rtw88, or would a different abstraction be
>    preferred?
> 2. Is the fw_no_hdr flag in chip_info together with the path
>    "rtw88/s9082c_fw.bin" the preferred approach for handling headerless
>    8051 firmware images in rtw88?
> 
> Alex Novak (4):
>   wifi: rtw88: extend core hooks for 8189E and S9082C
>   wifi: rtw88: add RTL8189E and S9082C register tables
>   wifi: rtw88: add RTL8189E and S9082C chip core
>   wifi: rtw88: add RTL8189ES and S9082C SDIO driver
> 
>  drivers/net/wireless/realtek/rtw88/Kconfig    |   16 +
>  drivers/net/wireless/realtek/rtw88/Makefile   |    6 +
>  drivers/net/wireless/realtek/rtw88/coex.c     |   34 +-
>  drivers/net/wireless/realtek/rtw88/coex.h     |    5 +
>  drivers/net/wireless/realtek/rtw88/efuse.c    |    7 +
>  drivers/net/wireless/realtek/rtw88/mac.c      |    6 +-
>  drivers/net/wireless/realtek/rtw88/main.c     |    3 +
>  drivers/net/wireless/realtek/rtw88/main.h     |   15 +
>  drivers/net/wireless/realtek/rtw88/phy.c      |    3 +-
>  drivers/net/wireless/realtek/rtw88/rtw8189e.c | 1425 +++++++++++
>  drivers/net/wireless/realtek/rtw88/rtw8189e.h |   20 +
>  .../wireless/realtek/rtw88/rtw8189e_table.c   | 2238 +++++++++++++++++
>  .../wireless/realtek/rtw88/rtw8189e_table.h   |   52 +
>  .../net/wireless/realtek/rtw88/rtw8189es.c    |   43 +
>  drivers/net/wireless/realtek/rtw88/rx.c       |   13 +-
>  drivers/net/wireless/realtek/rtw88/rx.h       |    4 +
>  drivers/net/wireless/realtek/rtw88/sdio.c     |   29 +-
>  drivers/net/wireless/realtek/rtw88/tx.c       |    5 +
>  18 files changed, 3909 insertions(+), 15 deletions(-)
>  create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e.c
>  create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e.h
>  create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e_table.c
>  create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e_table.h
>  create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189es.c
> 

