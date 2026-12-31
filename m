Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798701927;
	b=GbN7gvppCFJRg/jR7+Et0kVgOrFwRKN9b03uBHlTf5T7nN1aIjnJeVfL3XO0x2KcSZpu
	 rPViwczS9ZVSJM1u7kXfGfKLe0uXMfANj32Ras5GsjXyVlQ8SSB7vx0GoJIGgyZknf26l
	 4JnM6kFGUbGw6eoN56+kYLELGUk7bTVzUSnqmvSnSrti2n1hz/nihbNQYvUdLa5x6CsUb
	 6+3kTJ7cUm6b1AovjzuYcQx3gu1YKOPw8Q1lNVmyfF1xXEtzbv7TuQwKbdDakeGou92Fw
	 KKdf9AwbLWkqmCItjwnDbfWAqIP1Rc7sXpwxRElEMwWD1TUEEwe2sXnhSsLmI1jX5hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798701927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1hk8vms16slJbSUM3R55E6wbIAn+Hss8tEFMPyNg4NI=;
	b=By/CC1qi2r9+kHpDQKNinENb56O5/+utdo/SMMCLNaB8E9FY405J57ee+aBLX9VXBSX1
	 gdVmNRRvVq1LcxolaAVGtZwPHnq+AJjNzl7+8oks79tUg2yRWI/r8Kyv00JxCXFtQ08xD
	 yF4+4d6LHuO1S26NX4emWitvMrtsIpGxghXM9y0jw726r/PPMVWPuBCWB8+Ei+uPp7MkU
	 EC1FmrmM32CoIyscSi1ibdo7wb7QaOJZN8bPaQ2MI4CeBo8AcDOrVyvJHGXFQJL1IzLMw
	 UH59dXC/W2Ny2rwtUqufmHOM5PJDDuLNlhaAiFZH/u52l5/MycJygIT/mx/adk4Z15Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eQZ0IQaf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E58C2606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 07:25:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E58C2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eQZ0IQaf
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c56bf0629c1so1291207466b.1
        for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 23:25:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798701925; cv=none;
        d=google.com; s=arc-20260327;
        b=ULqTW7wW/re3Y0PxnGqAMHbbD9Y83SOUpdudBzYD+Lc6beqOcVmhD5V5m1393qEM7C
         ++2EdODzw/7SkI/0OEfzdA2T8xf0I+TreHxiZKWulE4X7pBbUiPUEwQc0BqmfbAH2Gcd
         YomwpOcaTMo4J0tt/g59glXMQFloc2Q/2CSaeXZUbO8ulBSJLqUxhCqsoj+CBoK5mlA8
         IrivtWi9IFfUl8BaiB3pEu+puR8uyFMSMe9XZsDF96Ye1thHwRz/+StRecCYO9Vv4ZbJ
         fb3oidFtgZPlBw9G98dyh+QGbxrWMGPvi5FnndRaWWgsZCTX2ZTzHhTxkVR9RV3ZmKuY
         K0vA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1hk8vms16slJbSUM3R55E6wbIAn+Hss8tEFMPyNg4NI=;
        fh=jqlevUZOJHRAILil5HpT3IhvDmhxOJCqCX69quB8qQY=;
        b=h7GlK8L1yljexn/A/o3OflOnr2KaMmLFVGFczHzVUwjrzF061m4OMplMaR4ss+Lcz4
         NbAo2Z4QGI7UjRyuGPBgJ1F4w/lvE+39UO8yqgbvnl9N4QA+q0a35fjed4CsjDyf0SSJ
         /uOkMbNR78sfxtt1vStGqttqBJxTn2fZ8Jp/A8AyJya50sePBOkkfwR+eNbsTgC9FQBx
         lQyV8N3EwLn2i2U413N2XDn7B0pI9RW49Es5ReCSvX0+bCJ18AJtlyjXdTfak7Xj3tVC
         460anhNOl3qjw16N3DzgEBwckd+jywf6HsHwxk3oJazO9vrqg8rmDAKcKdjkzLdZX2k8
         VvCw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798701925; x=1799306725; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1hk8vms16slJbSUM3R55E6wbIAn+Hss8tEFMPyNg4NI=;
        b=eQZ0IQafK+UuegvVK9VkjhjILKlvKAXjtlVAWa/av0MZrpD1E5yPo1xVSVmtMLgIh4
         BizXsfp8/0b5baCQQwJ/mM+7hmLcWzpnrOiN36xhQ2Z9wiWmdwIMi02GcI1jdcs6HqwS
         DD2DDgvJTwPiwjAQrqK3XLkZGKUmkgec2CQAQFNNDDdEh3bDCTbnfit1LBoPA1q9mI9g
         vUX6IgNh5yQpjZ5NrQdPzPqHMMBTtRycftj3qnNcy5rvX69Twi+321Ye+0Jv8giIBIQC
         1/xgZaQ0hluGgYsX8o7j9g08gpzGB2Q3iRqVuZDfNRAFU8CH3q+S4qX/cQfonXU6KHqe
         xtFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798701925; x=1799306725;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1hk8vms16slJbSUM3R55E6wbIAn+Hss8tEFMPyNg4NI=;
        b=Q0tdISiQP1x6azcR7tKTHZ8AMdDMoK4SIZpslqtzrGaxMpdZS3nEnWRcJzt/DqTnU+
         WX2Nl0hygvrNhAlM3fDDKRYPVYnbZbsl8IEIt7WxoImpXZZN64xG/espiRTIIdN6ZHzX
         NeiOQLSW8RLO0hzdyfsQyWjai6Qjt2SnZRP0bniJ7iI01cHFaTNhDRIbgKMMDtTEQDUr
         4RAyk52IX+V0xA/oFNZ5CPToTg2/aaJTFs6rdSqZdQjITjyqMI/j25cnNrLdLbEH3vfI
         ckC3A/w8Qp+lwnUtReypW6Y79fRAYAXlO7Vgr9IGkfjjiVPQZ6Ponm1OW+UPD49LYz5j
         quDw==
X-Forwarded-Encrypted: i=1; AL+hErGWPAyngPke4/RaA4YW6vV2Jb4hZIwyjkUzrccjiCpJCw2WUFNTH7dELsthhe0feybVcXwqVBrrEZKFST4quw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGgB6CAp54sY7n7e2ZnJ/sjgPQplKlqiL3ulzk8FH9bu0uYuc1H
	ZP1cq+vQ3+Ne2jkB9r2OXplPMmgyFnMBUpC6IJx2PHuHvvIvOl7kWJfLvx6yWQ5CQqeyl5OyEQf
	oWZclmXxcek+uZYN7n0Ek7cs9X9+yqT4=
X-Gm-Gg: AZFdTZcYiPo9Ju5idGLUHruryVcvHVlvaqSrT1Fp17ElU8gY/yPm8cGpZpUf/8cUOU4
	OeCyvM8mYLUCcd5YKt4e1OQXvi1MXAI4ynUZAHqvRQ9a+W6/jhxyux5QrxTliwN77DvjBZFJGXV
	Llw5pCiuAMPc7SB/GXuS/ObTC/yuM/Eg4C+xAWRc/uyRCzoe9cmpi2FWRrvAUNTIZVX45neaHg8
	cwET1WrAwU5jk3mHP6mrpRQPnA3+XnWe6sfT3e3GwaIrr7yl+OJMIUJ/k2NZpHrkB9e/W9+IGTm
	xjjeD+p2k51cDT0M3tf/D2UywtezQJCLXkY/tgEvBlDRorETm/YtsPAiRBCCD4W0LhP3iPDVlFd
	kZV5gMD3Yr7qTgUqkknt/SyCC5Enq1L8sy/+x4o0CL4WDdUQiuQiCDCgK
X-Received: by 2002:a05:6938:e051:20b0:c5a:7648:40c9 with SMTP id
 a640c23a62f3a-c5a764841f9mr327578766b.20.1798701925127; Wed, 30 Dec 2026
 23:25:25 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230061619.22539-1-wens@kernel.org>
In-Reply-To: <20261230061619.22539-1-wens@kernel.org>
From: Ping-Ke Shih <pkshih@gmail.com>
Date: Thu, 31 Dec 2026 15:25:12 +0800
X-Gm-Features: Aa3M54oUuLVLfPKdrkEacH_5JI3atNfxam_klAwM9CFXDzFX3Kx3tDTCOcK8UJs
Message-ID: <CAHrRpum7nQB1Y0_UcWf7pw7xBzQG=wh5J+MoTCJx8ySedmts4g@mail.gmail.com>
Subject: Re: [PATCH] wireless-regdb: Add AUTO-BW to 5150-5350 MHz for India (IN)
To: Chen-Yu Tsai <wens@kernel.org>
Cc: wireless-regdb@lists.infradead.org, Ping-Ke Shih <pkshih@realtek.com>, 
	linux-wireless@vger.kernel.org, 
	Aashish Sharma <aashish.sharma007.as@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Chen-Yu Tsai <wens@kernel.org> wrote:
>
> Add AUTO-BW to 5150-5350 MHz rules so that the two bands can be combined
> and used together for a 160 MHz wide channel.
>
> Reported-by: Aashish Sharma <aashish.sharma007.as@gmail.com>
> Closes: https://lore.kernel.org/wireless-regdb/CANTG8c2Zr-WD9EiwbpAoksE99TuMngKtkM5jqJDCLqLMCftRUg@mail.gmail.com/
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Reviewed-by: Ping-Ke Shih <pkshih@realtek.com>
