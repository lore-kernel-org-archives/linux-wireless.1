Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188406;
	b=qwupSEvgouEm3isIUijKBQDtetGCmok4rMaYT0KdZEOFleXaj9tJzKEMfL0PhdZMmj9V
	 2GcyQx7N0CSOSY61G7E6bqhKX+qi5d6o0pjx89LNkeUv8YMOL2aSMMtxhRVqHdUYE2bhu
	 V01EMO3Hq/kfvABgRHNy5GQAALk2tvj+WXx+gz7btN1xkYqR+NxfTI7vwEtCwUhRgV28x
	 2hTIX2uRJg0inNei4JJr3uhSLaTpsvjpjNMnk6k+/IjXEKmBFW/bocvoi/BKmOmP9+jy8
	 y1kY7S7m7CMGUpocCF0OIIpgK24VMLZFTG3eL/O4IWIP0AjjkH0S014F7Cxdc/pKb2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188406;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=7+zqRHgF+uladp2VkHjUCjJReJ0y+7CN537CqXJxZ40=;
	b=qi2s+nMH8/+7H+iPKpfwqo9dAl/mgwASE2BPmxa7J0N8x63VUFbP90XzqCLHFF6XlA85
	 ip9uC/RleGMCdMPLJZWbneIUvL9ezn8UZhOWFtSe/lmKdjzefBvDkSTduBrkO4p0gUIK8
	 K8urCupuAqDAM55VOyCb9lOKhuMclgoMPGsjxXDfOGh2h2PdyIbT/V6hMtGoM5uQpl0ad
	 yN8s8uE04qaytebj/gR4A0nLpPcNYF9QCVRz+ilQoAbsh9xWkpMm+83P4yq3nxDdkCLNi
	 ytJ5k9G2ahyqtX2VfoMl6b1usXy9DJDUL1jXBMZ0iC6L/aTm4wcCE+hP05SVrSY4s8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=J+j8FTxu;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96A4606A31D
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 19:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E96A4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=J+j8FTxu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=7+zqRHgF+uladp2VkHjUCjJReJ0y+7CN537CqXJxZ40=; b=J+j8FTxuEWMDzU/OyjDJU/1NwH
	m44Mq8HiLikY9g/NzezlxhokzlguCLEQgTardkjbUtDB8G8DJe/+xfzyElxmL6MBq/e2sZzUHBZWo
	1yywu4Z6XXtsyXu3ZKfEJf73LPHUfSAeajR4/AEC6eBDVhoWGI2Us6MIjrvxw2jR2N7E=;
Received: from p54a43f01.dip0.t-ipconnect.de ([84.164.63.1] helo=nf.local)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xconc-0036Rz-2x;
	Sun, 13 Dec 2026 19:59:56 +0100
Message-ID: <d7e6e640-d352-4781-987e-45e124d32b29@nbd.name>
Date: Sun, 13 Dec 2026 19:59:56 +0100
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] wifi: mt76: cancel CSA timer and work on interface
 removal
To: JB Tsai <jb.tsai@mediatek.com>, lorenzo@kernel.org
Cc: linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org,
 Sean.Wang@mediatek.com, Evan-ym.Li@mediatek.com
References: <20261211004645.2080614-1-jb.tsai@mediatek.com>
Content-Language: en-US
From: Felix Fietkau <nbd@nbd.name>
Autocrypt: addr=nbd@nbd.name; keydata=
 xsDiBEah5CcRBADIY7pu4LIv3jBlyQ/2u87iIZGe6f0f8pyB4UjzfJNXhJb8JylYYRzIOSxh
 ExKsdLCnJqsG1PY1mqTtoG8sONpwsHr2oJ4itjcGHfn5NJSUGTbtbbxLro13tHkGFCoCr4Z5
 Pv+XRgiANSpYlIigiMbOkide6wbggQK32tC20QxUIwCg4k6dtV/4kwEeiOUfErq00TVqIiEE
 AKcUi4taOuh/PQWx/Ujjl/P1LfJXqLKRPa8PwD4j2yjoc9l+7LptSxJThL9KSu6gtXQjcoR2
 vCK0OeYJhgO4kYMI78h1TSaxmtImEAnjFPYJYVsxrhay92jisYc7z5R/76AaELfF6RCjjGeP
 wdalulG+erWju710Bif7E1yjYVWeA/9Wd1lsOmx6uwwYgNqoFtcAunDaMKi9xVQW18FsUusM
 TdRvTZLBpoUAy+MajAL+R73TwLq3LnKpIcCwftyQXK5pEDKq57OhxJVv1Q8XkA9Dn1SBOjNB
 l25vJDFAT9ntp9THeDD2fv15yk4EKpWhu4H00/YX8KkhFsrtUs69+vZQwc0cRmVsaXggRmll
 dGthdSA8bmJkQG5iZC5uYW1lPsJgBBMRAgAgBQJGoeQnAhsjBgsJCAcDAgQVAggDBBYCAwEC
 HgECF4AACgkQ130UHQKnbvXsvgCgjsAIIOsY7xZ8VcSm7NABpi91yTMAniMMmH7FRenEAYMa
 VrwYTIThkTlQzsFNBEah5FQQCACMIep/hTzgPZ9HbCTKm9xN4bZX0JjrqjFem1Nxf3MBM5vN
 CYGBn8F4sGIzPmLhl4xFeq3k5irVg/YvxSDbQN6NJv8o+tP6zsMeWX2JjtV0P4aDIN1pK2/w
 VxcicArw0VYdv2ZCarccFBgH2a6GjswqlCqVM3gNIMI8ikzenKcso8YErGGiKYeMEZLwHaxE
 Y7mTPuOTrWL8uWWRL5mVjhZEVvDez6em/OYvzBwbkhImrryF29e3Po2cfY2n7EKjjr3/141K
 DHBBdgXlPNfDwROnA5ugjjEBjwkwBQqPpDA7AYPvpHh5vLbZnVGu5CwG7NAsrb2isRmjYoqk
 wu++3117AAMFB/9S0Sj7qFFQcD4laADVsabTpNNpaV4wAgVTRHKV/kC9luItzwDnUcsZUPdQ
 f3MueRJ3jIHU0UmRBG3uQftqbZJj3ikhnfvyLmkCNe+/hXhPu9sGvXyi2D4vszICvc1KL4RD
 aLSrOsROx22eZ26KqcW4ny7+va2FnvjsZgI8h4sDmaLzKczVRIiLITiMpLFEU/VoSv0m1F4B
 FtRgoiyjFzigWG0MsTdAN6FJzGh4mWWGIlE7o5JraNhnTd+yTUIPtw3ym6l8P+gbvfoZida0
 TspgwBWLnXQvP5EDvlZnNaKa/3oBes6z0QdaSOwZCRA3QSLHBwtgUsrT6RxRSweLrcabwkkE
 GBECAAkFAkah5FQCGwwACgkQ130UHQKnbvW2GgCeMncXpbbWNT2AtoAYICrKyX5R3iMAoMhw
 cL98efvrjdstUfTCP2pfetyN
In-Reply-To: <20261211004645.2080614-1-jb.tsai@mediatek.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11.12.26 01:46, JB Tsai wrote:
> From: Evan <evan-ym.li@mediatek.com>
> 
> Both drivers initialise the per-vif CSA timer and work in add_interface,
> but removal does not drain them. Channel-context unassignment only
> cancels them while csa_active is set, and the callback is disabled for
> firmware without CNM support. A pending timer or queued work can therefore
> outlive removal and access driver private data after mac80211 clears,
> reinitialises or frees it.
> 
> Synchronously delete the timer before cancelling its work in both
> interface removal paths. Do this before acquiring the device mutex
> because the work also takes it. Keep the existing CSA abort and
> channel-context cleanup for earlier cancellation.
> 
> Fixes: 8aa2f59260eb ("wifi: mt76: mt7921: introduce CSA support")
> Fixes: 7900da40e315 ("wifi: mt76: mt7925: introduce CSA support in non-MLO mode")
> Co-developed-by: Sean Wang <sean.wang@mediatek.com>
> Signed-off-by: Evan <evan-ym.li@mediatek.com>
This needs Sean's (and your) Signed-off-by as well.

Thanks,

- Felix
