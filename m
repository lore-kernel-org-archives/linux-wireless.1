Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.76.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367804;
	b=Tx6w3hDTkD7UXKprIHC6Y2959vMXKZ7ZCxCzJI0GxoGHZRBcUAu0VT7GdW/OThmnQsob
	 DTyeLUbq5jodj9OnU8crhMczlYCS2WhmN6bsWL8bbb1vgBi1w5RG8AncFzC6gX/OJFbxJ
	 ph/IqSaYv0EfLXmexmnqPfsTArvyY7GihRZ9MlHPKahIkuC3VM8TjkKSVS+qyImTeBEuN
	 kPV5oVZspuJgxn42L9iQI4KfYiSjgy94p4e7dPDQJO+WdfQ37vaSSyIUaOnorLYE5R0LQ
	 k+0Xx2I5b8Fz0bwaQCyD5WFFwnDLsuyH5VPk4YyI9HVviHrS5EZPl8oeCRQrIlwutYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367804;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5uDSwkSzgNZlhS02HcU2opuwhjQooTvZItOZPv7MSz0=;
	b=r4ZutetnAmEZDfMNUZsiwZZ2TY8tA4pNONski0ADsXV5HxVVIDAAkgBbbgq0zgEdycO2
	 /Hyp5plRliB10nDOGFbaxtWhhOgXB15Y79luYE0wNQhA3VmTaVhsj57wFsOg1toHFyOng
	 RSLAZLIQqlR2l1tSAdhOk23EQa9Ib2lhv9kYcfPLdM5ZttpGPu+kW1BWWzDrQousay4QW
	 30NTT1Cwpew7M1e+Q0yboiq3T4DIfPV6N3DaPJE/28GogysW5ms93cecpeq0Ie9k/VZR7
	 Cn3t6tMaThfRGQXaGlqqyJ0kYdf2VZWZbnRmPeTP+ncedo59k8goMDox6DayfXOLxKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=GzMP0hf9;
	arc=none smtp.remote-ip=77.75.76.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.76.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C508D606A322
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 20:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C508D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=GzMP0hf9
Received: from email.seznam.cz
	by smtpc-mxd-5dbf88b787-cbvv8
	(smtpc-mxd-5dbf88b787-cbvv8 [2a02:598:128:8a00::1000:a11])
	id 40d2cc1bbe267eb1405c4203;
	Tue, 15 Dec 2026 21:49:41 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797367781; bh=5uDSwkSzgNZlhS02HcU2opuwhjQooTvZItOZPv7MSz0=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=GzMP0hf9B6nMMmgmKST4HDdh6RSI/hkrJPuGZ7Zpx1EjFPw1nTt5KE4Cw/X3lXur8
	 uIO0n35j1zzzURdN/sjHaCXGoUEILpfV0fonIAjRmH7hKQuSRPTsTdd4AZaYwzQYxy
	 NykuUuBd4CFQAZ2OekoOZhdh6avrXK4dyuBt8cUna33R/x52fYNFunTL38bR+7x7ow
	 veoA4wJUQy4jfOh18zgxhSYvel/c4zExykptWRAaebNkI0xRLhEMAJi9ev/2KHhthx
	 lj/E+T/eYLZfNrCC4Jp4Nu0kaOugzw6wOSw9V9/5nKwtsLcahNUnJAYKhYi0R1b0bF
	 fEZh1B6DoKuDA==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-d844dc688-9l6df (szn-email-smtpd/2.1.8) with ESMTPA
	id 0c7cadf3-9b64-4e49-ac56-b49b9770f786;
	Tue, 15 Dec 2026 21:49:19 +0100
From: Tomas Paukrt <tomaspaukrt@email.cz>
To: jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	loic.poulain@oss.qualcomm.com,
	a.bondar@8devices.com,
	felix@kaechele.ca,
	david@ixit.cz,
	Tomas Paukrt <tomaspaukrt@email.cz>
Subject: [PATCH ath-next v2 2/5] wifi: ath10k: usb: set soft_unbind
Date: Tue, 15 Dec 2026 21:48:23 +0100
Message-ID: <20261215204826.32040-3-tomaspaukrt@email.cz>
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

The USB core disables the endpoints of an interface before it calls the
disconnect callback, unless the driver sets soft_unbind. ath10k still
sends WMI commands at that time, because mac80211 removes the interfaces
during the unregistration, and these commands fail when the driver is
unloaded:

  usb 1-1.1: failed to delete WMI vdev 0: -22
  usb 1-1.1: could not suspend target (-22)

Set soft_unbind to keep the endpoints enabled until the disconnect
callback returns.

Tested-on: QCA9377 hw1.1 USB 0.0.0.111
Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
Reviewed-by: Andrey Bondar <a.bondar@8devices.com>
Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/usb.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath10k/usb.c b/drivers/net/wireless/ath/ath10k/usb.c
index 987d57a01ddf..c1ba30a1437d 100644
--- a/drivers/net/wireless/ath/ath10k/usb.c
+++ b/drivers/net/wireless/ath/ath10k/usb.c
@@ -1116,6 +1116,7 @@ static struct usb_driver ath10k_usb_driver = {
 	.disconnect = ath10k_usb_disconnect,
 	.id_table = ath10k_usb_ids,
 	.supports_autosuspend = true,
+	.soft_unbind = 1,
 	.disable_hub_initiated_lpm = 1,
 };
 
-- 
2.43.0

