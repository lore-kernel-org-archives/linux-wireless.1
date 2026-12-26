Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798317153;
	b=QNhRgCWhMBIKB8E+7NbI6rXXUvX06r4+usTh2PVd3+AXmwYzo39AOJbkcGkkNbsX2+P6
	 1iSzt0d3olcaqif2afS0H2oUgw42WROUa/n8Su7MXsv3Uge78Six67754FAjTKOYWQoPZ
	 HRlTdxPiIx/SbwW5XyelTmnnOxSKrG/VjBTyKTbc0hWWlpQjpRdqaFnkAYjhug5fVNexo
	 WdmfIMbU7DM3Bii3wQVdE8BUKq9KIa0KLIgxf3jchNu20Tg7xChU2nCsd135+nkHFmFY5
	 fGUb50YF5ynFuLELVAfNGkhviAwCdnVU7o5w01jf6poafiEHW0azSMyx6RadysJwsaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=IqOHsRqyNkVsFr9bLxZLxqpEPlUggMJyV1gtvf3RLxM=;
	b=l1DzYkTnXX6ihLAyEIn2mw4QFv0gGjJL7azF3roy4Scaz5SaKQNcnhVHLc152wnuzDYM
	 pcBb8ToE/Sf4aBAZ/bLe1ORozsMI7Sdh0jOFOiY9ehS+4sn98jG887t5JquoU/+LZjtIO
	 6SQNeJSbteC+OE7dW0iAyXdNUjbMlUmP0b6JevJuQDHFlX31Ad+9BA1pk5Cn3rIF7Au0j
	 jmJXYiZjZ4CgTovPJpe+8Eq3hl0JluDgZZxDUf6wxqeqPrGV3qOVdlxrLPOB94fbDdw82
	 g+bwi10pOrpkXxxfifla+Yar7GQr/auM0Y77QfmnHFDs6wV+KXzgMyR+vQpdr5Zsjlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=REsxmYin;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA3A0606A321
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 20:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA3A0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=REsxmYin
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso7228234a12.1
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 12:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798317151; x=1798921951; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IqOHsRqyNkVsFr9bLxZLxqpEPlUggMJyV1gtvf3RLxM=;
        b=REsxmYincdN//wfMPyWRLRQPzGnvFm9MoB5tipeHbs4Dd/LoVUQ/4//PgoTe0FEHGx
         eBqqiWIlYh+3vQXX8mZQWV+7TeriIfGei+HIl/8IejttZz5H88a9vEX+HyzYQj8cI3ns
         L+zm1vrpHbA0tMJjnM0/NxQnpN9Lus31wfqKyUjf2j+VoNUECCvPuNJa+GzFyhiuoJx0
         SdtJP4IixFW8NOuqF966WL2FKVwa21jZUp8DCqYgcVbeBscXOyTjfXsKlalVMN9IOgg+
         qlPVPeN77GYCm4FzdRCcgjKLnj3oexKdjC+xXsj9IhgicgYhgk0HudxbvaqpyZcS/Qsz
         3Dig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798317151; x=1798921951;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IqOHsRqyNkVsFr9bLxZLxqpEPlUggMJyV1gtvf3RLxM=;
        b=He3ln14XKOmK/5jD4ng9rNTGFv41FcsuG5JYe/4KVYvqeb1OhgrQmUIgzHvM4+iAMo
         6n+FiJc40qNFE8YkwtjO0Ds7WL7Rkvt8DhvX67AgbvVTlQv50gwDV0cDStFQOxcmD5Yg
         Px3+CrNlDnQzFH9ioeUh+HuljRljRucEQywTppIkNtK/BHT69AX4l8gvItgfTcbqxGAO
         cwGceDJ3oQI5LvUizmU5UBoe4Fb0A4jlQds/8VMWvGy6hCNSYQAxmMFwVngZBgx3nUSU
         aB5co6ctLaWoOckBApeEim/NH3tPHhvunPPu2gleF1uRwl8AxdFytbgRz4d99zYCuz2h
         LYlw==
X-Forwarded-Encrypted: i=1; AL+hErFGP/V+dw5Jk4uX6XhEe466KGlGwljxZnKatgLAIdzthb1qYeE4aGYoKin1UYgfmmFKCL14OOaSLC+VpJuNoQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFZY1Dk9NCbK2JrSt9p281nYrMyx7FlYwRBBVAUBGnRWvupEG9p
	+sIXiker9hAAe0k2P0A8VIlUpbPgVXH23Opk+GeKgGqxQ0TL6lSZrdRIRphgC6MRXmrVrimtx2C
	Lzww=
X-Gm-Gg: AZFdTZcgK53JEmi8aHX9v+21DPWkKp0Nu7Clc1zHWvB8HcDYSZtHVSp0QjwPs/B7NaS
	qwBu37KqqczwPVgN6L89usYBmgJz4Yyzohr61m6w2LkGNOKeIJihJp0DGhdSJUVhS1JtooXoswn
	6Bq6mKgJgFTNx0q2Wf5lTFYNswnD+k1xhCI8ST1KYPcYMGWY2Ique4jh1336E1bQ5nt+YcxAh2N
	g94v5KgYYic9+zeIU/HTn/emzfi0006JxGgAdczB7rta79im+IxJ7igXR11zopa+t5GCl5vL05L
	c9CXSF65evyfuD0LliNsbom7liA20fEUpik4e2CJ8QMO1ToyAqLL3dmV2xzgL5IAQCAt7p1IvZF
	Yw4TKC6/nmYOOVTZD82I8jvrxRPLJh3h55l0mt/jY48JJafLaa4tDsmCcxBJD+3MEkVBFI5JT7U
	0c6059PseFvXrhl1DMWCnSOiRGfsczMHATBtB91sLUaDfKxLfrg3cIbpAeyQRgwcpPXtpgKFkzX
	BcR5ZF2Az10C7xlcmbQr1GeJnU6VEQhoCWqfPeA5iI+ouIL5Oop9yrQv4TVoNgN1wyz9JMxOuNC
	m9yirHxOtLokVC6nAeU67rx8Ny2NhFRixzK4I5a3BsMH8NzQOoEIXBlimx9ZVPtbsF24vi5Hs3Q
	9rdUidGLh7P4D6Uftmh1LsTWzQ5D+hpgN53S2xxKUX0hwp7UWOoqnCtr41t5e+r2htwPLPuemPp
	Qi4Vb5hIR0aTKQnPj00Qx7eWy4XB9lPc6Yi4VVkxT5lCj8XfMKCS95xPLv5f5K7uHgK1ROsrC2H
	W7uhvHdU6+xSe2z0xGKqPbPVtyks3xTU7Ki0tpefm4ArHyH4rGOxDBeYI45IJIKMlN102jRAsfa
	DdS1fBDPLHt3wyH1SZf668tmNTfFuzbQ0auTZL/A1UoBF3Nc81MDOVdwdxppnxkhnhNxhuMUSD0
	=
X-Received: by 2002:a17:907:ea6:b0:c59:b492:fe78 with SMTP id a640c23a62f3a-c59ea7f8778mr945230166b.13.1798317151072;
        Sat, 26 Dec 2026 12:32:31 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a438e45sm626834166b.4.2026.12.26.12.32.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:32:30 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next v3 0/2] wifi: ath11k: do not fail down transitions of the station state
In-Reply-To: <20261122150811.3135445-1-julius@bairaktaris.de>
References: <20261122150811.3135445-1-julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:32:30 +0100
Message-ID: <20261224-06-1218684-julius@bairaktaris.de>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

On Sun, 22 Nov 2026 16:08:09 +0100, Julius Bairaktaris wrote:
> mac80211 warns when a driver fails a down transition of the station [...]

I withdraw this series. Too many of my patches are pending. The fixes
will come back as part of one bundle.

Julius
