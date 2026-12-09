Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820534;
	b=T3MBA/penBJ3OGYyjbqsYNTtSqIknFfm4T81sCWL7JkJc7IZCFvkn/PrDGvq0IZtw5Rw
	 A38xdcV7uMgsYr43fE3vQA78c7Hd4BWiuRQc4WMRzcAL69WKpers1hlKaqZiXTxb/PKRv
	 3YHGsWcSXks8jzY/FdL5BTAqr6pazr3OGPtBVmVw8drh8+dJCzSfoVcKVfud82y8NKdj+
	 1ro4UEVwJVOZgeNZbfyi+aPSp5uaVT41H42MrBzrSftGXeVf5D5k5nC7eEcLQfvVqfMlj
	 EyQb/EpYAHClfzcHjRwAZtOMRlLnB3wmX28785/8dmBswy5HpNaaoI3cuh5pOwEkJcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820534;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=ZMtc02mezj77aai66nvcaDpOjea9E+7fDn0aJmzcIvc=;
	b=nr2+KWQUI82yO3IARjSo+w8UX9Fffp/bkELT+sAiQn1u/KWdWgc97+7oibuFLQcxtbAa
	 jBewHfpJ7HcaKbJoxbfj0+5ET0Epmsq5kj5f8WqlOZStuKvLphkeOsQ6IMwp/difwTttq
	 j/8MK/1KeZGsyJHnvG0DivYU5wHjU4Jfk8JxTj2W0Qau5YES7kfy/lnwj1E/n+vG+Z6/C
	 nzw0J4FGTOcYaDbZDLL/SPgjkDG+hODM9/AYg0sSKKBoL5SnCTLPqev8syxZRIOqc6YfP
	 Wv9s9yFTEL5c5T//MhlYWxUa92w5wxFFhBaLmievy8xOJOeydM6SixNwcjYEg8M7RsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=jL39N9BG;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=JOmfJ4ax;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C7DA606A32F
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 12:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C7DA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=jL39N9BG;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=JOmfJ4ax
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1796820532;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=2QZvDvqIkhh0ugCxOiyrE8ofxOIA9nYPNJ6IgO7o5tg=;
	b=jL39N9BGuzQ9+ev/s+rdTDz+FWTDZGkr4XQUypLc9LZnVpQRe5XllPTPJZ8+6KeO
	NZ4sjOMj57s2DlPuNO3Q+4TGAE3GRHb4ZNH3BjtsA2qzhK9Ibox5XDUSZbEAjZNdKgX
	UXkgeIQmnJgeRPYRXsFaBTRUm9ZPkaaU2VXEwevmRB6XJVhj5xZape6S2J+lD4jJ7Z1
	4ewI+s3dQqnRWkdGFmJjmRrVvB1J2A35ozSddz/EAchqlOnnGsRX0QBM1B0AO/7/iof
	dyUORfgxgzMn1RkBsihDEEIQ27ihnPHHrK9VPwkp4mYio3e6nL4oixB2RMiymWo1lsk
	AWTEb2pApQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796820532;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=2QZvDvqIkhh0ugCxOiyrE8ofxOIA9nYPNJ6IgO7o5tg=;
	b=JOmfJ4axpUvmxntnTVZxtLr2+4m5jK2rj+QX9VRpdBXBw565cJoPoaN9f713MnQQ
	MyKkT2wG6FJB1NKPIL8euFkTbBWTb6hOk59WAFM0LdgMCmbefrpRWRrhpKXTOFw9c7F
	K4tnZgnhWacMJvwj1vUBCSLiI7/JIZb6V664Rpto=
Message-ID: <010001a25ad97bbc-25b78753-6aa4-4114-b53c-de6bcde5bcc2-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com>
References:
 <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v2 02/10] wifi: rtw88: check legacy firmware size
 before reading header
Content-Transfer-Encoding: quoted-printable
Date: Wed, 9 Dec 2026 12:48:52 +0000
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

