Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271616;
	b=0lwTjNYido9rMt6f37E6djEALI87spz0wzGKWH/L7hDJlZg4DVwlRWgWObWEKa1UbHxU
	 YKTSdl3d5Tlh/bDZHFvrJFPY+yC3GPEvUzGWmQin/6r4hU95F8f8ySf0BB5eS7qRPjRiu
	 rtZ7nYSXrt+tpSe4nrtjsDyM4dIphrAs5akPK96PIWsR2m5xGDLNzK+XpTM8DAlHZY6hy
	 NJj/cQGkkAjZetvf41ayW8mIsuDGXSx0LZ5F3jmDyfTmW1IORfyAE/m/pTT6A9ZLJxduT
	 oDcttZWPdOPXpopV3xwdjbvExe71HIC+5THGltY9tDHeC5uIcUeECqGIspGLYOkW3vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=HFb3TebaxS/L9h/lYcZA0gZAeihr087p4oaZq+3tzss=;
	b=SVAAhDXLe0P5Xo4520wl7MjTpGxUupE2D45zvypiHYB/b53HcsKCsx4g4djFCtRPK+c7
	 Z3Yl311UStvepa5f+q6UVoEUDOI3M/0+p7nClgGXHR0z5VEx1Sz+G31ojFmxuIleOuq9E
	 roYCmQON10oTE9KPYUEyD+Sz2UeGhKqsb/ubcBO0dBiCPgZfN3RWeDhQoqYRH8i8Rug/U
	 3H3WPVIMU3OPdxqtZ2WvEykdUP85kUk+V4fACL4tpWjb6r7AyKgVUJw2Iz5aroFrqM7SX
	 rXiZqWcGIcrvdpZGmv3kJLiZFN8H8UjHZQuhXcDo9IZ+RB5/rSNhmkhqY+JnBXp0yuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rjQtBEfJ;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF58606A31D
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 18:06:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BF58606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rjQtBEfJ
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so8656725e9.2
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 10:06:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797271614; x=1797876414; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HFb3TebaxS/L9h/lYcZA0gZAeihr087p4oaZq+3tzss=;
        b=rjQtBEfJodf+KqdTzjY7iusXPT83Cw8Sup7hAB/J0qhVZ1jWqYmqWpn3++pcLHWfmO
         7CCSrDoYc0ktVA1p38yV2ldH4IWbUJXCoP39Q53E//n2TUVpdiJCWkjnnjXuFCdlpXay
         E1TSvULtBZI1lGvlpzB3WOm0gynHKjkbRIJL9VAAcB1su/FzRApNJb5ko5Z8CbKQA+oU
         Z5A1aOjAWf49zX9Sj8F/KYuUqS2XqjDOb+DnxrWnkuOu/IpTJRvtqpOw+KvuWJCUc+1a
         pHjukHeptOQk0CADucwbjOPpUUu8GBbrpdBIARF4AtxbHQepW4adqN3/U+FSm9kA+aYF
         8KJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797271614; x=1797876414;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HFb3TebaxS/L9h/lYcZA0gZAeihr087p4oaZq+3tzss=;
        b=fca24hAHjK8mRM1wNP8MHnShgQNMWF580yhWeUeKvioBgtcLmerxPuLGdA0zrpDg9a
         Eil0Z922IHdS+GjXLKrQtEtpwW6rcRmAvRWM96RRvqeNuA3w5hcLwGA78MfO/R1FZSdv
         r4fHEgYTFYO1xAb9IScFHCz1dvmCKx5zdqiFPxSTy4PVyk4qb4wVCbNOvHBjAYIGFSoy
         0Bom2MGTI8Bx/kX89stVxU5jwVhJN8UVfVEIDjyga6srsIiLonHWLFwNifPK1G9RIgZ7
         DM1e+Lp5ITnGY2GdyDbdV0ZsIk7PR8BV6UTGVrn30H6mxFMBhPTBamOq3NWmuYaYw2oT
         3niQ==
X-Gm-Message-State: APuU4Z9kV/j5omfWaRvyqWHYtFQ1yhJYsXbFKumCUokmaaof1xM8x2tC
	8/y1MSRA+qXO2wk4Tu8sCLADQLL7ze6BPX2Bg67knZVzGPzAwK4RjzpM
X-Gm-Gg: AZFdTZflRi9DEEtn74IZyZ4sc0SsUYyof3RhpHSwR8isV/nhWFeMFViUP+y8bu6WXG1
	yxAlmCgfW3EDoHB2nfxFBa4S/w/PcSGMlku+TS0sb1+RipBdXOgO261wmoepsYO1upLVuOt8sLw
	jwyfDQ17YHJUqXBIX4WTdVsTl1PGQs+x/C/sOh6jsUpEAb0omPi8ckaFooxPYPbCow5Z16wKJxc
	7CTR2dqt7ZQ2I33TX0j2NeHIhkm4hdHw96CAmurSUapP2UBJjWNzIeGh7rhDBXpf2pfUcYDfsMH
	BVqFmEIz21NubFAaLQgTR3ZXzZ690fqS/mz26h/jdn2XNCAespRvP96yKUi6YzIzD4qYuDUM3/7
	WQtzRUewy6vSpojJ09eLuu3FEk1J3wM53CQxF1ZrutqMzXnrME5EEbca13tzyvXWoGU6AtRh3ut
	xttmwiXYe9XHbA7vBbrRVxw//w3ZnxeSTDocvMtXX93qy/7fW2V6+lwGFjY3kLd7WypV+dsuEXK
	HKSuEJ8bewGfHyxPLVJv3mXlI+TsA00FVxD7vqWw8TCxEwp5NJa7LDhBWBNhPbIu8qnrM2Lf21s
	eBKz5dfisFe17PsdClOrWSfc00eKmvmEUk7ojw==
X-Received: by 2002:a05:600c:638f:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bc3477d97cmr153739585e9.0.1797271613738;
        Mon, 14 Dec 2026 10:06:53 -0800 (PST)
Received: from [192.168.1.50] ([81.196.40.230])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8974b7cfsm13898625e9.11.2026.12.14.10.06.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 10:06:53 -0800 (PST)
Message-ID: <86fef26c-dc51-4f2a-907d-142e7a7d9754@gmail.com>
Date: Mon, 14 Dec 2026 20:06:51 +0200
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
Subject: Re: [PATCH RFC 0/7] wifi: rtl8xxxu: add SDIO support
To: Andreas Kemnade <andreas@kemnade.info>,
 Jes Sorensen <Jes.Sorensen@gmail.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
 hns@goldelico.com
References: <20261214-rtl8xxxu-sdio-v1-0-d3c2f1705eb1@kemnade.info>
Content-Language: en-US
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
In-Reply-To: <20261214-rtl8xxxu-sdio-v1-0-d3c2f1705eb1@kemnade.info>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 14/12/2026 18:04, Andreas Kemnade wrote:
> Most of the code can be reused to support SDIO cards with the same
> chip but having s in the end to indicate SDIO instead of u for USB.
> There are several SDIO chips which are only supported by out-of-tree
> drivers. This driver seems to be the most promising place to add them.
>  
> As an information source was
> https://github.com/jwrdegoede/rtl8189ES_linux.git
> used. Testing was done with the Kobo Clara HD. containing
> a 8189F. In the the above-mentioned driver it is treated as equal
> to the 8188F. Tested was association with a WPA3 accesspoint and an
> unencrypted access point, iperf in both directions, system upgrade,
> pings with differnt payloads.
> 
> A RTL8188EU stick was used for regression testing, Performance
> was comparable.
> 
> Regarding firmware: On the Kobo Clara HD the linux-firmware file
> rtlwifi/rtl8188fufw.bin was used. No hint about using different firmware
> on USB vs SDIO variants was found in the above-mentioned source.
> 
> Development process:
> Initial implementation was done using ChatGPT under the author's
> supervision, pointing it to the above-mentioned driver, the commits
> reviewed, After that some manual bugfixing and rework was done. Final
> commit messages were written without such assistance.
> 
> This is RFC, before any further cleanup I would like to know whether I
> am on the right track and SDIO is generally accepted in this driver.

rtw88 is a better driver and RTL8188F is pretty similar to other chips
it already supports (RTL8703B, RTL8723B).

> 
> Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
> ---
> Andreas Kemnade (7):
>       wifi: rtl8xxxu: use struct device in non usb specific places
>       wifi: rtl8xxxu: export symbols to be used in bus specific code
>       wifi: rtl8xxxu: separate USB specific parts
>       wifi: rtl8xxxu: limit some USB only quirks
>       wifi: rtl8xxxu: factor in different location for MAC address for SDIO
>       wifi: rtl8xxxu: add SDIO support
>       wifi: rtl8xxxu: add untested SDIO cards
> 
>  drivers/net/wireless/realtek/rtl8xxxu/8188e.c    |   13 +-
>  drivers/net/wireless/realtek/rtl8xxxu/8188f.c    |   19 +-
>  drivers/net/wireless/realtek/rtl8xxxu/8192c.c    |    2 +-
>  drivers/net/wireless/realtek/rtl8xxxu/8192e.c    |   17 +-
>  drivers/net/wireless/realtek/rtl8xxxu/8192f.c    |   17 +-
>  drivers/net/wireless/realtek/rtl8xxxu/8710b.c    |   19 +-
>  drivers/net/wireless/realtek/rtl8xxxu/8723a.c    |    7 +-
>  drivers/net/wireless/realtek/rtl8xxxu/8723b.c    |    9 +-
>  drivers/net/wireless/realtek/rtl8xxxu/Kconfig    |   37 +-
>  drivers/net/wireless/realtek/rtl8xxxu/Makefile   |   10 +-
>  drivers/net/wireless/realtek/rtl8xxxu/core.c     | 1372 +++-------------------
>  drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h |   41 +-
>  drivers/net/wireless/realtek/rtl8xxxu/sdio.c     | 1033 ++++++++++++++++
>  drivers/net/wireless/realtek/rtl8xxxu/usb.c      | 1175 ++++++++++++++++++
>  14 files changed, 2516 insertions(+), 1255 deletions(-)
> ---
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master

You should use rtw-next as a base:

https://github.com/pkshih/rtw

> change-id: 20261214-rtl8xxxu-sdio-31ef569f2cca
> 
> Best regards,
> --  
> Andreas Kemnade <andreas@kemnade.info>

