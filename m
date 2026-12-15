Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797369384;
	b=ZLgGp8tyFxRPlqYzFSOwWwDzNFRgP4krc9h3ZDEnyhcOvitFWMbH5Lv8sapkDI2bU/Dk
	 gEY9+MnJR8BVDCc7Y6P5VQDbtFuT6L8gNXz1bJf3AhH/D5KCaEo8qqOt+7Wj8woQnPXZu
	 zmBKp8yf8yMZStoJemoU/97pkGkwyd0jBajc+gfi33YC71ZXaxUMrTyIczMEUZYUxd5ts
	 YVR7x3YPeuUYylaOPfAdtuheOYX9cThTcdE9g/dbh/KHQ7EzzfMPPY2+UuoZstmiAPuhP
	 B/LPkgUD9m0UCWxKxh5anR+sgDWTqQeXr/QkuScKgugu5+Ay12AsNnFDAVXnsV+kVQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369384;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fxKvwMChNH7alZkQwQww3hlv65rVJfyNJ5+FYgdQM3c=;
	b=Ul0hpxO9psMlGD4//bAJCM9wKQBCfD6P2EhwdhnUMszeEWWv8+vu5R9y9XaTofLzrWNn
	 tfjAU/nB9RfNo4oV7/Uz1jpor8Nb8COXhZdq/D7LUoeYIXrHB16WshMGw1kK9vtFIB7Z+
	 R8rcYVt1zuvHz6pB7LGXYPA21mr+nv8JGmuIBpifGu2NYa4x+lQ0cwJ/tdwBsyWmXS8iE
	 lhd4+maLpTmEr3cHmhRQY4oUMz7gzMbs6TxM9hV78ZMk4DN5aOE0/u0OdkXj1l8N5PObw
	 NBOdxIyGV8EARq3WpmvLhXNFdmP6cFLIkIMpi6eofmpW2X/L3vHqy3WPrFdRlJLiz2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=justthetip.ca;
	spf=pass smtp.mailfrom=justthetip.ca;
	dkim=pass header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=biRKRkEh;
	arc=none smtp.remote-ip=91.218.175.68
Received: from mta0.migadu.com (out-68.mta0.migadu.com [91.218.175.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ACC0606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 21:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ACC0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=biRKRkEh
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fxKvwMChNH7alZkQwQww3hlv65rVJfyNJ5+FYgdQM3c=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797369379; v=1; x=1797974179;
 b=biRKRkEh8/cFDEQOaNTlAPrSTOHtIDeVx5UDQIIQatcNuv7S+WUO1AYpdt4EZLSfiAUiAeqB
 uASobSxuIVVRJCZpf2Y8XKny666v9Zvc2WNMVZ9ajcXhAB/vQPQFkPFpuqR/mM6zxoczqtMBcm6
 YeP0vCHQSnXAa3o0wzml2n3unftCNrriknA1Bc8853L3ChCQQWBa1AflBNZ2x1qqj6QvEB1QVwU
 sHPp9yhm48fjoArvVuYpTZmvr/i1moKs0sGPjvT3jLDNaAdmfdkjy32vXVKr0tTGSUg/8DWdXqq
 Hpq9H8IsRmTv6x+UWtBmvShnRqceOj/baKT41xA7ThpFA==
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6b170ff43f9e1a1c;
	Tue, 15 Dec 2026 21:16:18 +0000
X-Mizu-Trace-ID: 6b170ff43f9e1a1c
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
Date: Tue, 15 Dec 2026 14:16:06 -0700
Message-ID: <20261215211606.19033-1-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CA+bbHrWBrG0_8=piP4By=BR5_U+awxqokTVrHDGb=AayQYqRiQ@mail.gmail.com>
References: <CAD_8ym9gtjYJPPBRtm=birBj3CWipgY=k5=YwSqEMfaETkibYA@mail.gmail.com> <CA+bbHrV63Kk_67NsJK3JHte_6-k83wyBayu2c02dJ7kZZsvn8Q@mail.gmail.com> <CAD_8ym-wHH9nbkoRkGXJzc2i9=Vvp1Cy+kh+tYHG4gjwwUwk3g@mail.gmail.com> <20261209181516.18605-1-lucid_duck@justthetip.ca> <CA+bbHrWBrG0_8=piP4By=BR5_U+awxqokTVrHDGb=AayQYqRiQ@mail.gmail.com>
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

On Tue, 15 Dec 2026, Óscar Alfonso Díaz wrote:
> I'm not sure whether your request was specifically addressed to Glitch
> or to both of us. However, since my original reproduction involves an
> AP VIF rather than a managed VIF, I think it would also be worth
> verifying whether these patches address my specific scenario.

Both of you, apologies for not being clearer. Your AP setup is the case
I'd most like to see, so if you get a chance to try either series on it,
I'd love to hear how it goes. Thanks for sticking with this one.

Devin
