Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797884441;
	b=whoHCKlzWQ4NQv2AsPl98BC4EuTQmcdN1WeNSy4sxt+dP/nGBdTmEe0HahLy5JgglEbU
	 ve+vBRWMjYChwaBBAYWroZRzaPE/o40g89JeFuM+fLQVFxk1n86vsssl4T7nGjOc+emX0
	 //QmLX11SzRG9QjUJVKZIXsiMgd5/lm8bRYeYE6tXDEYrOYyG6jDY3BABSOGC2H9Gog3x
	 p3Iii2WwXemGuChZ2bsFYR/2/BsfqFWRN+zvBWsRBvNbBWbLcuemq95WGPYyraHoRLFSG
	 SEn5wBNBenuZXcn4yuvb5iDjh3xbO3VCQC8ws7cFf/HDGNxa5ezFYGd65b+12Y5YnlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884441;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=BSqbWcgGMblA8FPPEku0FkPUR7S5tOaBu0xJVQr97WE=;
	b=4z+TB9gG44pk+NJbZVw7mT5DGnmsuMxCxIUD1gGJj54PRDsyupU3H1iC3PPk5TeO6QiY
	 g+s3PKqfNQTxrpGHtqdlqMheuKLFuZFrROxYWA40XUokrr8GNKhMyaxs08EOequNvmVCk
	 cFZWAc2wKzeJzI87IzYGsKQFezVeuhMU96D9pSjrvRUgsmVeu+uae13VRwLj7w7PA4Qzk
	 hC/KZEIGPvkb1Wiy3FVaGseMi4Kh1u6MSUF3RHm1ZItS91VhTZGenoneaNtzTcwz6ufAs
	 rf+tcv6H4SOtCLMB0bPPB+hspvbxOT1nYCFqIEtJ24SUNaAJ0gwicvL/X+lm8Wvq5Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b=npmyXzVE;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=q8HFULUP;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43908606A31A
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 20:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43908606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b=npmyXzVE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=q8HFULUP
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfhigh.stl.internal (Postfix) with ESMTP id AB0157A01CB
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 15:20:40 -0500 (EST)
Received: from stl-imap-02 ([10.204.2.93])
  by stl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 15:20:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1797884440;
	 x=1797970840; bh=BSqbWcgGMblA8FPPEku0FkPUR7S5tOaBu0xJVQr97WE=; b=
	npmyXzVEkUPOzFivdFWIa/rMOEdvul1+rw7X6jeuTtHg+7P0Cq27B9Rh88l27Qky
	3+pSvT6sfxdX6KLqc2mZ/lipShk4RRqi+CfVBrj1j4TglMcgBkrYlybEFaw11NM/
	evBRj/x5JdCPxIkgNEObeGAWCfswa59eciQW7SSDbNJBDKcg04in8v5spoqlOJl5
	DNS6213HC3jsUZ04wS0nIcAwc9wzJ/S4TSZRWgbejQPxGRpyFNytWLFyKYzhENWC
	QwQ60oKHBD+lVZIE4BIRQcab01sFaQ4IWngOWuo2+b2LKOdnz4J7WHmaMwNZR3QL
	aDe5s4n+ZN9di+4SSCNHlQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797884440; x=
	1797970840; bh=BSqbWcgGMblA8FPPEku0FkPUR7S5tOaBu0xJVQr97WE=; b=q
	8HFULUPtQjS2V29BCTeX3T1rSOW2QHvUtQ3B1BuXLhGn3oKnHeHCai7/U40ojYgD
	GeVEL+C2n4jcd9N2VdfmLDTwT72tdCwsS5GJNgrS/7sss/9do7HRZ97wDbBX8NTY
	Yb6huq9u7UAMk5fWlSKsTAPxFyzrAB23fzOc+wD+eOhIZsy5Jusr/GnNCpM0UZ+y
	iPayCgx/s+oMYjQjOwxCX9H+3ksaOAUEBHH9ZRW7D2QxKJpFILLFl2HBcf8VCKzn
	3nYmHzMo9oT2Tq4wyvraYsBL6HQ+xTHPpPqRTR+iplEJECsmxo4BrsBiYfO16kpF
	bwkLEsfIF8Nf3qFlOUt+w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797884440; d=squebb.ca;
	mf=PG1wZWFyc29uQHNxdWViYi5jYT4=;
	rt=PGxpbnV4LXdpcmVsZXNzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:FLgbYbfeShxxiUA4AE8fwAkL3bshFJ99F0iDV9wwk9iBwqy
	1APeKYBJLXgm0BaPaq3/PwkG0oWVE1rKbhEYGggVNrSN05cFB8U8TNwmBYR3wvve
	mk8XaWdRZVjS6zPIUX/cFSEmRPNCzWIOOg+Qn7haUZKZirCNql5Tt6sK/wCpU7cW
	yQF8NjqolTWtNWGWsTSAmdeGeGk+gtowTpTOVq96fIci855O+WV0oFqDNB3UTnSG
	mljNZyj8frdz3bjj4V6vlUEmyoWLxK8YR8slkP9GtEYPzm+MVGduTtVaue1WzkCD
	P8Rppq53XGdNS21xKWiyWezhfxLKpf0YLmmiKCg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ekeWcn6RWNLU4O/9Hha3G5xbGI6gesNB94cDDSqyDWk=:eitCzRYmUn4F9Q2zHuU8+UpLXyfYntbk7x2yiuJyN1Q=;
X-ME-Sender: <xms:GIopa9lm5F40F2sXM7hiVRl76LuggI_eeCTNkTJ_TSXNNvvFp3Su6w>
    <xme:GIopazqUQXXqNGnjTQxqvgrfwlBklBWbUc1YFn-lZMHFrPwjIeHoUUWsJq_T9z7LN
    WLBObieGCcZ3fScs-8QsLBKbpuf_79DmoIhaZ2FdLNyynStaNOySweu>
X-ME-Proxy-Cause: dmFkZTGde6cTVzILeNhEke5KXQTH+EhocBA/vJea1FxVD8Wa671bWglSVNtg7qkq1huT8G
    N4ntG+idlx110Sq0MNmxHRSo5Hw3bOGMEyObpJwSFsNO99tWSQ1l0zVBz19ySGN4mEm62X
    hx+lf8ljTXAJZuM9hYC57blWf8RvsUlv52U54+ZYihhhxlSHe/h7/OCfS/1FSwDkEf+xK/
    vZvfiDa9sEtkUGUV+AxNK/Cm+fsjChUzCMef2Sq6UsGLpKzKR3p+ZyzTzanuFesn+I3I0t
    3OMyt9QZXyxufh1HF3ISSG5ZaQmArOxWHntmO435YPJOPDJHwtJXBm7R2L8zBrktbfw8ic
    f0EEP/yvvV/3fbIavaB3hfqLXFHR+KgE8OqekHaGUFiu4stedTiiJ+y1MfNLtNGzO1Dl8V
    0NdFnPGOW008+CYYOL6b74Hz7nd3Dajmp5uXlxHq8TSGwvP3EPAxkE1k2VBwq5ZSApBT3R
    DwxyN2qfVfsI3p5lsyvv1l9aNNeFgPHqjyo8PgGrk8eLOoMQUl5PshuSq3N+rH6IyzIHAG
    7Z37/69UCzV7eRAv5MJw7TZlYjNKc/Y6Lu/ym/BkrBeO3OJo7cFejQX5FYXAwLVrfjbdoC
    Ts5IyNyj2FrYLAdjrCALCMLO/vbrwFxBT1YnaWxpqYjcd2mhTwU6G1ZhPE6A
X-ME-Proxy: <xmx:GIopa1xJXQH_1ZIFSOIrwgqt5ZXje5MQ6qSyC_KlhoGhnxbmvYm8NA>
    <xmx:GIopa7Rbc6anY-G7hGXx-8euWGxRpR6VFcy47L6XpBfw0jTA0ZIMXA>
    <xmx:GIopa6IsMrm-G2H3SliF9D7WeM5_NuVCK0WO3Q_h8qlpU0YIR6Ed2Q>
    <xmx:GIopa6WdQFL2iJu39sQnYzCl5T-32GFazI7eOXClZexEh-yfhUZIPQ>
    <xmx:GIopa1-TuUH0q1E0gO7x_JwB280wLg_tex0UV1hi6v09t_Mmm5vaGlMp>
Feedback-ID: ic2b14614:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 1C38D2C0008C; Mon, 21 Dec 2026 15:20:40 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: Ax_zHfSmUSJN
Date: Mon, 21 Dec 2026 15:20:19 -0500
From: "Mark Pearson" <mpearson@squebb.ca>
To: "JB Tsai" <jb.tsai@mediatek.com>, nbd@nbd.name, lorenzo@kernel.org
Cc: linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org,
 Sean.Wang@mediatek.com, Quan.Zhou@mediatek.com, Ryder.Lee@mediatek.com,
 litien.chang@mediatek.com, Charlie-cy.Wu@mediatek.com
Message-Id: <8ab63fc7-8691-43f6-ae2a-3c6ca1cbe2ea@app.fastmail.com>
In-Reply-To: <20260909055750.929102-1-jb.tsai@mediatek.com>
References: <20260909055750.929102-1-jb.tsai@mediatek.com>
Subject: Re: [PATCH] wifi: mt76: mt7928: only do CLC hw type sanity check on MT7925
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Sep 9, 2026, at 1:57 AM, JB Tsai wrote:
> From: Charlie-cy Wu <Charlie-cy.Wu@mediatek.com>
>
> mt7925_load_clc() is shared by MT7925, MT7927 and MT7928 (0x7935 is
> folded into 0x7928 in pci.c). The hw type sanity check it does on every
> CLC region is MT7925-specific twice over: the encap bits live at
> efuse offset MT_EE_HW_TYPE (0xa71) in the MT7925 layout, and only
> MT7925 CLC blobs carry that hw type in their t0/t2 header. On
> MT7927/MT7928 the driver therefore reads a byte that means nothing on
> those parts and compares it against a header field that was never
> populated, so a mismatch silently skips every CLC region and leaves
> phy->clc[] empty - no country/regd table gets installed at all.
>
> Gate both the efuse read and the two header checks on is_mt7925(), so
> MT7927/MT7928 accept the CLC regions from their own firmware as-is.
> No functional change for MT7925: PCIe still reads 0xa71 and filters by
> encap type, USB still runs with hw_encap = 0 as before.
>
> Fixes: 356b39285559 ("wifi: mt76: connac3: refactor CLC header type 
> validation logic")
>
> Signed-off-by: Charlie-cy Wu <Charlie-cy.Wu@mediatek.com>
> ---
>  .../net/wireless/mediatek/mt76/mt7925/mcu.c    | 18 ++++++++++--------
>  1 file changed, 10 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c 
> b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
> index bd63789ab8f7..bf2cb6172cc8 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
> @@ -855,7 +855,7 @@ static int mt7925_load_clc(struct mt792x_dev *dev, 
> const char *fw_name)
>  	if (!mt7925_regd_clc_supported(dev))
>  		return 0;
> 
> -	if (mt76_is_mmio(&dev->mt76)) {
> +	if (is_mt7925(&dev->mt76) && mt76_is_mmio(&dev->mt76)) {
>  		ret = mt7925_mcu_read_eeprom(dev, MT_EE_HW_TYPE, &hw_encap);
>  		if (ret)
>  			return ret;
> @@ -906,14 +906,16 @@ static int mt7925_load_clc(struct mt792x_dev 
> *dev, const char *fw_name)
>  		if (phy->clc[clc->idx])
>  			continue;
> 
> -		/* header content sanity */
> -		if ((clc->idx == MT792x_CLC_BE_CTRL || clc->idx == MT792x_CLC_REGD) &&
> -		    u8_get_bits(clc->t2.type, MT_EE_HW_TYPE_ENCAP) != hw_encap)
> -			continue;
> +		/* header content sanity, only MT7925 encodes hw type in CLC */
> +		if (is_mt7925(&dev->mt76)) {
> +			if ((clc->idx == MT792x_CLC_BE_CTRL || clc->idx == MT792x_CLC_REGD) &&
> +			    u8_get_bits(clc->t2.type, MT_EE_HW_TYPE_ENCAP) != hw_encap)
> +				continue;
> 
> -		if (clc->idx != MT792x_CLC_BE_CTRL && clc->idx != MT792x_CLC_REGD &&
> -		    u8_get_bits(clc->t0.type, MT_EE_HW_TYPE_ENCAP) != hw_encap)
> -			continue;
> +			if (clc->idx != MT792x_CLC_BE_CTRL && clc->idx != MT792x_CLC_REGD &&
> +			    u8_get_bits(clc->t0.type, MT_EE_HW_TYPE_ENCAP) != hw_encap)
> +				continue;
> +		}
> 
>  		phy->clc[clc->idx] = devm_kmemdup(mdev->dev, clc,
>  						  le32_to_cpu(clc->len),

Confirmed that this is needed to allow the MT9728 Wifi device on my Lenovo Thinkpad T14 AMD G8 to work correctly.

Tested-by: Mark Pearson <mpearson-lenovo@squebb.ca>

Mark
