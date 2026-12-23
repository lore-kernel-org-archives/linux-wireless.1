Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.76.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042203;
	b=y6umq/yKM/0UVmmnyhpzNQHuBNc0yuyOHFA6evCaQPr5vDKVFa6DGPypS8ybvL0j0lbK
	 57jSiCgFu4RPb59nX42JbKSwEbn1EYGcFJmv/ne6TPU2a9cCqKfEng+O6yWWdZdiT2qDL
	 JpaY/CzCtVz6rW3+bqq/b0Q2HlnJmjjrqxzhOu/wlPZmIt35SC5nJ5Cc8jtDyDg2nYQTH
	 YMmH1xuUDBxzQ9fMr9zY8zrQsA7BYcI51muR8+WXGDrk7ecz6Cf1Mg9143dizOdyLqkGG
	 cONdcs3ADf7ZBgdpcv6nvL35L2VK1gEraO99vc5R6QCp2w8njAm3PtscM2bGskv6t8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042203;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5uDSwkSzgNZlhS02HcU2opuwhjQooTvZItOZPv7MSz0=;
	b=GFAbcoWhjUVIjKE4Ma2bzTmT+D7tEYelZSi31sbmRwfEyHixEtZslB6Fn9c/uc6dPsTM
	 ish4cPrmzkQqtnpOrfZtNtZKOInxAPtI/jH4Re/kOZ+gslutEbGF9U7FTyA282CviX6rZ
	 TamTvSjBW8JliObbzzbWOSh5uLYCbViDEF+4naROIc8/0Qs1/NQIRdiIwUij9G1u8e5Jd
	 GqFS1QHEuojnir2TB3EU+wyEXSwSTh/ReHku9QkIJpxLbgZqV4iFzZ35x4Rm1vdA3evLD
	 49gDV37I3MlJpzqBzXWDMDHWxGG8XoBfbjNNUsSLcWJ6g+0MGPmtg0RyqU0emM7NGrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=gVNQmjVa;
	arc=none smtp.remote-ip=77.75.76.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.76.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AEF4606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 16:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AEF4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=gVNQmjVa
Received: from email.seznam.cz
	by smtpc-mxd-64cc55b57b-lzmf6
	(smtpc-mxd-64cc55b57b-lzmf6 [2a02:598:96:8a00::1200:711])
	id 38354e9dc6c1fc3738bbc085;
	Wed, 23 Dec 2026 17:09:15 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1798042155; bh=5uDSwkSzgNZlhS02HcU2opuwhjQooTvZItOZPv7MSz0=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=gVNQmjVaP7wuObpb7tCkn8rvdLZNi+0hRWukLvrgeh+50pUosfx32Z/ylw/Rm5Sxt
	 JGO3BUfNWeOv4IuL6uJIuhhotBg+fv7rPFGlAQHRd733bit1oXOBiG270+14lyzDQ/
	 ZUYOgHYNnrWZyER4dwSOKk+EAWEJ8YbFD+2aQL1yvawY73uoi6R4AA+JnxrO4OX/yQ
	 BeIbDBsCPJSySeNUn33er8Q6Thr3Psd2XP5qBfEPLnUq732MU5skOurWz+Y4NUNx0R
	 z/8tMJnAngw6GhtSbebj6jR1aERSptwzqtb1eCGkR/96wZZkp7Dvckp8o6lT6hEjsW
	 5/0oEigH81qpg==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-5dfd47847-k67kg (szn-email-smtpd/2.1.9) with ESMTPSA
	id 0b878811-6165-43d3-9b50-0705de9ccafc;
	Wed, 23 Dec 2026 17:09:12 +0100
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
Subject: [PATCH ath-next v3 2/5] wifi: ath10k: usb: set soft_unbind
Date: Wed, 23 Dec 2026 17:08:31 +0100
Message-ID: <20261223160835.23435-3-tomaspaukrt@email.cz>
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

