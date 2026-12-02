Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199689;
	b=kaxIaUyJueJsbKNU7gogbkaKyF+MwdQ8kOTZdwXaWk8T5hBBN8aaqB//vyRkfopVoQLC
	 XXV46SaDP1nSpBWws2tMX8tNhY3arzBuzesPsP2YASL1tnPKfjYv5zB9dPCNaEYuETFYC
	 CVvUt5lluiDzb2svepHLkj+cUefct6q+44eBWAiX9cELYK89PzAlCA7Em5BhTAPQU05Be
	 wvFnymrVfLdoOelSY4/fOHUuAfsJ7fLW0fgjcQmZkENY69oK4DJt0ZyMHLKOsSSLxtg1Y
	 PyIu7jvW/8h0tS1dX8qJH3v15oNg4ufA5C2TXMbcPwRD4F8+fLBn/Lzx/C//wkpKfsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199689;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lzOperjuAg9nbs0jt+wWecYiFsH9E1vEwVuaatUZvvc=;
	b=OjQB0Scr7dfDNaXgYkF5mwCda5b/yINSnvR5/h0UY2eOeQVvq771nOtBTMPkzKGydzTP
	 w+h36zli4MYciw6z1bGvnfMNCs74hG9ZUT//GBXN6d10v+VXrkv2sSGfVQ8vrCiFeVNEa
	 eABOeGer+ByyrQUdeJjsunFNhLe1zrTO4qez9jKp3pP16EmjkD4QiJ+UE1Pwx/PvJTCJP
	 y29l5+4RpUMDvrJZ/WlyZ8XIWEz53+bWKU7lMA9GgXd5UEWPwxfY7sf0GYJlNNI4hmQFu
	 meDKBZopnkwhFYKpPTejuyXkGR/xmunParUPaO8bmt7VuguzEuNYdt6nGhEYhcvWAeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U39Rdtxv;
	arc=none smtp.remote-ip=91.218.175.180
Received: from mta0.migadu.com (out-180.mta0.migadu.com [91.218.175.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 445D6606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 08:21:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 445D6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U39Rdtxv
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=q3d90eS3qrQtBX6N3RgQUoIH/sUIH00O/A4/fRLygwM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796199686; v=1; x=1796804486;
 b=U39RdtxvfZcMOfFYjbHoRzHzoAoNca3Dlh4FNVQlkC7COaput0Y8gKkqxOBc9r6Ns9/qbNtO
 HRUHeIfk8cqtwv6HErYUHJvG7s5ut5aDaZXQIGa4OOB4EkCTEBIY+6vnC6xsj+y8UHYo9varURA
 fkMUFvIMoHD6+kUMHNuCRQRA=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a08a8a4a5f8485e2;
	Wed, 02 Dec 2026 08:21:26 +0000
X-Mizu-Trace-ID: a08a8a4a5f8485e2
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>
Cc: pkshih@realtek.com,
	linux-wireless@vger.kernel.org
Subject: Re: [RFC PATCH rtw-next 0/4] wifi: rtw88: add RTL8189ES and SmartChip S9082C SDIO support
Date: Wed,  2 Dec 2026 09:21:21 +0100
Message-ID: <179619965967.61974.14188505419515309978.rtw88-rfc-0@linux.dev>
In-Reply-To: <010001a233720ab3-d59987f9-b708-47e2-a41f-9de0d594b375-000000@email.amazonses.com>
References: <010001a233720ab3-d59987f9-b708-47e2-a41f-9de0d594b375-000000@email.amazonses.com>
Content-Type: text/plain; charset="us-ascii"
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

Hi Alex,

Thanks for putting this together. Three comments on the series below.

On December 1, 2026 9:10:41 PM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

[ ... ]

> - Patch 2 adds the RTL8189E register tables and S9082C init sequences.

Where did the register tables come from, and what license applies
to the imported data? A source link and revision in patch 2 would
help here.

[ ... ]

> Testing status:
> Compile- and static-tested only (no runtime test on hardware yet).

I think both chips need hardware testing before this moves past RFC.
Can you share results for probe, association, traffic in both
directions and an interface down and up cycle on each? For AP
support, please check beaconing too.

[ ... ]

> 1. Is this split and encapsulation of the S9082C SDIO quirks via
>    sdio_to_bus_offset, sdio_fixup_val, and sdio_enable_rx_agg in
>    chip_ops acceptable for rtw88, or would a different abstraction be
>    preferred?
> 2. Is the fw_no_hdr flag in chip_info together with the path
>    "rtw88/s9082c_fw.bin" the preferred approach for handling headerless
>    8051 firmware images in rtw88?

The SDIO hooks look like a reasonable start. As far as I can see,
S9082C also needs its own efuse and firmware download transactions.
fw_no_hdr only handles the header. Would you send RTL8189ES
separately so it can be tested on its own?

Best regards,
Luka Gejak
