Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113737;
	b=2Lc5USuYc9QauLdv0H1uJiMQ4JIui0Mg6Yreft+MGh1vKJkkQlWrMEVXqlcatQAYcduh
	 sziDFuNmkew+akXJXlJUd7r8PvimsUML98ZTFuUj57PsyMc1iusNuaXUql8XYPKyrHqI1
	 3mkZ0OWtt0lN2P39MV8eZS5J6GYZM81bnOItXZH+ppaHdB52EpTcKFLpfgusY3p5F4/eA
	 2jr+likB2WCPGyTLdBpqoD2+lJv2y/DkH9inleNWWCCpTv4vaKgfjVglfsc4CSTEqAc2T
	 /Qxvl/wLhZY69Rm35HtZv39FKbp5kxbEepPC7cDjTbEQR0d0mftQGPVV2Hu+8NupeRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113737;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	bh=PSOHqRdQNjsfeGif8U3gxGzeap5aua+qmLnCZxRBqOM=;
	b=TEqwmXoVbhDvYaU0ZIBKUbJbQGDhRJnrgUqQxijcTvJDTq6ETrWLNGkTbw2X5Dzlocsg
	 bm2y2/bTW7K54jrn4ib0rVdKHGFEqUyECGd9+TzBlDzxBOwwZ6GPj2+krS4ujz3dKSDsg
	 pIKGorYeAjP8b6Z8xTC2RmlDVn8taxrpD4eUyGiOuTFntBiH3gcH+cEln0Tu+t+Q2IhZW
	 XYWJxSreQP+VU6Yajt5hNugIcV7ZoXT8curnN6ZNMQ94zuii/uGpWebOa89ZSsrBKxd5u
	 4KwS1oF6tNHdTWa5P+5sW9cPOPZD6sllpXriU27YKCHylItWnGtyKObsv1GBfI7sZTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=h6eG1Ksy;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A233606A335
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 08:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A233606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=h6eG1Ksy
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B18SZa344094930, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796113716; bh=PSOHqRdQNjsfeGif8U3gxGzeap5aua+qmLnCZxRBqOM=;
	h=From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	b=h6eG1KsyKtV/sBW5CH8NfCWOeiZee4/cZVNTxtT/UaI2bZKLQaupsqsbhRf+zxB8A
	 UDI74DblnbVltpKWT6UbETS+MwlGxwzVZeqq4EyDZjoh6cEdAiTJCZY4u/xWiE2Fwy
	 gzepu8GGFrv7UueqQ3z9NSrxnaTQKxZS2ps+6osDyozS6c7a/v7wrw622yAcJrf8Zo
	 Co/SQp2PNkhoDpzey+gVD6C1nnOeQKIqbNxrNrHQloasw7fwiAnv45KHcULtLzlDKf
	 FL3Ba44qotO1pTdMbPSDNHu0Vh46rYNQpcYBxNVJu0A6p5d3CLjiVSjWROqsm0CJk/
	 B1OYNBhkZNyQg==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B18SZa344094930
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 1 Dec 2026 16:28:35 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 16:28:35 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS05.realtek.com.tw
 (10.21.1.55) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Tue, 1 Dec 2026 16:28:30 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Ahmet Zeren <niko3x@proton.me>, Ping-Ke Shih <pkshih@realtek.com>, Jes
 Sorensen <Jes.Sorensen@gmail.com>
CC: <linux-wireless@vger.kernel.org>, Luka Gejak <luka.gejak@linux.dev>, Ahmet
 Zeren <niko3x@proton.me>
Subject: Re: [PATCH rtw-next 1/2] wifi: rtl8xxxu: limit max_rate_tries to what mac80211 can pass
In-Reply-To: <20261127-b4-rtl8xxxu-retry-v1-1-b263ab1e0d1b@proton.me>
References: <20261127-b4-rtl8xxxu-retry-v1-0-b263ab1e0d1b@proton.me> <20261127-b4-rtl8xxxu-retry-v1-1-b263ab1e0d1b@proton.me>
Message-ID: <53d03204-6ff1-4e53-8845-eea532e93c21@RTKEXHMBS05.realtek.com.tw>
Date: Tue, 1 Dec 2026 16:28:30 +0800
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Ahmet Zeren <niko3x@proton.me> wrote:

> From: Ahmet Zeren <niko3x@proton.me>
> 
> The retry count of a rate is a 5-bit field in mac80211, so it cannot
> hold the 64 tries set as max_rate_tries. Radiotap retry counts above 30
> wrap around: 31 retries fall back to the default retry limit and 40
> retries become 8.
> 
> Limit max_rate_tries by IEEE80211_MAX_TX_RETRY as well.
> 
> Tested on RTL8192CU (0bda:8178) with injected frames to an absent
> station, reading the retry count from the TX report: 31 and 40
> requested retries are now capped at 30.
> 
> Fixes: b2ccb6a04761 ("wifi: rtl8xxxu: honour the retry count of injected frames on gen1 chips")
> Signed-off-by: Ahmet Zeren <niko3x@proton.me>
> Reviewed-by: Ping-Ke Shih <pkshih@realtek.com>

2 patch(es) applied to rtw-next branch of rtw.git, thanks.

ab16c19bf428 wifi: rtl8xxxu: limit max_rate_tries to what mac80211 can pass
d1236e82c4b6 wifi: rtl8xxxu: limit the retry count in the TX report

---
https://github.com/pkshih/rtw.git

