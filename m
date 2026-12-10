Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943248;
	b=d+Jo3LWCNFC8fBxF9o/2DY6eJ5mCvAk0iezdrLDNyr02353rmid0BQGN/bB6TfOU7f3g
	 SeGdNvllS7GIDmZzFAXZZspuvcJ/hZwg3MYGsuvWQ+vsDM8M3t2nOJ7ylWTH5ysox3GGH
	 Lo+cSQJVJvajTWo4LwRAh1K9kPzDOxllmBG68K6R9qn3tIIYTFsJOSSgNOYee3rXaqlAw
	 QV7q/+0jO7IUPMMuJKM6bidRKduQcoAIwP534Hj5LRKOitDOVpcDseZiEivFknnz/37bE
	 7dVNKSdYElQsUq44qarhc18KiG0e+uNjS3wk695G9OI82LiOpWqyo6/tyvwx8toq2CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943248;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Zux+3mu/9XPkql7pkw2ACMoAnJGfDHEYA95tOdtdxCk=;
	b=iPoyHNL/bMqB48fcDrVxNb4XWeMon+4HBGrDfRGLIsb8jTjQmYVzLrxUwl1cXtPtkhh7
	 x2JopayA6JwWZuw2U9VVNNKoYSnl8wP1PqL303B9in/naLbVu+rp49u/sOeujf7KZAcsA
	 MLeoNRtb1EAaNXfieQgIZpEUNkH1YFrL62FWKKaep6yXKE4Xpz2hqoisc8OlhbffkeG3e
	 N+eMtTUi6qmuc5zXdHWz4Z4KJq+drMDyMBd3mWzRzL0kDCo96OJ/dQTJ+rFKt2tjdtv1+
	 wnVOaCNMtlnyqcbwbeb3oLwGFqyt/Twvu5xecfcP5Bu1K7n8lBiGtQSDhR4NVVFLYrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pv1SF3MM;
	arc=none smtp.remote-ip=95.215.58.105
Received: from mta1.migadu.com (out-105.mta1.migadu.com [95.215.58.105])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3493606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 22:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3493606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pv1SF3MM
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=FVwCYKcmJ9Rbhcmap56JFb8XMql2IcbLjwE+wtxY8as=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796943245; v=1; x=1797548045;
 b=pv1SF3MMl9x6+JGzdh1C+/BQX83/tTXfRmWnwJNsvlfOxEPUSfyfNxsPpQYsBzGNlsAtWyWp
 AHF3KXYQ7G0JCAou0DGmy12nXaiRrylL57f5ZA6MkLmVW8dlb2gCgkwYnzlhnGNvJLwEFQa4wve
 4T4Cr7jQ03F55H8+jNfO3Sdg=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 938789cebd3492aa;
	Thu, 10 Dec 2026 22:54:05 +0000
X-Mizu-Trace-ID: 938789cebd3492aa
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 23:54:00 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>, pkshih@realtek.com
CC: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com,
 christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v2 10/10] wifi: rtw88: add 8189es SDIO driver
In-Reply-To: <010001a25ada23b5-133823ef-08fb-459f-9390-2ead63e7044c-000000@email.amazonses.com>
References: <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com> <010001a25ada23b5-133823ef-08fb-459f-9390-2ead63e7044c-000000@email.amazonses.com>
Message-ID: <B26717C6-4A9F-449A-87CC-01B4342A1E8E@linux.dev>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Alex,

In addition to Ping-Ke's email regarding the Kconfig.

On December 9, 2026 12:49:35 PM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

[ ... ]

> +     help
> +       Select this option to enable support for RTL8189ES-based SDIO
> +       chipsets, including SmartChip S9082C SDIO (02e7:9082), a
> +       bit-scrambled RTL8189ES derivative.

In my opinion the help should say that this driver currently binds
only the SmartChip S9082C SDIO ID 02e7:9082. The current wording
reads as support for the wider RTL8189ES family, but the ID table
only has the SmartChip entry in this version. I know Ping-Ke said he would
prefer not to edit Kconfig in the future, so I would like your and
Ping-Ke's opinion on this.

Best regards,
Luka Gejak
