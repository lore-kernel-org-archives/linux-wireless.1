Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596439;
	b=NGXormf7Py1IGQJlyIP0RVEOyOBLwZYkLPLLx+U7fllpR/+2liVM5vvphCXJ58sYtr5a
	 wtgDBz0ZvJqogXM63sRkzvs/1fM50w1xPFHffFG/QdUSTClX5Pk7R4W4RoHVFLc7xRYyd
	 /qUrRNkeTtBhhuvtP6RZv+/FnIfVO0i0XKx7Vas7X2KyLnBxcaDE/J53Gxj4VOXtfw5Rs
	 Cx9QYyLZbywsg9/1Mk+AgBGojtVJfq2R8Y6NhfWxAxmmj1aEVrvsim+9MKmjFiO+vyLrJ
	 v/UmZHzhlCa1LqwzX9tgLwG0SZdw4AFevXnb2QbVVFoNRCplBay8olE3Qgn2jntGeJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596439;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JtBWhFoQ51e9sCu1sgRi7IiAg0HD/1q/fAquh506YTg=;
	b=u87tB4SVPsYXnB9biLLZbfavZE0ljxHHGiWhfUZMzND+Fe5g5To28EpvqBwbAavcx1nB
	 35MpQ3bF13i/TFm4fFPDdqcPQW3yVcRDhlH5HPt+bwX2Uvcc6b8tAT1AWvpmHhya5TTPk
	 F0cr1s3iJjAjkIp9dvn8WTkB8fypG6y094VU6GbObTWI4ftP7pUJX7wTMcCMuWMh56YqY
	 Ns+vDPczHlcgdYQTe0pja2hDYkVondF5FaU5XoPkLWZPO7cjNHS2g0ccr/U8DuBulKVTX
	 UHtPaJNoffNtbg2y98sUaHQcQCgnj5Un0BmtPZW6Dub42BeZcvzOHOl1D3wVQKYhFKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jtDfoiWA;
	arc=none smtp.remote-ip=95.215.58.33
Received: from mta1.migadu.com (out-33.mta1.migadu.com [95.215.58.33])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B5D6606A32D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 12:20:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B5D6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jtDfoiWA
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=JtBWhFoQ51e9sCu1sgRi7IiAg0HD/1q/fAquh506YTg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797596435; v=1; x=1798201235;
 b=jtDfoiWAsbFpX4R/jXnc6B4EvPUZyOLNGJVysp869uZFV/9bkyqJXKkKpWSRn1k8J0pWaBjQ
 vJgefmN7FqpIWW3YlTW852KB2k7zfsItJaA0M5uMEnYBhKTGgqUA9mIxKRnWI7xvd6npcwyOo+y
 BbhkkMC19Ila2FQaJ0RaW6os=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id cb2cd6f1b18ec345;
	Fri, 18 Dec 2026 12:20:34 +0000
X-Mizu-Trace-ID: cb2cd6f1b18ec345
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Mayank Raut <msingh2127@gmail.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH] wifi: rtw88: listen to every beacon in LPS without firmware beacon filter
Date: Fri, 18 Dec 2026 13:20:30 +0100
Message-ID: <20261218122030.332592-1-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAEsGsFnZu6FT31w8=cUso9FTeigYYScYUShkHqMu+EFcv1jduA@mail.gmail.com>
References: <20261216-rtw88-lps-beacons-v1-1-ccdc9afee64f@gmail.com> <20261217135648.27546-1-luka.gejak@linux.dev> <CAEsGsFnBV6eKN_LkGkaxA6M4+2LUVgwYaOrNc=X5pmgjeSw6Ug@mail.gmail.com> <7cb3200b375c4cc79f342d7a9a7822ae@realtek.com> <CAEsGsFneGHawebr4m_GWK9MKNJJrNb1UKJs95gzv4dK9LbLWQg@mail.gmail.com> <0bf9e0f987e04234a21c628c3b108bb3@realtek.com> <CAEsGsF=4KTRR8pk54g5b0c7ygBRn54TuP+tDuff3ZLvcgBtaqA@mail.gmail.com> <20261218102633.285169-1-luka.gejak@linux.dev> <CAEsGsFnZu6FT31w8=cUso9FTeigYYScYUShkHqMu+EFcv1jduA@mail.gmail.com>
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

Hi Mayank,

Thanks for the new measurements. One thought for the next test.

On December 18, 2026 4:18:14 PM GMT+05:30, Mayank Raut
<msingh2127@gmail.com> wrote:

[ ... ]

> Would it help to count beacons at the rtw88 RX path next, before
> passing them to mac80211?

Yes, I'd count beacons from the associated AP without CRC errors in
rtw_sdio_rx_skb(), just before ieee80211_rx_irqsafe(). Could you also
record the DTIM count and the timestamp from the beacon so we can
see whether it is mostly the beacons between DTIMs that are missing
with rlbm 0?

If the count matches mac80211, I'd also check for discarded frames
in rtw_sdio_rx_aggregate() and failed reads in rtw_sdio_rxfifo_recv().

For the vendor test, the source I checked already counts beacons
with pmlmeext->bcn_cnt in OnBeacon(). I'd try to use the same
firmware for both drivers.

Best regards,
Luka Gejak
