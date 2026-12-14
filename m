Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797230663;
	b=NPUHnjqZs1DcF1CGvMtyddODnUvKSjT5OmOVha5ksJyUfoXsApxkGfG5IIPszku29Ywl
	 sLEtgUtyP9bSjVeu4+V/Z4fDxt9bR6e8yqPYVpWeX1IHmJ+NbfzhfNWzoqvI0Qi7qkscK
	 +izLIiRTqh3lkn2ZvhLEuB1l+eoLQJYOs434KqoruY7Y6+/pKFEndWCeSIMlUxKMrkS+i
	 Zc/oeAmRPgin8FlE34weMDL2wrU6AdB6NL2UKGrXymtLRoeD2G2pZl9jbChjwdWvsYTw8
	 DYPwkWQdDW3VVY65QNv7N3bW4J1l1hTBs2U81fnseiWNDPsHquEsDHi7e89+yCqNHAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230663;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=KbDbc+NUS4fOmA7nYEm7SLvtYH1bq60pZaVjtN+A0Zo=;
	b=U3EcbRkCgyYuU/nLX4V0vdfGo36RdgGRkqqFLHk3B0HfC2iuaW+/R6qU5mOW7xA9iyNY
	 HHD+mne3yokNsobrV22KvMnMqcxFuUgDfBcEjbuXQ1W+f7FhK9khdsGug46SDYD5QBCL2
	 ByA2gCKtkVl7+gAdqHfeTxnGcAeYO7jjbZ7CAux8meZazzl6cQYIG1fMd72wJwWqOGjZi
	 /Fx6ldgmHUAGvLrNQkIU25cHC+SJvA9dO876rsDrSYesC/sWFww/IG88LHbbdYMf3kttX
	 ivCBqX5YdKpwbnk5n+Fby3M6C5rF2T39bh3DS9JiPJAaTf+NidtI8ubaqAZ2/JFjXbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQMGSVqr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C83C0606A31D
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 06:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQMGSVqr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797230663;
	b=1tHUqadFUkOpuuWgd7fEeB3jnBe31APWvfOVQPpoQ40NxLn7CVTt1QtjVEIQvQIVMMdY
	 yPdkgbu52MxNps3elfJ1GTaM6Axj5/1+gb2c1mFgCPcnoQ3zrCqTZONAxK1SoumD/gzRW
	 tw+rwAdgdX/pfyvTq/Q/eo6hm0OLpBKu9nLiPGGTyPVKRO1vXwvGKl4k02EReHv+MqyFX
	 i1683R4ExZfNRenZXiGggjsDmVoXP3E20hd5iARfjZZ8/eL4BuIqNLPJ4fY8DIFMUNF+2
	 n3QYP5ELHyRN0aZFgCtsh74HAT9WFx5h1Dpc2Use3F8uf0F0DYoRtjCpuCZjWatidOw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797230663;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=KbDbc+NUS4fOmA7nYEm7SLvtYH1bq60pZaVjtN+A0Zo=;
	b=e9VaS+L06qbSfkPwmDbwNsd6yU5a989rbcCDgeOnMyKHAMip+lmZvy9F1edzYIZ9Q2rO
	 AvL4Q3W2ZMBdCdy3bqMWLmWnmXU0HcH5yqooMSiYKCqc91EPxqIZ05s9zp36LGe57sDok
	 fsPITAcwGrMs0j9mkzmwatIDe5vnqQqNvu1vAI8S9uFkJoo+v7SF7GWGCWiL25Xi7umjY
	 E4sbyUPjQVoGryzLdJ5ckbvbObQ1mOl+7CK22Qu5nIU3V1UH6uoYiclugptzaB/Qix/Vf
	 Ednz0d7txSak03RYIM+Twt7khoqdC/iftCIMC797y9PDAwVDlDuoyrgoy1ngGUUqMrg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F0C0E1F01563;
	Mon, 14 Dec 2026 06:44:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230663;
	bh=KbDbc+NUS4fOmA7nYEm7SLvtYH1bq60pZaVjtN+A0Zo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ZQMGSVqr8IeO4p0ZzJutWWxSu2/ur/ugBoGo9yVjyK+3KU776F5d+OXQgRFUTkyle
	 qH8EiPbhMgOegQGYNpE0O3vFOjD/ISfZPd+hVzAFIg8VZ0kq9m24pfPUFx4BNerPvQ
	 QkuEfCzxUQCZsW6TSl7XZ8NstBjGZiq+xdm0cHRtW6tSCWbOzAuwhrdjDePY6vO7Ub
	 RKqOc1mFC+kzxM3utrJ/Vw/4qjS0ZTFGR36sMpclNwJp4xmCxE4qW3V/TSfNFegd3R
	 eG1jRnLss/Gy6D8IzEZ6/cIhGB6hiDydu+6HtBlCJg/gPE1NeLzGjuDEq1KXbALgNX
	 D8fdvlWhMLolA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 87B80539F1;
	Mon, 14 Dec 2026 06:44:22 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Subject: [PATCH iwlwifi-next 0/4] wifi: iwlwifi: dvm: validate indices and
 lengths from the firmware
Date: Mon, 14 Dec 2026 14:44:21 +0800
Message-Id: <20261214-iwlwifi-dvm-fw-checks-v1-0-b84e12bb9750@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAEWQH2sC/22NzQrCMBCEX6Xs2YX8QAVfRTyk241Zf6IktSmUv
 ruJ4s3jzHwzs0LmJJzh0K2QeJYsj1iF3nVAwcUzo4xVg1Gm10ZblHIr4gXH+Y6+IAWma8a96pU
 1VntNCmr3mdjL8tk9wq8SeZng9E3za7gwTW268YPLjENykUKz/p80CLbtDdFIr7a0AAAA
X-Change-ID: 20261213-iwlwifi-dvm-fw-checks-70603231f1c0
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>, linux-wireless@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797230661; l=1174;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=elELH40KkaEQgHW90Zr0iA2FlTVXbPg1KBBHwVgHwhI=;
 b=j4LdwxvDHHNguzfVyIa8C9U6sDTkN/PT09hbrhsw0/RmUxpgnwlUdxbqOfGvdVyMsbJHAGoYh
 8A3NLY6mpXoCCZ8FqLPyOctbXGi5nXYL16rC9mGaz6gzxfDw6NO2NFQ
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com

These patches add or fix checks of a station ID, a TID, a NoA length,
an MPDU byte count and a TX frame count that the firmware reports to
iwldvm. The patches are independent.

Found with a CodeQL-based static analysis tool that we are developing.
Each out-of-range access was reproduced in a userspace harness under
sanitizers, which report nothing with the patches. Nothing was tested
on hardware. The patches were compile-tested with W=1 on iwlwifi-next.

I used an LLM to help write the harnesses and these patches.

---
Maoyi Xie (4):
      wifi: iwlwifi: dvm: validate sta_id and tid in BA notification
      wifi: iwlwifi: dvm: bound the NoA copy by the notification length
      wifi: iwlwifi: dvm: fix the RX MPDU length check
      wifi: iwlwifi: dvm: validate REPLY_TX response length

 drivers/net/wireless/intel/iwlwifi/dvm/rx.c |  9 ++++++++-
 drivers/net/wireless/intel/iwlwifi/dvm/tx.c | 20 ++++++++++++++++++--
 2 files changed, 26 insertions(+), 3 deletions(-)
---
base-commit: 23ef8a20c1cad293391813a415a19774ba29116d
change-id: 20261213-iwlwifi-dvm-fw-checks-70603231f1c0

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


