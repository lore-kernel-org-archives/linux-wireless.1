Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245165;
	b=dNyLj7niK/LgSdg1GbGQI7LuR0nW87h693Bvc95x1JUKyBsoFXt3a2L8DOcOpbPp1oGI
	 CbT6hCbV066w0BukqJgZNzFYx86rZ6EU9NV0a3vb9sh192n/Xm7SY/3OELrWd2xXu+uIB
	 FVirXhR+BFs7c/+b1yn7E9+bgM7TLJeUDVakTUef39RzOQ8z9fPCCDuFnfQa3T9muoGBx
	 w2lVfrP5zH0qGrRs5+FjsonwLuRq/VYbTP4AmVoJ7TOzhtZEcM20Y7brcfC8OBaEnMHKH
	 HnmRAfPYLRO/OMqtPHpZ7l5fpSTb5Kk2X7Kr8qB9jS9/aTDXhevNIEQeQgPBITFN8fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245165;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=ZMtc02mezj77aai66nvcaDpOjea9E+7fDn0aJmzcIvc=;
	b=mG13pEKYEERa6tDtTfMEgpWKosGz7og/78/gQoC14H8DUmwBVP2hWtk+DH5nH1wa6OqO
	 kxkF6LOuj9XRxeyjSVkahtSgyT5Cc1NCPRlP10x15GtF6wheUKOP9//pQtwWR8F+3KRZB
	 T19oRSvsMa5q+JBAEq2qL7TIaAAcoKQko4OzumEYmxNQrwXxwa/lLaV6l2KTXQYbtI71z
	 IcIGRVuBVSHMsMfa1+ccJ8An15t2nq3vZYal/h8Gubw4trlpUJ4ACbkoDbnITC9TFo92s
	 r9xOrv3AXQWtVnTsjN8een27/eY7f8vjwKseH+ciqIHcpwMfKdjU+87tC3h9hV3vIkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=MRjN9Ido;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=UK6uxz+Y;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8390A606A32C
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 10:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8390A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=MRjN9Ido;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=UK6uxz+Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797245165;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=2QZvDvqIkhh0ugCxOiyrE8ofxOIA9nYPNJ6IgO7o5tg=;
	b=MRjN9IdoYVKWzGO5WZbDGBy9VK8JEO28bBYc8ryusShC0Jlza555o6KjXzV6OOHt
	odM1P+9YYBUbhQ+k67/wXhWWs7S8llRZ1YAtQeWKusM7zI43KToQb6yuXqzOotT82ye
	YUi+F6e3dwAxrn+YwTl7fYv/2ulMvgoXUgPrEgWsNLbLVaTy8tsd2slQ8O5ePWLw9aQ
	eXlmk6JRDRbSCH/7+tEFt2zlppmPLwrnVFMFH/87aEUSco1jkp0jzp2ckNdiiAAkfwC
	GbJzq+8Uxs7Lvz8aYYttzZnOTCG8fNtpXm5ZOhv3OmlkSlUw9rMiOgIMLnYsYgMtaK/
	ilHbpdrQZQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797245165;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=2QZvDvqIkhh0ugCxOiyrE8ofxOIA9nYPNJ6IgO7o5tg=;
	b=UK6uxz+YuEl6EXX61aKVxwil5pltZo2UfxgcuWWpTPPwSQ1FWDCij9OcTe+12Hjh
	8W0aTRCcJrSrzzdSsTDQczPS/hm/AT3t9GRlLsRRA14/02aOcN6fT2Zaf/fq2j26OmB
	SxfVgugJMe5KGuWlYDnZX3Znt9wO69VeCKS44cq0=
Message-ID: <010001a27428dec3-bf6f42e1-1268-4d39-8487-f5f8086d3cb7-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a274282a10-299ff039-876c-4382-8313-fdde871aae71-000000@email.amazonses.com>
References:
 <010001a274282a10-299ff039-876c-4382-8313-fdde871aae71-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v3 02/11] wifi: rtw88: check legacy firmware size
 before reading header
Content-Transfer-Encoding: quoted-printable
Date: Mon, 14 Dec 2026 10:46:05 +0000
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

Ensure a truncated legacy firmware image cannot cause out-of-bounds reads
in __update_firmware_info_legacy() before firmware validation rejects it.

Signed-off-by: Alex Novak <neur-alx@agentmail.to>
---
 drivers/net/wireless/realtek/rtw88/main.c | 2 ++
 1 file changed, 2 =
insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/main.c =
b/drivers/net/wireless/realtek/rtw88/main.c
index e0aee595..49318da6 100644
--- a/drivers/net/wireless/realtek/rtw88/main.c
+++ =
b/drivers/net/wireless/realtek/rtw88/main.c
@@ -1805,6 +1805,8 @@ static =
void __update_firmware_info_legacy(struct rtw_dev *rtwdev,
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

