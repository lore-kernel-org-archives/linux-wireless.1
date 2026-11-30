Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067626;
	b=D9kdC2jU0jQKcrUaR2Kr48W1rOCnaMu4eDKTp9h08ViPCm2W4bBPpjVYptt7f6yrwP2o
	 ot7eteiB5/DdimnHTMMPryjspWuIk3IJP2CXhE8aNaA7apVgrrsx8VUZKlmiIOaarWCim
	 yE4/m4iXKZJGpQ5oadX5aPV3AOVElkgmSrd8qvzJfRPMmz2x43XHYXj/1Z8RGwJ260GEM
	 5iTWSeiFHEb0A+NqRV3WPwkPkuKdRKFlSY5AvpJU1C1u6BjLbymJDloBE2PIqqWBYxH8Y
	 K7Ha/3UDVvSVROpvvy2K7kCjuyWwp0fIPVUb9q4A3DDpzyA8m7qHuZv22IPPAYC8RmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067626;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=GzpzfRl84QEY4JxvjG/S0+82UsUtI5memqi9U48Oax8=;
	b=df1bdgT7XwfnBOwaA0zEesLL34oQpLoQiHyrCi+WVFBDdnaK3vMRdbNtTU8F3iF67NNW
	 y3HeJGD5Keb/7BTup5ocCFEZJIY9iJdeIvtWkgMRtZ4gkjdZhgL4pPuoi0p+BwjZwf5za
	 p36YNetwqjBfnZiFh5R3h8s8CE/LOx6XTkP9e6NwijovkSOgd5Ck5U3GNh9gl0+rqVw5u
	 SJQbw058czEZ1nFvBgh4jYxLiwZ/w3FsNgnQEiXa9ZLPyc9hQAc5wBx4vRkM0O7eOakji
	 T+cz2C5kluPP3sytqPbmdb31B/YRK7/swBL62mEs1CRGnjOdzb4YPj5jS12+Qauokug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=qp8WnTo0;
	arc=none smtp.remote-ip=109.224.244.29
Received: from mail-24429.protonmail.ch (mail-24429.protonmail.ch [109.224.244.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E91DB606A327
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 19:40:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E91DB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=qp8WnTo0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796067623; x=1796326823;
	bh=GzpzfRl84QEY4JxvjG/S0+82UsUtI5memqi9U48Oax8=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=qp8WnTo0HyGIK9QozVyuaG1VNk7S0mwerWWeuCN3H97SY4vUz2mrwOwXpiYQaar9r
	 JBRoHASZoXcpki/cc2RCge5Eki1nnl0bIwbqDQWey0r6iGyn7YlMsHSUlahPuYLgqu
	 sILXlf6hloJ3JvTL+tuXbOcn6/1WO7+hpeJmS4on9iPl4Mwtmn+NIao+lZRB8U2b81
	 HgFp4fpCxIyGKJHs/ei5PzyxpA77ytvP1IuYgviP/1k/VVPwCtFhIGhheYRn1ot1Tj
	 HD+OzgK0HKnmDkPDHhOrNIQv6oytSieT7Kf4WzEKCBnEyCPtecoKGYsk3nXf+vx67h
	 m+KyAIngnOFGQ==
Date: Mon, 30 Nov 2026 19:40:18 +0000
To: Ping-Ke Shih <pkshih@realtek.com>
From: Ahmet Zeren <niko3x@proton.me>
Cc: "martin@rfdeck.de" <martin@rfdeck.de>, "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, Luka Gejak <luka.gejak@linux.dev>, Bitterblue Smith <rtl8821cerfe2@gmail.com>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH RFT rtw-next v2 0/2] wifi: rtw88: honour rate, retries and bandwidth of injected frames
Message-ID: <5rP7Ap6yfScS4XAuA7to3QnqHqqYbXxeGZ0CXo21RTDJFZw4djsZ7vNqH-dFoe4A1ju1ocujdOS23IlRaT5aChSpMiyL-NkJ14nh2SPCZpM=@proton.me>
In-Reply-To: <b1f7af4bef0c44d2b272a9c311d0f68c@realtek.com>
References: <20261127161943.Horde.JkGhYA0aQ3kFZkRWztLNi5H@mail.your-server.de> <semDCz-DacL4vKeB_8iKu6ZwI8pQDusEK2fvgerTJWRkQ1MAxvs0nX-lSJviX_LDplBuBKniLMaMy9FtGH2_EkckFD-LR2YY6pPSPwrTCk0=@proton.me> <b1f7af4bef0c44d2b272a9c311d0f68c@realtek.com>
Feedback-ID: 201311995:user:proton
X-Pm-Message-ID: 93a7c949514ba15f3a73a6a80a6b9d54e40adb23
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

Hi Ping-Ke,

Thanks, that helps a lot.

> bit[6] is life time over
> bit[7] is retry over
[...]
> 0: TX OK
> 1: retry drop
> 2: life time drop
> 3: mac drop

So Martin's 0x80 is "retry over" in the V0 report. In v3 I'll report a
NO_ACK frame as IEEE80211_TX_STAT_NOACK_TRANSMITTED when it was sent OK
or hit the retry limit, in either report version, but not on a life
time or mac drop, like Enver's rtw89 fix.

> I think so. Don't these work?
[...]
> By the way, you can try 'fix_rate' entry in debugfs to check if it works.

Thanks. In Martin's tests VHT MCS8/9 didn't go out on the RTL8812AU,
neither injected nor in station mode with rate adaptation. Martin, if
you have time, could you try them in station mode with fix_rate? That
keeps the station's VHT rate ID, so it would show whether the rate ID
of injected frames is the problem:

  echo 0x34 > /sys/kernel/debug/ieee80211/phy*/rtw88/fix_rate   # VHT 1SS M=
CS8
  echo 0x35 > /sys/kernel/debug/ieee80211/phy*/rtw88/fix_rate   # VHT 1SS M=
CS9
  echo 255 > /sys/kernel/debug/ieee80211/phy*/rtw88/fix_rate    # back to a=
uto

If MCS8/9 go out that way, I'll set a VHT rate ID for injected VHT
frames in v3.

Thanks for the reviews on the rtl8xxxu fixes too.

Ahmet



Sent with Proton Mail secure email.
