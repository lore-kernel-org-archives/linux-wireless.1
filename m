Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.78.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042198;
	b=Xit8oEa9V9tNtgb4kOOP6sBKVEcHx/4DxjY0q/wjUwwb7MLjS19VB8k/PZuxU+Ho+S/M
	 L1LbcFOri5Yo0JpBI2VgUokc40oXRajdK1ZpoWGAPY3tR8E+Nwb5I7dXYr/Tnk8jCz6oF
	 fv+gCvnOpEf1/0togPRQyGf+pc4CUjpHlKqf2hAKZYfQrSwJlixhMXbjcXadHGc6yz8nY
	 etS7Q5Pj6woWrULIVgWeoVtqsLpTClOXrcN5piSM8gRzngp48VyZzi8pwce1pgKWatzU+
	 5EcarTFSAvGY3nE2vMsc4xZGcs/Ab2xvrO1NiGfKEyB3s6TsTamHSW2JK3U3OyYm6jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042198;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=higpcRZSVFMhD0j2B+jWvoJT4e45wXSEnjlfThezuyI=;
	b=PG5JTFtKR7biIzjGcNitycTPRj0LSvxoOStrQ187Kt7fLjH776hZmR4gcBIiwzL6HVnQ
	 S6RPLeDwOTTDt82Y49scjQPqfqEIqDdDVhzXUbbXEv35A3AOB5X4xvOM/9JowzKXG8TJA
	 J99Mo2F5T6cAuJ3NXDQ0LbnjystBDmuE3HJFumiB4pqKPRl2nIuX5Yc8UaOs6yQ0/B7Q9
	 e366nYV7YsBv59qJxbJcKz9JDxGIxSDJ6g0atlKOzBNpp3Ma3cLMhPFt9cTko97m/l7nr
	 PqeBau3FE/IX7SuHrpYSbe3B/9vnZ/Qcs7OzLLS6HUV5Ap5CYzI31NMBx/17Er1qOCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=hJ26FIAx;
	arc=none smtp.remote-ip=77.75.78.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.78.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C8EB606A334
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 16:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C8EB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=hJ26FIAx
Received: from email.seznam.cz
	by smtpc-mxd-5dbf88b787-cbvv8
	(smtpc-mxd-5dbf88b787-cbvv8 [2a02:598:128:8a00::1000:a11])
	id 6fef233c911b91966f61ad24;
	Wed, 23 Dec 2026 17:09:23 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1798042163; bh=higpcRZSVFMhD0j2B+jWvoJT4e45wXSEnjlfThezuyI=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=hJ26FIAxZKMX1TVJiLC04rjfGRleLRvu5OQTiH+mlx0RaYFz9Ta+yUBu7UdKNY1S3
	 F7dEjQIwKhVEdGPjrkCBEWgcYGocQDWqR2Aq7kLai91wEGIxoemJG/M61TaR5mDckL
	 XZQm6b7VF5pnv3Rd8WQNoDJGXxYWNFCM56cN96+uTvyScAr7eIQL1U85e25p40uAL+
	 VO7CubSOfmSedFz3+Bk2lY2VOUVy9974PNe3Xv/P1BJlQP2BicgV2bpqh6elR7+j0i
	 VmyH4GvDyy3ioqqz8NsOVqzt8wQy7pNjWPduHXWljiB7h/L5xHwyqb9GetPW3GiayM
	 gzUCDMjd1FNZw==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-5dfd47847-k67kg (szn-email-smtpd/2.1.9) with ESMTPSA
	id 85229a5d-475c-4b61-8c4d-d8ede4f2c382;
	Wed, 23 Dec 2026 17:08:57 +0100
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
Subject: [PATCH ath-next v3 0/5] wifi: ath10k: make USB support work for QCA9377
Date: Wed, 23 Dec 2026 17:08:29 +0100
Message-ID: <20261223160835.23435-1-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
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

The ath10k USB support has been marked as experimental and incomplete
since it was added. This series makes it work for modules based on the
Atheros QCA9377-7 chipset like 8devices Blue Bean or SparkLAN
WUBQ-159ACN.

The main obstacle is that the firmware of a QCA9377 USB target can be
started only once. It does not accept BMI commands while running, and
the only way back to the boot loader is a cold reset, which makes the
target leave the bus and enumerate again as a new device. Patch 3 keeps
the firmware started during the registration running until the device
is unregistered and resets the target instead of restarting the
firmware in place.

Patch 1 fixes key installation timeouts and is not limited to USB.
Patch 2 fixes WMI command failures during the driver unload. Neither
depends on the rest of the series.

Patch 4 adds the USB device ID for QCA9377-7, whose hw_params have
already been merged, and patch 5 removes the experimental status.

Tested on QCA9377 hw1.1 USB with the firmware version 0.0.0.111.

Changes in v3:
- Rename install_key_wmi to has_wmi_key_complete and comment the HTT
  completion, no functional change (patch 1)
- Mention WCN3990 and the 10.x firmware in the commit message (patch 1)
- Add review and test tags

Changes in v2:
- Complete key installation on the WMI event for all buses and stop
  completing it on the HTT security indication once the event has been
  seen (patch 1)
- Use ath10k_is_usb_bus() instead of a new bus_params field (patch 3)
- Add a comment to ath10k_core_unregister() (patch 3)
- Drop the hw_params patch, already merged
- Add review tags

Tomas Paukrt (5):
  wifi: ath10k: complete key installation on WMI event
  wifi: ath10k: usb: set soft_unbind
  wifi: ath10k: usb: start the firmware only once
  wifi: ath10k: usb: add device ID for Atheros QCA9377-7
  wifi: ath10k: usb: remove the experimental status

 drivers/net/wireless/ath/ath10k/Kconfig    |  5 +-
 drivers/net/wireless/ath/ath10k/core.c     | 36 ++++++++++++-
 drivers/net/wireless/ath/ath10k/core.h     |  9 ++++
 drivers/net/wireless/ath/ath10k/htt_rx.c   |  5 +-
 drivers/net/wireless/ath/ath10k/hw.h       |  1 +
 drivers/net/wireless/ath/ath10k/mac.c      | 12 +++--
 drivers/net/wireless/ath/ath10k/testmode.c |  6 +++
 drivers/net/wireless/ath/ath10k/usb.c      | 59 ++++++++++++++++++++--
 drivers/net/wireless/ath/ath10k/usb.h      |  1 +
 drivers/net/wireless/ath/ath10k/wmi.c      |  4 ++
 10 files changed, 127 insertions(+), 11 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.43.0

