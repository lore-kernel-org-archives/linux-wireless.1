Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312242;
	b=gCLbyfXAJ1VqsqK0he1ebR+HV23CTcZh34OGJkgh3jpd5H2sTaT37pE85Ao+2K+omYwc
	 5k35E9VBvONP/va6psPOlymVHRxgQ5rknzu+2+atsUqsVJcHIBdmSFtomaIipAdoGqXP4
	 m2Fvatzp1GhEFfzb+ZMX4QsEE4ZCsoKz2PUtrubfsGhHDQOufiYhN8DHZUanX0mIX4o80
	 mxb29lqVArI+JY6LVF12QxXabYqJ0Av/+dXsne/Pj3ZNs+dXJ3gl2OHGBZWLsThNPL55c
	 VvA/aEJxwIplKfyo4BIjLC8qZYJ7ZMX0xwdIPqyTgcLGbXWMqbt5pDhftkCSc2UXM4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8KSLKpbyZSVRovQQ0IM7YkR3BY8WKMDzG2ze5EU/kGs=;
	b=m9oYJeruWJC9LPHGbSVemm381aDAphthwUuqvXStaIqT4vxBtbkMp4dJ9Gt3u3ija073
	 +ywFBZNzJCDUCxCwSqjXaSGxGXo850mrH/bIw1enXb3WRVLUsHfg/udejKg/w5DzZDrnH
	 +rG7/xWIbOlzehB6qxiAWX3ZeXXUcno3E84A9Zj1cwGonRu5Dic7SZBWwi85iCgI26GFB
	 MwwE+KaI+DJxxNVAMYNnEufKluAcepjQTeHk070JbDSHUq05pLek2FNNSfD9D/3oXKE/y
	 8pmBZ0lxaa6tlkZIDDrygboC2oa5qbNMTD6ps3Z8Ap2NN291fQfWZ1QPUliAD0kw/XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RpAC5oPr;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01E89606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 05:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01E89606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RpAC5oPr
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso2855225e9.0
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 21:24:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797312240; x=1797917040; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8KSLKpbyZSVRovQQ0IM7YkR3BY8WKMDzG2ze5EU/kGs=;
        b=RpAC5oPrier91pSqtyHNRbo9Rwxf/aPFohwXFTWmJqm0qC2fbH+5mnwgTbndzE8e8x
         HSHwte1fweaifrt9crq4RTU4AzCB8S9DtP3OCW+REiygvOldbDXSXLbK5YS1NB4Iwh+d
         YUi+1g7c4BEe6mkcBgXTx0b+dULRObNmXZCLZ5BH9RRvwy2MFErDinC8TFNevbiDWdSr
         jrf/h0ahxaAtHdkt2fBou4PZJXdC11T9RrlE5QAkHWQds2IitKinPva3g7vBn5fXXBKE
         VWNEt0O1nBoB/v8ACFGBgGCQn4V+rWcApMVLSGHY0DR+n4k/1NDAqxe2Yk0tdQRAxLn4
         bspg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797312240; x=1797917040;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8KSLKpbyZSVRovQQ0IM7YkR3BY8WKMDzG2ze5EU/kGs=;
        b=A/lDHa9usui/+Li2aIPx9ufsyfXJ+g3QUR2fREH2AJUHvay/8GORQmc3zZvYQT7IAP
         kNDalcOl4jTf/vt2cGTzBDI+3QjA3NBXJRcEDeM4k6SEEQJQhMAl1zXrLWwju7A02Yo5
         p5rszxocVhjSKJj9AyE57+HGwOGx8qAqV9QYdgzUkICNsVHeirnTEOsp4H0bv8zJwY2v
         n4r6zHCzzTiK0D7Jv1ClS9ETbk5xJDx6IgshEvblRfreqkd8g/Ge7eUIFba2dQvkA/jd
         Lia0OJI03jx/TmbdBch/fFQQiEHpU9Ux1fXpicZhZ/c77dawtT9oEWcbAyaVknEfuCAG
         0LPA==
X-Forwarded-Encrypted: i=1; AL+hErGNYW+mLvIiL/HvV0B9lLuIW7Kw17wE/vrsY5DVq81057+KekqbZai3/ttBoYh+buTxbG7DTuZEn+gB6b5iPA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/NtihK+I9T/6BSO2OMH9ktfnBGi6HsSGWz97LCRjtLfFuDgm+8
	VVqCSprfFPoNNMCoKvpP2j27A8dCilYZBry05gs4rP1sGs+Juaz8n0Po
X-Gm-Gg: AZFdTZfJ9FPmv6AcZrvYWnoB3eif17UqQLlkq0Vrol7uRMxwKqe3jOIPDRBqvSPHEqK
	fQU/KgjXL7bxgptjrrDc3ndcQLs3b78VteB3ncTs5dXBQvPRH+knnhXCGeB8gQDWHsKCBIbm0UR
	/UkGSKngrcvZ9fx3bs07hhua5R6XX5O+TnvlDw3EJDFqvzXQXtVsL2ganYsMMiAVuk9Aw6Pjubm
	qtQ6/NggFoR6BWwT97Lu50+GZya8wOJBzQvvl/vVNhQL31a2mfByOT51ziqAMl/66dXe/G1Q8ar
	yGXHovOdx5zCgy+jpefU+t3wCO6zMDgxfhll3rBtjAJM53Mvsv/wIKge/7vZsmuG9LyCGtXCcmY
	6FTmLZtfHn8q3WrG3XfYVcUs4R88wBZ5PjLmcT1juGQwLHYHmPcHafoNoEA8qcHxrF0JDP/LuWk
	ST/K0YVM0POZ5l3J5o8X0nd8/L0MABeY/+RZhPuBe0w3N1IN7gwx5zjCJSpA91R9mUIPg31Jk8M
	ODYCgirOwvPWLqhDJleWWphOqRdjvbGxDQbwVBTeFast75TMh+kEO6t9aS+2n8tXg/CXCsXAzli
	f8X6mQ5p8egQGFdHr5d4WKO9dA5kyZeOXoFV3FAgTpiV9Nu5vcwC19TIWw==
X-Received: by 2002:a05:600c:468c:b0:4bd:896c:cad3 with SMTP id 5b1f17b1804b1-4bd896ccaf2mr39616045e9.10.1797312240089;
        Mon, 14 Dec 2026 21:24:00 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaf37sm23999815e9.11.2026.12.14.21.23.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:23:59 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Kalle Valo <kvalo@kernel.org>,
	Taehee Yoo <ap420073@gmail.com>,
	Andrea Merello <andrea.merello@gmail.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	=?UTF-8?q?Georg=20M=C3=BCller?= <georgmueller@gmx.net>,
	Shreyansh Khajanchi <hi@shreyan.sh>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH rtw-next v5 2/9] wifi: rtl8xxxu: pass the station to the rate and TX descriptor hooks
Date: Tue, 15 Dec 2026 06:23:52 +0100
Message-ID: <20261215052358.2587095-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <19045560fc2a4f39a17140fab15abbfa@realtek.com>
References: <20261210161214.3325378-1-mehmet.fide@gmail.com> <20261210161214.3325378-3-mehmet.fide@gmail.com> <19045560fc2a4f39a17140fab15abbfa@realtek.com>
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

Hi Ping-Ke,

> Prefer putting sta context ahead as second argument.

Will do in v6, in all four hooks.

> Reverse X'mas tree when you churn it.

Will do.

Mehmet
