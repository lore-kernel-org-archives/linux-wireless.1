Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797796206;
	b=yHWnzWIf6sHqZr+1j5r9oj7WPEb1GF2eZV3RS60PkxAuAV6Hv0gLdim9W9ufrQbGKWCW
	 gWDKZrOcG4CEWjy/IuXXVXjKatzvU4lOzRRI5nRqXcBWXJFTPSnk0cqll4Y/p/5MXSXQ5
	 hy+O/qyeKaJcXNRjUVm9Q7TnUmcvHhelJHgJFZibRKaF6ny9envoU1vYs0nKJN3/NI1o0
	 08CufWKnm29GOW9ImMBqKVkryj+wAWTHLZ9EpqeJf54j8a24Y5dxgzp3uhWNmDkRch2v8
	 eKCyHoIIsWXt1UyB0mgGOVB87ElrR5KnSVuZRTvE5i5HdBApRpf0OgFxnX1z5soj2ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796206;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dm5WlIun93gdhGROfL2fNhk+s5MJouVho/FXCiCfD/4=;
	b=cZqdJBgAwzCT8UCo3w+opl4yPXEFfCJ5LUHATO3FoimwXGzjOh0d8UPUgTfpJJm/JIXs
	 hbmkCKuSE2xOORZRTKDq6sw7ac6AwQCgqMKcAjEZM5VKdw1vPBZC/yowC6868DcuQfHsT
	 MlqoafvWnevHrNArrN0zjm7cFLBzoDkvxHn2yu6a1aXiXMhKx9VD5nj/cULsDFhZBkGnZ
	 MQnpbeDVXG0wZdlCB7aW515EO5eG8cc8PRCme5ggJyVKvi6ELKyXKKEtJwhktvHVCGzs7
	 7HswjtTgJKtgar33+AGYzkDmCvrS45+4VGPCMyZuC5yykqQxbM19HZP/PoFErXzQXdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gBlo8Upk;
	arc=none smtp.remote-ip=95.215.58.1
Received: from mta1.migadu.com (out-1.mta1.migadu.com [95.215.58.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 331C0606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 19:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 331C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gBlo8Upk
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=NocI8WJunOPLXeWGxBL+zf1pE9yAugjGwLLUemabuPM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797796204; v=1; x=1798401004;
 b=gBlo8UpkJoUbjL4af8BOOz2wLhm4xN/HVzs/A0xINyjasKP+I4bPJR4qOE7XN1rb+nMAYbZS
 C9QSbWFVeW/e2JrDyytjjGq5DDUe6L4LwkqMjDacpGiw2gfao1Tc7Q4zljKdgk3B7Sxu2wq2jDo
 nIePVd6qPH+mnkEZpIeTqkOw=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1f251814f827075e;
	Sun, 20 Dec 2026 19:50:03 +0000
X-Mizu-Trace-ID: 1f251814f827075e
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>
Cc: pkshih@realtek.com,
	linux-wireless@vger.kernel.org,
	rtl8821cerfe2@gmail.com,
	christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v5 05/11] wifi: rtw88: sdio: fix TX padding offset and status ordering
Date: Sun, 20 Dec 2026 20:49:58 +0100
Message-ID: <179779617247.142450.1760110754246602951@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <010001a293001db6-7953c60b-2545-4e52-b164-f19f05f8c1f9-000000@email.amazonses.com>
References: <010001a292ffa5da-a9168576-8108-42ca-846e-e0b950545b67-000000@email.amazonses.com> <010001a293001db6-7953c60b-2545-4e52-b164-f19f05f8c1f9-000000@email.amazonses.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Alex,

Thanks for the fix. One comment below.

On December 20, 2026 10:29:48 AM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

[ ... ]

>  	ret = sdio_memcpy_toio(rtwsdio->sdio_func, txaddr, skb->data,
>  			       write_size);
> +	if (!ret && indicate_tx)
> +		rtw_sdio_indicate_tx_status(rtwdev, skb);

It would help to document the skb ownership in rtw_sdio_write_to_port().
With indicate_tx set, a successful write passes ownership to the
TX status handling. In the other cases the caller keeps the skb.

Best regards,
Luka Gejak
