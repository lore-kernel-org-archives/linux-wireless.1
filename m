Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798317926;
	b=t7Lih+7gUBIgsYu0zkmUPxMURTDrN4nZfQd/EH4vYKmUB2v9SFTLirh951ku8rFIrYJJ
	 /YjpeGlj72w/pTucGnqspZVTHP9iH1+Y9TrGU04WK5yFFMeRxxbvXw4zcM/Z36mogOUDw
	 Yx7CNY4o1PuiyWgltMBcyWY5eaQTDKJ1egWs0EbHaXwPikBc0hm4ykd2TKBE2zT1hpgey
	 ccF29s7T5hrXV1fsKvaXsJA61f45ItrgZZV8iRHOIsXeucPxGgYAQnn671thhBxhqKlYV
	 7af25L+2042SYpbb82U8RYFDwvSoN4BquhnYukBj54uN4YkgPGxpU4oEThm1mRS6g/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=z32TQodbOATRKadeoJ6PGa3397MkX8BLOdvsI0Wmv4o=;
	b=jF4seeiKfDRsINO/fo0/Nzq/FtsUeRqalfawaik+AEOqsVkigWrU8LmuYLLOTiRHLNAC
	 r39PwR34GpEd1zORA1h9zT5VpeWsn5zfxGWdIMF8762zwgaoGAR/5ZwfJJxUQduBZ52R4
	 axD8keDnHwB/QakQV++O5Tv6ahvXR44eHTXidLzx3EQc5ShZDRM2k1YmeGksihB1TMOmt
	 UN89wJkCHEEPEpnJIrb5ZnzmWEaNwjRIcm48KHBx0QbLEEasr3b+bxEZqMlZGwGGEoTga
	 Saifb5T7y8WYPUKyDjopQ6Et2BLC/UHLjNauZUx0MeLeqHI3hpw3bhSCp8WJwp4olpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ng7J7H9Z;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE0DA606A31F
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 20:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE0DA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ng7J7H9Z
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c59a1620ef2so700558466b.1
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 12:45:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798317924; x=1798922724; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z32TQodbOATRKadeoJ6PGa3397MkX8BLOdvsI0Wmv4o=;
        b=ng7J7H9ZSH7Ea+SVL4smOkmFGN7onDyg0IupYyzjssxphZcEljb9x6ZBjOA+3ttn2A
         7a3RnZtJx3wT/P/VMtnZvsPsXxI5h/+JRk2LfxofgLdlR+OQClDRpeU+b7NXjXBKHUZa
         Ukpr8sZoxiTl63umfJaqO9FiC0VebrVh/HWoZ7oAJLS7YaEEkQJDU4ZycbDH1D6xC3xH
         Vn7ExbFX7z9bsokt0EusR0+Z/JRr5pY2Rfj1J/ZCeyQ0tK9UNRckGqYJgydJmP8MmM+m
         IXgRZKQP811vomeEaXBxwLQ7rQmSslxP08UYT9SyFcA4btF9NtvsQCWCkPRW9FfKmxse
         vSbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798317924; x=1798922724;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z32TQodbOATRKadeoJ6PGa3397MkX8BLOdvsI0Wmv4o=;
        b=zotHXTfFvLin7yJ764e6dYRoBV4Md4g+K+D3u3O7Dxptm/MO4pmuN3McbtAYlFRpSf
         tuZ8fVeUhTwb0wmszj5BUfxA40wxnqJ0/NHwtecvDt1zZlVWCMJ34nodaIleUgv72XkZ
         7oFXv5BF+Ad5fquFJYPxKicsn80RV8UFtfMouB4EXCwg4MxN9/0WoY3XXykANCVenAN4
         pYL5xPEGYIijZ7Z9O3nVtyPkkf1pjzoMi0d12mCWsIkoOWhITxuhBQfgNf03PCVXziEc
         G7hWuk2gCuGFGp3YYXll4DWpQc9XGU85wlkHHBIMVCjsGTJnpGDCJ7GDnz6wf+rfdQtw
         92Ug==
X-Forwarded-Encrypted: i=1; AL+hErFx/jLhvemKBvdjCSYHVfA3IGUOI9aCLCOpRT/ISPrxwCf27BRNoym6Mag/0yU5mZgZLNdfYmHVM+VvC7leeA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEmmkM639QEzbDlpXth3TEoioKjSpHDfLkV1FhHU7koou0TVsuU
	cJc9ChItcM3+Rr1REMcinuX2WE3w6DPCFXGbYAyRkaD/pDAQ4fYs1C90U7oWFzMNBw==
X-Gm-Gg: AZFdTZdmgivJDLs1q5A9VcL51TYZ1kWMJvJOeyGmQEea+uGO38MuaWnGnsmZiYWF9ED
	Z6Dy7i8iZP9fl4MkOXe77wdQiQ2guL0tU8Ij8gbJjOGih7yoUoFr7yCm4sF1JtouasIyNQkOokb
	wt/iOOSYwbg+zJcMGMUp9gD9+utKidwAwI9/HMyRmbqlhsbeDr8aYpKp/LTfuhZ+Q5dicYmVrPN
	BEV8bzYx9bNx0aW7p0AHGP8QXUQsu8DaIWEcK24zanHw+QlMoDg5jCmPFd6oXGngth+mojXDsm7
	bGUHM7zJVnBtKCsdZCW6yqREYGGKdKHrqVtni2AZC8JbuPVm5Z6otrgyVG04kvvSlC+w26JB1p5
	1ORzS4cpCypZfTJP4t0Ur1rdu8Ei1G7GzvdSWkuoAwGfl74vP/1BZbH/VUyf+kP7xc1xR1eGGkD
	nYBdoQFsJe5OGrF0bdg0LuTg3ZIjlcPurzTYcbzldROcIWL1OqieWkPBysdBose4gt9DAy0k8SU
	1XWGw4irQUbPsCKju/k80ib5dUeX4jikvrqlgxSlhRa0pM3jzDIfYBUrsoQvzsJrGKAnvtI+E0T
	xS5MV/Zt4VrSMCdJcKm4zu+qae4TDx30ONtbTyZDsmA1d17r4wJ55tTxwgzRGUegM09mbG+vFHX
	RC575D3JApdDPPphSUXOLS7ZzJUoCXxSJix+Ys4ZPq85hmhKBmR3ZqPDTrHPcxV5bptud+Chd5N
	lIhVQEdfm5HwYwf8oGRGfGA1c9wYVADlBMmVEr4Z8aPmlyqP6ptoL/HL3Gu7OaB7qrMGPxm+K7f
	nh3lR1Iyie4NUEu4n/SJenhJ4W++Le69gd56APu/bI3IVo3KTtG4I0gAoz730FHmPYAZeSFGas+
	ZIhPGuXPFKdPqZOTX7+x2n3OOvxe6sLmm70Hz7khRokzMX0ISHQdPIGlmjuljJ58S87wDdrentA
	=
X-Received: by 2002:a17:907:608d:b0:c26:1648:a062 with SMTP id a640c23a62f3a-c59ea80eb73mr957747466b.29.1798317924304;
        Sat, 26 Dec 2026 12:45:24 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec44sm612306466b.80.2026.12.26.12.45.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:45:23 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next v2 00/15] wifi: ath11k/ath12k: reset and teardown fixes
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:45:22 +0100
Message-ID: <20261224-11-1248681-julius@bairaktaris.de>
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

On Sat, 19 Dec 2026 06:59:41 +0100, Julius Bairaktaris wrote:
> Reset and teardown fixes for ath11k, mostly for PCI devices and [...]

I withdraw v2. I am rebuilding the series on the order that ath12k uses
for reset and teardown.

Julius
