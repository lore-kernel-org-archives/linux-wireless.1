Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137968;
	b=JqoK67ogw6+eRW0yWhXF3uwCXFGQB5Oh4YmE9Q5MfIPltrL5E/PZu/pSmJacWJu/4Qyr
	 2BA5iKXM9jvL1T3VgyGLjTFO8xgwcUZ7PV2lOpiWBypxUc62QFhkPo/XFWEwNuBCrL+uI
	 ldfhvpJBmOGURqVHIjHDrKutNoane7NGmrVn+nxebtGRbiGezf/oCuGzx8695hORnhtV/
	 UwH97aqtp3QFgdolxRKlNlrNmc0WhpcQUr76i+j94gaxRInocBZCFJqDzWQ2g6OzltUnG
	 bHiqPl3Q5Ze3f0fo8wBGaGaB1cs600jnkh6bhv2B8YaI9FvAgvuS3xJrOEdEgP36Wqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137968;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=R5Z0WegIUlvRlEJDEYg34cXciTzgIF2apFyJcdO9dj8=;
	b=4tmM/H7Zh1Dyi3jhpXmPwK0Sn6VaI/2b5SenQauKa1rBkUe2MNSU3hUIz/qgr1GrroN9
	 UKJRSMda9a7wKrq4NkVp9LQ/aPr7uNXGQmXfZx+ChgdujXQ2hisxjspG/HeCALoVh3Mby
	 jb+WOAemfiHp3ZiipzeyMP+nvECXYqwPS9HJzPu/MaBA0APjYmfcePDrBwDmtOQ/BoZWV
	 1bFbgoakcb3x+A1iFEnv8fVaBJIaxld1Q7XbJ/UNhikNPXDd+59RiJ2f/5MvCGbZbgq7J
	 zb34M9R77Snvk1dUO72QKj6kmeV0KsAVr/hIY3vg3oKBuKLIdoqGFabjSyvXmw6kB1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=tb45nhcs6zfzfk4fjuwnqhbuc4.protonmail2 header.b=ACflLO5I;
	arc=none smtp.remote-ip=79.135.106.97
Received: from mail-10697.protonmail.ch (mail-10697.protonmail.ch [79.135.106.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6515606A320
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 15:12:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6515606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=tb45nhcs6zfzfk4fjuwnqhbuc4.protonmail2 header.b=ACflLO5I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=tb45nhcs6zfzfk4fjuwnqhbuc4.protonmail2; t=1796137965;
	x=1796397165; bh=R5Z0WegIUlvRlEJDEYg34cXciTzgIF2apFyJcdO9dj8=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=ACflLO5II8jlZLLxDRvN6wtum8KpyjGiEabLWbiFzBKdaaGcpvBRZPUjdk+FMZomN
	 +rimMOBnMPtGeothLXDUKPQJLCW+WHYAt6wWt5Z/+N3T82zcGb2IjmhCHLPR8Qbqk1
	 QVMcG2NVMuwiUFWQdf7ssstVF4gTzzhMzzT9vlaE7MBiTq/TC8AS/lwUJiD2jfD6h+
	 SatbyIYghZrmL+KlwkrFk4o1BneZ398C9v5g8k8feuR0aXq4MjgAxGCwlGWYeEo9vx
	 2bv6VNr3F6WNOtnKKPwcxowNe7dv9uFUrEnDdtU4A8+9JhPxoowzbVJZbXtel/8dy0
	 W1JfinQ+EzKdQ==
Date: Tue, 01 Dec 2026 15:12:41 +0000
To: Luka Gejak <luka.gejak@linux.dev>
From: Ahmet Zeren <niko3x@proton.me>
Cc: Ping-Ke Shih <pkshih@realtek.com>, linux-wireless@vger.kernel.org, Bitterblue Smith <rtl8821cerfe2@gmail.com>, Martin <martin@rfdeck.de>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT rtw-next v3 1/2] wifi: rtw88: use the rate, bandwidth and GI of injected frames
Message-ID: <_-jqafj9upA_HGgDB7W69DAhBDhHL5LZsPmEyBUIiKcAj8ZjOz87zHROwhuzaO_fpMHK5F3n2Cs4fjwYGhOtvv3yPm0WDbx4mtyCKFuTUF8=@proton.me>
In-Reply-To: <179610495595.388673.1196096326230618192.rtw88-v3-reply-1@linux.dev>
References: <20261130-b4-rtw88-inject-v3-0-d79a5bd7f7b5@proton.me> <20261130-b4-rtw88-inject-v3-1-d79a5bd7f7b5@proton.me> <179610495595.388673.1196096326230618192.rtw88-v3-reply-1@linux.dev>
Feedback-ID: 201311995:user:proton
X-Pm-Message-ID: 3a322e4251be1fbbaa17bef243fa8548202b8a02
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Luka,

> As far as I can see, the mac80211 parser already accepts VHT MCS9 at
> 20 MHz with one stream. It checks the VHT map, which advertises MCS9
> without specifying widths. That combination is invalid in 802.11ac.

Yes. I'll send a separate mac80211 patch so that
ieee80211_parse_tx_radiotap() also rejects the MCS, NSS and bandwidth
combinations that 802.11ac doesn't allow, like
minstrel_get_valid_vht_rates() does.

Thanks,
Ahmet




Sent with Proton Mail secure email.
