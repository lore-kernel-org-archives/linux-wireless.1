Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.25.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440221;
	b=PmBHw7DYh7p3tmI0TsAyPEUlwGQJ4jvzaSWycVDVp8r8j3sgNOyfw9/67SwO8hiEAIte
	 b/K8tUgQCvR0fL7/detVnOIpJnarEOi6e1EqCT6lC39AnaJNlUFHdrLSHJKsurP/EJip7
	 WN0qTXFrChBhFpvRPu9PwM7xzTCbdpAo7iZypaU/T5CffAvG8IhXO6Y4xCeJmbq+760UW
	 9/XUeNzpYNWqseIInPXH2Sn1UNIqv3PkuUpKS9Vtd5oEBEuGIUtSlxaJWaZk+7/E1erX6
	 yiTryK+bDU3tdRTU6GHlUuRHajZ0/Gs9jl0lG7NAD1oo26FVH88iNg3vOhwlzWX0q2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440221;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Feedback-ID:X-Infomaniak-Routing;
	bh=9h6fhDMkvn2/2PKOI73f0paSQCqERIzQVwq95N7pTBE=;
	b=XCk+ebtNZ3AhlLDCgZkD2ve7VQYOaCSxnHaVejYcHZ1k2R7EyUqxT+CTthJhTjK2iO2R
	 Exj5oenccSR11VLeEXy/l8WCABUt98Hzj1heMdiMFUJPSiE+8GHMv+0hzbF9+dzslP3ct
	 oth/jzTQ9QYnKGBkE1rg0IRSXeNlYGrTLrW1DdCASuatHj0KQbRf7HvAXQ+DNPDMpKd5C
	 38LuLhqHJgLfkBMCaXztRxMNR7BUFfiIEjocZXs0jW7FQIjfcl/rLDYzm0CLqN/Fi31Ui
	 BqvrRWiUz4AQFoEVUklntDTYKRHTQjfMtVaj94heUrYdfOH/hLgqZolXkR30JJmib2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=etik.com;
	spf=pass smtp.mailfrom=etik.com;
	dkim=pass header.d=etik.com header.i=@etik.com header.a=rsa-sha256 header.s=20210927 header.b=g4ln8BwX;
	arc=none smtp.remote-ip=185.125.25.10
Received: from smtp-190a.mail.infomaniak.ch (smtp-190a.mail.infomaniak.ch [185.125.25.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABBF360A5BC4
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 16:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABBF360A5BC4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=etik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=etik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=etik.com header.i=@etik.com header.a=rsa-sha256 header.s=20210927 header.b=g4ln8BwX
Received: from smtp-3-0000.mail.infomaniak.ch (unknown [IPv6:2001:1600:4:17::246b])
	by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jqKp03DSTz1579;
	Wed, 16 Dec 2026 17:56:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=etik.com;
	s=20210927; t=1797440216;
	bh=9h6fhDMkvn2/2PKOI73f0paSQCqERIzQVwq95N7pTBE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=g4ln8BwXQFZP5sccqvlAOPnUmFLcrAVHRICMXq3HIgXQTBYihYvC75dlAgDdQfwj8
	 VyWX6F7SDAqLgU9x2yc/AfUhbdWwUnswsD61Ta9qsFKtKGgv7h7ZHfn/rxbpXaavQI
	 RyL5LUYqLf75HchWiaOYrsF5HB71MJ9x04FHbvrY=
Received: from unknown by smtp-3-0000.mail.infomaniak.ch (Postfix) with ESMTPA id 4jqKnz321yzMSV;
	Wed, 16 Dec 2026 17:56:55 +0100 (CET)
From: Eduard Hart <eduard.hart@etik.com>
To: jjohnson@kernel.org
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next] wifi: ath11k: use smaller DP rings on low-memory systems
Date: Wed, 16 Dec 2026 17:56:27 +0100
Message-ID: <20261216165627.123-1-eduard.hart@etik.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20260930165052.4998-1-eduard.hart@etik.com>
References: <20260930165052.4998-1-eduard.hart@etik.com>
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
Feedback-ID: :df975dad7d14b05:ham:e0a7e91052d2b43
X-Infomaniak-Routing: alpha

Hi Jeff,

gentle ping on this patch. It is the last missing piece for Wi-Fi on the
TP-Link RE700X (IPQ5018 + QCN6122, 256 MB RAM) in OpenWrt: device support
was merged there in October, with Wi-Fi kept disabled until this lands.
Since I posted it, an independent user has also run it on a second RE700X
with both radios serving clients.

Happy to respin if you would like any changes.

Thanks,
Eduard
