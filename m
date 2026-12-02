Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199692;
	b=JrqSFnbw5vbZtDxA60VF8bIHhsqphiNtuCrWP7ge71P4GoGHC3b3bbv2jAyaq3or0J3l
	 sVomzWxVc/wJimVuQSkDyY4Hsc49+EGVyrKGLP42Z2FbANGIN+dBiv+o8vAOD64di9Bo0
	 1Gjq0fhLMtCrcBG0WdlrcRMmNWox17N2N17hPPExvGTXaBcvaKVqn2gqU2Nwe5XgRGz4o
	 TsCs86qx8cqdpdoufiL/v2Zaa51HXaSRqCMHPfinTWAg5jtAGPZOY8I7QBCjhhRcGnuQz
	 +IBoZuhz7zbv4SNd8AyXzf2GmzOp/itD0P7AZRlj5h0KykkxoXYVuM0dleQFoqitOgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199692;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZOtEC/Y1ZaeIUf4ZNUWHhZYP4NeJGws1TbhN2eosi7c=;
	b=ZgVazwvVXuGK7CHRrQlqta2R7bDHx6U6oIL2cCgcR6euaddoY4e8SPCYIlqeqi6Whmu5
	 o7xuR4vW8tF4WZOF1jkuPso1SMRGS6NfJ3n67rvtdu3Qfol5ePKgnUQ7HYDw8wky7/Za+
	 4QXiYW6kiuyqIK1s1VGwl7+6QNkSzJSsC7FNVK2DuIYzSiREA34OtIgba6tqTPpekS6Dg
	 rcaHlPaRiqwcFF9nRQ1VJJ+uV6mRe7CU5KJZY40fDbLj7gzIM+o05lwHB8wRplynZFg2F
	 4QoEoMfY1qo+VgxHuV8PHyZMWbSVBrUfKEuKAmPk19wP+4mOadNFOByyzQqsvO4LqEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="I/F+e/Oa";
	arc=none smtp.remote-ip=91.218.175.184
Received: from mta0.migadu.com (out-184.mta0.migadu.com [91.218.175.184])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA80606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 08:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FA80606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I/F+e/Oa
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=IFhslJWN//5b1L6FdyUW8l/rTU/3GUuWLVrJmkBNV3g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796199688; v=1; x=1796804488;
 b=I/F+e/Oau9bC0bD+Q2qNCV7/5aZD7yDJWbbnexs2E+38xSOihH0qM0Pi7W23U/Sr8dKsCB/E
 sns591LEInp9Z6peOpVZm9+fEFrX3IuGd3XEtYQJEOl91sOWArjyM9PhJSABg24LZQqJUtGIzlV
 Jv9vwEIFLhwpJNygoDFXS+nw=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 25b44ddd55abed25;
	Wed, 02 Dec 2026 08:21:28 +0000
X-Mizu-Trace-ID: 25b44ddd55abed25
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>
Cc: pkshih@realtek.com,
	linux-wireless@vger.kernel.org
Subject: Re: [RFC PATCH rtw-next 3/4] wifi: rtw88: add RTL8189E and S9082C chip core
Date: Wed,  2 Dec 2026 09:21:24 +0100
Message-ID: <179619965977.61974.17653837146732162455.rtw88-rfc-3@linux.dev>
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

I have twelve comments on the chip core.

On December 1, 2026 9:11:13 PM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

[ ... ]

> +/* S9082C locks up on standard card disable; leave power down empty */
> +static const struct rtw_pwr_seq_cmd * const s9082c_card_disable_flow[] = {
> +	NULL
> +};

What happens when probe leaves the MAC on? With this empty sequence,
rtw_mac_power_on() retries and still gets -EALREADY.

[ ... ]

> +static const struct rtw_page_table page_table_8189e[] = {

The reference writes 0x01779000 to RQPN and programs the LLT through
0x41e0. Should S9082C have its own queue setup?

https://github.com/Neur-alx/s9082c-linux-driver/blob/117ecc26c8c6b470cdeddfa9239c176dcadc83db/hal/rtl8188e/sdio/sdio_halinit.c#L1175-L1200
https://github.com/Neur-alx/s9082c-linux-driver/blob/117ecc26c8c6b470cdeddfa9239c176dcadc83db/hal/rtl8188e/rtl8188e_hal_init.c#L2855-L2878

[ ... ]

> +	if (pkt_stat->is_c2h)
> +		return 0;

The RX parser marks CCX ACK status and T firmware retry records as
C2H. Where are their formats handled?

https://github.com/Neur-alx/s9082c-linux-driver/blob/117ecc26c8c6b470cdeddfa9239c176dcadc83db/hal/rtl8188e/rtl8188e_rxdesc.c#L72-L84

[ ... ]

> +	rx_power = -96 + (vga_idx * 2) - (lna_idx * 6);

The RTL8189ES reference subtracts twice the VGA index from the LNA
gain. Is the sign here intentional?

https://github.com/Neur-alx/s9082c-linux-driver/blob/117ecc26c8c6b470cdeddfa9239c176dcadc83db/hal/phydm/rtl8188e/phydm_rtl8188e.c#L26-L58

[ ... ]

> +	rtw_phy_load_tables(rtwdev);

Where do we enable CCK and OFDM? The tables seem to leave these bits
clear on RTL8189ES and S9082C.

https://github.com/Neur-alx/s9082c-linux-driver/blob/117ecc26c8c6b470cdeddfa9239c176dcadc83db/hal/rtl8188e/sdio/sdio_halinit.c#L953-L962

[ ... ]

> +	rtw_write32_mask(rtwdev, REG_AFE_XTAL_CTRL, BIT_MASK_XTAL, xtal_val);

I'd use bits 22 through 11 here. BIT_MASK_XTAL seems to shift the
RTL8189ES crystal cap one bit too high.

https://github.com/Neur-alx/s9082c-linux-driver/blob/117ecc26c8c6b470cdeddfa9239c176dcadc83db/hal/phydm/phydm_cfotracking.c#L225-L235

[ ... ]

> +	rtw_write8(rtwdev, REG_DWBCN0_CTRL + 1, 0xf8);

Should the shared 8051 path poll bit 7 for beacon valid on S9082C?
It currently polls bit 0 of REG_DWBCN0_CTRL + 2.

https://github.com/Neur-alx/s9082c-linux-driver/blob/117ecc26c8c6b470cdeddfa9239c176dcadc83db/hal/rtl8188e/rtl8188e_hal_init.c#L4359-L4367

[ ... ]

> +	rtw_write32(rtwdev, REG_RCR, s9082c_bitrev32(rcr));

Start and filter changes seem to overwrite REG_RCR with raw hal.rcr.
Should those writes use this encoding too?

[ ... ]

> +	.fill_txdesc_checksum	= rtw8723x_fill_txdesc_checksum,

Is the complement needed here? The reference uses plain XOR over
the 16 words on both chips.

https://github.com/Neur-alx/s9082c-linux-driver/blob/117ecc26c8c6b470cdeddfa9239c176dcadc83db/hal/rtl8188e/rtl8188e_xmit.c#L286-L301

[ ... ]

> +static const struct rtw_chip_ops s9082c_ops = {

How does the common mailbox path handle the S9082C encoding? The
reference polls bits 7 through 4 of REG_HMETFR and reverses each byte.

https://github.com/Neur-alx/s9082c-linux-driver/blob/117ecc26c8c6b470cdeddfa9239c176dcadc83db/hal/rtl8188e/rtl8188e_cmd.c#L29-L47

[ ... ]

> +	.mac_postinit		= s9082c_mac_postinit,

Does S9082C need the same encoding for runtime MAC writes? Key
installation still writes raw CAM words, and EDCA does the same.

https://github.com/Neur-alx/s9082c-linux-driver/blob/117ecc26c8c6b470cdeddfa9239c176dcadc83db/hal/hal_com.c#L2520-L2541

[ ... ]

> +const struct rtw_chip_info rtw8189e_hw_spec = {
> +	RTW8189E_HW_SPEC_BASE,

With the feature report disabled, nss and bw stay zero. That leaves
out MCS 0 through 7 and 40 MHz. I'd set both in the efuse callbacks.

Best regards,
Luka Gejak
