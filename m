Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368038;
	b=pQX4hynihpzU1UwjCYgaTZpxkkzUoPznNrbqwnuzSrpbdF9iu7X2XIXxyzbw2HpdwpnQ
	 piEDp4eoe92RIfyBntOKFvmXhArFQ4nUHKBPp1iC1oXde0QYv4rrr3qefD6fIaU62xr/p
	 T4TVVbCXy2r/MYZsripdAyMAW++1llDHBuGCB4N1pFYbpM4toJl6HP0CpCNWrLKhsgFXF
	 w2ezp548mFNJ2zqg/qeuFK/BgTP6lRU+49ud783RdJudvMuieO6/g+4L0qj5RPXUAxzNB
	 qqAAv71hbREfsjSA4xV17o4nSQR6cV8zYR8RsOyhVBpvA0aURfpWS1vWj6O2QGi7JoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368038;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=kmGkiGyJsBMMUjldc1DTVWO0moOmVuQUTHiqNgimAPM=;
	b=3qCjGVYRGknh3H8JOw7vykmVw3aHv+qJAHBxZ6dPXxrvAQSYRgIjrGuWYM2j1Wp6F5/v
	 VgmEm+xS5jlaZWNHCiakVTQft1sw2cBjjmAG5cZqIomqF4Ix5gCGg0eg/g/74UKVovgxT
	 B7HE0xMq5FuG8J5oMEJ6dZYq97ApamWWztw/akFZgAfEWeEEU0yQwo7R3NLzOlzMtBzmW
	 vYhfGGAAE1MCQM9ARNhpU8fxAGwvaEWIJcKfutXqv3H3zrf8Tit51Pwd1604367RZdOZF
	 FJRRsRcYD7EpeWnJsfeI7w7SanPqwtaaBN2EERkflYVYLu3zVONi1oyb4VxFki5OuHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=Yp2EHOJg;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=oHMe4kXa;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74AE560A5BE2
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 20:53:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74AE560A5BE2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=Yp2EHOJg;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=oHMe4kXa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797368038;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=WnPjpEGYtrTyh6oDCgYG0iBaU3RbjIufT+rcU2Yumac=;
	b=Yp2EHOJgLLC2jVXIY9W1TKAOLR8krfE+ZT6HWQ575WBlGeDS5wIG3j3/kvGOtbK4
	IiRg/x52nf4yStzAb2Xfxw01KR2FV9EKguemorE1O1DquoDR1gomIhkXf2G6++kMpmz
	eSRZtjTTWPPv+Ye/BGVySXtZZltvbPC1o2Zn7T5iOyX1sEz1gWiqSDvoaaJSXm0ATB2
	mDZd94MxXeQZls0x8GPzYcODXbdZCOO8G3aGQGLSOErJij44McwnPd6ZKdPOw7sCS1J
	idjBCoIupsaqCJTiGIetnjjFaA0fXnU5WEcX52JJ9hnIPwmkRIX+Z8KNRWm4ttADAVj
	0pxIe4UlNA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797368038;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=WnPjpEGYtrTyh6oDCgYG0iBaU3RbjIufT+rcU2Yumac=;
	b=oHMe4kXaKVSIQLTEPHdmT7YmRKzJn5YWgYeS1Tzpfhio+12PTdY1H90iIiI8E+Sa
	PX2ANu3B+Y/pmJEoiPQC563JtUXFhP2eQNEzK+gb6tD0cmcJxdSxE8oKukPXjlsNSiO
	oQu3Mu0mQS++602rR3lebBNhhWTCg8E3rFKZd7So=
Message-ID: <010001a27b7bc2a4-2ca95a91-ca5e-4e3a-8ad9-0cccbf473cfc-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a27b7b3efd-ec8d8a59-2e97-421f-818d-91cb225ccf26-000000@email.amazonses.com>
References:
 <010001a27b7b3efd-ec8d8a59-2e97-421f-818d-91cb225ccf26-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v4 01/11] wifi: rtw88: match RTW_PWR_CUT_ALL_MSK
 in rtw_sub_pwr_seq_parser
Content-Transfer-Encoding: quoted-printable
Date: Tue, 15 Dec 2026 20:53:58 +0000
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
X-SES-Outgoing: 2026.12.15-24.110.104.197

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
index eaa928bab240..13814a53fc3b=
 100644
--- a/drivers/net/wireless/realtek/rtw88/mac.c
+++ b/drivers/net/wireless/realtek/rtw88/mac.c
@@ -192,7 +192,8 @@ static =
int rtw_sub_pwr_seq_parser(struct rtw_dev *rtwdev, u8 intf_mask,
=20
 	for (cur_cmd =3D cmd; cur_cmd->cmd !=3D RTW_PWR_CMD_END; cur_cmd++) {
 		if (!(cur_cmd->intf_mask & intf_mask) ||
-		    !(cur_cmd->cut_mask & =
cut_mask))
+		    (cur_cmd->cut_mask !=3D RTW_PWR_CUT_ALL_MSK &&
+		     !(cur_cmd->cut_mask & cut_mask)))
 			continue;
=20
 		switch (cur_cmd->cmd) {
--=20
2.56.1

