Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199691;
	b=eziD+7BTfLTchIDF6dCB7qEGE3oihKY7rz5Wf1P1V6DcfazSMD9Y8aMRvTgE/IpM3+kX
	 for17rOyVMLf9J89HVwXdZ/SaLrh2xITkULZyMwRXxVjSF2wmCbgwXK/REZPl9og4h66p
	 2zocjPL5rLe+XAqByJvbrnC9skASRiyWoTiw6wBL/eyeK31KXmBC3BArhWkU/QM195XAp
	 6qMbROA9DFKE/31N/pGKdWbMwRVDpFpcNibXPWdLgSDKsGf8K7nDhJM9hBFZ5yXpSydYJ
	 GC8+bn4jC3nGQioO14H2Tpva5RqhNGOWJBKr8qmyAwetgpQlXMRG4crgt6C2sZNNa4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199691;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4FHMqhXZZavBV88jONxaC7YB7rQM5aaGfr0ELX+eunM=;
	b=5dE3Gi2liAa1nrvvJb1MJDLmlVApJ11jcwi5oqxAttjRFYaUBQ/mVbqx6j6+EALPsxFj
	 9hHx3AVKDnONrEbyERR9nE6VeFinqAz3xuU0k6jeVfIsI13/X2NlN6kMUcM0/TL9LmqBf
	 GpMIcmVl/rdMINzlzXykc+rAsy6dyh23pfItycyxUir1iAXygsUUT9367xG8Uo6I6rCKy
	 Ah1Cyeyy5ORO/ZA/ApPwY2uPZJ1r2/jYS5PYA3AJQmNK4eZs1hS2z5NBnXwFbdIo8wlYo
	 qKgieoFVMPKwkBL/9OpveY0AXuDbkLPc1vNVEsOxpmsSlcfmUyQChlo7xCZ8iCX2O+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="DK/+2+ly";
	arc=none smtp.remote-ip=95.215.58.25
Received: from mta1.migadu.com (out-25.mta1.migadu.com [95.215.58.25])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2463C606A32F
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 08:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2463C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DK/+2+ly
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=m/MBuIDUeiM1J+9hbyWDuD0jAxJqVjSLz7UAvYiQjh8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796199687; v=1; x=1796804487;
 b=DK/+2+ly4+avQ0GrVByN8dpENs0DevujgiZkHuYLtLK6JXP7aL7AuovIsDzHfp1CJ5JcKkB6
 U/v0bm75iMC3tZd2iwqeTQwJtzSuiqDg9WDFi7hTLtt06EzifcUmOwHwoeaPWGrJiu9d4LqvckX
 K5tq08c07neTse++FUvH0acY=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 097fc4134f426be0;
	Wed, 02 Dec 2026 08:21:27 +0000
X-Mizu-Trace-ID: 097fc4134f426be0
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>
Cc: pkshih@realtek.com,
	linux-wireless@vger.kernel.org
Subject: Re: [RFC PATCH rtw-next 1/4] wifi: rtw88: extend core hooks for 8189E and S9082C
Date: Wed,  2 Dec 2026 09:21:22 +0100
Message-ID: <179619965971.61974.2998729946581936797.rtw88-rfc-1@linux.dev>
In-Reply-To: <010001a233725554-31812913-b728-4cd0-ae07-d01339795393-000000@email.amazonses.com>
References: <010001a233720ab3-d59987f9-b708-47e2-a41f-9de0d594b375-000000@email.amazonses.com> <010001a233725554-31812913-b728-4cd0-ae07-d01339795393-000000@email.amazonses.com>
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

Thanks for working on these chips. Five comments below.

On December 1, 2026 9:11:00 PM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

> @@ -166,6 +166,13 @@ int rtw_parse_efuse_map(struct rtw_dev *rtwdev)

[ ... ]

> +		for (i = 0; i < phy_size; i++)
> +			phy_map[i] = ~phy_map[i];

I think S9082C needs its own efuse read and grant. The reference
uses 0x96 and reverses the address and ready bits. It passes the
data through as read.

https://github.com/Neur-alx/s9082c-linux-driver/blob/117ecc26c8c6b470cdeddfa9239c176dcadc83db/core/efuse/rtw_efuse.c#L2161-L2177

[ ... ]

> +	if (!rtwdev->chip->fw_no_hdr) {
> +		data += sizeof(struct rtw_fw_hdr_legacy);
> +		size -= sizeof(struct rtw_fw_hdr_legacy);
> +	}

How will this handle the S9082C download registers? The reference
uses different enable and checksum bits and puts the page index in
bits 7 through 5 of the page byte.

https://github.com/Neur-alx/s9082c-linux-driver/blob/117ecc26c8c6b470cdeddfa9239c176dcadc83db/hal/rtl8188e/rtl8188e_hal_init.c#L546-L590

[ ... ]

> +	if (rtwdev->chip->ops->sdio_to_bus_offset)
> +		return rtwdev->chip->ops->sdio_to_bus_offset(rtwdev, addr);

As far as I can see, rtw_sdio_get_tx_addr() bypasses this hook and sends
management frames to port 7. Should these chips use port 4 here?

https://github.com/lwfinger/rtw88/blob/475584a581cb449a8616e0339ecb85bcb88c67aa/sdio.c#L938-L946

[ ... ]

>  		free_txpg = rtw_sdio_read32(rtwdev, REG_SDIO_FREE_TXPG);
> +		free_txpg = rtw_sdio_fixup_val(rtwdev, free_txpg);

What checks the output queue credits? The reference checks them
separately from free pages and decodes the S9082C counter.

https://github.com/Neur-alx/s9082c-linux-driver/blob/117ecc26c8c6b470cdeddfa9239c176dcadc83db/hal/rtl8188e/sdio/rtl8189es_xmit.c#L458-L484

[ ... ]

>  	switch (rtwdev->chip->id) {
> +	case RTW_CHIP_TYPE_8189E:

The RX parser still advances on 8 byte boundaries. I think it needs
the reference's 128 byte alignment to find the next descriptor.

https://github.com/Neur-alx/s9082c-linux-driver/blob/117ecc26c8c6b470cdeddfa9239c176dcadc83db/hal/rtl8188e/sdio/rtl8189es_recv.c#L443-L451

Best regards,
Luka Gejak
