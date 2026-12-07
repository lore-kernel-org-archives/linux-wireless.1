Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649738;
	b=f4trGyH/I97UTTEZTrULT52nMe19JQQ7cQXftWyWd8IMVwTfrC3uI5Q302MfQ0Mqg+J2
	 WL9FBbtgHQWdND9ZQovX76S14mUPYRoyjJSU92GufZmJ/KgcwlKoOaDcZhjZZ5E+pOnVP
	 YRGrx2NndQ+v9w+sAe4gMOQxwwcuvpkpZjh1JRWmronh/PAmR2qZmpiYEnCDwj8IeR9BN
	 pA3sPYNtN0RFm6HGv367PBF748OWdAAguqxPhuHpKzDMHSDZO+r5yYd4lkOa34Qq+F+Be
	 Cz16JOFNuQwMU8RdJBoknjPEu8gl1gXnF+65wdJ5aVhvhXZuzPDGdXfuCerZCjbbNsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649738;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=4DKWg0N06dIhmRBkqpYuy4DR36pVKoueiuJbWMjLWSY=;
	b=mBJcy2yUKPr8LD7TDP0wcoeSczMx5+DAWuuSaTXcyyI6uzkTVmECplObnqM1ZSS4cY7o
	 uwjXC2fB99t7ZxlrKmeDtQCAnFH28iBhiwYuGLPpGVrq0KxLD/V5tVji2yI4zx0OVdRbA
	 aEbOoxCl3+MnIB+BCkfuG1TwvaW/bBTRgI4VJxtt0LgNjFtEC+3UGect9ltLs/4WUbdje
	 fOe95LL6EvLa/LO+jdksPF5yBTGp9DnFUHSG+qLTHBmWweXMQwbny9uWr1FYF6NCOuXIQ
	 KnNvjcG3Qxyq+Ea0U0J7LE/Gu5XVfFF+Mbl1C1O5vLKkY6fRCzxhmCR6MG1FAd9kW9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=hZBwWObS;
	arc=none smtp.remote-ip=109.224.244.117
Received: from mail-244117.protonmail.ch (mail-244117.protonmail.ch [109.224.244.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69CC5606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 13:22:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69CC5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=hZBwWObS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1796649735; x=1796908935;
	bh=4DKWg0N06dIhmRBkqpYuy4DR36pVKoueiuJbWMjLWSY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=hZBwWObS3I2z68jcctpA19ixWMDGcJEvRfp6Fw1lB3OLcLKePhVCuCzIdYuzgCoA0
	 cHZnTwVRgUI8J70S2nDnc+fHL0ymwOEEqCqvBWlt4eCCnrnpugamQsQHcPLvLm1PYl
	 BGxF5C/1nCLsaxzcIis3ZO4xUiXsc+u94UEtwIoAW25eI4OiI6qd3fYU1EEbvCbnQj
	 5lupkGOe4VJkfiROeGAQco3WVyv0rFFJIDnmY9ebzt+hUmI8Gn9ULpU9P30NmjBr8K
	 xqLVMeNFGbd/aYUvAVHkGnAQPHl/wLQ820MBsd5pt/DBk7YlSNQkU0jymIOrq8TNsR
	 7jhqedbhRjJIg==
Date: Mon, 07 Dec 2026 13:22:11 +0000
To: Brian Norris <briannorris@chromium.org>
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Francesco Dolcini <francesco@dolcini.it>, linux-wireless@vger.kernel.org
Subject: [PATCH 2/2] wifi: mwifiex: wait for rgpower host command responses
Message-ID: <179664972810.59020.5605499179443890399@jaeyeong.cc>
In-Reply-To: <179664971614.59020.5220160240705717905@jaeyeong.cc>
References: <179664971614.59020.5220160240705717905@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: df9ced6bdac171c7b267f7e6c4bf8e319025525c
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

mwifiex_send_rgpower_table() queues each raw host command
asynchronously, then immediately clears and reuses the same hostcmd
buffer.  The buffer is also freed when the function returns while
cmd_node->data_buf still points to it.  A firmware response can therefore
write up to 2048 bytes into freed memory.

Send each command synchronously so its response has completed before the
buffer is reused or released.

Fixes: 7b6f16a25806 ("wifi: mwifiex: add rgpower table loading support")
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
 drivers/net/wireless/marvell/mwifiex/sta_cmd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/marvell/mwifiex/sta_cmd.c b/drivers/net/w=
ireless/marvell/mwifiex/sta_cmd.c
index 071f7cb305e1b..9846a7bef16eb 100644
--- a/drivers/net/wireless/marvell/mwifiex/sta_cmd.c
+++ b/drivers/net/wireless/marvell/mwifiex/sta_cmd.c
@@ -1538,7 +1538,7 @@ int mwifiex_send_rgpower_table(struct mwifiex_private=
 *priv, const u8 *data,
=20
 =09=09if (*pos =3D=3D '}' && start_raw) {
 =09=09=09hostcmd->len =3D get_unaligned_le16(&hostcmd->cmd[2]);
-=09=09=09ret =3D mwifiex_send_cmd(priv, 0, 0, 0, hostcmd, false);
+=09=09=09ret =3D mwifiex_send_cmd(priv, 0, 0, 0, hostcmd, true);
 =09=09=09if (ret) {
 =09=09=09=09mwifiex_dbg(adapter, ERROR,
 =09=09=09=09=09    "%s: failed to send hostcmd %d\n",
--=20
2.43.0


