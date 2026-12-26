Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798316783;
	b=qB53wY9UaqNw+HkE4ZxbF5RDCbz0eEqLyj/U11q++S8KCC/pwLPkJQI9ZbECkdQh9mHC
	 gtQZ1dFm7F4zGe20TX3/zAfPGKZIHfeQ9jshI2cKw8r/01AuNxgxnZ3NhakrJKGUqcUGp
	 YnkMYZ9wSolnk/VUZCe10EK3Seh/usdjvlxVDKyU3BQLsNCyn2hq+GN7TUiIzKdXZ6uU2
	 Qa+WZ3+yekgqPLPs0T5U+FlgInlvUiFliKPDGKgDRhpRPg1qEj1H5iNKOhGOUyxG9V7RR
	 rvgt6vnbjY5RbCpc096xVUlj39SfTGUU7JEPKVbXjRGdGoiLl+SJjB9I/jF4EpDFDVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798316783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Content-Type:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=weyn8IhK3XTA0tJqXcd/ag4K4unNq3N2AFOxDE+gq9A=;
	b=JZKMZNGy78rs0fG0B/1lNftdx5b8ekKbyBxH0eEiZSDDLWeOa0rz8kvAKVOnISFPUes3
	 Rfv+xhmbZYBwDR7PtWxpp5qpd8vIpm704zjKpEoB/eCdqNX8mcv8xXYrxkCE7S31kWOlI
	 e+A95HNsVK8aQTL13g4gXlYd6vuum5gwQRW0bTB6DhGBi9PyFGR4sUFBEm3ZjZXmGHfs9
	 CnsdZgTViXcd7ye6qqWYLZEjLdTo8W5Ug9rSGX6wI0UDZLY0S/6eyp5VmsDAOODMuJUoE
	 B5xCnuxsMVy0BDka/GlJO1A/5MflZJPiZxfZVwzWw9eA7+5lU5N3K/9Uu0CxTDOoaoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zpuGwaF0;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68364606A31F
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 20:26:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68364606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zpuGwaF0
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55ca0025c1so667188066b.0
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 12:26:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798316782; x=1798921582; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=weyn8IhK3XTA0tJqXcd/ag4K4unNq3N2AFOxDE+gq9A=;
        b=zpuGwaF0cTGOQNNAOooe1b0j4Ex4DxQ1wSwioiMz0rD0qx2qayQFzRR1fXtFVfIDIy
         GHJxbCVvbJhytvoMjw+yUfoVsgjXyNG2+nDf8VMFc0DaTjVh9Nh3jv/7iywXC4NKVAih
         P13JDlhLtbHccfJa/QCRuJANWHj9/95nacnV7Zvf9NPeb3FCTwIxZnYImp9CaXAP9Yu8
         PKJWWJRfRS1k+c86koJpCKpcg7nQiV30nWwkx46M20Q8nr+Vodj2PpyjbfQ5ezd3uu43
         d8XoCebR6CUcEarEMtvZkfLR9TVDUVgSnhiiMiTEQH3ZoE/M9BybLgAgyy4zK5nh0+c/
         /scg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798316782; x=1798921582;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=weyn8IhK3XTA0tJqXcd/ag4K4unNq3N2AFOxDE+gq9A=;
        b=d8ijik9ALLA7YglXUh2LWTgLH3UbR/atWlUTGhpR2g/xjQCT221TLaYTniwIWnnjM3
         /mv4UQKRxHw6FyKJlmXQH1Q7ZKJzlcw9UyI2UUdDQrkaWQmZUavIVRgA3Wbl1IKKe0gK
         M1jSqjwHnjMuQxbl8O0KHv3psQ8cvbBx9BEmpm5MuIs3FXoF1vtK8UpE2buXxVgZ7Ejz
         UEvsTrguHiAiC0Omu1eBo4YzJwK98rpLuZyq6GEqyY1FYr2vFzoO/6t840+8YlrHL6QR
         UGBdmDym7b8N3WPBBrS2L9TMmhaDSdQciDqHyWICvw32PNMBM+slCyq1KgtW+m7cL7p9
         xF2A==
X-Gm-Message-State: AB4q+uGbqihIeX5MdQVc3SC3q+ad/kuyjU4pc7WNk6Bq4wr0Cjo1DR1r
	OWkXkVwBjgz/WFrJbrGsVC53fmWqcuHmhMxe18PjB4dWrlUP3JaUVI9oEnah8I9O8g==
X-Gm-Gg: AZFdTZfxUrZ5NhpRavM8zxqOD+Fi0EE12GWnGYL9xznPvk3Oo3rBRfaMEKVQqOdZFyo
	KpRMFF20wP7goO5cP/qsZ1wv0RxsdrGCxU4H1KDpVlOK16IaY70zckQ0AS7fFOHACHo5soSQ3Yo
	3nuIz3hI1IjaZRvkjZAO3tnYO6s0Ci17ryoX59oe3gTtP6/stND6Ty7qOotjG5S1xMEovMRfnH7
	pjx3xevU05bdqW0OIzopVf16C5gKU7Mz3xI0QQX6lsgGuwGR87+EgdSn/dePFrvAZDNZf9MFwGy
	BTLYQllj107bozJonGLDIhzted3/kHH9YYZxbqGGxuXsHR8xZh+FYbwAMfwpB4OzLtmuARfSXEk
	HqL39/OdkSIyuaYlG1bgNrLTagjrJoFcimnYXsvGDwqGLQwFlgPjdo9xzSMJgS3QSPPiQC+PIsQ
	WwX3HV1o+1AORlauwQrz9X6bHtHE6RDrbE50UUeI0s/R9p9PMZBnHtZBOOnWdtGFZebGbos8P0U
	6YATVMiGIzO4T4ZUViZSNwcrubjHNAjnepWSs4xefBmMN76NfMbUNOnySwxa6QRHltwYUhR9CPm
	vnFqRa+rAcacR61iPMX9gKUezImVTljR7NdIGXXVwwIKB2la/ehMUpeAk1V1i46X0UJVJVLp2Qg
	TZqQoKZxanPN2C2CXwtF/+JS0PZPvh4hlzJvltYB/WrFXaPGpuCXfIlU2xSSfqCdg6pGfreSHFt
	fC6JaNvYHdUtD6IJXjR0k4s5/RilUDHdytznHdkvKnqKG0lyvIrJRqlm070M+WYlayUDb/wg4IN
	1xS0lk7/hShlt/LU9rPZXTtFeH0nkG6dwsB+BWbxd0v0egwC9JNyBGKDSl/9BElsnINJ7iNyy9K
	qIyy8CemXvZXJ4W7U+Mnj2E8tEaNoR1KZdDzWn+mG9w57PRP5uK+OHwteKKYrnoAa4SgWMfqhW0
	=
X-Received: by 2002:a17:906:478c:b0:c56:b12c:c538 with SMTP id a640c23a62f3a-c59ea81a87amr965544866b.29.1798316781607;
        Sat, 26 Dec 2026 12:26:21 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c8eb6sm628778466b.22.2026.12.26.12.26.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:26:21 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 0/5] wifi: ath11k, ath12k: RX fixes, part 2
In-Reply-To: <cover.1798007841.git.julius@bairaktaris.de>
References: <cover.1798007841.git.julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:26:20 +0100
Message-ID: <20261224-04-1251956-julius@bairaktaris.de>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

On Wed, 23 Dec 2026 07:37:34 +0100, Julius Bairaktaris wrote:
> These are RX fixes for ath11k and ath12k on top of "wifi: ath11k, [...]

I withdraw this series. Too many of my patches are pending. The fixes
will come back as part of one bundle.

Julius
