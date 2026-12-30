Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627786;
	b=fG/+EthgQ6TSDQr/+oJ8NRdbafiQldJxemG30ODxD5sve2dVg3GHgitn8zK3EGemcOt7
	 fwfp2E3EBU2tChuh7V5YoBtSQfIPgSZbEWNdi0k/gY0yY131FFgLGLRhqwItNP4LdRgZc
	 cjIHqgSjMoGDPPKG78ApZKXuKgJCksjxP732iAbjmt+c+f0dpJUBg+ZbVfHhOhV1Z5Saj
	 akLOcj1sAVgp/CqANCoruSvl9qYPuiH8sWNUpRoBafWL5Lv9B7SqumLowBwtwptvQQlcz
	 haVSpzyUcfNpCR93GFtx1EQvknjZeEV7Fa9bWXI8lGPiZeiaAjWWIBD7GHNYgfE0WWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627786;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qTM//cXA1mdNIJrwdEdO/XukgoBg5PzoLFtR+YRHIfg=;
	b=Ys1+9bs/bu+/hKBTruaJ3ye8qqfw24/0QrVa1P45gCDyh54+evqOq3dKORVn07bvvUNp
	 /VACIJYRKRWd2FCzZcMq4qsokFNu0+yYSWf/biicCZWcUPWUypw1MM8qrqjCYxeBg486W
	 AXPyCaTD/BRXx5M5AaDaQYSxpikJ+DDbKclLdTijMdztghAT26WXVEWDiDZUMPzOYSQvv
	 i5TzBGHE2n3sxjbVjDJ1Aa2JEOfdwmg5kVn3/LngCgRD95m8Bvk0N4Fp7SSGHVJxiLjqe
	 v1MvLCraXdkM5JD3c/qnLR5PQ5Zdf2h4k5DBPZ2eZKkZYOPijQfvosScfe1j3juP5XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YkcUUp7c;
	arc=none smtp.remote-ip=91.218.175.1
Received: from out-1.mta0.migadu.com (out-1.mta0.migadu.com [91.218.175.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DFFB606A335
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 10:49:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DFFB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YkcUUp7c
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=h+MYfiU5kxNlJOrKugu3iy1LzJ9kidNxJ0cfFbwGVD4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798627784; v=1; x=1799232584;
 b=YkcUUp7c4K5s50XvS0qZtAw3bUJD4ptkn6M4aLbf1aiu4dkRbR801Z5rhmAW9iu/7Nm8//Yx
 PxfYvWFvYi218DjTvp+wWD/l0oQX5MCHqtNgechIgeKmqk77Y6ERTkUS9BG8eFym53DIFeMOiNc
 bIQ9dlUOeR+ZRhXA7CLOv17M=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 198c095eedcceab3;
	Wed, 30 Dec 2026 10:49:44 +0000
X-Mizu-Trace-ID: 198c095eedcceab3
X-Migadu-Flow: FLOW_OUT
Date: Wed, 30 Dec 2026 11:49:42 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: =?ISO-8859-1?Q?Eren_=D6zen?= <erenozen@protonmail.com>,
 Ping-Ke Shih <pkshih@realtek.com>
CC: linux-wireless@vger.kernel.org, stable@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_rtw-next_4/5=5D_wifi=3A_rtw88=3A_s?=
 =?US-ASCII?Q?top_a_running_scan_before_starting_an_AP?=
In-Reply-To: <20261229-rtw88-hw-scan-fixes-v1-4-d74a1b17213c@protonmail.com>
References: <20261229-rtw88-hw-scan-fixes-v1-0-d74a1b17213c@protonmail.com> <20261229-rtw88-hw-scan-fixes-v1-4-d74a1b17213c@protonmail.com>
Message-ID: <69AE8D10-6D85-4A87-801E-69D58AB946A6@linux.dev>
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

Hi Eren,

Thanks for the fix. One comment below.

On December 29, 2026 4:09:08 PM GMT+03:00, Eren Özen
<erenozen@protonmail.com> wrote:

[ ... ]

>       mutex_lock(&rtwdev->mutex);
> +     if (test_bit(RTW_FLAG_SCANNING, rtwdev->flags)) {
> +             rtw_hw_scan_abort(rtwdev);
> +             rtw_set_channel(rtwdev);
> +     }

Without scan offload rtw_ops_hw_scan() returns 1 and mac80211 can fall
back to a software scan. rtw_ops_sw_scan_start() sets RTW_FLAG_SCANNING
as well, through rtw_core_scan_start(). In that case rtw_hw_scan_abort()
returns right away, but we still call rtw_set_channel().

If mac80211 is scanning another channel, hw->conf.chandef can still point
to that channel here. So we just set the scan channel again and the
software scan carries on.

How about checking rtwdev->scan_info.scanning_vif here instead? As far
as I can see only rtw_hw_scan_start() sets it and we already hold the
mutex.

Best regards,
Luka Gejak
