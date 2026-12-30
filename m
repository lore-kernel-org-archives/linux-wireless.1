Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637501;
	b=O3c4bND4YQyd6rkoPByql+CzAljNpcLlqONor+3ARL3ST8mlIOVcT4flUcXUtoEPhEq/
	 khM1KN4+TMmaefVCP3uJl2X+oOVIbtDb/CmIK6pI+FAZyXX/ryDqhj2lN+9QZkTzvtLys
	 VFMc0PNiiS8WR1MAMXhxVyoLYcUHyqh/LGePdvRj2RDHFJJnOLEgA5ioDELpr1S12CbFY
	 WUnVsNhkzBsNH4siQx8pv/NtTrdxCIY/2EF4vDi4e2qmddi/QhWynpd+3JpJg0ZrDRRxI
	 ARppzOlzJjJ8pDeKBU/IwChct6dBjDJ2VBlgitfyEUjVFEiWeTmILkzNItNwSg1ir3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sJE1PiUbp09X/CjPZtKf00qspUeN2vjmDhNjoUgOmCU=;
	b=uBUcKSjiTLSuSYr3tEwF8AkKWP8NSXP19UUR2NYiZ0SHr49CnoUVtJ8abHTjWmoC3eKV
	 bsCPgitZ5Afows+Q/XxNw15EzgaISykPYzKj9izE7nXLIOzpn/otPKzLAVL28ZlRfHxa6
	 FH5vTw6IWg5x1i1vtOizkVgCql2p0UtnJTXJcWeBteb6YfQ/2nJIaV59fyBPXrEtyqbZX
	 3mpJ0q1z65USWmL7A8R8W4/g/GavvQkQvouhg76yn+A/1fyRukDn0+D6N2Rv2czqFaW0O
	 j54WCG5Mre26zs0Px3VQWRnsdxKUNagEDogOkJ/6TdToiA46X404WLADkz6ClV5CFJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WQFFVZk3;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C75606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 13:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07C75606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WQFFVZk3
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso6439473f8f.1
        for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 05:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798637499; x=1799242299; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sJE1PiUbp09X/CjPZtKf00qspUeN2vjmDhNjoUgOmCU=;
        b=WQFFVZk3XWD52pfoO50pDVrByldmJMdXKeMNj3JBCe0z7LG3BVxzKxDwz9xYKa9wd0
         bjs2ViL/VAeUyfhkqC1xTWjo3RX/ouxiqbBGaAO/efy7hZ/c06CYKKMnb1oKCIfw/weD
         u11+1tS3xwY82FsJZh8NuA8dbuFpLx7F3wQKBSlZP1o+W2aNTVyar8KufBjGlRLYJVVC
         yK4isK3YssL8LTingVVUaTZSXbpVipY77BGWw8w2gMt7J/f8dzUVUEBXfbruuZL7Stpq
         V8Uk2QPjdyFe/+B7iXA8MitfGtoai5fNHwjyz5gc5FVG5yds3WNCGsGKcD2EAH1q1GfN
         j1VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798637499; x=1799242299;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sJE1PiUbp09X/CjPZtKf00qspUeN2vjmDhNjoUgOmCU=;
        b=s/Q8+yLVayj/gDIkWj5SkZim0BzJVYTWz9LxqxxVLRB7tVDmuqu5qdNhJmSgtT13Po
         s5jzlTaTBeB6IuQ3oBpbcEQzQbounHpILMp023qjjlARafvozcSJGUln7t8xXG1eb9tM
         EmxpjfmwLkN0r+PUkhPboeZXfCfv1bJDnKLSGMpp6fZT4O4R7fI3l0hv7hN4do/bo6nu
         vECbPUcOA2VlYJX8b7E6cD5xpPZtrIgYpk6C7dC+UiKgS1qebQmaHWECKxVDqVS3bXmz
         3uDJOI6ncuO0U8QaX1kVroAaJ0FojueQoqDe0Dgu0vDb+EqwG1vcxIZOsnqycpMHaXHB
         hA7A==
X-Forwarded-Encrypted: i=1; AL+hErHwnWby2DQ+oYX8K0MLgTV3DU/xilyoW1Q59+CemVBpDflxQNAgLPMzrULXaicWDOCjWAfgAU3izAnTQY294Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uH98lveAbTWktE10/MHBGLB2vPygeu0Rk0HlwbYavp5LYUjmx4a
	nvBzkoWlTQDbj0gJZQ3FBMbLdZSAl2GMtidsTejFW/uIdqQWk0vSkrsVRi+tOAaN9Wk=
X-Gm-Gg: AZFdTZfA4VBm/btm32P4BmxHmBb5SrfQFKccnGXNCTzGFc9XAKMkUJO14QbSsfuyOdm
	kYV8RFP95lhb8Ql8uEh5xjPGnYdjtLIzyWttFbnw9sKbGktCX/Eqp7qYAWh7KUj+neIl8eRLAbE
	ibP/jfNPs/zj5cOGjzR5FYPxKBPyJSz4Pn8wggqhai6g652GdefnT7NTv5U+5Tdsq2C7EvlWj65
	qKXxD/7algkKhKwHg11HqIhuaXaZxRd/nrgX+R7Mvli81xuvgE60B1oLwmuPsgeMqE+3GRfxAFu
	SvtFHPMISgrY3Sv+hn3g+iLuP8kEnyGm2/j4D6gBEdFzE7/j0ztX9mZc2Rie59bw7qT8ZfcZ+6R
	2dKKVGZq56zMqzxHkFYoFmKTFbFAvrTPnUtbq/HJf85Lx8lRPptQOq99h9m70tbCDknhcLvlZCt
	r6mXgPORCBVmo/pydXvQBS3AO+sK7C8tWtPzA0fSuCyhMgMMC/m84wDwsblQFepqdBAHD1HEomk
	rXzBlouR8kyGEp/Q/CP8me5/3rpe+r+snUh2s61xylYC4CqmbvCpZkESGlewLeHJ/K0nNlQdne5
	HqCPnnuc7+ho3yTDpYC+K3ZEiQh9w+5mAKCo1IAEA0cMRwCpc4YSYNEZaZP2gYhAMn+ufdTaqmc
	=
X-Received: by 2002:a05:6000:2284:b0:4ef:ec52:5206 with SMTP id ffacd0b85a97d-4f00dbffbbbmr43943460f8f.26.1798637499240;
        Wed, 30 Dec 2026 05:31:39 -0800 (PST)
Received: from malek-lenovo.lan ([2001:861:8c82:e400:bc5e:1b78:c882:e588])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef405b942dsm76928777f8f.20.2026.12.30.05.31.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:31:38 -0800 (PST)
From: Abdelmalek AMIR HASSEN <abdelmalek.amirhassen@gmail.com>
To: Luka Gejak <luka.gejak@linux.dev>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org,
	abdelmalek.amirhassen@gmail.com
Subject: Re: [PATCH rtw-next] wifi: rtw88: 8822ce: disable PCIe completion timeout
Date: Wed, 30 Dec 2026 14:30:00 +0100
Message-ID: <20261230133000.7908-1-abdelmalek.amirhassen@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <B1681D09-C553-4E77-B410-0E7C29DACBE0@linux.dev>
References: <B1681D09-C553-4E77-B410-0E7C29DACBE0@linux.dev>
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

Hi Luka,

Thanks for the review.

> Which PCI ID does your Lenovo have?

10ec:c822, subsystem 17aa:c123.

> Do we know if this affects RTL8822CE in general or only certain
> platforms?

I can't say for sure. I only have this one laptop, and I haven't tested
0xc82f. The trigger here is on the host side: RX gets stuck when the CPU
enters its deepest idle state (C3_ACPI, 1048 us exit latency), and it
didn't happen in 10 rounds with the slow idle states blocked. So I expect
it to depend on the platform, but not to be limited to this laptop.

I would still prefer to keep it for both IDs. Other Realtek PCIe drivers
already set this bit regardless of the host: rtlwifi does it for all its
PCIe chips, and rtw89 for all except one RTL8922D variant. Commit
9ebacb1e7e75 also did it for every RTL8821CE, although the timeouts were
only seen on "certain platforms".

If you or Ping-Ke prefer, I can limit it to 0xc822 or use a DMI quirk.

> Also shorten the commit message. There is no need for it to be this long.

Will do in v2.

> maybe use the comment to explain what goes wrong instead, e.g.
>
>         /* Avoid RX stalls seen with PCIe completion timeouts. */

Makes sense, I'll use that in v2.

Best regards,
Abdelmalek
