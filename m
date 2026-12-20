Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797758523;
	b=eGGtGQpwzeqv2BlTe0vrmiy7WwvGZUJ1RfmUf2g9B73eRwITkR4XTz58AhIvhqO4eR4i
	 0prEXLRafxmT1iC9keI2mat8KyUdrKZToOEQlm2MqjUywLUAhOSKO369+KNHr9Gpjz2lE
	 lV+bLrcJosqI6cAUWlEsNuYxO8axS6Nwo4CCjWZZglpbCMj/4BwM8hnWjgjzL8I1BrBt0
	 ch2/WzsuxIzYcUZ3kJeHRrDOcoNz1zp1hJ4e9nzoDphh76zWUWXT+bhPIfi9SHe+wOw7N
	 oze2w/FEOsGx6/znakUX8Hk+88U5lm8aHvEPUW96D4R1YW93PFwVrcr+S8iT9bXauOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797758523;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Type:Message-Id:
	 References:In-Reply-To:Subject:Cc:To:From:Date;
	bh=3OgN/TS0rqLFn4NQ7SHKbqzLNzKh4bTENJLQWtLgTXc=;
	b=wF0C14/rVx0TGx0giFZPqK98HwOZJ6hUHtFrWbR+GYQQdMbN5+V/vCciKq/ivEI/YJK0
	 Ph6KVsG2duXmJQc6oiKktMBXXbXI99e1L5bpoQ3yvDrcx6ehtRpu+p/SGJz64dUkn1Rg+
	 1JEdjnnzRHnCS6bIpPXePsohdsonvt7CzpFyCHOT2Mo/65QxvpZMl0B5JFiBLuJ7KF07q
	 4LXARbnTa+vtNoosKyOeASvgrrtdtPQkVS4kprJAyfvSlwmvOA4VhKPHv3mJhjOXe6c/8
	 qbXMhUDwE+9vkjfFMM8oZzVfRCTOxHA9UaYjcGjtu0+XG88U3d7gx9qyq2DGCnlnEyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hLqQ3M5h;
	arc=none smtp.remote-ip=95.215.58.133
Received: from mta1.migadu.com (out-133.mta1.migadu.com [95.215.58.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9517E606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 09:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9517E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hLqQ3M5h
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=SPt7DfaPL889BHUO6Cz8fqUBCDwEARrTXiaHKgpgRVc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797758520; v=1; x=1798363320;
 b=hLqQ3M5hz/Jasp+dRh0Ew8qc99QFqxHMpXDL6pmrYya5aN/dvF9rmP0vAT9afmg8MillkTPZ
 Lh+xrQrwXssZCdzqnyzqaljiWceKYo/mRv3maUvr10TXT8vH7L80yFm4fmDUITFtnH03cC9ndq1
 J1GrhHIjFuMJIhE1cBt8dqXA=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 64cc87c4a5956ff8;
	Sun, 20 Dec 2026 09:22:00 +0000
X-Mizu-Trace-ID: 64cc87c4a5956ff8
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=utf-8
Message-Id: <DNPG7ILJDZOE.X1PP8S6CZJC5@alps0.migadu.com>
References: <20261220085245.4489-1-pepe.schlehofer@gmail.com>
In-Reply-To: <20261220085245.4489-1-pepe.schlehofer@gmail.com>
Subject: Re: rtw88: what do the AP_REQ_TXRPT counters count on 8822B?
Cc: <linux-wireless@vger.kernel.org>
To: "Josef Schlehofer" <pepe.schlehofer@gmail.com>, "Ping-Ke Shih"
 <pkshih@realtek.com>
From: "Luka Gejak" <luka.gejak@linux.dev>
Date: Sun, 20 Dec 2026 09:21:59 +0000

Hi Josef,

Thanks for looking into this. I had a look at both firmware versions.

On December 20, 2026 09:52:45 +0100, Josef Schlehofer
<pepe.schlehofer@gmail.com> wrote:

> close to zero too. Does anything else in the firmware read or clear
> these counters between two requests?

Both firmware versions leave frames used for rate trials out of these
counters. A trial can take several successful reports to complete, so
I think this could explain the missing frames and retries with sparse
traffic.

H2C 0x42 can also clear the counters with bit 5 of the fifth byte set,
but rtw_fw_send_rssi_info() leaves it clear.

> Does the firmware always answer 0x04 first and 0x0d right after it?
> The patch relies on that, because 0x0d does not name the stations.

The firmware queues the replies in order. Other C2Hs can come in between
and a full queue can drop a reply. Maybe wait for the expected 0x04
before requesting 0x0d, and deal with a timeout before starting another
pair. The requests clear separate counters, which could explain the
difference of one frame.

> The retry count is often higher than the total. Is it the number of
> retransmissions?

For ordinary SU traffic the retry count is

	R1 + 2 * R2 + 3 * R3 + 4 * R4

where Rn counts successful frames after n retries and R4 includes four
or more. Retries of failed frames are missing too.

H2C 0x52 (REQ_TXRPT_ACQ) with PASS_DROP_SEL set to 1 returns drops per
AC with the MAC ID. Bit 3 of the 0x43 flag byte returns a raw retry
count. Both counters include reports used for rate trials.

Ping-Ke, could we use these instead? Do they cover all data frames, and
is the raw retry count per MPDU when using aggregation?

Best regards,
Luka Gejak
