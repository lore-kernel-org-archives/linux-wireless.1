Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798496187;
	b=a5ywy/e1UjBl+ujkUEu0XbZR3mxMmngyJ1W1OZt/wnjy4zeK5HvheKeidgFTofeGidIY
	 pZFXb8wPZe/vST81lWL8Us7T+xPaPp1JRdTZMwSE74XQu7QT3vDfWzmC5I/KWJdi+9iMK
	 pH1tDtqCgSR1DHr2L+8kobkVlxiiou4m5CwO2vkMhrQ20GB3s3O2TRsNqqxfhOPKwNyR8
	 pwMY7lySgWqbo4D7ahZ0kPTf6KssldGtIYX21cLMdM0D3FMzN+N+tl8FkNGCl95m0rwkV
	 T2JHnnS8iUJGR3IuowYMg7cxt0Wm50TsGe20+JDQ9Rh8tZBMg2UPvM2mhge2VsM+GAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=nRmCtbYV8J2XwItwBldG4Q6Q9k/T6pzW8Ul03b7SepM=;
	b=GBtLEcOWZcfJ/GPhEkx5by4ibpl72uBMUcyLKXJZc9fEBQDMcSOMzhZtApEARkj0cNUb
	 WuABquXJXD2Q2kk8mPZj9diebhAsKjBP77pmvqXK4MVaBJWwZXCwnBK8OXsCmOiZGh5dG
	 LSRaIIhFhRzrulC5crelWsnni2GcbteXJdUHb2iEqPNq2P5b4M0a4z3/TUeQhopi8O9Wl
	 c4y1VVJVK6jZWSsct0W/3mxAn0/DrRjSaLUE+RUvGAduILjA73S1+tIGcakkHk7HwrH4p
	 NaX5itimAKDQKG3zSzmXC7rH5b6b+tGb/3icufcM3gNqFOSesqaMEDVxOZSZWpbX7gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lvX9YvNx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D83E9606A335
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 22:16:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D83E9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lvX9YvNx
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b8f0a24ec2so56672807b3.2
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 14:16:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798496186; cv=none;
        d=google.com; s=arc-20260327;
        b=kKLmfzOLlzgAJHHJrMP7YmWe+3B4prrujhEodT4bdgsuvBTt5Yo3l4XYOBzEuTDz5X
         xpK7uVXvzpxYwakvoZELIp9U02Lj6psBISH5RBdH9mmdtcUTeBTjuaVgFwg+NGPMgOg0
         VgVHbyq+pPSrNzR+TDeO3C0JPlXQMnkHSClS6DKgO1us0sAiXRrWzRXJ+5A27XA62Tp+
         p2avHXaRJ6n5bVsYJDOSj9idztfDvruh5VwXJQuVzuuXFJWpWW7VmZn81ftm6YkCeu75
         7LyzK7dPqIHPdXiVsVZUSPaWzz73w7k6OG7KdfMZZ3NVEzbnzwK81fD2UiAjP5BVji6Q
         dEDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=nRmCtbYV8J2XwItwBldG4Q6Q9k/T6pzW8Ul03b7SepM=;
        fh=HSEExvp5ZBWD55frmS21L0MWb327T7G5Td4IY4iPoXA=;
        b=Bu2b3AbKNLJBHbPvr/4yUObEDW9uEOArnNNSUuZJ8xmkNWXHK6KnJxtL5ZUfA93SGN
         W+gL4lBgcFlgpWw0wMV0zRa5u99u47epF0z//i8rOo6PHLRT/o4G2cG6fgID0X9uT4Me
         W5zRSZdbzYIXKavRIIMghKEJClSrO4xmSveiYz84jW6dx+D4iu6t5q6sDjlbhmmuGRnD
         dkWSH1adUW1Qd4Elw06mLhZb+I4Ehl3HqsrRrGclwPjd6AbC3dVh3Z0MJdeNKu51+GTE
         iCV15A+X5KrMJTkhArlzbnM0qjCsT5vMiIK38BfRxcNGIHqM02/9O85eT7lT4+0zZ1+x
         eKJQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798496186; x=1799100986; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nRmCtbYV8J2XwItwBldG4Q6Q9k/T6pzW8Ul03b7SepM=;
        b=lvX9YvNxqrhY6su61sjyeFrGRsqtT9QdqanAt7DgHxEN10/0sXdzHX+8OXzGPtm4D/
         jiDVuPka3OFTzjXTWF5qSVNEfET/aS/Jl9x7/0kWw4uRBOBV3+tkYBrZnNZ4iKb1/7Uk
         OH5O/kYxb7Btj5W+VuIRp4V1tvM+ZIELfbXXpMav9Ci/9eH26ukyBcuiDxSduD9F5H3c
         7pxTjXSMuZQT7JQXytouLtcVzfnh5hu/bWefvc0BzRV1dIabo455BlQHxn3FrcqxvnlV
         rMwpWNiOmDXyQfuNv1AHGlJZ1yqeZCtXoGRBhxfMoCv283SZUuLzt/f6sPqEGxqzUEJa
         CpAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798496186; x=1799100986;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nRmCtbYV8J2XwItwBldG4Q6Q9k/T6pzW8Ul03b7SepM=;
        b=mKguzoijaeaWV6xXHMJm4tCVci+rh0FqGi8UnXNoMrJX1emoeMvXLrLENQq9qMC2AY
         cCsgJYwKTFUbSD6p+T1FFoPhTbydqxtECMc5SMkWVFzvGBw9Iu/yG6nJt9wb2ZYhIBVY
         1IM3tf4kqVoLIuR3B09Z0FgYyCbafZFGK6Tvwi14MRTLQhr6nLj8pIJeD3SQFnB0mLQz
         IVtghDSiTFCNK3mVoIi4/ddbsTC4A1B0nzdPHyx5JtOvXlbSunoV70NBg7EotuJzzVpp
         7UrxFonA+BUaaDfDkTZsuJ9vtfLeNm3FPg/pEwe7T35Qe2EJNMg2A2IaQyWAQpL73brB
         hBqQ==
X-Gm-Message-State: AB4q+uFdn1jxJdM/BByyVlHvH8/WWD3btbc9EhsZL4q+A4uQS1BoZVBH
	2epFA44u3s8gjoNZXO3/WP5k8YRCAsBJuELpobfeyM4adpWup37BCf6vwEfCwDGJYb1XDUV4PDh
	SiNv7jH/RPFg9NNHFb3k7u8P6MfwUxrBnW4mOR8Tx
X-Gm-Gg: AZFdTZfr65Svh8mYkfiuLZFFFDspHX5XPuW21bPOlVGDP1WI1mqy4UbGEFpQJmjkOo8
	cl+1tUPgw2PHSaPBxnJ4oYj/ArHQE3W8gjnA2h6/3PiYR2V43WSBeCinv49XASYHx8EhEyXdFay
	QgNJL64XMkJfkVewCYMRbWzYU7iJKY/MDkVISOhn2CmFVIOqptc6vLdr7+ogTAeSt1cI9r7gUIJ
	XmUN46RMNJCX9yBn11mBIqqRKEYXtPXGcZuRFlOww3AaSUH+c616sjSbixboFhQyTaIp8HHHDg+
	cv3nIEz1xj5PzqTWRqX6B1rs1h5+D13DBUzrtRsmcngIVVjp98Z4mKMaKLOdVDts3aqL3ZyTxnH
	L+eUuBgarvnCiRKoWzmGlBgLbb7nnblNi2TyPg6WrAwTiz2MJxOgfz1v2t3APMaCY9ogYvTMEFy
	Vs5wIGS3tPSkFn9WaqIwrmbc6/V/UiKKmi9t5/A5XmYxBlLNWy8G2h2M0PeW1CNKLHmXd03Y6Uz
	86pSjTB0qZYd91S6DMZHqPTo42hZzaWjXy1t+A82n1ezw+BsjsHyqkjB7FkFgIPQuz17miY8atA
	jUVv1GSEzBbOb2q/GfMLEmOjAQxrRuAvj7mtmn5Ou7a6OXFC4wvhP8y7InbGVlwu42GiQdkpvm6
	3579qRERE4pMTw/mvGqcuPGjblqLoHTWuhGxCSIt4VmEx9RqW2Eyb
X-Received: by 2002:a05:690c:a846:10b0:8b7:f43a:ccc2 with SMTP id
 00721157ae682-8b9192ba92fmr32930707b3.43.1798496185796; Mon, 28 Dec 2026
 14:16:25 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222221535.3685834-1-julius@bairaktaris.de>
 <20261222221535.3685834-4-julius@bairaktaris.de> <4dcf1337457cf17a3327213e320bad5bc3b0f628.camel@sipsolutions.net>
In-Reply-To: <4dcf1337457cf17a3327213e320bad5bc3b0f628.camel@sipsolutions.net>
From: Julius Bairaktaris <julius@bairaktaris.de>
Date: Mon, 28 Dec 2026 23:15:48 +0100
X-Gm-Features: Aa3M54qX3FULedW3H2tLTzwLEoQIG8nq-mwgurYjP_ZQlSDSy4-Wk7rlfcxGXfE
Message-ID: <CAC1t37KUYG9e1Vw+XYVASyWcXLXCo0-Rv41aKzPMWVGMGq_zmQ@mail.gmail.com>
Subject: Re: [PATCH wireless-next v5 3/6] wifi: mac80211: need the band only
 for a legacy rate in the AQL estimate
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, jjohnson@kernel.org, 
	baochen.qiang@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com, 
	nbd@nbd.name, toke@toke.dk, toke@redhat.com, ath11k@lists.infradead.org, 
	ath12k@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 2026-12-28 at 22:26 +0100, Johannes Berg wrote:
> That now fills stat->band with a random band that happens to match the
> rate?!

The airtime of a legacy rate is the same in every band, so it doesn't
matter which one is picked. stat is only used for this estimate.

> This isn't even the first patch I see that tries to look up things this
> way, I think that whole story needs some thinking, not just throwing an
> LLM at generating code.

I can also pass ri->legacy straight to
ieee80211_calc_legacy_rate_duration(), then no band is needed. CCK is
just 1, 2, 5.5 and 11 Mbit/s.

Which link the rate came from is a separate problem, no driver with AQL
reports it.


Julius
