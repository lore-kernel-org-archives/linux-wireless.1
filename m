Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201773;
	b=5OaO83ILzTOjtzc/DG5OAYF5yc8NVI9ZAW+qi2jhoyTXTYL6kBB9YCoyuM3NfwEZKF1w
	 tsj0JcwLNM1kKCNiJaMc4j2GLgMW37yKM8MUUCXoi7mVuODMqyrMthS5KoniGh5xSKML4
	 sQp+ReDyUDayg/BWC8HD5dWkbZrtQ8k8J83SSOZEVaAkRYG12qDDU1hErrFnE5CX7SP+d
	 0YdhM1kkLjCS7aTmC8ifB5YbAo7ntQcQJXmKjNKbmstPJ7hSp4GFF7Bkn58gi7AiNPS16
	 7sD0oAvU+dh0562M/GcePDYqbPrfzMEN8CXNMuHdrPvN3oKb5s1Si41jfN13FmPzERw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201773;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=65NbkOcq2fVC76lAa4kPUa0bFQG2q7tj0UlGWJ0QR7s=;
	b=KFOZVdZxnBBWb/k0ty/bUsoxrWlplFZDcqodWjtJig5fpYP0Kf7ozgxo8SHk70vpcY3V
	 AGhFPc15uAVuxAhI/eP9E4/CB8YZ+gc9n7vyjuQtn2If5nyxzvHa/fSlkk9rSEFY8lI1F
	 6t6IcQa9gsbwXtENxBg1hLX5QQKyf/o5wu0iUlShUYaDV0rOkXpzI6IUNJETarY2i8MEF
	 xStILMpkN0vL6HgIkRkPeG4R3R8vwQ9xZ9I4PE+v8jVTAZj/VID4lRyIa2gjkd3KjtrqA
	 KsYI+uICdtFTLMQlovYf4s6r3e4sXuot8B4Te8M3utdT+omOR0ScNLZY7jDF9Xz7LAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dzuI+thw;
	arc=none smtp.remote-ip=95.215.58.66
Received: from mta1.migadu.com (out-66.mta1.migadu.com [95.215.58.66])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B684F606A680
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 08:56:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B684F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dzuI+thw
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MmKRsqiC0/QwscAVW+FQi+FEWkt2qvIzonosHOrjy24=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796201770; v=1; x=1796806570;
 b=dzuI+thw+pW9X2w7gZKbjxbQhBTK/O5FItUNKjMSdGQ0lbOBelr4KI/MEQYaIwXG29BgqoTn
 J9/CXa2NqkUkdINyUlMWc9GqJ+2OXiGIMyfWWo0ou+NUzgyyZteDmKvOOVQMhcGfgPCxYR2Q1QU
 x//tY9W39W/V3adfRPEQL/T0=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5b0a336c90f58f25;
	Wed, 02 Dec 2026 08:56:09 +0000
X-Mizu-Trace-ID: 5b0a336c90f58f25
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>
Cc: pkshih@realtek.com,
	linux-wireless@vger.kernel.org
Subject: Re: [RFC PATCH rtw-next 3/4] wifi: rtw88: add RTL8189E and S9082C chip core
Date: Wed,  2 Dec 2026 09:56:06 +0100
Message-ID: <179620176111.66578.3392194447108454573.rtw88-rfc-followup-3@linux.dev>
In-Reply-To: <010001a2337287d9-c98d5f77-e23f-4490-8033-82dca3041990-000000@email.amazonses.com>
References: <010001a233720ab3-d59987f9-b708-47e2-a41f-9de0d594b375-000000@email.amazonses.com> <010001a2337287d9-c98d5f77-e23f-4490-8033-82dca3041990-000000@email.amazonses.com>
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

Six more comments on the chip setup.

On December 1, 2026 9:11:13 PM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

[ ... ]

> +	u32 desc_sz = rtwdev->chip->rx_pkt_desc_sz;
> +	struct rtw_rx_desc *rx_desc = rx_desc8;
> +	struct ieee80211_hdr *hdr;
> +	u32 enc_type, swdec;
> +	void *phy_status;

If this stays as a separate function, I'd put the struct pointers
together first, then order the remaining declarations by decreasing
line length.

[ ... ]

> +	rtw_write16(rtwdev, 0x04ca, 0xe0e0);

There are names in reg.h for these registers. Use REG_MAX_AGGR_NUM
for 0x04ca and REG_LEDCFG2 for 0x004e. The IQK sequence can use
REG_TXPAUSE, REG_BCN_CTRL and REG_BCN_CTRL_CLINT0 too.

[ ... ]

> +	rtw_write32(rtwdev, REG_RCR, s9082c_bitrev32(rcr));
> +	rtw_write16(rtwdev, REG_RXFLTMAP1, 0x2000);

Clearing FIF_CONTROL restores hal.rxfltmap1, so this default needs to
be cached too. Please also keep BIT_APP_FCS when fixing the RCR write.
rtw88 advertises RX_INCLUDES_FCS.

[ ... ]

> +	rtw_write32(rtwdev, REG_IQK_AGC_PTS_11N, 0x1f000000);
> +	mdelay(10);

The association and AP paths can sleep here. Would fsleep() work
for the three IQK waits? Each one currently spins for 10 ms.

[ ... ]

> +	.fill_txdesc_checksum	= rtw8723x_fill_txdesc_checksum,
> +	.fill_txdesc		= rtw8189e_fill_txdesc,
> +	.query_rx_desc		= rtw8189e_query_rx_desc,

For the checksum fix, I think fill_txdesc_checksum_common(txdesc, 16)
already fits. It uses the plain XOR and writes the low half of word 7,
as on RTL8723B.

I'd also put the descriptor callbacks before the checksum callback
to match struct rtw_chip_ops.

[ ... ]

> +const struct rtw_chip_info rtw8189e_hw_spec = {
> +	RTW8189E_HW_SPEC_BASE,

Does RTL8189ES need dig_cck? It enables a write to 0xa0c that the
reference limits to newer PHY layouts. For CCK packet detection at
0xa0a, rtw_phy_cck_pd_set() already uses the reference thresholds.

https://github.com/Neur-alx/s9082c-linux-driver/blob/117ecc26c8c6b470cdeddfa9239c176dcadc83db/hal/phydm/phydm_dig.c#L596-L601
https://github.com/Neur-alx/s9082c-linux-driver/blob/117ecc26c8c6b470cdeddfa9239c176dcadc83db/hal/phydm/phydm_cck_pd.c#L36-L80

Best regards,
Luka Gejak
