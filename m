Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114381;
	b=GMPSxF2bzN6dRgJfmbKLzwIerK1HcWDqBiuiv5TfIH6VOZ4xmlVsPPoTBh118hH/CM4I
	 1VCo7tCgS6Uu3Z3iCKGjWoUM4XUc1wMYNmrxHqAAdBeRMefNpL2KAJoeEaqNGurwCOnLk
	 1yI13fPOz4UH8quuZS9p2Xpxv1FaYcwrKhRzNHwny2ZLMWyHKfTO9dTWelOeCCL2onQda
	 fxRg0OnwynNe1oIYLdsZvRexgOYIJ0mN+P/vnmkshTqSBFlwxFTln9dPF9z5Yk979paHk
	 4i2nfBhDv+3hBRynjOBLCdTXdL8mGbXrIwR9FDlOf1N26DziG6g2G2ANuPil1Pr1UIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qJ6/UamhgKl2Yb0cFKSEtEk6Yb5YxejsIVbbrV6J5tU=;
	b=OWcJKDOJ19Ir225HyuddMM4XOdc4tQmbCCGEE66uuaAfPbexgmUjMDmkZolImsmKLxI7
	 s8owUuat8QXIK9YrSmPvWcvuZVRx/6nPUkG8XGwP0k5uWVq+ut59ZFWlxEiGe+Er5Hm4f
	 IAMG7jpXJhglK7yR5ukBEcGIgkdvjvATwkhHbEsg/vAO2aGyiCPuWgs68rwKM3+0US21F
	 ro8QHJafW+2FQhqsNnDq50u42PIcz99CgLcr5mTeo9bdfXZ3jmr1p/FWcqTVpcpBrdZBT
	 W4dX16LXCxMqGR3yN7OdtcOgzerR3njyxfAA5QgwCFSEhgYOzIvbF2rHjNPYhiuGUpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hOr181q4;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87372606A325
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 08:39:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87372606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hOr181q4
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so53564115e9.2
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 00:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114379; x=1796719179; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qJ6/UamhgKl2Yb0cFKSEtEk6Yb5YxejsIVbbrV6J5tU=;
        b=hOr181q44NTknAfZGb/jOxQxIqj4tmvE8j2P+bRlrGMs13tRA0/5Ge65q+7hmsGwAf
         CQhxHBxyEc3SL1hMKXEL5wAwj2lfMs/CXrDrwf1sQgYaeg0Vuz4wNTAiK3DYhlWFtBCa
         EPUUYPnN9C28Rk51rChhqvGKlhId5pF71hZSXf59Nwe8B5lIJGBd5ZJae1deDWxWOoAV
         EyxXPQxT7nSBFuvPUrH4gXYvZTUtSRhmogE/iX+0I6fydc5XXKRnpyPYwL9o3LaIBDMc
         SSn19//WUD7ZJPfOHdDJX7bG1FgjBigHUtrgB/d8Agm5tJrn4w1ymhm2XKYaKzPt4kLO
         NoeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114379; x=1796719179;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qJ6/UamhgKl2Yb0cFKSEtEk6Yb5YxejsIVbbrV6J5tU=;
        b=B/vhH07GK2b8/gnijiulWsY/77ej2v8v5XLt19qo89YKe+4enEbBxNkpeL4i5MM3ym
         VQNT9jVhLsVTyPpuSVnkIJRcO4/vNTaMF7+bQElAzWs+C5KDmcLBAcwKrUm73j9j6+Ar
         DmM7BlmriMnORh1jpG+n/QqjDXVDZDmME+HBkNcHGfRRSTP/D0Uvw0EwESDmCbsmSuyG
         X16vxbikn8StEcAeAfYA5qTPY8BR/UunYq1b0h2Zyn3mvzqtZ+23X+mizabT2jQDvLcN
         Lc9RzbHlxNHBct2UGwDYpAitAtZFwSwPrYrupw2510dcyTuMoWE5nUhiqdLGQpvlBP7v
         Su7g==
X-Gm-Message-State: APuU4Z8u84BUbR/Nri4Ye0Ta9TRZWyfiYH+AC62yh6nqkThWtpAfyLXB
	2as8gwHogilAE5Cu6LIwgV0fZXQ3A+PfqFlw511NFdw6YXNMWB+8d+qZRC7CFvtoadg=
X-Gm-Gg: AZFdTZclxcBIgv0a2yguP/JFobDCbOFLCWvSm+DcwaGqPjHMKukCagXWIpqJA7EWBPV
	n8bJQPf5DUoe2B890mLfG61uxxdHC0Ej54n1BKNuHQvigNjURRurRJYNsS7msfjxEpASttDLl05
	jqNpNq0XSOFl9Bmio59Bs2HEfX6IYySogPSHskdrIOioTFTDfX4ASxjWpoIVCwbxIR1y3dRRqCO
	KCo8P8FCSnCQ+GwvEiGkzCj3HfczRFvr6QVkpNu2Mr0kHRBwMLDqfgzy3EWunh/EPXX7I9GUJ8B
	pc7dXq6jZYC5fVK4FOv1A1msOoRoIoSLrdqKkgMEjtBLxSI4g2/poXo8nRLk0kRaN60cRulOzhB
	eG4p4F2ojPe4y1cx/h4B+1nHuvuNn8bAHM2eRoQVxdPPT/YbWTl70U2iHBuuAskPkZhOdkVn4De
	0P9jbZlX+aTpLOtNaPrlIEFn/Y+Jz2OG9+Pie16iY1lxF7v5VNK1k1WSxL6250LQuoQcXxkDcFN
	/Etsu+RlIAKXkFWlTcNdtTySQNWLel/DdHcWfZ68RI/8kIOgSS1RtTPt1k38fMYekVPilfKNIKY
	Ktz0/9rYPImxfGxa1WQV2IYUo5b4+LwNP5dyK+6+3GJi6L4wAunAjSdoM9pvkDrp4IegoWhdN1I
	pmIJWnk/gduhIoOhYpKaKRJAv6hhqF1+id+wJ3JUjpcR/YWFP1WWDroQukrAZosH+CGaHhgYIBA
	izflPK3KKO9KzcEtbOtD2d6WNp0RuzUq6UEQMlhL+MhaR4Cnz3w4T9l6ADXtdmh01bJJE=
X-Received: by 2002:a05:600c:a55:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bb889234a7mr689370745e9.16.1796114378751;
        Tue, 01 Dec 2026 00:39:38 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm960109315e9.1.2026.12.01.00.39.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:38 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: Conor Dooley <conor@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next 07/10] dt-bindings: net: wireless: add XRadio XR819
Date: Tue, 01 Dec 2026 09:39:00 +0100
Message-ID: <20261201083900.1-reply-conor@aheymans.xyz>
In-Reply-To: <20261119-cyclic-shoplift-fde1709c7180@spud>
References: <20261119175002.458988-1-arthur@aheymans.xyz>
	<20261119175002.458988-8-arthur@aheymans.xyz>
	<20261119-cyclic-shoplift-fde1709c7180@spud>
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

On Thu, Nov 19, 2026 at 06:01:25PM +0000, Conor Dooley wrote:
> Is this not missing several clocks and supplies?
> Datasheet I found online had multiple of both.

Hi Conor,

On the Orange Pi Zero I tested on, power and reset are already on the
parent mmc1 node (vmmc-supply and mmc-pwrseq-simple in
sun8i-h2-plus-orangepi-zero.dts) so the card can enumerate over SDIO,
the 24 MHz reference is an onboard crystal, and LPCLK uses the internal
RC oscillator.

I wasn't sure how SDIO bindings usually handle this — is it enough to
mention the parent MMC/pwrseq setup in the description (like
silabs,wfx.yaml does), or should the chip's supplies and clocks still be
described as optional properties on the child node?

Thanks,
Arthur
