Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625972;
	b=dDynx8OjjRobCG11JU6DDilUpFNVU7HXmAu10e9yh2wDK8QwcBPSwyeGp09rkR/Tpme4
	 xW6gDFXPyBGbPSp7VmY2GFpjey+kyKvhyABYOn066vYbJNaK/r1kGGqdzMwLeUwe4ojHK
	 6CtdQtaThkt53P3bma6Khaa+1fQoW+X0HCjuJU6JsKaDVCCur408kyykcmgxB3qC6haCr
	 uDy15631KpIXqJzbDWwIXSXaHUEbcQQQcdWdmI1j5RGYAx4NHo6M4Z+MmRWNCdJMRmhQz
	 Tfa/EbDct304blKolN9ys/rG37rm6A3+al+DmHRPOMnUUjcLaYeHKsrVKVodEBXiBIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PKklnE/MlmFFwNJKVrJrttKjoh6k94Vxztz6Z5vkTJQ=;
	b=xdm6w1YyT44/6iQ03TgXh2X7lMquTYkN/yRneexEMJk3iJcBcxGKPJKOqAhA8Kta/VU9
	 O/yP2+zKb9q9WnOJikk8/pa3dioNvjqo3V2bLNjyVRbYeCsTPOLasGUiMf6Kns8wS9RY/
	 ukw3RjSrtwInJNftl52/LYE12pXRJlW644xr3KMk52A8yS2/QA/hgcbDFBxhiQBEa0oxk
	 sTyJpAZ7aYEwa361IxWAheFXq4+5hV1OMjDQn67EWnSipwjTdriqZFnohXBuRawk3fU1b
	 ZSaKUCsUvSwwHMe4XjZEEF2pySmDwg1SrfuyTewz+s86hmiPeQVgDzH5IuyeMyPYfgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bdnqJxjV;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3127B606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 10:19:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3127B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bdnqJxjV
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce41378f809so5419184a12.1
        for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 02:19:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798625971; x=1799230771; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PKklnE/MlmFFwNJKVrJrttKjoh6k94Vxztz6Z5vkTJQ=;
        b=bdnqJxjVXEf3AHzrAHbZzPGodRqndvlRDIm9O+xshqagqniyqJRs2y0AGoztH9GIxt
         jmvmbNR+KPcu7sN3M6QRR19Tcr2z7TbD3TjIo6EPdNYHQO5nlHboE5liSAknvAO9oQXG
         A6RFe+cBQXFNPLR/41J0ACZdqqHQfEMLFVFsjCnAEMlfTAU0wTXdh2ykEHSdssAYIOjl
         G2Da9C7VjBKH8Ux2NX/KkDidk2u9tgfSRrl0bEvMRATXz/T+BA7fYnESACuiwM4OhWo8
         mcA92oaU7Tv2d0ujJ38PjH0HsA0bcJwwMrX4Lv7wTn/Y7mOQbhFNzz4Y0gr7DBOADtyz
         T4og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798625971; x=1799230771;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PKklnE/MlmFFwNJKVrJrttKjoh6k94Vxztz6Z5vkTJQ=;
        b=jMHBJM+RdI6KbNVHaRHnRMatCcSiTe/ae4Ix9Zf+zdLB0/uq11jJZ5BhmjeyCYFj8/
         75MYyRj2PFKnVApU2ja145tKbrGAStO9ReyB9A5skcZfR7RXzQN+gXinI8kILvAjP1FA
         Y5EHhiGaWlNWHM9E1XR8ofAs3H0ia5NPFmXdoPk0NrP9A/26qKitSphE2Ju1ha6sKbkR
         +uAYHW0wlH7+R9tS9Xq3VAL3zd9wvEMRbe90C1r8DQVM0WvIpqwHzYEVaOWYDZaSM481
         eFi59PdRHkE7PUo4sfVejVoIKVcWx1Ql3oI9+X/smBl/5wZ2WuXlW6yzjh2WVoDUYouq
         4qEQ==
X-Forwarded-Encrypted: i=1; AL+hErHjdWUJomtmDUezxj5LOuzgyc3XKM90aRlBEo8s+0rBmZ8vYUKTUud6D5KeFARpRpc3EOXHWgrxrVw2vUGs+Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHxDhrxXJQEw0ZpePG5rtiohg+UAshuAVFLU+kBw82jlw3NIdcv
	jpWbIzdkFGYVpekyzwYk+d9HOSrPCOa79ubn72WGlTsrJNVF4EYcobQN2hUkgkpZ
X-Gm-Gg: AZFdTZdCQ5cbinPV9srIOThQ677FFKK7v/cCHdgt0KHLCkl5CI6mN+LQZY1D3Avb49s
	x2XY8taafD7fzm5LkEO6T6RnRAjqt7DD9fdoA2fMCxhc58e5II6VyLLoEDlINiYBAGAr+bSax/u
	g+p5JgVQ90gN1hYyGkI2jEPJFxfyc/4WZQYl3acGEl8dZGAYHs4ah3uYOkUgQbg159rEhz4YyoP
	xo2fW8Zmm+z2ez1Bz97hphfhX/PMFF/Y8qcDMA6J3Jsl0tXevOwgHFG9DHNTAN/NLOfFyj4h7pj
	uwrK6aj3hnXdAthhymePjenBv0IKxmTLEuc8WKCDzxM8/nrbPGWqppOhvromnEuUSSor+f9n9xT
	nC/INe+FfkzNu1IuBPjJy45PqNbIPc9e1orj6cX5j1dopMBk8O/uhil63nZFl2esnz+eLWgmUjm
	lMcipXCHawJr/ER7o5ZJNEzsS19D6bP+woRjdY5qzyY9n7n0tpR7gJ5iVvX8jX1woFxMPJBhnpu
	NMD3LTu7k3sIi2hMamCphwmYlALmH3x/4h00u5AxQje/QbgOELCINNQewYK5AX/y7JFs/0y8ggX
	GTzqe4DEr+dpsJKEwhg5gs/NmLD2SXvQTEoxXydRm4caSM7+pGwo+JsRAv1XAOLqbrk2LwBESI6
	U4ptuUmpZHBkLqSRfW2ZqSe0Uvu+Xdd49vcCwvRFfTBa4jw==
X-Received: by 2002:a17:90a:4c84:b0:3bb:c564:ce9f with SMTP id 98e67ed59e1d1-3bbc564d09fmr14389461a91.35.1798625971391;
        Wed, 30 Dec 2026 02:19:31 -0800 (PST)
Received: from CHARIZARD.lan ([103.77.239.51])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc3cbbeca6sm27971763a91.0.2026.12.30.02.19.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:19:31 -0800 (PST)
From: Sahil Bakshi <sahilbakshi2001@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Mark Ruvald Pedersen <wabsie@gmail.com>,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Sahil Bakshi <sahilbakshi2001@gmail.com>
Subject: Re: [PATCH] wifi: ath11k: use private page frag caches for RXDMA rings
Date: Wed, 30 Dec 2026 10:15:51 +0000
Message-ID: <20261230101551.1120-1-sahilbakshi2001@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213141410.5376-1-sahilbakshi2001@gmail.com>
References: <20261213141410.5376-1-sahilbakshi2001@gmail.com>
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

Hi Jeff, Baochen, Rameshkumar,

Gentle ping on this patch (adding Baochen and Rameshkumar to Cc).

This fixes long-term RXDMA page-frag memory retention / OOM on 512 MiB
ath11k devices by giving each dp_rxdma_ring its own page_frag_cache
(and switching empty-skb alignment from no-op skb_pull() to
skb_reserve()). On IPQ9574 + QCN9074 (JioRouter AX6000 JIDU6411,
MemTotal ~444 MB), MemAvailable improved by +67.8 MB under active
2.4/5 GHz traffic with 0 RX overflows or TX failures.

OpenWrt users have also reported multi-week stability on IPQ8074 and
IPQ6018 with the earlier version of this patch (including 69-day runs
on 4x MX4200v2 in https://github.com/openwrt/openwrt/pull/24254 and
a 21-day run on MX4200v1 in
https://github.com/openwrt/openwrt/pull/27477).

Happy to respin or run any extra tests you'd like.

Thanks,
Sahil
