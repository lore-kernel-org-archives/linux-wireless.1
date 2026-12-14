Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245074;
	b=Ot6mO19+dusi+qAvDC0Ke6M/DfVMVkgeRXRc93Fi30XBfP3RT5GyYapj6P15vvRzJAyd
	 +9/si4FeLne6fjpMqXu0Yru1bKkMW+lGBqnQxvuFclKbUreOWVS2q3yA3/zcs2Q8QtXge
	 GiRSMgz6Bg9yImMAA820hbm7x22MR1nc7U9HIicGnQggZutVqDYFAzkdg8ZVN/sqAuP5O
	 OCNB2zDHxO8DBxhJjtWKcp80nMpL7IG9nkyuFoyS5J0YCHnMT+OA6bdXa/VtJrEWJCv1C
	 OkXrTV+leZJLcJdaQPAwAR8rM5L1arOqF6TAJ09n9umHcn+FbhubEcirirmbVscwTrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245074;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 List-Unsubscribe:From:To:Cc:Subject:Message-ID:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=ujT/tISSd/Aex/iFAGrhrxGuN6/ymFzv/MJP/U1Oi9w=;
	b=5DYZ71zcte06aKbgLQx4Ce8Axr+hv9r6EKX7P795EtJ75WT033LeO2kHoJ/Pu7Qk5MCD
	 yp+SVagKbEJNtiOnmcYE182D6vV9eC6bhNmXteu4hmS/H25dPgFyR2o89cu9lbJLdLTWg
	 6HOLxyeik1nXax+JyBiZqfivqnkWm+QSrSe4LyCCt46UeFjZ5BOFEpvM3xlXkd3EkXfXt
	 KgmBuhqzQ/lq/5vB4qch6MOrZEF0JRrvll6Zd8yQBPPE8hviR1OFTcKP5bgboWIKeBDgN
	 cGZzai03LdcjmMnff+MOfbFGvfMIrr3aKdy8dFkqurwC3NK6rYbOpsh1xJgxblWxfdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=hR6Rbgdj;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=O0vzAOjK;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26323606A31D
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 10:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26323606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=hR6Rbgdj;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=O0vzAOjK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797245073;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=yCVBz8u3PKRDi4JSy8rGv7gUP2Hh6LHYz+MhUxzaWF8=;
	b=hR6Rbgdj3Zrf/o3GSyfYhEPgKie6qIyNJc1ai5gukTgyR7jDJqtUD04biA4ZKA2o
	sf+Z9RHLF6iMevNhg64LutDEQkGIcX68Tmq/HDYAI1xyRvnSV4ZtondW1u0lGaj2pLm
	cUJfMNzPr8eRXEP9UcJmEAR/sjfM/DqI4moPyEIpxh54zeJ2d28EoOfBWmOJs6mrkUq
	sPrKNscqJazFEy5S5cjJSI77VVg+OMYzi0pvbp434/YURohw3vKtlUmWH1n8mKNt+Eo
	qze5ZUFX4im0sMVmxcTz/MMSxZY0IauESKO3WyCoN9bicvg5+iJHXu5LvgwetyG8I74
	zGAUumQavA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797245073;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=yCVBz8u3PKRDi4JSy8rGv7gUP2Hh6LHYz+MhUxzaWF8=;
	b=O0vzAOjKTWcRwqxrbXin4M68QLIUT5k4SfZmhBK0Pn7EPUH9TFPAPEa9b6jOGCV4
	qOTbTc/RmRD+CaG8w2Ufx+UE+IyxOAOTlLDTEFwo5hmJ8bLoUbPA3u1rfxMBlr/t2Jd
	TWeehPkzh/XV/xi7PmpiY94ExeIkAJkiwoxCwT7Q=
In-Reply-To: <58F9F3E6-2F2E-4CE0-9922-DFE7EEC869F2@linux.dev>
References:
 <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com>
 <010001a25ad9cfea-31947d6f-1a83-4aab-b556-c8ee5fbd2f3a-000000@email.amazonses.com>
 <58F9F3E6-2F2E-4CE0-9922-DFE7EEC869F2@linux.dev>
From: Alex Novak <neur-alx@agentmail.to>
To: luka.gejak@linux.dev
Cc: pkshih@realtek.com, linux-wireless@vger.kernel.org, 
	rtl8821cerfe2@gmail.com, christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v2 06/10] wifi: rtw88: allow chip-specific
 TX/RX descriptors and report handling
Message-ID: <010001a274277982-f071013a-5ffa-4c2d-bf31-a4ed576e3890-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Mon, 14 Dec 2026 10:44:33 +0000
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

Thanks for the review.

In v3, I:
- Split the SDIO TX descriptor padding (tx_data->offset) and moving
  rtw_sdio_indicate_tx_status() before sdio_release_host() into a
  separate patch (05/11) ahead of the descriptor hooks (07/11).
- Moved fill_txdesc and query_rx_desc above /* for USB/SDIO only */ in
  struct rtw_chip_ops, leaving rx_rpt_handle with its SDIO contract
  comment under USB/SDIO.
- Factored standard RX descriptor decoding into
  rtw_rx_query_rx_desc_common() in rx.c so rtw_rx_query_rx_desc()
  retains its existing indentation and shared validation.
