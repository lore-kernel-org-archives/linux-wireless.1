Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245163;
	b=mU/qzrDE4ZuvUOFxoCJixTHFP9VLm2GI1E784Kwyk2xQzhWP41zrJtNE4oa4bORRov98
	 ZYcV9xRTIVc4V3VmovEe9/81+oSB+PEuHfpxW2OkcyA0DJAtIXL2CyNtceMAmclDsWet8
	 NMGBo8fpVpledHw6VKI8T2ZUDMbku4d8HiJqopO4baCzTjPO87VVLJbdVu6/zCYKYwOvT
	 /mSpKW7AIppOzu/U7NaXQQDWp6cyj7SlyfWicQ8XaZUQftjch1MwCiMq1HbsDUgHcUXXZ
	 8WEjdU853pYDwgXaQ8CqYn9AuHy6l4rUZtPDAb5kuwuMpE0TgQYtSJHT9O7ZRxJnRXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245163;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=hLSK0c0AfSEYEr7oSn4edxSIGA6m0kKqu+wVo2trkL8=;
	b=d234P1AhQwlfkcnhRpnx/lUlXerklo0a6R3qFXEyBrpqYguYe03CvQCgmEZoXyU0kuXc
	 1TXUx75DmhN0vTK34BJ9DRfAfaI/OlAt5w+D4hlhwe0TLYtDRnu05ylompgt/GywqlCAW
	 e6/9YZzEfzy09iPaCkxUz1ZZVT2k8sI5kXuclQtCHYRZJgxHl9uYWZ2x7PSGNUkvJEdo/
	 +os78+2HaXfJ41KMcKNiFaLC8BuWJ8jVmvYY0vgvv+QKfCDGVWisT5FNftYdzQ8BcGcXh
	 Ax0x/NcvlbPm16HeqEleS7zMuo4O7E5gU36XrNn9R74UydPbKCNFk6X0vOjaDg85KGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b="wUa/fvww";
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=TlS7DKJU;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C12606A693
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 10:46:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45C12606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=wUa/fvww;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=TlS7DKJU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797245163;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=EZ1gcuu2B5IRvUfxFQmod3jN+pgH26PE0RHYF8u4JtU=;
	b=wUa/fvwwO6Q2GVu4M6u8EM2WwBukBaQOCklLrFjM3C7BdvDmljYQ20NZhgR7n+4l
	ydGUdpQE4WXGLnKUp7MwGoakf3YIYaNGzB1I9NvcaH511kT0e1wsAd4CSDM92Ewtqxa
	jXFWkvrdoOLr+YpmBXqwkw1HZQnYh6aWfTkvaGFgd6PZZjQO3WSxB0db9PeE5JXXClm
	zM1wmpizAwz27YVO0hqjN+VoOmIDXPkPb+VG5OgkS604qkzzYXfOVspb21lnUSP0JQE
	DYYRo7ezCIuHZQ7xY3cBotyDukuTrPMHPUYFIjO9YGVWqs8k3GbkVY/KrjhpkRcltHY
	66/qy8HZeQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797245163;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=EZ1gcuu2B5IRvUfxFQmod3jN+pgH26PE0RHYF8u4JtU=;
	b=TlS7DKJUfXa+1EAmXLo6DZEYsyrBRKDZGks8xHvaVmCufppQ0yMPI90k0eSPpecG
	xb1nAufkHVFgmjSuP2+//z88wWfUXlfOG6HduhmT/SpedhgEucRL25L4OafB/768zxx
	afaCXptFfSvCASU8FIdyo8To7qdYJpYhm7mxbtvA=
Message-ID: <010001a27428d5b9-b75b010e-7fcf-4f5b-b7b7-f2eff2602800-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a274282a10-299ff039-876c-4382-8313-fdde871aae71-000000@email.amazonses.com>
References:
 <010001a274282a10-299ff039-876c-4382-8313-fdde871aae71-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v3 01/11] wifi: rtw88: match RTW_PWR_CUT_ALL_MSK
 in rtw_sub_pwr_seq_parser
Content-Transfer-Encoding: quoted-printable
Date: Mon, 14 Dec 2026 10:46:02 +0000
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
Feedback-ID: ::1.us-east-1.wgLmaF8RxPhbCnEDRCfKTSFPj/DjU1ePwnavZU3/96E=:AmazonSES
X-SES-Outgoing: 2026.12.14-24.110.104.197

Chips with cut_version >=3D 7 shift cut_version_to_mask() past u8 and yield
cut_mask =3D=3D 0, causing !(cur_cmd->cut_mask & cut_mask) to skip all
power-sequence entries including RTW_PWR_CUT_ALL_MSK (0xff).

Match RTW_PWR_CUT_ALL_MSK explicitly so power sequences run cleanly on
chips with higher cut versions.

Signed-off-by: Alex Novak =
<neur-alx@agentmail.to>
---
 drivers/net/wireless/realtek/rtw88/mac.c | 3 =
++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtw88/mac.c =
b/drivers/net/wireless/realtek/rtw88/mac.c
index eaa928ba..13814a53 100644
--- a/drivers/net/wireless/realtek/rtw88/mac.c
+++ b/drivers/net/wireless/r=
ealtek/rtw88/mac.c
@@ -192,7 +192,8 @@ static int rtw_sub_pwr_seq_parser(st=
ruct rtw_dev *rtwdev, u8 intf_mask,
=20
 	for (cur_cmd =3D cmd; =
cur_cmd->cmd !=3D RTW_PWR_CMD_END; cur_cmd++) {
 		if (!(cur_cmd->intf_mask=
 & intf_mask) ||
-		    !(cur_cmd->cut_mask & cut_mask))
+		    (cur_cmd->cut_mask !=3D RTW_PWR_CUT_ALL_MSK &&
+		     !(cur_cmd->cut_mask & cut_mask)))
 			continue;
=20
 		switch (cur_cmd->cmd) {
--=20
2.56.1

