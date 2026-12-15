Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368041;
	b=DU0mEhW6v4LUhfiqdrudX3Jnl/nmm0OT2H52M4fGYikAl33dX2tnQ5/gh70x2UIdHPCD
	 3X4swwG1sqnbsp88wCiWbwVpWdu2MAyIeyhTX4BGDjIbzQNqvXUha4Rn80LOrHGuBUgkJ
	 FEBlyfkhhe1GJLPe7vhiAqFO62xjdNg1tmcHRiyByimFNshmcNsyOwJuVQATRh7kylCTp
	 +p5YwxY/UOnORYZyHt2+PwaSwmOJ7dhBRyHDqnut+ugjw0KTcGLttP5uDIX4vXXDDVNVY
	 CIxiiTDIrP9KvmTn1XaSmFExOfVWf7yud6Ky3m/eKcfA4hPFWf1X0Aq73A7X9o9gzvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368041;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=HAuMk53Ki4UhxoWkp4ZsQ82WOww4iO+NFACXzuCVJF4=;
	b=j1JCqPdADPbWqHZhsF4opwaOHOluft+apcBqHj8yZ5N7I0Taw2NVFa9KgYasEWWErV/x
	 B38a1yctdcNw/NyU7qX7Kp/I/urDjY1zVpjwzo2oWD6cMdkA8XApB9A1kv7ZQrV4P4/QJ
	 aOb92NaahaTzgn6LcKzSLeQvhM/ICHP++n2fG8UUexvG76t0j+K+ldvUlDY4UuXE74jCc
	 K94FqNKNYHl2hEztiO8ajbc7UtDDP+CsVFiFnPQTxrPLibOb18h/NOhshUWLJM2/No1xc
	 h8ySXqRmNc0cWQJeKssrXxfUdvQ9KiW+ipwVBh8KYD/Y+hUbcy/Gd6bP5Ov8IbaxmLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=tkFkAWnb;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=FBdkChgL;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C81CE60A2629
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 20:54:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C81CE60A2629
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=tkFkAWnb;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=FBdkChgL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797368040;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=l4n6xe/Mv3Nef6+Prn0m9VqEhNc9KHOSr7X2B5B9LmA=;
	b=tkFkAWnb1wGW0CrO6MZRFgPprZUKNco8MjuqSEK1Vs7wnrDn4D1g/NVtIGshfMoW
	wkAKgC5et0gXgXJuxgKQq4hw+MvHc66WdjYXYNhUlEvzxecVsuxReznfrkVONJDVApO
	7OxUbTUPAxqg24DsIdYYdUrVu+s2J11FiZ8TswoiKI7k+WMuqvOFogXae23rfUy0t5u
	fSqvjMnixPe5q+5/q+iPW3rR6QWtLX/lnNE5nPyaGx4pZXbALFjERaI9Vg10pkva7Ol
	M2oGTDWRFgt9f833HqX9x+g8kQe5UXHCY0YC2UW0J3THgwm8wfaXzz0+VPLCAul4MZ6
	kUcfxiR5gg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797368040;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=l4n6xe/Mv3Nef6+Prn0m9VqEhNc9KHOSr7X2B5B9LmA=;
	b=FBdkChgLcxr1uN1SHL8YfrjiqNBbhmt+g7+gVc3l7pdvRUJ3UTefEcInw8Fp5Gji
	VO4IWnYZZFMbPf1rvN77T15+p8SDBDczY0ZNgIKbYHlWTzRp3KJugNKMivZfN36EDaP
	DPCC42GvI22TE+OBtSPD1OMKxI36gtE73ZVsR9TQ=
Message-ID: <010001a27b7bcbda-bcfb1a3a-de1e-4ca2-b188-21ba5b08146b-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a27b7b3efd-ec8d8a59-2e97-421f-818d-91cb225ccf26-000000@email.amazonses.com>
References:
 <010001a27b7b3efd-ec8d8a59-2e97-421f-818d-91cb225ccf26-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v4 02/11] wifi: rtw88: check legacy firmware size
 before reading header
Content-Transfer-Encoding: quoted-printable
Date: Tue, 15 Dec 2026 20:54:00 +0000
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

Ensure a truncated legacy firmware image cannot cause out-of-bounds reads
in __update_firmware_info_legacy() before firmware validation rejects it.

Signed-off-by: Alex Novak <neur-alx@agentmail.to>
---
 drivers/net/wireless/realtek/rtw88/main.c | 2 ++
 1 file changed, 2 =
insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/main.c =
b/drivers/net/wireless/realtek/rtw88/main.c
index e0aee595e470..=
49318da67de3 100644
--- a/drivers/net/wireless/realtek/rtw88/main.c
+++ b/drivers/net/wireless/realtek/rtw88/main.c
@@ -1805,6 +1805,8 @@ =
static void __update_firmware_info_legacy(struct rtw_dev *rtwdev,
 				(struct rtw_fw_hdr_legacy *)fw->firmware->data;
=20
 	fw->h2c_version =3D 0;
+	if (fw->firmware->size < sizeof(*legacy))
+		return;
 	fw->version =3D le16_to_cpu(legacy->version);
 	fw->sub_version =3D legacy->subversion1;
 	fw->sub_index =3D =
legacy->subversion2;
--=20
2.56.1

