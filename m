Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.90
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542029;
	b=RZKEMEjjGPxSGwLTxj0zB5MnAsSKEELIv/kap4GWWP0ddl14mBETBvNVf9zquqvDP8Ma
	 qLeKqM2Uq/eaZyq9QZ4WS/VRbwIKbwcEd50ATUqMuW8roDX3bCLgBEm/EarFIzcFik48o
	 6LLudK7/L1YPiMu7uc8qmiVgI94ie8DTIVOsBL9WspMdRgHACUXvOet0NddJhzT7SsNhs
	 hXapOiMk4ppYaj9vxdP9x052o1RqMYKnvtSFFt88gymgu3Ov49Li70Hgvcr+XKaUcy2g0
	 O2WqGZkM8Fzk055BInshjFBJpEvvuqcTQOG2iFh5J4Vl+O+KnyGXRBT20D2h4aM5fLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542029;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Date:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=tFou54GLgTYxOR8la0ET3lJFqfUG5EMERyhvxIciwKo=;
	b=SvC/mdnK2YerJP6kcZyxf27YdCc7EiOS3EkeLtywIDBNeVKb0roErkHBDWVjX7RgsZVg
	 V6DZ9ODRt7aI7L/d6MJSgjDFh3P4YbVCNCtn/EfSxeMpGbCxPTpJgOyVtOVZoKhTwnf+n
	 13SzesmOGBzLg52vLb4z4R1qXioJaFHuCMPZ3FvVXn7tHpM4WMGd2WdB0e0KpgITWk01n
	 iBAN2207NtedccDDwuWRtede2+nN57YGmPwTvmg2rRYJCiKMs8ajQpb9UA168xph8hV17
	 mopPcQRGe7YDsQqeeWoKQuxgbItyUCsnNWuZtQKU9eydmzjJkpoYm1p7ISV1JYSbtfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kLRV+C71;
	arc=none smtp.remote-ip=95.215.58.90
Received: from mta1.migadu.com (out-90.mta1.migadu.com [95.215.58.90])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7047606A323
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 21:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7047606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kLRV+C71
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PqnKdBMjKG03oBUdffb2ZaBwfhG5PNJ6Hdr8KnZfptQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797542027; v=1; x=1798146827;
 b=kLRV+C71JLdx1Jx1Cf1q/xQLnBbM/KpZ2I7aB9XieIjScJwqL8f94/LYhxisOrQP1sOhGJZP
 DNqzSzLlObYW1rdK07lPiPvP9AXEL9tKFAjiSgUbb+WPK6UBSRacmF1wbr57eTLWS7fz1pwYbL+
 7ZsntMoVGILrcWCtkCIAb1R0=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 822b42acc46a64b8;
	Thu, 17 Dec 2026 21:13:47 +0000
X-Mizu-Trace-ID: 822b42acc46a64b8
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>
Cc: pkshih@realtek.com, linux-wireless@vger.kernel.org,
 rtl8821cerfe2@gmail.com, christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v4 10/11] wifi: rtw88: add 8189e chip core
In-Reply-To: <010001a27b7c2616-d55f26d8-efe3-4d51-aea6-2211c273a21f-000000@email.amazonses.com>
References: <010001a27b7b3efd-ec8d8a59-2e97-421f-818d-91cb225ccf26-000000@email.amazonses.com>
 <010001a27b7c2616-d55f26d8-efe3-4d51-aea6-2211c273a21f-000000@email.amazonses.com>
Message-ID: <179754199636.144350.4295046232488831878@linux.dev>
Date: Thu, 17 Dec 2026 22:13:16 +0100
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Alex,

Thanks for testing the v3 fixes on the box. The IQK readback was helpful.

On December 15, 2026 8:54:23 PM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

> diff --git a/drivers/net/wireless/realtek/rtw88/rtw8189e.c b/drivers/net/wireless/realtek/rtw88/rtw8189e.c

[ ... ]

> +static bool rtw8189e_iqk_similarity(s32 result[][8], u8 c1, u8 c2)
> +{
> +	u32 i, j, diff, sim_bitmap = 0;
> +	u8 final_candidate = 0xff;
> +
> +	for (i = 0; i < 4; i++) {
> +		diff = abs(result[c1][i] - result[c2][i]);
> +		if (diff > MAX_TOLERANCE) {

The cover letter shows an RX Y result of 0x3ff, which is -1 as a signed
10 bit value. If another round comes back with 0, this sees a difference
of 1023 and rejects a pair that differs by one.

I think this needs the same sign extension we use for the matrix.
The RTL8723X helper already uses iqkxy_to_s32() before subtracting.

[ ... ]

> +	tx_desc->w6 = le32_encode_bits(pkt_info->ampdu_factor,
> +				       RTW8189E_TXD_W6_MAX_AGG_NUM);

What limits the aggregate to 8191 bytes when the AP advertises the
smallest HT limit? MAX_AGG_NUM here limits the frame count. The reference
driver also uses the peer's HT capability to clamp REG_AGGLEN_LMT after
association. rtl8xxxu_set_ampdu_factor() does the same when starting TX
aggregation on RTL8188EU.

As far as I can see, the register keeps the value from the MAC table.
This seems like a place to use the set_ampdu_factor callback to program
the peer's limit.

[ ... ]

> +	/*
> +	 * 8189E/S9082C delivers TX ACK status as TX_REPORT1 and 8051 rate
> +	 * statistics as TX_REPORT2 instead of standard rtw88 C2H packets.
> +	 */
> +	if (rpt_sel == RTW8189E_RX_RPT_TX1 &&
> +	    skb->len >= pkt_offset + RTW8189E_TX_RPT1_LEN) {
> +		const u8 *rpt = skb->data + pkt_offset;
> +
> +		if (rpt[0] & RTW8189E_TX_RPT1_CCX_INT)
> +			rtw_tx_report_ack(rtwdev,
> +					  rpt[RTW8189E_TX_RPT1_SW_DEFINE_OFF],
> +					  !!(rpt[1] & RTW8189E_TX_RPT1_PKT_OK));
> +	}
> +
> +	dev_kfree_skb_any(skb);

Thanks for explaining the hardware fallback in v3. mac80211 leaves rate
selection to the driver because rtw_register_hw() sets HAS_RATE_CONTROL.
Since we drop TX_REPORT2 here, we still have no retry feedback to pick
the starting rate for later frames. I think that's worth mentioning in
the cover letter until rate adaptation is in place.

Does the current firmware honor a TX bitrate mask? The normal path
passes it to the firmware rate control command, and
rtw_ops_set_bitrate_mask() reports success. The TX descriptor path
doesn't use the mask. If the firmware ignores it, I'd return
-EOPNOTSUPP on this chip until the mask can be enforced.

[ ... ]

> +	/* Reserved-page/beacon FIFO downloads bypass OQT scheduling */
> +	if (queue != RTW_TX_QUEUE_BCN &&
> +	    !rtw_read8(rtwdev, RTW8189E_SDIO_OQT_FREE_PG)) {
> +		rtw_dbg(rtwdev, RTW_DBG_SDIO, "No free OQT space for queue %u\n",
> +			queue);
> +		return -EBUSY;
> +	}

So if I read it right, this sends the worker down the same path as a
shortage of pages for one queue. With several queues backlogged, it can
prepare another transfer and read the same OQT counter again for each
lower queue. If a slot opens during that scan, a lower queue can take
it before the worker gets back to the higher queue.

I think an empty OQT needs its own result so the worker can end the
scan and retry from the highest priority queue. A page shortage in one
queue should still let the worker try the others.

Best regards,
Luka Gejak
