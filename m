Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798717965;
	b=FWjalyTcKGq282rlqchR6reSchoHs7QohnuVbRWjIy/dTvjwvxGpxF6m1hys3LHKzVw/
	 WQmdqN2mTKlzx0IexJsl5WQghIaNvbVPfPWjslSr5OfOWULD2kmQVVLWofnpz0jjNi9pd
	 vC0FP34XeqUIHjxrQpq9L2n5gGZIE56Yvq5vOt62hWy9LWLhqujYXwBdRevg+rtinbxPH
	 osj6YxmWWVvFAuuT1rymItTBA2LcZefkgYnJnvDk0/b/e2KRfQnqnS4EjwPiAJ02MApw3
	 3ImT2eYi4OolLml1PHWwZQkB+IkuOMv/XtOxhEYKpp0+Gh4LrqNFsi3eZ1G7hkjJvlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=hFydvtuxUbywhNNDGaCVCRqLK7A4lFEvXGm4gtv3K1E=;
	b=UmVaakaqqv63eLIwGQfQqCtK6Wv4xXISmWQUXrjJi1UFABirVPq0d41gcgk+MgHtFDo2
	 dcF3sdt+We5BoUzq0zWtYO2x02R1dZUJUy5/3r099B44/a9TDVdo3duiW+pPd705QjUW0
	 hiPsnoyTA6vBoLsIKbaXF6TNs+9k3uspUQYayToMKHLavQLSBQvL+rPT7FKTUqa/i0bPF
	 7JGXDsq/s7KWmc0mx+6K2eFVj75cS8ybo/gWM+lnRqrWmkSC/mSWV2ViZSxp64mv99iOL
	 ymht+IJugOoaecbAIMzuhNQjXM5iFNms7F8m+fow+pHr6P8x/yZ34LKg4uM6j2nNzzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ohx42mr4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FFF7606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 11:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FFF7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ohx42mr4
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b7a47e4595so75056807b3.0
        for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 03:52:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798717964; cv=none;
        d=google.com; s=arc-20260327;
        b=oEI76yO9XmbcPUUcwgmDu9lPyhpDXDsNBnSJdF8BMHmCeo6UAukT7fCy50Po3/TVDl
         P+c6yzVI1XO/DBjrKUMLKTTb7sU3WK3RPZhixY0+4EsTJM3OJxJhgEEGpI65d5dcRxtl
         OwCi9NNMbpCW8HTixhp6SpoKYX6KEFuPIQkq3PRKosb3uNUqPjesuhUoj4UCoaXHuEzX
         fwKPiafS1T+MJWVUUxgm8wbM1jzOP5AsTr54fXno6qWG2IAFk0/tyCX3L/WXw4lsZove
         EmKbDW+SRYdxjvaLL3N0O5dY0wLIaB/WWdnA4B4rUGEfIF9oSYB/CQG2X3dn9xRjsjnq
         UVMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=hFydvtuxUbywhNNDGaCVCRqLK7A4lFEvXGm4gtv3K1E=;
        fh=unOd+iR/s4g3ccNRscfqoIvCvfbfQt24cpkffWnNbx8=;
        b=jB+qcHLVDN7zGe0Qioc5TXbkOuZaH0CN/V7wYBmBuXWgJsY9DKCK/Dhtl3ra7P94ha
         XyuxRSxReId5XQa1cHaKV5pGfNEh+shpZt61Ymad/pZgwINQPz9AkQ9TUlfHN19i5e4m
         mjN0dW1BkNkB+Zhs0AZCxWZ2uC9dPP4dYRahmA6ELYy7dngLbloPIYNuphPUgbCD1aWk
         J9VGStHLPCPn5s8x1Yp7OUZMb7E7CIactd932O2a3Q2IUxYJvyBMBSar0E60MCqMwYAX
         hcb+02hG4OTasredlSWw+sfGiU3wZk1rQmplPjP2SugliBl+VO6xc07eG+IIq4N1jBRJ
         aEkg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798717964; x=1799322764; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hFydvtuxUbywhNNDGaCVCRqLK7A4lFEvXGm4gtv3K1E=;
        b=Ohx42mr4G0w6011mtL3/eR6j36lSV/aaf3Cxs6Ww5SDut4GtvTU9kRPpypCU7vfNsG
         r0Z0QkZ1/yvwEKxiisOmIszi2Kz27ya/EOFjE+WErH+N9/5wcGq8BpqEvdSxUxakXRvP
         9TUHY0D5NaJCJLu56eKciCQ8ZnF1rx5YSPa+34s2YDuP9ysRiRPuNDgSJo4DJ50f0ruX
         aZREySuJMYGDNruS/envrHnKwDO5CcoT2eAs62792Kq4jiWAZyb22AwnopoefmgANE56
         dG5tg0mxO/mGzv2b8p6j9xlQMmnCSwkmYPxRIK1Q5HAcqbaziAzW9pGnhMZz+4TyihWC
         rYhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717964; x=1799322764;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hFydvtuxUbywhNNDGaCVCRqLK7A4lFEvXGm4gtv3K1E=;
        b=wI0sbXvPpkm6slMoGcZ+d5gDvz0Y+b/dsO4ZuWGfYKlh8gZvgNsT1ucJPVwXzseDai
         23Op5RyWUAE2S0mrDieZz5dgMUOQr1J4/8w+puOeJgHhtgOnpTNA9NpoAtXYPUKrGkdD
         9EXSo5WTEzjFn6mKOsdK/eR09u7emUGlR9HFvgFhlWwb3LwrnEKG71mNTVb5y/3SDqvQ
         bD0HTBVjmq460osA+QzxdIgL/Q26/BauvNdLcq+qH+6RpokuSfA9DBaWJAdDLbf1CJaU
         xcUUtuun/Y78o6SY25mGwlyC0FCa4owcn4Uxod95IUYaf75vW8JcracWS9am1VhlPFhQ
         ErWw==
X-Gm-Message-State: AB4q+uFhJog2dXN4Bbn6clPNUGdgpQVlcdgQ9gdgZlHFhD6/k54NsTtp
	0eZlrDgZvTywnlMIc+Jv1q0/OzMq5AT0FWO7gDZ0I1MfAmdsHcDwOKTnGK7TD1+PMLhK3WU0Lg8
	5WucVw+VCdyrrvy0QluxVUfg7FzjFW5Q=
X-Gm-Gg: AZFdTZdI8ECsAUW5vU6z3KXuWZq6E3g2wd5RLB6C2SUO4ncgC9TMHvCSmeXCNBImtjQ
	ONhh6ni+MbGVafOAcG0fvW+4vpklpDclqILpyhym/ra3xdOk+cGwOvNe6as9i0vJ61Vy8I8JdIK
	UaAvw/XYEcM6ULfT7f+z5mxYwPz3ODBBII9yRFrRG1sLOpOzgjjySOUnWT9rfsp6HQqGolo3Zr5
	tWpvw8rzfrg36/wwsC13qvjnXJHa+Yoke/rBgLnykA2jjoEDgvPZieorjKPIrw1nrOZ4rQdYC9g
	ZVQDoYt7gA01itszNpkLff1fLxWmiAaTqpzQFCgc88aa59kX4ow8d0ZO/35btZs++Em1ujoYFUc
	+jq0hh68mtEKN/QXvB8ulP00VB3R2z2TfVyXQtKGa+dJaw5JgeJaCg1FZGyQ=
X-Received: by 2002:a05:690c:b98:b0:8b7:def1:3728 with SMTP id
 00721157ae682-8b9114bbe62mr112614337b3.3.1798717964358; Thu, 31 Dec 2026
 03:52:44 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?Q?Martin_Kvas=C5=88ovsk=C3=BD?= <matusik.matko@gmail.com>
Date: Thu, 31 Dec 2026 12:52:32 +0100
X-Gm-Features: Aa3M54o8mubcrX3oY_qDEkosar49gORZ78fZMj-pjPCv9ccSmhntsdc3IAU5iW8
Message-ID: <CAM63wNYtiZo2_0Fui0LviRnw74Acn5GwESEPrWGP0g6FzyixVA@mail.gmail.com>
Subject: ath12k: WCN7850: DMAR write faults to freed REO queue buffers after
 802.11r roaming
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

we see two problems with WCN7850 in client mode on kernel 7.3.10, both
after 802.11r roams:

1. The card writes to REO queue buffers that the driver has already
freed. We traced 10 DMAR write
   faults. All 10 were in freed buffers, 0.26 to 10.29 seconds after the free.
2. "BUG: Bad page state" with refcount -1: 4 times in 1203 good roams,
also with iommu.strict=1.

We do not know if the first problem causes the second one. Kernel
7.4.0 has the DMAR faults too.

All details and logs are here:
https://bugzilla.kernel.org/show_bug.cgi?id=222507

The first problem looks similar to the REO queue patches of 31 August
and 7 December 2026. In our
trace, 5 of 10 writes came more than 5 seconds after the free, so a
wait of 5 seconds may be too
short for WCN7850.

We can test patches on real hardware.

Thank you,
Martin
