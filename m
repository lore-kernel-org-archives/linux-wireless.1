Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897772;
	b=EDZvVginX8WCdiQhCJVboHQpxc+uD7Ppag4RffOzMt7N1siXzDabn4i/32i/vgjHv7Fv
	 99YzAvKRFxhBp3fh+hiWGduemVpHx8RrwuEnlI+RygjEsepMIZeOnH88Dd7tLSBqcjjyn
	 UEGhn9uPWku2uWTyxHfEOcFMDvW7E40nTMz9egmrGZ/feTIDiQkzLFFzvajNzOqZ3dK0t
	 bwaC4rvnZFx7dTOxrqQFlgMDN09We68MAEFJTn7AmXHJuOcYTOqpl7K+7mKz3zSU14xC2
	 56VYwFaL4XWG7Q3ZQAuWxyXZutQlavN0Sz9l1a+A8Rl28hkCvHr7lXi0ikFbd6djFTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897772;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 List-Unsubscribe:From:To:Cc:Subject:Message-ID:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=+TvslF/SuW7BVSsCG3SQ60OV6oZyqG3QyiFTS4lGxb8=;
	b=4iQnj/hX9diotST9w/GLk3B5mjh+tOw1pg0M0t4m0qVOUzfigtAWwk9+17uAtukAX5yz
	 PXCbwmlCXPQsfuYmy13wETnN5AM6ia64fsEeSy0TLDx5PfUrsuCDE7RlX+yVIDn919Hc0
	 D973TryeL48a6J57m3l4TAAP3U07z4nQLIEdF9hE0Yl5m1TM6Y8TYrWwfb3FFwBdhEZAm
	 0FscWgr4uHklY5XercdS+eSXP/VybgFTxUBp7DOJk+kIMuMcN+m2nWA/rwYTHT4b0WMsq
	 bJkvV+apg2NoJL9C1wCXfDqXlX9ZpGzb1CedmnsqT5ZMUzLpnyGD9hSB6wjirUre0Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=2xTsAkY+;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=OphLbKwD;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67382606A323
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 10:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67382606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=2xTsAkY+;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=OphLbKwD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1796897772;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=+TvslF/SuW7BVSsCG3SQ60OV6oZyqG3QyiFTS4lGxb8=;
	b=2xTsAkY+Q5PxsV3MjmdZ8pwFxqz5QMvHG5FSgptT9vDlvXW9W+n2axhAbZ335Ujd
	50lNHFUK58FiE5r8iIP5mLGoQygTv6eHZg+DwZakMRkoovGRx38JRmAYWLiOWWzi2CS
	NKtmUnV1aKFhvbQkwGIihlBkNNn4zLrFViGt/DRZ0NrNMmILhe9ajNILlgIVvd4QK9q
	G3sB/g8ohMnKEqv358B89mHylp1V/9QdyKTOH7IYmiXsKJuVyteINkoRWBF/VTpCy/i
	wqYXc7hPw7Q888rPcqUlSHxv4w0w0YYqjJH9iI1P5hVB7Y1nZhM7F4PFOEKf478sfxo
	eNw7hW2+Dw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796897772;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=+TvslF/SuW7BVSsCG3SQ60OV6oZyqG3QyiFTS4lGxb8=;
	b=OphLbKwDN86l2uWqNFUrNJH9S60oOxZgaKKp81NYLS4KbJb6GesrmCzdRmTwV75J
	QSpHxGh6ZSAUw17NdV7LgcV22RWQM9DyLccWl2iOzooxqyKnpRHcY0Bew8ecmSQprvt
	buUSO1PB5tujIaGhmDYHhHyJqajTp+p3Hw0I06yg=
In-Reply-To: <d160fac0f1a34ab0af85d68fcd61d832@realtek.com>
References:
 <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com>
 <d160fac0f1a34ab0af85d68fcd61d832@realtek.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v2 10/10] wifi: rtw88: add 8189es SDIO driver
Message-ID: <010001a25f741217-c6053c9d-696f-45b1-ac0d-91b92bb2896f-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Thu, 10 Dec 2026 10:16:12 +0000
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
X-SES-Outgoing: 2026.12.10-24.110.104.197

Hi Ping-Ke,

Sure, I will drop S9082C from the Kconfig title (keeping it only in
the help text) and add "Copyright(c) 2026 Realtek Corporation" across
all new files in the next revision, once the remaining v2 reviews are
in.

Best regards,
Alex Novak
