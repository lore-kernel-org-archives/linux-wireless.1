Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798318123;
	b=dUELSOIZMGuX3u5ykt1Ssdp88Hn3MNv7nZbaD9PVpvTYK8VW8HvaBTk0tkYnqNnhAe5E
	 PdO0XVUEzbz5R9V7hRBJ7t/HUzTobYBqcHxcwc8h0/H+X8T3aUgP2tFXPnxhgKo7TxLqn
	 2Th6Yj8SW4lEyzpls24KLMweL5ycgYm75CidX0cLZ3HGcPnQD8LezTO/76DrqaqIvWYSQ
	 dYhlJhFAeKtwliaOCdKIltpspM+XVn0BU0VdzGy22MLTkfcay3MFW9H6CD41n7lzm7bOd
	 BQF9ggsCmFWc4DG4Q4SN/3cKtSlbQTBjzAOQk2YOcU1WiH2atmXYBh2nO9OhF00paow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798318123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=oyRr+ITlEkDzpuCDEhEHnP4FBHBN2bzYqfLKnIRAEp4=;
	b=Eb36rRoU4+wtqE2Suc6h7ghJxAklLSWPBpz5qinQ9NOpFpVf7vf9vjg+z8r18JbnWLmq
	 uezcNvZJZngvpSuMCkF5yWrxIvPebPpzL1izIqHfjP0LkW/9/YZYW6wdO4ViuPdEx37kO
	 iW3WikPzlmUSH6j5JmECgSR6fv20pH3AthqYiqIg9oETvLuQM4YPilKlCinT5P2GaZ+kP
	 qp5VtgA/ISIp64jNFwl/k4DZ5TjanR19HdNl7LssVk8tGE+oVpmXJfUhto6GvWipS2wF6
	 2MERTxW0RmtX3zbRp9Dl2LKaIgB93rKpatXccRENA+yIbnyZxxpGQ4KNe2k166IY2iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=m9kPqsDB;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE28C606A322
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 20:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE28C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=m9kPqsDB
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c59b602888cso674318666b.2
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 12:48:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798318121; x=1798922921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oyRr+ITlEkDzpuCDEhEHnP4FBHBN2bzYqfLKnIRAEp4=;
        b=m9kPqsDBJOKGy3+m/DMwj2mTO4hBeeS9yUZvqadsC0YfI3g0lBGgnciGhYJ2qK1Fvo
         OHHbTv/D0/2dAIlo8ZB5nQBap2WurID35YOz6sJh4T0+9uREH6204blcN8ae4/tNNBab
         Lww65hhTIOQojZ6vMWWG1PiFedEhxIVLBjJgB9Rf8UK7R8oR5F86op7fnqKcCoJc253n
         A2IZlEZv1ZQGsLUN6ShLwCQMxdoaOo+f1erjBx5UBEFiAClgCRVf31eJYxBM8GRIAnG5
         HTQZhrTecDeadYvleQ/+jIfWqw6PDXY4BstaAeBZm0Q/NVidA4/OBUi2Ot1ifMNdp78D
         qtWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798318121; x=1798922921;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oyRr+ITlEkDzpuCDEhEHnP4FBHBN2bzYqfLKnIRAEp4=;
        b=uzueSYihOcTUY9/g+iq5LxQRMfDVi5r0/t9DhF5/Scq31hQm0TvdWatY6r0YiS17Kr
         im7e8UdBCNU5euhD8NUs3zAqlRqAjdc5Wd1QCsifFWnIShcBIYSThmEOjMM5pWCuJKSt
         lPHRG11TCA68JX92G6TVWYJ69B05et3teZI7TaSFHxkIsU3TPU3q9XjWD4rm64ssfJ8R
         kOiirqAVhvMXUvjHH7ltw6lVDMqZJqzWjD2qHTAwRNMWvF1MwpcnDt94iomxtzysNoEP
         1pS5/7UvdQBicwqfX8ZCRDpAcVNVb2WHFCE443dXRmFwl5mcdVpx2U7TiXC6yStVn+iu
         IGEw==
X-Forwarded-Encrypted: i=1; AL+hErFdMMA1oi6fzP9a8NZ9+cbwYkqIQuQt4KjFMjAd9pF06GYmMrqVh9Zam/XHjusOZ6KVkwD6ZeRkeoI3WIZ9zw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEnGp5CT4hW0KfbZ+0Ess7p25Et5hcYrin+ULAJGZOs0fC0VdUr
	LLF0p4jpEtEnsMXcU/C18FeaanCsBj0thUYlMNWIrD9hPUyQWXw9UhBQFx6I3RyVbg==
X-Gm-Gg: AZFdTZe75ZElYVfYaDTE4Wh+QZq0yRpuV4Gx5UJjbywjnNsh3kcpKaeoeuRnysMEaV7
	5P9oxCalWMdwcPYLPjLEVPWncLzJyLNTwuHgCP375ml3W4ZxRgGEwsFForxFW2EMvPs/RV/QfwA
	ig8ZUkZ5eE8eMi5IUE2WUExLf3oZekExB5ZOnFtlg9S+yjij26UOuBmiUwd5o1GQW7bMWWhAwbs
	8PSW5ArQ0MfREMGi3+O0wncqMUvF//Ct4PMBbGqJe/FgUbXH8/fvC2p3wpsmKswhCRGUk65TCFd
	QhzDfJL4FEutXCITa4pY7D4ouLWCkLPxxhGFiAsyYutd3WlU8XJDBTs78oc0iGp6AKPNiXwmFse
	+Hl34c+lBV7Fytq6fkHZBTZ4zV55B3j1bdiQUjNS0s9OM1BVtLH/B/7pZCESVT7BkfXbQgbXQK2
	BcQV91I0tHaQXxy/FvJGjtEJsvC5FCCLcpC7PyficN81HnkrkBXrWtbLgJkXZ/uar68vcspHwaK
	uPZ1fH77V4FDbvYxImR7mEvkpkR40srqyWYx7CiLR9AQffgPLEtag6REMmEgMN+HgYwVdb1XRl6
	NzeC3LognIqP35EaQm2XlAxMi4HW+sho5mqU73lHdyT2msDbY2zOen8TlZhvZsN+7GQ5cUlJpPK
	d1ZrFMUF4zb6fokvgq/Fj3tBd+5GF6UMXyP/6Ouqoy1WxTXGwNGfzRchFgboorGqLq0ZbKBXABm
	/nyun8aTlEsJ3bZEbQFwaaxnvbyxs4Degl/6NrlMZICJCUaG1Yk+pHJXGqIRfj0bcIEDsWTWlU8
	3xsIflb8lSGJuncwP4x9Qt61I7OKXT7wC+mxYkRgMlydW4f5SgljrN53D6gJoSCBVl9K8xc7FH8
	7VoiP1VCweMiPZk/oNebNDVEYyYLm8ARhsM6rdULnn3K31eFJJWDt2S8EDragSySflke9rcTO9A
	=
X-Received: by 2002:a17:907:5189:b0:c2e:5efe:f1cb with SMTP id a640c23a62f3a-c59ea7f879cmr961853266b.8.1798318121249;
        Sat, 26 Dec 2026 12:48:41 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3368sm628335966b.38.2026.12.26.12.48.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:48:40 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next v2 00/10] wifi: ath11k: cut the per-packet cost of the RX path
In-Reply-To: <20261207072751.1536114-1-julius@bairaktaris.de>
References: <20261207072751.1536114-1-julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:48:39 +0100
Message-ID: <20261224-12-1233981-julius@bairaktaris.de>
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

On Mon, 07 Dec 2026 08:27:41 +0100, Julius Bairaktaris wrote:
> On a Xiaomi AX3600 (IPQ8074) access point with one HE160 station sending [...]

I withdraw v2. 1/10 syncs a buffer past its end, and 9/10 updates
reo_dst_cont too early. v3 will fix both.

Julius
