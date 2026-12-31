Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798701734;
	b=5iTf7F8cckoHYBBqaWMmNnS4o+8tGFEPa4ta770Q6VbTKvdzgkyhE+XKs6qY/1bweTSy
	 eVG8KmS29ryPwGF5gYet3oFxBXQLlRxaGaiGD6XYJAc2estix2IqdTBo4kSXAzr9jGmU8
	 CuLLpveqlYhNDfljjHbDEKpuPlo0KiSa1lpdOIJCp3rMhz5A2s6nSA7ji55xdb+H+iOga
	 lpK8ji16cz3Uk04HAQwhVVeisWYSeTPI2dXXbO0na6TRDidAno46eOE9rBJMvgybtGoqF
	 qgkvflJHZw+Dtff+lKzVLPBXqnBPa2tg/u7XxV7MPqLfL9yn/W+HtCEGKbDbJOKnPcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798701734;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QvrNX4bRWilXnOjRRU+xBNYxYvDTPJ8zDx5w2ESzJtU=;
	b=iBJ9fa5N9Gch2KKKtm3COThFfSTomqkEaly5YWE0mB+2qCYOGKGZ9iHhJEiJb/4swnmM
	 lTTqJQJBMTKw/u2TyOaNy46JUH0GwijgE9Nmq/U/s0DcWr5Qz3wq/Umzv1UAMIjT4MJ7V
	 QY7BaUeMK1JdnjuvE0f4/sW23eIheru3nNpnbPfh3ko0UAt/emCjDgzbgDDV4OWmbR0BE
	 e4FKwkKycTC0WPlTCUqv98b6s+SaBBqXs2aV73u12Vf1XgRJm6KkWEhGL/xWBldO7CQDm
	 qRlV1NDTDminP2zNJHi5qj/FcsXi70RDxGD59XKZpxOcKlBsQcKfhtku8HiLTavSzwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=IfjKiaq2;
	arc=none smtp.remote-ip=185.70.43.99
Received: from mail-4399.protonmail.ch (mail-4399.protonmail.ch [185.70.43.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 928B2606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 07:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 928B2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=IfjKiaq2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1798701729; x=1798960929;
	bh=QvrNX4bRWilXnOjRRU+xBNYxYvDTPJ8zDx5w2ESzJtU=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=IfjKiaq2F6n3iq33A3swJAYoDd+Lqnq2VKcMhCFz9b2Z5RkpctrxK7Hkz/6VgU6X3
	 beRRfuo4H+Zbpvf2nBI6iWoim0bsBs+S9erB+Zq5KUHorUsI/zg/LMVT6P6qBvvc8f
	 /W29ann0lh2BnMBKgleFjIYzDsT2hDbog/p0y5ABivyVkxv4b0UneqoAlMcMsWVJLE
	 Nc2j/nqkHZghp2O/wdDEHIGT4UCWcob+QpR+9CRJW+MLl7cijZEPro1YPzgJQ8Ufa2
	 3RCMraekP2ZkzkPCNmUt2q9ckZNNT51F+0jzj09nmDO9k/I9ntiaZ/bN97KvX0Ra0h
	 TeH0/mSOEsxFg==
Date: Thu, 31 Dec 2026 07:22:06 +0000
To: linux-wireless@vger.kernel.org
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Ping-Ke Shih <pkshih@realtek.com>
Subject: [PATCH v3 0/2] wifi: rtw89: consolidate PNO cleanup and clear scan packet IDs
Message-ID: <20261231.rtw89.v3.0.f435c9a963809121@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: af3c905de49d7ec5fc504b908bf508a080993f11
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

This revision moves PNO setup cleanup to its caller, following your
review. Probe-request preparation and channel-list failures now use one
error path in rtw89_pno_scan_offload(). The lower-level helper only frees
its local skb and any unlinked packet-info allocation.

Normal scan already has caller-level cleanup. Its patch now only clears
the wildcard packet IDs after deletion; the extra error-path releases
from v2 have been removed.

Both patches are included in this series as requested.

Compile-tested fw.o and wow.o on x86_64 with Clang 22 (W=3D1).

Changes in v3:
- Consolidate PNO packet cleanup in rtw89_pno_scan_offload().
- Keep the existing normal-scan cleanup paths.
- Reset deleted wildcard IDs in both release helpers.
- Submit the two patches together in a new thread.

Previous review:
https://lore.kernel.org/r/1eab59e302b64ab28ab1df4ab6e68a5d@realtek.com

Jaeyeong Lee (2):
  wifi: rtw89: release PNO packet offloads on setup failure
  wifi: rtw89: clear wildcard packet IDs after scan cleanup

 drivers/net/wireless/realtek/rtw89/fw.c  |  4 +++-
 drivers/net/wireless/realtek/rtw89/wow.c | 14 +++++++++-----
 2 files changed, 12 insertions(+), 6 deletions(-)

base-commit: ce5f3ec3f7a011efd8c840e40d880b1cb47cda6a

