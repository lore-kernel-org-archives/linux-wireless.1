Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245079;
	b=yrwNMFG3de6rtdLtaqbHn7C9kd3oIwvZ52tvUO+whbcRB1XXEno5cPjpXDC7ktJ7jfP8
	 1+81K1ik4NHACzSZqEooX6WNcOraUWPO16oi0Kz9EM1bW553f+O5VmSBU2oRNOhCUDfaD
	 e53+tgfKL/DwLcrkoDowI47/McZPRBSb6NyzILve+66aYz4ldEuf8reBTHjUnCOEd84pF
	 9d2yXH2LsYcs0LGAdIjTms87oZk9dw9sx0yyq9jbbhOWTFCxaHcldqXuEtUmpco9WdIW1
	 n25VGUQ0ELjwT+iWdb500QRBZ4Whbh8np6ft0LKI26vkK4xDJR3NXXlQx2oB4wxK7sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245079;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 List-Unsubscribe:From:To:Cc:Subject:Message-ID:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=Pgu8dO4lf+YzOZN9jvnmpY3IL9DCySMS2yOuVoeCKbw=;
	b=TOjkmVV33BKNmxz234aRIpDlyxc9ai/jafFCjdrQY5nX9J9XKPZ3S4RUclKZeO5O0nUh
	 hCIUjx/YCBM6vK2Ifzkxmd7ZjSsUvwkAYMDo+lG2Sihp5bbzlD7Yv403FuhZvmrzihNY7
	 f6WC6lvRCrU4kebEzTzTt0uyn0pOiWOjhet1IVQQs2a/mNSJ6h5yJTp8mTurlkNM2Ps2T
	 ntu5t6q2X2gx/ndmzxMK7dYO/5Yk+yhpfAB+8hdiE4sgTYSwdibc2i5+pSM81ZrUMAHXF
	 ikYd6Kzo+91fROLneqVwbqgor7o/cIgdYUGljILQus54LS/NzEkyb9Ny2z7kRTZbaYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=GODI9GX9;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=hj3beIHI;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09676606A687
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 10:44:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09676606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=GODI9GX9;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=hj3beIHI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797245078;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=NzKfkniHWAXC85hEiwEhJO97zoDj3Umeq3Ep3J54Sjw=;
	b=GODI9GX9a4r15H1zDKAisEX8LTjIT/8aPlnaia5UZ+smzqbh6ot4Ob9oKECT9SEX
	/l1QU4OBcjK9MtzdelgN0e5cupMMTtfZyQ6/3+xBKR/bPMma3QvxCFS/7boO5fZEv+g
	/ucJ28aPH3Y6J/U4XVpnrXpgSzOtssHRI7nwn6b2nJkZkE2yBxPlAWBgjI5TjgYEa4F
	dWfcwOeL2M6ZABtD3RO5ypK4adqglTeCoFmBz2vHeMTf2lx8AmsCf93XQtc2uUXCKWs
	GgakKSumVuseEL2ChIpQRiac9MG7QxnRQlaRS+SB70PGZ/8OQ+YIUfOwYXwmQPCNBOy
	h63LAbKqnw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797245078;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=NzKfkniHWAXC85hEiwEhJO97zoDj3Umeq3Ep3J54Sjw=;
	b=hj3beIHI3LeadL/LhiQli48GwanOOug8CK8xZeGP1NjcojUo2Xh61u6WqNUfTWPF
	QZxLVO1+PBBtsACUHgsNvNPrNYzjVGUbvOGrCVMIyYXzeHPur4/TIUZ/P5u5kASgMuE
	x6OsPCQzuRwC16RGfTM/Pnwbk0WS6cLLza8ZtMLQ=
In-Reply-To: <8D21C4D5-80B1-4A04-92AC-EDF28F6A0C1C@linux.dev>
References:
 <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com>
 <010001a25ad9e523-f1dd32f4-8176-4898-bf26-010a92ef69df-000000@email.amazonses.com>
 <8D21C4D5-80B1-4A04-92AC-EDF28F6A0C1C@linux.dev>
From: Alex Novak <neur-alx@agentmail.to>
To: luka.gejak@linux.dev
Cc: pkshih@realtek.com, linux-wireless@vger.kernel.org, 
	rtl8821cerfe2@gmail.com, christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v2 07/10] wifi: rtw88: sdio: add chip hooks,
 central register scrambling, and TX retry fixes
Message-ID: <010001a2742789fc-55ea762f-1178-46d8-a07e-cd8521907de3-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Mon, 14 Dec 2026 10:44:38 +0000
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
X-SES-Outgoing: 2026.12.14-24.110.104.197

Hi Luka,

Thanks for the detailed review.

In v3, I:
- Replaced rtw_sdio_nibble_permute() with rol8(bitrev8(val), 4) and a
  short comment.
- Clarified the 0x610/0x618/0x700/0x708 comment and replaced raw hex
  constants in rtw_sdio_s9082c_needs_bitrev() with existing reg.h
  defines where available.
- Verified REG_DWBCN0_CTRL + 1 (0x0209) on hardware: it is indeed
  unscrambled on S9082C like REG_EFUSE_CTRL, so I added
  off == REG_DWBCN0_CTRL + 1 to rtw_sdio_s9082c_needs_bitrev() and
  confirmed 0x0209 reads back 0xf8 (matching REG_BCNQ_BDNY 0x0424).
- Fixed reverse Christmas tree variable ordering in the sdio.c
  read*/write* helpers, rtw_sdio_rxfifo_recv(), and
  rtw_sdio_tx_handler().
- Passed skb->len directly to rtw_sdio_check_free_txpg() in
  rtw_sdio_write_port_generic().
- Updated the comment above rtw_sdio_tx_handler() to state explicitly
  that -EBUSY and -ENOMEM schedule a delayed retry while other errors
  are logged where they occur without delayed retry.
