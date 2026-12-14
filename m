Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797207177;
	b=vrRAjx1zE1bUfrnbGRWobih8duBeSXvT3IdG/v38Ej0D6ff+DWJS1t706fVTkZWJ1s64
	 DiWEjRxe8NQrVsnO3vBw4jE7yB9HszFVWmtJxJfztXjHRpA31k7KdLQe2VYYDVknGVlDT
	 PasuOyGeTF0MeLG4Cq7ZgVfRwv7Ca1vgLbo98IoftIDqS+bNPappEaGWKHF/68aHpEDZS
	 IrpaF5v0tW4Ca9knu73GPpJZZ8/pnjMVXmogD7SRY3PIq5eAbys8wqoswrvUFRYY2ezPR
	 0N5EjZ/xW5f7/VuJFuJ6xc2zrcmTEAyprn16fSliJfJeMJ1rq/10SbzhILP3YOPvw5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797207177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=8WCHsXApTFsX0uJr5Awqg8j2bbumRR4RuSR3FLPoo8s=;
	b=fwjkph2h8Visj2QjC8zoIstpm+FLTWOSXIo4vbQDMyX3rBwu5kDJUzwkl+6OTagyhe5L
	 a0diLChmoI+6uCBpzZDZaDrjde1juOFb5bsw++rn4fYPZA4wGqov/KOoJw3j2nklDVED7
	 7bevlQr+kPsmVJR2KHYVNkUAeo4eDWPldtTA2M5AUlLpm+Ttgk6HW2FCZrDuWEFCFme6a
	 nARnXrTzf7HpY6IS5vIUlkaAcU6yo1JzXrBUX/ivgH6MrhtwSQOAvU1tHpyiqm4QxECvA
	 AzB+aYqEyJ2BgcBjTktDRkum8707dE6V8/BddJFS8+lqx0v2MFDODnKY5pd2B2llSSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morsemicro.com;
	spf=pass smtp.mailfrom=morsemicro.com;
	dkim=pass header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fwCo3O9K;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44BAC606A31D
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 00:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44BAC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fwCo3O9K
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-389abda70cbso3616535eec.0
        for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 16:12:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=morsemicro-com.20260707.gappssmtp.com; s=20260707; t=1797207176; x=1797811976; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8WCHsXApTFsX0uJr5Awqg8j2bbumRR4RuSR3FLPoo8s=;
        b=fwCo3O9K9QkNelwHJVfCLeZj/V1uIh8ZcMnF1WkhomTMEkk7uUD7+FERvFPgoirdNO
         DRLvxwgnqvP9K3iKrJkp6m/gknJgYwvIuFpt05JYTVLiRB4Op9vqag/5ZhSRodj0P6kv
         ysWZyRpo5EXx9zLNdofPJwt7mxQ++nLCGglCv34HSDmA/4yefnLWdTtqJ4rUB/k6vGkB
         xVS8ZVtlpGUjvZP/gu5EXCwg+Ii8SAW2Mvxd68ar0b2zyhVzEJxf+rSQR5Pry1NHSppz
         fj8gLxwREKQUEf9OeVJcdj/zmLwW1h1SB+pilZp9ofFN9F56l6F48ZEaVAQ3cYvsYNaF
         3QBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797207176; x=1797811976;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8WCHsXApTFsX0uJr5Awqg8j2bbumRR4RuSR3FLPoo8s=;
        b=vxjL6y7DEejNvpglVxfpD3Ay2x0dduMV6z91lsUwXQBfIQd0pYdbRekZ0F+hcM+grP
         +5BAGUzH85FHxV43GrhWGCsQHMdqlm9w4XGpQDEXwy8+6U6AC6abVLMiOnjRXglZcQQ8
         Nq47Z60TdK8GhdQtYEZwU9bXFvMGYz2d4ZEN05bgYGHyuMEPP3xAyCey0m7Z+kemLjvE
         p5snoyCMyAQIW+s09gNoIwXTULEPfYNUPORvVbrXDTNuw2sBq3jxLlp2SJgkJZqmDIgo
         5WSQ3rx3e5d7UCCzXYj7wijReohvjgurEHwzbLUyZaisWotUKwhhrKr5HLowsrDut8Bq
         729A==
X-Forwarded-Encrypted: i=1; AL+hErHOMp8Vut5hggZOKB+iO+AUVIEl0I7j6E0Hj+CFouDFrkqtDY3Fo51KAFjBOnICk0Ifqn4LmmqK8N/5RZm7KQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGplSF4cfPhyE1hIqJGFaWckRiltN6VFEcP0p+dtLMTGLBP+z5q
	OPRgFZ+jJgH2I8ijx+0rgry/CIpLk6Cw2eloEUkL8MqDA5deU7XiGnpM+2LlfD9iEl0=
X-Gm-Gg: AZFdTZdF+CkZVAFs0Ynx3VjJAaOFkiE868myVsY70/wmUMSPSIF0l0V4PaIBC8dFubA
	OLXx0oTfkOMIBXWEtiCJ0chJZfaS2fpMhqkOygFjaFu3GToltCiidakvSEnva+QTNupQM01GtBz
	bQxVkrZpT3gzxbR+wLTUP4EIyCIur/ruGfkMubquPJxoqXtWXJxXy0SFkpwOqJb3J41ZVoe5ZCh
	4T71OzCjmipSIJuvipoCk8PlDNK8xhd4AZJlJxUCZPJ6HpGbFy/FNNIRiom6DJ2iiwLq5IZnUfm
	8gYpQgtxmINwRkQENHUP4QvbTAtivOxwHOs1LjPwH0VXC0rz0RZG306f6ta3IHUV+mGfODIQSYp
	o7D9SGnDttakbKRvIGzxmShimrCG5iCddb5TVVf5nVQJ+4I9tFAQ/isPC4FIgp0CE1wM5UxyoJe
	Cqx7iKhuIfTamED3hewVTJbFVIcZZA0I04M64CGdo+joP4W4R6grFm0xF8QSTXSyJt0Rd26ZuYI
	e/9FCLPqlNBXdVuRDIJzq1FiO2mgceJSzfPGTAQaCBcOYwJ0dM96Kuq9lB+v9ydrFKZSd1b6ry+
	16zXxp4BBExTYht/DMCdVoaz7S9uL5cU70sWLYoPYx3jR8uxw9LQY2VE30sNW304ipL+vg==
X-Received: by 2002:a05:7300:80c7:b0:382:c1cf:163b with SMTP id 5a478bee46e88-389f641ba15mr5995383eec.32.1797207176306;
        Sun, 13 Dec 2026 16:12:56 -0800 (PST)
Received: from localhost ([60.227.218.91])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7d6sm21384584eec.5.2026.12.13.16.12.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 16:12:55 -0800 (PST)
Date: Mon, 14 Dec 2026 11:12:53 +1100
From: Lachlan Hodges <lachlan.hodges@morsemicro.com>
To: Ziheng Wei <zihengw03@163.com>
Cc: Dan Callaghan <dan.callaghan@morsemicro.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Arien Judge <arien.judge@morsemicro.com>, 
	linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] wifi: mm81x: fix multicast filter count truncation and
 allocation overflow
Message-ID: <stfy5i2rshw7qujw2xn4qiaipf3lnxyzuflndtppqmezjyvtrn@3bvmhwin6svz>
References: <20261130103245.1383760-1-zihengw03@163.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130103245.1383760-1-zihengw03@163.com>

> Found by LLM-assisted static analysis. Compile-tested on x86_64 with
> CONFIG_MM81X=m; no hardware test.

Could remove this from commit message, though could probably keep the
"compile tested only" part.

> @@ -1615,26 +1617,29 @@ static u64 mm81x_mac_ops_prepare_multicast(struct ieee80211_hw *hw,
>  	struct mm81x *mors = hw->priv;
>  	struct mm81x_mcast_filter *filter;
>  	struct netdev_hw_addr *addr;
> -	u16 addr_count = netdev_hw_addr_list_count(mc_list);
> -	u16 len = sizeof(*filter) + addr_count * sizeof(filter->addr_list[0]);
> +	int addr_count = netdev_hw_addr_list_count(mc_list);
> +	size_t len;

I know it was already wrong, but I've been trying to ensure any new
changes use reverse xmas tree ordering, so could you please fix that
up for this function.

change itself is fine.

lachlan
