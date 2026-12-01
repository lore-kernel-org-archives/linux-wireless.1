Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796115240;
	b=0I0eKC2buPltM68w3QCm0UV25u3dUZIl0LZ2lqxUrboZIN4jfkqskqI7iaPEA6wG1tmS
	 MEo1kYcViPyIsYOEQz6AZjcFGwQe0p2/C56MrYBcbdEcjKDrL1Y9VQDwojqaSpYR9jjkS
	 O2iYw+srOE5B+HRceCRXbTwPNdKKsn15pAYwQrRXWuZwKgCGd/sw5qDozX7jrvUjp3NCs
	 yNsYYnsYulszg3Bo5RJN7F4a9Q8f5xgjMxRs6Q3r4xnhWDrC7vohKwFVLrz5vrshwd9Au
	 V0qs/Zz3RDpOqyLUVawmUwRq+g5AKpZM1FmKqfeIp6c8RBDTyqUHUpCJXBaTR8gyVAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=wS+BC7wjU0FRrbAS3QLrxn+c+KjxiWE0LZT7lYQLjTc=;
	b=O07vnF9sm0A6D8NFi6PrViqo8xJxpVpC/xzCYbdR9i2v/eZGPVhOmrDNSlgemYZ7kpoF
	 B8liA9E+lmPbzc1raw6nCdDBu82XcJi9tdVhPZFv2bYn2vXD4z4Ou1cEJga7MtFQ3oufE
	 5uEuWtl5YtPFl2jiZfAC0bz4+CCl1xbWT7lzgDHZBgv6EU9kJQn+uM3PZiwxAcbMJg67f
	 axnbphoj5PUvxBkRVSnQvuQq7EPDKWJQTmU5vsBtiIfbB++CWV7Gh5UN1Y18LMg8T6bTa
	 HzsT5HhskWUIe6qu2x47Vv2KgorZLJoJZdrXn+VlMHx+eCG6AXmtXYy1sB5g/DgE3OA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=wNKidoCB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BAC7606A325
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 08:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BAC7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=wNKidoCB
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5786e099cso11524431c88.0
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 00:53:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796115238; cv=none;
        d=google.com; s=arc-20260327;
        b=LadWbMZrA4DIQvOTql4iqhuIL4Ls34HpJyuTpmRQKYv78wwoejHvDbJGZAke8nlfID
         kTP0h0oNoWi3pOjT+NeoWH988Z2fnvka/4pUtZPFyVqXcbZWIGWBfjuYMkM0guA1e6rB
         ymPncsj1Vjcp98VtDtUb1aIcQMbY7OJap7WV9PkNcX+Or0ETp2Ki9Jmm97PWoTo/1Ija
         sS/lsATgFA2gaclSMdVojdxepiqZtLD9HEVsNmDQ/5D26YUXKAIQuLMxQINB520hOZCt
         1aRVKmmMGxHcEKBmseJD7zl8BztaTLcHdoFRFOj6qe0a4hX+UwTOkUAYH0f5j28EJegH
         sN4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wS+BC7wjU0FRrbAS3QLrxn+c+KjxiWE0LZT7lYQLjTc=;
        fh=ZKkrvmiYVSLFVAghT7NUZwvy2QT6uPh56abVMXtPc60=;
        b=Sp42KHP0SjLcvBWz+Cwerpmcddgi240/tfJ7gEBxK1PA3M8UhZU6KylBlAN6GNZVWn
         459Syy+BaAg7qXx24CR5dU7lBSWQT8fbEkI7vivQlfguIBxSHscalvlDnAMTMKjwLxgO
         3M8WkPYVJDSUzIx9chS8qPe83noQaLGCXFMMklhAuuFQVHQZM5GmQAoIqsku/K64+Rk7
         ZsGqvxsrs4IppIVkA3WWUCRTsmiN303CwKeZW6vm5ywwZ31CZuh9DumIiqXtA4V7U7tn
         VY8oBuKmsTnKDy9RML1Z/78v2vAYGt2b1JlJGGNmgritoQpU+qUXRFHXHV4wYnox7q8h
         OSew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796115238; x=1796720038; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wS+BC7wjU0FRrbAS3QLrxn+c+KjxiWE0LZT7lYQLjTc=;
        b=wNKidoCB3T1m44m24yxUtRQerrMgLO1Ziy9HjxZ2BNIe1vDu2WxtWZk+6c14mIENhW
         lti+L1OIbfpql0GVJV2IAB6zVCfxFPf/GakjAp2y5Yys2FX6hPbdFSAstW/MikMHZhv/
         fodEdXsnjALGMEWIDLXN3qBcKZ0qYCQS4DtRg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115238; x=1796720038;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wS+BC7wjU0FRrbAS3QLrxn+c+KjxiWE0LZT7lYQLjTc=;
        b=lvUjC4AYshkBd5SoysiiDXM7O/AIYQsomfKX//qb9LGRu/P/y8K080LYwqECrtLqxr
         wAPoFe+J85o87HCp/QvHURbke0D/pDNmNJkNj41p5jIWND2cyBufxCZQg9D13cuCB0xa
         b5LzS91d6MBuF8GaOkp/2X/UyLKgfg3jnpCq9jHwP+2w4uDrzdI2RbzonpPCgZgHhAeO
         HD2iCwPggF55l7DdcjBp5HGYAzCkG6Sok+0CSEiLwSacUUtr3QiMxrM5nHGZX39Vc3Tz
         6OUu9Zhx53HXMCzfJA4/ejm9JZuwHzrMTFmEVMQf2tV0I+w5U7K0VkFslDGoKQMJczPI
         gsSA==
X-Gm-Message-State: APuU4Z9W7T2MF0Syut6q43ANbirMVb9zkueBs5dbrZcuPPlFcxk4E+3g
	UfSk4bICdLu90N2CtHBmMXUhP3BLp3gApV75YD1br3xyeIMZMj61jwCZmsSaTXNv/K0KsJjd5lt
	wFxk7PDkWfEMyZG6Nja/8jH5mpQixjgMM+AF7Tp9/PA==
X-Gm-Gg: AZFdTZeeQfzBvIKGrI8WcOdfOE36m9xGqbPRtUATCcuZP8GC6waq9JECGGreJ8gbxkP
	bmIaEL51V6SEmXvKmKy2zNVwCI2MZZorNCFhjjRlpnL6NnbtnCEtfKrwifF1FBd23V2R8IK3H/O
	wJusLxpTGnvJPJDNd0EYt9b2kPTNgHePYAmvit6ZB1FK8NMMxSDn1t9+lWAZkGfITiy4MADhXbJ
	NtQjMmIVjCjjZKQWbqsd8NT5w2Y/uOTFbnIlczjpM4L+4kWKMd3OlZxUbZDrQ46jzg3oFvha92J
	WF76ZeqmwLD8IzZtOlJl39JglVlTsh5Deyn5lQNHs2BYsUNV9f0oTNq+Rj7hdyaNjEKP0VGr61m
	q7nhh5DGTGdE3EBRWZdUr6WVOVWie/Bv0wsMCBLbJL/OPlS+TqWCk5FTNwqNseAd4GNIVvw==
X-Received: by 2002:a05:701b:2514:b0:16a:c6f2:60c2 with SMTP id
 a92af1059eb24-1b55689fcb2mr34337828c88.12.1796115238463; Tue, 01 Dec 2026
 00:53:58 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119175002.458988-1-arthur@aheymans.xyz>
In-Reply-To: <20261119175002.458988-1-arthur@aheymans.xyz>
From: Daniel Palmer <daniel@0x0f.com>
Date: Tue, 1 Dec 2026 17:53:46 +0900
X-Gm-Features: Aa3M54qj9WuLOCmFFsIdh5Tei_yrCt5TfCHVbPec57e-lZmtnz3natJFGA79rvI
Message-ID: <CAFr9PXnVmLcbj3LS0L5aOOMZ=JQT24Vg6ik1_nuUyjpW9uih7g@mail.gmail.com>
Subject: Re: [PATCH wireless-next 00/10] wifi: cw1200: add XRadio XR819 support
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: linux-wireless@vger.kernel.org, Johannes Berg <johannes@sipsolutions.net>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	devicetree@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org, 
	Solomon Peachy <pizza@shaftnet.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Arthur,

On Fri, 20 Nov 2026 at 02:50, Arthur Heymans <arthur@aheymans.xyz> wrote:
>
> The XRadio XR819 is a 2.4 GHz 802.11b/g/n SDIO chip found on Allwinner
> boards such as the Orange Pi Zero. XRadio likely bought the IP from
> ST-Ericsson: the XR819's host interface is based on the WSM interface
> of the CW1x60, and it reports the CW1x60 hardware revision. This series
> therefore adds it to cw1200 rather than adding a new driver.

Glad someone finally did this. Is it good+complete enough that I can
archive the out-of-tree driver I've been looking after for way too
long?
https://github.com/fifteenhex/xradio

Thanks,

Daniel
