Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969231;
	b=YBcQD3G1YRbhQ/KkLBlnkVU+AJvryISLni0zL4DDv0DPoOm1Cu44vNCQcl8Sj5SzANqX
	 ONJcHuL/HSnckznSzpI5+cq9vwRo/I7v9z/YNI3ex/Xm5WHFCUvfTYdQTXrxrAR/4HUZp
	 E355j0PZfITkUoLO7pA6KDZYvvsCtmyKaoX/MUUlAjtfZrDGXni4qOC8SBytpBuWbQ+NT
	 Z2QC+Dhvzupqcp7PC1k91AdfsWxc4voz5iT3u5tfZ7FyKiu+kjoO9h4WAmmnNY62iqs5H
	 95T7o3KoH9nftJH+/jMC2zB//FLIdxlZx2EMecIkzOF0A5qzrNj8lPeaHdVNEWjyaOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sonAfdxNyP+8cMwh8Y1I2aUBfSJNd63uwlDtmflGQu4=;
	b=yxFWhFk3R09Y9G6WZJscenGlL9akWK/NngVoiQ6JDO3QHQNmz+oHYkc7LqxYzeOxcvhC
	 8bRb0B02Wzc7+iJFXhbveT9TuMQ5KrKu7DKGJt3qoIQmM9oVQldtaA2MuyiaoPUcPfmPL
	 /eDSWJifNXfwD0VhPPkTyfPio2xKvdb39tpm9G7ZNFjuoyB8nRy+0ol9IKWWnXYqRKFro
	 d8rdZs2wMCBI8x0eUXFi5LA+GKqxpwXJzg9Wu19H5d+q+RP+PMGVeVQORpuLq1DbaRF+I
	 12JvqvpXjSVvW41PfGrpe431kVGPjLyPCDGvzZsn0vTeOxjkSKtzbJ/iw/58ieh5opw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wn8jqmhs;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D60606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 06:07:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31D60606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wn8jqmhs
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b04c79c9b6so2901531fa.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 22:07:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969229; x=1797574029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sonAfdxNyP+8cMwh8Y1I2aUBfSJNd63uwlDtmflGQu4=;
        b=Wn8jqmhsHolk5rmfRNZWDqB245foU5yN5/zHs8zU+HFr4CRPeCnzN/npx+KL461YCP
         jR4vGw+aCZu59U5Kv6PZ7xEAUbujG7YosXU6Jyaf89WYCIF07+3O1qCy4hWC2aOA4SQd
         DUBan6RQUzbCeoE4TAs+KAXuxExAkUpl4VWc4bx/6KeJlF5n0+ZX030gqDm8CQWSQ0EI
         H6AlMUB4P+TcnEwWwXt0Kuviq/escO+9jf0BIPdyl75Fu/XzalOG69TRlMVcXf5+rYZF
         WXzgpc08R16WjehHcrymm8ZB0TCJyEuKJCJh7ItAzkLZqmWBqlfM1zP2yjePWfdMDVqc
         oLOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969229; x=1797574029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sonAfdxNyP+8cMwh8Y1I2aUBfSJNd63uwlDtmflGQu4=;
        b=v36YkU7RMqTeHiambatxu2nYx7qlKU1//sOaVueMW9sGdC9DXasfeLdHSIJiuvfrC1
         1UYl8IdkJHxycQH6yrNQ+G8yrUxLWZUyctcGkfQv4lkp/d0MsR39YVMcwtqDxXmhXD8O
         GuZhklE8OeAE6GrN89X3tbXaCCQ0+ZQ+otY6em7emh8yjb/plpeR2GIFZ+WXjJCfG/Zw
         blaxJ12xfxdvqWke4Dy/9CKA46uRFKkmuwHjfrJUbZEY8ePoRPX8ZVe7MrZ2EacxVKEL
         BMvrycW3ohzJ0phEmBE4RPmkq6az7T9HEF7v2mVXG3cvyD0RDFpQrW8ZZm4UqgZ3+sSL
         05Ug==
X-Forwarded-Encrypted: i=1; AL+hErHVBtrr6yAt9hS7GEKHPcLsz5HY48zj4V94fyVTP7FwS2XPvvEzWUeZnuY2JoiByBrKZB6EyGtJgxjglEoylA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFMa7zFb26ZsPVh+yC7gxgMLFkArC9N3FNW/klyoAwYmMrXmk4P
	drm4uV3q+ybJpjm85c6BRjJL3nOFBBO68AQPu7d9dw8UyOno1vzGD0k8
X-Gm-Gg: AZFdTZfW5doMUdGo4Im70cbDGNXZA8ofvOpTR0ZRBEMoOMIi3KWEgONPxrSp2SvYWgV
	E6ykwiVFk5UnRTnzBaL1NDT5F10mdRmPGcL1rScvTqLh81vpfjQMLCnK8msK94rqOcySUYBlow/
	ZzBzCHGmdWdbsCws59pH/nLukoJretE5gBQ53nXi4SBYkZMzrSH/+vL1ZFAfMIbyiGtcZAxCnLC
	S+MeyF4KlDrURV7wHLWN1dJIo88FWc7LIuDz4ftiwtjabMTswru7z99Zaa9thPQZlyWWz0t4mb3
	22gEpK8o35tlNC4ojNsV9I7JTjFqCCizEQVvxWxhIuQB3Q4s/SuRMud1dQfo6RFn3Zic3wh9BYO
	IDGjs+jfcwIEyIDtookbglsnFnz9WI9SpNV3LWxnknJ0lDJUVBwyqVaITkCxODs4QteEskzlH3R
	eAWjzR6tu5rvvO3PiXn2BlhIpqC4pq3L7zBKcab48BFv4f6MDe5XEeusMWUmw4oUS67DafMFRGT
	j2HtrNz+Nn962kJn8/1XYfEs1k1OhOciQKkNhIqlQ+4D7HrCJgDdJETDf0PBqZXapoNwVHQLOLO
	nN8dNizGGdLzk23//hG+shUnnfD3RxRhH76Jzx8kShy4LQomQ/kkoVSRl1/KoO52P7pOiB/Bg/X
	ZNfMwZgZpi318n6mw4FzSy4DT4V4=
X-Received: by 2002:a05:6512:3d26:b0:5c3:98ac:329f with SMTP id 2adb3069b0e04-5c50a84ad1bmr81665e87.0.1796969229086;
        Thu, 10 Dec 2026 22:07:09 -0800 (PST)
Received: from tach01.nordicsemi.no ([2401:4900:1cb2:5f93:bc34:bad0:720:371a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a674e1sm335317e87.81.2026.12.10.22.07.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:07:07 -0800 (PST)
From: Chaitanya Tata <chaitanya.mgit@gmail.com>
To: Florian Maurer <fmaurer@disroot.org>
Cc: Jeff Johnson <jjohnson@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Johannes Berg <johannes@sipsolutions.net>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	ath10k@lists.infradead.org,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH ath-next] wifi: ath10k: disconnect stations on every firmware restart
Date: Fri, 11 Dec 2026 11:36:55 +0530
Message-ID: <20261211060655.2098288-1-chaitanya.mgit@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210113649.3085487-1-fmaurer@disroot.org>
References: <20261210113649.3085487-1-fmaurer@disroot.org>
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

Florian Maurer wrote:
> I tested it on an Aruba AP-325 as a client of an ath11k AP, with ath10k
> from backports 6.18.55 on OpenWrt.
[...]
> Clients already connected to that AP still stall until they reconnect,
> with and without the patch. With ath10k-ct I saw the same for OWE
> clients of an AP and on mesh links (open and SAE). That is a separate
> issue, but it may be worth handling AP and mesh interfaces after a
> restart as well.

Thanks a lot for testing on hardware, and for the runs without the
patch. The stall on open links too fits the sequence number half: no
PN there, so it is the clients' reorder windows discarding the
restarted SNs.

The AP and mesh case is the same bug in the other direction: the AP's
firmware restarts its transmit SNs and PNs, and every associated STA
or mesh peer discards the downlink as old or replayed. It can't reuse
this fix as is, since ieee80211_hw_restart_disconnect() is station
only (it WARNs on any other vif type).

Before writing anything, which direction would you accept?

 1. mac80211: after a restart, let the driver ask for every station
    on an AP or mesh vif to be dropped, with a Deauthentication frame
    and a cfg80211 notification so hostapd/wpa_supplicant see it.
    Clients then reconnect, like the station side does now.

 2. ath10k only: restore state instead of dropping it. Tear down and
    renegotiate the TX block-ack sessions so the peers move their
    windows, and pass a TX PN above the last one used when the keys
    are reinstalled. The second part needs the host to know (or
    safely overestimate) the firmware's last PN, which I don't think
    it can today.

Option 1 is blunt but works for every driver whose firmware owns
these counters, and I'm happy to send an RFC for it.

Thanks,
Chaitanya
