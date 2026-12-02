Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201773;
	b=lNclEqHzFNRNlED0zYyYmggBfEtITrp7Chr3AdguYOBMvpAbRvf15Cge/NBdPbVv4vfC
	 7oBVd+IV7vjNBCVqFBvc00sDrZH/Fb5ymUvStFYvwbiJwJts8xQK1GxOwsImzEa7xdphi
	 aoZbzI60pQ+Zt0gThAFtEm5UfAEa97vnHmBjaltT39T6N4QncuLM9iZ1sLFRWtuTm9biH
	 MLdaov5Br6b0odnbUsf6Upc/gF3N2DuZyvKEN3rjg08I7QFZLR8vgcre2tZAAP51imobx
	 MYel7Lp2eOPgCAeh00pQ/banlEoO6tFQSRH6ICZeJOprwgRt/uxscMwEaMKHqxWiYsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201773;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XZhkeXZHmyIeApJspoZvXew3iXXI/2ChbxQXNT6uY4E=;
	b=fobCCBKmKNlzGnd/p63QuzjHg0CUn5eVOO7LAe1EQrzAgo1uv0V1OC77FzBLp+SlbBZY
	 kTIBUwMHUd5zQ0Qt0/1jcaaSxKul1bG8b9TRowXUFslznmGf4s/1on0jkfktT27h4s4ql
	 k6MiTKlQE35+Fx+hbUvB6uabfKHH6WQOZR/xTBVoflX/Uav4TZTXUaavVkhU/RiTKMr4C
	 w5DMgrxczbDTvw50ewkTpc6Cw3N0+JjbAYZHqw24jBap0VxlylzhJiFH4xSr8W9Yv0OFO
	 UUIHxqcufB/RyDr5mgy9jaIvnwLvLmeHK9+VPptrAo4lSDyA8L6ADFydAy0lgHdS6WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ehVnpBls;
	arc=none smtp.remote-ip=91.218.175.183
Received: from mta0.migadu.com (out-183.mta0.migadu.com [91.218.175.183])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76FB3606A33D
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 08:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76FB3606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ehVnpBls
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=/0shHUIZTeoGwDgqfIDAszK6evyt1v+WziS7Ipox6+g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796201770; v=1; x=1796806570;
 b=ehVnpBlsu6mYMwNWansZzsZq3ZEg+TvO87gToGHPzw8iuRp8oyk6m6N68ktW78G2SyiHs1GX
 0t0DTMdao/N/7t3TCxqeOoqSovuyfONn/UZoW3Lh25gzaqtxpkPtIdWFX3p6IPJ319k+zHgwW6G
 8x0B5SFe3I9NPhioUV/WPVd4=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dac9ff2f5857da13;
	Wed, 02 Dec 2026 08:56:10 +0000
X-Mizu-Trace-ID: dac9ff2f5857da13
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>
Cc: pkshih@realtek.com,
	linux-wireless@vger.kernel.org
Subject: Re: [RFC PATCH rtw-next 4/4] wifi: rtw88: add RTL8189ES and S9082C SDIO driver
Date: Wed,  2 Dec 2026 09:56:07 +0100
Message-ID: <179620176114.66578.8527584993190142569.rtw88-rfc-followup-4@linux.dev>
In-Reply-To: <010001a233729e69-b2b9f406-3afd-4fef-ba98-8ef74e920c50-000000@email.amazonses.com>
References: <010001a233720ab3-d59987f9-b708-47e2-a41f-9de0d594b375-000000@email.amazonses.com> <010001a233729e69-b2b9f406-3afd-4fef-ba98-8ef74e920c50-000000@email.amazonses.com>
Content-Type: text/plain; charset="us-ascii"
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

One small comment on the device table.

On December 1, 2026 9:11:19 PM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

[ ... ]

> +		/* Standard Realtek RTL8189ES */
> +		SDIO_DEVICE(SDIO_VENDOR_ID_REALTEK,
> +			    SDIO_DEVICE_ID_REALTEK_8189ES),

[ ... ]

> +		/* SmartChip S9082C / S9082xs clone */
> +		SDIO_DEVICE(SDIO_VENDOR_ID_SMARTCHIP,
> +			    SDIO_DEVICE_ID_S9082C),

The Realtek comment repeats the named match. The S9082xs alias is
useful information and would fit in the commit message.

Best regards,
Luka Gejak
