Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797796213;
	b=FskQCBxE0kyKcIJB3H6+xbuDz3O0yupwQUl1dpFLL1LJvkIM/HUjqDSqpJUNALCgKBSO
	 h6WGhinvLbw6gdKKtOPLCXOq1Z5ghkigye84LvnYpbePAjVEkOJaEhTHa2cTzup+iSWC/
	 66iOd+3TrOFrcHul5aorGT4JJ3vhMsgz+IG/3JNK7mdSQpP7vKdJ76b+u+55NP6ZZB+9b
	 /W3NDE/CT+T72m4xOubTjQjMWUB23NHCgdQBM2oLn8qcsAY/H8dpRuBIYC/6qyCScNAGQ
	 vVbEdFwsapuNdUKBzYjnt0XVvKugLtqmcCdlFlrvCokSICLqvsYqTi6Qu513yaNdxlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796213;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JdxJzInFwkeJ50eu1Le/hp7MGFKTUWVE7OI6Xl0nSZM=;
	b=GstC1iGH1witZAV/RvqT4kgtADaTPNczGpDAkzp4EFvkZpfxWIqZI0LBn3Plg1hJvDPs
	 /a4XlEQTj79oRK3rzR8+eJbVIDqYeXLaWIJC7dG+zko2iKjv9e+/TeXtw8i5+Lg2+URla
	 EvaYCcMWKr2NeGT2zNXzGhE+xIHFKFu4N2e751ht6HA7QjW0z8qhdOcL4be6TY6Ok5H5Y
	 viX8II9TInvJYBUqd4mtaCauu71VxI4lEx/TWkXz2hzk450xg45IIs/u66h3mrLN58pEL
	 c2zvODW8bSQOHV+Bt5ekXqhgwC9isa64d1wK+7A1jGIazhn1rPx1a3364It2Jkz0rIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LjxEHgrM;
	arc=none smtp.remote-ip=91.218.175.173
Received: from mta0.migadu.com (out-173.mta0.migadu.com [91.218.175.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720C5606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 19:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 720C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LjxEHgrM
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=HHkmt/Tjb6JaA7wZXjBdgTV2qgepPR9blHykyYW8De4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797796210; v=1; x=1798401010;
 b=LjxEHgrM9opOZY5D/NedLATABWMUIGdYZVh/KHjlN7Nie4ChTesIJFPTa8DaTVmTf4x0fNB9
 Uj6vvuBVLpOCP2Qig/mfRzrdb39CH7gDdCTsk0BRzjJGhos+hGStbKSGb0Sb3mPuwKftyvgoKRB
 XeRAd/vRH/H5BMaLbThsz02I=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6576a237e456a182;
	Sun, 20 Dec 2026 19:50:09 +0000
X-Mizu-Trace-ID: 6576a237e456a182
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>
Cc: pkshih@realtek.com,
	linux-wireless@vger.kernel.org,
	rtl8821cerfe2@gmail.com,
	christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v5 08/11] wifi: rtw88: sdio: add chip hooks, central register scrambling, and TX retry fixes
Date: Sun, 20 Dec 2026 20:50:04 +0100
Message-ID: <179779617256.142450.6128204554115427525@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <010001a293004356-2b198e66-789f-438e-91e8-14e7bf3554fb-000000@email.amazonses.com>
References: <010001a292ffa5da-a9168576-8108-42ca-846e-e0b950545b67-000000@email.amazonses.com> <010001a293004356-2b198e66-789f-438e-91e8-14e7bf3554fb-000000@email.amazonses.com>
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

Thanks for addressing the earlier retry comments. Four comments below.

On December 20, 2026 10:29:57 AM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

[ ... ]

> generalize the TX queue stop/wake helpers, return -ETIMEDOUT/-EAGAIN on
> OQT depletion to abort the queue scan immediately with a delayed retry, and
> continue trying lower TX queues on transient -EBUSY/-ENOMEM errors
> before scheduling a delayed retry.

I'd put the RTL8723BS retry changes in a separate patch. They change
the behavior on an existing chip, and that would make them easier to
review and bisect.

[ ... ]

> +	u32 (*sdio_get_tx_addr)(struct rtw_dev *rtwdev, size_t size,
> +				enum rtw_tx_queue_type queue);
> +	int (*sdio_check_tx_credits)(struct rtw_dev *rtwdev, u8 queue,
> +				     size_t count);

Maybe use enum rtw_tx_queue_type for the queue argument in both callbacks.

[ ... ]

> +	case 0x0c4c:
> +	case REG_RXIGI_A:
> +	case 0x0c58:

REG_OFDM_0_ECCA_THRESHOLD and REG_OFDM0_XBAGC1 are already defined in
rtw8723x.h. I would use those here.

[ ... ]

> +			if (rtw_sdio_needs_tx_retry(rtwdev)) {
> +				if (ret == -ETIMEDOUT || ret == -EAGAIN) {
> +					retry = true;
> +					goto out;
> +				}
> +				if (ret == -EBUSY || ret == -ENOMEM) {
> +					retry = true;
> +					break;
> +				}

What happens if mac80211 starts a software scan while there are still
frames waiting for this retry? As far as I can see, SDIO provides no
flush_queues callback, so rtw_ops_flush() can return with frames still
in the software queues.

The MAC flush only polls hardware page counters, so it cannot see these
frames. mac80211 flushes the queues before leaving the operating channel,
and the SDIO worker can continue sending them after the channel change.
The same thing seems to affect the drop request on disconnect.

RTL8723BS already uses the same flush path with a separate TX worker.
I think a separate common SDIO fix would make sense here.

Best regards,
Luka Gejak
