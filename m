Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421008;
	b=SgLsjapdlB/NodmyhUn3E4X7zHyTyWNB+jSgs5BcGJgv5eBu6+kG9iioMw1cKv/zb0XR
	 /QEGXvk62mYiv2vXF9m01N7Y9OiyzvpUMUBdMC6oY0CwijYY4CtS+x9OzIkFe5MhZ15dV
	 Xi1ux8FMOzuDU11U4onu9rSUJo5nRix6MYhbnLjsaOISmch9lFIL2mzWDqDM95k5Q12HL
	 XRlie4wKQu2XAoZ2Z0Rrj/Kx7I8HWsjosFAVyYJndZzBcGcsWrAsa9zV2ViuQVZpY+4i7
	 yYxaDS67iaoYxtoiHsZ48MxjPsj5xv5Vpj4iTgu0ib5kJq4Nu0GgKOC6LMxZLha8zrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nD7W18wxvw1QBEpnP/qo+b/ofVFVyC8rhCOMQP30/EQ=;
	b=iEP4/KN80zvcAtQBarg8Cs6aLIPIe0hIZUM14GPcv0LeIKs6IJSTWEdMGVJU5dZ8/oCh
	 RKBQU+5lNqwff7vvpZA88Zi/4jExuAY9m2J1HESUSsVP9o0veP40PRzK2doKZKdiOX33Y
	 nU4yYbTDs2P6v34L185aAXJPg4lZRyyfkBVQAbIH+aaqRI0klzgfSqsaqoFgJy68zg0jj
	 7tqhtGEflQ68MzBhO+VbVmmJB8VGkysrH/wwieG7sfsjVnRK4rLvyLEqldIC1Ga/y8Oya
	 q4mhKYtg1jL9da8uA9nC12DaXg6hZsWAa7TTaQTPPS68RY3BWzoxglyjXtxyjq3njkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ztSSM+Mt;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46DA0606A681
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 21:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46DA0606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ztSSM+Mt
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c513a854320so20913366b.0
        for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 13:50:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796421007; x=1797025807; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nD7W18wxvw1QBEpnP/qo+b/ofVFVyC8rhCOMQP30/EQ=;
        b=ztSSM+MtdX+T3YojXv10Oy22qLegMJcrO448Ee8xairWsdaEe7gMUXfAli7ynK/jV6
         js7t+1p5L5KYggKpegou+hnva7e109lb024khp7RMoXokUi0/x0H8qV0k/QUW1JY17Qo
         3LRRsuLhlGSNodLo/ZFfBO1b6A3pK1KY4rfVD/KvDQS7EtPCOglUxa6WbWhWe+Hl/Gb7
         FzK15vi+FXyxf27SnM3x82J6Lo0n4IrGz2oGASwYFx7rhtRLYL7tcWKEkt5dSCQv/9x2
         6MOP3nFVIK/nfvgjLnA+eYS0sqHcWm/C+VqlLxTE+hhgetovAkiA4BIs4mM1ctvCKlhm
         V+Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796421007; x=1797025807;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nD7W18wxvw1QBEpnP/qo+b/ofVFVyC8rhCOMQP30/EQ=;
        b=XH3YzOuEgbPtzA+3S+eSuWOb3xDkf31BB8lWvZhIr5HUE/k1AKAP3Dgaw6diH0LrJX
         Ptp2c1EN+AhvLJ8ygJkhQWOwReWAzV0qyaaSETZL23iWXewjCNI5TvnFI8U+qdBiSA3e
         t5p3ysCNnwZEv5ruDX7qv5WMU59TpQ//sZMMl181AcgtonYUw8aeNF4FJhNjoj9GswQZ
         NZ3sBDvT3au/GfBJSlmLkCoz5W8fYYONhXpjgPn5fM+s3OLCt8why0FEk5seKdVjtRlw
         7hDLsTZOAXH8b0jUSBSk9ROWJjrbE+WH0SmnPuERTsPiySSW42VjriQyorAdEzYwh2QE
         GEpw==
X-Forwarded-Encrypted: i=1; AL+hErEQr9fk2iGaI9MW/kmqMzobOAhaFVoxNkF3jrQ2+DfXBRYNHV/5MmaV2zneE0IOYgVpUnJGeFx87EPS9u4Qew==@vger.kernel.org
X-Gm-Message-State: APuU4Z+OE0GnzIHRgKnIK8YSgBZntUrf0CDPiXU3g21SJsdsbY7OQlJ5
	2mhqvcBGcCh3IH40aPb8lTM+bz2CTd+ypUjAAlhR5lzK+XsTS2PV+URB8imncOC6D60N0CGVdTP
	L3+WLzg==
X-Gm-Gg: AZFdTZd6qhJDJ9xD83dOFBByEAJQ2zx0cZL3m8VeNeu6lLcfxs//Xb0f1uOk9x5X6vD
	HPhtIHLqgkOqp5AZX2/ggKY75C4x7j0MINvKl40wxW3Bz9hm7BmWm8AoVud5agxzQSV1X6VnGfh
	UQfTqGE5oSUFvfJoICNuiBsmk/1Oa3ofm0vvo+pc2ewZx6TUzEWdYMK4M9Ycts9Ol4mNkkunPKw
	A2lvmbUouDPIg3xiYeA2d8LKV6lQJhpFgNxLz+apygsl8vQT+jakWYftxt4XVhdGEQgzVfVVxKb
	o2nIG5NPQbgu87wmS3lwRCRg6I/DkCUpl9uMIjLeamhG08Js4NuurYP1RMiw3CCasxi0x3IrhQl
	VVGcUqswmMnKcKP9kYmAysJKvkNl9uHQrvR+J9QugtPWJPu+d6SO0IabbPuyTS5cg3wYhkTTAsA
	FFGJ3C1CI7YM72aSLiPrx6ysFwQ2my0+jDUQS+l0+JGeTFGgSUV7icsp8NtrwAtTse3xdeC6mlC
	PjPsMZSHYraLgoimwRh7L70E01s8fLo6mEKg3w1Vp/0fhOctUbudhTvWvcM8T0W+G6nUoA6Ody3
	NUNkB07Sgkeq5HloYXx0hDO2spTPnXgad9RxyiQLY7WFV6raqgakhliVZwIlZ/cCXShLvC7tIwn
	zS9UkPnyO38F0tk1HHFEE1z4vWEyqRo1Z14PdbbsF4cGjmyhMhTVoQ8LtzL3ltEUw7SAGdj48Tm
	62ni8iH0YN6giKeblffDq+9n8idEwtkXE/j0r0z5Pwlg3C2VPtN8NIAWE+axBvzBWVgKFEnNTpe
	zwQnCkjNpi9nNqJYj5VLxf57XlIkseFIHQye8cl6OjYgSsYwz8qnqGP/KTaLSfwxy4h7AqVmztQ
	dH8Be3Vmj5MM9Q+WVzlIV3xCzKolwuF/VGDqPnJGdQ==
X-Received: by 2002:a17:906:ef0c:b0:c52:3394:f56f with SMTP id a640c23a62f3a-c52621c01f2mr256564166b.17.1796421006601;
        Fri, 04 Dec 2026 13:50:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513dea.dip0.t-ipconnect.de. [217.81.61.234])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3805a6sm167332766b.28.2026.12.04.13.50.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 13:50:05 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: karthikeyan.periyasamy@oss.qualcomm.com
Cc: jjohnson@kernel.org,
	linux-wireless@vger.kernel.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	rameshkumar.sundaram@oss.qualcomm.com,
	baochen.qiang@oss.qualcomm.com,
	quic_cjhuang@quicinc.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	quic_bperumal@quicinc.com,
	kvalo@kernel.org,
	quic_pradeepc@quicinc.com
Subject: Re: [PATCH ath-next] wifi: ath12k: drop decapped frames with a source other than the station
Date: Fri,  4 Dec 2026 22:50:07 +0100
Message-ID: <20261204215007.13736-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <bb9e02e9-6738-4aa3-94b5-817d01c3a747@oss.qualcomm.com>
References: <20261122210809.2087836-1-julius@bairaktaris.de> <e019d2d7-de8d-44aa-8fdb-e6770938c409@oss.qualcomm.com> <20261128115312.428133-1-julius@bairaktaris.de> <bb9e02e9-6738-4aa3-94b5-817d01c3a747@oss.qualcomm.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 11/28/2026 6:54 PM, Karthikeyan Periyasamy wrote:
> This frame report as address mismatch error
> "HAL_REO_ENTR_RING_RXDMA_ECODE_AMSDU_MISMATCH_ERR" in the WBM error Rx
> data path. So no need this code change in the regular Rx data path.

ath12k_wifi7_dp_rx_h_rxdma_err() drops every RXDMA error code other
than UNAUTH_WDS, DECRYPT and TKIP_MIC, so such an MSDU is freed before
it reaches mac80211. I withdraw the patch.

Julius
