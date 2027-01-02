Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798852337;
	b=h51TgY12PEl4EWcVz2xO5/3CuYOdcwRS1tCZALcSWiPzUUI0RWhXnAQSU4427Rzo+p/y
	 NvdwhL8Yc1+ymh1VErbJdbyUpMhhCNY65c1p/l6TSVjXst8RwC+MLgKR22sYwBR2DU8or
	 1GGGFIZWfCTVaoi7pKcQTT4aOCXVXS63R0DJy9RVw6H/MnXFxAOorxB5k5OKBMz5ujz9H
	 unPCTAEYSSTJHj1d50LstGEZ01WmgBULgCDTmQyz3rzbDlYAsGQWvBHNMIiCTCosbOd77
	 XF/lTrfpNhqgGyuSv7DnunywynVOZkkNpH7XeXyRer0VQBaTIH7MAp8mYvDeQzr9T3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798852337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Vly5ExWaVaCrNOObpAqw7NHeSig9mtUvj3SItvfl3kI=;
	b=gDs7HcKgb4DGQ0iPAvNW6lzh7/nEmxGQ8bC9LGPd9cZMBD3FkNQ7PcSwjciI149YscyO
	 BMX2BhZSbDySBx3MydybNCug9E6PSBrDQ4rvLiB9lywgZXZeqAT4NvzjXheFLiOFI/+iq
	 MUsfe0NBWGwNqon/f7dNczb2qlr/1X0/XvvUYhKOSJFFf8dqUQfNYXiT+oFGC0oPhw8f2
	 n1YBfVtYotnUNJ4JhHGXktMjsXBcInt+Iya9W8eS4QvuH1eCSVUMgOoNd4tNi2aA5bjGd
	 Eey/wYvzexPBqmrNqjz7aEt0XucPbpK4bJRrQ4hUfw7w0094QTTZndNtMR1t8bBFDOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWd23x3G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B31606A31F
	for <linux-wireless@vger.kernel.org>; Sat,  2 Jan 2027 01:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7B31606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWd23x3G
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f221208eb4so175466f8f.1
        for <linux-wireless@vger.kernel.org>; Fri, 01 Jan 2027 17:12:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798852335; cv=none;
        d=google.com; s=arc-20260327;
        b=Vi0HJ9QPRI2VecFo9PMjgAsOp8QAp/hMUxOLKmzYCsExN/0TQnOx0uOdJ8Dbummj0b
         msVmB/KoBG6JZKOXAJY/CuE4UpvPiCKcJNpisoUFI19bQBg/QSvF1ntvNux/0w7NxWfZ
         iskXqf6YKawyfEunlurvOEM/gqz7us/1SjCFoayxmtUO0tidW8SN6VcnqQs7Y60fQlOh
         jEg+ZtUhoHejaAT+MK/7fFYWa68k6Wfb+s6kwdyhLw6p6bgsuPtWSA9WT0c8m2l/SN37
         6oHJ8Hd6I8QF2a9/Q7+ZE2C0VaBjVFLtXNKUx6QKr+I+E774LZP2U/OD8FQQUbtnhrQ9
         ROfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Vly5ExWaVaCrNOObpAqw7NHeSig9mtUvj3SItvfl3kI=;
        fh=dI7ONRGGBMjEsvn8h8/ywpdmLpNtW7rx1t2N+biqCY8=;
        b=m+JAzl7lSrP+Xu4vW5j4blHrbYDxt0IpgbmThDFWiwz6eGGxWwtwzfwFDD0tc55+TZ
         xTlo417dFIG5LBRt5kDGuSoCnHf10BQIMKK81F7wIphmlqveELL1h/T2piUd7NBVnLbU
         9wlHjGssuDtcevFH+oLgWjhBhZVDH27C/4EcZPO63WpcOfh2uzRDJERKccxIlAhQEZZ9
         M5ahb1yxEPXR+4faX4I89oUBpSgMXYVg9dyB/xVe0YrNOcwaU0WRTHW/P5KQOBiILXl6
         kaj6TZPREBkijsK6jsvoggId7dDw9Ns6nu5deCqCEfWRkFvz/6+2WX6abXHJxGISxI+0
         jJpA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798852335; x=1799457135; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vly5ExWaVaCrNOObpAqw7NHeSig9mtUvj3SItvfl3kI=;
        b=pWd23x3GZRoVBRamZ1K3rrM6z5hsrE8gCf/xha9drq0EalZLwDrerG+GJ6tg6VvBxW
         J06QugUc133hQyv+/ZPE6N5Z43/BS+BNoaEgrabHTBfGvf/fLIXWDQHuShO6vtA4nL2T
         m6EcXhPmg4AzJ9N87VxnQRYss1dr3lOIyiav/eCyhu5IdkzMgFQEeygzMb2yU2L+PqYC
         icbt3gvkTMjSkpOTFpQ2aDC5M3jOd0ssBZTeLBkSDtvKiOwBOUCQBa9SPzHUxjciejyu
         mxOWSKzms7F6kxmzt4ozef3pn46OyC3apNwNRCGVyqFStKUcyDTmmPT4DGY8IhjudV3a
         g7oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798852335; x=1799457135;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Vly5ExWaVaCrNOObpAqw7NHeSig9mtUvj3SItvfl3kI=;
        b=D+sFcYybHd3jmiOoMISMIUZNLo7nmLiLwjvBRZt+ulOtLEydDJyGYK2C8DJ2VqX/Ma
         Yo8HvHX3i3Rx6ciaGHvWUWWE71vuiBk2jaju5Jdir2kJ9bB/s/yDYhHRMA7yoUUPY3dS
         0MpL9zFe+u9WHhfW29ekQ6ukeqtt7MfZvFkBXW+EthVkjIcws0cqesnvL2z+GlKNFvPq
         H73C/rKNJ2T7Y9L+MPl+Sk7RxBuwjXWyPNeUiqfr3MbimBVlCU3uvUEiekIIPdmNjfza
         EeNme3Y/gLasSgkxVbbAjA7AaXeIuVjC7dp/G91IiNG9LbzFpw439LQ1mtBAxJbuVj94
         ZPCQ==
X-Gm-Message-State: AB4q+uGxZY1Bk8VIwQVUH98GS60qwGvIaRez0IRCkLlE0ooPd0k6QYnG
	WLfr3A+A5o+ExSgwVabB1K1Ob+3nrPbrM4MLV2pkXC6YbmLLzQ3l8a8SddJiFINPKbkUXUE8OmF
	artqqKYhjymzwwJ9UY62tbAdPBoEdTtQ=
X-Gm-Gg: AZFdTZdSptO9iV5EEUb92dpEq7u4AfVkUqIrAfa4+UcSmDBDDzPzRxiiggsaDGk2xas
	Bm8qLzCcrC19NWnwumDBw7EDhpgUehfrgtC0G+VFfQ7L3Mo3VdMzyryehWv0pLCHncleu1Ioo3m
	F/PFSdwYhHO789xB3VxwriZekxWwyvhHU82i6TGeB1Xsu5ReTVZ0cV18nzUMk2RGLFTZuPvBPid
	m8A67ChSpOjN+sBpNYDtErdrgb3lkUAby2jhG8LiBJOi6dcPiQQuVjVaufn97YCNBz0fyV1+wJY
	GHWUR7OEsuIH1+JWZ3IuFtukOI/Ds2O3ZRGrJbI1r5IaQZvonHYthUeQMjXGN0SWDqSTmmOTXc0
	rV93dkgCgg8m+//t2h4ecHnuehXxCAUWAgrnjrss/nVoivPGhOv7m7SlRb2++ynhYfWWOc4iB1N
	k=
X-Received: by 2002:a05:600c:698d:b0:4bf:48a2:7db9 with SMTP id
 5b1f17b1804b1-4bf48a28057mr85188665e9.33.1798852334716; Fri, 01 Jan 2027
 17:12:14 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Humberto Amador Afonso <humbertoa@gmail.com>
Date: Sat, 2 Jan 2027 02:12:03 +0100
X-Gm-Features: Aa3M54qoHtDzo3W5ilr5FS6xKoLkYM0zpkUFZCD6z9j5m0hHImll-UzeQ64sM00
Message-ID: <CACK_Ou+L8gippkDeEoJ+e8xdnj728pEdp=RdpwMe8aoT0LUY1g@mail.gmail.com>
Subject: Re: [PATCH wireless] wifi: iwlwifi: mvm: fix self-deadlock in WoWLAN
 key programming
To: adisveletanlic@proton.me, miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Adis, Miri,

I hit the same deadlock on an Intel Wireless-AC 3165 (8086:3166,
firmware 29.f2390aa8.0) with Debian 13 and kernel 6.12.124. It blocks
in the same place: iwl_mvm_wowlan_program_keys() waits forever for
mvm->mutex.

I tested the same change, adapted to 6.12.124. The laptop now suspends
with WoWLAN enabled and wakes up from s2idle on a magic packet (4 of
4) and on an RTC alarm (2 of 2).

Two notes:

- The patch does not apply cleanly to 6.12.y. The WEP_KEY hunk needs a
small context change.
- The test built by claude also handles the ERR_PTR that
iwl_mvm_send_wowlan_get_status() can return. That is a separate
change.

I debugged and tested this with the help of an AI assistant (Claude).

Patch:
https://lore.kernel.org/linux-wireless/20260927-main-v1-1-660ffbc9837c@proton.me/

Thanks,
Humberto
