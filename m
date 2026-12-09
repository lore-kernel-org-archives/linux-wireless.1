Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820528;
	b=35r3BJGI5dBPNNP80MXrQRSw3BGnuvkZGBFpbWA0fYYvvZAXCWQWDC17rM/4xe4wQo5g
	 wImet+6FbkqAwG/mc9mlaRO6psNw+4xj29WlzAI+TRadAjl7wZrgaL0OEA7ShARZ9AclH
	 /L0Gel0B2nNl5/lwGnYSDdVbG0XvULztIw14D8YlOg6RmkU9SaVWUMnUO64O8MV2cVtyR
	 gTvcE0q/i+2+YJ9Ix6KAW3wA6jPpOe76AyqzMy8Z7pLRVIaNtjbkInltyJSy5gjKx2fRq
	 Pa9YU5CmGcJWrMGZkHtPuSnW3h7NLeOaJC+yZDBAhnCo4cE9dcKFQYc49n/aXTEYP1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820528;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=hLSK0c0AfSEYEr7oSn4edxSIGA6m0kKqu+wVo2trkL8=;
	b=Leqnx/17zOK7B8Araxl/pNNwzbOn3IMtg4+yo4G1wsOW2uJ0I3aKA1DtaL2ISiUgxquC
	 +aF5I/zWQ+JUDGOog6yqJvflsBkRS1cTeEcB6uUVV1sjH/8S7xTp5CiwdeWU7naf+JJhw
	 uD03In4vcmS9yGXc9faW8qRsnECmymVN+g+6WfMGcd51Z3FCCL5QIkX44ki5d/e/JU7Ej
	 m5kFeSqSUaUnHWxzmcBln8ZfLmjTz6W3yX/bEkogCYMXGeAe1pxyq2U2LoQ2px5ppxj0+
	 qx1XS5kB8cxuPu3rIvGQJcDG4/Cn4yrl62HFuFdbkFxNIaXfew0rkwKDHkCYVMSap5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=L0aBTwGO;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=hUhFoHxx;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C34EB606A334
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 12:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C34EB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=L0aBTwGO;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=hUhFoHxx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1796820526;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=EZ1gcuu2B5IRvUfxFQmod3jN+pgH26PE0RHYF8u4JtU=;
	b=L0aBTwGO2PuxphtiQH/U8nu1kHY9OsXkGQSasTuUnStIUILNa2GS5M6lAoC0pCMe
	qwle9jXuiNIA5GbFw7igXIjR/4p5ng+N4NVTq4OBpwK2Ec1O1uD6NmIVcV56Ft0kTwX
	h58NOXCRW0i7HMgV7bvpnXutN7wgPAZBl9r247iO66hSnsV/VWX37snp4WuPYwb/Ko0
	Qwdf1UJNFH60e7HbxB01PMZhbxAas8VM2cm6JKTk8U8idIp9iY2FdDqnwDctHzWJyjR
	AYfT9MLUJf1L0dwiDld/RmCYJBrM9ugZyN61vMsU0wbHWR8cOLuxT6t6z+gUTGe3x5e
	OLRo6c95WQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796820526;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=EZ1gcuu2B5IRvUfxFQmod3jN+pgH26PE0RHYF8u4JtU=;
	b=hUhFoHxxXy5ugLpfPsLGix0+G8jmvaUh83avr+s0VnkfBI4VeoEuJCaGFF3ktDG4
	GGdLibk06ie8Sj6liiQwoC35ULHBGAhTq8T267V8LJ0bQ7vblc6GrC3Jbl9UsCKImof
	lVy+Z/8IIoXpxTEceMiGR0X4De/Fw24jkwB1k+hw=
Message-ID: <010001a25ad96650-e66d260a-e473-45b5-9cc0-4a5650fc8188-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com>
References:
 <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v2 01/10] wifi: rtw88: match RTW_PWR_CUT_ALL_MSK
 in rtw_sub_pwr_seq_parser
Content-Transfer-Encoding: quoted-printable
Date: Wed, 9 Dec 2026 12:48:46 +0000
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
X-SES-Outgoing: 2026.12.09-24.110.104.197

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

