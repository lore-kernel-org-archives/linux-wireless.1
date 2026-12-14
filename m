Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233252;
	b=2qJDqWNw2Y6+wT58kH8UQmuzu0/V3xtPK8AiR//Q5XxMVq5h3/RH51sLgm41Sr/NR38l
	 Wdje1TePmSeh9Pg+ZeD7voOuVL9j4vU+Ifc8hJanG57t3QphjbW3xM+pvYzB2QvuT16FN
	 DsW0Ql6oRzFHfzU1WiWDW8KyIqdKO4KvBvg7e3OpJN6HUbk78k4dAHWTz+Ok/ixxLICGu
	 7jeB23hwHeeL0ks4afJciB0Tgj7VtI4c7Sldy9/igKLTNV/yRwSOemVwyKFBifzvd1KP8
	 p7iCy+Z0FC4wpjgD00F80lZoc9katuN87gj2Nk2+wJUcsds/c+vLRXNOoWwLk8BA5Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BKO2oKikH5OGmbyNOw3G2kkqazKZx2eytpm30qg/bHI=;
	b=0sNqnkc8hFeC0LpN8U1TQJNd7ctmVAH4ILZL3Oia7TgyiyH86s9b44BptWH/ISN4Csgk
	 90aiGqxRRKOGfBZKNcJMPfur57s1QHtAXgeIwpqlkZNsWUFE+z0B9fiqKVo1WcAeFGqAq
	 Kci1VpCrBp5iwUzexH243bSELJrLTUKP//ipm0dhgVqd0E7kI6zKrn86wJbJoV8w/ao5R
	 RI/bRUz9FjFp/rTzLvENVP8y88a4ibgka5Ozj3l0FWXmXstoYtQu0MS4QTBXg9fv9yyEF
	 A7EOSKQOkq55Cs6Cyrdy2VUo1Hz0gI/1vm4Qjjv5OzatrGvmjUknDRtajAaxKbj204w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aQXsbT+M;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D39D9606A69E
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 07:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D39D9606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aQXsbT+M
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55d67e5a29so439168466b.3
        for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 23:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797233250; x=1797838050; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BKO2oKikH5OGmbyNOw3G2kkqazKZx2eytpm30qg/bHI=;
        b=aQXsbT+Md6UoZEjxjIrJyZQrvAww9b5nfEYC7aSz5UQWEI2dcTWYWFU7X3wNenZh4M
         E/6Wd0ADWG70nSGbfs+0uTWLkWKRhQ5lwV2BmwwuwSNSdpsAV+vM8EXQZsWVAQjlLpaP
         UWtBHr+6P/fzzgFWsv1n6faYHjmjRkyO6nBAuAqH8RKePdJeUVHwQgzqPnfJz0VM9QBD
         b3WVhGoFSK49bSvaRZZ4XUeeis2Nbf3G6n2L0OD9sK/IsV/IQfLKTEoG1cbBq0OBj0HJ
         lxygNXLxi5vAWKTbm0gnPSyo6Ll82cnDhQ4tk6JDm/dOei8a25Ea4Tq/82EBaFQKJaXY
         vjaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233250; x=1797838050;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BKO2oKikH5OGmbyNOw3G2kkqazKZx2eytpm30qg/bHI=;
        b=RlOOi1f5nSEfXCY0D2Re+6jhCKp60hiPQppoxH57D2eEOcGtGxdVqpQNLt180UiBex
         IWm6lMKx846cv3FKlOOaPl5LCwoFRNckxzj5ZIFp1SAgj3dZLwztmZuF+fpyhUec5bJY
         jzEmTd0zT+uSJyaHtxpclfrIcW39bjJCCSYfLJgG0mC/9kNVgwM/rD9B2d7lsbnJezCx
         eQSoixidxtxKCKRIhBmDFSsdX+sbmWdcEEXJuvSsUKE6tnGAZvWW28L5lHrbRQmysLt8
         VHrtpa5fsccfM0eeNE3uVoWv4A4Dtu5qrlFljosESeqMuF+Iw6HuTtGAG8M6TjcQjlLI
         Ejmw==
X-Forwarded-Encrypted: i=1; AL+hErF8rJnMFyh/9ALZCPXkM5IRucTRqsiFHYDZ7xfnWxLssqLCUKRGNCcUNl2YxNHiTdoCh6aXv0TFIEj0jdMrlg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE5H5HWMNRVLLmwEi8NUWYIGswDlMdF3FWuNEXIXCpkDjp63iGT
	Ljh6WN191b2GPbhao5WoLSqcU+xqMBYOSraXscegyVN42xjpj3RRuxFG
X-Gm-Gg: AZFdTZefdPEuybLEdUzt3CJQ0W2qkJLwS01mpJUmq6n9k/6L7rWxZfyQWq5R+elZwgv
	vdtTEQ4hAL3YM1XKRmNPNybTwX0iVxPqk81qkKsJ9we9qdiKD/+85VDCTWT9/GB+DVKK73ZF5A5
	smCAsEdh4zd9A1yxOa98xFXoyVOSJ6hwtSM0ecr2RKIgYhw/M9jA5xKozvL89et3+se5pvvygoF
	iOLBrpCbF4eJvwTIxvgzD9N/wbLoT9fAwUy844iho7pFCZHbbwEr8zXnI6Y8sYeTTzj9OnHtAGL
	WgfZHRXOVcBvd5qXDmMQSL+63W6phjVvsqWuIOy6EBI592C/pEkrLr0IsHpJBD5J2N3fmAatJ/O
	e1RKooxoZJLKuG70mM6AJ4O/jUJ6DsdsK6DW17hdNH0KBs5Y7Pnjr5lxHNwz07ZzUCYsE35gxhC
	eVEAzUVYGbn0+VRIJAMIPNAoRMQ3TiX/rE3eDaK3/1YxtlDEk9AduVCvNXtT01hoX82VFY4Uf9s
	c2lUNtLA/qMRExfeTF2m1YRps0LH/G/ILsRBYBTKTMs41Q73gf3O0uaQWTiHcrhQSvhrrlY4kt2
	oZ/GYuaaioG03Ic+2cKMrr0tmQ==
X-Received: by 2002:a17:907:9408:b0:c55:8b99:e60b with SMTP id a640c23a62f3a-c55eddb114dmr365688666b.48.1797233249609;
        Sun, 13 Dec 2026 23:27:29 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017fe359sm145637666b.75.2026.12.13.23.27.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:27:29 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Alessio Ferri <alessio.ferri@mythread.it>
Cc: anand.gore@broadcom.com,
	arend.vanspriel@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211-dev-list.pdl@broadcom.com,
	brcm80211@lists.linux.dev,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	florian.fainelli@broadcom.com,
	johannes@sipsolutions.net,
	krzk+dt@kernel.org,
	kursad.oney@broadcom.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	robh@kernel.org,
	ulfh@kernel.org,
	william.zhang@broadcom.com,
	zajec5@gmail.com
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622 802.11ax MAC
Date: Mon, 14 Dec 2026 08:27:21 +0100
Message-ID: <20261214072724.2754410-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213165920.492db17b@fedora>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213165920.492db17b@fedora>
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

Hi Alessio,

On Sun, 13 Dec 2026 16:59:20 +0100, Alessio Ferri wrote:
> if you share a mmio trace (or a mmio-like trace) from the proprietary
> wl with me plus your nvram, I can try to generate the proper
> calibration code, so it will actually works on other devices.

Thanks, this sounds very useful. Before I collect data, some questions:

- What exactly do you need in the trace? Every register write in order
  (addr, value, read or write) from wl load up to "radio up", and again
  for one channel change? Or also the PHY table and radio accesses
  (they go through indirect address/data registers)?
- How did you trace on bcm4352/4360? I guess mmiotrace on x86 with
  PCIe. Here the d11 cores are inside an ARM SoC and wl.ko is a closed
  module for a 4.1 kernel, so there is no mmiotrace. I would need to
  hook the vendor register accessors myself. If you have a tool for
  this, please tell me.
- Today I have register, PHY table and radio dumps of the running
  vendor driver after init and per channel, not a write trace. Is this
  already enough for a first step?
- Which NVRAM values do you use? I can send the WLAN related part
  (pa*, rxgains, tssi, etc.) off-list, without secrets.

And where is your code for bcm4352/4360, so I can see how you turn
the trace into calibration code?

Thanks,
Wadim
