Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532333;
	b=wWBM88Ts+2zY+9nzBI5gWYzsjmBpc2JgX9k+d5Tk85aRxQ+iPB361m3wP4DJvYKJpqjQ
	 YF9kwKDeY1iHsTKCDVu4ztU0H5vLfZvQ9JpaRmL2zEyAzOasGOaTjBshtELZIBpZQ/DgS
	 yxVdothCknJsVMe01bEd8MxsRN9VFSx8I7BgW0TQ1llfplVFWNwaGjaRvW0k1W21Zqemp
	 akehM0jDCeR2kyq110cWmLAI2Fr5cIud8Q7hEJ9SeWJlWDtaJniqGCJ+hrE1UBPMfyMnx
	 pK6d/ZtpBFUe1AtmAXyS8vQx2FoNS9P2TpLb0In888kNlkQ7gxrH8vMT6qoxQ+I+RdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532333;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pUfcF11zebJNOVGU38Une4q1u9rFJbHHiiM8Dq0eLIs=;
	b=eDBJ7OoZkTWrEEGaiSTehkO1hQSn3my8LPGGQkX8psyj/Y+pScdgLcsA5tWu8vaQTee5
	 RfMEFBAWUeMPyBfJdMwfeCxM0P8e1qEzfs5JsdY8qrDuojQ15Kx3FNDslUe8/NX1ZFIeY
	 /XJbwldKfNTTSxbokFx4/0BC+o/y1zQJf54/V2LEYQYxYksoWhEi4YGObbOS2FqczQaB+
	 t35LMaujYd0Y735W7ePLvKezM9q45hmH5T9jmJ3dUViveky1gz0a678U6v11ctEd2Y4AN
	 ouFxyigQQd/PbxmANWCgVe+asZ889FefT4zWbRGAKgQ907GaL2HVHoiqxtDno9Sm6cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BfIM1Qz8;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KjwyNqqV;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F13D1606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 18:32:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F13D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BfIM1Qz8;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KjwyNqqV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797532332;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pUfcF11zebJNOVGU38Une4q1u9rFJbHHiiM8Dq0eLIs=;
	b=BfIM1Qz8BszNofpp3FTmGEEYUoKRcbvOPjtcd/V0lD3V66J2GGhRFXsb4SgXPSLeCu4znq
	t7mhZHUtu87PGPVQ2cKLuyWAwF7yYmkcYQXW8RfjwK3glbIkDuZfOjDP7/owX61csvYD/J
	WK2kowajL1FDhqO/TvSxjSv5KTpXxF8=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-522-XwqMlOU5N3-OdVQJTyszVA-1; Thu, 17 Dec 2026 18:32:08 +0000
X-MC-Unique: XwqMlOU5N3-OdVQJTyszVA-1
X-Mimecast-MFC-AGG-ID: XwqMlOU5N3-OdVQJTyszVA_1797532327
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc3915415dso9879365e9.2
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 10:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797532326; x=1798137126; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pUfcF11zebJNOVGU38Une4q1u9rFJbHHiiM8Dq0eLIs=;
        b=KjwyNqqVYhjmGc4HW6XWSti0ldThqhZ9SG3fAUTt15H/v/zu6yckhDewsmA68Q2uuX
         5tzw1CD5kXa2OWsEsguctVQTFcsw8WSLACEtYyksd1xPpdAJzmyu+X/WkcrF4swp3+rh
         ajSe5+QjN5toe+5gkWWjz+v1/Pf28e5DDngG1jnvwl7XjZW1VQPQZeVeiCcxp1C6tLM9
         tK8d9D6PhttkzLh/JOZQNRD1D8kf3wWcy5Mp3WQ+zIIaVxwUSRyVnYYa7K0pCtCrdD1N
         Bm8PuijjkTGH9cXu9CfIOdlWrl+BNUu3YLwxfwbEjaqA2ob2U4ceXBavLbI64wWlsXmb
         8XXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532326; x=1798137126;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pUfcF11zebJNOVGU38Une4q1u9rFJbHHiiM8Dq0eLIs=;
        b=X5E1aSw3M3BdohcVX9YysVa6LtSe0Zr1uZbwieYsTLWqBIMhnpdcyu+xwkbe+fd6aq
         panO/aC+pzAEOQXswnZ4e3sam6fmzXP0q4FP7PnK8DRm5vpEBloyvYjVyBvrldIpIxNG
         6euyw9F2aSvO1KLQ27PrB22gU/q/9x3PeLQM6KAIpkUmaE2xcOHVWUu/twPiNKyzF+gl
         o62jUVpMtLFBVMbwFRGr6JsMb+fzH1v1Kg4ljzIVdVXAUqF9IHHm9Zob4YbUn8+U7YnV
         nzZB4+2TWmlgT7x6Xo/pRP1DTT3tw6gHuzeHQFhf71HSIAMEkpC0XWr82BkgWmN0Ec4B
         0kZQ==
X-Forwarded-Encrypted: i=1; AL+hErGZbnfg2ipLpdu0iApKrOU0e50R3PVdDzNqMPe7Z5fL79nr0EbuIDr2U1YOLNtOHG71W/WZOpGMN9D3X5LkYA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEgK61BQs512U9smzBLHtusKgkd6qpj7T8AFw0OgeDU3hfT771W
	GqCm2D/o/yaB3kwtIeFCMCE6RRVtaJB0HWGfJyK7UJgTgm4LliwPENMYpMHNxmYQMTy+CZ7ohL5
	/MYD/+loNeasasdcGKo7KIpPVKh/Xh7Y4BgdMoIZvzHBCdXDrvkdKFdrqgtIu6wQ8eTGL
X-Gm-Gg: AZFdTZcElXQCmzaTy74rI/JWQ5IrMU60py7F0SNFFlTWWLSB5KI/30hvxALcM2tyP7j
	qCiRV3wpb5N63LStVe7u/Grsn87dsxhEWjxfgeZoOLPHCU8V1SVfEFRkkkIrjq/KaaShkad7oSV
	yxIG7HeR/6GTzgwjaa/TnO/6BmaLv1uNgxet1IvwmX7AyGQssJxIkfgldUmI8G6Z4TEbQ5IpHgt
	O84kEHFy72aCB1pAIc/XYLT8rxrjEjzeymfb/YOOOLqfsDJLxp9QdOe2TybzRPkPPt82D5kCElr
	1oHoR7J0m+3WM9HDDy9pmgHh57+aCcOEMpDjkaHnp4Z0AhNTnSXb6u3mKbWT60DHmrx/cNgowg6
	9l8GVchqZ2FIiVcCnkqulWzziRBH7W/19qUNEX5LypXlZzKOpcvl7iQjTPZX+9Z4kAP2zWgT0Bw
	Rpjpa4OPVtW9ns7hE5raVHQyOUawZJF3ZEBu5YvyY7CPKGkt8ylDq9/RI=
X-Received: by 2002:a05:600c:5247:b0:4bd:8377:c230 with SMTP id 5b1f17b1804b1-4bd9df451c4mr51270585e9.4.1797532326636;
        Thu, 17 Dec 2026 10:32:06 -0800 (PST)
X-Received: by 2002:a05:600c:5247:b0:4bd:8377:c230 with SMTP id 5b1f17b1804b1-4bd9df451c4mr51269565e9.4.1797532325511;
        Thu, 17 Dec 2026 10:32:05 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm3864445e9.0.2026.12.17.10.32.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 10:32:04 -0800 (PST)
Message-ID: <ffcf504a-7a4c-4082-9ad7-3fd56c2eb540@redhat.com>
Date: Thu, 17 Dec 2026 19:32:02 +0100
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
Subject: Re: [PATCH rtw v3] wifi: rtw89: fix firmware offload masked write
 values
To: Johannes Berg <johannes@sipsolutions.net>
Cc: pkshih@realtek.com, ku920601@realtek.com, regressions@lists.linux.dev,
 Sviatoslav Savynskyi <sviatoslavsvii@gmail.com>,
 linux-wireless@vger.kernel.org, Jakub Kicinski <kuba@kernel.org>,
 Willem de Bruijn <willemb@google.com>
References: <20261214012227.41953-1-sviatoslavsvii@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261214012227.41953-1-sviatoslavsvii@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/14/26 02:22, Sviatoslav Savynskyi wrote:
> During packed MAC initialization, the masked I/O wrappers position
> data within the register mask before dispatch, but firmware offload
> expects field-relative values.
> 
> Move the shift into the raw masked write callbacks and pass the
> unshifted value to firmware. Convert the offloaded set helpers'
> bitmasks to field-relative values, including noncontiguous masks.
> 
> Codex GPT-6.3 Astra identified the defect. ChatGPT GPT-6.2 implemented
> the reviewer-suggested revision and ran callback and build tests.
> 
> Fixes: 6c095c657b31 ("wifi: rtw89: coex: batch PTA init with masked IO offload")
> Closes: https://lore.kernel.org/all/20261212205245.2691988-1-Sviatoslavsvii@gmail.com/
> Signed-off-by: Sviatoslav Savynskyi <sviatoslavsvii@gmail.com>
Since this is one of the few open 7.4 regressions and we are closing the
net-rc8 PR right now, can we pick this one directly in the net tree?

(with your ack)

Thanks,

Paolo
