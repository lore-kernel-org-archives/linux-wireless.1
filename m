Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942727;
	b=KNiy2dqbWriCio5WUwfjyc+jQQ+GUjp0DwY/sn2ZPHP1u8wI1nFrf+OGNA7z4BMw4HG3
	 ghOQnuFDc3nVcCwZBTt6XUIVPAdIvfn3b4tuJ+7iffXjCS6U2X8X1uqTShWQnFHBnOSL6
	 1oVv2CZcTuuyW7Xd4w0M/n9/M847UP/h4tGZnZ6XDl2LYzdxQnPny5f1ojtFVgF8nKrH8
	 +VGIOML5Zq0EAXq7mAay0x5QxSkz0QucyclYy8oZyX4GAiRZBEEdHn+LSB9LQ9Sx20TIg
	 vn8ZAO4epDGoqhPwmuhPTCEastV/HNPh2wHiTuBZTmoMSXnySkM5+T5L61+dJvQfDCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942727;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AGi61Id2pKyzEW4tJ5IbdsNk0NKVMAYTMOi1xGLDW8k=;
	b=p5VhE/fL3+K1ev65O5962qh7xJv0EisGBdgI5ZYxH6cMEsudaD33yWnyTG0TB3aki5X7
	 0ljiLv2c03gYjcyScQsKPx6isTyOI1kO1Oab3kY31dbk71bKDv+ppRtm04vrbyAYOHTlO
	 l0WeFMedEG8FDtX2W0xfdALOLa2xFjNi0Df3Etm7Zw9lFV3UEuJVYvPKeIMvniXSrCiAQ
	 Z9pckUDcxZa0vzl7L2Bd1+7LapYWIm/4oSShpycJELc8C1Y6bVyBPiJ45l24BAJzvqqkP
	 wJ0saPREADMc/3qbG9EeEK6zjNJeYbqjr1XEhian1xKO/V33pjmBfVPsmmke9lfSOaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JYz765w0;
	arc=none smtp.remote-ip=95.215.58.46
Received: from mta1.migadu.com (out-46.mta1.migadu.com [95.215.58.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C066606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 22:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C066606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JYz765w0
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=JlWceZzL0kXgVqZXqIilPMG7KiT1mjDAFimqfndL5L4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796942723; v=1; x=1797547523;
 b=JYz765w0qlm41Ta/4695381Di+PHwELuJwLWbYjKUoMNZmSM9OjdAlkXObh+mxQWBJE372t1
 qw9G5Uet+sizZLcr+R3mGRsjCJ8PMyAh0QuwrNNoisp6y80kLwCgwVgN2zHabxS4WT3CNlUjuUx
 2uYU6nZ6doN8OMt+2+ZKBA84=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8e1171b7a0a64e85;
	Thu, 10 Dec 2026 22:45:23 +0000
X-Mizu-Trace-ID: 8e1171b7a0a64e85
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 23:45:17 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>, pkshih@realtek.com
CC: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com,
 christianshewitt@gmail.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_rtw-next_v2_05/?=
 =?US-ASCII?Q?10=5D_wifi=3A_rtw88=3A_add_chip_h?=
 =?US-ASCII?Q?ooks_for_system_init=2C_firmware_download=2C_and_TRX_init?=
In-Reply-To: <010001a25ad9ba83-a75a084b-728d-4525-b5c8-4921fc54afb9-000000@email.amazonses.com>
References: <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com> <010001a25ad9ba83-a75a084b-728d-4525-b5c8-4921fc54afb9-000000@email.amazonses.com>
Message-ID: <66CE32C2-5D1B-4FDE-9560-5E8797A7AE99@linux.dev>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Alex,

One detail about the system init hook.

On December 9, 2026 12:49:08 PM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

[ ... ]

> +             if (rtwdev->chip->ops->init_system_cfg)
> +                     return 0;

Could you document this alongside init_system_cfg in struct rtw_chip_ops?
The hook runs after MAC power on, and providing it also skips the
legacy LDO or SWR setup before power on. The second part is easy to
miss from the hook declaration.

Best regards,
Luka Gejak
