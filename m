Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932157;
	b=uKn1nTCdcpu27UltY++DWrtLArEVzG5/abFIc70OxA6ohWHAy1DfV35JpsSOQvN9QfLK
	 jCmgEF9mu/TK1VBHpYiuJgiyPBTpgXYnIP+s0HJksJRZWmeZSjAifXafCFKJ2gFkOVAda
	 EGV9Trg1BqKmbbCUtidAJb5detVYgwNn9Ln+7DBcX8mUgp4Slalnq2km9Pw4Uzzqvyf9H
	 oRAEkBh0wcxpDoecgcu93b9Yz0i9+8SSTgsLp9NLXGi0QxvKzsvpr8KLYWn4czWYiXOQE
	 6WY3rVZYdqZJmV6TOYnk/6RTS1U79INHrBzwyWpffq4Fr9W5dIkZR3kTVNaAWTQhTPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932157;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=T+cI04Gqn7BbUjnvFOxPy0CTf1pJSFTVSruKZuYVZho=;
	b=5MkB+2BlSRUe8zca8Tg5I/84JBYCZEj4GTQKlRZpVThH41WtQTBpqGJFCEupQAGprsAa
	 IewjSKJ460hGMN3kzgUOds37tjJLLJrX18xnGrFvNDU1ZN4LbESS4t2cJhE+ccAKBHK78
	 AfAsUXHMzvUE/+dGtEuk7QXjRg+Lvq7po5s5Tc3V0r7ZRKyPZfMzlW2Ue4tOvscKuiiAW
	 7hfY8m5djPC47vtNldR4NTM8nayIkrd3wR/gjQUX0EVG0Mw5CfXL7IZdsD1jPFsXRKmGB
	 nAJG9zsBNqCTvwvM24Q8Gvi6LmaArJY2snKwKqpzTwRflOitBQImEek0/XBQAKTRnZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KoLiBK7A;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8648606A337
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 09:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8648606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KoLiBK7A
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3bb815fec7bso235954a91.2
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 01:35:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797932156; x=1798536956;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=T+cI04Gqn7BbUjnvFOxPy0CTf1pJSFTVSruKZuYVZho=;
        b=215ksV8BG6XK6TTR+QhcOPBMvK5PbSTTWDBZZTb5XPsobUfxyEnBg7dU3SKrrlTk7D
         XwJGGQVuTe7FJH6A4nlT035A55Dq+5DuHm89MqvtjunA/Qz6WnxYbZyh5SheIrcSeUPY
         OZt43rZvNoRaBAh9TCsLDDXUh5VIA5eFA36jY4JxdIlVxcFgqrdXJTj7SQDQZovg0MHt
         S7aREdCQOjGxI1M93Uk5PTH6v1IVhEXLjtYN+dEMUKQO0ENv0NqtS4naAT5Nw9X0ykgK
         5Or6y/uchJIAz2HywYSS2Vy0LD13pPJmTE0HzbgCkKPDWnBt/A2vsZ4hWd/S/mR10rl0
         lLYw==
X-Gm-Message-State: AB4q+uF3x4NwktauJ2V9YgFyNj1hdCJf8BOGjkwPvfvwmQVrovVT3pNn
	qwBn+j44IVkOVQvxdv9oaRSfrnhKLKKLYF8FCtQx2Y/k8mxmk/1Vl8ZXjofWosVvV1jbNj/rJje
	T5Pe8qmYO/EzRnvOh8zb2g353/g1/wO+PsZ7hxZaGhjR9SYxcpqXmjJWEPx9NqSnF+Dcw4IeJk1
	fi8n27hhRnmP6q5VeDrDTTQEm7J/xGNzbrfquQ4XXR5GKHmxmPxeT9eVzarUyf3sXh+O5jqFycu
	B5EOlCiQ91F+Svkrr0df6iQbKoh
X-Gm-Gg: AZFdTZckaZhwlc4gJdHe6LJcM6SsH6YxyAzdsgZSVOQLy0N/02FzUKqnRCdiSFcWPFS
	m47yD4tsXKIjaoIDXRn+PVB7wimB3PnTvg4Wc2PshOucYF8DWr+45sM2mdXP/GYVYWQQRJIyWE7
	LqCB8fdfqVYbngXdfv65gihth+hh7TqKZ4SMJcj9Qemz3rvBSpfWjtO96SOMvYBL35KYDGfyfx+
	KjnkkGRR8A9aa56/03p+7K0eYzmJhmTtJbtM4ma3PfkD3oA9zfDJ2fRqcBURxq2vzFDilJ6kBN8
	DukjPkoo4Ts+1gWUOMfOz8v0U6ePshVe6h0BnGMMdQVPmSbv27+A5/KJenCvR3nkIQtBneWdRol
	SkrfCl4bR4/vRGn7qPhsmuG9J0EK/0c6zE3HJVP4Tt2g8uFoI/Y7o9/1KwmXAWgl+xcbt9oFIyj
	lGueTt5MxP8BZtCNOwXhOgiAt2jdleEVyAEnWRWSCEqozg19+8uEJb
X-Received: by 2002:a17:90b:4b89:b0:3b9:6402:1e5d with SMTP id 98e67ed59e1d1-3bbbb49da5fmr1366941a91.34.1797932156006;
        Tue, 22 Dec 2026 01:35:56 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bb96eb5acesm1070819a91.0.2026.12.22.01.35.54
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 22 Dec 2026 01:35:55 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5602c9d9e1aso7200971cf.2
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 01:35:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797932153; x=1798536953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T+cI04Gqn7BbUjnvFOxPy0CTf1pJSFTVSruKZuYVZho=;
        b=KoLiBK7ArChE2NeXd9lA2Gna+Y4ix27n2A2y43YcV06pAlS5Ib/3/Sh+h5xit8G1jb
         pdp0toa0+r0yUg2KWvmJ21UxOOuVSZzczBIpMhQ+GrUPxahmmieWb6RbRGHqj5zp7ho4
         PQ9c0ONtXuEHPn2+WtnZ+bYsrq5Ns1xTWt8LU=
X-Received: by 2002:a05:622a:356:b0:533:33ed:c39d with SMTP id d75a77b69052e-5608f3be230mr27171731cf.7.1797932153468;
        Tue, 22 Dec 2026 01:35:53 -0800 (PST)
X-Received: by 2002:a05:622a:356:b0:533:33ed:c39d with SMTP id d75a77b69052e-5608f3be230mr27171461cf.7.1797932153107;
        Tue, 22 Dec 2026 01:35:53 -0800 (PST)
Received: from [10.176.2.139] ([192.19.176.250])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56073e16097sm70747041cf.22.2026.12.22.01.35.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 01:35:51 -0800 (PST)
Message-ID: <4198bc42-4729-45fc-800d-646132caffb6@broadcom.com>
Date: Tue, 22 Dec 2026 10:35:48 +0100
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
Subject: Re: [PATCH wireless-next v4 0/6] wifi: brcmfmac: AWDL for AirDrop on
 Apple T2 Macs
To: =?UTF-8?Q?Ignacio_Gallegos_S=C3=A1nchez?= <igallaecus@gmail.com>,
 Andre Eikmeyer <dev@deq.rocks>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev,
 brcm80211-dev-list.pdl@broadcom.com, linux-kernel@vger.kernel.org,
 Sasha Finkelstein <k@chaosmail.tech>, Sven Peter <sven@kernel.org>,
 Janne Grunau <j@jannau.net>, Aditya Garg <aditya.garg@linux.dev>,
 Dawid Wrobel <me@dawidwrobel.com>
References: <20261208122902.176043-1-dev@deq.rocks>
 <20261221171725.165203-1-igallaecus@gmail.com>
Content-Language: en-US
From: Arend van Spriel <arend.vanspriel@broadcom.com>
In-Reply-To: <20261221171725.165203-1-igallaecus@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 21/12/2026 18:17, Ignacio Gallegos Sánchez wrote:
> 1. "AWDL awdl_opmode failed: -52" shows up in the kernel log a lot.
>     Per 400 s run I counted 207, 120, 106, 0, 7, 9 and 39. t2-drop logs
>     the same as "AWDL sync: Invalid exchange" and tries again until it
>     is accepted. The transfers completed regardless, with a third Apple
>     device nearby as the AWDL master as well. Is the rejection expected?
>     If it is, could the message be a debug print, or rate limited?

Any iovar sent to the dongle which returns an error will show -52 error 
message. If you built with CONFIG_BRCMDBG you can set debug module 
parameter to 0x1000. It will show the BCME error value received from the 
dongle. That may give a clue what is going on. If retrying works it 
likely is some busy indication.

Regards,
Arend
