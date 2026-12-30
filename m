Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627810;
	b=UyLqONrBeKpIgP74mljNsVkCkPJmyF5CBi0F6k2le2uBE4Dgj9AnuLrnWmxE2/9CRV4z
	 0b1T8qHx/HaET7yJZfNfgzmXOlYp3wIHBmqEZGMI4vUPC6TFZgnNDB0/sJVyxD8moaHzq
	 uf1rMqmtGs600J8jiJgMTem7jW6X9+kY9OHwPLvE0ZV5ZCWvE/x/HJXlrItxlAJvlAao+
	 QIj1JkJqiIIkSp0etjC05Gmme9X/Ktyqcqthb3v8I9tAknn2100csit84UAWpdnYVuiXH
	 H+ppxoDtUzMvErMIuWLLqHZSAU82Gi8tn27yv091F+UsKIwEQEbKAcNRVECDD6VBniw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627810;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bksrBXRyzQ9ItBYvM+WYU5R9+QLaNlaEv+wqgk0jjh0=;
	b=PBUrcIwUaf2op0Tu8QftQOLxt6qcP/URz3wOrEGSycxcXLQ3aubKQiHJnW5LRowObSN/
	 ccQ7dz/D4JlvLaCVNawzUivGv3+MyIOuBhHDDp+mUMFhsy5/L41QS72KbW4+uFbTvyQG/
	 CStBrSxQZK8dA3w4UxxhoYkc9b0WtBvOLjsrUrzA4cq5qsE8hpkiXz0aN8ikCKfYVpSAK
	 Ik3t0iDoJ0FJye8U7N8IWLMVk9kRE+1wzfNkQm+obVrs5BMnA9VTn+qGqHFAQbVP28wuv
	 BbTBn7Nb5YnTo8yOyyeu3iazseUdyKRPJb8dBYuGYFmL8Hd5w3WRFenLdNZ1h1lszCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pxf3TlyG;
	arc=none smtp.remote-ip=91.218.175.8
Received: from out-8.mta0.migadu.com (out-8.mta0.migadu.com [91.218.175.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C58606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 10:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5C58606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pxf3TlyG
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=2ZgwuFEGfJFEzjj0Z0k7GRyzbLAAbZ7SNiFXkKgvkAY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798627807; v=1; x=1799232607;
 b=pxf3TlyGWXD9p380lSMURyT9uknqdkXvYl1GJCDm8OY/sHpwfYODtGU8WsvTiCcDw00bpCOM
 ayTYVcLuAD8mc3d5pyItlYigefRXXY00u6ufS6NYrMbAbv2/RhJMqTiD0u1k5yEwOd863Jv6z4f
 07weIztUbZtSji0xI+WM41wI=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 55f060e9293fc25e;
	Wed, 30 Dec 2026 10:50:07 +0000
X-Mizu-Trace-ID: 55f060e9293fc25e
X-Migadu-Flow: FLOW_OUT
Date: Wed, 30 Dec 2026 11:50:01 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: =?ISO-8859-1?Q?Eren_=D6zen?= <erenozen@protonmail.com>,
 Ping-Ke Shih <pkshih@realtek.com>
CC: linux-wireless@vger.kernel.org, stable@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_rtw-next_5/5=5D_wifi=3A_rtw88=3A_keep_rec?=
 =?US-ASCII?Q?eiving_all_beacons_in_monitor_mode_after_a_scan?=
In-Reply-To: <20261229-rtw88-hw-scan-fixes-v1-5-d74a1b17213c@protonmail.com>
References: <20261229-rtw88-hw-scan-fixes-v1-0-d74a1b17213c@protonmail.com> <20261229-rtw88-hw-scan-fixes-v1-5-d74a1b17213c@protonmail.com>
Message-ID: <8CB143FD-86D6-4E1C-9945-9869FE538086@linux.dev>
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

Thanks for picking this up. One comment below.

On December 29, 2026 4:09:09 PM GMT+03:00, Eren Özen
<erenozen@protonmail.com> wrote:

[ ... ]

> -     rtwdev->hal.rcr |= BIT_CBSSID_BCN;
> +     if (!(rtwdev->hw->conf.flags & IEEE80211_CONF_MONITOR))
> +             rtwdev->hal.rcr |= BIT_CBSSID_BCN;
>       rtw_write32(rtwdev, REG_RCR, rtwdev->hal.rcr);

rtw_ops_configure_filter() already gets FIF_BCN_PRBRESP_PROMISC from
mac80211. Would it make sense to keep track of that flag there and use
it here as well?

That way the two places deciding whether to set BIT_CBSSID_BCN would
use the same setting under rtwdev->mutex. It would also save us having
to read hw->conf.flags from the firmware event worker, which runs
without the wiphy mutex.

Best regards,
Luka Gejak
