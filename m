Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797431501;
	b=y+w96BAGjNzlv+qMn7aa1plVig9PJlDAbj5MiLsaQWps5vVjIUl2rebEOoocc3iS9RtP
	 v+LbCtfqozNOpw8oLxDp5hWjFgDImQF7+FK0gaIKXU14CFxzjBKiJ9WQTIMSjnBd5tuYJ
	 K2htAMU/mZ3RKwxvrGhrRM/NoMAdVQN3OTsdY0cFoRQudVhuN1UwjAS2s2oHTeVQxG6K9
	 uhUpGm+oYIzcxs4FPKaS0Eomuj9qdioQNKE1VTsSL9IyQFaWa6R1sC2i+bi2PZ57KtoTi
	 UaNMELMZ7x1fWNfR/dMqG2GtRdl4R+Ybbi3QTFM1nVj80mmr4IVcsfHYu49zj8GpixA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=hRpESXHdFrdj4ruaHr1VuUWt9FujI60oM44nIuA6uN8=;
	b=BJz6Lj4pZ9fBwQpVGGOxs2FFEgARmfakcQ+qQjX0fYoY9bHLMuNScxhpY4Y4fe6scR5z
	 el4oL0L359hnzrR/2V3xNhYfOZYuBuEyP8xpCCQn4p07mneTniCIqijFsjeJ6VIDmfv0N
	 oztuOik4Jz+uYFs22Xsoeg+KIkNwZ9f//TdlymFa/k3oUrIOs+ed/W9yD2Oj7GWZMqAK+
	 2njteTlkju1UoKet4LYipKOPgYKWXsoXj+ZUtb5bjyCW/OQ8K85UgCY9CBAdGJpBP2GNs
	 5nWMK8vORdG8f42Dx5NnOgVQDxh93N2IPysceXGxkolAf/Z/9Ga1+ivnTqv3YWTJcIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ewBGfRCS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BF03606A31D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 14:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BF03606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ewBGfRCS
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5688a6079fso19390666b.1
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 06:31:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797431499; cv=none;
        d=google.com; s=arc-20260327;
        b=pWpjyZEDUHQ2/IYyovCloofxSeWWmbRwNyXiGh+vNjhlIeJ+XPHFk4c2zzksl00hed
         zsa+O6RkIGyVkgr4IqjEK69xh2SKMSPGsJmWwDYzkRAQ9G+IsErLnPeIgCu2HylyeIN9
         hWiVCkh+r8vBbnR3I9+H5uzdpxeyfAzOKJODRlb5kJSjz7L/ZOXujvOfmddWo6h33ZZF
         rvH87Nzs1+BU8degEK4JCsk4kTayXep9L4g/+/4WrSzPAoRk2tokz33m/KkPgS4ACGFI
         SXIKu6F07+paF/LtCWIuCM69YSeKD3zUe8BeJ7Hs/ohF1eDEYj2bRTGsl+MeQPt2GPNx
         zkQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=hRpESXHdFrdj4ruaHr1VuUWt9FujI60oM44nIuA6uN8=;
        fh=R6SgsWVz+KqjhedYizFGudYnynTA2JCQi4S8FLolNVg=;
        b=BWC+Ncf1K4AdXG0BF/1Q4YCY1X1QdWGHkolEzXSsg+jtnmMxZ1k57xXALTtoSrLZFv
         LFubn+WqGKcdO1wQ7HhT6uelLTODDJIUhF1w6vZ4GKeQF/LbejMwefGw9tXl55UZ8TSM
         wkUk7m0RKZxUKagEFvK+oEUh/osFINU2oef2AmHLhMk6sGx3UXdeY3uM3LOPkm66bTel
         56ZGRfujlQ9OWqmLboiwbAzJYYZd/cbOsBLU3+xHf3tXdRjS6eMLjoMqm5g8VbyvTg/s
         GD5M9NND2qSul+AdONV9f1VqXYrq/enez2fBrHVk0DuadGNZTnkOShh9/DA3xZqm2Ofc
         0ZvA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797431499; x=1798036299; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hRpESXHdFrdj4ruaHr1VuUWt9FujI60oM44nIuA6uN8=;
        b=ewBGfRCSZ6uPEEkZ9JumhZMCdK/CAHijGgott63TJg71SlzSn1HTc7qBe/J/mhif5t
         fLdi9XKFCpKfpEP9l7BpgAdQ7m2+YaVO8CWObsh+NGzXMEoX+QxZw7mImcLfUZvijjNX
         AVZf7flU2r9Bcpy88Mx6zGFl/o6LNfcn/EgxfeHhE17ycVeEC+bhDpnbCiSNgPuIBqS7
         58nB3TW24RAAkyq+HLxda6eepPKnFqMD0jOH4DMgaloASyjHCBkDR1FJL+DJWri4mjhT
         TSQe/tlgV69L4PYZK+c/9on392LbvRbdnTv5ogQQzOJ2DHfMXLoDFZO29JLFSh135jtW
         aZMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431499; x=1798036299;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hRpESXHdFrdj4ruaHr1VuUWt9FujI60oM44nIuA6uN8=;
        b=QHhBHcAX8TRgtANxLzxM4J6Eg62VLULxNSle1MUZT5PMtGnT/6Q2663PP52bEChpr+
         NEPz4TCCOFOpk4APcF1lCcVMtYjEoQflQqbk4cX1ejXLgApgtE55fHhuAzOJg8VhtuJ/
         y/zPCPbQe3QtBy9xVDN0SGz0exdox306UUmpp5djgLrvYVMe1DkshDYOYCIGjC2vbZD/
         UwGGGIVlVzBSJtEyWtgd/Umu/rTsTEG5vDRumyqL6ruQ2UpPjz+vClMeNRUg/MXBLCx5
         YgOW2hGDjb3IKSVKC/LbuUk77eHZ4A84n/sqSbCzZkflsiS34O9uRyQI6fdT0V3rdHYO
         ZtxA==
X-Gm-Message-State: AB4q+uEuWlESWTzgmguj5leAuBob/DhskohfwF5zb+drw/tg07sm6BM6
	5iSMBWFKFXBUuYyGJyudTMGk5ltGz6NxsugcK0r0Bhoz91CnvwMjzL/BuxK7V49RtRwrVpBgIoE
	BOpe/CjabFdzGv06jH2+SveBjpNn4OfQ=
X-Gm-Gg: AZFdTZfVDyqfcqDEjpf9Sl61b32ADKmD64yDz6hdzDMRndL3HNK0OjNs0P3gNIti2Wt
	aFD5RD8U14GlXhG9NAt7RluwUNK+ItwiM/xOmS6csLufjM6at/NVBT23YLj5YGk/gvaKv1TiSS+
	mkT7B8bvALxpYAjdvFmBc9+1zZIAML4IC+w52HC14X1vios1cyF7zqv2NdFo+X1AzAqPvDHQBzU
	Jko2tAHsr7R7kPAlmkd+wzmLitMhEMuovvs1kzgrQHaa4KCJMK/zaaYxLZVJpU65fanf1pMhnct
	b1dnaK6Y9FcIvOqlhnY9jCqh7lWZyP4Xncz3Ht7E7T4gymZI1hXTQnfC8X7ymiPg/fNYC8PXzMZ
	Jgz4t7xOzDw7qweKV1DBNWx+UTDplSCCevz3X0i4hJeUtGh14mIJInCLyfNOLR+kTDhnI6J1IbJ
	jmVvdeAQ==
X-Received: by 2002:a17:907:3f96:b0:c54:e227:3f69 with SMTP id
 a640c23a62f3a-c56918cb7cbmr11125766b.23.1797431498626; Wed, 16 Dec 2026
 06:31:38 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201091215.3661018-1-maoyixie.tju@gmail.com> <20261216111656.1962975-1-arend.vanspriel@broadcom.com>
In-Reply-To: <20261216111656.1962975-1-arend.vanspriel@broadcom.com>
From: Maoyi Xie <maoyixie.tju@gmail.com>
Date: Wed, 16 Dec 2026 22:31:26 +0800
X-Gm-Features: Aa3M54q_vPYXEBVgB56YeIXBT9UP-8KLPNs68aD-lu3K5nNykQjk05A7tWMKizE
Message-ID: <CAHPEe=Fn21fUdzYQCFTeSXcPS1oz1T06oPzQ8xErpW6+Ap9C5A@mail.gmail.com>
Subject: Re: [PATCH wireless 0/2] wifi: brcmfmac: check a glom length and a
 ring index from the device
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
	brcm80211-dev-list.pdl@broadcom.com
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026, Arend van Spriel wrote:
> These are long-standing issues reproduced in userspace harnesses, without a
> confirmed high-impact hardware or security report, so they should go through
> wireless-next rather than wireless.

Understood, thanks.

> Before I acknowledge the patches, please identify the LLM/tool and summarize
> how it was used to produce the patches, including the relevant prompt or a
> prompt summary.

The bugs were found with a CodeQL-based static analysis tool that we are
developing.

The LLM was Claude Opus 5.5, used through Claude Code over several
sessions. In short, the prompts asked it to:
- check each report of the tool against the driver code
- build a userspace harness from the real driver functions and run it
  under AddressSanitizer, before and after the fix
- write the two checks and the changelogs
- compile them with W=1 and run checkpatch

So the code, the changelogs and the harnesses were written with the LLM.
I read both patches before sending them.

Thanks,
Maoyi
