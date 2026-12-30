Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.60
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625855;
	b=Bcrtr/kIlSt8S6LUxCoY5dkJkK9ScIyJUn13We9NR9HVs2eZml2m+io2FFZUB/s+sf4Z
	 NvQoDdPHfHwZPP4euS0puqrFPNn9RuARDbL3cSdlvVr8xElJCU96ekuH79kRLQZJsb5BF
	 xkau32ohsjfmo7UOe5UsGYHss+8Ekd1Q/n4qhanpbD9Bbu+gevcheIvM5cbU4NNEh0xnD
	 LdvskVp84goluofUYQfAzWhjt6/PJAio0Sp5Uz61NQnEqRalbrq+nr8L4ci9ulV2xCrD1
	 MOdYvBaJGTlnscEm13q1JwNDK4ixqhZ5EbKW46mNz72qnhIl4ldtMiq7o1sqR4HlSXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625855;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vLT9o+bE2q9sVz7AoJ5hjNJDE1WsjoYQM2qpjWMj9dE=;
	b=ez+4JwuUFyGuKBVud4RKPlu0cVTmEHQFqQrDeDAIBc16uCBSI8UkWg8RUjW6aXeaU2qz
	 G9Z3QmN2Vqu5Ko5Ss5DnUbA9ehHE79FqkgByZLS4QVulSVkLYMqfcyyAePJvBWQyV/buY
	 lgQkvuy+/hOCZr+DtYckTLkNNxuUELi9qeEhTJyEwOAXvs5OMNLj+MlidiJh6VL7/BDUV
	 p0zT3U7et2nCLfFlhumBqSjJMYAHUcrSj8TCVkXbz6L49ZcB8DoahAZtlQDRDjtuPGvwW
	 mW9pI1J+RkRaNT29hccQQUZZIgt/QipuMidmXvvOwokuzCkLD2xyXJduS2+4v3eCIRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I2cqrmBN;
	arc=none smtp.remote-ip=95.215.58.60
Received: from out-60.mta1.migadu.com (out-60.mta1.migadu.com [95.215.58.60])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E49606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 10:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65E49606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I2cqrmBN
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BsOcv/m3LuG5fmMiBhXmg39dDsyLQl3RcRGoIXsmpH8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798625852; v=1; x=1799230652;
 b=I2cqrmBNX2xfPYLiJjTxJlHZUJN8iv9YGHTD+3sbqn2UYZA4N+0an3/8sfThFw6oBOG9JK/6
 PT0xa8oTU9hG6Ez5jTkhAQbygd2cW/UBSECxQjR6RZ4eAQiqktnVcnupd6q1HOE0QHFm+NiM04o
 rUymVkQTzQg+C8RrEiJIFrVY=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 55ad5369864cd339;
	Wed, 30 Dec 2026 10:17:32 +0000
X-Mizu-Trace-ID: 55ad5369864cd339
X-Migadu-Flow: FLOW_OUT
Date: Wed, 30 Dec 2026 11:17:31 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: linux-wireless@vger.kernel.org, Bitterblue Smith <rtl8821cerfe2@gmail.com>,
 "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
CC: Ping-Ke Shih <pkshih@realtek.com>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_rtw-next=5D_wifi=3A_rtw88=3A_pci=3A_D?=
 =?US-ASCII?Q?isable_ASPM_for_ASUS_VivoBook_15_X540UAR?=
In-Reply-To: <d832464c-e80a-4b68-9f41-fb60242c7a93@gmail.com>
References: <d832464c-e80a-4b68-9f41-fb60242c7a93@gmail.com>
Message-ID: <3C47948C-8AE4-4E9A-8921-98C89303289F@linux.dev>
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

Hi Bitterblue,

On December 29, 2026 10:11:19 PM GMT+01:00, Bitterblue Smith
<rtl8821cerfe2@gmail.com> wrote:
>A user reports errors which go away when ASPM is disabled:
>
>[ 14.489284] rtw88_8821ce 0000:02:00.0: PCIe Bus Error:
>severity=Correctable
>[ 14.489286] rtw88_8821ce 0000:02:00.0: device [10ec:c821] error
>status/mask=00000001/0000c000
>[ 14.489290] rtw88_8821ce 0000:02:00.0: [ 0] RxErr | Receiver | Physical
>Layer
>
>and
>
>[   59.194117] firmware failed to ack driver for leaving Deep Power mode
>...
>[   59.195208] rtw88_8821ce 0000:02:00.0: failed to read ASPM, ret=-5
>[   59.198396] rtw88_8821ce 0000:02:00.0: failed to send h2c command
>[   59.306182] rtw88_8821ce 0000:02:00.0: firmware failed to leave lps
>state
>[   59.309405] rtw88_8821ce 0000:02:00.0: failed to send h2c command
>[   59.912060] rtw88_8821ce 0000:02:00.0: failed to send h2c command
>[   59.915265] rtw88_8821ce 0000:02:00.0: failed to send h2c command
>[   59.918461] rtw88_8821ce 0000:02:00.0: failed to send h2c command
>
>Add a quirk to disable ASPM for this laptop.
>
>Link: https://github.com/lwfinger/rtw88/issues/471

On top of what Ping-Ke said, should this be Closes, as it is a bug report
with a patch addressing it?

>Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
>---

Either way, quirk looks good to me,

Reviewed-by: Luka Gejak <luka.gejak@linux.dev>

Best regards,
Luka Gejak
