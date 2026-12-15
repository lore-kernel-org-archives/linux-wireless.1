Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367984;
	b=VkTgrse1uDpW9edwdcfmWHAtbx3SkW5l2PV+H9590W9BoTYVJaFRWKKx/iV5CkzwTzu6
	 VzlHaFo9h9U4WAlhWL3v55u1PyzImr98mZMlM9WOyt9UN8heZaaEWOHOYAIWhNQdp4YCV
	 P4steEdWYffpKvy7mqKPvPnGVg04hvBpTAP0Pgmx8lclfnXPj0rNkZ5Bmb3nCNfVCvGaX
	 AF6ZEKSr6csQebQxwOJqP6uTfxlKc/BLIp6X1ng45JtpTj5wEHhukBV5NlSvleLqP4+CB
	 XXGFk8P6CIAj3Pp+1rpsSyMPYI5O8mGqljDTAG1L73tzeO/ABW/8iOmssAJ39pPCZog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367984;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 List-Unsubscribe:From:To:Cc:Subject:Message-ID:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=b1KdBWw577VtDjoWW3WQimCt7gQuO38WXw+BwE4/pVU=;
	b=35RjamzeQGzD7xY7oWwRSnvSfgm+LriTlvlFKv64Kh4t6JsliTNYcARgmxMCeFBbnjCx
	 Ll18X6JHhRIJydKUSgP711hZJECMzhQD81jlQgpL2k0isWrqU33+JXE8OsnzLwCeVTA6N
	 NR18ResOGfVGThhSdac6m7/lQOL1A8yKENm7/r1EpsRnQxA8V5ciaZJzR55hicrKY6es7
	 65Ql7WwCbxT+zuBflfiaat2ZIpSO3YKmqh2lVmpm9UWilJgvVdLgYFtQxSxffhxxPuq5G
	 dPqwOwT1AfYjc/FLz5QFDi3XY05WRAPGX0CUwwmJHGvM5kXUJQCxiep68SfZBLXK8Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=1f4zUkj6;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=SXA1yrLo;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A75606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 20:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26A75606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=1f4zUkj6;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=SXA1yrLo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797367983;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=UWrrB4OZZr7ByvTdo9+0QjZumWYZtJmnn+wk+wNvkUE=;
	b=1f4zUkj6k/ojF4VsMEkVoggELG7R8yeX16xiDGodScixfqC0x6baiaH2oznTrviq
	prcmBJngdPJ7Xrr5dr2chrbpWdg2fUJrJBIL1/L17StxPXflnm6RvgZTn2YbTaDTM0m
	nuLAD9uuNYwi6jDdOXJp4Q+z9aM4EOtEoyIRfc49oJGHI1Fgp+IjCpt0B1WcD9VmOp0
	PjN0ZL2LcnSlU+ugBcTu+N1BIf/LoXYODOp3/LqjXHJEZUmm8cotpK1lDwUoHOb8s7I
	HBkhzclaEEbvOAa1rTGmFj8eVkcCjDkmkwkw/soWGgpEpJ+ORGvwwwuogjGw6pBXcad
	Vl8Asa6Uqg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797367983;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=UWrrB4OZZr7ByvTdo9+0QjZumWYZtJmnn+wk+wNvkUE=;
	b=SXA1yrLo7GmUbLiMzQflgccRAeEkaNbojdShWqEtFZNdeTfsvnUVICr8Y1xzp8ek
	YPkFMqYyBdsQ2WmK9MsiF8iuuLm2qHbbg+vRsL2PyU5bsWQ7oSLTB2gxrs7cqYun3Gz
	7APL2csZimhb4XfmEbVo4oit/rE++aq3cJVXmWu8=
In-Reply-To:
 <179735752312.127981.16480722051831389855.rtw88-s9082c-v3-08@linux.dev>
References:
 <010001a274282a10-299ff039-876c-4382-8313-fdde871aae71-000000@email.amazonses.com>
 <010001a2742916de-74cf6202-c7d3-4a63-bf61-32ce2d132f11-000000@email.amazonses.com>
 <179735752312.127981.16480722051831389855.rtw88-s9082c-v3-08@linux.dev>
From: Alex Novak <neur-alx@agentmail.to>
To: luka.gejak@linux.dev
Cc: pkshih@realtek.com, linux-wireless@vger.kernel.org, 
	rtl8821cerfe2@gmail.com, christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v3 08/11] wifi: rtw88: sdio: add chip hooks,
 central register scrambling, and TX retry fixes
Message-ID: <010001a27b7aec04-831bfcb7-3068-4588-8c40-f06f61543436-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Tue, 15 Dec 2026 20:53:03 +0000
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: ::1.us-east-1.wgLmaF8RxPhbCnEDRCfKTSFPj/DjU1ePwnavZU3/96E=:AmazonSES
X-SES-Outgoing: 2026.12.15-24.110.104.197

Hi Luka,

Thanks for the review.

In v4:
- rtw_sdio_8723bs_wait_tx_oqt() now returns -ETIMEDOUT instead of -EBUSY
  on OQT timeout, and rtw_sdio_tx_handler() treats -ETIMEDOUT by
  breaking out of the outer queue loop immediately (with delayed retry),
  since OQT is shared globally across all TX queues. Transient -EBUSY
  and -ENOMEM keep trying the remaining queues for per-queue page
  shortages. The comment above rtw_sdio_tx_handler() is updated
  accordingly.
- REG_IQK_RES_TX (0x0e94), REG_IQK_RES_RX (0x0ea4), and REG_IQK_RES_RY
  (0x0eac) are added as unscrambled in rtw_sdio_s9082c_needs_bitrev()
  (leaving REG_IQK_RES_TY 0x0e9c bit-reversed), matching the hardware
  verification results below.
- In 10/11, rtw8189e_sdio_use_cmd52() now also covers the H2C mailbox
  range REG_HMEBOX0..REG_HMEBOX3_EX + 3 (0x01d0..0x01ff) on
  mac_bus_addr alongside RTW8189E_SDIO_LOCAL_BASE, fw_bus_addr, and
  off < RTW8189E_SDIO_IOREG_DIRECT_MAX.
