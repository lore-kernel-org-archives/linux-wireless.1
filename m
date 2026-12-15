Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374435;
	b=M/L5OMFqq3Kw5QLoYpspX1YspF0IfF0Q2KfSpek/slvVEAPxVPA3f17RTS0hf+1MrI/E
	 nlSDLK4TsaXFowO0vKeLhfjwvTDCz0H6ghOLQXrEspppUiazFXczvBi3fVk8BEX6LavkK
	 l7aylh+oRAfOBYlEBSqlIhg8yicg0rWmhC2Hr8vnTbC4YpR/yxRTBXE8tsIiA0ieKjj0m
	 a6fnIQ32jWVmmlPyRbj7YEIzqTOX08nAnI1mRtkbZy+tMgbp5E1A6ylBjCQ2YY0ngvMVl
	 BAAQ3N2wH/xcm5mVWjx20C2S4PLdpFZMlvRqZUf5o7Ei4RWCFDuKJATqjSDCzJ/043Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=0dUtUfppQaAZoInVns/mdPee+tOJA22yUVS9V/vuSOk=;
	b=4e6xC3aX8EKWJpta9apCkxJOje8BQffee0RPR4sdD1pVWwXcgz0NZEMn4XUPoq7sqtOp
	 jehOBvw5hEkdyvflASJ15wdFhTF7uzu9OWTite8T2bYv8JoAcC7j7c7WR1nd6YMrKSSP7
	 KFhCRGUgEr7vYSUzEChZ5pIayc/5goWM1JY9KtiW1R1mySsciYN+v9yh+1Sbr/6pFuls3
	 Dg8EkbhKMzc84u24jHvHp2DAueU30UvgqPBpeo9EA3uEyykk0Ee9sU7qMDl9ovqgmXBbT
	 /JecmA7u0Pxz/ZNc1WNoCgWG9lxc7nQE76FXgerABqJcfisn/bkttASo25Ylxsv9d5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kVKJIxeF;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04551606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 22:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04551606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kVKJIxeF
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso952533f8f.0
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:40:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374432; x=1797979232; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0dUtUfppQaAZoInVns/mdPee+tOJA22yUVS9V/vuSOk=;
        b=kVKJIxeF8wpnbeSz/nyk+3uWZM7O6UVOKx1CEeDY1yjkVYyWohuu/bHSPBkwC4RLCg
         mVo3Soql9fe/5zlv09D05ihxZHU/Qcdb0zAEdfuWF/PHorOZxObcJoF55YqtniQuea5n
         G3/A1jNj+BgYKRn8fNGeDfiZQooEEyQXBz/rJvBgt62ew5qutBfRUqwUJCINTL9yBWW4
         nx1MRB2E9g5VmQM4jVxhVuQBeLY592gObnZ5Vkijoq5tJfmhu7WFuzqS1UFyrIbNAu8T
         w71rMo/zcZHda6av6vt3x3gkM62x+pddiG5HbtJyR+WPuFGEQmF5Oq59F1wpl5JFjDW0
         bgRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374432; x=1797979232;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0dUtUfppQaAZoInVns/mdPee+tOJA22yUVS9V/vuSOk=;
        b=OXOQNW8b5TSA11A9AQ2tXV0LHZsvjEjdn++QkupIQcedpv88U087gQwOKpEkCiyzgi
         np1NpyP28YrFYJZVNK583vp/HRmfWjJqu0FKgtM3iS9vzGcXw6d90SqKkOaJIzDRebrF
         JavuSYG4a5dOqiLvQkU8wJAl83y50bWY/Igm5jaJH2sP9QTk7jou2EnmR+FJvtFkULSI
         /SXK4ENHkY00hyLqzLBGjVtmDxHzLZDaEyWW2BZgVr+Jb5FZKRyWDr3qGgMqxlcJbBUD
         2qvUh2jkLaQcibWDsgsVC4p+FhkC4i3hw+n+xJuMEJEOrWhYIlpM4OkknthQW66K32LR
         2tAg==
X-Gm-Message-State: AB4q+uGhuwYC5d0AyxDEdLV5nBbTYKkbAGZ3jUEFwzIuMlrCzemeTEsO
	G7yz1QiTtczsQxlxwqBjPJQ2mCVqLS2rjGm/nsLdcaQnQG3E5jAM73IiNs1rgSpn
X-Gm-Gg: AZFdTZcqP9E41Lcx5WQJJeq9YS3Osoi7JxJ7/cRsp6Yk4LzQzKBu1dbdlygZzveXBYS
	TM0GIwXPWis189m2aUi0mU8rwJez8ORoQo6fopQ6JCUHEgnl94eTO6XCRb6AEWkBrGqu234StWE
	4JSWM2YMtprNPz6zC7rFLC1KSV7zjhGWOxYYW2KIkxEeW/C1MYi/HzyGkzhiHHaAwuRvnuuAI3k
	AWDFwl0Ip8qQgyufBxMezjo3aqAe8VvVA6XIjt+aj+RwtfiAFXUAr0/8m6/SDijg4DVhRUqHNYL
	+TS+Ozghvus19EGSKnBUQQClG9L+kBEPnYl18UDZmAO7Suhi+X51GGE97fTCIiD+swEKLqjIF2I
	/RdYEojuRSyTaufGyW2hiCFQs7T6aFlaCcpFAgCM0ztPkcOGtkx+lBSQNpYs8o1R8MDwD7AK9YS
	VlZT5hEgs7HB+E6XKTRB+nNlMhhvORez1y0x5UhET6cNEdQV08wGgRk+lJJxAt9KXTFEm31PQxV
	yf9KMDt5tGvQtfNTGyJHROOcj4/WlPMlnmK7V7ha2HQIr6bmoY58ihtWs/I4+dHV5eV9jakWQ7Y
	Y/SVnwq4la76Payj2s4RcymU8x3jZnAbNBJDE6YASGfadog=
X-Received: by 2002:a5d:694e:0:b0:4b7:adf9:409f with SMTP id ffacd0b85a97d-4ea7de5ffd0mr488496f8f.49.1797374432526;
        Tue, 15 Dec 2026 14:40:32 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c756sm1345673f8f.25.2026.12.15.14.40.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:32 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH 21/25] wifi: brcmax: add DMA, buffer memory and RX status ring
Date: Tue, 15 Dec 2026 23:40:31 +0100
Message-ID: <20261215224031.182527-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266750@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-22-wafgo01@gmail.com> <sashiko-outbox-266750@kernel.org>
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

- A buffer whose status stays at len 0 is dropped after 100 polls in a
  row and counted as RX error, NAPI does not poll forever.
- NAPI mask race: same fix as in patch 17.
- brcmax_sts_skip() is gone. A dropped frame keeps its PHY status, so
  the later MPDUs of the same A-MPDU keep their signal.
- The unused BMC_CMD_TYPE_* defines are removed.
- The dma.c and bmc.c header comments are fixed.
- BMC descriptor of the second template area: the value is 0x3000 |
  0x54, as before, now written as a constant.

Not changed:

- SWIOTLB: this SoC has no swiotlb, and the CPU does not write the
  buffer before the sync.
- 2 KiB RX buffers: I do not announce A-MSDU in A-MPDU. Bigger buffers
  or RX over several descriptors come later.
- Full buffer sync, wmb() and rcvptr write per poll, STS reads: later,
  after I measured it.
- STS stamp: invalid entries already clear their sequence, the u32
  stamp wraps only after 2^32 entries.

Wadim
