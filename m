Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798464645;
	b=IqPvMh/I733La/ZCqID3L3s+YBHfiBIkyQqVUSB9Go7RLY6rtjhL6M7hOTqnpKRvoNDy
	 wIkHLjQjX1o3quVxWYDFRy9dceA11SOvkRAJqlUNS18KIDRF9QvW9tP9Q9oljeW+NTUex
	 GyMHqDkEzOTpc1/h2MMnnYjxmb2tbD2QKuXt5VkeBVY3dIc2gnrEIrWQksKOt9tUXMSw1
	 wxFztN6Qri5Nl2VVJ11FIkRchKx/I8Caj97+oIPzflnVrqM3me9CFpE6XT60EFBxZPYVk
	 E9nbkK1EoJDf/4sefGD3f+8PuyW7Dv5+XmpP/udaogc6ltBG16UtVmgS5rqOdtpZAoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=vMwzeYaZnSxOXejc9nqSdf0wR0IdMriIFz/6xHqx8fQ=;
	b=IyIEp8sMKbTchzfFALwZYEcXkjFrffCOBRxJspxKTwN2d7ajsXJ2ZpysRkfIEmR9M2Ed
	 xV9m9mRi5O06CK9n/BrMgx2yK52/UF+vv/Amj6+LVrRVsNW8ZfIQrkv+0pwgIGyqAq5mR
	 W9+7cYsQpT/ZcudGH+T7xEBg7nwx4/nEklvrk1yEcSib0JOGilFI8jvgOHwWm4o17AYZs
	 yK4jVkKV0tEDJLgv5xe9JBitVH3Mk9xrXViA4iDG0jmmliWfGnjKbPMJdacmf575fpImI
	 62QG+eeNUdOjIuR8QP6f1ICXEPUM2VwBEpJVw+OJPbdjBL8gHdBOZSozGKlfrvo+BEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=crm0nTYK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2548606A684
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 13:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2548606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=crm0nTYK
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-68254bbaa18so854214d50.1
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 05:30:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798464644; cv=none;
        d=google.com; s=arc-20260327;
        b=kCEoeInBwt1xDymi/15GgkcpbCYUz993BTI+tmyUNcZ3AIn/72pPdghsIkgEye/tq4
         72Ptak58gBBt5YQlGtGAER+id6qBsrA9uevramyyp2bt6Q1HNNrQjcMC46nq5WqRPOdT
         vDeVikzOo2TdD2GCSIuivM08yk2X4k9Ftty5IL7kzB1rjyMNS051oZ8FYqYuJ8hyDZ/G
         bSf/adS+QLtpnIhjlZrq87VvuNpa+i3JxZCXUcAaTgbc7qDSfV6YYDv6+yQ2WhM7zpP7
         QFU5R/n93a1vjm3/xFbpcGal0i8Zfwbt1VxImzU/FU9GytmkfEc8Pl6upKf4UaW35Ns9
         p2Dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=vMwzeYaZnSxOXejc9nqSdf0wR0IdMriIFz/6xHqx8fQ=;
        fh=3IjvkX4MO1jvebo8ugBSn4qMVRUYJ/o/Y05xNNRpzlQ=;
        b=DKP9iUnN04KGC81YCa7Fx0TNt+2msSeULSA3CtNbvZ/eUPjEb7Y0NZxkCZqA8DgxmR
         7tyShMvpfPxd5X3oiDCz6AGxA61imYhQMuItPwOFoU6WzLOU1I7q1wGWUl0/3S1J9HKM
         Y2COo9Zt3C3s1yPObaG70WbWPdF1AmEkPrSkjDLxuYioIIJRfA74qfq5qdwWdADuxsqE
         5PZ6gBJs8d6u3eUc3p/3+COpzZ5sj1WOyIKiI0GOVW+4WFxKPRFOWsHiEpCbGq+/SSTH
         Hu4Dy9ELX86rRy46FNG27LqSD2K3ImYzaVW9ftEMTv1VixEDupSHH+y4jM2+BpOCbp9I
         Rhgw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798464644; x=1799069444; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vMwzeYaZnSxOXejc9nqSdf0wR0IdMriIFz/6xHqx8fQ=;
        b=crm0nTYK5vXofaAqYRE1XYF3vXkOzKycGPotj+OCL2t/ewfq4aeIoOag0cGCa7W3bi
         WVMahh9k7ebhgvMdZykY/TvpeAd21Ak6TxEtCJWjcLgoleNOGkEzgr1tRT6h2IynWyz2
         9d52GRNKdbnOBLjki7wA5q9IxQ1Mw0Magu8/uJnjUGp/sMP/jZnMVuqrmoplUCMCAULd
         rb0vE5D1BnApYJrpBqbAh04x9/YczXbBFlJwTdisB7zJWj7aCbXaXqThmgVzfHdQUy1u
         SjQsH7xqMifjg59uMswV76mknnhYo5cZOEyc/EPqfJi4+SySGtDUFzfSy0nrh1bpb9Z2
         EaRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798464644; x=1799069444;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vMwzeYaZnSxOXejc9nqSdf0wR0IdMriIFz/6xHqx8fQ=;
        b=TQ4dLLlwamymDWVNrC3h3GWQ/uaPYJ0nPR4n5I1ofihbpEd6zgVjRE4dMRfkQu1qoS
         mFbbSdnvuwiOdsrUPY2bptvNEOuNtofXcGufmpvV1jJEd6FJ52gTsQr5+Rkvy6i2du6c
         JPD9KROuFnvc48milG0HGmKgiuNb4Fqi7L2ZlBDrR9X96PP/SS7EDNRV+EsTc0Rjm89A
         ONewsEhEDuEL1CLIcOXVuDOaqDxgqAeHqLwA2wU6FxgPEjm7lMPIjJ3HbkYP92D5u8CL
         WtNT9sFVO2XGfctfn1Um6vSLfniIcy2LroVaN5Xj5sW8xlXOXkMBGWogcquud15/dwo9
         RHVw==
X-Forwarded-Encrypted: i=1; AL+hErFVn0qb631B6BHy3dLY9SJkSnY76ABgIdas3vQE8mKLR5kVFXpXzcnpJ6IQo+9YdTAwLbniIcNPtDqS0oCAtQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHbeJDs/rLELDczoerI0Rjo5IDZ5Ae2ykeWKSOfvCFPsF+MKky5
	J6NwT0ei7EpW3CKcENODltYs3xgIcpsX9hoC+VtahZF88cghOIzfVo4g+/05mnGThEvNB59NrxO
	6W66pY+YJtzzyPMkV/v72Jh+xgWp3beG8NtAhmtMq
X-Gm-Gg: AZFdTZcXehk1oCDrB0E90mY7FQGDTkujgkzKFdf5CFbmD1nfgtKq+kg4JSM7L7q5R1h
	ppLEnKoZ3gnsC6KUqhjyn1BbK/EEWaxZWF7Y1RbLxKXStvwgMhnnGwKk3Kkrri0u8nmBmLVTUxz
	fh179cfLalDoOBWPe60xYeX8i/Uy995HK0D847K2AQRvsfS2nmGir9qCyHYmzU1lf4mZnbJtZID
	XulUBGRCqNFre/ufVP+BU2lCdvsBI5gr+wA0Mxe1KORcVW0/+k6x6dkLfW6MjVin/loUz1LiOk6
	+5vlSUgjEuyGRHZKv2dpFMP5ZLOeeUB++Y1YrN/4mv0lQ/yLDJ3qr68KVcx3AU136pYXb6KXtAu
	KQXy1eOzfV8qPxnAyvOK4AggSYYZzSWsxRVoE+zEKpdecHTDsINhpsQCG/Qtc8l5hAloShyNIbc
	jB2CCOezT1P22wPkFhJNxsfouHwz1tQeBTWY5Q1rBJxF+4Z6/gsy2oR2VMFfe3SlgLrUaBBOPSD
	y+b1ksLoVMTOAcMgWWnvc+Ra+7Ckfn0IwagW41dCZpw3XkG1PSMYoBvBLEm60rBmkAYrs2sAyfW
	SuuHqq0tEqvlC+gNDe2JpWg2lQuXN9NS7hKnAHy3OiYkdkDk1YBRWmKz9l1cRkFtKu/DYIuEGB9
	iajkp02jOIMKbfzY1KMuUEDS4ipTCJ8UrkWZOe0vDR1L8UxID6nlt
X-Received: by 2002:a05:690e:1381:b0:682:170d:6553 with SMTP id
 956f58d0204a3-682170d7079mr6310432d50.26.1798464643868; Mon, 28 Dec 2026
 05:30:43 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222225302.1830374-1-julius@bairaktaris.de> <e226d04e3810277ebcc9b7977099586d4a0bb678.camel@sipsolutions.net>
In-Reply-To: <e226d04e3810277ebcc9b7977099586d4a0bb678.camel@sipsolutions.net>
From: Julius Bairaktaris <julius@bairaktaris.de>
Date: Mon, 28 Dec 2026 14:30:07 +0100
X-Gm-Features: Aa3M54qLDsIzCO9J43ikkaP2-g-U_U1zoP0r0dojc3NQr6asioBj2ooXfnXK2GM
Message-ID: <CAC1t37+w4FLHPOKM4UGXgt1Pd_3tSf2Hg8WvcqBJ1zSSQofXxw@mail.gmail.com>
Subject: Re: [PATCH wireless-next] wifi: mac80211: fix debugfs use-after-free
 after interface removal
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Benjamin Berg <benjamin.berg@intel.com>, Gregory Greenman <gregory.greenman@intel.com>, 
	Miri Korenblit <miriam.rachel.korenblit@intel.com>, Ben Greear <greearb@candelatech.com>, 
	linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

True, will resend fixed.
