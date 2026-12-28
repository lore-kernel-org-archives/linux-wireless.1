Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482084;
	b=Omkxr8TaBFWKmZiPgXHBHj7pEZvPbsJx/J2L6T1j/PuTPIWGEk73a1KS6zUOaxnjIaVC
	 6c8M45fAPDLGqBf1oW50t+Rj/VrAxLdC8d1jFfz4hZCGrro8mNkQDrfO/6dlawn0akgIn
	 B9AbuWnHUysI6xBhMABOOPGi4a8bMBkwLTqjfYwfcqkozfdStFr9dstXtm8p/YXA2BXkM
	 ZPE5QiBHXVhNowHfHJuYYT2+84F3maN6JTILNavevH1XEBUXzYskwRxZ7nSY65K/vN+SH
	 mTZKg2SzXHJdJn8XF6OUA7NBf/mLDdSseaV47J74G76PJ2HDGiH2LRTTnA1H0LU+FVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=G4nAXpfP45d90tUNGuhWBglTjgrkyrIyaP0YSAmlfqk=;
	b=ER2pqunDIt7OfRcga4qkDmOtsmmXIGWq3D+1x+0UL3eBMOK9zWEGlvcAY98fGhXLs7tU
	 Ei7D5SQNWGR0V995Youpp2b7m6qEZFOBcRiTmkz4lVp05GKg3R1TGHwgpUFQzm6JJKeE9
	 YgvKoDW/THtlINSP4KOKLL4SJRaMSolnaqRd7dPARZgxMau7SWLbgw9zGXDXzf+fky/BW
	 2Zi1inukBAlmiTmMpy31kd6wHR+eXq/exTsyQ6NZfdEgoYnUyPz7SYYrplBVNUf0E3oY/
	 WwzQ9fsiDN0hWXzufThr0kPmKXmgdBAQi//KLqN34W4C+4u+PSXJKxkogc17pw6hSRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="o/G4kY/W";
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9394606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 18:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9394606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o/G4kY/W
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-9248f394562so64660256d6.1
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 10:21:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798482083; x=1799086883; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=G4nAXpfP45d90tUNGuhWBglTjgrkyrIyaP0YSAmlfqk=;
        b=o/G4kY/WpS76mg9rEKDWVun5nZTgmIWTJR8HkIclxAZb48T0sBdBRJbqPjK6rhtfHp
         0hZDsua5UNpLVcg9q8lRahrZl5yiQnU3NQISNqj+/uNb9Yb2ZQM7XPxDPz3JbfJCczW3
         1a4OFhbpsL7HktRi6ez7mI5cp8vFrEXqLMArziawmHnvMf1esB8eEXL92ai0kSx/406s
         U+VtqLjghLZKKWeSWzKDy6Sb+dDkWvF9mJ+gpfV8b17cQRxv7BoagZeSn4R00VqU15EB
         nCpWWSVpJwP2i9SmCS0DdLNWBYrik52mSlbP8+bUIYQGpTtgCLcsVhtShL2tfmbwuFof
         +xnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798482083; x=1799086883;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G4nAXpfP45d90tUNGuhWBglTjgrkyrIyaP0YSAmlfqk=;
        b=IAg2YfOeDxZMfZqNyoUg5AL2KY+ttEKfWOclCjckNyW2IktLVW+ATAfqAtR70uFyWj
         Frr35hqGmZi6fAO6NnIiSKm+ouO9nle5/2HnmJgT2RqigTpl8CMZp8TrIiHd/GQktgRJ
         7rJmSOHzkMYQTzY1u6WiSFnZmBNLGc/w81nvhDOwjMuNS3X+zZasuiIwAXvX3LgHoxrK
         UEZ5pJszFaBgwOjvloFHbk5jL9mGISjh2EIeleNNF6cRen+1XSVTzNVxtfvHvZd1fFjI
         TcGLZZPLryP9Eot9QZVJft8WVtBb5+GEWmoDdwNfIpUSE6udyQ0XiN6NLS5DqGl/76fG
         jDfg==
X-Gm-Message-State: AB4q+uEpfy+SQQU24CIb8GB8y3liRd4pG8Sa+C4iFqaTDFNOGhnFPmkA
	VTo3IVIBKm9e5BPnFsBu/io0Gq9S3fnGENQGQOMSjCMsCp4+SP0kjJdfgSFzIg==
X-Gm-Gg: AZFdTZd7fV0OmOtcUUCAeFDwyiCvVaPDRc0C8HabUmJNPROJeKy40ifjumGgZNfRU1K
	pFFZqNRu65gewwl652VJuv0+pGu6YIngdCS2ykTVB6Y1Pow4XWETXwXC0LHdq7msYZxwHcMrUC+
	2HkNxTZ37usnsSyvN6JS44R7nTCAGB18o0NNUcC3DEsPgJGPos7EiTyHwE6DfhlahobL9th3H5Q
	l222567IBf2GHOO1HdgsSZdIpSgEOTjz1P3Unz6xZUrHZb6J/OXDOe2FqguTIKUCevxY3U2y8bj
	PtEyb4y8qepLfn4u3/7UtPdfxYW7+zf7keVXPBNFf/3PO9srdOkD//FSzBiLqOSU5fJBZHqGYfx
	W3n8UyXf2lKfGc/ujBB/ZEDWA4Mgf6CxwjkdpXN48pMxF28GMinaUlsHSAxN6crnj5+s/TucRkv
	abMr4OM8nav3iK4idGBPOo4X+pUhjyB+PyG3Nurb9DqoxRu42NV9v2lpzTkeuv4xdf9zjJ+9NIx
	GjEQ4stD8gjVOBBHkFilmlWNWUGNGENcGeMjseWACQvi4Nrcnaz9DRXdf6WYsmyWk4vgvUpNYtS
	1wiGoVpp5I8O+daRSXWeqoLhcBrYdYxDF2z8nSEXvP6fO/CAROwdzSS2+GQgHvXT2qatVR3EwSo
	xnk0OsF2sILLMsaDjOmahs04=
X-Received: by 2002:a05:6214:5890:b0:926:903b:7510 with SMTP id 6a1803df08f44-926903b8aaamr6002416d6.50.1798482082747;
        Mon, 28 Dec 2026 10:21:22 -0800 (PST)
Received: from smtpclient.apple ([2600:4041:44c7:5c10:112b:1cdc:d1a2:7b62])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92478e771dbsm234179416d6.14.2026.12.28.10.21.21
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 10:21:22 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH wireless v2] wifi: mac80211: apply ap_isolate to AP_VLAN
 stations
From: Christopher Hill <ch6574@gmail.com>
In-Reply-To: <0604722e08795bc98c0c220204ba49332c53e45c.camel@sipsolutions.net>
Date: Mon, 28 Dec 2026 13:21:11 -0500
Cc: linux-wireless@vger.kernel.org,
 =?utf-8?Q?Miroslav_R=C3=BDzek?= <miroslav.ryzek@gmail.com>
Content-Transfer-Encoding: 7bit
Message-Id: <093B6AAF-E45A-45F3-890F-98CB1A33B18A@gmail.com>
References: <20261202140941.16134-1-ch6574@gmail.com>
 <0604722e08795bc98c0c220204ba49332c53e45c.camel@sipsolutions.net>
To: Johannes Berg <johannes@sipsolutions.net>
X-Mailer: Apple Mail (2.3901.300.60.1.1)


> On Dec 28, 2026, at 12:38, Johannes Berg <johannes@sipsolutions.net> wrote:
> 
> Doesn't apply on wireless-next, and I'm not taking a conflict for such
> an old bug.

Thanks. v2 applies cleanly to wireless-next/main (52ea7895c5) and 
for-next as published, at least they do for me. I also checked the 
30-patch mac80211 series, and cfg.o/iface.o still build there. Is 
there a branch I should rebase onto? Else I can wait and resend for 
wireless-next one your next patch push is out.

Chris
