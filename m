Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820374;
	b=Ugh1r7A0YHNplEV7jjNSHzmS6sY+0xMVO1mqWHcTmtfg826CzGtX25UICKs6UcrDrekJ
	 m4XSAna1pVv9d2rfZB8XEem0rfpb4zS1IZ+rfoSBkdHvQk/bmyNccI1+jG7P4nqj94DPg
	 obalQU3BooD47cjGmQoVqQOdmOmluGDxihEEIGoW6d1we50UKr7nanFvV8sp2kcQZMjEx
	 GuwvC+XE+x7Uv5pEnIBZ+UUbNZR6sgJkgTVKGG0wTjQMLaBbjpzgdrCwRi09hTV2QYr6k
	 OKqbaoPRMdO/2iH4nh+i3EZ04qVCfgvX0vrw+oUbqETYwKFkoQjgnAZPl1FHA+9kbGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820374;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 List-Unsubscribe:From:To:Cc:Subject:Message-ID:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=81vvdtgvvvbqy2WRIhNNR8CUfw9/N7aSv3pSXOy0rdA=;
	b=P338Is4quS02W/XRrPTIYunRI6V+AsH5hnz5O/c83dvW3AqvioBUOcMHRMfsN2wTJ+i9
	 3usbuhAksni9gn2WFhcWW2HKjPp5jusCdY2nbSFwB1zWIfS28kPhsfxEdZYTBL2SFs9tj
	 e/yGkG8qV6niqvCyB/2ctkRR5auhDHecMPTmcuTG+DAnqeCGotq9EEwV3Ec4wBZFuLkP1
	 i9fCKpH5GfeNV4brWHfsep1fEueVo860shivvP8dEoSwZpCbiuMRe3YRW60yGACbeUvQp
	 iuSyKnQ0JY83UziF7viviM8ddtzOdCcRNqjjYNdTbx2hOCj2kUMVJWQDIwgIoH3zzQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=2jkKZZMX;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=ZE3mMQoD;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4187D606A32D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 12:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4187D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=2jkKZZMX;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=ZE3mMQoD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1796820373;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=81vvdtgvvvbqy2WRIhNNR8CUfw9/N7aSv3pSXOy0rdA=;
	b=2jkKZZMXOuwIfv2oe1EGdB5N8ySFzxR+VN2Vl+xYYATL/x34MGvZdL0cHsCjynkg
	zhZSgzTj1G42Ai90M+SEiEHkjcy2VKbYHbdux73wgsk/Lg0Tlni4lOZuh1MxwsBOte6
	39VmyJBg8vhkEqSufaw5PVURD0YSdYBxzY1SlTcBvHcfwuM2ZYg8pOiwVUJNF/qBMHI
	QjGGlHI+O0yRzY1cuk4dGfn68QTdQbb0ypjV99qs9e772ruF2vFPk/FSqpQu7N3VdZX
	ehx8sOX5xOCNA4jWr1ZsEvBGd/QYVEh/8r2YkYDBYQu2t4rIg6ugaYsL5UCEzm3dSTK
	EvBukqp1LQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796820373;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=81vvdtgvvvbqy2WRIhNNR8CUfw9/N7aSv3pSXOy0rdA=;
	b=ZE3mMQoDio10qaw6C9QXuA/Ei6MOR9zYsoaXSmZvnTgz9t/6aOvpSI1JtiPiJwYo
	ovgX7+eZgZ5iKHDTFCIpg4yva46zP5QK8Zz2VM8OlLDZ1+9rYs3Lg5d7mx4HWKUeG5A
	XV3iTfPPAUPZVQAymbWkXzstOTnvQM4aBx46EH1o=
In-Reply-To: <363692bd0394429cbdd10f5fdc4e6201@realtek.com>
References:
 <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com>
 <363692bd0394429cbdd10f5fdc4e6201@realtek.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v1 0/8] wifi: rtw88: add SmartChip S9082C SDIO
 support
Message-ID: <010001a25ad70f6f-e93ae235-2e1e-4821-856c-5dd5a065e1a6-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Wed, 9 Dec 2026 12:46:13 +0000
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
X-SES-Outgoing: 2026.12.09-24.110.104.197

Hi Ping-Ke,

Thank you for the review!

I have renamed the chip core, tables, SDIO glue driver, Kconfig symbols,
module names, and internal prefixes in v2 to follow standard Realtek
naming (rtw8189e, rtw8189es, CONFIG_RTW88_8189E / CONFIG_RTW88_8189ES,
RTW_CHIP_TYPE_8189E), while documenting SmartChip S9082C SDIO
(02e7:9082) in the Kconfig help text and encapsulating S9082C-specific
register scrambling cleanly behind sdio_reg_scrambling. Because
sdio_reg_scrambling is encapsulated as a chip flag, a standard hw_spec
without scrambling can be added cleanly later for a real 024c:8179
device. Only the hardware-tested 02e7:9082 SDIO ID is registered for
now.

Best regards,
Alex Novak
