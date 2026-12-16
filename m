Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433824;
	b=vXzgTxQceiqgEwCUITH1Pp7YCQLyr4Aiqn46widgSWGF3kO/kMNSd2QaIcH3k0DyEjF0
	 DKPQAEzpCjsIbM3yqR7moGM4oNELnSZM70+Cs9cqvHZntQJczBBk7CpFld8nAuTk3yKVW
	 c8mjJzkZ4+9nSews77La7YfzyayhpkRymjvO8dOJICU7nV41NgF0w1rYkAKhrkXqtTlxe
	 HUByw0aRlU04Pyf19tMWeYzgV4kb+yKxX+cZoZj/pgtpEehD56g8YOjnfNym6wIfuOPds
	 AxQ+oeDDSjFeJ4+cPNzYtJ54LOJ6aMgHQDhsUPL3s1mxtJ6aLS/5GT7LvHvineAiPJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433824;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=aIsLxXStkImj7tEJbKcEP5DMushkCyIDzRc2W0eO1+0=;
	b=2uRg7DQRISiaXR+Ak1d2iolCocO3Bm7Al2CH6qWWGrjOgN2Y4MvwS1FoH6LKxpm30FrF
	 obBxOzDopL2SKlPoYWpCx9gzYI/xHaFjPlUJbYijPmKNap5xErcOKhwRWFf6iQvUovrLj
	 NpbfRBg6t51fOknmVmauIT1uIa5G3Gtc1v7em8OpAqll1hHbVDKAlJZrMxjA/CWFpyuyr
	 N03wVW+DYo7izerwJdHDDV8TQ8y9I4jDnny0XTmc8DkjY2uD3joOum6k9cGc4Ep1pESIj
	 r7OORz/sWR/LeCXVoZ6yvH16XevWRc0KlgYI8jFAsI2EkToR5u1VyWsFI1oUHW0kxsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=justthetip.ca;
	spf=pass smtp.mailfrom=justthetip.ca;
	dkim=pass header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=Vr2j4DFW;
	arc=none smtp.remote-ip=95.215.58.97
Received: from mta1.migadu.com (out-97.mta1.migadu.com [95.215.58.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5179606A321
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 15:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5179606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=Vr2j4DFW
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=aIsLxXStkImj7tEJbKcEP5DMushkCyIDzRc2W0eO1+0=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797433821; v=1; x=1798038621;
 b=Vr2j4DFWqaIoEOJYaukrf5ldtAqJENnp/a0XMj8ICHDoXDliT4byT9jhxara/aWMZ3+sSBTj
 jSRhFBDmJTR5zlydb6/jqI9Yir4w5tGBa/HVzaxljurXUZkm4JKeVEX39qU5oJNZaJSssvozqlu
 8dTt+ddVUCg51lR1RUUGJoX4OOHWOgvfHgqAWGhVDWoZarO+vhb2SDOJmIM51IFd57mD0qbSUPK
 znHCbbiU6i4E6bVRVeQRA6fcBMa6X97xmT9bHr9YSWccmO3mryyjk/WO8yOA6Ru2mdQFPfJe0Os
 ItFsFDujw0NYcytBXjcMatNyCIGg45PH7dp2S+We04oqg==
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 95d056c4040624d9;
	Wed, 16 Dec 2026 15:10:20 +0000
X-Mizu-Trace-ID: 95d056c4040624d9
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: =?UTF-8?q?=C3=93scar=20Alfonso=20D=C3=ADaz?= <oscar.alfonso.diaz@gmail.com>
Cc: synicalkid@gmail.com,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org,
	fjhhz1997@gmail.com,
	brite.airgeddon@gmail.com
Subject: Re: [PATCH v4] wifi: mac80211: fix monitor mode frame capture for real chanctx drivers
Date: Wed, 16 Dec 2026 08:10:12 -0700
Message-ID: <20261216151012.12862-1-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CA+bbHrVikapThJ1=eV1hNmPni8u2jzwgHHa0VssTnRSB4fQMng@mail.gmail.com>
References: <CAD_8ym9gtjYJPPBRtm=birBj3CWipgY=k5=YwSqEMfaETkibYA@mail.gmail.com> <CA+bbHrV63Kk_67NsJK3JHte_6-k83wyBayu2c02dJ7kZZsvn8Q@mail.gmail.com> <CAD_8ym-wHH9nbkoRkGXJzc2i9=Vvp1Cy+kh+tYHG4gjwwUwk3g@mail.gmail.com> <20261209181516.18605-1-lucid_duck@justthetip.ca> <CA+bbHrWBrG0_8=piP4By=BR5_U+awxqokTVrHDGb=AayQYqRiQ@mail.gmail.com> <20261215211606.19033-1-lucid_duck@justthetip.ca> <CA+bbHrWZoAHK9Fy6vVNHD+GnmDsiRRa3iouJQNsAz=2sQUtDvw@mail.gmail.com> <20261215225506.22058-1-lucid_duck@justthetip.ca> <CA+bbHrVikapThJ1=eV1hNmPni8u2jzwgHHa0VssTnRSB4fQMng@mail.gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, 16 Dec 2026, Óscar Alfonso Díaz wrote:
> One final question: since Felix has already applied series [2] to his
> mt76 branch, which mainline kernel version should we expect these
> changes to appear in?

It needs Felix's next pull into wireless-next. The wireless-next pull
Johannes sent today doesn't carry these changes, and 7.4 is at rc7, so
unless Felix's pull gets in before the 7.5 merge window opens, they'll
wait for 7.6.

Great to hear it works on your AP setup too. Thanks for checking the
stock kernel first. That makes the result solid.

Devin
