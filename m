Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.76.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042223;
	b=dEAUkxJR8pVfToJqpSX3UcQu9qhHNwZY8Y5BMHHcIEC92NerA4LOiN/Z2iHaGtHiRm3D
	 GovovcddS1FFXeKp0ueQU5iUSdHS/DPWqoix5Knitdj4PSCi9Qsfni8h2qcD9cYXIrI/l
	 zPIRNMjC82/0xOo9LYGrmaJgRVt+z1F8q6RA1dnP5CnFu89HsDXCjL66GlSZgqB1A5Hv4
	 mcFmL0O/xFVSvHbqScMF+2syxJlEG8S63GvXvYtXwndaM78kutXZZzdF454+fMldX+h45
	 zUT50ILZbOdyW4JO1kDVTJHvrYW7BmXbPHjh+13qjkPC4hX1NJoiGoH9dCvrm3CJRgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042223;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uYaDvZnXEafdEcrAQWj/1F5Fd34vjNZTgthjttfGyC4=;
	b=l9wQX9LGJvFvwG6yq2hxwhTGu75W/+//Sq3hGjTpn6wtDNK9kD+YF1KLgu4vdP5y5GBF
	 AD06/fdX1diJXWj9+w8mEZr1U0h2D0Z1L16ztpsiUmtTnmfOAjHjpbRxnNYCGDHUwIgOM
	 Uce1LJ6SEulfSWNbT9iRYRfZ8ODqiaHsJFcJx0+pauDEYr5wZkciS7Fyc0h2QRjqvxKrz
	 TCp01qjEfZmkH6SkkTlYGAgzNh1zw7yJQntU2BthYVEWIPrBJKwpXfRRY5TySR3cBZBfs
	 VH1+QB2KHex7n5YnnHJVsxLoitp+Yx1Er97+XRwqnvNy1jwY46zp9GEXI0KREquG+Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=hBIYncZu;
	arc=none smtp.remote-ip=77.75.76.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.76.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2190606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 16:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2190606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=hBIYncZu
Received: from email.seznam.cz
	by smtpc-mxd-64cc55b57b-lzmf6
	(smtpc-mxd-64cc55b57b-lzmf6 [2a02:598:96:8a00::1200:711])
	id 7c2e9a6e82da28c47ca01476;
	Wed, 23 Dec 2026 17:10:05 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1798042205; bh=uYaDvZnXEafdEcrAQWj/1F5Fd34vjNZTgthjttfGyC4=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=hBIYncZu3i/0ZGTTXEUL8vadWnk8iILGM7VahYCKIlZwQ8HoBsWKj1llDsKsLr60a
	 YUYK0nZCy8Sng6LWv7SNprPO0Ou4Y2h2JEQyN2s1hYggPNV0Sl20tToeaoFviHAixU
	 T4D4udAyTfMMaTuezSMXN/rWfiyy/A644QodkR4BNFCCl9HK33yzum0lV5dUhCqICB
	 bbSFlU143nVSSAMYgj61865icmGk/zOIgcjH4SI+LlI4ZUECprOaOi/1RxwrX9OZCt
	 bWa8YqIyTCeUKDR1FsmgMMNxPisCuL5si6Hg3tX+dQOw2RDv/81/Ra7FUmvGj6GMJc
	 TnwvWfzylxCaQ==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-5dfd47847-k67kg (szn-email-smtpd/2.1.9) with ESMTPSA
	id a3600d9e-f5de-43da-843f-111446ffd835;
	Wed, 23 Dec 2026 17:09:34 +0100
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
Subject: [PATCH ath-next v3 5/5] wifi: ath10k: usb: remove the experimental status
Date: Wed, 23 Dec 2026 17:08:34 +0100
Message-ID: <20261223160835.23435-6-tomaspaukrt@email.cz>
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

The USB support is functional now. A QCA9377 USB device can be probed,
started, stopped, unloaded and connected to a protected network, so
remove the warning that tells the user not to expect anything to work
and the experimental status from the Kconfig entry.

Tested-on: QCA9377 hw1.1 USB 0.0.0.111
Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
Reviewed-by: Andrey Bondar <a.bondar@8devices.com>
Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/Kconfig | 5 ++---
 drivers/net/wireless/ath/ath10k/usb.c   | 3 ---
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/Kconfig b/drivers/net/wireless/ath/ath10k/Kconfig
index efb9f022d8c6..a727cd73ec09 100644
--- a/drivers/net/wireless/ath/ath10k/Kconfig
+++ b/drivers/net/wireless/ath/ath10k/Kconfig
@@ -34,11 +34,10 @@ config ATH10K_SDIO
 	  This module adds support for SDIO/MMC bus.
 
 config ATH10K_USB
-	tristate "Atheros ath10k USB support (EXPERIMENTAL)"
+	tristate "Atheros ath10k USB support"
 	depends on ATH10K && USB
 	help
-	  This module adds experimental support for USB bus. Currently
-	  work in progress and will not fully work.
+	  This module adds support for USB bus.
 
 config ATH10K_SNOC
 	tristate "Qualcomm ath10k SNOC support"
diff --git a/drivers/net/wireless/ath/ath10k/usb.c b/drivers/net/wireless/ath/ath10k/usb.c
index 5fedb7438687..f026c46f9c53 100644
--- a/drivers/net/wireless/ath/ath10k/usb.c
+++ b/drivers/net/wireless/ath/ath10k/usb.c
@@ -1080,9 +1080,6 @@ static int ath10k_usb_probe(struct usb_interface *interface,
 		goto err_usb_destroy;
 	}
 
-	/* TODO: remove this once USB support is fully implemented */
-	ath10k_warn(ar, "Warning: ath10k USB support is incomplete, don't expect anything to work!\n");
-
 	return 0;
 
 err_usb_destroy:
-- 
2.43.0

