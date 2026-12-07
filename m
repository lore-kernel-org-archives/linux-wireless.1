Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796635526;
	b=UAYI8AofCJTcuJUmiI32q+7yjBg79PsNthyxqM49lxezPMJJa9//GSymqQH5kB0fMeUE
	 Jhi5mYGBalpcpMpLQrZtgRPit1NSvu/FfB/3uGbK+XcEvZveOqSE3jWAb/cL6SnztfnY7
	 2s4XfEWdElPsMATR+cKJOZWUlG8madkjjRtQxxgh7cxt9/OKzkqxh6yzy6wdnjZ5Ze+/k
	 koKzBRuF4tw7mWc0KQkgzASs07rDtz5vQjrXYrInLP8z0FX/4ramChjqNRcWsCWzMhWc0
	 E7B1ni9J+7/ho73sJckdwXGNYZ7xjKTjoTGY8s671J8gB1z4c4jAStjOYAa1m+5u+XA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635526;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=CScVpnHssHjScHPZct4sKtrr2uDA16mPJopYbahRmaY=;
	b=qcJ3Sl7Fkd7sIKG2IYs4teyo+YYU/RiVM/KIVOL4cTE8C26wULMuBVHaVGuhPOWg4op4
	 AeGeeCziLeSW6n60n/WEjneO7PUTUP9QDSK8In1+K18GDw19SMB8UnYMfI+GIc3cu4r4G
	 iWg1yTZInDMYSqhjzJIj3YQNp1tGIyKTen/js7qFt0A046WITzwlBVCjvNmjxwDub3XNd
	 CAUA9kk4OpatkDYT4dWZ8FEmX0eETi+OJrd0G7s6RN5BZBUwQnbKbNwGsK2jltwQ903+r
	 6PsWd5rVV19Hf0p+IpFMbjgkmZ9T8KpXAjPDuavLkqfD4SmBkt2T0ne6naZnMnn0XuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TB5MXy/D";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E11606A337
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 09:25:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TB5MXy/D
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796635526;
	b=1yeKLEEWcY8puDJ9N0+vsNqrcZwH5PRXYtVT0UnVKGt0mgsCnrzFzq0BAzKXzWp8Ye0b
	 CABsAcW6jmI5tkxH1Y+xLTKwUALheCOCo7LQ4XwfHL09oH/hUDyUobaklwY7f7nqkQnnt
	 RKkA9qSqciSrOjM99PmFukF6yWvSPCsocs1jT5H8ga7uCAiGowrWOqYj8DPE/l/Am8J4n
	 VZq5ni58yAH0rNo8fJuITxbdrXjWmoIiTgkoAWw8oRr0OvtkIDXZ3FRiFrytOzmijYtLq
	 gZGefF4gg4Ko88tqS2NNv6/Hl9cVzJWHhkSvAmRdehvMQeb75UmSx0iMjV6ZxfOTSfA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796635526;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=CScVpnHssHjScHPZct4sKtrr2uDA16mPJopYbahRmaY=;
	b=tu9lfCb4W7m0zCmqGwGb6BR3d0naXW24iU5Ph829MVlNp4tbCb0uhd+9/yRCrB9iZSQ5
	 DE+ISs2IDPh/P/w0h+dOJ93jDzoFncqyCVEFe8zVl7tFYpRdWjV8innZR7ZcwS+VxE/xx
	 T1/oXGrHyaWYw8YFfm1o57iad7fwHMRozEtJn44f5e0Pa+BlxZgl4qVAuFF+zGxeCGQMd
	 AqTCzSp2VDKYtIfk7M/fG7GPPklN7Hmjckp47tzfLqxaTk5S7o8qv9aY900Bk6hQNh7/U
	 1svGeAkXFd8Enedr1qmUCI2myESZz4Nnp3kCRirnjNRzNEgyGWCu39OlEsJYtU2Ko8Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C271F1F00936;
	Mon,  7 Dec 2026 09:25:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635526;
	bh=CScVpnHssHjScHPZct4sKtrr2uDA16mPJopYbahRmaY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=TB5MXy/DSG6IQudCP6M83/4kne4xI3dgbtCTdPMNbjRjKtO1U9JBINwcfLbAWu8MC
	 kDOL3h1pjcxIofaGTbVv5RxpNMVDXjgDUQJPGsc9ErIjSFTK/rhgESWSUq6pm8zFsT
	 O99rHj0+QjiU6mvdnXht+1JGoSdBWjvPs1EkDiWc0czYFpTlXc6Vry9JxDUVXOE2Ke
	 Yo97IgeW4oCPk5J7HZtxetrNmdDVb7cuZ4wDG0pNFuEGfdmHxuZ9MvfOxLqEXyzr7+
	 qS2Dq8Gaf6q1rfdy35QNn2B4zvYos7UaSbVoXO47CpKDbtzOnQiApqHwOyruc4f2w4
	 T9F3lRcPJewMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5262250BFC;
	Mon,  7 Dec 2026 09:25:25 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Subject: [PATCH wireless 0/4] wifi: nxpwifi: check lengths reported by the
 firmware
Date: Mon, 07 Dec 2026 17:25:24 +0800
Message-Id: <20261207-nxpwifi-fw-lengths-v1-0-9204d8bafbe5@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAIR7FmsC/22MwQ6CMBBEf4Xs2U0Kkhr9FeOhLVu6hlTSBUtC+
 HdbvXqcmTdvB6HEJHBrdkj0ZuFXLKE9NeCCiSMhDyVDpzrddkpj3ObMntFnnCiOSxAczn1/Vfr
 iHBGU45zI8/aV3iFzoolE4PFbZLVPckt1VtYaIbTJRBdq9cdeCTiODwCxVlCqAAAA
X-Change-ID: 20261206-nxpwifi-fw-lengths-d3449067ccee
To: Jeff Chen <jeff.chen_1@nxp.com>
Cc: linux-wireless@vger.kernel.org, 
 Francesco Dolcini <francesco@dolcini.it>, 
 Maoyi Xie <maoyixie.tju@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796635524; l=1189;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=m6ClqxmKPatvz6qx8o+Xn5GkYNLKIKWYWi+K3Wdey5A=;
 b=N1cXt0971+kcdOeFyx6J6AGS8331VTEU59bFuMj6Ogb2y5x/hbn2FN7TLj2tjvCxnhHvpbMWJ
 usf4YbZBMfsAkGtlu/4g5PPnLfQGMNWO94Co1WsyEKg+L4YZ87lPOMf
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com

These patches add length checks to five command response handlers
and to the BSS start event handler of nxpwifi. Patch 1 follows the
mwifiex fix fbcdcc450c47. Patch 3 follows the mwifiex fix 3687d7d48070.

Found with a CodeQL-based static analysis tool that we are developing.
Each case was reproduced in a userspace harness under AddressSanitizer.
Not tested on hardware. Compile-tested with W=1.

I used an LLM to help write the harnesses and these patches.

---
Maoyi Xie (4):
      wifi: nxpwifi: validate GET_HW_SPEC TLV lengths before parsing
      wifi: nxpwifi: handle command responses shorter than the fixed part
      wifi: nxpwifi: validate scan response extents
      wifi: nxpwifi: check the vendor TLV length in the BSS start event

 drivers/net/wireless/nxp/nxpwifi/scan.c      | 21 +++++++++++++++------
 drivers/net/wireless/nxp/nxpwifi/sta_cmd.c   | 18 +++++++++++++++---
 drivers/net/wireless/nxp/nxpwifi/uap_event.c |  3 +++
 3 files changed, 33 insertions(+), 9 deletions(-)
---
base-commit: 2dcd468aff400f859d8e520e41814e7fd35e35aa
change-id: 20261206-nxpwifi-fw-lengths-d3449067ccee

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


