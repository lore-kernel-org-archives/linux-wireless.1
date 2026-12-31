Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721039;
	b=ikMOXkk+LhMot86CN5xAYSsaviqzjC36KRybuj41jn1FTPqxJuk9Q5253j9hghMsO2SZ
	 NSjubHu+5asR5Fxcf73u3haKa2xieyBWKPXYYq9sylyNyKurXzOG9MJmah6qeyolLiBim
	 ZPxEhhS4w6NQUl3owL746vFK01aCYTxEwP+cyf1J81c2Li40c4ssCoJgdTuS5QfZihAE8
	 NyUzzRxLQgD96KvP+lOKoZbfNUOuD1OXJ3dP0f/wad/wkv7bc5PQ3M6wqM8huJY43nNi1
	 A0drHaqQMrXn0xfMYR5lVpHeCQEy8qJQSls/7xcPxB+wfAKJIwi/ZWAmuYJp5slZBuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721039;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yBueQ0LMHZqDRBzeW678+QQjy1Tv1Uew59ER0t/zjOk=;
	b=oNrM89dqzESITsTvb1nyTLkZT3gez8PEslyTtBwLriff5HutJfC5P5DHY05/41k+H54X
	 xJlve6/Ts9x7f5jlkwuIv1QtK5WCA6g5rJXPIdbK8JvyFDiAs2GVy++Mt5sddbZBwv+vh
	 c4ns8YgLp7wJMrda9fctWen0kPaszUTzDza/ShRm7hV9juh5OcmoygipK6hXMh8SDisZh
	 mM8yeCFQhrzgQE4RkqgMQ2kKj9EbI/EK3MzIZB0WWIFcpwh/M7qkrt8QRGudaiQvbft8I
	 8MkPwf3Y7mrvvdee0FRNlBgZoTL8dDhXiAgu98TmSrX9m5qSyayBxBibmFuHRgV+0ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uIfMqNEb;
	arc=none smtp.remote-ip=95.215.58.2
Received: from out-2.mta1.migadu.com (out-2.mta1.migadu.com [95.215.58.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6613E606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 12:43:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6613E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uIfMqNEb
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=yBueQ0LMHZqDRBzeW678+QQjy1Tv1Uew59ER0t/zjOk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798721036; v=1; x=1799325836;
 b=uIfMqNEbQ30vhVKpL3uFMPprGwKnoy9F0Sm6he0a17t/e+NGCxOgxacHGkjaIJOktQ+F5P98
 czThgjL64l9lYJvxT4fc1f8QGiqdbccTSWDMfe6YCvf3sa+/KfePbL/pSxLpH2pbWPYPIq3uFJ4
 /QQj35n8PQ1nF4BMGJJ8//OI=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1eadb318e42a36f4;
	Thu, 31 Dec 2026 12:43:56 +0000
X-Mizu-Trace-ID: 1eadb318e42a36f4
X-Migadu-Flow: FLOW_OUT
Date: Thu, 31 Dec 2026 13:43:51 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: Abdelmalek AMIR HASSEN <abdelmalek.amirhassen@gmail.com>,
 Ping-Ke Shih <pkshih@realtek.com>
CC: linux-wireless@vger.kernel.org, abdelmalek.amirhassen@gmail.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_rtw-next_v2=5D_wifi=3A_rtw88=3A_8?=
 =?US-ASCII?Q?822ce=3A_disable_PCIe_completion_timeout?=
In-Reply-To: <20261231124023.7090-1-abdelmalek.amirhassen@gmail.com>
References: <20261231124023.7090-1-abdelmalek.amirhassen@gmail.com>
Message-ID: <D05861DB-15B6-41E8-B161-43DB404F5191@linux.dev>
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

On December 31, 2026 1:40:23 PM GMT+01:00, Abdelmalek AMIR HASSEN
<abdelmalek.amirhassen@gmail.com> wrote:
>On a Lenovo V15 G4 IRU (10ec:c822), RX DMA can get stuck with a PCIe
>Completion Timeout while the CPU uses its deepest idle state.
>REG_RXPKT_NUM stays at 0x00080000, and WiFi stops working until the
>interface is restarted.
>
>Disable the completion timeout, as the vendor driver does. With the
>screen locked and off, RX got stuck in 0 of 5 test rounds, compared to
>12 of 12 with the timeout enabled.
>
>Debugged and written with help from an AI assistant (Claude Opus 5.6).
>
>Signed-off-by: Abdelmalek AMIR HASSEN <abdelmalek.amirhassen@gmail.com>
>---

Looks good to me,

Reviewed-by: Luka Gejak <luka.gejak@linux.dev>

Best regards,
Luka Gejak
