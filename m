Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798421811;
	b=qo2oDWIC+MyTT0lBXhYqFxb1vqYBK/znYgwOp4WkFA5B6/mh+U7M/aWaTqUpNyBgFccw
	 FvL2twDwZzB2BKda88nBzdOaqmh287w08UulatLG5w/DNienJVc0lEWW6uiZ3UW4IICPz
	 glLm236nSt87DMYy2/KbWwIcpuRQWhiyorTsCFaRLXoBH0DZ05e1HOPkzujgjdsfi6cDX
	 taXOReEQsb1qhKqYtUymTsdOKatV3Ozwe/v+gA5R8Ui1RqAYe2zZFEJjmLhFt7FV2TTtD
	 Ih/4exNd+Eb0/jGK4yGKbBlMfvrWCB3YWwDi/1Xbi/gDFTn2mCm0Dkl3HGLN8iM4gJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798421811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Nf/ZqwfjP5mld0zrNaIym3LRuWw4By9RxdZW64MIS2A=;
	b=vD8IFI17au9757CRHh1K5HGlQqg/aKT8ueT0IJ/f6Xqcu9qdahxiRee7fFWo88Wu/Sdm
	 YdAAddkkzVAWtuFtwBkNONg/73N/UozySahSqxIq8WrERFaluy6V4NkI8Ew0qgQStIJRT
	 OUay94a5dmv32I2g3Ou34Tb1LIHEFiu7Yc0n2tS32xzmZ/HhNfr14TiW6KTaHYLZhzaO5
	 xZ77vURTDvZZoOhh6Zrui/+ySfem+qdlfxNr5YK1gkeiKdLtBGGLQVsMY6R7Ic5eTpySv
	 yCGPeNuPl+fIiXHwzqko3WbxGHIgh9QkFWVFPYodVYW90iqa7X9vfIRpYUwvmXuZ4Pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UY0v6VfX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69783606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 01:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69783606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UY0v6VfX
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-6821834c848so3226201d50.1
        for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 17:36:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798421810; cv=none;
        d=google.com; s=arc-20260327;
        b=FcqrE789Wyz9CYcutqnCJy8LWWjG7g+IqqMeetvwTJclNqnorSTuJAp57KvrWQRs6c
         ZeoMmo0TZvhKSJ9dZs8TRoanjoksfvybneLKDhitqYcy5wJN75+56PHLZi0sFvDg4DMj
         OYUe/7aBk6naylsqfIBQrA3v+ZONbiqQsF7/wps7swngHxVTeTDTh/lO7y+fqYS87YFp
         bMoXuyEoA21hB3WlV3Ervb972o6cZ7gZtCv6A8WKS1f2509HILR5IG9RxrYxab1LH52Z
         b2374ek+PlEBPxHDqLXM3s9O4ICkoH7Bidi1P+d4AT1OtzrWicJIpwSNT97m1XpvBZ/8
         hLjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Nf/ZqwfjP5mld0zrNaIym3LRuWw4By9RxdZW64MIS2A=;
        fh=swl3X4UDNVUqDflV4dqMoxxHnMiuCU3s5hFfMnOC/AU=;
        b=fEL0HKPgh0Fsd/3WPz+i5+Ej9SPR/MBRrHQgWRoaREcWyvDmN/oK9A2zowbpaoj1Fa
         tSrrSpf4tgpvzF4kR0uHN35L/wwnisY2kL5Vw1rXKwUMQwf+hQTFn8vS9GIvagqwAe2g
         BuzkbfNBsU0+uvKIABn5297HOVysL3+SL3LnGIC6m3i8kYEnP2n7oyPEy4tV6G40gZiG
         ZJ3Q48WSRzUjeXtkeBBr2rjCY2JkU1rjdJkSuPFKPZjt6sPr0GmhUFJjyvvlkOHcjQLB
         lIEHOVrgA0V6M+pW02aBYjNFwseTVgn+QnTXEe6lxR4ZzjBRO5ybzDO7KvKL56oWCwDb
         182g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798421810; x=1799026610; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nf/ZqwfjP5mld0zrNaIym3LRuWw4By9RxdZW64MIS2A=;
        b=UY0v6VfXa2Pqq3L0O+djkSGmoRO2iZ6NZpN+2EAnXZ1fpE8N15KmCRlLWwnesTxalP
         KZc5sAc28jcqwXDgDVJDuTSoD+4pgjt1xMDMdTPeMNEBPPkEiclL7ilObsTSix0AF34i
         eRd6ruMQEmo6GJsKUIyc9OBXeP9q4qkxyQy8vYLbZq5cxun5zofQkYrnBfj9Z7vpjH2L
         Jls3lWt3ojKNHHmjn707izOUUOGgItiRScjLkKrwjz8sa7F4CGDE73ORDo02wEUF7PwK
         uoafe0eMC8g0zHVKKtEdWrU93uTlh6E/RpGYB2qy5VRB+cOtdi+8SaLIjRFln9rf4en8
         p9CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798421810; x=1799026610;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Nf/ZqwfjP5mld0zrNaIym3LRuWw4By9RxdZW64MIS2A=;
        b=dTodVk+UZU8zHwPSKWztQzaD3CtXjZauUcfUt5UQx5CpIi8kvJ1N5zcUx/ydjYFvaD
         JENvRjcs5iwDPfJ3QqmQbiJ1f5lxt+47X+TSZ2TvFm8OPphGQd+RBLcJDRQPXgZ+ijKn
         Q18WCG2/LmnmCGxIozQrr2SryCTm1sGKzLJ7hF5cuaeNUDlsHR6JzKHc7LksNgAhhI1X
         7OCW13JJNtYzvwEVlhK7UrENhQFEPy8v4yasw9hK9ir5arenNHYiHocvKSTnRk79OJvi
         tMPXaezz+UstIn5zJ6PGAJC2LuLiEJerv/j/zG2zbM4L3z6fFTi1mrHO+emYY901QFev
         z8/Q==
X-Gm-Message-State: AB4q+uGl3f1qC5Rp19OTivB4VupT2/1liwMaioCrTbftrgXAmhkhn4Ox
	ZZfacVzHY4P+p00jxqMo73t4eNTmMzvwiP6QDoyT5Mhtj/a1Mw6RIzo1olYXJ8kv7qfTFyS1I0G
	gg9iXOI6uDMup5OrhYjk9uhRsDj7qsr5/k/Gr
X-Gm-Gg: AZFdTZdbfDzRV/cX58i6TTUusXwdZkkVj5A8rgq9nCKzMDXw5lmZQyu1PC9ESIXI+sP
	YCZyMg6emBn61Z7pUjURqqcZBvB+/pqitUa1MRM2kuvH+wbDGxttaXnLP6dbFxdatI9g6FElbfY
	bLGsU6Gvhk6MXbngcNjz13imliHmh5HO6YIsQFRDIIL1xHSM14P8BJHOYK+Hy8IbQpVQCJDxa8y
	ykSNNYdL/tVxW8V0iHBUrcMqLXPfEzueiqhEJ/F7Alaxjl3ZuVBmMeQt0zIP4psTYJXFBtbHgzc
	JpCBO6oMaN0j7x4fKd7suhOs8y853KpxbvmUvF7+F852jwfxx+FYGI/vr0J3qNFuwP0Zgcgee7y
	RgUjOMTCPACEaESPmQmoOpkqsQW/V+ujpkkMZCPR6LVqxFyxzmnXz+jBD
X-Received: by 2002:a05:690e:4084:b0:682:29ce:18c5 with SMTP id
 956f58d0204a3-68229ce27d9mr2639302d50.11.1798421810494; Sun, 27 Dec 2026
 17:36:50 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Drew Noel <drewmnoel@gmail.com>
Date: Sun, 27 Dec 2026 20:36:39 -0500
X-Gm-Features: Aa3M54q4WpGZc0ShRF_BZfyB4PL9DXRnT18rX8OtHJDvmwaoGhqSS5hczsCS_Ms
Message-ID: <CAF3yUvcA1-Tg7GLo1QMq_yAnh+XPu-w8K27P-AwdMi6ftoNNtw@mail.gmail.com>
Subject: [REGRESSION] mt7925e: ~100ms latency stalls with firmware 20261126113102
To: linux-mediatek@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, linux-firmware@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

My mt7925 wifi on my Framework 16 got noticeably slower after updating
linux-firmware from 20261124 to 20261224. About 25% of pings to my AP
take 50ms+, some at 104ms or 1000ms+ (similarly-positioned devices
average ~10ms). Almost no packet loss (about 0.1%), and nothing in
dmesg looks like a relevant error from mt7925e.

I swapped back to the previous version of the mediatek firmware, same
kernel (6.18.71-2-lts Arch + zfs), and the pings went back to about
7ms.

good: 20261016233029
bad:  20261126113102

ping -i 0.2 to the AP, 5GHz ch 40:

good:  00/225 over 50ms, avg 6ms, max 16ms
bad:   34/125 over 50ms, avg 34ms, max 209ms

The first few runs on the bad one were worse, avg around 80ms and max
over 1000ms.

Example of one of the ping sequences (in ms):

3.7 104 104 104 1.93 1.8 2.3 1.99 2.54 104 104 4.82 104 3.15 2.57

I figured it was power saving, but turning that off didn't help, and
neither did setting runtime-pm and deep-sleep to 0 in debugfs. The
downgrade did also rollback the Bluetooth 20261126113256 ->
20261016233221, so I can't definitely rule that out, but nothing was
connected to BT.

Happy to test stuff out if that helps!

Drew Noel
