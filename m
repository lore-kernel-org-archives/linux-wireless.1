Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798181406;
	b=YuwA8SVDezRES62cj1DIZJLzlW/H+nHyv3TuuhI6beON74nVfljStlkz2cPnWSpKo1n6
	 9J6kyx5I91Yr078gEnFGmsbui4PiXkiLV4ttOBIUgxT7OfqvbxoV7CKdAaXTPQr0hhP7K
	 gkBmxOBAEjm75ABEkNt1jbmpunHXgTX5EE3H1g0Jtwocw+nrhnU5el3jqpjFdyngrXy4y
	 9C3862/1jOcAYymjimMbI50Z3KjU6R2UzPGBSfyEZ2BxOPip2qS0KF4bTt7IBWXo647AK
	 XLiHEn6WUwbtvkC4a74fMaC85QnpGjJYBRl5VPoFc2/bTn7i/lHAs9J7huq3lUaPn8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798181406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=VbQ+KM3v/0LePPYMHGYWJXzCi5oiiXv9gz4tmOgZelY=;
	b=IO0IV9OQoQVVqelJXbNOZvrNprfJEPbSFNqhp2evYdkfm7OJXfrzV1LP1xG1xfNlYYdr
	 7hhExY1OBRuhppoNwPlsYv11OeQebr48JpKWdA/Ww7TEiA9mwNgOXiGPt2PL+l4Sr/Tbb
	 P2IY+Xe2cKvU3iJ1fa9AH7D+50w6jZlzHVY2fu+jOOf9LLYSpmd1/tEXeM3KhsqOshini
	 isbSqpeCASWeg9LByxnSX16Zyh0nGBJBOIQTbI60Ye11X9JsZM4FU+Er0FXfX6rd6gxTr
	 IMJDh/3ew73BumpNi3mNKR86hGCM1bi4vatWcNBQL+drVx3ctl8tRcg+jL8/uQoaefQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xAiZW9R0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5422606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 06:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5422606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xAiZW9R0
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c56afafd76so2929642e87.0
        for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 22:50:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798181404; cv=none;
        d=google.com; s=arc-20260327;
        b=H4XBaAce/rOgNs8XuDlxnJwvR3QYyhWjssce8WNscxie3VqoK0CqGqfmVbihNiXAHR
         JAOGTG97r2uU/tunN7ypILb4e00FK9ioAw+3CfGn1AVPM0dXEVa2SzUInt/3wPsQw2rm
         nJTnjXseLtwcR9S3bzpH0ILF2NoUuUix7y4AXEM9Ql03scUxSyuaTWhaS3yHbA5yYQJv
         l5r+lfjS/F03V/UnE9BcWH6YljbucyH82jRjyHQ/tI7gU43Z0Rcz2Z9HC3EOvmte/TvS
         rMIBw/nSxq6hDok9s4WqWBOm9tZP2+bVKzOCsPVvR+VPrmd5fJud7t8dsmgni4kaDvLx
         9feQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=VbQ+KM3v/0LePPYMHGYWJXzCi5oiiXv9gz4tmOgZelY=;
        fh=9WldBRlRtbXZDyFR8AAB0r3m1QxMTnrA0PJPmHd+ThE=;
        b=Bw/v7YpWnRk+m2mb8YgGcQlgZUT6I+vGbqt4HrBP7F0RMwKbunGZ8DK8Jpbxz3z4G9
         eKVjJZR5145cguV6AQa3fBk8bd1AwadI691+hGijSeTYx1TOBXNbDmnEQAsIgC/ESF4d
         tTTPNi7EcGGeZF4+H1ibJcAQ57G2hci05SZcoMU/MQiIqurezCGMoaip6a3xt9wJEUum
         UD8LT7YiPgJpxzbj2mzLbrvrv5RYMkgnKY+44svlVmJE3rAI/QC5eXL973JK4huDhknL
         BKmxjyRidl1rMRJ80FD8WB4QKusaoHfIRfIoB5s11qRW/R6MIaUmPa3ktX1jpdV0dPxu
         a/jA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798181404; x=1798786204; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VbQ+KM3v/0LePPYMHGYWJXzCi5oiiXv9gz4tmOgZelY=;
        b=xAiZW9R08l8iaGVwzCieL63S8YwGdzcC2X4V7vmHAIcbcBRqSmvljGLduWGyO8kIwO
         ZmBsEsHj08jmMU91tINkZn5JiG/JuYrWMIMGGn/c09rDBN9DgVuAwC6E3X+fGmQmi8F3
         dolPjn/5vvRvP4PBfmaYuhIvP5gwaQOtBRnwOTMw5qZ05HKywGcwWjPSmupRwR090mAB
         AFqQIm9no3ZnspUgjvmD0NJAp276uI2hcrxINIve42MCID2SBc7KVVhQ8d2iPJTQAYIY
         1ML9Qf4aqdDcnrwEXVCAgKHOUntx71yKvoOYcNpHG+gbPqKr6fw+tjGpGdqf/UsTT4qP
         vn2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798181404; x=1798786204;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VbQ+KM3v/0LePPYMHGYWJXzCi5oiiXv9gz4tmOgZelY=;
        b=BztqthWPyxMRte5ccEMzcysv1IJQgMo5PP21dP1J2d0mkwOS0AJFQZY6qBGDoEL214
         q8sancHEPMfFFWJ7WcwzY0SFsxgSDVcIa3BydplqB1w2hxRsHUWYDigmfqINAw9wJ6Q4
         hk7NfsGjIMv7ryUkzUY7I76xgk7rOdtsmIB4gX+H1UjBbbPOO1GafHw2FT3RfA+GKFfg
         nOT8MDEMnFAjqFt8x0J0vUlMPHZ5eQnxGuLlx41PXA/0cR+C7FnOvWIph6LN+fEsbswL
         9vC18i+7fuYJMEDHzc5FxP5OH2iHU0+Twm68h84mjDDrsOjLzsXOsDJi3ZDPzGOKL+om
         ByFQ==
X-Gm-Message-State: AB4q+uGbtpwnwW5KO2pTehjkQGaFRltaLiT0Eez1YyApXcHSUod+wmG9
	2ZQ6HZpyrg4meCzQIyooOQfxgPZGfK7+LqkGC0+TeI/b/JnyfFOUsAVfWZBqx6ZbdZbRrPQTdTQ
	JfDHEKXqDyieRh6x6Q/42rvLwAHrzzvcei80V
X-Gm-Gg: AZFdTZdJokvOgkgh+0rjZrS6X/VIHwR4tpoje5wvbtmN1bAJPlo8zNfSEvbc4pTtUnG
	1gUdPevcEXYqeNeC3g1avsoTtCKXKbRQ9bMGEb6IRx9OB+HOKbqLXCtMpe3Y1/WTfqEDEN8sOaF
	KAD6w0seHdsykw8az2dfYipMGmVZHKXRGbv2jepUOkWzfM06SkuLNp94bSNjXDsHA1zlfkMAspg
	VgtiSoURUDTEPAMqQUo0NlmYAqQ+lf8qUBvljk2DneqtxC9QdxJd8aPWm66T1vLYJ/Fdaybh+zw
	lhXrHuC32iv4WpJjv6qFwtZ7eeawpCkYSyvtkryW6p84dVGxqSudroxIXAIkYkqwL/fmpYERyBW
	fA1nrgbUf+uqDj/kwU6rb5dE45PPAWcznXxc5hyf2XZjZ7vSktibaheNsf8i9vP3AuwLxIRiZE6
	VhOl/LQ4/+zUI=
X-Received: by 2002:a05:6512:2521:b0:5c5:9fcc:ac79 with SMTP id
 2adb3069b0e04-5c5a3d2cc7cmr1992543e87.20.1798181403716; Thu, 24 Dec 2026
 22:50:03 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?Sm9zdcOpIFJpdmFz?= <rivasjosue3242@gmail.com>
Date: Fri, 25 Dec 2026 00:49:52 -0600
X-Gm-Features: Aa3M54rpK3O6VsBS-L7qtXs-1VkRj5k2dcJNJ1PXwV1gFoRF1NB1Jk-LXbUVuzk
Message-ID: <CACzZ0QFPsm1Zh3jHBo8Fmt0XzH0c4zc4iuabRx91-1oYneyONQ@mail.gmail.com>
Subject: wifi: rtw89: 8852be: RTL8852BE-VS 5 GHz download speed drops sharply
To: linux-wireless@vger.kernel.org
Cc: pkshih@realtek.com
Content-Type: text/plain; charset="UTF-8"

Hello,

On an HP Laptop 15-fc0xxx with a Realtek RTL8852BE-VS, download speed
on 5 GHz reaches 170-190 Mbps and then drops sharply, sometimes below
50 Mbps. On the same laptop Windows 11 gets 200 Mbps, and a phone on
the same network gets 180 Mbps.

Hardware: RTL8852BE-VS [10ec:b85b], subsystem [103c:88e6], RFE 41
Kernel: 7.3.10-300.fc45.x86_64 (7.2.11-300.fc45 is also affected)
Firmware: 0.29.29.19
Regulatory domain: MX
Distribution: Fedora 45

Example during a drop: signal -47 dBm, rx 87.8 Mbit/s (VHT-MCS 2, NSS
1), tx 433.3 Mbit/s, latency under load 525 ms.

Steps to reproduce:
1. Connect to a 5 GHz network.
2. Run a speed test.
3. Watch "iw dev wlo1 link". The rx bitrate and download speed drop.

Already tried: power save off, disable_ps_mode=y, disable_aspm_l1=y,
disable_aspm_l1ss=y. This helped (from about 10-20 up to 60 Mbps), but
the connection is still unstable.

I have not tested a Rawhide kernel, and I don't know whether it worked
on an earlier Fedora release.

Kernel log and more details: https://bugzilla.redhat.com/show_bug.cgi?id=2606038

I can run tests or try patches if needed.

Thanks,
cofue
