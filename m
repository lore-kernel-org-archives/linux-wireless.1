Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909463;
	b=oSQUAi29rMNbeyDYwKxh9MR+CaHHWapGH14YvJfwINFDTtxt5IYnyz/wB3R2A6PiP4l8
	 RMsoXgzaw0TJ7pAfssYgekJu/ltsxuYDyuw8FLfjGLrPCRJ4+0hPsnkcUFZDF2rYIXRov
	 LrJKaHiAvJaLy6zKplN1PZEHaYsWCAzU3K7AKGrPWc6E4dfCLu2kgMBXn055rGvAKlmuk
	 gkRyLLfbUu4ampvq/GhCt1d757yncF4b7Bc9X1WRVrsL7/tneV9bCnnwega3uEfSIofN0
	 sjx8MHLtPJ7bRpoxm/CiBoiaiuq/cNo/623XZ794B+goevbkoPOuF+wI1CXw84bD+1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/NZAlay34PD2s+CwXlezHbF04JcyIvm9kS0o/iBV5jI=;
	b=NVjlGD4fH7iDOLEIbmH2hBQfLEfcvRoR4frfknB3dQj6SJVB5Kes1tJ3if441NAPBvs0
	 XuACLCtAxkTpx7ElScCyG/ub0p57wJ6IfSuNk8bkGSYfVIe42Dxatw5WFAUs1fIJbVwki
	 KT0dgZRg0inselnMxw3fIGwRFRj5cvWt66F1H9MXmq5SiMn/0rU2jy4dISr0NaXXe8P0R
	 tNJ6R4e+jEznH6pROZ9keHqz+YTqvNKuSQUOh5eNHK0F3kQVX/ho711D2wV+law0IPm4r
	 wxIS7QOUhiyEMysPEaotFeojVAfsGS8vwE4XUUht8NUdTjcpEK7bPEdoQ+xRH3XHNvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="KAiLC/Q6";
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38104606A321
	for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 23:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38104606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=KAiLC/Q6
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5118deebcfso1384431966b.1
        for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 15:44:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909461; x=1796514261; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/NZAlay34PD2s+CwXlezHbF04JcyIvm9kS0o/iBV5jI=;
        b=KAiLC/Q6cN53+2/v+WSgMyPg6FiQNNYC5a20JthzvoPIHJFT63fjrCn7oyh0LPUt+T
         ksncAz42nmCouoLM8iPNFl3dlcgmhutddrJE1QrvV7atHz4yj2Sgyz+N/Gu6T8JuSYDr
         98/o+MQl+sKePhcXBfrDmMP6jp5MKODPU6x3t9FWv6zTzwYmf2mPjlkipNnhuT3AH8lI
         bLSnNQMUWo+5l9F7rf0KApoNLgqpfgpBr+sLoCKP38k9U0Xo7yU4NAh/6zysE39qbwwi
         OpHTVCcsOKELM2Grtf0nHYzuk1/BV8/Spk2pOv/k5YTZMlqgAJTwaviE0LL4SWCJOYx5
         wMKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909461; x=1796514261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/NZAlay34PD2s+CwXlezHbF04JcyIvm9kS0o/iBV5jI=;
        b=CbuJ38LNBa8wvy7LOPH9SF1EZk7wOYYQT69S/DiR45xdiwLTBqSuGVq7T+dAUwvK9H
         fv0zqH8Ej6tAglxVR2ZZ353VQ256ICg2Sn9DDZYRUQZAxCd5JlkqEnxOnduEFci38HlH
         rDJ82kJBDWVB7UunpKXiYjoWSIFGvbKhKmSI/L958rEA9Taxjcjb00ogm91hfVvrOfku
         /dXTnVGzFyRU+OJMhVAdFiHqlPAIcH3iubNlCQF7McFjGyTanFQK3CXnzZaAiOQGv+Kr
         txXV7Z4cMMswliUjw0cmJFSkDgHA++Yqj+vG7W4FgVVI0IzuA9aPMmDdp7fIlUW9YB+I
         bVyw==
X-Forwarded-Encrypted: i=1; AL+hErG3bkZF7IBx0f4/xs8cJQGGUgR4F5eqw8OpEvQNBoDnYqk+WEScSfqR06kqyD6M/bh4mvDuF1Am5cSAlN1ExQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z94T2DFn+M259L5qz+898hqYOu7tzGryLkb52BNeBNDLNL5IYwT
	OEIlM5Qn+OYoxubxyzKxs2z7CizGP5nlVDaZwpgr6SpaGi+QH624oU9b+DdbL0S+hA==
X-Gm-Gg: AZFdTZeUXUYYTzvQmHkB4iV7xcEU9rgMA3lWxKaW8mCe+HpqTQZmk52n/WZDnl2Y6d6
	eSCkVNtBCoXMxDDv6A9pP4hTmCewGnp0cJoiSCPACoVaqp5yZb5le4lt/jyVbiU5qejg6kmGaZU
	S9syic1uRbf7lwMUzRZlZdHmtykZiK+Ug/nmjFxINQkmI2tdgqkEOc5iUlUajujSp2FxlQjyk0n
	1aKNpSffb9lpR+Sy9HDQb+LwMZfOk0Dl0ZOjApPQ9Z/+kKvFfxCqveKUej6nXZz/v9icDp8ilmF
	JwSRBm5ytGTwcNIS9BUo1PcLe+c2FalN2HKaUVd9mW+RhyOSDVmq3QhF/dHUFwfM5DYf0/U9IDY
	c2x9YgzWcM98J6WtaDKnnP5z/Licun4zZP31bCibGELt+u22PWBbHPcgNVY+J47MUixXycR6XEw
	HqaA/DyVj0m5VlQ6+5EzqbYqzqXGcYaA2ePDfCGXKJHvGlJMW+MWDZJ5Jb9SNaovDbXkJRl77EE
	vF2Hp1n1Hf6OuXH6C24A4yTXe+HCjTX1RBSeIZIlew0/cggvsHntD4aIS6EcoiVUyVts7d81f64
	h8QG4N2J2byjmWd+gRDBKLMXaFcEknEXyI5z2UjICoQVG1y3TEPlifFsDDd3ARWYdonycj01/u7
	phc+OMgp81W0Aqyf4Ip8zsqL/4HF7c7Rkcz4w/bx/gIy6BK75IuWOP5d6+SZWtBWctvzMjfav5P
	msymmn6SBaG9bNZSIZazDv6VFuLjq36t8lsHqgYn+hEy+NmxBAtO4wrCjz7RhNUnhb/bB4f9vv1
	CzJprkn++Q+bhlL+xWKADvBC06UJKzn3qqX7a0a6r8XcWL2a0XV2P+PXYC4WFfd5yW/m/oCeQ9i
	cg7ExIGDr+uKXQ==
X-Received: by 2002:a17:907:6091:b0:c51:51f7:c9e3 with SMTP id a640c23a62f3a-c5151f7fd77mr1920510066b.34.1795909461571;
        Sat, 28 Nov 2026 15:44:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef93c3sm370309966b.18.2026.11.28.15.44.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:44:20 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: nbd@nbd.name
Cc: johannes@sipsolutions.net,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	john@phrozen.org,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	vthiagar@qti.qualcomm.com,
	toke@toke.dk
Subject: Re: [PATCH wireless-next] wifi: mac80211: find the station of a freed 802.3 frame for AQL
Date: Sun, 29 Nov 2026 00:44:23 +0100
Message-ID: <20261128234423.2258206-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <8d674f7c-68db-474f-8cb1-5645542db0ac@nbd.name>
References: <20261122150541.3117507-1-julius@bairaktaris.de> <8d674f7c-68db-474f-8cb1-5645542db0ac@nbd.name>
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

On 11/23/2026, Felix Fietkau wrote:
> I think this is the wrong approach. The driver reporting tx status for
> 802.3 frames without a station pointer cannot possibly work in 4 address
> mode (since the Ethernet addresses do not identify the sta). Please fix
> the driver instead to keep track of the sta and pass it to mac80211 on
> tx status.

Please drop this patch. ath11k now keeps the address of each frame's
station and hands a dropped encap frame back with
ieee80211_tx_status_ext(), with status.sta set and no status info:
https://lore.kernel.org/all/20261128234039.2255455-3-julius@bairaktaris.de/

Julius
