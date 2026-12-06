Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590048;
	b=EYnUs84NDDgr/Bboy/tpS84e6zGv8BptA3IAFj20HGICtoP6UcogtFvp1+/JeYSWY3cr
	 fPThsZJA+D/p8MUty+0ZdJLOn19Am2GAf1S87Uh7Aedld97YGbyP8cAR9B5aohManFtlH
	 rPpLmgBEegaGm9uBiXiZBRKF4eR0VeJNkQ3elCb0cWuf1tIUO8NesVBZs/8pY+AVxczWf
	 Lu5zv5QkKoFIuCcbHmWD5YdbAL9GJmhONPpZStFFeyA1jbbtp/vJouiYf7xqFQDPIhL+u
	 imUKMir0+KH5CXY2Qzz40ftfuhDVn5XOvK8HW5f9r9BW0BXVJ80lYbGPPEAFvrbKPzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8LGty5Lw57NCx/4mcVZEBo7U88/c1ZOwURkmLhbwcZE=;
	b=wwY/KmYBT+ZeBI0JxdymbwFMXvKu6/xb1+yvqUM1NgpCGbT6pEzglbDApMlWJK8vMlvq
	 b9KzYxuQbTSySNMZ8PFSRn7yK4ZuF72Xns9YHVHI+mCc7mHfVZyAQYFD+ZMBAavFeDCKi
	 XgYG0Qvxqo628/AisDW6Nq5aQodKuPukcqljpU486W9oLdwLVN2pRFdXfDgTwKGkpSNxc
	 S1SnV2KKax47fM9W3XypczwlLypn+ZQzbXmBwEUW1nAFUQhRtTUI3AKzDwMW/DalGPZ73
	 DEdeeOwNNe8ZPSoTpg3aIF7kMws/XR510wAuKlWtDprUFTth3LElEkZTjY2jc1JUkZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=LO+NzMrl;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38110606A321
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 20:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38110606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=LO+NzMrl
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c553eed3da8so123553566b.1
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 12:47:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796590046; x=1797194846; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8LGty5Lw57NCx/4mcVZEBo7U88/c1ZOwURkmLhbwcZE=;
        b=LO+NzMrlmUWMvVept/MWKwos+cT1mFmP1hG6g9H2ahT8DNy3uTftICo1tFkKtJqca6
         TguVuBk/TCK9w+j5BYXO1xLJLFhjmMOQZmzDWaWz7Y/MtwzINtDbbfRyT8w10dP75qa9
         QdC0XlwsjVuxDf8bajvZQX9NiHUw2JWdI/9/LxxzrWPW9+4sIaX8hP5lIB1dRW3yReC6
         tlH6qg5HOdi1KfIdPuaf7+yqMreCeUtjgreX7oD528ZSKbH7inYJzp1XSqIz0my8Ah+F
         L9Q8gxWCQFiBhqAcfLpsyh58ZZ9XPpaT1iDGUigg62WolEf/3kxWuPoNzFZtuVAh86ZH
         kqNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590046; x=1797194846;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8LGty5Lw57NCx/4mcVZEBo7U88/c1ZOwURkmLhbwcZE=;
        b=umPCNqCFIBuvbAhkjyBQtc2W3/q2y/mdeAw6w/seKBl+vCL4Z7uN1qgzpSL6Y4yRxP
         yvrfPNwADygurNxvTmecWQYzG7biyl93DV1wtsJIot0OW8cG11hKimUatGhNdKD5FGrL
         uqz67z4KACGZeTjrQuR9T6/sGhhWqTjr6HiYXDGo87W6YGd33aO+/JLSWkFq8Grwkvzk
         JJbgP02OobQwoP4cpBObY6n9GomKd3vxhTBj20NIeb/tknO75yG/hVKAS2jZvQNlLb0S
         F2y3dQH1oC2Czm41qtniaNcODHT+aBHIvDMzrZxyQC8qHASGG8wkRUfOECMORzLK7lFm
         4M1w==
X-Gm-Message-State: APuU4Z+B3d6a2MS4c3bgYchxnU/lQKHmYu/+4IecuXYFnmc2eNuW4WLF
	iNfF6XzI4AMNOK+O3amxPEdmIwnv6U0AoCtTJtpWXsceXSa8mrB+6JzBkdQCCVY43A==
X-Gm-Gg: AZFdTZcgK9lM6jVJ/e2/mRX3UOdc9eTxDQ6SxoQFdZUYqMEY38mXpJQHtMVhiwTiJUP
	EFm52iaBe1H7iiENHLEK1QtEygGoXc7dLGpO2zUZcqyjOqux7n3O2TGCTf7lMdA+LNIdvlREqnI
	YFzl9dS05V63fyt/M5YOAmg5SSXnL1g6D4yDw6gLQ3OQ3tUz+fep538s2WEhFNRLQ2HnLNuvsAm
	PifHkBr6iK5Njep38sSlSK8wgmnMS3GCsWBP8WA+cm6bzJeIdDiHYOxXz4kH+79nF5mHNK58CtJ
	I3oA6CDOjCmuMJoLYLMgodbScoycqOyM+xQ1dTzV1+fiNs+9n8jmeDkMg/+w89QFlvEIOUhxrsA
	5ghQ+xCKjzp5w/2Yn9+XeaTpK2DtQEPcW3PbH4JvwWDuMlBfttRUQVijDZHom4jBRxvWUMqWjTG
	xEZ2L3TSpKwY465OS9gcl6ihQpd9i0TAro3NlN4g/Ke6SLxKVWFhj3zaVGcW4xjZsr7DTz8T8jw
	3/PfAW8eoqcA13FgcXyILVIKA0SpQk80NSZ2OUrLSnp9Mjxo7fl3Ljy78rlcbHL5TjRUtWiH0Ni
	+XSmbCh4T6ZUm27v8OBzYn9Br3rm/8toQjEdBcPksCF9N3PJhY0FSVC8vsTDXUBBR/ozMEn5MyE
	uDSUq8WGTZnQ+yrC81Ox5J03xYFN6sx6KkAj4kT+tF37y14iwMlKbeMunnQkObH9MAiIKfl30YQ
	isGfxQNSWs+BeFUSWjcNf0pd5Ny5lA7CTBpQZ3i2EMkOTxNXgkuhHI3m2LGPGLiDsrgevejajC9
	+5fvRx8fsR8v3pq5fx9CkaCI+e5hOFWgARpv/BDYbilVWxe1MPPXeg3KkyaHJ8Hgu14GxAb5oiB
	Dcjfbod+ZqijaRuzVFr36v/FSbSpzuWjgnGuaHWjGT4=
X-Received: by 2002:a17:907:9283:b0:c2e:5efe:f1cb with SMTP id a640c23a62f3a-c52621caafemr535384666b.8.1796590046575;
        Sun, 06 Dec 2026 12:47:26 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b6f91sm365794366b.33.2026.12.06.12.47.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:47:26 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	christophergriffin05@gmail.com,
	toke@toke.dk
Subject: Re: [PATCH wireless-next] wifi: mac80211: keep the 16 MB TXQ memory limit for HE radios
Date: Sun,  6 Dec 2026 21:47:25 +0100
Message-ID: <20261206204725.712686-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261122150459.3108416-1-julius@bairaktaris.de>
References: <20261122150459.3108416-1-julius@bairaktaris.de>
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

On Sun, Nov 22, 2026, Julius Bairaktaris wrote:
> ieee80211_txq_setup_flows() lowers the memory limit of the TXQs from
> 16 MB to 4 MB unless a band of the radio supports VHT, on the grounds
> that 4 MB is 64 aggregates of the largest 802.11n size. The 6 GHz band
> has no VHT, so a radio that only has that band gets the 4 MB of an
> 802.11n radio, and frames queued beyond it are dropped as
> fq_overmemory.

Johannes, the patch still applies to wireless-next 59b2054f5e1d. Is
anything missing before it can be taken?

Julius
