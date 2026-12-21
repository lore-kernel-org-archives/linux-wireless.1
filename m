Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.90
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873148;
	b=G7COcGBn1xrrLpM+jPziGrNhZ2+pF/V+oqAMMLF+T5XxvxOH2t7QonLhMB/sTn101U42
	 ltFXYUoYUzVGC8gdJJDBkXCK1Ol2Su8zfg6Lihfts9oSp+KsuZkATQg+T/l6ShAFB8j3x
	 ZB+REFcz4wMAicmbN5ObWlyy368VjjtSqc9ZFONbfH38D/Asm6Sl0yh3SDariybtPEghl
	 OUcjFi6FSTv8W8faM5J0t4vne8waxAhWIIYwDaInNc0ptC7emdHLBaa2tXSc1/n1Vp4Xs
	 UW2dqChvJNqp4lVCbRiYN2hp8d4Chj+Tsb0JAdioc/T7kQF9+Bb9XtBSe/r1QqOiaTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873148;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hxcD8c8QkbKaKMT3PlOK/NvWOkpubd/T2klc+UuwnuY=;
	b=T1al0qFdFaLBs++8KS1ErtHifp+LzbhoXMPr1nTFvhrVuq4SFD9VymuE2oX6tQ9m9i9V
	 wXEkoYsGBzo7cKptn488X3CytZpIOR1PQ51dcSdo7Gvinu+j8pAaniUe/3fv/nFJl1w0V
	 wdx8YEjzqe+9NUkw/S/DSOJhSLtCyNQEKo4cT8Hv0XpBbe5sRvPMUqe5WH4Q/AdEKhatj
	 gdZIkoPqBSKC6tUMvohi8kTgLKT9fM6S5RD8cjb0mTeeqGgkBgLn6hemXUucKK6Uvrcp/
	 gfC1xvcYMa2SCeqOBWlVBhA4KlrZoXU8VPTSS8kybg06+iJIsnQuoZGp/g1FosHrCsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="dhE0dHu/";
	arc=none smtp.remote-ip=91.218.175.90
Received: from mta0.migadu.com (out-90.mta0.migadu.com [91.218.175.90])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5073C606A330
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 17:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5073C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dhE0dHu/
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=C0gz7Q3X+QPAZHxH92U08GGFm+xqK21zhCquWfZ73Ug=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797873144; v=1; x=1798477944;
 b=dhE0dHu/CRy6ZhfhS2DwNzmart5R1IropsLN2MByGWEit+qdw4789buFC6MMHu0hMzSWgRxK
 DlcJKmyu0c+EHlJY3lPOu8eIWy9Np6IOlzYWl7yi0/0onU5LDn3kdu+GnPPrJWSYGQnFUc7Gy/u
 kJqGbUqUtiKwA6ATXNxRGXBU=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id da05746389c8a424;
	Mon, 21 Dec 2026 17:12:24 +0000
X-Mizu-Trace-ID: da05746389c8a424
X-Migadu-Flow: FLOW_OUT
Date: Mon, 21 Dec 2026 18:12:18 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: stable@vger.kernel.org, Yuansheng Yang <0xbeac@gmail.com>,
 Ping-Ke Shih <pkshih@realtek.com>
CC: linux-wireless@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_wireless=5D_wifi=3A_rtw88=3A_pci=3A_f?=
 =?US-ASCII?Q?ree_IRQ_before_tearing_down_NAPI_and_MMIO?=
In-Reply-To: <20261221161029.557164-1-0xbeac@gmail.com>
References: <20261221161029.557164-1-0xbeac@gmail.com>
Message-ID: <62BC4D75-31E5-42D2-9CD4-931D1C4E75BF@linux.dev>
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

On December 21, 2026 5:10:29 PM GMT+01:00, Yuansheng Yang
<0xbeac@gmail.com> wrote:
>rtw_pci_remove() frees the PCI IRQ only after calling
>rtw_pci_napi_deinit(), rtw_pci_destroy(), and rtw_pci_declaim().
>Because the interrupt is registered with IRQF_SHARED and the top-half
>handler unconditionally wakes the threaded handler, an interrupt firing
>during removal runs rtw_pci_interrupt_threadfn() after BAR2 MMIO has
>been unmapped and NAPI/DMA resources have been released:
>
>  BUG: unable to handle page fault
>  rtw_pci_read32
>  rtw_pci_interrupt_threadfn
>  irq_thread_fn
>  irq_thread
>
>Move rtw_pci_free_irq() right after rtw_pci_disable_interrupt() and
>before rtw_pci_napi_deinit().
>
>Fixes: e3037485c68e ("rtw88: new Realtek 802.11ac driver")
>Cc: stable@vger.kernel.org
>Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
>---

Looks good to me,

Reviewed-by: Luka Gejak <luka.gejak@linux.dev>

Best regards,
Luka Gejak
