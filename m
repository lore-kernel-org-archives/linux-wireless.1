Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860160;
	b=IoopuaepRSiIF4co1alvXHO6QRrvuJp7Q+QLy6qrdvBEQs6HSPv2U3Ug/LDmLpic01aW
	 k9lzhYRRoGmq01ua7v9xBM4UKOANIPZsoe925MSEB8qCt4hhGJPCsGrcXrTUMiQ6LBq8+
	 0qKvqXOx1ESNOjouOmSQlPpWsaEMwAodUrJjhalp5M01uHSkbsEBpP6jGI7SbIWB/ouec
	 KaO7v+Ve70qxrd17rib7xcbPU6jX9YWccS6M02j/Ir7NeKccLzh36sDy301nLovCo3x7S
	 cWE6zmrpp3gglaN/zGb3pQ3b3MZHlqpq9aIXCWP6Z6g2VcqcaFTGDypNr6nr5+m6oJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860160;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=HAuMk53Ki4UhxoWkp4ZsQ82WOww4iO+NFACXzuCVJF4=;
	b=qFIYL3zYn5c0oSJx6H0dBAqrB12TKIegmkkIPD4l081pFkIObHK2OtVV2vS8dRWT0hyv
	 LjiIw/pMlF+ycnh0d6CBsMQCcJpDnn6GV+JPp8ufvwmcjkpb5UM9LqB1Dx2q4Nib9a6Ol
	 5h55OCYjtN0OTEVh7ij4AzsoHJvdHpCwpmkqMqVvmGuBVQB5weEy/ZsXLBARXziuUgDEc
	 xZCWHTHMLVCYDMbpmKez/yNedKFbKUH8wKIwMmCTTGjLluLfYQpXkSUxhsN86HvWkmOyU
	 Z/KZ0gmBhi1n90y/kyxtiSJruTyTfLD0HV2DwUoAD88Ro2o81cUKc0Q+AhrtKuLd7JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=PQuE2jYw;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=n1HwF3Cd;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E1F606A680
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 13:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5E1F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=PQuE2jYw;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=n1HwF3Cd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797860159;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=l4n6xe/Mv3Nef6+Prn0m9VqEhNc9KHOSr7X2B5B9LmA=;
	b=PQuE2jYwSzZufymrSX3kbiQFFYxMpMBYtQ9vinHUxbCa8HgRYE3Ke/hXthx7WyJl
	qr6w8OfvIZek/X9hGNmAyXhHo0mQt4Bv/0P2OL7RGe+ewSq0/8Rm6mk01TRbjXzz0aE
	xRJrfv91KHzopLTmKDqvV5e/Pg9IDwN/dcIpjI5rLKLu/jy1yoBBOdMvCQsXPJ6lAhP
	43PeJxaWamcbDhqb9l58Fmn28qsThrdpY0zMCOlm6tK8SXW6319/ufiOrGE4cN+crF7
	SQiOS1k1TiKFKqHGefZ9fn1b6ZKSSlKozwVO7rgGuoxZhrBZ4GMrhufICq6BgS+EGVP
	G85qvzDgWg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797860159;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=l4n6xe/Mv3Nef6+Prn0m9VqEhNc9KHOSr7X2B5B9LmA=;
	b=n1HwF3CdZh7bhY7P8sKWcE1wpdUv+K/VTD0nFAoMzpF8dEb/SYb5Navw5c9PxrT9
	nsNnL/wIBp1FeOu/q5HprsszXI0ydqT/EINIwRZTlB3rGOnD/x7i6MSDarHiNrYnUjy
	WBLZFpiaZing2KxTl1+I7cylFqwmqfu3rGywSGlU=
Message-ID: <010001a298d0f03f-23983d3d-59fa-4b4a-bfff-9615f009a2d4-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a298d089f8-1043d9fb-cc0c-4ec7-9d27-aee0cc8631cb-000000@email.amazonses.com>
References:
 <010001a298d089f8-1043d9fb-cc0c-4ec7-9d27-aee0cc8631cb-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v6 02/13] wifi: rtw88: check legacy firmware size
 before reading header
Content-Transfer-Encoding: quoted-printable
Date: Mon, 21 Dec 2026 13:35:59 +0000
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
X-SES-Outgoing: 2026.12.21-24.110.104.197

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

