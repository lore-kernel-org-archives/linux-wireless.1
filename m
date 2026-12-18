Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594493;
	b=WFxSZMDNwix/IJTYbXcteMcZDogw/SkpVQdfsQnulw2lPqTMy+mgQ4B1WjpVJAbCpmLI
	 6Tp2Irchk+I+Q+co1M3xabqEGr5kJIfO8x+sHO4fF2z4C/RWYczSIwx29riHLBmqTTm1k
	 5S70XtZhwvre4kf66bINl2efxJcyhNEXgeln2uNcrCIxnmA+jL+dfQmPDoLR/zFI5hu8Q
	 +XUjpgFNxrJ1w0+RNoK4ojS5oemumI5jrXwqjg2mMUPYbsvImEfPw0Ko3gpe6DMNz+W1v
	 Ntljs5G7l8agFAlohDqlluPTd55NI9kz3QuxjA3uWVaOEv5MfkGg1kacjyiUvqzwRvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9aCZUGHg24Yom94hlnszRW9QVWqZSS0CHruNfoZybR0=;
	b=cS5HSwc/5LKQLosvyyJrptZ39Tj+QbuSc3sL0C8nLZE5jvNDbiy0elsSlObKVZRGdqyi
	 3n6O/7cbAu3Nz6/FlOzIUqn+y1JKJTzLpc5q08r8SIeEFw/Uikr6Tqv3tzndT7KXZIyrk
	 oQjC0YHoyH9ma0eSF7SBZgBpckvwegzwRq517d0NvJRtmOU6hKZgXV9pYJYWsm57RuPhQ
	 h9U6a+BGjFIF1sY2yTCnKPy/m6iVpVDtDvly9SoHAYfjSHbXclSW+jzGZ7B28ylRKv/HG
	 5De8TmClq2mlTmAOV6W9c8fRLTCwEMwJIdsO6KH0Qyetk58RAaDUQRnqv9WSFWG/aZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cb1bEDAs;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C2F606A32F
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24C2F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cb1bEDAs
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55e785b41fso272288566b.2
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 03:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594486; x=1798199286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9aCZUGHg24Yom94hlnszRW9QVWqZSS0CHruNfoZybR0=;
        b=cb1bEDAs9/YoCVdxTgndZmK5MC3yN9adyuDRYLDnJTn85+gFBEVxehPnSeg1ggg9QT
         gP1QwsuQEEe7FzyCmGVtf5yUxp3yZp02UZ3cwvB4ldxxk10GVk1bltNPYJ8+ZYUaunx9
         z4qWBp1g8w+yQ/74Dngj40O9zY4tjGPKtuTavb91RhYMl1wZSLdaHHKudtBMSDbi2Oxu
         dgOGtq9z6XFm3eWv8rRqBBLgK5PIC5IRgFcQa6L1SelGiGGkDbWYpGr+vuSrHEyMC4MX
         wjDO4hb4cgdZJmgibccIG2X+F/7IFLYd8faeSuLr27lhq2wZQ0170SOL2f0EtfOQhQxb
         Jm0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594486; x=1798199286;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9aCZUGHg24Yom94hlnszRW9QVWqZSS0CHruNfoZybR0=;
        b=Q3q87t1FE5ZAYQgGQ4i62UWB7cm+XdU/oblDiUdCQUyxLZC+AnN5PRw5LfzPhu1kwM
         /huFUtHeuiOAshqomTmGVpBwhtHz2PeLtbFD4n5UptRDIdlBF9wfDmPPeb0NaiA8VGZ/
         gEgu2pmBbVYMqf+E5TDSBVDoVC82GAD58EHb9ZzvTpjKB4PPy5rrsruPd3UkVcqVAgKO
         ChdOYKD0paYD1f1UjvtCMmk8qqIbZH9woqLr01T+6Tt/knvg+PqAbsJFLuRyYkpDlhj/
         K1j2Hy9JOtHB8JGbVKHZviVFW0s920Fv+ef2x18yNDYlLvLOTIhhc14oOj4ChaAos0It
         npbA==
X-Forwarded-Encrypted: i=1; AL+hErFvEUD9AvTNb1hV4VUhQWBH+Zro7FL9alMdIzWVu6TpvtQp3k84Ay6e+mYf3TtoTze3RDM/1e8fdOsKkdsZVA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHo7tBl25/cMwrKICqOxyAaYgPO+ThqAUO8D6FC7OrTlQRzCk8u
	xUtOcTf0lFeTjS+IcAEsAOzrxEDWykKa39T8bdw22hkPy9ogDsIB1+PIBUchdpu4wQ==
X-Gm-Gg: AZFdTZeQkrapX6GvvJ2IyL2qbBGejm2TM9WsK9wnwo5xGUYCXtQtNdkqGNkXaE6/jtG
	85I+96a6ybNtGVM8PVFSfJx+1O1e9llJuXTPacQIxHb+ftZvT3zM742czcoVLL2yrhDzHl+1lBb
	xrmDbqss+SF1L7cG792L4JZAqXcqs3smH7xALK9AIS9MtPe4M9DAYjx4gwVgzXE2nQRepuI06Vj
	/pRiD3ESLi/spWcHywGUp2IzXupy7CF+YbiAnPJJ1dbkd9pS3dHImprPgdv4zLOfv/BA3B1Ng7T
	6yhj7Oz18IeFuwV9kkrVCr4D+5jGFX5c6KZI8LMNs3CbXK5b+J49qBkMs0AXz77tRPBLzjluESp
	HcP0xaU1RdVl3U8R5QW63Z3KNo3uBKJmpSEie7bCEIq91qK1q2R3jzwjJqvKMwPf8b57Vja6tOn
	faOZ/gDE6MeoB+9BbQ8UElmIWfTS+iKirEMeogMPhgDdoD/+0tUimMaucHHAQeykDiY7oyNgHXI
	RX2F1R4TWhiN6gwAcRroqFijitZVpocmhIEgvN14sOzru9XnL+kDFZIN+RlR1Mhb1bOUS5sFv9H
	Qzfeba6v8LHFKD3c8HlEoRAnzWbh8aFPJjG+NqYZoAgKaAduMhKEDO0cUtBgS3TOd7bPUF5CnLH
	moxb3LlMWuneOhnUCOFL1CZ8B/1FBHoTu1cHjF2pAlYbAVYsqfmXj+i8ZKPoqmQZxWY3YlWbaUT
	TQtOUi02iSIoZUEZUx7bHAH7/B2xLzXP9CCI8Rit+BMg710o3/OOxojTqfdjtX1WNcZBguBTv5p
	Q21SZb117elBDci9mDUpPrRkhJyCyUYWRzPELxrr+F2nYwiB3e7gdJ6o8S6DexKNIvFTDIwxPYm
	UUvcGYnWBp5Q9olJyVTo0DROHnE7rV8pIRQx9mlhwjCOdyZpyfaxdXB6
X-Received: by 2002:a05:6402:1d53:b0:6c6:2dec:7013 with SMTP id 4fb4d7f45d1cf-6cb34d8fd0dmr3159062a12.7.1797594485696;
        Fri, 18 Dec 2026 03:48:05 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650e7asm3814084a12.7.2026.12.18.03.48.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:48:04 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: george.moussalem@outlook.com
Cc: johannes@sipsolutions.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	jjohnson@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	linux-wireless@vger.kernel.org,
	devicetree@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	vignesh.viswanathan@oss.qualcomm.com,
	varadarajan.narayanan@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH ath-next 15/16] wifi: ath11k: define userPDs for QCN6122
Date: Fri, 18 Dec 2026 12:48:05 +0100
Message-ID: <20261218114805.1395321-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260923-ipq5018-qcn6122-mpd-v1-15-86729521a75c@outlook.com>
References: <20260923-ipq5018-qcn6122-mpd-v1-0-86729521a75c@outlook.com> <20260923-ipq5018-qcn6122-mpd-v1-15-86729521a75c@outlook.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Sep 23, 2026 at 04:05:21PM +0400, George Moussalem wrote:
> On IPQ5018/QCN6122 boards, the default mapping is as follows:
[ ... ]
> Root PD +---> User PD 2 ----> QCN6122 5G/6G Radio on PCIe rail 1
[ ... ]
>           +-> User PD 3 ----> QCN6122 5G/6G Radio on PCIe rail 0

This is only the firmware's fallback, with reset GPIO 18 for userPD 2
and GPIO 15 for userPD 3, used when the host writes no userPD boot info
(SMEM item 507) before the rootPD starts. Nothing in this series writes
it, so a QCN6122 wired differently cannot be described by any userPD
choice. In OpenWrt's qualcommax DTS, CMCC RAX3000Q, Mercusys MR80X v2
and TP-Link RE700X have it on PCIe rail 1 with reset GPIO 27, and the
RE700X DTS notes that without the record its QCN6122 userPD stalls in
the firmware watchdog.

> +	case ATH11K_HW_QCN6122_HW10:
> +		if (userpd_id != ATH11K_AHB_USERPD_ID_2 &&
> +		    userpd_id != ATH11K_AHB_USERPD_ID_3)
> +			return -EINVAL;

OpenWrt writes the version 1 record from qcom_q6v5_mpd's ->load() op
out of a boot-args array (your "remoteproc: qcom_q6v5_mpd: add support
for passing v1 bootargs"). Here the rootPD is booted on the first wifi
probe (ath11k_ahb_configure_rproc(), patch 3) and the record covers all
userPDs, so a fix needs each QCN6122's PCIe rail and reset GPIO in the
binding and one writer of the record before that rproc_boot().

Julius
