Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357543;
	b=kXL7K8q0YG2US09LrYwk+rTraibxSZZVm8qSsKusWOhO82cdSd1tQm4QhJlLW0MCaEoq
	 jV+buzEKg4Hd8kLRLr1DCmfRPVA1Vlb13WNjGZ1VL/z34xDaqvueqKc5dwJPjG5hFFZzX
	 9V4XkZEC2E5Hsw5TxDc6uJm6LwgLM5UEKpuJ6hZAOKNJKe760Ybn7B4P0jMS5cVQMT642
	 IGqTwt6FFHB6oaO6Oc5qIXEmP5ycGoZaRspeU8rsRut3SuxNSAi4h4ZBwNCkOt4qkfEOw
	 Jz2rIj908P+4A0qwCdJzRVQ47NTjh2qRp9E/BC1CJfvf1FzLDL/DnZev+9s4JO+Xe2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357543;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C8Gx5gVY9E9e5o+yFrTBO+H522uvy8Oe6bHpGDhJ8oI=;
	b=XFfPwtOF+gYkuFg1xLgmFLht1KSmNWN1XJM5E9Zdu3DPVuQK90rk0I+t8QhQLwUbLfvG
	 njaUcrLOwmzRGrUaN7xtHCq0fqry6vY/mm4RbJ7hfHPJXNqdW97TDjQynY67hqVXw0cPL
	 Ph4aMaTNeiQNJE7Uuvqw4Nlev7T3Z9V+u99R9PFoosjcE2AV5IAyTR2L22m3iEPlFbruE
	 Hh2amZvxYXmKk44Ec5WpL6y+1Klcl53gJ3o0SYxMgUkMnTA4YgsXFtpPVqJ+SsYb6Bk/p
	 weV0vZGcPHQZ27ymJIA4phwhZsBNQXVwnAlcKoN38/twnO/ybEPEpCtYtqFWWworcPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RrEj1PXd;
	arc=none smtp.remote-ip=91.218.175.35
Received: from mta0.migadu.com (out-35.mta0.migadu.com [91.218.175.35])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C238606A329
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 17:59:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C238606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RrEj1PXd
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=6e5w3L0G/KsSgKKN31w35OSmZSMUg888PYRXZNzdWR0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797357540; v=1; x=1797962340;
 b=RrEj1PXdiLf05+Ll1ka1IGj1X2Sh0VosgeT8/XfRut1sewvKK2fj1XSXt2A2XodqfP5TZyq8
 /elrMeXCjdPcOTTxknOMWsGnLrHNE8nHigoZyfASdiZUgLMIAQgs14Or8F2hSvzETA8ckMGpKf+
 ELl7mbtAUjM5CRpcyxfOmwLU=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8610371fccad9637;
	Tue, 15 Dec 2026 17:59:00 +0000
X-Mizu-Trace-ID: 8610371fccad9637
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>
Cc: pkshih@realtek.com,
	linux-wireless@vger.kernel.org,
	rtl8821cerfe2@gmail.com,
	christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v3 10/11] wifi: rtw88: add 8189e chip core
Date: Tue, 15 Dec 2026 18:58:52 +0100
Message-ID: <179735752313.127981.11110111403979534446.rtw88-s9082c-v3-10@linux.dev>
In-Reply-To: <010001a27429357a-c1f245c7-a6a6-48fe-bc3a-346ab80caff7-000000@email.amazonses.com>
References: <010001a274282a10-299ff039-876c-4382-8313-fdde871aae71-000000@email.amazonses.com> <010001a27429357a-c1f245c7-a6a6-48fe-bc3a-346ab80caff7-000000@email.amazonses.com>
Content-Type: text/plain; charset="utf-8"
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

Thanks for the v3 test results. Three comments on the chip code below.

On December 14, 2026 10:46:27 AM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

[ ... ]

> +	/* Set crystal cap before XTAL PLL quirk (0x0024 mask overlaps 0x0026) */
> +	cap = u32_encode_bits(cap, BIT_XTAL_CAP_LO_MSK) |
> +	      u32_encode_bits(cap, BIT_XTAL_CAP_HI_MSK);
> +	rtw_write32_mask(rtwdev, REG_AFE_XTAL_CTRL, BIT_XTAL_CTRL_MSK, cap);
> +	rtw_write16(rtwdev, REG_AFE_XTAL_CTRL + 2, S9082C_XTAL_PLL_FIX);

As far as I can see, 0x7000 here becomes 0x0e00 on the bus after SDIO
reverses the bits in each byte. The vendor driver writes 0xac82 to
those same two bytes after setting the crystal cap. That would be
0x3541 in the logical register space used here.

The vendor driver uses that write to correct the synthesizer frequency.
I think we should keep the same value on the bus unless the new value
was verified on hardware.

[ ... ]

> +	eac = rtw_read32(rtwdev, REG_IQK_RES_RY);
> +	e94 = rtw_read32(rtwdev, REG_IQK_RES_TX);
> +	e9c = rtw_read32(rtwdev, REG_IQK_RES_TY);
> +
> +	if (!(eac & BIT_IQK_TX_FAIL) &&
> +	    u32_get_bits(e94, BIT_MASK_RES_TX) != IQK_TX_X_ERR &&
> +	    u32_get_bits(e9c, BIT_MASK_RES_TY) != IQK_TX_Y_ERR)
> +		return IQK_TX_OK;

In the vendor driver, s9082c_path_a_tx_iqk() reads eac directly and
tests raw bit 28. Here SDIO reverses the bits in each byte first, so
BIT_IQK_TX_FAIL checks raw bit 27. It also reverses e94 for the TX X
coefficient. The vendor driver reads e94 directly and reverses e9c
for TX Y.

Which bit reports a TX IQK failure on S9082C, and which result fields
need reversing?

[ ... ]

> +	 * 8189E/S9082C delivers TX ACK status as TX_REPORT1 and 8051 rate
> +	 * statistics as TX_REPORT2 instead of standard rtw88 C2H packets.

[ ... ]

> +	dev_kfree_skb_any(skb);

So if I read it right, this drops TX_REPORT2, and HAS_RATE_CONTROL keeps
mac80211 from selecting rates. The vendor driver uses those reports
to pick the starting rate for later packets. Hardware fallback can help
with retries. What updates the starting rate as the link changes with
this firmware?

The station statistics also mark the TX bitrate as filled even though
the rate report that feeds it never comes in. I think we can leave the
TX bitrate unset until there is a rate to report.

Best regards,
Luka Gejak
