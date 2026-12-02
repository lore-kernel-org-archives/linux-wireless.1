Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201771;
	b=TGgFtP6FDEdiN+1DOZZEc1MA85OWTIPKyOXyK9s0u4DnAkVLq9CopPf8yGmiNCoUNwTZ
	 WZYTD9tD5iLqcdz5sBCYe7FJIhW0al2+526DHIwEvme/0ec+eiLkIr1wFF1ohqYDV34Oc
	 2Jm6hxQs55zrcQ6/+5uhRel0GVFxVvJy9WEGKhmrwh1rpMCuwT+ZjLYEn2TketHtCIw9K
	 P5Nn8paMo5itpYaNld+KmnAqKOoZLUOge4hn9+oT86W0+pXjwEmULfJ7OiL/DmLqbqtow
	 j1ttO60/lWVpUFWP+hzpEW/j0yDmldIgXNE9Kgj+3E2fteaz2BQQF25g/VHI2ookGxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201771;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v2hFjuMUNqk8cY680FjrGvMeV+YkVwspt48PI3izU0I=;
	b=iQPHIYZkM52qMhNuAFYyAft2ARZ+OlM4BVMHpS2HnjcNEwrTlZ2xMoZXlBOJ7WE6nebe
	 poqLY8iPGRj68ECLjZZ7jrHpNfqKb1ohhvYmavaJj25wWQt1fMx43d7JLGEILX5T37fQB
	 ch2TD291myNWx/cyrYvZUIrKX+tGWTQvWoIDlFaYeomEDfWG3K1vUzgorkGxvWHjlTdis
	 oSdBcIQUoBALpO0KKRNyTcOWvh7a6bBDCl/J81guNmcI8m07GLVX2UAJe93ssY3XofMrX
	 zR9P3kj5JxcJ4oDT8uhOj2Rak9BLWBa6fZqmWp/2J8P7xdzVdeifGwN0qJ3XB09bg5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZodwNcaa;
	arc=none smtp.remote-ip=95.215.58.63
Received: from mta1.migadu.com (out-63.mta1.migadu.com [95.215.58.63])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5052C606A339
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 08:56:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5052C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZodwNcaa
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=8M9KR9AKcioHeKrsHR0xOMOmMpwmCTOlSj07cWOS1OI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796201768; v=1; x=1796806568;
 b=ZodwNcaaUQZYNnoRQVOV3Vhzj/EvhEX7kxmkU8qGyl/gxgM4e9o2a4hEnvKANT1h5IsdYSmd
 YzEt39/vdjcZdQiT3JBMcaSICxFvYJr21Cy2L80c9DJgYlvawq+8RDeUr9VOlhf0EqmTspi4CrU
 au9T/ba1AG0UZnJ2RWVcT1vg=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 57bf74c6123ee7bd;
	Wed, 02 Dec 2026 08:56:08 +0000
X-Mizu-Trace-ID: 57bf74c6123ee7bd
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>
Cc: pkshih@realtek.com,
	linux-wireless@vger.kernel.org
Subject: Re: [RFC PATCH rtw-next 1/4] wifi: rtw88: extend core hooks for 8189E and S9082C
Date: Wed,  2 Dec 2026 09:56:04 +0100
Message-ID: <179620176105.66578.1153176727651794889.rtw88-rfc-followup-1@linux.dev>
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

Two more comments on the common code.

On December 1, 2026 9:11:00 PM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

[ ... ]

>  	/* for USB/SDIO only */
>  	void (*fill_txdesc_checksum)(struct rtw_dev *rtwdev,
>  				     struct rtw_tx_pkt_info *pkt_info,
>  				     u8 *txdesc);
> +	u32 (*sdio_to_bus_offset)(struct rtw_dev *rtwdev, u32 addr);
> +	u32 (*sdio_fixup_val)(u32 val);
> +	void (*sdio_enable_rx_agg)(struct rtw_dev *rtwdev);

These three new callbacks are SDIO only. A separate comment above
them would distinguish their scope from the checksum callback.

[ ... ]

> +	if (rtwdev->chip->ops->query_rx_desc)
> +		return rtwdev->chip->ops->query_rx_desc(rtwdev, rx_desc8,
> +							pkt_stat, rx_status);

The 8189E callback repeats the checks, header lookup and status setup
from rx.c. I think the callback could just decode the descriptor and
let the common path handle the rest.

Best regards,
Luka Gejak
