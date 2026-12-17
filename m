Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542029;
	b=QDPWGlkBSlheEScOaNYSpF2pGXiOad17hD6QlD2KfFkk3MAHJzsnh/RYz78o/TTnYAui
	 wqVUbPFC2TVLILnZTUf7IcWbqkT0H/rGpeXQZp3C8nIM0FdXSJNc+SMNSrr0IKl+KfxKS
	 /TV0oji+NJ33m0nfgLBrYiuPrTi1/0oOsThvu3wyS011CaI51XHIEsqoGGVCZwZ+8Sx3l
	 38Fs4m9/hAMsRG0Eo1RuKZewhmqfWgMkxjJKRqtjxVe84+2Umugz3kt+gg9JaWeZcJQbo
	 G2Zo9SCJnwWcSGwfrH0o4x6tX36NUgoRmdSXvel15v8JgYLZ1JHqHYHVMQqcirK1UFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542029;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Date:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=ChMzJJSvdH/Mx/hUKZX1LUAKTM1ClVN3n7QiL3QAOd8=;
	b=m+w+jAxwJT90JYkoTh0v8suAhtJ0kEGK6QNKlk/At6JYdMmL3led8I+nTKP1MjUD/Xr9
	 sgHW6OOr+fxq3aT9AAppQv4ApyLqVUH02Y82bxtuOoRV2EsF0u8xmKr/VdelCfAnDe87F
	 oXwphkJRVkt/1OGgeAgcLPAuL3rgniDAILJbChbPzowHo+TgR9ofS+7DMDyzXA+5AIPhy
	 b51ItP8nXBZghugxksMwaWdBoM/6SbZjamaFUigo0mKiRYwr2NFx4BD4cAMG0+sASROgF
	 Xv4JFWFg/NsT9m8kWDCtweZGbqdL5NauYOL1RHkoCtaBczOY0xaASMnDg/EkbRuRjkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nfE0pHcr;
	arc=none smtp.remote-ip=95.215.58.86
Received: from mta1.migadu.com (out-86.mta1.migadu.com [95.215.58.86])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 797F0606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 21:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 797F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nfE0pHcr
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MI25idBbjrsiw7RsKLhQeBhKaIDlDOGhdsXve55Z1CI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797542026; v=1; x=1798146826;
 b=nfE0pHcrOND2Rxw7zXqE9aokXLMqJmTBrq3L1k7zcS9CLu5KVEtRWSeupTov6bLZ4EWoXXmF
 UPbkgCRDQHY4MLWkc8a8uxzIDKFNt71QmF4bBPxEVusUN+Ou0LpfJ2bKj6T4HHw4N6Nw/8jtECU
 v9flM78D+r8tqnWH9JV5gHto=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ae49493515e849b3;
	Thu, 17 Dec 2026 21:13:46 +0000
X-Mizu-Trace-ID: ae49493515e849b3
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>
Cc: pkshih@realtek.com, linux-wireless@vger.kernel.org,
 rtl8821cerfe2@gmail.com, christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v4 09/11] wifi: rtw88: add 8189e register tables
In-Reply-To: <010001a27b7c1088-78780386-4b98-431b-8b7d-b7c963e732a4-000000@email.amazonses.com>
References: <010001a27b7b3efd-ec8d8a59-2e97-421f-818d-91cb225ccf26-000000@email.amazonses.com>
 <010001a27b7c1088-78780386-4b98-431b-8b7d-b7c963e732a4-000000@email.amazonses.com>
Message-ID: <179754199626.144350.12053763864537735102@linux.dev>
Date: Thu, 17 Dec 2026 22:13:16 +0100
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Alex,

Thanks for updating the Realtek notice. I went back to the vendor
driver to check the source of the power tables.

On December 15, 2026 8:54:18 PM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

> diff --git a/drivers/net/wireless/realtek/rtw88/rtw8189e_table.c b/drivers/net/wireless/realtek/rtw88/rtw8189e_table.c

[ ... ]

> +// SPDX-License-Identifier: GPL-2.0 OR BSD-3-Clause
> +/* Copyright(c) 2018-2019, 2026  Realtek Corporation
> + * Copyright(c) 2026 Alex Novak <neur-alx@agentmail.to>
> + *
> + * Register tables derived from Realtek RTL8188E/RTL8189ES vendor HAL tables
> + * (halhwimg8188e_bb.c / halhwimg8188e_rf.c) and tuned for SmartChip S9082C.
> + */

The power tables match the PHYDM files in the revision linked below.
Those files carry a 2007 to 2017 Realtek notice and specify GPL version
2. Is there a source that grants the BSD option for these tables too?

I also found the matching MAC, BB, AGC and RF sequences in
hal8188e_s9082c_tables.c at the same revision. It would help to list
the source files and revision in the commit message, along with the
vendor driver version Bitterblue asked for on the RFC.

https://github.com/Neur-alx/s9082c-linux-driver/tree/117ecc26c8c6b470cdeddfa9239c176dcadc83db/hal/phydm/rtl8188e

Best regards,
Luka Gejak
