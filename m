Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.60
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942796;
	b=EYQyjgrjqbmSYaxybi5E73fSeZ69V6obfW+AyopWa3WNsn9wQoqiyWO9+EZJZ1zHysLL
	 2xjowiJfN6b7+h5Y1mh9Ku6l0byskSTKV5pzYxm/CbW1+mRp/x7eBbpg4vC6P84uPHvh/
	 s6+1t0f6HuzPmYvj1pp417FHYe2CbWeLkDgmaGNKKhbiGSkbeCHo2soQHCH2WqeAcCNh/
	 P59oXlmXqNXZGngV5jmzdNcZIKK743bSH/vCUv2S7o+lBiFw8zyCp/FkYYfXhrVey2k4h
	 /JtNe9Ap87FXIL/uFjm31Rn9ddaZj8eKckAglDkIaJWOg8oQnL0ZoBFj+Mx2yqyDldg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942796;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JaoDSd2X91gaTBKifS0+V+ik3ywibEYs5TdUhKpepcQ=;
	b=U2atyBr2dPMJtNQlVYAedae58GKkvgYGMIL8pBK8O++L2i12/Pyblb8/tVglWLN49Djw
	 CrePoS/jKmkfaEJY1OqzavKpXtVzP2nut8bowppPz3w++p+BrDXXEkv7uAYpkYaxtGohu
	 l3Zz95Z8HqXMk+wWQJQv5HrGKkshWkLtO+/q9DDzdYpicDnpWmWnAnnzdiBn5Sb54pdhE
	 SXiZ9EQHQLQ3PGOh13rK8gGPJv5bcHanXAThYdaZYVh56Gbn1MMhZFfSip7ezQkMHipbf
	 hCGGA/IClJu0d8zq4R15XPK6QZeqMit8IWHRek9NHhKYTsjARYeVTvB/G6qamYvZR7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FDtaJqzs;
	arc=none smtp.remote-ip=95.215.58.60
Received: from mta1.migadu.com (out-60.mta1.migadu.com [95.215.58.60])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B97606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 22:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13B97606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FDtaJqzs
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=l2A/XXwKdJyez9RIWcgqyalJuO7oqmVswlSMCGtedEE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796942793; v=1; x=1797547593;
 b=FDtaJqzs8Vv+u9MIIzukYxvk1Jx2n2hoSaqn+dC2GwBFrAu6MWoqbDWT53WqCEh7NZNeqlH2
 dp5bawYoFMOGj/Ov/Zc252yJ5hDLkhw/7KlqyxhDva2+mYZkOo4JEfZFqWRihOHrCymPo20Ktsn
 tHVdt1OdrccJDGw+OZ5wo/Xc=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 597417cd23cfef9d;
	Thu, 10 Dec 2026 22:46:33 +0000
X-Mizu-Trace-ID: 597417cd23cfef9d
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 23:46:32 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>, pkshih@realtek.com
CC: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com,
 christianshewitt@gmail.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_rtw-next_v2_07/10?=
 =?US-ASCII?Q?=5D_wifi=3A_rtw88=3A_sdio=3A_add_chi?=
 =?US-ASCII?Q?p_hooks=2C_central_register_scrambling=2C_and_TX_retry_fixes?=
In-Reply-To: <010001a25ad9e523-f1dd32f4-8176-4898-bf26-010a92ef69df-000000@email.amazonses.com>
References: <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com> <010001a25ad9e523-f1dd32f4-8176-4898-bf26-010a92ef69df-000000@email.amazonses.com>
Message-ID: <8D21C4D5-80B1-4A04-92AC-EDF28F6A0C1C@linux.dev>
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

I have six comments on the SDIO changes.

On December 9, 2026 12:49:19 PM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

[ ... ]

> +     if (rtwdev->chip->ops->sdio_use_cmd52 &&
> +         rtwdev->chip->ops->sdio_use_cmd52(addr))
> +             return false;

So if I read it right, addr has already been mapped to the bus address
here. In patch 9 the S9082C local registers start at 0x2000, but the
callback also requires all the bits in REG_SDIO_CMD_ADDR_MSK to be zero.
That mask includes bit 13, so the local register test can never match.

Once the MAC is powered on, aligned accesses to the interrupt registers
and the TX page count can then go through CMD53. The S9082C reference
uses CMD52 for these, including the page count read in
SdioLocalCmd53Read4Byte().

Could the callback check the mapped local range directly?

[ ... ]

> +static u8 rtw_sdio_nibble_permute(u8 val)
> +{
> +     u8 w = ((val & 0x55) << 1) | ((val & 0xaa) >> 1);
> +
> +     return ((w & 0x33) << 2) | ((w & 0xcc) >> 2);
> +}

Maybe use rol8(bitrev8(val), 4) here? Reversing the whole byte and
then swapping the nibbles leaves each nibble in place with its bits
reversed. A short comment here would make that easier to follow.

[ ... ]

> +      * covers bytes +1..+3 during aligned 32-bit indirect accesses; 8/16-bit

[ ... ]

> +     switch (off & ~3) {
> +     case 0x0824:
> +     case 0x082c:
> +     case 0x0a20:
> +     case 0x0a24:
> +     case 0x0a28:

The test uses alignment and width for both direct and indirect I/O.
Could the comment say which of those is needed for the bypass? Please
also use the existing register names in the switch where they match.
The HSSI parameter and CCK filter registers already have names.

[ ... ]

> +     u32 orig_addr = addr;
>       bool direct, bus_claim;

[ ... ]

> +     u32 rx_align = chip->sdio_rx_align ? : RTW_SDIO_DATA_PTR_ALIGN;

Please keep the longer declarations first. Put orig_addr after the
bool declaration in the read and write helpers. In
rtw_sdio_rxfifo_recv(), the size and alignment assignments can go
after the declarations to keep the pointers together. The retry flag
in rtw_sdio_tx_handler() should go below the int declaration too.

[ ... ]

> +             txsize = round_up(skb->len, 4);
> +
> +             guard(mutex)(&rtwsdio->tx_credit_lock);
> +
> +             ret = rtw_sdio_check_free_txpg(rtwdev, queue, txsize);

Why not have the credit check take skb->len directly here? The S9082C
hook rounds up to 128 byte pages, so rounding to four bytes first
cannot change the page count.

[ ... ]

> +                             if (ret == -EBUSY || ret == -ENOMEM) {
> +                                     retry = true;
> +                                     break;
> +                             }

I think the comment above the worker should say which errors get a
delayed retry. The comment now says the other errors are never
retried, but they can still go through another iteration of the
inner loop.

Best regards,
Luka Gejak
