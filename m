Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860122;
	b=q9umrsHKpKS0x9TOyXxrZF+2oNLYoIsnbZrf+MQvyduwuBW9XndQBHUKuuNo54c/yCsS
	 7noRVJZ2lfOpVFs9kOR2j0gl8sOlPVyqNu0g2nNos1ob360abKAULbCo6BpW1aTRK5BgY
	 EAPR+70me+dBg7DJaR5JkCaqRMt+EdM1/lRkb8AxfiiqFOfbThUQ8CvmJ4jeT5izy1675
	 OC1yByJSsKGVvj9xR1YO6VdPmjTi9urhKxmvfakJF1xUoF6HEmCR8NJHe7l6USbIh/ZMZ
	 sJZC7PjSLa7ICnpd5PhwHr2rkDPHR0QmiWZzbJJAPHRi675Vurxv8sZ0j4EkGUb9rzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860122;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 List-Unsubscribe:From:To:Cc:Subject:Message-ID:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=BJ3cAuJLFpB8Oy3T28eks/plfpQlbQrVIXMzVMHbr3E=;
	b=fbW5E+RzPR/DiNewKfeK9csXz6vnlxNmTrbGNRgR+uJC+eEL5mCN1yOM51AFAcqCuoCg
	 dk+Zxid/Yl0aWV37dVAAMpk+4D8/pMPMtLLzItEIdU1B+eL+1wrYQ30zh1nR8X41+lYNh
	 eAg7WUBtJF8MAVv2+aWnmnCLqsAwV7KSFz28jOHWqsjaKREjkxRvEERhoXaFDg1LwjfIe
	 jlT6NN324CLfm5Mw8D+ibOaTB0UKEeoxuptRWapDHwdswglHvsPHx/DDiybLnmU1maCJ/
	 rMHa8D1C+s781zYlQe3QUvE9zWgZoBebWQs79mAmwlIppBC2nLasEYELEwXlLgqgSRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=zbue92z2;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=EJLKY3yU;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D36C606A31A
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 13:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D36C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=zbue92z2;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=EJLKY3yU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797860121;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=BJ3cAuJLFpB8Oy3T28eks/plfpQlbQrVIXMzVMHbr3E=;
	b=zbue92z2AATKtUtbrXHcb5747SrzpQdCMJdhr2WCrRfqB66AXiOtgw3Hu3lRpStw
	0y9P2nuuFb75DlIxqDQTHwiQAYdS2Uf1/H3S5uZB1iXpYMgc0UDt77VeUcNZ4atwDBx
	PBbrON+SEqzRBCH60y1KDclJ5KSNd7zc+L67kca9yxITi1s/NnHgZJC8kOtGK2FJmLv
	CufojkF3JdH3MwrYpIZK8/rrUpYUl+WeAuv9P/cH2B5oOrMlWwUCY4SRhsJVZHhFY8t
	B+7skcsQIhLJ7vy5Lh8QdexbSIi/GvbLX1ZMQdJa91+JuFUH4BK5OfjXj1fjO31TWho
	sVRdjiTKyw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797860121;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=BJ3cAuJLFpB8Oy3T28eks/plfpQlbQrVIXMzVMHbr3E=;
	b=EJLKY3yUtDh06g6dPLA4ZUcu717N8hhK5z6gmuVvWky5zNl0r408v4voegHJhI8n
	h4acAs3mz7iYG+RiyfvRCGpHPOnEdPD9wL5CmwUXLszNDUlJbi/WpKUJ6rSmboQzgNV
	23c3/uuTbhROYJ0tyq9Ll1N5ITxa3kp3WKmqx8r4=
In-Reply-To: <179779617265.142450.4560778255683217394@linux.dev>
References:
 <010001a292ffa5da-a9168576-8108-42ca-846e-e0b950545b67-000000@email.amazonses.com>
 <010001a293006213-a3b203a1-acc1-49a3-9f64-25488440b14e-000000@email.amazonses.com>
 <179779617265.142450.4560778255683217394@linux.dev>
From: Alex Novak <neur-alx@agentmail.to>
To: luka.gejak@linux.dev
Cc: pkshih@realtek.com, linux-wireless@vger.kernel.org, 
	rtl8821cerfe2@gmail.com, christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v5 10/11] wifi: rtw88: add 8189e chip core
Message-ID: <010001a298d05997-defb357e-c96a-4cb6-8943-3339814139e4-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Mon, 21 Dec 2026 13:35:20 +0000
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
X-SES-Outgoing: 2026.12.21-24.110.104.197

Hi Luka,

Good catch -- with USE_RATE clear, the hardware was falling back to
REG_ARFR0 (0x0444 = 0x000ff015) and the mismatching RATE_ID index
instead of using W5_DATARATE directly.

Switching to USE_RATE = 1 with W5_DATARATE plus a dedicated 8188E
RATE_ID mapping (0=BGN, 1=GN, 4=BG, 5=G, 6=B) actually lifted isolated
S905X iperf3 TX throughput from 25.7 to 32.2 Mbit/s.

I have addressed this along with your v5 comments on 05/11 and 08/11
(including a common SDIO flush_queues callback and splitting out the
8723bs OQT retry fix) and am sending v6 shortly.

Best regards,
Alex Novak
