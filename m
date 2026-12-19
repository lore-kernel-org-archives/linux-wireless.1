Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697294;
	b=bNOFibUHfIPlNhC9eHNLFuxlhNTWYqJhfVhOYd4G7I7pdG2Ji/GV6XI4EaoyGjg03OSO
	 0inTFE7iCTNWsh/O+IMfBNek+aQoPLxevJTOdTBKFyoot4si/omSfLfNxyxB0pwIVIzf0
	 xjDpj3VKthhtkYNpg4Vy82pK4j4BsNnJMqDAKofD2Cr9BQn22uuEsewJSE1uQCh3l2Hdj
	 u8su3+tnBioLqFWiYJGEXBMq9sB0U+4tI8Tym70qUtL/gK8+hGL6C6sDXW6GRIUAZ27xJ
	 U3iLy4F+0z35HhBMsc6vgmjpsjfMlqpbzt/mV242mxWpY4KGZIAQUlKvrSzGkdAXLwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697294;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 List-Unsubscribe:From:To:Cc:Subject:Message-ID:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=+vMLH9fdg6tGAqtJyVvW+/6ft6Aa76dHMBZn1dAY29c=;
	b=OH3zPdkDCtS5OokY77AfuJigHa+sjIWQOn8lCCpuMcpZ4ocyi+ahasutC9/5Ww2wtg2a
	 A5MZUap1gWTN56kv+Le3zXMgVplSAnDhsePdWn3z2gVIK0dXxzIKuvJngVe8EitID9jp3
	 +DTracTssfqyqSJKbRVijEpBKNlDACT5iRvRbBLlqEcvJ5RU4TFo35S/csii0yNeGP0Tx
	 F+DIYaoFyVU3rrr2T939uGddZTIJhSpxEuRAEinwCtu/lb/Sy7eQr0gjZ6uNOcvl5WNly
	 lZBzgecWErX42sgXPUuVS1Y0xW3lT0ntsapNJwW4/eTJCrdGS0qQl6RzrIqRh1/W3sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b="j/223Qmq";
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=PT82kcdY;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0316F606A338
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 16:21:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0316F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=j/223Qmq;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=PT82kcdY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797697293;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=Ys4rxoEbdmiUDTJbmW6t1XohYsRsPnGAVYHNxEChLd4=;
	b=j/223Qmq/z4NQbmQHtBv/MFWaP8fS8HYCS6OHSyKvmP5YHt81B3P1LC6CVSnevWU
	HtYhiN9S9DwfjTX4al52Hc6+A3LF3jAsQD7sdqHRm99ZjB8/aaSoKVOJh/xBlnC8nQ7
	9hTm7YFvB5MfPdAoqOG6TNrEmXZDs9M7ZF4SvMqfLG5vrgdI1OxXC4Ae5my2REvIxdr
	aXsI3c4BjC9Bitr8aWWrZ4/h0ghitfvQqCCnlZEpeSJ6ysPH/Wixetbdh6HMCzZrsAb
	J488QLZbHSanfEhqEsIwN3M3YcoTK4BGUt9x7TtHHrRz9HGCMiyYkXoy1LAji3ddf/8
	u1ZST7HQNQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797697293;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=Ys4rxoEbdmiUDTJbmW6t1XohYsRsPnGAVYHNxEChLd4=;
	b=PT82kcdYxoZU/IYK4pRpgNjwN3KMsCon3MaplTrdBaUifhNReOL7jvALUqn9LDug
	86OCUN+xsViIpnwSSfeBlAl/AY3N/UchM5PLemZLZUp1rMdajtekblrLFJgjERJsWYh
	yWoXi+DpuaJM9MBbTp+2RnEDHWSIXXEWsqkgt3g8=
In-Reply-To: <179754199636.144350.4295046232488831878@linux.dev>
References:
 <010001a27b7b3efd-ec8d8a59-2e97-421f-818d-91cb225ccf26-000000@email.amazonses.com>
 <010001a27b7c2616-d55f26d8-efe3-4d51-aea6-2211c273a21f-000000@email.amazonses.com>
 <179754199636.144350.4295046232488831878@linux.dev>
From: Alex Novak <neur-alx@agentmail.to>
To: luka.gejak@linux.dev
Cc: pkshih@realtek.com, linux-wireless@vger.kernel.org, 
	rtl8821cerfe2@gmail.com, christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v4 10/11] wifi: rtw88: add 8189e chip core
Message-ID: <010001a28f1bca32-731de5a5-574c-4faa-9864-fd4f0e79f7bf-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Sat, 19 Dec 2026 16:21:32 +0000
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
X-SES-Outgoing: 2026.12.19-24.110.104.197

Hi Luka,

Thanks for the thorough review. All four points make sense and I will
address them in v5:

1. rtw8189e_iqk_similarity(): sign-extend both operands with
   iqkxy_to_s32() before abs() to match __rtw8723x_iqk_similarity_cmp()
   so 0x3ff (-1) vs 0 computes a delta of 1 instead of 1023.

2. AMPDU length limit: implement .set_ampdu_factor using
   REG_AMPDU_MAX_LENGTH (0x0458) to clamp the nibbles of {0x41, 0xa8,
   0x72, 0xb9} to min(1 << (factor + 2), 0xf) for factor <= 3, matching
   rtl8188e_hal_init and rtl8xxxu.

3. Rate control and bitrate mask: return -EOPNOTSUPP from
   rtw_ops_set_bitrate_mask() when !rtwdev->chip->c2h_ra_report_size
   since the 8189e firmware does not honor FW RA masks, and explicitly
   note in the v5 cover letter that TX_REPORT2 is currently dropped so
   starting-rate adaptation is deferred to a follow-up.

4. Empty OQT in rtw8189e_sdio_check_tx_credits(): return -EAGAIN
   instead of -EBUSY when OQT has no free space, and treat both
   -ETIMEDOUT (8723bs wait timeout) and -EAGAIN (8189e empty OQT) as
   immediate outer-loop aborts with a delayed retry in
   rtw_sdio_tx_handler(), while keeping -EBUSY for per-queue page
   shortages.

I will wait briefly for Ping-Ke's input on the 09/11 table licensing
before sending v5 (which will also include Ulf's Acked-by on 04/11).

Best regards,
Alex Novak
