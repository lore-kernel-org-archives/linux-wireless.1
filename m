Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942759;
	b=HtgJpedK1nTBjNb/qSxUvO7gz2WX1GIGuxuVtbrUg+jc7FU9aexM2uro5RkNL+cm/0zT
	 Nvqb8S/28TCTQ9I9Sqr4QD3j/Q329MrAzwkF4CySJ80VpxiPVEsGHUQKRj30bZAG/0Tej
	 VXV6ch/M5N7lqRz3ZdHqrs6h8eBj0xGpvApEVFkdtr4kY6QY4hDSqouj96stVHYpp1Jl0
	 oUkyFzmDOVsSJ3pXWQtfxQVYlqT3rD88fMVyQDFt0aGF/URLB8rShBgcNto+FxVD0rKq4
	 h+a2rlN5w7JEiDF4cQEMJ7WiEooo+oHN/JOndpNHF8/w+C6iJghTRFMN/zPrnxwWN1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942759;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BEImORWdm1S16F0KqjyhUrJEG0gH9Fc7x3OoSeh2BoQ=;
	b=BJFY7kPjdPyw9qOjVmgvLC0YtP8e72NOWSSnewcSXA/aWl2L0Y1r8FEXi2kQ0W8fHExA
	 Decx6otP0AylIkbulcjd3SfE3Mb+QFjCVcxe4InjzjmHSxkZrHcnB3v5Nml4q/GLkfdkt
	 fp7rS/ADAX7FDYDvisrXgZhSNYqbZDdhBtmlG1l3imeA2b69kt5WzJsi7P9Na6RdgCwaU
	 2w7zbF/z5JjPZIehHh9ierj4P8bNunvHglAzTyvqb4PjaxdApSyrcZXOzugnOX4escBqY
	 mMe4+jTw8EebPQhCirzYqamgY2rdd4sAUnq3QsoV6ld+HB/9H1qvaQ3uJGBrm50lJJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jmNM80Av;
	arc=none smtp.remote-ip=95.215.58.49
Received: from mta1.migadu.com (out-49.mta1.migadu.com [95.215.58.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47074606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 22:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47074606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jmNM80Av
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pSkWtItBPspt9FYndlcZokUXJ2ER629C+IIy/xQlQJw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796942756; v=1; x=1797547556;
 b=jmNM80AvkXV5ZPUzDeSxTRW/qlg/E5lS60Tuz4K5k8FXzJjhjCmJE4YewTY/JqpKlEThUYfV
 i9Jw25rgwRdqgwM7KSD04YDQEnzltB/IJ5pSrltc726KBc+cUlO7dgyUQcT4sAiSR73/5ZU/kQK
 G+XwqhCWbURm2oJLgmxWG96g=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c41d456efdcadc99;
	Thu, 10 Dec 2026 22:45:56 +0000
X-Mizu-Trace-ID: c41d456efdcadc99
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 23:45:51 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>, pkshih@realtek.com
CC: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com,
 christianshewitt@gmail.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_rtw-next_v2_06/10=5D_wifi=3A_rtw88=3A_allow_c?=
 =?US-ASCII?Q?hip-specific_TX/RX_descriptors_and_report_handling?=
In-Reply-To: <010001a25ad9cfea-31947d6f-1a83-4aab-b556-c8ee5fbd2f3a-000000@email.amazonses.com>
References: <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com> <010001a25ad9cfea-31947d6f-1a83-4aab-b556-c8ee5fbd2f3a-000000@email.amazonses.com>
Message-ID: <58F9F3E6-2F2E-4CE0-9922-DFE7EEC869F2@linux.dev>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Alex,

I have three comments on the descriptor and SDIO changes.

On December 9, 2026 12:49:13 PM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

[ ... ]

>       /* for USB/SDIO only */
> +     void (*fill_txdesc)(struct rtw_dev *rtwdev,
> +                         struct rtw_tx_pkt_info *pkt_info,
> +                         struct sk_buff *skb);
> +     void (*query_rx_desc)(struct rtw_dev *rtwdev, void *rx_desc8,
> +                           struct rtw_rx_pkt_stat *pkt_stat);

Could fill_txdesc and query_rx_desc go above the USB/SDIO comment?
The common TX and RX helpers also run for PCI. The report hook has
its own SDIO contract, including who consumes the skb.

[ ... ]

> +     if (rtwdev->chip->ops->query_rx_desc) {
> +             rtwdev->chip->ops->query_rx_desc(rtwdev, rx_desc8, pkt_stat);
> +     } else {
> +             pkt_stat->pkt_len = le32_get_bits(rx_desc->w0,
> +                                               RTW_RX_DESC_W0_PKT_LEN);

In my opinion you shpuld move the default descriptor decoding into a
helper? That would keep the field reads together at their existing
indentation and make it easier to see which validation runs for
both decoders.

[ ... ]

> +     skb_pull(skb, tx_data->offset);

[ ... ]

> +     if (!ret && indicate_tx)
> +             rtw_sdio_indicate_tx_status(rtwdev, skb);

Maybe split out the padding and TX status ordering fixes ahead of
the descriptor hooks, because both changes change the common SDIO
path and can be reviewed and backported on their own? (similar
thing was requested in rtw8723b review)

Best regards,
Luka Gejak
