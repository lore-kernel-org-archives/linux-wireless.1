Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245070;
	b=bYtV9biIEfaqivxYIMHQ9U8tiFueNqSeBJj/7OWgjbsrHi4JkKW5ecfdlOFYLgNihTvB
	 PfCe7AjhNpgF1q37IEMmGaykt+VdvhQGL0DRDsH7eKpg7BcipjQlmNVZ7wdXuZCOv4WVv
	 nNbyjDZg44XxPjeQxPtxoRX4t2CG7VA6bOqQjwadufOqO67f0w1iQlfkvim5SwkzDQqSi
	 ZWfvKkMtCoQnx1BHdfy3FAQioCSTpHAQWIsZ8hC7o0bndU1g09oetj5VcJiaawpYxNYIQ
	 gcxQPIn/0bIayhWSSdZm5Sw+JVGv4PEzYAKyihfP94t5SyYrqZgqAPOGnct1QpdwAMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245070;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 List-Unsubscribe:From:To:Cc:Subject:Message-ID:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=fjiQPq0wsK5az+I1AwcJ6C/mivTKAiWio4+V9z+zo3I=;
	b=WQWS8vUPbRMJ60h/aF5QfN1YPeOSvW8jAZ2PXpZQGNW4YXhZJ1eRv1D13+8acPuF1ICi
	 W20P+SDVX7Psk6VkOuuEuAtdnE9GzJKvoOeZGBxnDrYAvDm8OFEIIXShyjs3hMTliCFUK
	 afWZQ4UMnWiU458TzkQqFJ7bdXEhAcYeA9bQaz+k5b6gNBMm4N4cVoxJor7I6nWlZavC8
	 pk1Wb3iUrhOaLzBP28zlZ4rSmgetzwLfttBodCrRX6OHEFreElQfkeqkJUmDJ6c+xWV2N
	 qWyYrJYL0dCyUn1tXIx0SOQ9dxleKwjvcDdgrBWn+HrQYaDgBamKFWtXf7WTVWVLNpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=p++HfgGS;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=IX18AWP3;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A41E606A31D
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 10:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A41E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=p++HfgGS;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=IX18AWP3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797245069;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=fjiQPq0wsK5az+I1AwcJ6C/mivTKAiWio4+V9z+zo3I=;
	b=p++HfgGSKewvJc71R6eslBXzj2ZvGwhCAD7McN4OnyADIjyI3LjnTYK0YblWS7ha
	yo3Aai+7FmzF/eqeiasb0Rbg08PzJMTcATok86IXv5u97+rDqTkW3LMVGETy70dZNZG
	JJUab/oEbrK5D58UEjsIjGOfHb1RXLZoJaTwPLf4EkLSB4lBO7a2479u++YlM5i+KMk
	V1OiNe1mmuO+mai6/OReIL6RfyYwQ8ZF3+n/af3JGj8U2YICPPahwNK6ixJ/uKbe6/0
	ERU+AwipunjpRs3BKrE2pkGvCROCpJDNUsqxCr2B+ZzTiEDTrGpWhWxU8zFskuesDZ/
	b4M1uSPrPg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797245069;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=fjiQPq0wsK5az+I1AwcJ6C/mivTKAiWio4+V9z+zo3I=;
	b=IX18AWP3X3JbGUYlEUn/1RNmR00u5TCALiyNHb9610ajWrZL66XlpR9jI9HbYkc+
	x+ET8pMYCZCeAZFsnnAzuoPbs1tB9GWLfQ4wScbyTOrAnhvMYqyoUwcqWvhUeO5ISWx
	dqJePFXWyPdUmecp4BGSYvhyiiH3iDsyKpU/xsr8=
In-Reply-To: <66CE32C2-5D1B-4FDE-9560-5E8797A7AE99@linux.dev>
References:
 <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com>
 <010001a25ad9ba83-a75a084b-728d-4525-b5c8-4921fc54afb9-000000@email.amazonses.com>
 <66CE32C2-5D1B-4FDE-9560-5E8797A7AE99@linux.dev>
From: Alex Novak <neur-alx@agentmail.to>
To: luka.gejak@linux.dev
Cc: pkshih@realtek.com, linux-wireless@vger.kernel.org, 
	rtl8821cerfe2@gmail.com, christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v2 05/10] wifi: rtw88: add chip hooks for
 system init, firmware download, and TRX init
Message-ID: <010001a2742768d7-1e929d4b-43b3-463c-ae3a-de054a53d25e-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Mon, 14 Dec 2026 10:44:29 +0000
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

On v3, I added the requested comment directly above init_system_cfg in
struct rtw_chip_ops noting that it runs after MAC power-on and that
setting it skips the legacy LDO/SWR setup in rtw_mac_pre_system_cfg()
before power-on.
