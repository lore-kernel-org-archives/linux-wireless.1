Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189434;
	b=czvhV7EMwp4Dl6+TQBORmrCy7MxdBsZMdUmnNn5tEjQxYgLYW2W4oe5EXaMK/hqB/R3S
	 8kzuJfZKlv6wSx/z9vpKtqtX/WVyIR0iaiVidfqJa6YQkE3gBjesCQ+BYzcTurSK/5Jw3
	 0qM4nUFCyeILhfd/VKsbAN8KFm8ZNSW3+wxUGxuxYT2jo8Nrm0GjjPOwxjygLYd7BcQ7w
	 tj2rjqm8tZRqPylNg3uCTRSH30Qw36zLjIw2nzoxlKAIF6zHG85Go1h1kaeOclDMmw2Hg
	 ULb4Z1odZ+pnSCxJzelfH2Bq+DJkG7dOYqAufQfnJFYiu6Mp2b5S0ex7X/1t1TKAyvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189434;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=S3qHk/ZZN/eKmgAUOBn6xZO+xK0HP7AdhJhzTOCTyqs=;
	b=PGAPhWAopDcYi2cZQbDPXRXKSnlBfbgR8+Uaq6IuHe8GJ2fkj4FT7moTZVqqRsWvaA4J
	 Q4cWvks+4SnijilsHI7nK+Cb7+ZsPgQSQ2xX2j6K6QoF9O0lfK4qUb9itY+yuxFgXbQU3
	 oFU+ee7ZZg4XJt+mcCKbLzlKVjzMkxlTXAPFLZavoPS8BBBGFFLBCB7VGGlEUF0MTWQpU
	 Z45k8Os3kKgTeK7Y6kiGG1M8y+tAZria6vK6dbTGcVwUy0/95PrxBCadTtjFQ8yqXzmJY
	 qrAGj09wvjIohfsPkUvB8H3IY1FOYSVPfEGmXchZWLJAiTo6spdxCPYeCSxJeUaxPSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=U+Y1Cyjt;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F76606A31D
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 19:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94F76606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=U+Y1Cyjt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=S3qHk/ZZN/eKmgAUOBn6xZO+xK0HP7AdhJhzTOCTyqs=; b=U+Y1CyjtZszvKtIzP0xdppvTUl
	sByao+DE8t1JX6y7pwHQoF+qP7i2RdCESyqD8OmjCDXVxoor55hw44ntmzUTkMu6Z7ExW0NQdyQmA
	1LlcM6r61u6RvBFejUSG6pmZ8Eiw6mW9O4QEi6W7hC7vMZ3NMft9Qg5mFBqnAWMCPFgo=;
Received: from p54a43f01.dip0.t-ipconnect.de ([84.164.63.1] helo=nf.local)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xcp4I-00381c-13;
	Sun, 13 Dec 2026 20:17:10 +0100
Message-ID: <77417384-ad63-4d95-9384-d9d09e38b28c@nbd.name>
Date: Sun, 13 Dec 2026 20:17:09 +0100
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
Subject: Re: [PATCH wireless] wifi: mt76: connac3: check headroom before
 pushing EHT radiotap TLVs
To: Chris <hoopyfrood42@gmail.com>, linux-wireless@vger.kernel.org
Cc: lorenzo@kernel.org, ryder.lee@mediatek.com, shayne.chen@mediatek.com,
 sean.wang@mediatek.com, deren.wu@mediatek.com, mingyen.hsieh@mediatek.com,
 lucid_duck@justthetip.ca, greearb@candelatech.com
References: <20261001184529.502048-1-hoopyfrood42@gmail.com>
 <CAHaeJsTsCP9SEejH=RT=9vu59vqq+iFXaOUYAo75UXpb0U6qTw@mail.gmail.com>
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
In-Reply-To: <CAHaeJsTsCP9SEejH=RT=9vu59vqq+iFXaOUYAo75UXpb0U6qTw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On 22.10.26 21:18, Chris wrote:
> On Thu, Oct 1, 2026 at 2:45 PM Chris Kelly <hoopyfrood42@gmail.com> wrote:
>>
>> mt76_connac3_mac_decode_eht_radiotap() pushes the EHT and U-SIG radiotap
>> TLVs, 64 bytes, in front of the frame without checking that the skb has
>> room for them.
>> [...]
> 
> Gentle ping on this one. Felix, is anything needed from my side?
> 
> It fixes an skb_under_panic in monitor mode on mt7925u (and on PCIe,
> per Devin's check). Devin's Tested-by is on the patch, and Ben agreed
> it is sufficient as the minimal fix for stable.
The headroom check works only as a proxy for a missing C-RXV. 
mt7925_mac_fill_rx() passes rxv to the HE and EHT radiotap decoders 
whenever group 3 is present. The decoders read rxv[4] to rxv[13], and 
these are C-RXV (group 5) words. Without group 5, they are the start of 
the frame.

If group 1, 2 or 4 is present, the headroom is large enough. The check 
then passes and the decoder fills the radiotap fields from frame data. 
The HE decoder reads the same words, and mt7996_mac_fill_rx() uses the 
same pattern.

I've queued a fix locally and will send it out soon.

Thanks,

- Felix
