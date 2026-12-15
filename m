Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374422;
	b=IN/AbO12AKlDMsfO5nurJRDqbTCXKAmtHL1JyxqWr1Ppd+Gz6U8Bw2Ep58tlVeKaQ3qy
	 MFNy+QzXZrwt63MF61g7PlHxEevfuKc1YggD9enxcm0GbMsN8m6Yy7hSGbo9Dm4wdlDhN
	 Bco6hRYjJs+/WjFkiB+u10P4lCB3FUWfr2HAsOgAVXdVEGwO69qwU8BtxYJwVLvvu+Wer
	 jfFzKF6YBrKmjk+vIsfuR/DuOXd3dL/JiDT5VsjPX3eFKVb+c23gRgUlGJS0NfoEe2T2J
	 ztVrp94Tk+srx8fcBZD9tS5iIq+ORGBL5tLSfn0hbVJPUWRr2wZE8qt8MTM5hKPN6+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=S5fk+Oh9gy8QpttPy8MMvslMj1w6m4bY9UeivLvZOPw=;
	b=DOyov9SmqibrM39GDjbFJDcBHiRjQmpSTJRDpiknLOxoA0RwAkSYoNzudebFUHF5uUcZ
	 Op8PHezvdsMxllkOOaG/3JDoP7ZmH+B/8Q63VHzCK8QEuoFAcgJ7bWV/ShNGaNAT2qVPR
	 cmN+YbCBrppT7zZsFgjrgJRtQtBlY6ET5F5Gb0RVKIAg+g+y2muzVeE+KlQ0GOTt2ZwEA
	 xMwZyJGBdSEpWWfTKqXSppHYIwYeMkPCFixCRcau9/alwQn/JJtHREevSoJ4cnxoULJoB
	 YGuzV4p8KRuwWcogQKmsL5gxGAwcVcOaQc6HEshyWyywyZ2kJuBtVSoT2E2aiFJPUJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wzPOSxDn;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B1AA606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 22:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B1AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wzPOSxDn
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so12486895e9.3
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:40:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374421; x=1797979221; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S5fk+Oh9gy8QpttPy8MMvslMj1w6m4bY9UeivLvZOPw=;
        b=wzPOSxDnEbfx8RdQRQWd1eSQJh5Wg1m/EIiCYBOC3dC/utIrQjDmVFOwaQG13eNcHQ
         IhBULPzyOA96YAM1a+IX6P5xzJCOz6lNwMt5LRnEIMLJJ69DH3CBkZUbg3BvIVwtvaP5
         5imYd2DxAZMkEbGSxUxtBL+eK8Jb7RVs3b/3pBBjC/CelJ8VH8jJzMpeMaLpTxMOyBhC
         L19j2XW0oJJY9ZtmLWqEnzZ4L+XVmNMzVdD6HlzFaGcY4MmcV4UEGFDOWkv38OZ3Ze0g
         F2nWWzZlR0Q+4eGUi5HFQjbmNvsE5EIuIOcrC0RepPRcIYjXdN5FOb1+Ykb3ex9Rr9mQ
         jYnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374421; x=1797979221;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S5fk+Oh9gy8QpttPy8MMvslMj1w6m4bY9UeivLvZOPw=;
        b=Rh/vw5bhp09NHQXMWzpePVmR1YJKYVMLWN0feGt0AEWSN+J9wEOFTD4k65YRc1jUQk
         0YC3PUV+Q3F57hFmqkJIINpxm50O+2KsiD6vrCwb3nR7SlOMghLXaF1FnWqgADgUIktf
         iRblHtWQMiX0k5NNVP32vm4wFDTAVTqACGYBdXNxEM8PExmhvNSf4+QREJmkBmv76Dcs
         4hbiuRMYWFgWLhuLJ9femYwsnSC83UrcAeUpsy+2aH0psMfB33WxTAiFe6K0czNEUgmF
         8P5wJX0Q0dO6ZZIT2kZXyfhrWo+GaXRru/uTprFp4jGNp2HAnqFOF8IQGFjz2ZbdVsPb
         BbzQ==
X-Gm-Message-State: AB4q+uF6afAg/AKZr8nFshKMSgXSk8BPbeRRHCjdZyHoATAfH7bCFjzj
	VNlPzeAb6gnoFuBpR6AapZ8Ua1CpilWcS/TuA2WR9BnHYq71ewEvmVtA
X-Gm-Gg: AZFdTZc3j3NLmX88W8wQERq4+ZlSlYnx3rKmzozPg7eVdpDq8Hedv6aqhVKYX2KIXEu
	X3HKuXjCIsCyNLdfdvx5Twm9P5k5/4yjc/RX8jMlwiFe7k/bIKG0O2al73FHwRuxNStZLXzg0NB
	H5lrsSalKftxdK4bLBKma6/TTPsjbvY0D3RfypW/G1pMwEpdJKC7xdQ3t4xRkOfE//7J8r/Nbxj
	chjX6r/c5BPp2TyyxtxDzlBURXrhs7qDJu1jxF9VJ+qdyHO9xICzA8kVyqS9E0aDHxgda6CrPnM
	xE6fOv3AI81qsSuZK8ruiiTotyzGVMM5qzu5lMcHXVFVtIQZzDMg9o/qJaAgyMgCrzpAsQ8bq3d
	mJY4J+hkgNC05NUvyisNGngvwqVb1vXmPhrcO2xEqRttwHUuForMa9pC46Ob4PUy0gX+sYmZ9aC
	JSBmxU54VpbHx74HbDoU6qBQG4IG34U932tX96YqdVilrnp/mC/O3Ao7bVdnkGlyU8r8d0/nwnv
	VLY062MEBIHwJ5WVvKikgCFepRAlTrFwzplGjx4kgLbo3I07xkAS4O64IaXN/3nXbbmeTplBcyR
	TwgoX0HKHV0HXZD54lALln9wa1I=
X-Received: by 2002:a05:600c:a44:b0:4bc:549a:d61 with SMTP id 5b1f17b1804b1-4bd936b2679mr7460975e9.12.1797374421083;
        Tue, 15 Dec 2026 14:40:21 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm7877915e9.4.2026.12.15.14.40.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:20 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH 18/25] wifi: brcmax: add PHY and 20704 radio init
Date: Tue, 15 Dec 2026 23:40:19 +0100
Message-ID: <20261215224019.182408-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266745@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-19-wafgo01@gmail.com> <sashiko-outbox-266745@kernel.org>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, all fixed in v2:

- A channel change that fails after the radio tune is remembered, and
  the next call does the full change, also for the same chanspec.
- The SMC section is limited to 0x10000 entries (16 bit table offset).
- brcmax_cs_freq() uses ieee80211_channel_to_frequency().

Wadim
