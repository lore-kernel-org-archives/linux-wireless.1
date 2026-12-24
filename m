Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798092515;
	b=ohga5ZRP/4jPSzcfgEq17xBe931JnSE/E2KAl8oB72MxGCE7lfAjmUyVgjx8rJBc/9zU
	 /ZCx+OvMnCRvq3Rq6/q8v5LPU3Nu+WlWJV0jeKhMe0zIDRwTOnGUQD5SHBKLiSQNn8keR
	 10djM42Tu1r8O8932rmtwAUNWYtuTVoMSlVbopTSeXlxOb/ProbMBoL6+Y94DRFYnuuVH
	 FxPExiSIkHNN5ceoisp97iR6E0OgRVS/ZIIoUKRSsshh+ttxy8GCo7hKDJDK6XZIaZ00n
	 I1WoIo15/HP678KKdAVblv2B3kPUMriC1Rcjyh3QSI1fJCAHciUUlq+TmhgXeraF/Ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zZHZ/RO+t8GVa9MYFzZkeaNKFCSzdhc4NPtrtC7C9mQ=;
	b=hfMP4VWZjTWKjaRDYGVG26AZ07s5XlC/GTjfTidh6YGi5nfEhYpPp+tCAQM1zk8AdfPG
	 DGuSCKTNmLXDqYwOgsWVutfZkrLAHg5F6f3yRRWLqlwESzPuTfI+5I7VXVQj69BxoYrFA
	 a/0v2DFXjx/BeQ3DM7DXoWlgpEyEA51O62rho/9fCaiFKn4YExOouUS4oHS6jKKcNyclA
	 JvsMxgsNvp++EDT4k6YQx5CxjLmzoIxilW51sGGIO6Ltg7nZPExNYId9QGZazkOAY9Icj
	 7Q36+RFNKZ++l3SaXHZ6jI6bP7CoKghJAbb/zr6b/Xk4m3DZ7duSVUlFnNZPhuprbUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ij2BzHbH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 725BE606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 06:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 725BE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ij2BzHbH
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-7309ee564feso1833300eaf.0
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 22:08:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798092514; cv=none;
        d=google.com; s=arc-20260327;
        b=Lar9IlaSzcMCEd/ROvfjE+JmuE5ACtG7tQgohcdVcSGnYddOM1IuVWOiFjrI5Kvt2o
         J04q8vIEmY8+KiM8C2lY6z/xTLTF2IaH2YfjwHRS3djnqG8JpbFTaD9HqP+vQmofQ1dV
         eoQcRJd1gi3zUXBMUdFbec746mpBGX08ubfzpmi461xnnI1F+4okZYO973sA+3KU/Efv
         pqtZ2GeNToA9MXN9Hus3P7mhif2YHV5Q/mUYzXiDyjZUEVO31TK/jS/4E91fQrPyAKxF
         Gq0j/EEbB9NhERat1BnlWMElbTp9dwEdsASFkXnO4JP04+pjwkp4AHG2GmyyuB3nHNd4
         YngA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zZHZ/RO+t8GVa9MYFzZkeaNKFCSzdhc4NPtrtC7C9mQ=;
        fh=wZxyWgWdgU7AWT0eOJ+oVCNalMRocwMtPlNRoMgVomk=;
        b=Ymi2MSV6dNF9adXWB5iXnuHTU2f8652LBLwNBQW9g3b1TQ7yN7VVZ6oXLTcKhQQ0Il
         E9WWCxrn2vnUIpuP9oJpjMvne7+GlMl6wCjoaP2wC93QET0gmAQo8EVoUuRlP33qLjK7
         1eepmwyRL2bdSjdsNnQ9DHcZelW10xSVWF3zAYopvObU/NftFwKmnCZMDViA2b/wgsza
         y+X24b7M4EY9uxxWKuY2nK7D4asHJHQmHvx5ri3XXclwfoAp8gROzHnh1sdhde7rEI4W
         uEMmRQzIxVOSV3kacaoCPFX24A7rmwenJDMLU1NlxShloZnZvkMl95AQBEYtQk0Apalf
         hAGw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798092514; x=1798697314; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zZHZ/RO+t8GVa9MYFzZkeaNKFCSzdhc4NPtrtC7C9mQ=;
        b=Ij2BzHbHQ/39sd2j8nU+lp1IilJMzE7ZhF8hVNctmU6Xn3R1XdB++Ju4JpbPn7RqeP
         BUoNqQBd8In2vHXWRD6bI0+6Pw8kmZE4Ziiz4Y5qjMkALmdbrFY8lRhRohJii4CnKo/G
         a1o+a3h+BtO2vETpFENCBpVx/tAebJr3eghA1957ksamRDPgSvfu7LMfmbZVHNXtPNpV
         coCisGdEfS0OJUEP7Y7ZzMktFT1KddYazYi9saMDBQePWvs1J3stImGNYECl9HUXHCU+
         SGpXYxRvbf/UUEF+JiPFEyUC9Adnykh4odQciejRE7dqf0Bbx+g+FD0T1hfreY1IGR67
         IvKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092514; x=1798697314;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zZHZ/RO+t8GVa9MYFzZkeaNKFCSzdhc4NPtrtC7C9mQ=;
        b=wY5OLHg89vG0cQKOtDb6yTdNZrMsrEzty6Tfi9QjsdirT3WEtxwRREzvVXFUbfc/7+
         eKtQ1xeAvmAMei2QqXe1UVo+lfyNNsBe8Yb0c5AxuKqAlHgukt9KhQ28/tkjITlTjgSO
         OfBzyvoGyisOOlXO7d1oBfSCi5oWNMgkV7hIMbbX9puorwug3vL/qkWmcv8u/o3/AeUy
         p8MYMZCUR9FkFn/CbpgxIQokJmjhOT3f7gC+aiH/+q6V6qy+IgXekwMLCHDRPoRYpf+i
         MvCtu+bqcO9rAl0CYvsepWaDFhFBtH6u9pjkCzPwp/8NaanmJgEdK+m+2er/dljoJAg1
         7j7w==
X-Forwarded-Encrypted: i=1; AL+hErGDWpbBmxwVK0GGPeV0xr3Jwf4sZJPUzCOnDXhnkByjIYoNKHn/+xiQCJqDH4MlbF/oOd8A0+ygTNInc4nurg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGY5fhMGQpmNtWF5eVr8wNTzhkkbcQKEW2XXoIyqkTUPUFKWIZ9
	64ZVlnUnm5VS9H1x8KAPPYxZl4AB9BHNAp5cSOubRNRn4d7M3X4T0JRnQCYGHSNF7W3QsHK/SK5
	EHPai5Aa65gSJHEsvYHpJxeKmKdqhbv4=
X-Gm-Gg: AZFdTZfizLdoSttWqM98H7617b+EribZznxuRn2dCbxq6v9r0yBNXhSiR2HyROX0MWi
	DbT0WXLNRu6JhpR6L02iuyIM7TWP3kd7eefgzFIUSdNY/xQ5we9iwiBNQkYEfqLMTGuEwmp3EB+
	Tw3B9mPTIee8fMaoYmvyFIPDrdtt1jaHLE7Gemi4YXO43pz+nATE2mGprgbq8UJcrn0Q/c4UxLc
	aFGV+2lem5PSYduarO58VkOUNvQ8GSR5G2h17EKHLBb7wnsf2VlZ78Zg3lPCOWNQCQzQZS8gSC1
	7B61D2Ng6OLbFXo6PphaowwWIQtWQLsmcN2HUK0p7bCF1I3dkCS2Ro7O/MVjPCeVwgI93iOFYsd
	E6IHnxdawQutn+ObQ5L+SgcHanFwQtGJYgqgLDSCDPvIwwrNHalR7EcLT31TB7xr7kNRy35tzG7
	J9709fNZuutHJyW7+MERBQ90Doekw4V36sFPrgED78Ya5/5yf5KKhb
X-Received: by 2002:a05:6820:f026:b0:71a:ee96:b2e6 with SMTP id
 006d021491bc7-7395af6b37emr5819433eaf.0.1798092514405; Wed, 23 Dec 2026
 22:08:34 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213165920.492db17b@fedora>
 <20261214072724.2754410-1-wafgo01@gmail.com> <20261214091328.22ab859c@DELL-MOBILE03.ad.smart.it>
 <20261214104148.2958113-1-wafgo01@gmail.com>
In-Reply-To: <20261214104148.2958113-1-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Thu, 24 Dec 2026 14:07:58 +0800
X-Gm-Features: Aa3M54qt0-_7QZx3lJsuVKQ8t69c64D5uHBhzQp4H1iX7zE-gnH0eyyrRIrUUMU
Message-ID: <CABOQOSWQR3zWzkQp6xrx4=jVuVA4zY8rf=KnC37P=B6xxRC=oQ@mail.gmail.com>
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622
 802.11ax MAC
To: Wadim Mueller <wafgo01@gmail.com>
Cc: Alessio Ferri <alessio.ferri@mythread.it>, anand.gore@broadcom.com, 
	arend.vanspriel@broadcom.com, bcm-kernel-feedback-list@broadcom.com, 
	brcm80211-dev-list.pdl@broadcom.com, brcm80211@lists.linux.dev, 
	conor+dt@kernel.org, devicetree@vger.kernel.org, 
	florian.fainelli@broadcom.com, johannes@sipsolutions.net, krzk+dt@kernel.org, 
	kursad.oney@broadcom.com, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-wireless@vger.kernel.org, robh@kernel.org, ulfh@kernel.org, 
	william.zhang@broadcom.com, zajec5@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 18:41, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> Hi Alessio,
>
> (Cc Jie, see the b67 question at the end.)
>
> On Mon, 14 Dec 2026 09:13:28 +0100, Alessio Ferri wrote:
> > From insmod wl to wl up with bss out, some rounds of perical, and wl
> > down.
>
> Ok.
>
> > https://github.com/aleferri/b43-next-trace-tools/tree/main/device/wl-mmio-trap
> >
> > Probably need some adapting for kernel 4.1, because I did it for kernel
> > 4.4, but I can help you.
>
> Thanks, I will try the ARM build. What I see in the vendor 4.1 config
> for this SoC: no LPAE, KALLSYMS=y but no KALLSYMS_ALL, no MODVERSIONS,
> no module signing, and STRICT_DEVMEM=y. So I can not read do_DataAbort
> through /dev/mem, but the module can read it from the kernel itself
> and find fsr_info and init_mm there. The CPU is a Cortex-A7, so the
> A32 emulator should fit. The d11 cores are not behind PCI, both slices
> sit on an embedded backplane, so I will use win_phys= with the two
> slice windows. I will report back when the self-test passes.
>
> > Not enough, I need to recreate a virtual chip that wl can drive.
>
> Understood. Your QEMU boards are all PCI(e) today. Here wl drives the
> cores directly on the SoC (BCM6755, kernel 4.1, wl with core rev 130
> ucode). Would you model the SoC like your bcm4708 machine, or put the
> cores behind a fake PCI device? And does the PSM interpreter already
> handle the rev 130 ucode?
>
> > Which kind of secrets your nvram contains? I plant all values on the
> > fake router board for wl to read them.
>
> MAC addresses, the WPS PIN, the admin password and the old SSIDs with
> passphrases. I will replace these with dummy values and send you the
> rest as it is, off-list.
>
> > Fixed LP, N rev16, HT, added LCN, LCN40, AC rev1. Jie Feng added
> > initial AX support, using some of the tools I described.
>
> I saw b67-next in your b43-next repo, added by Jie on Dec 13. It is for
> the same chip (BCM63178/BCM6755, d11 rev 130, radio 20704) and has
> much more than mine (OFDMA, VASIP, radar). Jie, is this the "something
> similar" you wrote about? On which board did you test it, and how does
> it work today?
Yes this is the driver I mentioned. It works quite well, you can use
the b67-next from the b43-next repo. Throughput is quite good too.
It is the same chip, but I tested it on a RT-AX55, which looks like a
stripped down version of RT-AX56U without USB and smaller flash/RAM.

> Upstream will not take two drivers for the same core, and I do not
> want to compete with you. I would prefer to work on one driver
> together. I can test b67 on my RT-AX56U and compare with brcmax, if
> you tell me where the b67-bcma tree is. Then we can see what to keep
> from each.
The b67-bcma stuff should already be merged into the bcma-next in
b43-next, so you can either take it from there, or use your own set of
patches, which should work too.

> Thanks,
> Wadim
