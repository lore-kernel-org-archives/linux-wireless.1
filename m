Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199692;
	b=zKiImMUcFK/SwIHM+n2p2HXdRaD4yI23fGNwi23bWMFl3JS7lCghVGb+Y/7l//R2ROzS
	 rH4dKwGIr94KoQc3JhyrOeNocJhoyVWtzGCB6zvabzamptzOjKbrfpSrLnLvIxwWVqeiE
	 gsMBTh4lAbLxvqo1zoFUzQTIl4vGbJCFRdkD8f+WFaQNm5VmEJGwzo2IShhiC74wKpGMq
	 +R8IP5Nei3ECWLPWVpaphspfwBZgDwxzohemhN0uZaxY8skpLBCf/ItJBzFfzJJ7C1aNq
	 BxHv9rLLd/zCqyLRI76H+nHJ3WqfT5mAheSYd9v0TlM7mX5GAx2tyxNRR3GdNdXXClA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199692;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/WEVhyjELOF1sR3QnJptSdSHPMbfwnypvCq4wRsGDAo=;
	b=RqsM9KmzrwUGMXC6GKTKUTTTUWzV7GuNcXacxrBCBWz8t/cq1gGAAeyMda4X658DfmOW
	 ffgRrGnvhnKyL5b1ThZZ7HCFx5a6T/qboN8hKAaC/4N2Kc1HlDq/i8TeRwuoUFDQQTCvm
	 OccJnAIdqpl4p5ncQg7ohCHf4VQHoAW3QJW3YNbrm+FMT3zp2S5YCprQL3gPAyk0ODmUS
	 v3+tVJ6q34OWWpAo/17OmESjtz0/xUdv0cfy1nuEJhMFAeZsvX+oxWin2pMuvAk+FKCrv
	 GzUubq5pF6YT1orLD//CeqGaBhGJfEJ/eaEywLVAJYcAo+DwCynGZLSxsSbVTDjs61A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=R0K1lgQA;
	arc=none smtp.remote-ip=95.215.58.29
Received: from mta1.migadu.com (out-29.mta1.migadu.com [95.215.58.29])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22462606A32E
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 08:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22462606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=R0K1lgQA
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ZPAwi2DmkJJnMTj1ahsVZhTMGyzsILs2BCj5nMNT2bo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796199688; v=1; x=1796804488;
 b=R0K1lgQAeV5zbtBC8/iPNX+wj6B5CcyVPkTiDI7kW9CD3HoLQWBDRHi0uCSfYPusqGm2zb8K
 lNm6tn/et15qmQgS59ToCr6kMZEhJsB96gjSqvj6MhOgp4a88q4iAEVN4W0VSadZXENxBScoyog
 Abz5aY7xZ30cTYwruMp4D6Zw=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dc54b056fdceb768;
	Wed, 02 Dec 2026 08:21:28 +0000
X-Mizu-Trace-ID: dc54b056fdceb768
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>
Cc: pkshih@realtek.com,
	linux-wireless@vger.kernel.org
Subject: Re: [RFC PATCH rtw-next 2/4] wifi: rtw88: add RTL8189E and S9082C register tables
Date: Wed,  2 Dec 2026 09:21:23 +0100
Message-ID: <179619965974.61974.3059198482799944021.rtw88-rfc-2@linux.dev>
In-Reply-To: <010001a233726efd-88d2966e-2ffa-4474-818c-4d39a1535fcd-000000@email.amazonses.com>
References: <010001a233720ab3-d59987f9-b708-47e2-a41f-9de0d594b375-000000@email.amazonses.com> <010001a233726efd-88d2966e-2ffa-4474-818c-4d39a1535fcd-000000@email.amazonses.com>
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

One comment on the register tables below.

On December 1, 2026 9:11:07 PM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

[ ... ]

> +static const u32 rtw8189e_mac[] = {
> +0x026, 0x00000041,
> +		0x027, 0x00000035,
> +	0x80000002,	0x00000000,	0x40000000,	0x00000000,
> +		0x040, 0x0000000C,
> +	0x90000001,	0x00000000,	0x40000000,	0x00000000,

These MAC, BB, AGC and RF A arrays match the S9082C variants. I think
RTL8189ES needs the Realtek tables here. The parser reads the board
flags as RFE IDs, so branches 1 and 2 never match RFE 0.

https://github.com/Neur-alx/s9082c-linux-driver/blob/117ecc26c8c6b470cdeddfa9239c176dcadc83db/hal/phydm/rtl8188e/halhwimg8188e_mac.c#L227-L273

Best regards,
Luka Gejak
