Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.76.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042211;
	b=r8sX2GuioCScoSvNTAEvuFihZMTXJqau6R2C56rV8x2QeYYDziaEpMAJyPLXESxE2dyH
	 /y2ZNe+ttluguQOiryZ/7EEW0qDqbIgvLEcjpPwDEswK3G101TOOpO9ntg5MFSiqUkA3l
	 1UiWorcc9BdgqCRas02ahHqqb4Ap9nHw31iDh+HxTN4iZtVMLmZg0tsNpCYI9cKzdTpaA
	 EyZU99ZwQSm+rtYMfDa1prBtC+4DbLg98fDua3ON3bhR6HmNQxUrupHa2NFKuV8JE3jRs
	 KqlV3FIVNM92o1Ocdk600sSiWslarjGk0mhAckKk0z8jGJb9rk9oVRQ1YOi8R7N5PqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042211;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YRJq8djn9eLufF1iZxSH9ciOwgbRu7iXtlJUg93uRyg=;
	b=rvKm2Jm5bC24tsy4qE+fghPsPKTLqQfUPwFsm7HnhxUwNeR94RDAAxri6wykB2inz3iP
	 vnKvb4ePIMjkFWYXrQG6yPkIJvm2NU+96KNqfMl6IMqTOR2f1G8dhvzfl+yekGqjcneUi
	 j66yhjtYczBJO3E5gUENsRWf50XJpbb804+b5WQn7QZ9u+AUnlMyUNIa8TMMNXQhMDYox
	 VQts1nCgO0T+0+nHc/nhpZU24Q5r3Wz3+LVmxKrJGByKiRtrR1mpmS0jmANkT4vG+gMGc
	 6/Ipnfi88Vn7OLetENHKZ4r8zUFe70nacFk4bKdsL8q6bloCvsKJbqUDAYYU8w54yjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=qNG9C7fz;
	arc=none smtp.remote-ip=77.75.76.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.76.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E0B606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 16:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47E0B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=qNG9C7fz
Received: from email.seznam.cz
	by smtpc-mxd-5dbf88b787-cbvv8
	(smtpc-mxd-5dbf88b787-cbvv8 [2a02:598:128:8a00::1000:a11])
	id 1e66b2e5e092004f1ee83cfd;
	Wed, 23 Dec 2026 17:09:54 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1798042194; bh=YRJq8djn9eLufF1iZxSH9ciOwgbRu7iXtlJUg93uRyg=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=qNG9C7fzo5v7vfd0/1RgNnSo0E+aWJMvTe+uOGaopFYums7I/QKBY/FxwttlJBLXi
	 yyEuO5gZs49+l5tFxptI5mwKHuIpWUjs7B4iB6+qTRb1RCeIcC3NCT8B/7+EVEhO4P
	 j92MAtLvR3b/iuZgkxq9nUI0mzZWmzT3I02kAWiqJ1ScrS36BlOkH1d6crOkEYTLfo
	 s+DppiiXp4GRl46Igd9CBq8QhSh3/Gr6OtFu6aW9Xw0u7C60SWaoDRyxPFC3ZsjiFC
	 Jokr+w5kJTzjtaE+VUVq9Qf3dODxy4ZZA+kyvjzzFPBcS0diu+/S8fO+b3/fQV6ZHs
	 uuubWM9ewV/mw==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-5dfd47847-k67kg (szn-email-smtpd/2.1.9) with ESMTPSA
	id 0045c6e1-6d58-49a7-bd0b-3ba0ed7b5650;
	Wed, 23 Dec 2026 17:09:27 +0100
From: Tomas Paukrt <tomaspaukrt@email.cz>
To: jjohnson@kernel.org,
	loic.poulain@oss.qualcomm.com
Cc: linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	a.bondar@8devices.com,
	felix@kaechele.ca,
	david@ixit.cz,
	mick@yoxcu.de,
	Tomas Paukrt <tomaspaukrt@email.cz>
Subject: [PATCH ath-next v3 4/5] wifi: ath10k: usb: add device ID for Atheros QCA9377-7
Date: Wed, 23 Dec 2026 17:08:33 +0100
Message-ID: <20261223160835.23435-5-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223160835.23435-1-tomaspaukrt@email.cz>
References: <20261223160835.23435-1-tomaspaukrt@email.cz>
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

