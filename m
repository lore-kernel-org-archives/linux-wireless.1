Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.215
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626604;
	b=QlEugz8UxMvurfEZU0i9JpV/LlE5nAfFrJo+zUXdylQAYUfUgu/fj56dYiERMwg7mzBK
	 p6C5a/wwCMr1fDohVKRd1HpU71QhOd8VTi76na3IMm7j/K/lRxitGKhEVTU6JCri1ADOE
	 k0Nu7iySohNmbCYdEDaqNvJ4iyfMtfB5x8tUyufcXWm5srbel/NSrETN3P4BxAsy2K83a
	 Q4t7qE/GoBTBoMBl8lq/+XmLs9vSeDNK3xO0kcgcYo9HDAES4zGK539lsTw4tNU87+J/t
	 3zekqMXNM6r7rlVXG8hgTuo6KynprRczaZFPoUqmAViDDOSYKxLtb2oyJoGvHN4VktA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626604;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wGmqGhihV85aXrIQAkaHfkaH5sk92t+OoXO+mYeQ5a0=;
	b=g4bIGJ0sR27oN+eoScHk6Sv1KH2YOIsV97cy16kEl9USsmzlCymzcFKotnOIvNChSgUC
	 z7rCGjHmuthFFl1m3w7CMpdbgOmXyKfsnshLnvhHVAcF9o5zPxchHaReRBbINBiQSzJtq
	 zzD8kn6uFE0WEPMZEezx3Awmq9jzCeE+jQdXePpMss4gwyqxjPIE+AwjumqgMlKumTIbb
	 5govk8wyJ/lHy3SGbf1En4CWi6zP8Tf36Kd+WItSXuEgSVNcNzW4vj89BKpgbKr9riHJI
	 uGLawXuVvrqUCKcXwi/DZ8iMOdQ4EUv73wlQ8CpZzspkxm2SgsT1+GLkbHBivvNSitQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AE7mRICe;
	arc=none smtp.remote-ip=95.215.58.215
Received: from out-215.mta1.migadu.com (out-215.mta1.migadu.com [95.215.58.215])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E59CE606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 10:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E59CE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AE7mRICe
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=w1UvpsyizkfJhexepbWG3EJa7Da+gXBKLogpfWB7zP0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798626602; v=1; x=1799231402;
 b=AE7mRICevHONv1h4LfdMdiAEeq8k9OOmwQ6xIWr7jFeU6uHHgJ55egRcRCtr69XI6pMsbYSj
 1qMBXjboVVM5ke7/i7UwKgGjaWk35XETqIRkCLKSC9PnCQGpq9EAkEhHvFTo/GV3ks3XM12491P
 IStR1k4+Z0PRzpYN4rXHPbVM=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fd39845bb55d349d;
	Wed, 30 Dec 2026 10:30:01 +0000
X-Mizu-Trace-ID: fd39845bb55d349d
X-Migadu-Flow: FLOW_OUT
Date: Wed, 30 Dec 2026 11:29:58 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: linux-wireless@vger.kernel.org, Ho Jie Feng <hjf3108@gmail.com>,
 pkshih@realtek.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_rtw-next_2/4=5D_wifi=3A_rtw88=3A?=
 =?US-ASCII?Q?_88xxa=3A_Report_short_GI=2C_LDPC_and_STBC?=
In-Reply-To: <20261229124921.699650-3-hjf3108@gmail.com>
References: <20261229124921.699650-1-hjf3108@gmail.com> <20261229124921.699650-3-hjf3108@gmail.com>
Message-ID: <E57C9AD3-247F-4409-AD95-65E8C374E638@linux.dev>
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

Hi Jie Feng,

Thanks for the patch. One suggestion below.

On December 29, 2026 8:49:16 PM GMT+08:00, Ho Jie Feng
<hjf3108@gmail.com> wrote:

[ ... ]

> +     switch (rtwdev->chip->id) {
> +     case RTW_CHIP_TYPE_8812A:
> +     case RTW_CHIP_TYPE_8821A:
> +             /* short preamble with the CCK rates */
> +             pkt_stat->sgi = le32_get_bits(rx_desc->w4, RTW_RX_DESC_W4_SPLCP);
> +             pkt_stat->ldpc = le32_get_bits(rx_desc->w4, RTW_RX_DESC_W4_LDPC);
> +             pkt_stat->stbc = le32_get_bits(rx_desc->w4, RTW_RX_DESC_W4_STBC);

Since we already have rx_enc_flags in struct rtw_chip_info, how about
making it an enum that tells us where to get the bits from?

That way we could check for the descriptor here without keeping a
second list of chips in rx.c. We could also skip rtw_rx_remember_enc()
on these chips since we just read LDPC and STBC from the descriptor.

Best regards,
Luka Gejak
