Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624728;
	b=MYPpkcojNNU9IkvJJhH9C15UQwnp9OX+1WtzwGkVBeskog0sI0aQ0hHOfpaTm+Hh6VoV
	 WgPM9F/A9pDYI57KZltvtIaHP58FNGVafSSVvvp5N+VcWcKBhIC1BuLuwVYgb6GMfpA9h
	 qPRZvarYAxc9V7n4Ub0tUzL8eZdi30acjIIPoaxpAtKBYCLrv46kWESovhHBxtvRlutEd
	 JETdh3b92a1qxRLMlW3+A8XOu2VJGPy1rIrwnTtTkRM4VYJqbY/MrcDKbzg3789MShhHc
	 eX6jTCjEW5MQt/4RWqvdp5CJ0esjAUQ8fsJlujatEECahqXbf5OfOrqpWAxr5RW2IYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624728;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=sswc/pCuvRU5nkgmlgfM+3CDw0J2AD7xocBle2nfSaI=;
	b=hUXGpuOJ9OFefRzmlNZjNgCBeyilEyzgmjC8hr8fYoVEXxQJ9gT/B+TBlH7da/r8dR16
	 SbT08NqvBzZHATsY0NSNaN670P/4Ul/l1ohUrgi6Vc7d4TMngiyZUfYirkYsxjgDHhIDe
	 Ilmvt73M4U0cMnN5IPDuV41Dr4RWxbp756EMNJF5sH15oZNQyCVWU3qBOHrfsi36A8S/a
	 W/8XJsOYp900lgnUjVEpj1tziH/5YL5e8EkZc46NHmTFwsJiKiujaE+YLSkynticRpHpq
	 Tx1YJh/KOc36LtGUM4uJpPrrKSMmKJxTavVlWFAhPf/YZdtT7IOREnyXW4ejr/Dvtfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=gP7Mm7Xe;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CBCD606A32D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 20:12:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CBCD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=gP7Mm7Xe
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b413997581so1232684a91.2
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 12:12:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624727; x=1798229527;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sswc/pCuvRU5nkgmlgfM+3CDw0J2AD7xocBle2nfSaI=;
        b=bU9LIAxcEv1p7ltvlUzVT5FaliAmmA3tF5MI+71u2XKjd5oFhO+r766MA/5waK+/mE
         mgvBkJ9dQzlSnIl0xQ5YqSO3lkMQXRlbjUYYGx9WYQc8IqMYro8Z+hJwYAwJtXp1s65s
         DS29YXyqjDpHF1nDEGRky8wIKQ7sWRwAZoGLgUAa5VX+fWwxcEd7aVRW9xKWG8iJ/N0s
         nfP0aBSmEIWNXAGkOMpSIp4QoXI63oPDsqjBTQ8nDgc9wxbi8yamzM7jWJ6Ee3rPEE9T
         VDcxzt9kDyBa1AfPJCIc3vut+kUKHjPUluPYjXl3m/cTpH0xjBVzbsfWxByFI2HtKRt3
         M99Q==
X-Gm-Message-State: AB4q+uGtJEazFOB0jkIdUvhD9net0yT0P1xEdZzNFTrO3c83P2DnxSIV
	KvgWE9bH5QJvpcztYmL/p34r9TGYwUmBmHJiXWT4i5lEiWjZgtD6Z66kbYzAoPLJBHMqFKeB7bo
	AiTebK9deBTbzF2kGM7w91eXIHB9vsPqBO4eZDsHRPLSaPhpzvQHR9mVjunAUQ53koO6wi5A6pe
	I1PDneIh/S+dKVmoidvmbIPUPPH8jvvm+DkDDCkF+WP8wqTlksbWp2xGVeVD6OdOTKlhhHZgE1P
	asjauC7nPqWnXUat8lxxR7Seg==
X-Gm-Gg: AZFdTZes4e+AZmZIVKRtPlVAvWZCNLuMyEfVaGxhNubBdFBJDURicz/4GAV4okmab1j
	hcPYkWOK9cntXa0FWqB5c/bh+5rTNmUUQlY8mdiU3UFs27XJlOglnij/TA2R71uFqgauQN1vZrM
	EQISVru5Go+TKQAgG9F4sHWimZjiHv4AzVWraTucnYzZM01k5SaYTD/xhimgQBFZ0TBAPyC8Hwr
	Lm11eVL8oMT/z7pk2hNv0ZxWKSpHpxbuyPIanZHiRjvcfsZPj4PXoKuqQSCyMHG/szsNGdo1dbH
	A/t7gCUr0v1Y58FWcM/gCw7DJWbUWb5C9TUWUBhcXrRVWrIkc64WpJc95SnaVL40y1BHFLXSLbi
	fXN/2G7YFEorZxxp3WJfa41uP3ATOeDmyOZGuEZ6sUHRw1gCY2GHihbjWIR0hY8HEYQWQDCiSGQ
	Rrpb7GxlwWjqIaaN/ReWeSK+yrPjZiw9G0hpKswuTQs4neb9u57w==
X-Received: by 2002:a17:90b:3c84:b0:3b0:ae41:2711 with SMTP id 98e67ed59e1d1-3b9701fd80bmr4955470a91.24.1797624727302;
        Fri, 18 Dec 2026 12:12:07 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b98c53f49dsm728617a91.3.2026.12.18.12.12.06
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 12:12:07 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-934963b2bc0so533011085a.3
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 12:12:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797624726; x=1798229526; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sswc/pCuvRU5nkgmlgfM+3CDw0J2AD7xocBle2nfSaI=;
        b=gP7Mm7XeWlz2/ZD/0pZogfWNlwNOBMQWhNQSFu2e7Z5lbLsVPWgSszXwsdtbRrvNIQ
         KHUOGivL4G8VpF6DgyxxPr5zXDyKMW/HToINSYPCnCxbPLeeLJt9Td/JD4ijk4MxTYWb
         LUHroX5MJPtyBnauGglDt7K7wc4VJBo50IJ4c=
X-Received: by 2002:a05:620a:40ce:b0:94d:6c7c:f9a0 with SMTP id af79cd13be357-94f0e97a880mr1218129185a.12.1797624725940;
        Fri, 18 Dec 2026 12:12:05 -0800 (PST)
X-Received: by 2002:a05:620a:40ce:b0:94d:6c7c:f9a0 with SMTP id af79cd13be357-94f0e97a880mr1218122785a.12.1797624725352;
        Fri, 18 Dec 2026 12:12:05 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ab75e19sm723681885a.4.2026.12.18.12.12.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:12:04 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Collin Rose <collinr@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [PATCH wireless] wifi: brcmfmac: use legacy MBSS when interface_create is unsupported
Date: Fri, 18 Dec 2026 21:12:01 +0100
Message-ID: <20261218201201.2230582-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CA+d3OrdhgXy8Dhfi_V=9sEqU=FK4tDzt4HVgOz9Uqw7OTP+8Jg@mail.gmail.com>
References: <CA+d3OrdhgXy8Dhfi_V=9sEqU=FK4tDzt4HVgOz9Uqw7OTP+8Jg@mail.gmail.com>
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

On Fri, 27 Nov 2026 10:31:34 -0500, Collin Rose wrote:
> Treat a failed version query like an unsupported version. Set the
> version to 0 so the switch default reports interface_create as
> unsupported, which is what already selects the bsscfg:ssid path.

The intended change looks correct and the hardware regression test is useful.
Unfortunately the posted diff has line-wrapped `diff --git` and function
context lines, so it cannot be applied. Please resend it using git send-email.

Please also spell the historical reference as `commit 1562bdef9251 (...)` as
requested by checkpatch.

Regards,
Arend
