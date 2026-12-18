Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610910;
	b=zXnAIMSN7z97dToU0d0gn2a6GFoR9MHRNtL3YSJQAV0HNWPFs2c+/pbpOWyKX34tgGt6
	 18cj46toctbNunDgWaf5/rtE6ubOKkexc04RfyChhGsFAurwVstFiROJ/xBslt5OKdQVh
	 i5ySI/pfKjPOBZBVZyncPf4qcxFDFQuNdfcL6d7WMFw6NBkNAFr4C918bogafy50YPUJ7
	 kxp6ZROx4j5VRiW4lBJnofU7G5MiSNgGYwvTl2A/p3Ithq1Pl+ehpTzkrHxQrR/+SAXga
	 2PbEQPn8Onj5KhEq5DDruNg2wXtBLqQiW8bYST/OO9EyO2hjbKTEvmbJjAXVwtvFW5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FSCGS+/jaXrySp+zgYzp3R/Hi4by7KmYa6eRW86A61w=;
	b=gsCsyv1OLy+rCc7T38R2NwmdPBSVH0IntzdD5aqPtySiukLmj5t34kWs93PyW0bc9laX
	 PmxBMD+t2+p9JCRrj8ZgrPd4bIZB2cZxmmFHGy0tTurLepiloEP406n0YhZ7URVxeeeaD
	 hLxiPMw/BJ9Ceag4DYtLtwph2DH+L/gaGsJDaqO+zX7YoAzlQrq7e3ZNv9dK87YQPZgrb
	 TOOM9d7p9QMDPZK2fewnq8RX4JbUXZsxx5aVQuyGbDwxZe7qymemYPGpzs19ubrdof1kn
	 BB0en6HE1v3OVrt5ZZWN29t9FwVauLE9X69Lr5Z36SqMtx/wFBN1zh5K6FXJ613gJNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JbvTRN0n;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0BDF606A699
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 16:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0BDF606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JbvTRN0n
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c598e30a5a8so43755766b.2
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 08:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797610908; x=1798215708; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FSCGS+/jaXrySp+zgYzp3R/Hi4by7KmYa6eRW86A61w=;
        b=JbvTRN0nuj07UIz7JfinqlT0Y6Bweq65IYad5+vKLCHRv8lO7hzZqxFjo18OcGz8MO
         r6xJIuXF8CLUAScQQhdOFJAroxceh126rVyA6NPah5G0fH1DT9NvfD+/DuMWWpiep7xw
         nMLaxo2a5ktZdLWNkIwi3ufH/95gBIYSSOGp5b7x6cEEYXbDgl+rawFKlJYldnGo6gIC
         S1RFPDMcLyhWN5X0eNpSozqu8qqOAYspxke2PYH35VKbKq98W3soz85H388aYfEqDSYd
         tm0QeZw+5gKIUqt7m4Fn6dsnJh0IRid4a46pVjEdipewNkdjlzVca6hsqdzHsR9g73Vw
         33oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610908; x=1798215708;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FSCGS+/jaXrySp+zgYzp3R/Hi4by7KmYa6eRW86A61w=;
        b=qTXPnzyEKF5qDbEQ1kEV5UmNYoYOJI0dI+j2E9bA0y0n09AOOIclcLS2srW+XSdODS
         hSQbccI3sbjb1kfPcl56Zg84JxlmXlrufC+8CP9tS18zmzI48rOS8zjwetgFToCQxwry
         D4x6jILaN3e3iHw9/5T4IadRanmJyyhqVW7Xg40G335msoj8wuF/7Oqx5OqYO5lMtbIy
         oBEYWMhvsVZgtULkDQbe6GCFIJL0/4jsMUnz1mbaXmCYtEj2XOg+JTfB1KV2zxmJEZjm
         ha7RqxpmvCS+gHcl4M6uh+FMssT6JGXHPHxJYEM/gTqkkdb6Ky++tRa7Ew6YV+uHsogG
         tX2Q==
X-Forwarded-Encrypted: i=1; AL+hErH8zzxJwJBp17Qe9QpUMJVAFNFHXyOSi9kfrlmbhLqlYXRI6YFwMuvTQ9YVHgqmBKe2IBNx1rOAvRZEr6zC+g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGcoH8e5IS7snkmPnCOkBYSr/+of9QRS3TsmwyoI7hvepMhvUv6
	a56VLJpT2HucXC0JqQufrlMLmnwu1ggtd7WjkqlJ6f9TgDdHuuRiynN0
X-Gm-Gg: AZFdTZdpUbPife+KpbsV6JMmj1mayz4cn7VyUoaHnKyaewIJN6E7fo6fK0egdx/694P
	CAVlm36WzAxjXefMlCC617emsEXJu9QYAAHRUSshB1q/T3diWNP0LWJR61HWbwWAFgbjK611+nJ
	sO+yXtYre7isoGTHQ3XpfhxhOsASI0X4oprlxztdRonl6ndesIPhp/d1WptbyDqOdc0WnvF7v64
	DQSWMI0il8Powg+6V5u4zgsjAdlmjhddjVjtOmFL46/vxdLtVHeX07aFIz2Bmbsw0db8cAirGRJ
	mkreeUTp1guUlwPF4ifo2HROOUMnITLnIHZSyH4OChLRtWXLSSlq35VB3uiPuXK6+5KMcAq+jhQ
	yb95kKZY3yM81nFJsyyZMrPCGYO3juhnbfRE7qDMljX0yFmAHhbLo8InqYg7c9ec+CiWBmbXWG2
	EMKSfeXI07do1QRjaktFCa5PY1E8hHC/GHG8t5BltF9uVy44KnTEsEdNot+zGeR06X7stIzXSsK
	2fbQGY1FlLVGLGQw1KuvH2inLgfv8gvKEApbylP00BLW+ZWhRx7MiL5+RG5ub4gY44sNtKAKcax
	tCjd13Zq+RayVkNrgkH40DhWDIwA1Mv5SCJp5CGkETO6jy3q44WBsASZuO4nT5t6MUFwu8Urhyd
	/Ild6jZP6QMxVY8tMjVKrzemu/bJT1afUIsCxH8+qILY70nuydIQKeb7xTQM/6mdWoD2b+ndcP9
	uvm256ncEwdnRqLkz+d9xj5TY=
X-Received: by 2002:a17:907:940a:b0:c55:92bb:2368 with SMTP id a640c23a62f3a-c56a326feefmr466092266b.1.1797610908042;
        Fri, 18 Dec 2026 08:21:48 -0800 (PST)
Received: from ?IPV6:2001:9b1:4012:dd00:7078:c9a5:6da6:c135? ([2001:9b1:4012:dd00:7078:c9a5:6da6:c135])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3dbesm278362166b.70.2026.12.18.08.21.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 08:21:47 -0800 (PST)
Message-ID: <927457f2-2f45-437f-8f1c-73c5436d1be2@gmail.com>
Date: Fri, 18 Dec 2026 17:21:46 +0100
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
Subject: Re: [REGRESSION] wifi: rtw89: P2P-device shadows STA in ADDR_CAM on
 RTL8852AE
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Bernie Huang <phhuang@realtek.com>, Zong-Zhe Yang
 <kevin_yang@realtek.com>,
 "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
 "regressions@lists.linux.dev" <regressions@lists.linux.dev>
References: <38ee62aa-a3d6-4fe2-9645-4ca904207b5f@gmail.com>
 <b259e31df5644450840b49be5ca03fbc@realtek.com>
Content-Language: en-US
From: =?UTF-8?Q?Fredrik_S=C3=B6derstr=C3=B6m?= <tirithen@gmail.com>
In-Reply-To: <b259e31df5644450840b49be5ca03fbc@realtek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 02:54:15 +0000, Ping-Ke Shih wrote:
> Please help to test if the change below can help.

Hi Ping-Ke,

Thanks for the patch. I tested it on vanilla v7.4-rc7 (RTL8852AE, on
battery with default Wi-Fi power-save enabled) and ran into two issues:

1. The posted patch fails to load the driver (no wlp2s0 interface):

  wiphy->addresses && !is_zero_ether_addr(wiphy->perm_addr) && memcmp(wiphy->perm_addr, wiphy->addresses[0].addr, ETH_ALEN)
  WARNING: net/wireless/core.c:1012 at wiphy_register+0x219/0xb40 [cfg80211]
  rtw89_8852ae 0000:02:00.0: probe with driver rtw89_8852ae failed with error -22

2. After adjusting addresses[] locally so 3 addresses register (tested
at taint=0), wlp2s0 and P2P-device still end up on the same MAC under
NetworkManager:

- NetworkManager sets a random MAC on wlp2s0 while scanning.
- P2P-device is created during that window and gets the permanent MAC.
- On connect, NetworkManager resets wlp2s0 back to its permanent MAC,
  so both interfaces share the same MAC again and the same symptoms
  remain (ADDR_CAM slot 0 shadowing, hw_rate=0x0, SW decrypt fallback).

As a local test on top of that, also checking dev->perm_addr in
mac80211's ieee80211_assign_perm_addr() kept wlp2s0 and P2P-device on
separate MACs and restored hardware decryption and RX rates (tested
across reconnects and suspend). I do not know mac80211 well enough to
recommend that as the right upstream fix, so I am only sharing it as a
clue.

Happy to test a v2 patch on this laptop.

AI disclosure: An AI assistant (Antigravity/Gemini) helped analyze logs
and draft this reply. I ran all builds and hardware tests myself.

/ Fredrik
