Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797884308;
	b=DkIEwkD23aZUJqYsFKSeI2Nq7KxBtpqYhEySsdReN/EpgwwSuKh50FOxsGq53++4+xaP
	 OyucSwttcs3VHdEvYfSKVZUc8HCwiWvYazHwCKpHw0afSBDbkK8ZJN4JuLZ9zuHhB76pX
	 ORB7/XC6XLr7/2rHZ/X9mr/182YXUliG85ZvA1L3Db8cdju20ld6vN99HFx3EnDUzRbQD
	 W+Il3x7tci+NJ3QqTnaFSVVxHgK7QmPD0U3tVrgHYYyeTBxG92sKcVR7Cb+EEixLpyMEN
	 U2CLhIk3YNV7hvDB3VOj/ehljnK1BJtzEN8yP7dDek7meBN48EIofUPpPL/InID5Wdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884308;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=u0xyRByOTlrUJCHKZ1g9Wb6r8zwFgLgkkjnA6qU98Bo=;
	b=5kZT7aAgVki4Gf5P7AS37+OiGWPteH5TJrZD+5zMtdxnA35LrPsZbG3XY+b2cA+22WDV
	 peDr1ruqtobYjKtYWzJwL09kuj0A9uV/tGjnjcDbMHCQ38JxE5pTFteYNK4aY/ykVnQMt
	 TtR7h/9bkS+uuU2/3fBfwmDdpFoWQxM2wIbKvB/r8AEhXrE2VfN7v5caekBztoVI9/7OK
	 vz2ai3bMzZw9gJD57GBhm/sic6AL4z3spERV9l/0SGW/HJegFUFDsvcN8JANlaUl1mF+r
	 CvEymIKGvptVS7DGayolODwEy1wLtmmbwxIxlFG5W/2ZtVvyG6ENC0IWU+j1nBx18CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b=EcyJgOi2;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FLtvNcxx;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F9E8606A31A
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 20:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F9E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b=EcyJgOi2;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FLtvNcxx
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfout.stl.internal (Postfix) with ESMTP id 5070C1D001B6
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 15:18:26 -0500 (EST)
Received: from stl-imap-02 ([10.204.2.93])
  by stl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 15:18:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1797884306;
	 x=1797970706; bh=u0xyRByOTlrUJCHKZ1g9Wb6r8zwFgLgkkjnA6qU98Bo=; b=
	EcyJgOi2XRt5zY+jIkDkrNxR6+zHdmAZifj7QbOVISz1BQjRKUVnVMqKebqbtUDK
	C8T1Mpbzg4spZZtsD6tDiEWcvOrIM9WW8S17EYN0h+JQLXyeh6C5sQ3Cdg98d/Hi
	Qn8pMCa/oeSL+vtdTVM5zes7AL7YpW876Pubh1gDSkWA2rrEdRKNRU94YZI4hW5b
	4QEHcWRNmXHarVNvWDphQ1Rub3HT9xiPF96p2ba9Ld4T9AehInnx96CazFbjDbjz
	4CtFRLjskJDBofG2fmYHA6zkNq7xP9F1Ft4jVGoZEY8c3DFDQ5aqEDSx9EyOmgii
	U7pOLPxFz0hWR6VTuGlHXQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797884306; x=
	1797970706; bh=u0xyRByOTlrUJCHKZ1g9Wb6r8zwFgLgkkjnA6qU98Bo=; b=F
	LtvNcxxI9G3EMjtSqx2/PpSzntum6GoxWvCVNLXEtV5XM3tv+mKhGF0Kvdm2jquS
	+LCnfNGWwn1HCCBldgSELHFsGWx/o2+POgjc+QqQ8XHgjyOSGQN4eAwO4PBNTnfu
	kFZzb4A4wcV97rmeFeAbc2Wbr7f3Kxpuoz0RE6bOWo822fo5Wu6PgWa++SL5SbUC
	4XL73XwZNd2fNdVlfcRsDfRQIACrjT4q/ULCU9tCnkABwYFLK5OpiE7QlYFzfbmE
	jtnrPgvhqvH20wIKgQl2eUYoKE22ocTQ0myQsaoTJtAA/CP9b15jDVcTBKdF57gJ
	t/oVdc/oyDpiraGDIQU1A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797884306; d=squebb.ca;
	mf=PG1wZWFyc29uQHNxdWViYi5jYT4=;
	rt=PGxpbnV4LXdpcmVsZXNzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:OCTXX67FXDAzVNKq8puZcmlU7cfKdS0LibAAX70mBh4BFSx
	oOdnkcy1x+xz+9Olj6SF+m0dqjAZsQCFHroWnvxYY4cXrrMeXlpSXcGpbr2WleLo
	/dTudZSBA7Z8g83qngflPrz3Ng/5qqHgbfPhsq1xeeDt+bqf2b/YzuzPt9dfQkGW
	rWD0LIlzxmyqUmuDTgo2Nfy+pkWPYgylPLbO2iFFm4u9IEZBzf8h1vBK2JsJ5H1p
	xFAiLskXzBjA3OLQlnQm0FpRWI0J6F9ubDSMF54Is+y11tlWyZESQXJTwVRBOkAo
	hUmVIg4VhZoj748K910wokyOBMAy/QFcnKEPqUA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:8gTZNPeW0k/UFBXHOEiLzcs67BCkXB/BUVd3cU7IngI=:ZO8/ECZ1OU80p/idUoWRobz6GJg5hJEvY5y8DdxGfOQ=;
X-ME-Sender: <xms:kYkpa6EW1VdnClO2OrhgHYMRlCkwDtWbUJ2163Xz0g0IAKoYm3ajGg>
    <xme:kYkpa2IcCi4dF88M2LcDwBOQmvnDb2zpaZPheNkivcj2fHlClOA5D6WW1CnTLAJnB
    456uDjsTw23WC3B2FTsEzXed6gkKPU_DTupvHawNlrr8z1O_TbUMKRk>
X-ME-Proxy-Cause: dmFkZTGJkOY1WQof6AgC3lPWKWCG/hZdcQADWR/cX9d9LAj61qBsN86fGEDBhDK1IGi1r1
    J1qZSlNPgJuMN1ZITtZov1OuxWdZZWTgpX45IsBZ5tg6TFqTfxDBLa3G/4cEBgw4l7cZpx
    U/bMVWeTDcCFRfV0SbaZ5VQzOQgKGo4vgN/6kQ2JzHOdHPkw/qBPdoo0fIh6Va7rj13WlE
    7myQXvDYMXFNos8jHPkLwoom+vRxTPwrfwNwcpZOf8nGcJcyJK88Ocv4uJ4Th+hbMB5kA4
    K4ShzA9We9ucYbI164NyIjdIXk3Q/VxfSmR8UAFH7tX6fVOlZ5rPr9r2TF/AyWGqPrANRw
    WHrrvOcgPQmtNSOxm4BiLhF8Tn3NKAe8O0b9IUvnYpgR0aYd4cF7FsY3TORpc4M2NiS7/j
    97NqJeIKTIGACdbM8HACJGY1mdDny8tTHAhmGbhUyCD02UMM5yAL61L3Z+2AM8KQcjw/j0
    yCoKJJZZmXIebxYODgLkl3qBzymI3wHynHBjJ68JiFRWmpNqZD2jjDUJ10c2G0Wdplq0Mj
    27RR0o77ZhDwYy450Fow8hxC0jVnRQwaKO/LPLjjOF3w6gHIp+7njqJUhJtvBGp1b425Sr
    8lTz8h3hlfvPG9XdXSDvhrVbWgkGSBZOhMZU7Yvfz9rILpBiL+DXkxRWbnsg
X-ME-Proxy: <xmx:kYkpa2R6d5xAjWmsZZuQ9cOyIMSGtK6edkJZZsUbDOeskDN3p-QdOQ>
    <xmx:kYkpaxxsB1x-RJpeDgKLTnCd44SrlKQuDURTKbrgBJxGBJhgsz5Fzw>
    <xmx:kYkpa-qY2l8vb2AUbCM832A739vO8dggKaasA8fkZyUrWVkQ630vVg>
    <xmx:kYkpa01on9uyt0qr6Gm34DGRwxZGsB3ofkeSPQQ7RnGejor1pQp1lw>
    <xmx:kokpa1LWrkhtpspWn1Pb6dEdJmi8GZpIjgQSSIDWk9hXL8PLuQLzI1lT>
Feedback-ID: ic2b14614:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 6B17A2C0008C; Mon, 21 Dec 2026 15:18:25 -0500 (EST)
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
X-ThreadId: A_352I6r8Nso
Date: Mon, 21 Dec 2026 15:18:05 -0500
From: "Mark Pearson" <mpearson@squebb.ca>
To: "JB Tsai" <jb.tsai@mediatek.com>, nbd@nbd.name, lorenzo@kernel.org
Cc: linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org,
 Sean.Wang@mediatek.com, Quan.Zhou@mediatek.com, Ryder.Lee@mediatek.com,
 litien.chang@mediatek.com, Charlie-cy.Wu@mediatek.com
Message-Id: <0a2a4caa-78dd-4fcd-9f61-d3fb0929445d@app.fastmail.com>
In-Reply-To: <20260724085124.3156143-1-jb.tsai@mediatek.com>
References: <20260724085124.3156143-1-jb.tsai@mediatek.com>
Subject: Re: [PATCH] wifi: mt76: connac3: refactor CLC header type validation logic
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Jul 24, 2026, at 4:51 AM, JB Tsai wrote:
> From: Charlie-cy Wu <Charlie-cy.Wu@mediatek.com>
>
> Separate the hardware encapsulation type validation into two distinct
> checks based on CLC index type. For BE_CTRL and REGD indices, validate
> against the t2 header type, while other indices should validate against
> the t0 header type. This ensures proper CLC filtering for different
> calibration data structures.
>
> Fixes: 4ce639ea518f ("wifi: mt76: mt7925: add regulatory wiphy self 
> manager support")
> Signed-off-by: Charlie-cy Wu <Charlie-cy.Wu@mediatek.com>
> ---
>  drivers/net/wireless/mediatek/mt76/mt7925/mcu.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c 
> b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
> index a12b939b6123..37502d8a0e7d 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
> @@ -899,8 +899,11 @@ static int mt7925_load_clc(struct mt792x_dev *dev, 
> const char *fw_name)
>  			continue;
> 
>  		/* header content sanity */
> -		if ((clc->idx == MT792x_CLC_BE_CTRL &&
> -		     u8_get_bits(clc->t2.type, MT_EE_HW_TYPE_ENCAP) != hw_encap) ||
> +		if ((clc->idx == MT792x_CLC_BE_CTRL || clc->idx == MT792x_CLC_REGD) &&
> +		    u8_get_bits(clc->t2.type, MT_EE_HW_TYPE_ENCAP) != hw_encap)
> +			continue;
> +
> +		if (clc->idx != MT792x_CLC_BE_CTRL && clc->idx != MT792x_CLC_REGD &&
>  		    u8_get_bits(clc->t0.type, MT_EE_HW_TYPE_ENCAP) != hw_encap)
>  			continue;

Thanks for working on this.

Confirmed that this (along with 4 other patches) allows the MT9728 Wifi device on my Lenovo Thinkpad T14 AMD G8 to work correctly.
I tested using the 7.4-rc release from Linus's tree so did have to manually merge the patch (very minor). I assume it works on the wifi maintainer tree but didn't test that.

Maintainer: As this impacts users on real HW my understanding, from recent discussion with Greg KH on the USB list, is that we can tag these kind of fixes for stable and prioritise them getting included. Is that OK on this subtree? https://lore.kernel.org/linux-usb/2026112856-throwing-strongbox-478e@gregkh/

I'll send in my tested-by tag for the other commits needed, but for reference they are:

https://patchwork.kernel.org/project/linux-wireless/patch/20260724085124.3156143-1-jb.tsai@mediatek.com/ (this patch)
https://patchwork.kernel.org/project/linux-wireless/patch/20260909055750.929102-1-jb.tsai@mediatek.com/
https://patchwork.kernel.org/project/linux-wireless/patch/20260804062507.643024-1-jb.tsai@mediatek.com/
https://patchwork.kernel.org/project/linux-wireless/patch/20260804062403.642593-1-jb.tsai@mediatek.com/
https://patchwork.kernel.org/project/linux-wireless/patch/20260804062403.642593-2-jb.tsai@mediatek.com/

Tested-by: Mark Pearson <mpearson-lenovo@squebb.ca>

Mark
