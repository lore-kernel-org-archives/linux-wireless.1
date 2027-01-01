Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798809995;
	b=aEVsnZUu6xn48bdrFbNKhlQ3NpMsH4afE3kx6WMhft/zuo907Hc200nes82Jr5xAASTh
	 2ReJzxlhXY4+vXu9HR7YLvhvBduoGWWaMOcRDlRQd2L3H00Odg9/R+rSuU8NBDW4o5YhQ
	 krXCO6ubEqFcq2hv4Lj6SvGw3Ljapy5l+hUnYioDMUlrfPa/69Smh3TP1mjNTpRxFTTyU
	 1HwZLxhDaNnGYMrC8LPC1d0TV4K9NVSq2hckZKC4AInwaSmb+x0Kza/7MWaYZaKOO3pJY
	 GSdldHJbRFkRYETLMUd/2YQMzh5jf2mGVFS0LQGvX+Y2J+6OHIJLhp0gyOVWrSqX+8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798809995;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=wAKtD/ouUlcTW1tTjm8jNVAHsh4012McHI5Xl0O4Qu4=;
	b=Tl5nOqymNvXTzUy6+m46Z88stI6dK27xm4LWvCTdQgaB97H9VlyTHxKloVhH2yvy2C7Q
	 7yLJoJF0B5RUpOgAvEfcjNJE2x1+2q9vpWA7ZWHaml9exFLw8dm9wE26cpkRM6AzmuuhP
	 HN8ZQ87sJRV3MDJXtLoR+pLHhcH0PBPwmUlWcJXSf6/QL127Q4vluV7sl2jy9yrL8o6cp
	 418acnoifR044wBKvrBDAO6ijrOqG+7jdK/Y90lU6XF5HiQqsmvlbKOoot4zdQtDIKt3c
	 fYnobVejFxTeZwGlnA8R6C/vBaBqk9tVWmrDAd0MWuRHsTAvxuk3p0H7V3/7WT5BEHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=GOorXekQ;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 486C5606A31F
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 13:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 486C5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=GOorXekQ
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 77ADF240101
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 14:26:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798809991;
	bh=wAKtD/ouUlcTW1tTjm8jNVAHsh4012McHI5Xl0O4Qu4=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=GOorXekQf/Uk4e9Cq5kOyCze6fQOGGBmmJ0B+gK8mZ7TkbQ3PtKHog9MAQWB+Y/aV
	 290nTvV7YzMCfu50hCp/pyEmzgX9WPvLgMIAjZyyC64Kyc120wBQLXLbpbcJjK6wAQ
	 PPE2r25qAkpWow0e6hbqfy2GTpVAaEdPrXkR9bSIeAi61nrnbZhPbA/7PaBFBdjhBY
	 TzPJOtuOCgA8YOmfSnBXDvITnLou46ce5BYEepwqtvI/qzyGu50NbTYnpMiuu/4vvB
	 R14NcPpZXQYUazZ7sX/cfQ2nXKjMgDRpqT1pA27ahsYU8GFheV8FRzve427S9x+lyM
	 8qxQLDd94CNKw==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k14Mm3wtjz9rxG;
	Fri,  1 Jan 2027 14:26:28 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: linux-wireless@vger.kernel.org
Cc: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH ath-next 0/2] wifi: ath9k: two fixes for U-APSD service periods
Date: Fri, 01 Jan 2027 13:26:28 +0000
Message-ID: <20270101132616.238434-1-nick.hainke@posteo.de>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

ath9k ends a U-APSD service period for mac80211 but does not set the
EOSP bit in the last frame, so the station is not told. Patch 2 sets
it. Patch 1 comes first because the frame that ends a release can be a
fragment in the middle of an MSDU, and that is where the bit would
then go.

Tested on ath-next on two AR9280 (PCIe) boards. ath9k has no U-APSD
client side; the station ran test-only changes for it.

An AI coding assistant (Claude) helped to find the causes and to write
the patches.

Nick Hainke (2):
  wifi: ath9k: release whole MSDUs to a sleeping station
  wifi: ath9k: set EOSP in the last frame of a U-APSD service period

 drivers/net/wireless/ath/ath9k/xmit.c | 58 +++++++++++++++++++++++----
 1 file changed, 51 insertions(+), 7 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.98.0

