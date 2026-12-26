Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798318309;
	b=2ViJBXTLq5tUWGOfq4Q3q+z5IRm8WvYfU+GG5eu8f98K30SCkwVSe4FEqXtPwssxoEId
	 QHPDVS00D1XTgrcTrWtfno1By/0HMSa9HPSp5xylI6RNbGXARWa/AmaDmCCgGXaZBVdVT
	 g6rlsWYiiBCiisO18FSZHvhIMc7QQhnrZX1zQ0jAhYtP7kqA2uqsWDEfe14Yb6rPgvj3g
	 NCAN7EHBFWQTmmHqWxiOVEi4rpZIpmt6RDUDNj7Jwm4SY8hP76k60+dT1OjvWrxdpsMxg
	 hTZHKa/vXC5vEu8ZJkXAQW6tJtGcm/bB/EfydMsqwWTvU/nWRVbCsMY/YJSPi6GEM6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798318309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=BPZaIJ7VNQaF+axmilPQnZ3YKsO0sdb5uaMzHqb7hSw=;
	b=jqQg8fzJy1cXHxYfBvcN9ADG00pgTjktXL/6JCBlzv6rDXOXjxCqt6g+EZ9XgbNTVErj
	 oZcb53zOr9OL9q6cG5DRKAhkiJCsAdj/OmfYPiGfAJ8stDClDvBMx9cwzWdtjqilEh3HC
	 xak8s/gW0GMUz1cEoKBIZVfRHfLgLB230lZq/Kbay0+GnhoLwzN2UQ+yPZg7hu5FpNzw0
	 d6rQ0iPNKUVjLm3gu1m5J0OuNglQf3v99dtnw/4PfP/A3TCuE4XDz589F6y7KqkIDR6sh
	 JnEf5Tuk6TT63l2438eLktc3iFdl+iEOfpMLKJ6UUGJZOEzl2R7I/Q0PWq40lyrPQ8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=dYnxDOed;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3050D606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 20:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3050D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=dYnxDOed
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6d0388e5a53so6676081a12.3
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 12:51:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798318307; x=1798923107; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BPZaIJ7VNQaF+axmilPQnZ3YKsO0sdb5uaMzHqb7hSw=;
        b=dYnxDOedN4gy7C7H++ij3zFqd1HH/PVvd397HCNP55zNGfVKX2qTtqqHCCcxtVQi15
         jO4FNYfXPG7TwOimIP3riwm/h35ia4kZUwxl8OCOlu8+3nUIACQ0t5ouuUyiihXjuniM
         Kaqp8dAMB3f3CI3EXR65aWIC9WJhE5qNwgb620INwEsFxQyU9z7nFBVz13WHJpE46FWj
         aoq1QyESWkeMjcc1K5BlblDxLIsEEVtXt3V6kXF7WxuUSuMaclkhKgMUaJUKkjYzatnm
         WFrdBLGz7NAN73zm+EWJLLjhCms9dnZc21RiN8N6GBpgCItovCFq/lmLH7aaZ958T9KA
         R9Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798318307; x=1798923107;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BPZaIJ7VNQaF+axmilPQnZ3YKsO0sdb5uaMzHqb7hSw=;
        b=AY4a1kNC7olxwbmBDWFedxuyUgHG3NWUu88zndfQB+gPln6axAZZRkYr6XiXqpUBsF
         lBPkthlaPiBMvebLnwoQZdbI771p9l771AMcZpuEv1uudyVoUAmI+3i20HttUKLaJWhY
         w23MzsGt/C27qMtYsUrDfc8O+xemybCL+dr3gGdQbsmc+71vbq7ZdDAyOB5kDEnFEdad
         gu49Il5rGW1K6Vog0OJLvporJXnttAQKxyDAFj6P55NJ8/QTW2+qEQkBn+/OYnwwtcO3
         MFEpD+DddSjrlxn+miDRgFMxbid86gIDCRxMTqLLNFkhTEHeH8EPMLNlkBI/nmZ93xwE
         uGPA==
X-Forwarded-Encrypted: i=1; AL+hErEps/FgjDbGj7vdnSdtK1L+FulW7JiN6Le7UxcYoxq4lI7fBsVCwiZL92zbj9r34vyj99jW8mnuV91QG5nWWg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFxcm6+6yqd1fIqezCydDjHzytpmm1g6nre3Yn0thkszG5pKg5m
	PFFAgcHPYBSXhQeLxdSZ6PcMOpm/Bw2uyJ0c/QhPBHX6PN+OelVK4VgXcRKrjoE0T6XsKfrfTE+
	rLmo=
X-Gm-Gg: AZFdTZfwQdgHWBH+LrNEKNVdsBZ3yeOzmkQtasMAza0JhDPIlOH0A80t+FOu7wJ4Egc
	CQMxIITGiev4Heq/QDwk+1INovyB89JxYynmVhYy0/AJI2l7piE6yo6qWxi3m97Wn6RhfrZfy7C
	3iLiEfnlaHn9UIgUFMh5imbq6tFJyjmpssjuiQJVJZhitTcVpABnibUMKz7U9mMufj3lD6oHX2f
	g1yh7V/orQ6QWsaEUyLR+BW3QBdyCaAkR7/Or3Pb0aZYXjGsssKD+xfJPlChJbZTdE8Y19qhRFs
	hL3m1iJ8z0yvoyHaz0guoKfVfMWCXp6Ftw/U0DXlX+bm/0wX3zoSV9kGRaeRNegk9biU8TrUKtU
	6XqQ6ULCpDY4LBHg3DSDAv3uHZdfy2mxjHFI96BP4FmnXgIBJtKLNwmvCILa48AVaAAGIK2kYQ6
	N63WV0K8rHIg6PNrbIr3oARcuu4zSSjuPJ2aKSbZZeZ71fegkSUVo7vDVViRoTFsBxCGQoeFBeB
	wmPIZHGm1OqH1thnSYpZ6ujZ2wJ7KLyixb+173BryVQ6hc7JqlVKADNUqkuyms3vcjkamL8GqvA
	zu3R2iFE3TzGhePZj00bOpWM46hdJ9elL8tqBhRg20eraCqHlAde84xw3H3XVHK06/xK+Wcf1Ho
	WEdcsyR2fwXmN7/KtEn7kZcnOHkzqEKVpiFn8C94DpbrB+M73crsS4dcTAZY4NwAek2B/oRiuX8
	w229ly4PpjEa/h8fGaOKM2bcmZ46nUWr/m5J77AGgk8Au8zvVUForbyzcKqK1URWRyqz1sI76H6
	Zjwzrgx0HB9/Y7d6GnXtBoObrWYBcWgMwwFwdfK6poaJI5L6CrOayV+i0KOHS4vuwBZ451o1cX0
	SKaGT6zGl2Y7VLZ72onQ4iZY/IugnnjrRJRhKiOgTIgccTowD3727/oiF99qREi41DLUpfVmMAM
	=
X-Received: by 2002:a05:6402:241a:b0:6c7:2194:ce60 with SMTP id 4fb4d7f45d1cf-6d30055a900mr7888932a12.45.1798318307538;
        Sat, 26 Dec 2026 12:51:47 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d1c41a565bsm4936076a12.21.2026.12.26.12.51.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:51:46 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next v2 0/2] wifi: ath11k, ath12k: request firmware-2.bin directly
In-Reply-To: <20261114222058.184034-1-julius@bairaktaris.de>
References: <20261114222058.184034-1-julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:51:45 +0100
Message-ID: <20261224-13-1211600-julius@bairaktaris.de>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

On Sat, 14 Nov 2026 23:20:56 +0100, Julius Bairaktaris wrote:
> ath11k and ath12k request the optional firmware-2.bin with [...]

I withdraw this series. Too many of my patches are pending, and I do not
plan to send this one again.

Julius
