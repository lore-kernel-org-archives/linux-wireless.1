Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942893;
	b=JVB0d3z0/ucPcfu7AID2395YSivxB6hBsHadGgp6ykOQLAP47QbW/fD/gqgrbSxqrhw8
	 fbOnG2RuIcLpPTw/AihnOjQqQXI/ItLIPaDwfjeqxdGXp8QTb/MjcnvkYDG4vWz9rNfRq
	 7uGzmP1dgAGXxOv8DUTEpgnvRfgLJxsKi/gk8k51Z5wvTVfRi3nwmoN43tPPOYPXF2nwl
	 j5k0+SVA0LKWakd/C+h/gcF/+u1VUyxHtuWOhv2X0ka3l64sCa+esEzweOBYyDd3vtiPI
	 tqhNV5Us5lFmPO333rOrw2anW2wxYsgmP43FXINKFi13zOpvvI2IA6LKsG8WghjNKSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942893;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LZmR/gVk02rKMeVQlubVm9SWIxfVgZznpv+kDakJ/Nk=;
	b=W5sEfm4i/VkHei43eSNuqomK7Xr4eY2aP9O6cSTlnMo/XqvrBwsYOGEnGtblzOJoy34v
	 bZ+WNHLAPh1PA/XrBshRrSGtLYNzfPC8yo+5mV6pxE/DbLgC4Wng2ZA0ePQ3K++grTxPe
	 Q6HVSpBtE7eLmyUiKcP8uC9SVQYgFKjkiB17oZOHWpJL2ogU3f4uufk9bHGGoreic/uMj
	 hxUotmqj6QExkVY0r0Lk3o+Za0KP7pBy7xJAuG6aCHsyv63cm46SYVshWJhziThYzZw6J
	 ErNDVI/tAuxhcjkq1QynFLlrJGUZhPnURp+NlSppsLcFjjQODliAnX1kblp+T899HVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dXloO4el;
	arc=none smtp.remote-ip=91.218.175.36
Received: from mta0.migadu.com (out-36.mta0.migadu.com [91.218.175.36])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EC43606A31A
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 12:34:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EC43606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dXloO4el
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=LZmR/gVk02rKMeVQlubVm9SWIxfVgZznpv+kDakJ/Nk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797942890; v=1; x=1798547690;
 b=dXloO4elpAfhZX7AO2eSKqRBqld+hNG+xRUGzr1MzrqH4noWTHa/t3Xc0fpS2sN44UB8JhST
 c0lol6SMvOxKkzQlJne8Htwqv4PNBLiWmr5zJw+UTNxk746606NvnvH4JYMp9a0HBPL3YrZlUJc
 hHo/VwsJFrRddl+FOshkIDYM=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d040a7fe0750403d;
	Tue, 22 Dec 2026 12:34:50 +0000
X-Mizu-Trace-ID: d040a7fe0750403d
X-Migadu-Flow: FLOW_OUT
Date: Tue, 22 Dec 2026 13:34:45 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: niko3x@proton.me,
 Ahmet Zeren via B4 Relay <devnull+niko3x.proton.me@kernel.org>,
 Ping-Ke Shih <pkshih@realtek.com>
CC: linux-wireless@vger.kernel.org, Bitterblue Smith <rtl8821cerfe2@gmail.com>,
 Martin <martin@rfdeck.de>, linux-kernel@vger.kernel.org,
 Ahmet Zeren <niko3x@proton.me>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_rtw-next_v4_2/2=5D_wifi=3A_rtw88=3A_honou?=
 =?US-ASCII?Q?r_the_retry_count_and_NO=5FACK_of_injected_frames?=
In-Reply-To: <20261222-b4-rtw88-inject-v4-2-c9bf511b7e30@proton.me>
References: <20261222-b4-rtw88-inject-v4-0-c9bf511b7e30@proton.me> <20261222-b4-rtw88-inject-v4-2-c9bf511b7e30@proton.me>
Message-ID: <6A489F57-4B4B-4BFD-A846-555794725014@linux.dev>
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

On December 21, 2026 10:37:11 PM GMT+01:00, Ahmet Zeren via B4 Relay
<devnull+niko3x.proton.me@kernel.org> wrote:
>From: Ahmet Zeren <niko3x@proton.me>
>
>max_rate_tries is not set, so mac80211 clamps the radiotap retry count
>of injected frames to zero, and the TX descriptor retry limit is never
>programmed. Injected unicast frames, even NO_ACK ones, are retried up to
>the default limit, so frames to an absent station stall injection. The
>TX report path reports NO_ACK frames as acked or failed rather than
>IEEE80211_TX_STAT_NOACK_TRANSMITTED.
>
>Limit max_rate_tries by both the TX descriptor retry limit and
>IEEE80211_MAX_TX_RETRY, and program the descriptor retry limit for
>injected frames: no retries for NO_ACK frames, otherwise the radiotap
>retry count if the frame has a usable radiotap rate. In the TX report,
>report NO_ACK frames that were sent as
>IEEE80211_TX_STAT_NOACK_TRANSMITTED,
>including non-injected group addressed frames. An unacked unicast NO_ACK
>frame is reported as "retry over" in the V0 report and as "retry drop"
>in V1, so count those as sent too, but not frames dropped for their life
>time or by the MAC.
>
>rtw89 got similar changes in commit 92608bb5f14f ("wifi: rtw89: honor
>ASSIGN_SEQ, retries, and NO_ACK for injected frames"). The retry limit
>fields are at the same place as TXDESC40_RETRY_LIMIT_* in the
>RTL8192EU/RTL8723BU TX descriptor of rtl8xxxu.
>
>Tested-by: Martin <martin@rfdeck.de>
>Signed-off-by: Ahmet Zeren <niko3x@proton.me>
>---

Looks good to me,

Reviewed-by: Luka Gejak <luka.gejak@linux.dev>

Best regards,
Luka Gejak
