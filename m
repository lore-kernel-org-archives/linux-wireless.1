Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797311419;
	b=bd6S6Af4PRxSGiChaB2S/Af1z+zc+WuEQwpkpun0qFK1Oz8cqazmGIrgC8w9iHjMcqqh
	 r92jwhaKE66GCKwk8qqCSmOd+0hZn256nIeDN5QWxuA3zigqiF70wgUHYioGsq62vme8N
	 Ya5alcZvz6dBcoxg1uNK4cPWnoFtY39gWvSFZ04Vr9vJCJJNqNC8pvHbcDz62YkzSZAP0
	 GdeydEwBBbli6TiCiTEMXBDXfTO9nbNnm5pIOTK5tdDQSomHu/RWzWGjFd7sd8MkswYyy
	 PyF2D+WrO+YukIGpA6jHt/fQ6OtXRtIVpcYRPbSdRHAArKfD5NEWNe5bi1v0NxW+B3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311419;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=sASlnBid3qT3vwJL/ismZTgUaj6eG9rj4NPiFxGEOY4=;
	b=yVCWsG14Mk9UVZ2lcu0khx7QayED3p26Pfp243mjVNLoVfIu9mIjYI81dvoBmUZgG6Ny
	 hfRwNVPmnUBia5cBmyw4DrEWErA7ElddtjG97KzoRSPmSFiJy5Xg0jAHoqFiOU01Cf2Lp
	 5b3Ilpq1DFJHoC9Z6L1IXtiU7C4bIQDXDd/JhmrgRZKT4OXO1HfMV3PkzVkhKHrlA9/hk
	 yO3huq0tUY3oLVIrKnIE0YQvKDPxCvEU3xTnFxLLQP3ir2WllAoQ7ETC45zUyt7BiuqOu
	 /6aQHdxj7uwysgnsUorOZz/JVuUW+d2EI1NWPairKOcGM3QMPE0YMrm70QrjyYIpPTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NeCWMSaQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F441606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 05:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NeCWMSaQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797311419;
	b=gSpCSZoJff3+gLfz7YgDR+bVFXs7ebh94cL+Pal+IIWN80gMitrkf94tJ6vDKtDyXDUV
	 6uaP/AAo3T3kSE1U+3HwZcuf4FqXo/yoqepKGiuhNSeAIvIYMPjjFjXJte/cYw2zbrEIr
	 DVs3IoZMTuNIyvwIYpBwBHptL4G/KL4aA4QUtXcen3vtIAbv+6YX8zkAfVVDLYkCEc3eL
	 Ul9I3LY+6uazaZLWzfujGx93XUQnwuxlnJTsMAcbnIKGWWghlRMthXX0V5p9Ii00E9Qy0
	 YAqPCKzKFC6QuAIBPRkDCE+y65FsYP/Tm6DDC4myaj2llTgiAOUuLB5CC0DkBPY8IZg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797311419;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=sASlnBid3qT3vwJL/ismZTgUaj6eG9rj4NPiFxGEOY4=;
	b=pO+L3LEwEwFrMsxQl9Q7Fb4k+svH15nDsMF49q29UkY7RXptyKjqVMasZCd4dX9axsTW
	 IzxCs/BhawkChQGM51rCSPXuChSlaOKkOTWCO0TsfxngrFba1g9DllKoNF/PdSyLDEpuq
	 qZMGj+OhP9yVMA1sIL559dJM6mdglwAYfKac0AR+x4YU/NpfUAcYqr6U00dt3AqQ32aSv
	 EZ0m7isSlPqR4fxEj1jgxC3HDa3EzriAx2tSQaBek7A6mH+juR2RvqpXhH06utReD+sgu
	 fur6RPTma9yFLhwROr+jZlNUEG8ViHzXHkeGEX4cmqVc9p5UsStSOBX01Ju2a/BiOBQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C754D1F01564;
	Tue, 15 Dec 2026 05:10:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797311419;
	bh=sASlnBid3qT3vwJL/ismZTgUaj6eG9rj4NPiFxGEOY4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=NeCWMSaQyDZtEHUQr+s/9cGCovJ/IqI3JiArUJt76uQRE73Vvi02I3ZefSjIg+KDE
	 YI54fViPqGrDgWqVtrmLcs6Zu8R6gUCNsfJJyDBJ/iXVafbzAHPp+5NJGY2JT/ooOu
	 OBL58dkR754bYPdKMEkQxmn86AGkJzeEMIkjperVNEKQNPiKsIrzlnv5OCqxUPpr9K
	 tZbsJc/aHenCQK5jS8BHnebXe4Ic9/38eruPGnwh+q6GUNd3LaMgtf0xWmM6xUksRw
	 e8n1cE+V9AGwoeuEIrDGaFJ55PC1OP8mtk3HHqiQLbAoQPLu67BcXH10DHm27dLffs
	 caLLoVctqOnbg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2A9A053F96;
	Tue, 15 Dec 2026 05:10:18 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Subject: [PATCH mt76 0/2] wifi: mt76: mt7921: check the length of two
 firmware events
Date: Tue, 15 Dec 2026 13:10:16 +0800
Message-Id: <20261215-mt7921-event-len-v1-0-6e0a5dcb5277@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIALjLIGsC/2WMwQrCMBBEf6Xs2YUmhRb9FfGwiRMb0SjZWITSf
 zfRo8eZefNWUuQIpUO3UsYSNT5SDWbXkZ8lXcDxXDPZ3o7GmoHvZdpbw1iQCt+Q2AcRmUyPMHi
 qt2dGiO+v8kiVHun0a/XlrvCl2RrnRMEuS/Jzq/68badt+wCdgGvpogAAAA==
X-Change-ID: 20261213-mt7921-event-len-cfaaa710ef3c
To: Felix Fietkau <nbd@nbd.name>, Ryder Lee <ryder.lee@mediatek.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Sean Wang <sean.wang@mediatek.com>, 
 Shayne Chen <shayne.chen@mediatek.com>, linux-wireless@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Maoyi Xie <maoyixie.tju@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797311417; l=1003;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=3AVKiFBzo5Ndh+9hcW6xe+DVfUhXlM79qTbY+eijQGM=;
 b=Mgr3swel/Odm8e2ogeIQYU5SqKF78QUvCz58bVTJJ0Nwh8gxYgGm1izqmxtn2aZO6NCq0iQju
 dwUGbtS4k74DUwSATbFrtlO3LA9vMOzI1kf9A/rsWLTHEdtWoHqxzcz
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com

Two mt7921 firmware event handlers read past the end of a short event.
The patches are independent.

Patch 1 fixes a bug found with a CodeQL-based static analysis tool that
we are developing. I noticed the bug in patch 2 during an LLM-assisted
review of another report from that tool. Each case was reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.
Compile-tested with W=1 on the mt76 tree.

I used an LLM to help write the harnesses and these patches.

---
Maoyi Xie (2):
      wifi: mt76: mt7921: check each TX free entry against the event length
      wifi: mt76: mt7921: validate scan done event length

 drivers/net/wireless/mediatek/mt76/mt7921/mac.c  | 7 ++++++-
 drivers/net/wireless/mediatek/mt76/mt7921/main.c | 7 ++++---
 2 files changed, 10 insertions(+), 4 deletions(-)
---
base-commit: 7213ecd92918a5624ace604ea462e68821a5975b
change-id: 20261213-mt7921-event-len-cfaaa710ef3c

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


