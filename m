Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762585;
	b=IngVxaFvq2JpKilgdOwF+1SX1kCHDnRANVy8sJGl4mDUxB6zyhKIUVSLw4nJ4E4XnUKN
	 z4O20erp1kePSBw9PvKCZ3wLoT4mjCqJGeF4+JrtCXJKND2Z0X9SKisuowAsLo+eX+PrR
	 HTqbZ5Mrhe0MkCZummvRswLYPrH+7JkXVPn4Hl+TD59YetKpVMeVcaa78UFvK3LWz/wIj
	 VIGgdBWR+j7sCvDJiy5+Urr2XCtrXc9FRM1zSpYy9FaKPxtyrdMjOLtSju2ihEFrpKvLE
	 5AsTxFheMSf9m2Q7D6V4xMldpvsSTfC7xnn6sLOuLqUGeLnDG5XllRPUsyUtsTDY32g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762585;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=HAuMk53Ki4UhxoWkp4ZsQ82WOww4iO+NFACXzuCVJF4=;
	b=l/WNcftjkefho/9iNXHUhdSIzHcWaQ3UDBQhohDrEgPpY69J0x9GaIzNwjphbn1iLOBi
	 saYwuyI+JHQIk+7QPxVl7tEcHFGKB/mqQUddF6UuNU1ceiIXgwhYkTdsBSCeL4uJyMDyg
	 laYvWV6pmNJ2p0Xq+fzS28j3DW6rJYvMgWCek/aBxrI43Qgyljn4R3dJcnpjdhgGfTsKm
	 3yc/eIfw1KTJpywojE94vS7gq6ww0i81vShSj5DTOPLfo9Q0DdOF6oiFJxNLNnWsz7n9S
	 W4xKxdro1TGlWUud9tsSKv9d4KeYp4R65puqtuXUOEDjTSI5pn0V7rcDfNSUwqVLGzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=fXkJ9u4z;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=edyuAM14;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21785606A6A1
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 10:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21785606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=fXkJ9u4z;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=edyuAM14
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797762583;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=l4n6xe/Mv3Nef6+Prn0m9VqEhNc9KHOSr7X2B5B9LmA=;
	b=fXkJ9u4z1zHVvzo/CejeokD3BqcgzIpX3uPEByHYuX+QGKvFWSUw+O8equVkeyha
	j3nq+pbvX8mL8MUjJw4rBJBjBjl44YSp+HZ9w06GvLSY8XTACptlgDiYlt/g6m9siZC
	JSXhLIJfIBEmxcUD4BSln6LFfjIJQSI9rqdBw22lllrMC73XSDOHBEM6sedDp1/QH/8
	qPlQT5yJafvK0299Mb2Ekns3OYH9IWo2/pyWJcEvmmWrEXo5IZIudyOrO1yN4MEBm5X
	qsym73ISXzi6eMDAK7MvyCe5dDXDeoM9YROYrCrUsbgs7qeBRHSoANUds2whS23qL1z
	K0Ex/ILFMQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797762583;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=l4n6xe/Mv3Nef6+Prn0m9VqEhNc9KHOSr7X2B5B9LmA=;
	b=edyuAM14WajChubJ2hPwtpSJ2KSVul/UsSgXLARC7UenPKmTanY0D4gpv5qOux69
	QbAy4lEyjNfCGF0WHXO6rKnxq98sZmb9QMQJ9kclyQ1kTMOV7s5FX7Yv3pKyPMJUlx/
	ypfxMfLK3I1Lu/BdTfGZIkFlhx78xaFAT91lHTfg=
Message-ID: <010001a293000cdd-b63c8142-a560-413f-8c33-d3ec0040b03c-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a292ffa5da-a9168576-8108-42ca-846e-e0b950545b67-000000@email.amazonses.com>
References:
 <010001a292ffa5da-a9168576-8108-42ca-846e-e0b950545b67-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v5 02/11] wifi: rtw88: check legacy firmware size
 before reading header
Content-Transfer-Encoding: quoted-printable
Date: Sun, 20 Dec 2026 10:29:43 +0000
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
X-SES-Outgoing: 2026.12.20-24.110.104.197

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

