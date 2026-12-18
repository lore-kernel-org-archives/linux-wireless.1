Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623657;
	b=ROSumL/lQa4FueGBs2123K7MfdG8fzufmFTtim1dG3Yl82qKuRtB0Qb8+7LUtdqr3k0h
	 p7lTeqwIVU4g2JuF5vXqUcwG9Xd2UpDw4NsLgMyrgHP0nUpZU1MC7dyo39qreM/rmZAEG
	 R1Vt+sfWIHkyN8cM82y75TNDE5vInUrE9Il2NbLwzWriO0jeb6fM+rI9E3SPT/ryAs6U3
	 b4ieKZUptchmlB02p80CxOBd0V6W9Up+CLKJV1lY6bz/g5uPU/t4zYUBn8RaUgq2vP9OP
	 AtQTNKgahbKTcfm1eSVYSTC18dEzsnevqGmc447S0Yh/x7CgukiI4F7ODfJL0XBK5UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623657;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=w+FrYx46JGNvq4Q9tKChCQVf3cH21fWF1VkLrVW4gVc=;
	b=NUNY3saMipz0TEF20YRfhb/hOXRBAmrxHf7gTXOHCv+ef6WuJ4yMLzQto4MWoA4xWs2H
	 653BnMg+GJIMpd8RIVCGXPlfqyEojdy1hLbztguyuTI1qOYXAolgk3wnWcb7td8el0RtH
	 4/ZhAIL+XSfk1Ta4o1D0nx8Wz7Sn6ckwPhXeIrj5uL+SNc5ZMWk9g0RBzknb0N/3fCY1e
	 ObFLGe8KMP/WKbEYn6ryYev18b9a5jp4UJafgbWu0pngO2V6VCY1RcxtF4D6qqQaf15o2
	 mwKioRxLTRTp7dMmyXAIvjxri0fb3XOLOfpb7lFkZo7ubmFjxGKIiYxhiLS3I+6gXyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="BU/pqQak";
	arc=none smtp.remote-ip=209.85.160.227
Received: from mail-qt1-f227.google.com (mail-qt1-f227.google.com [209.85.160.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338D6606A32F
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 19:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 338D6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BU/pqQak
Received: by mail-qt1-f227.google.com with SMTP id d75a77b69052e-560203069c7so28926161cf.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:54:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623656; x=1798228456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w+FrYx46JGNvq4Q9tKChCQVf3cH21fWF1VkLrVW4gVc=;
        b=c4lFsqCOPo4ialElbUWe/1Fm1nDkxlFgIIBMryMRHlEI0MbHOiYQDAI7hLGmYf6ZiD
         mYhlzSzDqX26s5MoRiq0HM1DJoZzJirxa1zbJQmjmNnl9u6oREe9zhzrIgsVHyhtioWU
         b2SsToLdHF6sdOvzqBUq2nk/5TRRQcc2YTdovYlE3NoGMxumIzh7yij8bIe922o7s8Do
         9JhvAn6b2ViOQyCIj3smKspCMJmHrgS2r1zxiCRblif5dKTqptgA0c38GkJv5dWUsbGn
         I8zAGpPNIrkYw5/EpzBy7KIQC467H67LesJvJgDD+I3GC5O7AR2YcPUsISHI0rBV1DmY
         BLJg==
X-Forwarded-Encrypted: i=1; AL+hErG9hwWYylrO+c2IdLxOubixvnSALUGmtctMyu+thqXm9eZF4Z3KpQERQn4biXnoQE69Dun7FhOje4Lvt+xrDQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH7MmKRUa2flVOMBnRKzU1aDIfc9Kikh4+yApXYkgTNip29kmzg
	Wesv1KXyv/fpTarfBCvITbCnNFquRPTGAJNhpU7Dg0en8IDXXwuqaC2vJmz7ej05c7KE+eu2NtF
	jCfSgkrurGEsPqq3O6KTveg3m3aMd3X5fNTM2hnYFf8bOZ70SWvyTnIRV+J2FfKvjvfIHLBD+qU
	xKVDvR5MdulD6vGXdbgX+2AP/M1te7IHEl3i8169G6q0nGOCyqnLjaLelTDQEUt/A6DX7MhhW1L
	a3oTWag/QMKlQc4umzfOjuoKlx4
X-Gm-Gg: AZFdTZcrdVwPuYOS+3uqQC/N6W3PyM4/451UjLYdvWRfO4MDRZwKZKeRnKxTxrSbKn3
	M7AP5o2lyB5zP3PXHPJqVvAsot/3LESlZTYyZYljDGzA/34GtVqrsisueYWDDYfGrNAI0b3+3id
	iu6CuIVTOao7dLFPD/gzah+EJhiYcDFS337BgD7LX5qW1e1LHJ5qJwUkJ9bi+Iobcldt/B2COFC
	RqxuIGt081xobuNBQcMSjXKTsRMB9lErtvMXhRuRbw0iM07+SAVA92RS34bpGlw5Oqug8Xx8rV5
	67vlyn+o2uGU4EBPcWxMAQIgxzU2FzX2iAGoSImQT8Dcf5lX8eKefYM/QufyaA36KV+NX3aSspF
	asa9eTJaceXVxEJNqDypjW/mH/VVlc4BST3LQDdxAxpMHPmdbLmacUa0aVDl9NuWLR9p2eiObi4
	uYllnAX5aKQMdBJ5Ac5p+pQDGYTZbbNiavndooV5L5Tjj06G1Yag==
X-Received: by 2002:ac8:5d4d:0:b0:560:4613:e730 with SMTP id d75a77b69052e-56050a11d31mr98218631cf.17.1797623656014;
        Fri, 18 Dec 2026 11:54:16 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id d75a77b69052e-5603e05311fsm829871cf.28.2026.12.18.11.54.14
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 11:54:16 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so2747664eec.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797623654; x=1798228454; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w+FrYx46JGNvq4Q9tKChCQVf3cH21fWF1VkLrVW4gVc=;
        b=BU/pqQakt1Md7GVTu2MKXObLIp3mrxFzFOSiWVDtHQAtBVzBACDW8Nw9QyJR/97Tzy
         GhFpsAioKuE0qR57B2jMx8H52lx9SiimwPe+AAwHJkGNT6Bfvbec9T3zGfZgXXd/ImXi
         bSkr+l8xy6iif6TOjPM/1KjCHIhNVjKkVvZBI=
X-Forwarded-Encrypted: i=1; AL+hErFEeO3EurZEYZJGk+9HL1WvxVXTF03INRq57LcT+89ZICcN/W401nyw/eSivCGWRoj7eYFKTpWC8U0rGZXKVQ==@vger.kernel.org
X-Received: by 2002:a05:7300:df02:b0:38a:500b:e0a7 with SMTP id 5a478bee46e88-38a72585177mr9207605eec.9.1797623653908;
        Fri, 18 Dec 2026 11:54:13 -0800 (PST)
X-Received: by 2002:a05:7300:df02:b0:38a:500b:e0a7 with SMTP id 5a478bee46e88-38a72585177mr9207571eec.9.1797623653270;
        Fri, 18 Dec 2026 11:54:13 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f9dcesm30849909eec.12.2026.12.18.11.54.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:54:12 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Tanuj Sharma <ertanuj96@gmail.com>
Cc: kvalo@kernel.org,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	stable@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH] wifi: brcmfmac: validate ie_offset and ie_length in BSS info
Date: Fri, 18 Dec 2026 20:54:07 +0100
Message-ID: <20261218195407.1967645-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130212432.85591-1-ertanuj96@gmail.com>
References: <20261130212432.85591-1-ertanuj96@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Tue, 01 Dec 2026 02:54:32 +0530, Tanuj Sharma wrote:
> Add validation ensuring ie_offset and ie_length fall within the
> BSS info buffer before using them.
>
> Fixes: e756af5b30b0 ("brcmfmac: add e-scan support.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tanuj Sharma <ertanuj96@gmail.com>
> ---
>  .../wireless/broadcom/brcm80211/brcmfmac/cfg80211.c  | 12 ++++++++++++
>  1 file changed, 12 insertions(+)

This is a long-standing hardening issue rather than a current-cycle
regression or confirmed high-impact security issue, so it should go through
wireless-next.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
