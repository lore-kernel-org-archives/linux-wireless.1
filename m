Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798495767;
	b=3NyJkw7kg6wKc0gPsGnATl0zFmneW+mT9yf/1HEdyE/NUZe8ChAZaortOu3IlB6QGldm
	 6zi1q5bgtp2x/45gv8MAKEhoKF4igoavZq9PPIZRfin9CkILTWxcE0aB25o213DbQHn/N
	 P7WeKnwI+jOYFPq137U2k7EXW2XhfhFUX0444igOeWTMiBAPI/q+trzpSu+/x4Bn491ol
	 lERC8+u84+ZvsvrWmu3y/I4AfaKJQkkXmntyvUBf4vCpddqICpL24PACYVpPX/6GuUBCX
	 VwwDLL4CbrykAOg2IIC9/n1Hxcm2PINZiXMbxEo9HUUUPWNc5UsW9Hh+1TxptFfmDhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=06nFaMg9xTTwHw42dlpQzm7etxaVB/vw2B2ENuvNkVc=;
	b=psrtf5i3mvvwW2CyS8XZvzMruhMs1C9W51PX57VY8ClRbReJ5PR20OpO4ljvEnXsb1dw
	 Kocpkg9tvisXksHs3UFftUEJGqsry+iUwqd35gOuJaCcUGhUCimRgQvJcPSm2OpEixTCX
	 bK/038QD9xc1Dc10N1Q48Q89Q1ar07M7I+2iMreyEt0FOj+ijB8h2OmDIIU4ziI+J+see
	 C/w3fdykTOt3kHjb2zIgriYnN7HjU/CyxATWPYHebFHodYJHMuscQFuZOKiTLv5qxtdG0
	 2JCU0JxG+uDGtU6bx8BZz+uFzrDsdbBBkg8h/4fWQwTFjpDQ0v8gw5ty50/eGNQt/nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="iuaM0gL/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA000606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 22:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA000606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=iuaM0gL/
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b9217a01f6so44225777b3.0
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 14:09:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798495766; cv=none;
        d=google.com; s=arc-20260327;
        b=SO+iNDBSYgvqCfUaLauyNsIaZ10sSAqKMOr3ohS5/ts++SMNbfDSxp5wApGGwfpo4b
         G38a1Z7w1a/e+QvQHQ4XgCFiQXh9UrXM1TuspRI9kiWZ55NYaOXnaLmPFeaLYc5jJV83
         yAceGpDMyhNuYQY4Osuj7NCWCBXj4oYOMBsyTCHoPwy+hV9FGJRGwRv/uC6Y5t38y81U
         snG6cRp4nKt2u1Xg2O92bs6SYZ/68l/M7Ji6MaTDx0h82WStzg96HAgMN1Lm7KNA8PYQ
         DV6a4WvYbxvAP9ULugBT5zcF3yy4UEIn1h6ov9ssdEt98FMfLLFkvhwvnuhO8vCR9LxF
         Kpxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=06nFaMg9xTTwHw42dlpQzm7etxaVB/vw2B2ENuvNkVc=;
        fh=1sLLHyz16lSI2bd5RFSd0y1wJhnGJ/Q/sTEeyJPxsJI=;
        b=cy52xflpwA2nyjM5kU5f7IiF8HJ237dbjZwSFHoMnSGkJYNidlMbx9wKdgNdN3QrDT
         ekI+XVXpaXQlMlbtuqKl4/gOhmBTxB5/4XNlY3y5ndO5emU4YFwxGMHJCt2295f0Xrkc
         aC8f9B2uYR0DTLly1U56WOnF26ln1Ehm6fvFjNcRjwhdnQAD3wbBOpau+qBjl3B+Mx6y
         RNwNqd0r5s6a9+6qOsiWmaTFw6nh+akwQu3TkvdzV9K7uEjmTpPtPY/8hXHB76ULVxRb
         ZU1FXRAPh8fj60KVkkasLdCFGQICkjG9ySF2+I6WvUrwuMH5A4cNzy2UeXKWAhlbCZ8b
         r0AA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798495766; x=1799100566; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=06nFaMg9xTTwHw42dlpQzm7etxaVB/vw2B2ENuvNkVc=;
        b=iuaM0gL/E9u7oB6YquQSP293axHFOljgGSxu06HB2nTcfcVHPDWtD3eyVeN8kHEO3T
         YihTsaf9y51g893/G4SQnWNhFYJ+kAEAXa55142YHq/u7XFCNjRkrlA+r/eWm+0GAzdg
         7nD0Gr9nEUkhIFWHlqBzVWH8LkiwgiNWG3WzBs5kJ9CHF2bjdNK+chvRUROa1htQUfnM
         EQdehTNf3j5Hlz0cjFN++VfPsqGGjeIJYZJ0fegJD97KOfgnsbMuFpVlB/SEqUrfL0uk
         +rH4exLo6o+2WMHxk7QpeeGCsYBrfbINZGlChKf+3ccyoPXaMGrJs252q1g00t0ioL4f
         Eh8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798495766; x=1799100566;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=06nFaMg9xTTwHw42dlpQzm7etxaVB/vw2B2ENuvNkVc=;
        b=mhZUdIcMLohnpg+7R2fwNQp8cFb+Bk+HEW3dxNXod2CUzA7WOatJ3BwJ+tT6zFvxa0
         +VytXLR1xTA9tsxPwTn163fqmTG07Wwobn0n0K7CntI+nZiQpx6UIyXrEf98a1ywkgXI
         W8q5DmLAiW6x0FZCj48vMYns1bYCpQgI7Kd66OCORAl9g2Cb9uj6aANRMcv5aLcEwat4
         HUB4LygNorXjz7G38J9zyvumyOYeNZ25PI8Ut4kfw9toSZYubx2dSpAiSAu1DFMbKxVL
         1QVSmhiV7xKOqVdoEje2J7NYgh14xIqVztENpVNEKM3E9fq51r2abwwtUtuS6X+1K8dX
         fx1Q==
X-Gm-Message-State: AB4q+uGi6ciyC5oobPBky4Esuf29zM4jRpi9fx+TFFkkiL+kTHn9iUyp
	S3DFOtSCVsbuT66CIHNf6bBzDfOnWnCg8CJaX3c/k/IYDEy05BgS/xfriHBrwA8ljps4zbQ14SC
	a/aa/hUNjDV7lJZ97bOQVJslTsSdbFvHsOAFKcB6PtOSKRpNfGw3Ue/Cc
X-Gm-Gg: AZFdTZd7cgNzmHMF0Bjxi4ArAUYggFizylZdOFZW5Gr+t7oe/UnHSF8miBs8ma4nVmV
	Tl//ky0GmHIDRacaE90nHcRP2oI/6OABjPkpvwBBNKIcFgvm6uH23VSd1nCwX1l0l0/QEgpeFlq
	z7avrvnt5CG7WYNo6nKk9g1NHyOc30SWy4kfrHU4+wGku5IwlHLN0RfdLgEK+eCjaLKUJF+Wkq0
	7Skld4Tuo349HqG8cSXin7gmSz+dhrp7hThKzfQUd2T6cWl4PWyZzmUuYUgP1AchK1YQzR7sla3
	D6k5+BjJhoKh9zzQKxStsuaXgJ/5ZVrdgZekfmp6d7UQjp7HA9FnQd0PXFXRDuupJ+Qvfq2b4v9
	NpJnZaOCEHtu6uvqAymDDOGkCIXbPnY9m9n5meIV091hUhNsgQICAvSXKTsLbSn7355xR1qJ/Xb
	v0fCbiasU4/56/m6VFCC3A3cM+cpY2D8/DZTh7fVG9o/JD/jNJc7F/azCr0OzMWuzDr+1uCnfX9
	Uiwh7ayd6SeDCW92R3+C3y4ATRqWMHKwinbbKrwwbtrw4abkqYeZgxG4LBC56geVXkzdGYWlEMl
	KNr3XiwM9XUQSN+4sG9G9D+LabGxscbg5ndg1eRqB5nv18z0DCjTl7uoXInzNbKECtjqVV5aYRY
	jG+cWqHfUrL6K3Bmjbp7J81XNjMjvogxDo7jKXo70NC0SzV6aS6Yk
X-Received: by 2002:a05:690c:290:b0:8b9:4ad:6307 with SMTP id
 00721157ae682-8b91925a937mr70433247b3.28.1798495765692; Mon, 28 Dec 2026
 14:09:25 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222192245.297995-1-julius@bairaktaris.de>
 <20261222192245.297995-2-julius@bairaktaris.de> <f446edf270ffca81de3e4aef0b67e41d327c09a2.camel@sipsolutions.net>
 <CAC1t37+ceh1hBhGnbtiLtS7R54Paa3fXm0gv9dpr1rSb+j7S5w@mail.gmail.com>
In-Reply-To: <CAC1t37+ceh1hBhGnbtiLtS7R54Paa3fXm0gv9dpr1rSb+j7S5w@mail.gmail.com>
From: Julius Bairaktaris <julius@bairaktaris.de>
Date: Mon, 28 Dec 2026 23:08:48 +0100
X-Gm-Features: Aa3M54pp4FeWfWF9FVEItfxM_CU9AIHod4LNYdy1CWYJCtC8ViyCAqz098mP7wE
Message-ID: <CAC1t37LnZj=avDpFyORDorcaGnUUrCZvV=j9Hb4onLsjppqB-g@mail.gmail.com>
Subject: Re: [PATCH wireless-next v3 1/3] wifi: mac80211: count the segments
 of a received GSO frame
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, 
	jjohnson@kernel.org, nbd@nbd.name
Content-Type: text/plain; charset="UTF-8"

> My ath11k patch merges TCP segments before mac80211 counts them. In an
> upload test 14.6M segments became 1.36M frames, so "iw station dump" and
> the netdev would show about a tenth of the packets.


I will change my ath11k patch. Please drop this patch
