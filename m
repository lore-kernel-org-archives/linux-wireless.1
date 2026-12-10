Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916304;
	b=32o0eYfDHJSeJUtpZ1W1hB8FCIzR+ViLzbNr4YHYV9tWi2NlyTYZyqBFR9pi8Si+01nX
	 vNhpitBLmRRYP6xTO/kKk0ljabq7PqE5PsPVJHuLGgzWArY2eKIpndH5DmqmfFXflUVHJ
	 EV4LcEO03VFcsdjMoqEZp3G+y+YXunxNPKkFnROgeGE1pG6EBM6AwX97fSnK/FDZ3cAoC
	 BppwdrXzNRCpsX70S39nrgKD8CM0L5JRl2xWMpo6vV3emKTEOn0vv5Zza7ST221Ql7HpL
	 ZHCPnIw1XuFij2g+eWl7/O8fCUEjABl9qsI8UGSCFExeXufH50TRAIP94cSoE7Og2vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916304;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=T0EoAq+86yR8C5dkL6Mbh1V7XinHiryMcWAij8MUFt8=;
	b=E/XHHDqMTGaS0uwYaiOslMAbr4ugKWv2ylh8vfapOlvtiNbBS+vo6HmiQXzImQTUKCyH
	 8fhP3+2ieNoB+DoHtAfPCO8iDAlBYXK0GTOvKxlY4LmMPWCsbQ1f6WP70HLYC6htLaU1n
	 XXtDwJ/QJGPXfF7dHOexMB3Kdltp4Yxl8Pzs3ek+eJkr9LOw1NVquS+IzNPM0envzsVcm
	 KRAELRgrY9bwLA4A2tNXMmkhzpjN+X9BIQZLp9VJYE3cw9w6WzuUaNVI5TC5laeAnZxqN
	 q9PykGsHXuHhIKA1sWmSBxmMO61WHG/XgkP6bdxhMjBzKGnmjZ681w/23jL8/F/WNwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hsC7x7sO;
	arc=none smtp.remote-ip=95.215.58.185
Received: from mta1.migadu.com (out-185.mta1.migadu.com [95.215.58.185])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16DA9606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 15:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16DA9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hsC7x7sO
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=T0EoAq+86yR8C5dkL6Mbh1V7XinHiryMcWAij8MUFt8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796916301; v=1; x=1797521101;
 b=hsC7x7sO8UWMMnJ6BFfzWr0KJovCK6TrEcHv24158+fYvaVkJTkB9gB+eqzfqkMhi3NC0TX3
 jwnwkVpQJJsdSwP0247OUxwD4Yd+T0AqjxjEdRdJK4b5iM70ilTrbYABTwCA3PQ8p35PZqjCgb5
 MRBjRvmQGJojWzp0l78JZY4w=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c148ede723c0a85d;
	Thu, 10 Dec 2026 15:25:01 +0000
X-Mizu-Trace-ID: c148ede723c0a85d
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 15:25:00 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: "Luka Gejak" <luka.gejak@linux.dev>
Message-ID: <98c1107365e33eab343e7690934b7762d31496a2@linux.dev>
TLS-Required: No
Subject: Re: [PATCH rtw-next] wifi: rtw88: sdio: reject RX requests larger
 than the RX FIFO
To: "Maoyi Xie" <maoyixie.tju@gmail.com>, "Ping-Ke Shih" <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, "Maoyi Xie" <maoyixie.tju@gmail.com>,
 "Martin Blumenstingl" <martin.blumenstingl@googlemail.com>
In-Reply-To: <20261208-rtw88-sdio-rx-len-v1-1-dcaca0b3067a@gmail.com>
References: <20261208-rtw88-sdio-rx-len-v1-1-dcaca0b3067a@gmail.com>

Hi Maoyi,

On December 8, 2026 3:51:42 PM GMT+08:00, Maoyi Xie
<maoyixie.tju@gmail.com> wrote:

[ ... ]

> This adds one check per RX request, not per packet. Would that be fine
> here?

It seems fine to me. The check is outside the packet loop and doesn't add
any SDIO access.

Reviewed-by: Luka Gejak <luka.gejak@linux.dev>

Best regards,
Luka Gejak
