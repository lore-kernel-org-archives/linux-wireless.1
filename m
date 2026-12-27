Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798362877;
	b=HQiK+hs6wb7SSuhkXXD0RqrbXcj+ZM2Pmbk+P5ZHn5sJ4S3ocwdCZy/CE/Irkto8m+FS
	 akPN76USRnpaOp6lL6QmoF/LbFFrprgBihpI+caF8IkzAWhoSNJkPeID3Pe4gI2S74+qU
	 rJ0K/f0lAeZI8OoxRhP+ty+ilT/pVLkWV/FbgJw03Z2U7urm9cY1WcQm1gVu4AwERW5XZ
	 /TFQDymqZfrTSfj1bsCrWa2ThA9pI7bFA0/kZVtszEwz2yjuwQXFPlbXBSLvTKFTEbKiB
	 2DmWE8ybE9ynuhj05wSpU0u7aBq74Su60442FeKWSLNevd0MBbxKctdO0RipX2y4xFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798362877;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=pec1WzuGyDOnwjBn9PcKduELXGbv1BwSbe4gXO323Kc=;
	b=MXi7przSLo9dxs39n9TC0VLwO29BIPKrY+KFmh2ImHIraDAKOv+yN7PeYZTMp81G6BTZ
	 MPsMbKLzifOlefPZ48XgKejUCCHS6GK4ZaoRjWvjKmhjDtMQeHfqLKr/T50Pxw3Jyj7lC
	 TSquTmMsFKB8EsIQHsXe4VEz867lT3XuK9SyT+mWgvE/uY35P0xM3LePmp4q9AdIQGH+q
	 DUDxPXyAScYLD3a2BJE73VUWPm+HPXq98WBgkyJe9oOdLeetauhPn946HwVCNqDCXp+R7
	 X0XB+To9GV6qhNluYaRGuI+1H81rfe/v+eTPKU/SIqsO6qp7p4xgez/IhZVb2uQnZBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iIWQ5g68;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED818606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 09:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iIWQ5g68
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798362876;
	b=fx0Zpkc173hFKJX0JzdSJwLUZTQSFzSKxv78TCGjy5efQLJq11EoaWtwuvD9iEdDWtSI
	 V/m11v1ZajEIdmfep3DdG11zdSBRp+QOjYehxvuXJFwBzAPv4WEZyyEmN3h2LGQDJ9rYl
	 PHTD8XkIKSOeoPKlcemPShVFGChtSUeQzDd9JuEK9MtoDs5F2Sg4HGuGZfm1ok/1X5khm
	 5jKzzFkfZnCBdXekistFkeQCCSpF7MTggqrS8Kt/UHVXvWznfPgxvk4S8loYjDMWaHuKF
	 KpceP3fIoMA6+yNs7DyOPdxT8BbCjFwILgRu5KDOROjPiLU5ZBXqJzJiK6JcZn0rcyA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798362876;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=pec1WzuGyDOnwjBn9PcKduELXGbv1BwSbe4gXO323Kc=;
	b=I9IEfN3NzgTYdcbSlGbK/15eLNlXQFQH36F7oTlvVjxe1xm15fyi38zM01Hu2IgP9zw2
	 415HBm/+if8Z9ZTJwi0DVaUCiTcSGor2FgiofGenoIXCOlBxt0g2vEqMBM2Pwkfolawdb
	 lD9Xw71q4vet+jg/66LNyGZyBLjaYMcvm54scNqNOJbczbvvtumE4BVdoi0U2F6UFpC+n
	 XZAL3uNClI+r/8aDpv0St/OTqXFPq941iILMMGFGslpm34l8f2ugpIG3ZbcD0pWPXfDQ9
	 icaQ0TksfJT3zJ+YV35HhWMbp7/tkS47Wmm10z/2iY3EAzRLMiHkOry4JPctVPB1O7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EBAAF1F000DA;
	Sun, 27 Dec 2026 09:14:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798362876;
	bh=pec1WzuGyDOnwjBn9PcKduELXGbv1BwSbe4gXO323Kc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=iIWQ5g68wGlaPrQhQQ7HLzeC1pW6uIp8WrctJ+9hQilzsT6kHVkDKIRYCMHwa26BU
	 WNXACGm8UUCe3F+IwPv+9hJ9Q4L9etJTR/mS91EYo0LVvruUCNtVK2YsOv9jdn1ON6
	 XLjEEZU0RD/H4zfBEzmCJt8iZTPAi7DiPA6K9lXEVKq3K7kr13ZT6NiCeknENDH3q2
	 U387LE7FUjQXCOYwj01MH+Ac3XE1IgPLalusHruYikL1ECsArJvhcejuRNQSVdHBLS
	 64gedbnr/TtRpVsxEj4vxDDBdnwf8LDXxhUYgu3VfAXJALpyHYoG7dLKgDl4gaOGpZ
	 FV8O1F8XwjOgg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4D53358017;
	Sun, 27 Dec 2026 09:14:35 +0000 (UTC)
From: Sanju Sabu via B4 Relay <devnull+sanjusabu.proton.me@kernel.org>
Subject: [PATCH 0/2] wifi: rtlwifi: btcoex: small cleanups
Date: Sun, 27 Dec 2026 14:41:16 +0530
Message-Id: <20261227-rtlwifi-cleanup-2-v1-0-29a4763e4ecd@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqDQAxA0V+RrBswER/0V6QLjVEjMpUZHwXx3
 zu1y7O494Sg3jTAMznB627B3i6CHgnI2LhB0bpo4JQLYi7Rr/NhvaHM2rhtQUaSLBeqUlLOIHa
 L194+97N+/R22dlJZfyO4ri+V1YrvdQAAAA==
X-Change-ID: 20261227-rtlwifi-cleanup-2-1c35c1801e23
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, Sanju Sabu <sanjusabu@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798362874; l=720;
 i=sanjusabu@proton.me; s=20261227; h=from:subject:message-id;
 bh=n5Xl1B+3hUpu1feqa57CaxMcLnct2DXpGtjbcf6b+ys=;
 b=wOD50e86eRfiRcYbojIEc4Ag/Lx7eIqPpIUoNeCK3yMTXxm6w7E/WT1OS1Hvv2kkrwoOuylel
 gh0lX9nP23QAhbMg2GQ280zJzpwY/pjKPDuqqWXe26mYJQI+JO+o19Y
X-Developer-Key: i=sanjusabu@proton.me; a=ed25519;
 pk=lR2xornkxiR2/9RtB4kNKtBavW2pFguT+kNRkWjADec=
X-Endpoint-Received: by B4 Relay for sanjusabu@proton.me/20261227 with
 auth_id=2006
X-Original-From: Sanju Sabu <sanjusabu@proton.me>
Reply-To: sanjusabu@proton.me

Remove and merge duplicate branches in the Bluetooth coexistence code.

No functional change intended. Not tested on hardware.

Signed-off-by: Sanju Sabu <sanjusabu@proton.me>
---
Sanju Sabu (2):
      wifi: rtlwifi: btcoex: remove redundant max_interval branches
      wifi: rtlwifi: btcoex: merge identical cur_ps_tdma branches

 .../realtek/rtlwifi/btcoexist/halbtc8723b2ant.c      | 20 --------------------
 .../realtek/rtlwifi/btcoexist/halbtc8821a2ant.c      | 16 +++-------------
 2 files changed, 3 insertions(+), 33 deletions(-)
---
base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
change-id: 20261227-rtlwifi-cleanup-2-1c35c1801e23

Best regards,
--  
Sanju Sabu <sanjusabu@proton.me>


