Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.253
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375321;
	b=0PfMVZIihkbYIVAdN8YFAYa3NInPGPOQtFtxgGxNN80MosFJTITX3dr8pDXhh9g5ryOY
	 r0Kp8/mIrS4abUARQEt+xit8b3j0sf53zzp/BmvfvzpzYTc6MnZ7UyfRN6c5Ya6w5iDko
	 AOHBvjNWsa2ZB/2Bk3kRd1CRlI/AoIlOYxbWIP1q25jgebBaEBt6iyHBdjZpE6v0veeb9
	 PXIm+VsR3LiH2w0wEO/iIa+GfVz1UJQpwMNvPoj9XfzbGu9EsA9WQeBpqIjHBVtno9hKB
	 sFkzKNzkbG237eUQv28JHCK3TCqpyhLzqOy6JhfmWHc1vRGeQdYpB71foA5sN+QT86g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375321;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SWYTbVCr7szLLqn5Pa/FMdskID7uhvhPhTe+FHAqopU=;
	b=f+zyqoGwNjfrGPBCiNIhHtjVdxPkX6Bw6EhAzhDeTlQu/BPa25CZu3HzU4FOxaCBPwXZ
	 hMOx/8qUaauMzQVAKeQHcg0U+S22JJaJ1UFscDzdILQYwvYE2nGmk2AMAaoX/dsQHgW7T
	 YUkBser83cEXuwTv36S/lqQMUXK3IQwuiT6q06jGKGAimiL7oq59wG1yjop1lLJvGD1IU
	 feDYPJ5JIq0X6RR2qrJoANapF46Cp61V9mbWvQsnDtKtRy6SiJLttXIhlTowFEuJcyZmA
	 Uphp+rk4Y71JXgtr6XzIkHhgmhqjgbyfwgkqgwlh4wAhI+OL+22SA/HKImAAF9aPANg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=justthetip.ca;
	spf=pass smtp.mailfrom=justthetip.ca;
	dkim=pass header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=oYwVAnq+;
	arc=none smtp.remote-ip=91.218.175.253
Received: from mta0.migadu.com (out-253.mta0.migadu.com [91.218.175.253])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF66C606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 22:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF66C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=oYwVAnq+
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0roXYHi6V6qcVHjh6OiHUYpAv9B1Ot9NAiSIXjNZhdc=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797375317; v=1; x=1797980117;
 b=oYwVAnq+IplNG09l119jhLQDL6KXr+GbbZ7cStFj/k6ZBGHQcIYSiWNojIhXjjNzD+RPtNPa
 TLxUCtWedlvLF+ZOxYOWImyCFK3jG2e3i749cYY1ZaK68WEjqIcd8DubFpD1qXCAWkUcRUh1Xb8
 IfkRy5gUpEuOHaaaOa5ryg13GAChlX0s3DvXUNcsiBSBrUGDWXwwc78OEF9SLS2QZBHBnU1Mpje
 i7M1yCYXuy2wyZ1WSN+UCGw3Fomb7eitS1wI1B/6I7x8J/sZ8/6mGoXp/PBSE0RqrZjwCjacF25
 e7dHi7+SoAnMgyOV77ZsBl++sDp7KIX7+wNZym9ZSg4aA==
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e2a0e2732d120388;
	Tue, 15 Dec 2026 22:55:17 +0000
X-Mizu-Trace-ID: e2a0e2732d120388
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
Date: Tue, 15 Dec 2026 15:55:06 -0700
Message-ID: <20261215225506.22058-1-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CA+bbHrWZoAHK9Fy6vVNHD+GnmDsiRRa3iouJQNsAz=2sQUtDvw@mail.gmail.com>
References: <CAD_8ym9gtjYJPPBRtm=birBj3CWipgY=k5=YwSqEMfaETkibYA@mail.gmail.com> <CA+bbHrV63Kk_67NsJK3JHte_6-k83wyBayu2c02dJ7kZZsvn8Q@mail.gmail.com> <CAD_8ym-wHH9nbkoRkGXJzc2i9=Vvp1Cy+kh+tYHG4gjwwUwk3g@mail.gmail.com> <20261209181516.18605-1-lucid_duck@justthetip.ca> <CA+bbHrWBrG0_8=piP4By=BR5_U+awxqokTVrHDGb=AayQYqRiQ@mail.gmail.com> <20261215211606.19033-1-lucid_duck@justthetip.ca> <CA+bbHrWZoAHK9Fy6vVNHD+GnmDsiRRa3iouJQNsAz=2sQUtDvw@mail.gmail.com>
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
> Could you provide the exact Git repository, branch and commit you used
> for your 7.4-rc2 tests with Felix's mt76 tree?

It was a whole kernel built from Felix's tree, at afe54fd58a87 from
22 November. He has rebased since, so the commit is no longer on his
mt76 branch, but it still fetches by its full hash:

    git fetch https://github.com/nbd168/wireless.git afe54fd58a8781c1e96b81e42bbb67851a61ed18
    git checkout FETCH_HEAD

Then either series on top, or both, straight from patchwork:

    [1] Aaron's v2 first, then mine:
        curl -sL https://patchwork.kernel.org/series/1201867/mbox/ | git am
        curl -sL https://patchwork.kernel.org/series/1225334/mbox/ | git am

    [2] curl -sL https://patchwork.kernel.org/series/1219771/mbox/ | git am

Felix applied [2] to his mt76 branch on 15 December, so its current head
already has it if you'd rather start there.

Thanks for setting this up.

Devin
