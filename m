Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.215
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599605;
	b=bGKvnCyZUmjsj8iXNSfph7L+5ZbO7Pp987R3Vy/vCE+vHzagfIplw1VkuhT6FBdt0dIh
	 Dgxb9mLMAl1/CIz1319Sbw2LDYG3He35pXpgF9OUxWSZ//stT3iUSJoiZkMyGQbCQjf+O
	 50nAUnEIkvV0pVt/SOga/Cjqm9PcmEc6gspzK2VoRRui1FrYLGCIAUCn2fpnrGSCTYhkw
	 sRmNSApDHmFpZz6jKR0x1FNDB8fzRqrOabU8+VQMEdas2J0wooQ+uagIvCUtLqC//GZJx
	 p+AppUdbpzsF9qHEwNX1bslU2gsJAYie6rjUhav0Rxlyr56HO+GJem60eMG7hfqwYbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599605;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eru8SorKAkngZ2Kzc4WVubfOTh4eJDHpI5BugUANW28=;
	b=C6xS3Y6MxdYEw3JQRAfTnrTNDIRd6R4DIaM0d0vEANH9q/ruUVfthcr8ENj2SPvVfRMz
	 rS1daVmnyNW81HbfFv4l9hcl8nFr4YIiNObFAj5lYc6+H7u7f1tS+BhJiszlfnttVgln3
	 SiTIt1yr0/YbJgO005T9zEcUY3MkPNKBGEyy6qvuwOPduTf9MovD5jbpCg3oRBisyEd9s
	 0+AZWDgv8GsQfstQx6c1YiA9yWlN1RqFY+TCA1j+LK+9enxnPzicYnsjmy20vm6EcX4rR
	 S1NLSLNj8TSyVk//HnTYBIh/3/lkBDQbOhbq8phFPNQ0aPa3WT9z05DydD4DCd1RrAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mKviAd88;
	arc=none smtp.remote-ip=91.218.175.215
Received: from mta0.migadu.com (out-215.mta0.migadu.com [91.218.175.215])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81DA6606A31F
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 23:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81DA6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mKviAd88
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MZRLiWUNR3CONvLUlfXbtCdZQW1H7iw7q3xMd1gYmyM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796599602; v=1; x=1797204402;
 b=mKviAd88jpVW5zRdqLvQD+4DyaD2PcS8FjqGQubGpkOJqL4qaEjtfltcsA/zidzYPa0HjZv7
 7ohXzlrNK+d4Z6hyu4hJipPSWL6kTevkWyMOgiOJ4d7e9ozbHdC1CUbRqYp60FSJydUm7IMgLgE
 rug4akLjxL21RGf6CRBIBgjY=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8ea927fe98c3209d;
	Sun, 06 Dec 2026 23:26:42 +0000
X-Mizu-Trace-ID: 8ea927fe98c3209d
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>
Cc: pkshih@realtek.com,
	linux-wireless@vger.kernel.org,
	rtl8821cerfe2@gmail.com,
	christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v1 2/8] wifi: rtw88: add bit-reversed MAC register access helpers
Date: Mon,  7 Dec 2026 00:26:27 +0100
Message-ID: <179659958205.692530.14544869302719017886.rtw88-s9082c-v1-2@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <010001a24b2395a8-e2d56840-e447-4d6a-858f-a0c6a7d7cb4d-000000@email.amazonses.com>
References: <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com> <010001a24b2395a8-e2d56840-e447-4d6a-858f-a0c6a7d7cb4d-000000@email.amazonses.com>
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

I have five comments on the register helper patch.

On December 6, 2026 11:35:53 AM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

[ ... ]

> +	select BITREV

The symbol is BITREVERSE. MAC80211 selects CRC32, which already
selects BITREVERSE, so this typo can pass a build. Please use the
correct symbol if you want to keep the direct dependency.

[ ... ]

> +		bcn_valid_mask = rtwdev->chip->mac_reg_bitrev ?
> +				 BIT(23) : BIT_BCN_VALID;

BIT(23) is BIT_BCN_VALID after reversing the bits in each byte. Please
derive the mask from bitrev8x4(BIT_BCN_VALID) for the raw poll. The
write above already uses BIT_BCN_VALID in logical bit order.

[ ... ]

> +	u32 shift;
> +	u8 orig, set;

Please put the longer declaration first in rtw_mac_write8_mask().

[ ... ]

>  	if (config & PORT_SET_BSSID) {
> +		int i = 0;
> +
>  		addr = rtwvif->conf->bssid.addr;
> -		rtw_vif_write_addr(rtwdev, addr, rtwvif->bssid);

I think the two access sequences would be easier to follow in two
branches. Keep the existing helper for the other chips. On S9082C,
write the raw dword followed by the two reversed bytes directly.
That makes the difference from the MAC address path visible without
tracking the starting index of each loop.

[ ... ]

> +	rtw_mac_write32(rtwdev, REG_RRSR,
> +			dm_info->rrsr_val_init & dm_info->rrsr_mask_min);

s9082c_set_channel() writes the primary channel
offset to byte 2 of REG_RRSR when setting up 40 MHz. This runs from the
watchdog and writes the whole register, so the next update clears
that offset while the interface is still on the same channel.

Please limit the update on this chip to the response rate bits.

Best regards,
Luka Gejak
