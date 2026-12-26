Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798300172;
	b=AdKOwu9hYydS9RWwY96zjv8IDVv3UnIfxLSkkVHAeEqNuSSlHfs+O9iAs+jbdnCeqQwP
	 eOoaNHzrBS2+iJa64ilEdYxSUUW01YwYtwt2D7Q+ejQcvZeTTXfulZElZCn1peNfPUjRV
	 I2IxnUBeCiLCvq/6odSephyPRePWcI9iOxoEEiH+5v+v/P2T8smyW0yTXuzrzw5s9OD3d
	 KYkRopdLuEssNSxSBu39yyviZP0PnpVTqlNuOqdRSI1zzPr0vwSYUbFvEmFgZhOSqd5dY
	 IXYGoaRDFG377MHwu5rf2jyvZGT1d4Deinpwxq3CF2DRn8sFd3otg8PqSXLMiE546jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798300172;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=AkcFLMnCewqLhOsnsGb6eyymHyS81/5Kwhl7QKt9Tqc=;
	b=ym8q0UJ+zIwgpdGTiuzI1VTK8VZb5/fmPMNvipiHLjmIb4/OulDrKI3TwFFlOerZZ5dR
	 /633D93qhHL9R5dS1kbuDDzFwk6Wtpy/+iYmQ5evb4y3J07tf+iq6BYr4DvUg2HIz3+vQ
	 Ae7oUQRaSTBSL9KxinISVRzOYU9UX0152s0jQEjz5y0oImWFgx+vov99v9u95tpkAHPvg
	 Zs74kMGOOBTzj0729wvi5SJq+uQHOGOE4u092UMo9tsEbpVy7pVXOxpqyXS+l/wXSxX0g
	 MbOdIQ9rfwyB1dSlwqynyymLmLkXLiSn66VAAiXV8jwu/DhEbydtHaISi0LyForzhdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=justthetip.ca;
	spf=pass smtp.mailfrom=justthetip.ca;
	dkim=pass header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=tUxuulxT;
	arc=none smtp.remote-ip=95.215.58.44
Received: from out-44.mta1.migadu.com (out-44.mta1.migadu.com [95.215.58.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DFFE606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 15:49:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DFFE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=tUxuulxT
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xacwkZ10Ppj2I/u2mydyrkK+Dxk2K+zgXpl9MRHR008=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798300169; v=1; x=1798904969;
 b=tUxuulxTorqzNnwXgM5xKm/IMTCNJ7PqWOrHd+Tjq5USFNcXlO95S56sUdLqdRVxDA0m3h5Y
 9EuCeluVDT8PqVfGiykOZhbV6jCLKJgJB7xU9bRIlKsBegAzd4YwlOwdalB+KVru7ccWZZUib7n
 TbK4nTb47R1i1JcISQgEF4kpAGoVCd4zF7q+PI/pgKkIK5/ctwBZT2taTwNCZVtXrD83zyVOpCZ
 oxTmx94wAz4pkc2tq1BY81SGV+c4S2nzfrILWQS8pM1G7s7vYD5Nsq45IJeaf4kHBuoN74n8x4s
 4LGqLMWRVHh6xEEu9meGnhiXdzVckIjCcMqJId8KtGFaA==
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6ed3a74a45a1acad;
	Sat, 26 Dec 2026 15:49:29 +0000
X-Mizu-Trace-ID: 6ed3a74a45a1acad
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: Alex <yyc78573@gmail.com>
Cc: moosager <moosager90@gmail.com>, Felix Fietkau <nbd@nbd.name>,
 linux-wireless@vger.kernel.org
Subject: Re: mt7921e: failure to reset causes network drop
Date: Sat, 26 Dec 2026 08:49:23 -0700
Message-ID: <179830016305.6275.4296463027592566375@justthetip.ca>
In-Reply-To: <4f6060cf-9b99-495e-af4b-5f3b1bb29d0e@gmail.com>
References: <20260914212726.15728-1-lucid_duck@justthetip.ca>
 <4f6060cf-9b99-495e-af4b-5f3b1bb29d0e@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Alex,

> Has anyone investigated this ownership handshake failure on MT7902

Not on an MT7902, I don't have one. An MT7922 here has been stuck with
the same probe error four times. Three times, pulling the power cord
cleared it after reboots and a normal shutdown had not. The other time
the cord didn't help either, and it came back on a later power cycle.

I'd try that first. On a laptop that means the battery too. Full power
cut and wait before re-powering.

> pointers on how to capture the register value

The driver already has a tracepoint for it. As root:

	modprobe -r mt7921e
	modprobe mt76
	cd /sys/kernel/tracing
	echo 'reg == 0xe0010' > events/mt76/reg_rr/filter
	echo 1 > events/mt76/reg_rr/enable
	modprobe mt7921e
	cat trace

On a working MT7922 it starts at 00000004 and ends at 00000000. If yours
stays at 4, the firmware hasn't let go. ffffffff would mean the card
isn't answering at all.

Devin
