Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310954;
	b=HmDxcJR5mJXbKc0RAHUZ+yEuJBuZotUo0O/HyhALNdmuLF65cCVJ849Wwuv/L6JoCOtF
	 927We1m1gVKBNXBuQXjoec4mxFzbyb1cXRrFSHki4GcS2CiWJT+kADobzLUOhdlDudRQE
	 bR+ZkxWd+K5/ETDN3KS84e3aH18/Aa79NOuqSEd9WoXoorHOd1HH5UvD6fIFVtIYTU9W8
	 UCjp1ktFOYc8OJwWBQnU4phenI0Jtg8p8FMIoXbxhksEfNhl05fV9UcCU13Lf/HXMHHCF
	 iAkxC0v79eJYmrX5BxR/51xuuz2V/V0iYIiCbmtGppFfUqc/9d6ao0lh4FQW8WL22IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ivFwAbNjHtBgHKp08vcnFpshWHuEHTfGMhQimtnYuiY=;
	b=Nae3k10chl4/QYpdgGmRbiQAyozRlyoPhaiDR7l8QDkCGlCbkxYAHqTujUagwgVeTaoK
	 NH2nbfbhymyDO/BqFM0JDWYFxsqXWEymlDIrSk89SkxRXKnwpHV+6/QFvNuZvT0UqQ7Ki
	 9athCQegcdvbYc6MLnE1xYyHDuWTA+7XpmEs7Qjhiz3Hr6MeP6sZJBslhgdOxwMeY5M6g
	 vO4QZQciGALyiFohEsXTmkLB/C4qKaqjoPaVfPd6PLFxmsil/NqUVv7GIH1EgeZJYOUJ3
	 5rv8gr5u0ixDoTeMX+py5CY+mZ9ZyRRBugL/UWX1N0wgzzf/rYIXy/j6xdKHQEkE1Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=getfabric.com;
	spf=pass smtp.mailfrom=getfabric.com;
	dkim=pass header.d=getfabric.com header.i=@getfabric.com header.a=rsa-sha256 header.s=google header.b=NZts0pbL;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C87D606A337
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 15:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C87D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=getfabric.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=getfabric.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=getfabric.com header.i=@getfabric.com header.a=rsa-sha256 header.s=google header.b=NZts0pbL
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso656567f8f.2
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 07:15:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=getfabric.com; s=google; t=1796310953; x=1796915753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ivFwAbNjHtBgHKp08vcnFpshWHuEHTfGMhQimtnYuiY=;
        b=NZts0pbLKi/xPi0mIowoe5uQ/qD2c0V7Zz2nWyu53AqiM4N2FuSnFloBDkrqm3kkfq
         35KTcA1Xs6b9DdRyjcxF137ExwUIWQ1uehywJG7SEcmJfc8gXL+NRnytBPGNOXmffd+p
         xbzcR8xBCiYLoqwQ+IWZBUgmPLTpDJ3gPvEl5lHy4IHA6HYgjBTy6HvKq5IMEpK+VcTU
         +6MzxA3I8t/Defl45zVSs8vZGCoyg7rQDrbjj43D40gDh9MK7fOXJw4BAtfWg7hBe8TI
         fW9xs16cRcuKmowRuXluWbeHNtz8XoxzKuQdp3XsrdVMGwQ6uKqCg8pHNCumlCZnx0me
         YS9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310953; x=1796915753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ivFwAbNjHtBgHKp08vcnFpshWHuEHTfGMhQimtnYuiY=;
        b=LqBOZqEOwyDCLb51bg+KHieIY2LXClfnse1MtRM/tPP0HSG84JS9g2sfn2w5rfH1uL
         ACZHf59CSiUkhFptfFIzvGab/H7M0wZSwDpqvqkcSSx4/P3Vu42qI2CmhZC5LbgJaOnk
         yszKyti0NmFwA0oWv+LLvpnYW7AherTfbjeAyymAbJnRuOiqi90gfelFkHfH/gGpMyi2
         N8ff29ktn34W8oEKKGfpjDvxwSmlqrJcpsiNho4bowhAo+lDZnOr3NQ1qliGTmjcSZTR
         /5fmGigOAAiUAXS7lVa8N4qR2aLT8BQQ76nETEz/jAj8WjlH49BAFnkTl4hfR9OVym5j
         n+VA==
X-Gm-Message-State: APuU4Z851i2RhbNheKBJz4Q51hAw+9/oiEVdWK4wZKkZ4OfRnTG7LJJr
	7RgYdBMHIjLJCG5A2Gchv7vmabzs+egSbiykGgWk/BQPJu7bf6oCJGsd0WCTFsX3dSDa3kfUP0p
	VH5F7U6o=
X-Gm-Gg: AZFdTZd2vC0wbkV0AaL0eAKjcVMoh//ASeFH/Mmp8two6fj4OdAQSpliW9WZwLksvBW
	doeQBlE7gZVJvwlD+g1cjsmu/zRMTmoEhi90K/xVevicNigXIDLfscNcvYk9jH3nKMkn1GlF/wt
	Pq2HqqxVFmcB/uI6LRcNlM2hmWvNnC73g3C54UkyFWeIqD0bTiybzptG3rs8zMjgmCxZpbsoWmw
	tD7HlNIYsmGRhp5lvUgz+q9GPrM87HyrKLHQ2VJkSPaI5NEeSwh35sA22o4N6Gj02vWsa0k3NCq
	f5VgCqN+4ZtLOJMvTxWSiUmwj1NeCOZWB4/poRipmb4xyx5x589m7+GUE95JoBGeQLZh1fOe9ac
	q/8442yF+VytqZW9GZW6K4yEyQoKTLjeu0DRmzbC+exkTuiGKltboQk9r+Cke4kbBFB2LtMF1UC
	vttqVJsvy5uUTkKi51/RkyB6DdCbxDDIzTdI9Q+Fw4xPcp4x1DhmIpMmR3G9Na0YVuyBFkwrog0
	Fcys5/7kqdafxMreGyju0MUTn3hLgNuUKGH5DGX11bM4E9xUpI6iXLknE0wSlD0NrfEE+eBEG/U
	hFNbB2Gb/ZMZa3rcm3sDMf3YG16+JzMrN1qaUJH+D1UPaBOjmGaOK00VohSYGG7NArBs4EEC5BB
	g8ZdkyR5dQDjyBU/4e8sfhZG+NM1RsuC6DgtbMDMnkEDPxOks
X-Received: by 2002:a05:6000:4024:b0:4a5:2e5b:51c2 with SMTP id ffacd0b85a97d-4abb4f59b72mr85756789f8f.29.1796310952764;
        Thu, 03 Dec 2026 07:15:52 -0800 (PST)
Received: from LeavOa-P3591.cs-robotics.com (bzq-219-36-178.isdn.bezeqint.net. [62.219.36.178])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm72056806f8f.19.2026.12.03.07.15.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:15:52 -0800 (PST)
From: Leav Oz-Ari <leav.oz-ari@getfabric.com>
To: linux-wireless@vger.kernel.org
Cc: Leav Oz-Ari <leav.oz-ari@getfabric.com>,
	Johannes Berg <johannes@sipsolutions.net>
Subject: Re: [PATCH wireless-next 2/2] wifi: wlcore: don't report the FW RSSI average right after association
Date: Thu,  3 Dec 2026 17:15:21 +0200
Message-ID: <20261203151522.52013-1-leav.oz-ari@getfabric.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129120231.255314-3-leav.oz-ari@getfabric.com>
References: <20261129120231.255314-1-leav.oz-ari@getfabric.com> <20261129120231.255314-3-leav.oz-ari@getfabric.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A correction to the motivation in the cover letter and in the commit
message of patch 2. The patches themselves are not affected.

Initial claim example setup:
 - long/short scan threshold set at -60dBm
 - Real signal -70dBm
 - First reported signal 0dBm
 - True claim: wpa_supplicant selects "long" scan mode due to initial
   strong reported signal
 - False Claim: scan mode stays "stuck on long" because the FW doesn't
   send a RSSI trigger on transition to weak

After additional testing, the second claim has been actually proven to
be false: the FW sent the trigger on 121/121 tests - apologies for my
mistake there.
The remaining buggy behaviors are less severe, but nonetheless worth
fixing in my opinion.
Test setup: stock driver, WL1807MOD, FW 8.9.1.0.2, kernel 5.15,
wpa_supplicant 2.10, bgscan simple, 100 TU

First, same scenario as above:
 - long/short scan threshold set at -60dBm
 - Real signal -70dBm
 - First reported signal 0dBm
 - wpa_supplicant selects "long" scan mode due to initial strong
   reported signal
 - After ~8-35 beacons average signal transitions through threshold
   (e.g. -60dBm) and the FW DOES send RSSI trigger on transition to
   weak
 - wpa_supplicant selects "short" scan mode, but this comes ~2 seconds
   later than expected

Second:
 - long/short scan threshold set at -60dBm
 - Real signal -55dBm
 - First reported signal -128dBm (a placeholder the FW reports before
   the first beacon? happened in 4 of 80 reconnects that scan before
   connecting, and in 0 of 237 plain reassociations)
 - wpa_supplicant selects "short" scan mode due to initial weak
   reported signal
 - FW never sends RSSI trigger on transition to strong signal (because
   the placeholder was never actually used in the FW average? in an
   earlier test the reported signal jumped from about -127dBm to a
   peak above the threshold (+53dBm or more) in 17 of 28 connections,
   with no trigger in any of them)
 - wpa_supplicant stays stuck on "short" scan mode despite strong
   signal, wasting station radio time (Note: wpa_supplicant does back
   off short scans after (long_interval/short_interval)+1 attempts;
   one case was held for 240 seconds, 21 scans, and was still scanning)

Please don't apply v1; v2 with the corrected commit message follows.

As before: Tests were assisted by an AI agent (Claude).

Leav
