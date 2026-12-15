Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.76.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367833;
	b=3oFPvgdrMlnc+ngpYo1c9nFmoV2TRzfy93thq4OHB5J8qXRrQTLTJgOye2WXKjomD5qX
	 DrX0A0y/XJHP7f4TSTLer/JN0ImQj7pngaXPOBhl8p2l5qoAsWQ4PRjeESOB66aMb4k+p
	 gdM1oMm1qVebYUcrwl99mcZ4hhmT9d0h3hiKzE28SMdV5RJk7j9XkoPvApRYN5CguOTwa
	 t2+4sQm92NXEj9RSeR09qyajvjcDGp0l8ztO0b7GD7OtuL0483TO94phFt9F7szYZrN97
	 dmEwyLtCnE1Elf1d1r78Lq4C7NyO5a/31dLTYDJ1BRn4bW5n2M/Tlh7mmfOL3pHFnMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367833;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YRJq8djn9eLufF1iZxSH9ciOwgbRu7iXtlJUg93uRyg=;
	b=q0+twtgBJU3lZiGeNRwEptQ8+35AvXYvjPxCQf3YdbiIqTMlHqNdEqtqcQsK5XJnjywa
	 1mNGbOVFAyrSpu1rOK79ToG4uwYHKfXyBJXppp+F40S0I6DzZp3toM8/zED0/lioQ1ENd
	 XG1DzBJ/qpjELr76KKKz89MonHdMKna+sURlVwLsdBVvwU9Ef/Lz/fAbwwGfXygkUtdRm
	 cdAPFms8IQUfEsTSlVA2xCXzuXLxpSaudty/D0IADeZPM0spFoti1ACYdmWJdO0HLcAzm
	 nXiRKASwzVpMlL6Gb03mNuN9fth6f33U3rY8aU8NxrrAY5MxuVvigBc9Q7OnrnH2MPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=J0tlsvlI;
	arc=none smtp.remote-ip=77.75.76.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.76.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C716B606A331
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 20:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C716B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=J0tlsvlI
Received: from email.seznam.cz
	by smtpc-mxd-5dbf88b787-cbvv8
	(smtpc-mxd-5dbf88b787-cbvv8 [2a02:598:128:8a00::1000:a11])
	id 2fd21c89d126ae232f5c9291;
	Tue, 15 Dec 2026 21:50:09 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797367809; bh=YRJq8djn9eLufF1iZxSH9ciOwgbRu7iXtlJUg93uRyg=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=J0tlsvlIBeuOnvEtQwQBd1MCpLspRHl9pX9a8JY8OvEojVKzI+1DhRmyvVTDswGGG
	 Ngl6TPD4nobSNNGrzq6Ot5iAW/bSOYVDZd2HyIRNJTkJvSZpBADQ56OQtaUrVUZF0H
	 WHdXNoBKhIf4EYUS1LXMeLk0o/mD0uVrzrfKPssMKdsht7mvHDl+eImEn54p098iqZ
	 zUYm0uI1fPubR4OJWsTAGRMOlMIx0XumEf8jH+jZDt0E7FUFzb50OuYOZvxFO/sjJX
	 Oo1FF5h6TD60Y4Qv6A+NVJDNtTxELYf/lkcr+Ke4LY0Ikkj5Pd1l9TQFmPxxhgVDwd
	 QnnZl5BtjbYcg==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-d844dc688-9l6df (szn-email-smtpd/2.1.8) with ESMTPA
	id a44cffb5-11a2-4ef0-9a03-4b2d2473bbe5;
	Tue, 15 Dec 2026 21:49:24 +0100
From: Tomas Paukrt <tomaspaukrt@email.cz>
To: jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	loic.poulain@oss.qualcomm.com,
	a.bondar@8devices.com,
	felix@kaechele.ca,
	david@ixit.cz,
	Tomas Paukrt <tomaspaukrt@email.cz>
Subject: [PATCH ath-next v2 4/5] wifi: ath10k: usb: add device ID for Atheros QCA9377-7
Date: Tue, 15 Dec 2026 21:48:25 +0100
Message-ID: <20261215204826.32040-5-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215204826.32040-1-tomaspaukrt@email.cz>
References: <20261215204826.32040-1-tomaspaukrt@email.cz>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add USB device ID for modules based on Atheros QCA9377-7 chipset like
8devices BLUE bean or SparkLAN WUBQ-159ACN.

Tested-on: QCA9377 hw1.1 USB 0.0.0.111
Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
Reviewed-by: Andrey Bondar <a.bondar@8devices.com>
Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/usb.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath10k/usb.c b/drivers/net/wireless/ath/ath10k/usb.c
index 45807498c433..5fedb7438687 100644
--- a/drivers/net/wireless/ath/ath10k/usb.c
+++ b/drivers/net/wireless/ath/ath10k/usb.c
@@ -1155,6 +1155,7 @@ static int ath10k_usb_pm_resume(struct usb_interface *interface)
 
 /* table of devices that work with this driver */
 static struct usb_device_id ath10k_usb_ids[] = {
+	{USB_DEVICE(0x0cf3, 0x9378)}, /* Atheros QCA9377-7 */
 	{USB_DEVICE(0x13b1, 0x0042)}, /* Linksys WUSB6100M */
 	{ /* Terminating entry */ },
 };
-- 
2.43.0

