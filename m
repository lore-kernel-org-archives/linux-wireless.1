Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044148;
	b=bDGxa7/VLY4jY2Ay8L0preNehQCBHw9pLMFis0xBH03TRjGwe1USZ9ZvVRp9TKa9haCv
	 ltyiK5o87sKPY486LHGErofQAo5x0rEkFSy1Zc/G6hhV3xYTnAOLHbu21Sqzog/yM0OJp
	 nSwtGU/H8ffHlFEut61A/VmoVZzzZZL50yMUqKEDOL5T0Vb5gdWTlYTYCz/Fse66ry13E
	 44NyHszAH5HpxRSfU8LLI4p1bGZ+oq82SrEwOKljgtNc3FxU9rp1N3z7F0pZ8JH3/ur12
	 BxTM1EF7//PbZ2+OlCCs3Uzp36kFL507QQbFQUZIKIfCesyJW/JF8XmC5c50fK962Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044148;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Date:Message-ID:
	 User-Agent:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=VCBdKLwCbok0pX5J5NLz9xPJJ4u7b9ld9D7jPXdaqJg=;
	b=zTGUDqOxRfJV+5Q45fFDkUzuTpK7TILCotliSluG/SCIPV3O+YcZAF+156ic9RMJDHys
	 7e+FhR5ebYMjYBmRlNy9mfJU2yajuO824CZ5LCpJqQbU+youXpAFWdfMaXpvKDumhI6J2
	 TVmWAxQgSqPnHmn87EykMgRlBgPtxAWP448aYxvJPYcfZcC5Wl6zSRc/Ee+2tOJ69UH9y
	 rA9zS9njKn8ZyUi8HC41mgQvKkK1GD3o8Y0KcoBMrA9CdKCljPSnpZ7BdQbeT/zbiuMFo
	 pDhBMpu+xcT6hq9EgTT9w43eZXT545wJ91Y4DnlxpDk4gdsoiOzY8ZYngfg9VUO7bbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=bnr3VkQP;
	arc=none smtp.remote-ip=209.85.219.99
Received: from mail-qv1-f99.google.com (mail-qv1-f99.google.com [209.85.219.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A5C606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 16:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77A5C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=bnr3VkQP
Received: by mail-qv1-f99.google.com with SMTP id 6a1803df08f44-924824cbf5eso24406406d6.0
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 08:42:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798044146; x=1798648946;
        h=content-transfer-encoding:content-type:mime-version:subject
         :user-agent:message-id:date:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VCBdKLwCbok0pX5J5NLz9xPJJ4u7b9ld9D7jPXdaqJg=;
        b=p7n75JIsrf3lmQiq8Lp/tPlWVEbGwBTL5MsZiojbGblIj4HZdRkTSZhTuzSe5Lc5Ck
         I1RvbiO1C7tuHuacnxJRFwWdV+NK4curzSrIaXjtoqg4j4/WCh6u2/THspIOZEeKDkhw
         rXL/nOGf+Fkc9z1GcvEAT0wmOy9DCyQcJ6FN+oJcKlzZkvnvvwKt8QusrnoEvFgpJcgE
         t4Jg3vR1m2C9z154F4F4dahjt41NaE66AMw14fWOEKaEfhikoGzIUJsqsqJi1mqk1HYA
         57ZXJu/JDxfZdqTd/61nJ8kvie1c2EncIaS8Dwq7e5aMv81Yj4fPJCOFYr4N+pKkvVj8
         4x0Q==
X-Gm-Message-State: AB4q+uGDmHPqlM0AjmtlcVWn8LVjh03bQ4Ylj+XVjaN9BbK+09LWf7Dn
	Dkw6PCT0a+Xh4qIVaELW9BMOYLplDOqQ/lHvap+wMvxksVGtvydCBs1uQst31pK7DoI4/+itnqU
	LLEXxtHi0+jdFb4hHanXvJrEHLO0NDp8OkjiLtvUjpCbchzNERG08EK+EHiy7o3SIUiySodngvd
	GO3hmP0RJ1XFJh8+xxV2rfORdoZXy850gHUMGVR73tspOI48jAFMrptPMMsGsFY4xMJbQPTFHWw
	xd7ObQZkSYt0QWCHi15iTTW0i/a
X-Gm-Gg: AZFdTZevEG4wwuqUzHkkGijQV6qx/bjKJ8pR+o5el+eeYG4WwdNBgereyz5jTp985La
	h76v1/aGcru+ln92Td1Vi3iyspuLNnfDJBTwX+krft2KYkvQclS+lB12g/Nn9oTZPzusY5qHNzB
	24C5HI80V0t+BW29pDhKut+CuRqeqQHN05YHBry4JbpzstnXlrmD6W5YpUqxW+su0QuA/l2IpZt
	o9BbPAT4ogZKsFiu4TvOmzyYBrWReb3x2i04V+89SE98qMKhlbkotRJNTBg0y9avetuFn3JWdVH
	SkbXCQqyKBGraW+JINtGDFAAyUQmk8pLUzRQKdsSx55rJ8xlouJp+cdcfUdxw9spMDJy1k3QTZ2
	f8jzc/lH5suG4lMd28rAwKS4MM+0ipPFoTonMsmFIF3oFLyfb34EELbJARYIdhbN6+Dy5Lk6jN/
	ZCstLd1JMImLR3Az3GnZ4jPTLewAGlvdyGWiR34dSYe2wvVikgKg9+
X-Received: by 2002:a05:6214:1bc9:b0:924:9fb5:54e7 with SMTP id 6a1803df08f44-9249fb555efmr104804026d6.13.1798044146286;
        Wed, 23 Dec 2026 08:42:26 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 6a1803df08f44-92498ff1ab7sm1422956d6.57.2026.12.23.08.42.25
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 23 Dec 2026 08:42:26 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c5585d1fee1so144253766b.1
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 08:42:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798044144; x=1798648944; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject
         :user-agent:message-id:date:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VCBdKLwCbok0pX5J5NLz9xPJJ4u7b9ld9D7jPXdaqJg=;
        b=bnr3VkQPA9uVU8sVFBt3F+fYPYfMMipPAplJiS6FxGa3a2E1Ds/zDiXLR/iJ9MP1K+
         2MSJV+773WJSB8hWR1zPAw8Me95X0XDeacV8wxaSBreDZBv1C2AMhEU3VR53G95hN4Fd
         h3kVqIDn0UGhI8geg+mkyjl9QB9hOj5cwlVuE=
X-Received: by 2002:a17:907:9614:b0:c54:e209:58bd with SMTP id a640c23a62f3a-c59ea963c94mr465034166b.48.1798044144021;
        Wed, 23 Dec 2026 08:42:24 -0800 (PST)
X-Received: by 2002:a17:907:9614:b0:c54:e209:58bd with SMTP id a640c23a62f3a-c59ea963c94mr465032466b.48.1798044143500;
        Wed, 23 Dec 2026 08:42:23 -0800 (PST)
Received: from [192.168.178.59] (f215227.upc-f.chello.nl. [80.56.215.227])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6326besm348162066b.50.2026.12.23.08.42.22
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 08:42:23 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: <linux-wireless@vger.kernel.org>
Date: Wed, 23 Dec 2026 17:42:22 +0100
Message-ID: <1a2a3c5adb8.2873.9b12b7fc0a3841636cfb5e919b41b954@broadcom.com>
User-Agent: AquaMail/2.8.4 (build: 200804039)
Subject: Christmas Holidays 2026
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="us-ascii"
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Hi,

I will be out for the Christmas holidays so I leave the pending brcm80211 
patches rest as well. Back on January 4.

Happy holidays to you all.

Regards,
Arend


