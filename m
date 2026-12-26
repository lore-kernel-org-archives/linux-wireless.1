Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291952;
	b=rKi63IH1ZHaPWIvKHH+2scrA6QQTLGIz/ZBFNi8UlASe6lVqcCcI3C2yFACOgQlj3Exs
	 Ge8XIWjfpc439TUeO2k706o1DDB2P9xVNrsuElx5NrYqRoMmihIjW6Nc9sE6J6H8gDfUl
	 RyB2iWmxw3KP/x2JM7bT/ETkNVOw2n6RsXt4ISNH9Glj/CUN1zZSxfB5BKFL6TH3LcBg4
	 lNjSvKtJW0XOG/L6kOoeoo9LOLsurEpAr+dmd1TIdZosiWUpddNxXNo4HmRXG7NEUBWD4
	 Kf2hmNOofBRgdKtCAHgw8YKb3YRNP0Z2T2+MBowWwiC4IxL1sTayHxAod+80dIsrWGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=C/LTOnqQoA8kYNj0maUNKOaZqf30VvkUKIl9N4Mq68E=;
	b=1dtKtJJafCovg7TGWmmaOwtfBsktujPp9K1RpHoTkiNoC/E6nDSS4422EMTqTZsyOdq+
	 1GOMbGTr0CIZ7gn0k1Cr8tCQTLPVIg0kbPSGsHL9lbcbZX3TU415aEMuxZISrhoFQV4po
	 2AQCcIftFwUG/fz2u3grDVtXxCaYXNSbyrjYH/z6dFzVTCP+6GmLFro61VVU6SX4a3hq1
	 658EpH9jjK6LFcY6uGhcNPIJtuymOAMcilYLd4KLxKnIKAIixIC5NFlWQS99D8ZYh4Skb
	 uwThxGoWFgLfUBE75vDWFMMsPH2qLPxld2szhDQ9B+ppioyFN8Qm9qJA/5HQX1uPgWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T9K/E87c";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4028D606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 13:32:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4028D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T9K/E87c
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f13c9092d2so299342f8f.2
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 05:32:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798291950; x=1798896750; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C/LTOnqQoA8kYNj0maUNKOaZqf30VvkUKIl9N4Mq68E=;
        b=T9K/E87c4ZfdvNpJdAcmBMZvMz84s4QRXdcvCtf87t6HhfMCPMQXdCTuiQSfXmrIgL
         LVOOylcprfqZ2L5MyfxigqWzxk0pPWxIN0oSCXal4BOVMUV6Pt5XFYRzQAfSJTO7JUjj
         jRoPyI+vIktlCCyy0x1GHes3nq1s5ZIWFZ/rQ4cJt/88H9vaJw6pljqYzq1qFfCU6k09
         iXR7dF2vp8VXyk6YPXEAmwurqFYhnTIm0Ka6aj9qrKq3oaWLOi/Px301y9adLEwPpd3d
         u/uOe9nhyCKSVrBEvGisz1G64d6Xn0q9UXi5ohfAoZbDupD08JfvCKoHqitJs9P+VSWp
         YC0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798291950; x=1798896750;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C/LTOnqQoA8kYNj0maUNKOaZqf30VvkUKIl9N4Mq68E=;
        b=DTyho2GOThhBAwUOpGlU1lm3KfbMUT5ZcnbJGjVZKn8/HpS3ARFCT8hrUiMtmavBH8
         itSzHvU2vIf1tctn8B1/D5gpSn51DnTr6vWHEZmKz9FIvQXktgNqQIYc7wOGILVaHrts
         xOJKCypcA4Imwg+0CV0hKPswTLzD8/15Xa4u+MhQjl0ceQu7jrez9ufEwKV5rT2CVB3G
         pBHr7BF5MOWKW+KyGukPBEV68uwDGo/lL200LL1NnjN4ULm6XQliVduiJ5VaI73aN/Gj
         zpTL3+BRHMXRjHIwGaAOFlpAnkxqz6HpqWeFXdkS+tO2tc7IwNE0opL1nOq3xGV0EjPI
         MG3Q==
X-Gm-Message-State: AB4q+uEUGSiCgy4fN/SaMgWMSC2I+ZbEwKULLlBlsKYCIQ8FnGrcJYZq
	EhEKT9Kh8MLz+JWKkcQTscz1CbSBpoZQ206EWwVbmDIfDeOiWYOZAnZb
X-Gm-Gg: AZFdTZebeyqwpKmbaRI10qz7/ysYYGIA0ztCkF7DzwBAd813lHLYc0ket2XN25znRdm
	wJQxzHlMycH277jNi5jXK0sZgYnkm1U+PxxcrOnC+uMijWd+ajx3BCSs7Zg2409mRYj52VrPsst
	V7Nd2Ek6OAHKfLEX6umKWLvDbmKoPkAj19Ey887jCQgA0SZVk6exeEVPCqBOyIdnWt30Mz6qTEu
	r4czUTdj3tf/7AqjBMZqlQePgVxOblmLeRjObSlxZXg/a8HNq+kVSL7ZTa+BwvT/1Ailp194RQK
	EjDZRgSEbvJHMnk9RglHw0W0Li5DGUxE8Q/vnLfoDpGdpf8YniO0mRJPmMESbVyUtky3s6RXllv
	uQy+w1erSD9L5wmqElDJWS9+5KC3yvgh0pjFsTse3K2NATjF2lfgcsE4S+nMwrXzatfiuCxMh3r
	tQlu22keJdI/xZ7NZUtvCTfRCrpq3jen/hkc+pIzwhwE5H/16d9YHMfJI80FMdtnUDINew6Yv4e
	r7H9W7JVllhRphfs+Tt9yMFXLjVyJw+q/YAJJ/pOvMs7nHT7RtGn29ljrINdEwUzLVxx6CkOJow
	Q3VcYhhji7ry1hrhcPd5ANxauSQw202vxasRKBcmtKQRMWCe2JZsqhvuiawCdTQeXHn9L/4RjPA
	QdheZS0cGmXhn10zTXAca3R0vmjtGliyFs5U=
X-Received: by 2002:a5d:5d0d:0:b0:4f1:4171:251 with SMTP id ffacd0b85a97d-4f141710428mr18004411f8f.6.1798291950204;
        Sat, 26 Dec 2026 05:32:30 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm40620321f8f.37.2026.12.26.05.32.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 05:32:29 -0800 (PST)
Message-ID: <2b666496-1a34-4b4b-aece-cbd76e708b5b@gmail.com>
Date: Sat, 26 Dec 2026 15:32:28 +0200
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
Subject: Re: [PATCH ath-next] wifi: ath11k: support system suspend on WCN6750
To: "Yu Zhang(Yuriy)" <yu.zhang@oss.qualcomm.com>,
 Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org
References: <20261208-wcn6750-suspend-pub-v1-1-79920c899cc8@oss.qualcomm.com>
 <6dbcece8-6711-4833-a36e-d85e5ba1d763@gmail.com>
 <b09cf5be-97eb-4832-991d-d0e86b015967@oss.qualcomm.com>
 <b455ac0d-9392-4192-9cdd-22c48c86e872@gmail.com>
 <708f8136-5a65-41fc-96aa-d57c60a9b76a@oss.qualcomm.com>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <708f8136-5a65-41fc-96aa-d57c60a9b76a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

> Great! Thanks for the detailed testing and confirmation. You can send
> your Tested-by tag, I'll add it to the patch.

Sure, here it is:

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro

Thanks for the patch!
