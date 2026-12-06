Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599618;
	b=dLRk0drNZwJUaVniScliP7ynz0IFfwE8I3+y41Ypx/FqjOGPvn7O29BVjJpIPzFVCzc/
	 aydaWoKqECv3NV3sL26/qLUJ3DX1ECHfZk7nEL4lGMS1DevDUE785fBEO3VhdzAN+M2Nk
	 GDcRLbRIKuacEa9iAgWNVyMMP5U49H6y5LatxuHcyPC7fD0wcZv6ldGKY+Q7sfzq80YcO
	 DOJ9JItr0f03gwWT4Uhtg0GVZ12CHkkM5v2h/jeadJqXYOf2yftD0w7PERRlKkTHsnHaM
	 RJA4l4s6uprhzEzTqLpBhyReQcx3GbezC0T+nZaIjoN5exVc+W7xaYr5glMwVRnUDRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599618;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2QFoOvgdLRVFwnTGJGBaRBrZxheWxCN3TZ8Zmzf87KI=;
	b=3lFpt9vNbysFrm++/icW3V69DcRfslDFrSCRR9v4g00ClW8pVlphfrU7kJIulnh1RFSA
	 8eJQLJ3fjJyWFAWb1LtvnuRBKcys19soRNIMWsKAN/KMbx5a7JMhFVvVd4itgumqKx84F
	 WgLgJlQd2cAseJmfk/AlQ/AQkdbohWcwD3KK6vtMJauz36sjYCzgbNnnC7T7c2BwIIeWt
	 TqWw4RVPlrvLhYLN1ivkmtcm/Ai6T+wjKAd4vLqgc5Dsfkp5OYwiXrapkWneGAsZ+1QFO
	 njbV9KJlqRdI+ncmIV+HtNDscxiU0DdpgcF1LIqIK6tFo9JJGOYtcW1lcQ7bhLjlBKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HGbe+j5G;
	arc=none smtp.remote-ip=91.218.175.220
Received: from mta0.migadu.com (out-220.mta0.migadu.com [91.218.175.220])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0609606A31F
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 23:26:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0609606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HGbe+j5G
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=dghgJcZQaMLILX0mYAyDY0rZ7xG33ktCCyrx4fGny2s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796599616; v=1; x=1797204416;
 b=HGbe+j5Gh1YKD0wgoA3F4QoUS1oNwir/DzuR+B2VdT8oiClierU8+uR3PngJfCdtGns1bjNO
 RUye/DEvSjuCqwY5FCYEMagZUpPI+J8M2Z53t6lqjxxmZz5aNd4oCbCTsUQQxcnF5SXVuPyjK1q
 nPSpuODfvu5BqOvC80/avAYQ=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c6b874abb9366563;
	Sun, 06 Dec 2026 23:26:56 +0000
X-Mizu-Trace-ID: c6b874abb9366563
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>
Cc: pkshih@realtek.com,
	linux-wireless@vger.kernel.org,
	rtl8821cerfe2@gmail.com,
	christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v1 5/8] wifi: rtw88: add SDIO chip hooks and configurable RX alignment
Date: Mon,  7 Dec 2026 00:26:30 +0100
Message-ID: <179659958232.692530.5631401516811821772.rtw88-s9082c-v1-5@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <010001a24b23c93b-acd50283-d210-4c5a-a622-95359b04e263-000000@email.amazonses.com>
References: <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com> <010001a24b23c93b-acd50283-d210-4c5a-a622-95359b04e263-000000@email.amazonses.com>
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

Four comments on how the SDIO hooks fit into the shared path.

On December 6, 2026 11:36:06 AM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

[ ... ]

> +	u32 (*sdio_fixup_val)(u32 val);

Please document which registers this applies to and that the same
operation is used in both directions. The 8051 interrupt handler
applies it on the status write as well as on the read. The 3081 handler
writes the status back directly, so this is wider in name than in use.

[ ... ]

> +	if (rtwdev->chip->ops->sdio_check_tx_credits)
> +		return rtwdev->chip->ops->sdio_check_tx_credits(rtwdev, queue,
> +								count);

The generic write path passes the length after sdio_align_size() here.
The S9082C reference counts pages from the descriptor and frame length,
and rtw_sdio_get_tx_addr() already uses skb->len for the length sent to
the card.

When the host rounds the transfer up to a block, the check can report
that there are too few pages even though the frame fits. Pass the
frame length here, as rtw_sdio_write_port_8723bs() does.

[ ... ]

> +static bool rtw_sdio_needs_tx_retry(struct rtw_dev *rtwdev)

Please rename the stop, wake and reschedule helpers now that they
also serve chips with sdio_check_tx_credits. The comment just above
this predicate describes the locking in stop and wake, so I would
keep it next to those helpers.

[ ... ]

> +	if (!rtw_sdio_needs_tx_retry(rtwdev))

On a credit retry, the worker returns before trying any lower queue
and starts at the highest queue again next time. S9082C has dedicated
page pools, so a frame waiting for pages on the voice queue can hold
up data that fits in a different pool.

I think the worker should try the other queues before scheduling the
retry when the shortage is specific to one queue.

Best regards,
Luka Gejak
