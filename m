Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374431;
	b=AdbsQrD9jsTRGt9XGgYG1WbiT6SW0gwjqoGY1kjnq72/k+lxgLmII2UAAzBtj4t0crH0
	 rdZwgsYUR5r/QutzYNmIfjS7+Oqg1sohxmK6Mx0YIrpuKAwL+iPEacUob7eaq33KSOwgg
	 D8GfBZxKvbhl5S4UE+CfWR+XTNAM5KhP1R14WWVkS5ss3EHv/7955ayAtyWewdnmthGnF
	 1Jf7tCFGr0fhmrSMHJCwyDSB4++lpBft39l2XAuVy/na4ttuxcHvS5lgJxQgfeqs+18gH
	 /SdMPmkDcnuI//ax7W+FA3RxlYwIdFlqnnG6zqtFJ4SeFuHD/4ogHy5w9pNAqBzYwxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=p7zXo2sHmmQtazE9y6RfUaZjue081ND35+1SHPtHZ3M=;
	b=uxOFkG4h6w+Ob0IPWtetB/ZJQoUNTjF6rqZUywKCUo+EiEQ17BRR0vjL9+AyfDCoLoZ7
	 RlVub7DzPFMNA9d31I9bi52q0WagiS8tbHNrskmgqWswoRdso0c6RVnk0pioYeVEU+fk5
	 R3vVrU9YOjSUZ3o9pHtaFlazOE8HJ2lWOnDphgyEH4vdQIITefODJI8acOH33uCyJcFjn
	 v3BbrZUxLuqP8suBwGg/F9AGJ83YUEUNgjCL+z1QaPSPD4Feh/y4vD1K4/KG6MIFMZ9w1
	 uyLNdQ/I1kpIsSCh1AN+HINPTJ3hIlfmVZjE8hRDYJtq82tiODZYbeyo1p9sPG6/zrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OCIaQsRS;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA87B606A322
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 22:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA87B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OCIaQsRS
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1024595f8f.0
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:40:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374429; x=1797979229; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p7zXo2sHmmQtazE9y6RfUaZjue081ND35+1SHPtHZ3M=;
        b=OCIaQsRSRHhjCGgh800Anu8rhhG5xXhhmMcMLC3xlxGYL5KgQtmELpP7jFcAj6J93R
         idXwR8J+ClpNi4vB7/b2u+9vyOi5zgGZFWIITlA6KMNUO7ybZ/AoW+SJHNvIeEkUMjIh
         cInEk9jHpE0TjfncbXS3FiCHKJUL/dd0GigWUoRfzJ8RZFMiybzJYpkzHBQS33Vewnue
         /Z8WEfxbFXvAlxsLaNXCNEQKnskUSqcxr6CkWTRXjMYtnql6V/TJzXSgjoqO4YHlAAHQ
         XxK2Hf14/l8pRmJVBgr4Cqsjuf3s7CQA2cEAORPzI1UNkaHq5J6pdqxLqG1PfA5vCYbM
         ih1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374429; x=1797979229;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p7zXo2sHmmQtazE9y6RfUaZjue081ND35+1SHPtHZ3M=;
        b=DKZNhHf3WEbQ02B+inOUwFOc3PzHSKopjhz+gk/gNLv+nnkxdI1hZcxADl3rvCN00T
         vQsiqOef+2FncO8NH55CD0ZtfRRXLJMGFAi634TBi/OoLpEmd65jBMARlUBJBEJCiLaP
         lwmZpFM+tNoJUxF0/JkH973fXKU7ct6Oi+zHblcp/1H2q8Tida5xE88JsQLfKEBC9D0K
         rfbddRiLhRTkaKLN/dVp1iV7PMFBa59RZjgZ1hY6P/ehoTr+SRIZ7S5dbcqX3sk2TLX+
         QxYI5s1j+9pfb6xrzA3YXm311Vupu2UePYSN87BvOW+udKPZr5qEOAs5MELs9iVEtvxZ
         VRzQ==
X-Gm-Message-State: AB4q+uGM1M5U4zU4jVvwfYMdayBKPf311TIgws9D8VKcrSFz6mLAbYU9
	aNaUVWpoGihEo47AKflT0bz1g5sSrxgc1O+oS3hS7oKjNy8PGPDzNB3i
X-Gm-Gg: AZFdTZd+Ah6z8ARWVkFn/TKOblpWUSUupqAFa4VlRekGu6xAtvClAEUJxtVWpAMoL+M
	fyKBOfkSaIRzlrlBsQoCmK2OUo8pYcl0gbR1M7L0NgmxWZYn0iDbBamxa1ETdtAWa4KbsJcAobB
	rT1nnl7q1LRlnEms96XeiPIXxbOidFMoonebaozVOsacXYFNfOike7Hl/XDwNOvlTaR5hVTb58T
	w04RhWlovanBGXp1akhR+Z0B7+9aj5IBBtkmV/k2FFAgAZkrkDH4PmCbFlLm+s2qVbnle6w3Zqu
	FDBr+i10EPKpiEEXWGBiCoqC28NJetaRD5PcuXuv9Vj4cydSfiB10uaN7tF7UFbwrGiCFQAQaDP
	usHd1uODi5JqYNdL060cQBHShCABIIQV2fP8Zv/tSfCW79kFbyCaMHO9u9jQ6L+CrKiSZFqDTpv
	i9tTddwl8iVWgrgWC6uZa0WAs0P7P6ZAFCVCTEW5FSqvlCaPSEliy6AHMmzUxv6UZM8EkZaL6wJ
	uN4BjU023UHwomgKsGGcJf3KfuikaiLJUMwOklagcyovizJiG4ecOmLxN+YI2X+hoV6mHIRVnZn
	SNhhK5DC+Ju1WjnWn9Asi9PpPaw=
X-Received: by 2002:a05:6000:4519:10b0:48e:5cd4:aa60 with SMTP id ffacd0b85a97d-4ea7f2948ebmr363030f8f.42.1797374429236;
        Tue, 15 Dec 2026 14:40:29 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm1303770f8f.10.2026.12.15.14.40.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:28 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH 20/25] wifi: brcmax: add TX power control
Date: Tue, 15 Dec 2026 23:40:28 +0100
Message-ID: <20261215224028.182489-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266743@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-21-wafgo01@gmail.com> <sashiko-outbox-266743@kernel.org>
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

Thanks, fixed in v2:

- brcmax_tbl_write_stalled() is gone, brcmax_tbl_write() does the same.
- a * 128 instead of a << 7 in brcmax_estpwr().

Not changed:

- brcmax_low_rate_adc() still clears STALL_FORCE. I tried the restore:
  the idle TSSI then reads 0 on both slices and the TX power loop goes
  to full power. The vendor driver clears it too, so I keep that and
  added a comment.

Wadim
