Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672879;
	b=SF5R50RKBDNxw0UPl3XjFsRaG9ba+YZ777CMCfPdXNF3yMsHAK/4oQzZESoCapyRd8Lc
	 LHTJFez7rkgvmu2kNZAV/joD8OzxUTrHJgp1e4HyHe33Gzgr+wVw7qjXsRGBFfEJQZ8EA
	 x7rBvjpxTvtyVYBq39IzF8yKypGK5iQu1dU/gFU1+Eg37n2D3E8T12oBXedNuKNrfEawz
	 z5iFYXDtsEyU19rGVo1MGmUxIagYSTdwqhHK9mO2GYz2WxileBC4D2Gh9KdEe4bqJdPdw
	 yYo8cHNVNNFTbKBSXTSkKyhtAeF6idpwsK6r3H+uNHzyxAKGiQlozMtW4ESuxtTfvyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=R9Z2oSu+unHcEOWECKqMlbu2VHivhX7vHUXo5v14S1Y=;
	b=bYwKr2vFkTY8makWGj0FozkpK658Ggf5/rtnOKD9JuZLuf1ZyZxNLBeRjsZGs+9UtjYZ
	 GGiJ408FLUSf4z5FnlohJ5swAzTSmSmpvznYK03LyItscB2mxjG0KJv4PWbTwwFMwaDBm
	 Hq4a5MybcW733OKAQlf1s3Nq8/PKBm1KRn8olOtJGHYG3vjjYnzXGqHr9mdk3IwDqAouT
	 lTqPO56KqGRwQxoYlB966JEyLQMWEynUEHlQDUH5ZPUy7cM4T7uodeCb41Scq5GRl/jkU
	 WhwW7mb4IkFNJtl3SzDq8kfR9A52N3QOV/NE36LSELx/uTL3qw7APwN+d4Cmi6wC8nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5kHJpSO;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA5B606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 19:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAA5B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5kHJpSO
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a9be758734so3055173f8f.1
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 11:47:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672877; x=1797277677; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R9Z2oSu+unHcEOWECKqMlbu2VHivhX7vHUXo5v14S1Y=;
        b=i5kHJpSO0OkLz5lgIKN89mW/LvNO+Z127h3pQv5q1hbeUmMxwjiiO2jYlgVevnrcGX
         rI8XOTdh6/Eznp5hgVAORb9p0gaUO3po0GcK+2NqxdmU+5RSa0G8W58kgo52sloREQw9
         V/CtuzA7u/MyFW3bdi8df+Pdy3doNuQj/fA5An4QWMus3jfHokeBUL78wJYo0sqwJdxq
         oPAAXJrt+y+vlODFu63FeEa++qRVGaRunzr1QMY+SmsKhNRyMdxm0P93BKiU2GUmZvmG
         xxO10iZ9V2X0HABy0gMQCsw0nGK5AdGObICio1WDGH4YW04+MV1XPzRxM6RiyEMBMdZp
         W5vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672877; x=1797277677;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=R9Z2oSu+unHcEOWECKqMlbu2VHivhX7vHUXo5v14S1Y=;
        b=jaIzm0IdOOBlFw+6jbfWOlwK/WNBLuWd96asuo1d7P/tM8yhKCtJ4zAQ8fbbpjacVh
         +IRiqw8/+qNGvzE8JJAhcyv3guvvUpJvr4gix7U3ZxPR1YTRVOWG7EndiyGhkYw6+edP
         ey7pctbjkyUhM9FyRslwRKMMv5k79+fcXnmAIescFaMevGnVV5k+8WUfYIJ/3tLHHDDZ
         +/USRa+mxbKj5jA4iLYE9AETg2Sd4oJb7vItFeuKIQLXnTiaROYB/kNYMZEnsrr5VJHG
         tskbGZZfGOv76xMGd87kUTY0/OlTCwFm+muEE0PqQZtVnTlOA+ErM1fBZXrN/iNNfz/c
         R37w==
X-Forwarded-Encrypted: i=1; AL+hErHgj2XXcu5J5wP+nm+pFQmMzjJ9K3UE5IdZ89ySY7pcIJZoVsuQIcopZ2NY3/VufWtp90CKptmLtA6qzYGK1Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ7o6BlBmiTuvXeBc0Iuz42n0QFuCOFG6ZesKd7MV3m3IClla0
	wP+QtpulVDDMDZRi/akNSKu1ErHYP2Lz9fdQsSSqRpPBqYnUvS7t/ibtLY4y3IZFmvQ=
X-Gm-Gg: AZFdTZcfTuv/rMfelAflR4BRXXOI1zAd6joCecOrFSOYasK3TTlK+/VQwn4rhHPC+Mw
	I4m+WwNWJa5JuTJWBwNOz7lPfSGlsI/XKPT32fN3NAt7NYej6XMqcRqtHeYQcN+PEwftwf+Grg4
	0f7iqNcs875n/V1g/gDHeXuvQDxsnzXX1s3vG8Pi1cm9uFmdOsyUiijIbBSE6GRxGpBUyR1Z1x9
	BqaDTsjO8oHPjwBRgs3feYBO9YXm9dxpTPRk9xfiGusOsM5O+UbLy5s7agFr0ebYesyqfT45Iwz
	WpBfTs3gPn1698hYQVWIXI7gsFro6GwgWRkpwcIChhI+jQqHpvKyXaA4PtNRVTjgBvrX4FMmdoz
	WolnXCfPDuxlFBJOfcZvttwd3WNp5fICSp+AZowkn3ph85VkDn/XQMpdr+z38o/zYfuDoKGZzU3
	w82uKQPzpzfuTU+ccisoAfKcN0sN7rIJYzVuWmhwxhrEM3LWAhW26tH+TJzb8hX0kde7ED5rEtV
	yiquBEx9+Ilg0bWEZGXNnmQv1ac4M3XBjhyWRqEBQXarEGxzE/fCd39QFUG0HjEia7u4UFDi586
	eyT+yGa2dWa3mRhRRufz1aGFRLwcF7e3QIcInSBaiZaeQbcMhMg=
X-Received: by 2002:a05:6000:2310:b0:4a9:4dfa:c150 with SMTP id ffacd0b85a97d-4d1ea1d5f3amr24336337f8f.33.1796672877199;
        Mon, 07 Dec 2026 11:47:57 -0800 (PST)
Received: from localhost ([94.53.77.213])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm32968116f8f.9.2026.12.07.11.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:47:56 -0800 (PST)
Date: Mon, 7 Dec 2026 21:53:18 +0200
From: Catalin Iacob <iacobcatalin@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: "Berg, Benjamin" <benjamin.berg@intel.com>, 
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "johannes@sipsolutions.net" <johannes@sipsolutions.net>, 
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>
Subject: Re: [PATCH REGRESSION] wifi: mac80211: also accept RX frames
 reported on channel center frequency
Message-ID: <axcLSo-CXfALstC1@toolbx>
Mail-Followup-To: Ping-Ke Shih <pkshih@realtek.com>, 
	"Berg, Benjamin" <benjamin.berg@intel.com>, 
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "johannes@sipsolutions.net" <johannes@sipsolutions.net>, 
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>
References: <20261203-wifi-breakage-7-4-rc1-v1-1-c11ca35ceb89@gmail.com>
 <20fe63dbc68274d02d05c229989f0aa6a2c72b34.camel@intel.com>
 <axHSkgKqLqbhSANJ@toolbx>
 <3c4332c6cffd404e8547f0b7153a2b93@realtek.com>
 <e618dce9c12c58ed3540cf22ec6b921f24d93557.camel@intel.com>
 <56cea3c7ecbf443893b4ba40d0afd6c9@realtek.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <56cea3c7ecbf443893b4ba40d0afd6c9@realtek.com>

On Mon, Dec 07, 2026 at 07:17:31AM +0000, Ping-Ke Shih wrote:
> Berg, Benjamin <benjamin.berg@intel.com> wrote:
> > One would be to just not report the information for data frames. The
> > link_sta will be set and mac80211 just double checks that the
> > information is consistent.
> > 
> > The other could be to simply rewrite it in the driver. That should be
> > pretty easy to do, at least if we know that the frame was not received
> > during some off-channel operation.
> 
> Thanks for the hints, which I sent following a patch [1]. 
> 
> The rtw89 should report frequency of primary channel for all chips,
> and we are preparing new firmware to eliminate the gap. 
> 
> Catalin, could you give it a test?
> 
> [1] https://lore.kernel.org/linux-wireless/20261207071006.45778-1-pkshih@realtek.com/T/#u

Tested it on top of the same wireless tree commit as my patches were
against, with my patches not included of course. It works.

Thanks all for the quick turnaround time. Sorry for reporting it late in
the cycle.

> > 
> > That said, one could relax the check.
> 
> Not sure if other drivers have similar problems... 

For the maintainers, would be nice to get one of the patches in before
7.4 final. I guess the localized driver change makes more sense, maybe
paired with something in the log when the mac80211 check kicks in to
help with future reports if similar issues exist in other drivers.

