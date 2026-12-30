Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798619716;
	b=cf4J1QQ8czRgyvJqMsfbseeN/TXMNaaEH3H+5/p6G173x1+oZTrtsG+LVd6YhzomIBKc
	 4XDGm/h1IxZZoHe9YhA4NtmQLj971elEsx62hNPY0c6Rul6cYBX6FChEbYRrXETNxILYb
	 OEeeKnDXpmFqUbNWdoNqcS0ndmuJGU5ILZqLiXObG6TXnJNEkFmSzNrdq6teCibmMSNaf
	 ifyK+DB5Aiggb4T7BUPm9v1hycR8jcOUu6IVGfrN4MYFPFXW9ZuKnWZspo32wHFGrvQTn
	 8C1yoPMcEmMS68WrCa1JIvEO9r1Z8mmIl3xAhECzXUVwkKDeDxeci0HAbaoBVYBkg+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619716;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=OLgCNTdgCaRZhmZMaLq7jzPUIt9E31rnQ2Yh/hlg/7U=;
	b=Xr+FNA84shhWOyxknDtL0F9a6/nY3wm2zXsc+wQ+oc13AiwxSUXmzCG2kVge1orhGyN3
	 nfRBggP3bXC8KSsInAkyhNvTtaym69VKOjprJvXBvx3K16bCiOv1cS0yfT9nsxwLpHCyc
	 wokvK8HyC6bvqChwjW1KmyaAHt2AVvw92PZ+s/7vSIFzIrKaPMUKbhMIyCbYe2pjxpSzl
	 0hOa/6zg8XAAeuKxVfPhjVtAgjqiK+QWGEiNOGtqPgu83kh0QVgMu+Edvp1exLZZF2FUO
	 kJyWUVdWxnuiIpfA1hlHpexXkS1rFf1wMiga2mKqsQaTGD3wiNZ7v/wyOFlXfAmJlYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ReOdgXw2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C138D606A684
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 08:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ReOdgXw2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798619716;
	b=aFv4r7obyJJk7mJwpMVXd7/jlUwBS/BrRA7rKQn1N9SLMNdwpYepuQn3jHip/+I4smzG
	 m+rE3BZCR6OA/gbdAM1QCDSCkg7KCF1LsoTflbUMC0Nh719potIP7mKYLi8PmpoSlckfV
	 2Sd9vK7py1xHCQqCFTSzBE0Ihgw41gYctBcS2X5e+mm9JDRBeQQVNEV5afAk/01RIhBgc
	 ZvsfiGfSspRSo40vF96JcKVL93FRv4Bv7CjCI5N53+w5ajTjcU05UKJjOk1ng5esft5tg
	 faDioPNpDe3MBL8swwsoScUn3c623PZml4PE/Kuv6vEq9iUtz3Nf5vATjKQVsc/PRgw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798619716;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=OLgCNTdgCaRZhmZMaLq7jzPUIt9E31rnQ2Yh/hlg/7U=;
	b=uUlHLwLwmDkRZSdm0WvpyD8prOZTyZiaV9P1N9oNbGdAGYa4qFWN2jB+b6Krd/7t8MxZ
	 jPsT9tsg9rq0qgg5vaRdfHPUnf22sejJgkA23I1T6oACZ0JEzWoxS8rAsx0yL1+/9iLCB
	 jK6RTAZlti8W9cda6KeqVpqDCJ3pWR68e6XD7B4+BuNgjoAK19nKoUfrdKBRjI0RbeG19
	 Ew4P4Ghs91P/XyCi0F479sXkGgVxuOZ1DObOELQUHPsj2Cm26BrK0SC3t9HDF8oVzPl0B
	 1EhtL71qqjHJsGn6XV9unPUNNfbFfzj2VBtGkZGVipC1e9U2IAT/0qjqIkx6DAxn1WA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DCAFB1F000D9;
	Wed, 30 Dec 2026 08:35:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619716;
	bh=OLgCNTdgCaRZhmZMaLq7jzPUIt9E31rnQ2Yh/hlg/7U=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ReOdgXw2GrJks3LBsbyYxVimC2B8h2StGm/1/3GbJqBHW+v4AChP81ptu8xYckaGK
	 fopwejK57y4AKm63Q2PUudQR/7rigJjGl/5uEAxnQdQgyTI29To3srVgD7FnarPYSd
	 4WVBqiLqzCpBBC4++lChIq0/AK9M6GCfrE4tL8d6X8XW8od+tFLGBACQ5HnWANZNBb
	 g0YsVwyqvP5S5AhuSThkZdAi7cUsAhwpP6kKGIdUk9HKkVKGo+wv53a7R8FAze7xpb
	 Kn0ozq5IAHQelUU1mG2R4HYxDjoChbZNaElWAuczMd5R2jBH2WPrr+yXFHroujUf99
	 6+ERCi4iKBJJg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6E50158A57;
	Wed, 30 Dec 2026 08:35:15 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Subject: [PATCH iwlwifi-next 0/2] wifi: iwlwifi: fw: avoid u32 overflow in
 the RXF and TXF dump sizes
Date: Wed, 30 Dec 2026 16:35:14 +0800
Message-Id: <20261230-iwlwifi-fw-dump-size-overflow-v1-0-d664d52b117e@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAELCNGsC/32NwQ6CMBBEf4Xs2U1KNQj+ivHQlq2swUJaoETCv
 9tqvHqcmTczGwTyTAEuxQaeFg48uCTKQwGmU+5OyG3SIIWsSikb5NhHtow2Yjs/Rwz8IhwW8rY
 fIqqTEXUtmmNlzpA2Rk+W18/+FX5VR+sEt28aZv0gM+WLzGsVCLVXznTZ+n+WYdj3N9KXW/PEA
 AAA
X-Change-ID: 20261229-iwlwifi-fw-dump-size-overflow-a4c0880936c7
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>, linux-wireless@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798619714; l=997;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=Lsj9c/VuVKiPct11pe+o/UJJA1zvBrxCuiM+cZL71UE=;
 b=OCvSNFIzXsNo9JOQNqwf09yannS/ah+edYKb/09O4dXjpaTNO8ajIoi6pA5RO3NcptpKRq86T
 I/gnbm87N9LBy2mSfqSIz8p+i3jyLtHR1MOijd89R8IrBjAHAK38nlE
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com

The RXF and TXF get_size handlers of the ini dump add FIFO sizes from
the firmware in u32 without an overflow check. A wrapped sum leaves the
dump buffer too small.

Patch 1 fixes a bug found with a CodeQL-based static analysis tool that
we are developing. I noticed the bug in patch 2 during an LLM-assisted
review of patch 1. Each case was reproduced in a userspace harness
under AddressSanitizer. Not tested on hardware. Compile-tested with W=1
on iwlwifi-next.

I used an LLM to help write the harnesses and these patches.

---
Maoyi Xie (2):
      wifi: iwlwifi: fw: avoid u32 overflow in the RXF dump size
      wifi: iwlwifi: fw: avoid u32 overflow in the TXF dump size

 drivers/net/wireless/intel/iwlwifi/fw/dbg.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)
---
base-commit: 8872f939d959cba371d634e1e153f5f75bc48a25
change-id: 20261229-iwlwifi-fw-dump-size-overflow-a4c0880936c7

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


