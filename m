Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797314393;
	b=1/fsmCndRkYWKcAUfHxKq8rWDVhupEHuXO9ORihsEppnTasika/NIQ3m6jGQM++ITpen
	 5EDYekQxWwavQh6ExjqQFSz0yigP6YrubhS3JDuJkfTk3aKxjYYBTQnJWfK0W4ChFrD3/
	 31D8K7vs5qPK2wB5BmoSwxLa048ZbBJnr0YQbdfBkagl0VObCmG5zewUxx0PCTtxEL22n
	 L7y2biLXklLqyp9FkytJLlgmmUv6/P1jfy2/hL9gKNM2lW4LVbmEfnX+Or84h8dhhXyU6
	 OUP5/PcHpSiRnZagmnxomBP6DfgGeVUaa70sgpqdJLEYuwnFrb/1kq8dDazwxpXqbvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797314393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TtdbR4qFODsfXeXlFHCh13LOcm9tltZYrdg5wt7S4BU=;
	b=PGyhAbOExDSuJNOMy//0Jy0Zpj6BwbabLztdKd3ajoS9CQq1smU2j97TLj5tLdBViMhh
	 SWwiGN97W5VhXyhBL9t2vt0QCJ8Ts8HqRxeoXf4YImyolPJVTSYLAjzlNEtjAZ8WfehNw
	 fm84xp4sqZX0rTOd2nD81DkZHjm0y+UZzOX2jVvxK+e512O2ydGHcSK8gxVQIqHy66VKq
	 OqfNp/9/lyOHY2Y6lZwx/2jxZVqIGmeR8XjWlGg9dNoWY5s37rNaJMsds/8pf6aDy2IqG
	 peLN+gOn1xBiTUSCd9E9TDKGGTV8GdSl7fWJVi2pJDn66J2cTjgu5yf2nTrQlFqarCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morsemicro.com;
	spf=pass smtp.mailfrom=morsemicro.com;
	dkim=pass header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BVk3CFPz;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 645B0606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 05:59:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 645B0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BVk3CFPz
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a456f1491so383372eec.1
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 21:59:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=morsemicro-com.20260707.gappssmtp.com; s=20260707; t=1797314392; x=1797919192; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TtdbR4qFODsfXeXlFHCh13LOcm9tltZYrdg5wt7S4BU=;
        b=BVk3CFPzPWxiDR2Rb2wxjPm++oVRxb65euUAblWpGUflzA9mkonrY7u4G7d82BPM2K
         NQENApkv6/4QxDIL3P6Mcm4jEsjSdPSEaMFG4wTEJdlmqlIHCcxADRnuxp3XLi552hbS
         wshQrOtUJDXKpAJ+i2CCSRqN7q6oQ0nTv/Am8XuswU19XzhM9TaE3sMWngGc+SW9SKAT
         LP7IR0vwv3qpe85ljse2gWjHx1+t09QKUzkV9gO1WldD2eR7XOiYKjjD9H+aXd1B1qvk
         oQJxtQr4NDIs0+y7mEp1IW4htOBH3/YASkTe4Tng5yypS788kA35jfjt8DdSUDLtSizN
         +3tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797314392; x=1797919192;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TtdbR4qFODsfXeXlFHCh13LOcm9tltZYrdg5wt7S4BU=;
        b=Qsr1SLeFxhE670wzUT8HET1s1pSFFSfnKgACiy+3v+gTYjY27rrWG/erGdrIHUTQSp
         xOI3pOVVe9oVXqTOaoeFfhbeR8AyJAhQr7GH8DwDzSej/ruLkYPqVyBL36fEu7o4Uig3
         Qj4nDUguLbjpBbwzLg8qx2Yol8ZR5LAepp62m/CIqHt/iq2RBBtKPbN3keyP1Z7apikj
         b/ic7OjF887wV5g3L2WOHLSJI155UyJNS5jA8YiBu1IlqLvo8Y2d3CVdiTEJJKkKaEx0
         waVpbYr46j6ZTIB7x9I6VuD34AOOBwSyD50X7y1uLLlyBuX+GEvpZwSlu+6KEncHq/1p
         VAow==
X-Forwarded-Encrypted: i=1; AL+hErF12ZhifrzH1tJAVk8pwJu+ECMkDTnXHVJfB4Sam5olmSv3Dm1AeYLUVQ+Y5P6gE5FKrV1rOzME03DBao5ptw==@vger.kernel.org
X-Gm-Message-State: AB4q+uErEFhGXN7CovphdHZGKjHTA+CG36wdwnGvYSnSpfvhq7T3VJ1O
	k151hgR2No78LY40hTsMWdQ7eSGh1wnym8hcNSOg4KN8SIfEeKQ2yDxxxSSHTndp1zaW+XH8ZQo
	oeQU9xAM=
X-Gm-Gg: AZFdTZcR/dfuuvx9djKWfpGtL/MZ6TS5crpthwVv7yb02DBPHwRGCFuvsiKYPjUKOWq
	tqIJvl6a0X0XEsS+fUcNKpbFGN5g3XW3oDSpJKCZp9i/HSIl8YF7nJTQsoMQNe4mbD8DaZN9jKS
	y4TtzmWBXuH9f7FbUftA8GAYQopJXoOtQsIyi9M19oWW5gwjKEAFEUhiQtwk13A/bZmU3JcSN2G
	0rcFkjUS31OtmDuy+0bw5NzPJHl3HTHjAlcO36eREgSouAXEZYsvshrTzdmbT4FVjBHH4nVTg+R
	+VLatX/OlvwAC4OAevXVp5nAreh6MiDJ4Bfv/njEd67nRh6jbqYcYPSUs37o7XjlfamOYbejFdn
	pNpaA01yUDqAcJQLVR3I06Oxw7G8fGrKNwi9ja2AU87eHlN9RvkGYs09AJPzd9gLTRG1FTO4989
	RYwMfFaTMLj/HXFwE9cY1kYVRpvs78bMBcpgo+5IfLfFsF0ficei2/7NWXBsUcn1Fqhr3cCFn0/
	badvMj3WYOTtQUC+E2ra30YO3BHXKg2ixD76PU8mGha34DByAaXLaGuCL2/bYjkpeV4ilLKwOwP
	gjK5LP5JLOsackvAddspiHc6D4cOPo7KyyeK2YgBAV3hFOzy8R54NxPYQ+U1QZJixSbm
X-Received: by 2002:a05:7300:434c:b0:386:a554:1074 with SMTP id 5a478bee46e88-38a40b11b3bmr1421066eec.25.1797314392366;
        Mon, 14 Dec 2026 21:59:52 -0800 (PST)
Received: from localhost ([60.227.218.91])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm2016183c88.2.2026.12.14.21.59.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:59:52 -0800 (PST)
Date: Tue, 15 Dec 2026 16:59:48 +1100
From: Lachlan Hodges <lachlan.hodges@morsemicro.com>
To: Ziheng Wei <zihengw03@163.com>
Cc: Dan Callaghan <dan.callaghan@morsemicro.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Arien Judge <arien.judge@morsemicro.com>, 
	linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] wifi: mm81x: fix multicast filter count truncation
 and allocation overflow
Message-ID: <b74nn45ognuit5sczufuvme3awd7wzcuq6fzpcef4wi2sw53bs@uvtanfhqhenc>
References: <20261214044023.209167-1-zihengw03@163.com>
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
In-Reply-To: <20261214044023.209167-1-zihengw03@163.com>

> +	if (addr_count < 0 || addr_count > MCAST_FILTER_COUNT_MAX) {

Can addr_count be negative? Its just the mcast address list count...
Why would it be < 0 when we receive it?

> +		dev_warn(mors->dev,
> +			 "Multicast filtering disabled - too many groups (%d) > %d",
> +			 addr_count, MCAST_FILTER_COUNT_MAX);
> +		filter = kzalloc_obj(*filter, GFP_ATOMIC);
> +		if (!filter)
> +			return 0;
> +		filter->count = 0;

nit: don't need to set filter->count after a kzalloc

> +		return (u64)(unsigned long)filter;
> +	}
>  
> +	len = struct_size(filter, addr_list, addr_count);
>  	filter = kzalloc(len, GFP_ATOMIC);
>  	if (!filter)
>  		return 0;

Is there a way we can combine these allocs and then only init if we
have an address count > 0 ? Im sure we can merge these into one.

lachlan
