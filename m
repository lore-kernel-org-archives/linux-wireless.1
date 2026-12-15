Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.78.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367791;
	b=OA6c93/gBCP8w1IKCieOHceXbXcZSrMQ8gQAQF4bdq8bIZz7Ejv43aJkGXFY5l1PgxIr
	 c6Z4kxwnNjxo9FD2xEwaz+Sy24dss/zjznlpIVtAtNbK3J+dYqjl0a3BUicU6vHdq5uBb
	 sW5ocMI+sfi/qDYmHgkooLmFXCQQcWuEF9cXukfFATEsQocUjjwmVR9keKXlytGNw1fbH
	 7Hvbr7bif3YC9tiE8mKN6IcLfIFlCt8Y4Kf8TBKo/8xaZWnsTW7rcs2EW6JSAeO0lp0/v
	 8E8R+vN4cd+1cMhdOwMo5ypbyd4k4AU5cnNq8JTynPGP86gDsVgvTh9ATX+46912TYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367791;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=sINmU79UFCxvOr+D3Kpgm7ukqyWSI0UOdaO9wI4DZVw=;
	b=ixt4hCAonl5djYPwqB1+aQnadKBxdZNpEIDFBfaBNk+OlJUtVzATrB9DkXqdEfMXDx7d
	 n5H9DKmw/kKGgw4/PxWzwUfoP1BeHBNdC6m+83xHGHehUaANIiUh2U3dw8U07fpbi2SpM
	 quON1cfn/kILRMLK2lNQ8yH7sm7Tx5HxT2AfHf3aePH3GWpNzr1t2scvUjz/MDCxjch99
	 acV3trmk8K36voos2o+bPYAyti9Q+CB1npmI2jqjp//4vFnhhq3AQKwu8N1Kc5lQUch90
	 paIfxgn8maeYanN4OmtDPKf9q+nVA3nXnY06+FteFXoBWteBr5Efb8XXZ6QyAXoJfqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b="QIbV+/5a";
	arc=none smtp.remote-ip=77.75.78.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.78.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC8FB606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 20:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC8FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=QIbV+/5a
Received: from email.seznam.cz
	by smtpc-mxd-64cc55b57b-5nwbq
	(smtpc-mxd-64cc55b57b-5nwbq [2a02:598:64:8a00::1000:a10])
	id 64f1f4a69a05460c647f7abe;
	Tue, 15 Dec 2026 21:49:03 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797367743; bh=sINmU79UFCxvOr+D3Kpgm7ukqyWSI0UOdaO9wI4DZVw=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=QIbV+/5ae4GWtW7K7KI2dCIpfTxyOHw4EhJKCFNbD3EjLsNoYT6UIM07OoQu+Xa9q
	 mFd8FMy51x7WdC/sKY7Z1t9vwWov4mOZ3RG9IzmWZa+VAt+eXIpqGyzxLjUnqzeZFp
	 QMPjVLwCX3k8XHYLTjJFWLb2EWVabbs2vxXIqUKg30X0sgXKVgESvbcGb84qntN2eH
	 fRcHkM6afcesCs9JmMmiQ9vnYraimG9PXBOVXw0YO98/+zUXmUQzheMNvNngUZTfVU
	 px2OYPjMYuZNmYH5sILsGYk8b0CvXxBgiq6azkp9MRLRy74fpPZaR8voB7/p1IcKdo
	 oESYFOYIXN35w==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-d844dc688-9l6df (szn-email-smtpd/2.1.8) with ESMTPA
	id 28c9749b-5329-4db2-a85a-cb04edf517b8;
	Tue, 15 Dec 2026 21:48:59 +0100
From: Tomas Paukrt <tomaspaukrt@email.cz>
To: jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	loic.poulain@oss.qualcomm.com,
	a.bondar@8devices.com,
	felix@kaechele.ca,
	david@ixit.cz,
	Tomas Paukrt <tomaspaukrt@email.cz>
Subject: [PATCH ath-next v2 0/5] wifi: ath10k: make USB support work for QCA9377
Date: Tue, 15 Dec 2026 21:48:21 +0100
Message-ID: <20261215204826.32040-1-tomaspaukrt@email.cz>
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
 drivers/net/wireless/ath/ath10k/htt_rx.c   |  3 +-
 drivers/net/wireless/ath/ath10k/hw.h       |  1 +
 drivers/net/wireless/ath/ath10k/mac.c      | 12 +++--
 drivers/net/wireless/ath/ath10k/testmode.c |  6 +++
 drivers/net/wireless/ath/ath10k/usb.c      | 59 ++++++++++++++++++++--
 drivers/net/wireless/ath/ath10k/usb.h      |  1 +
 drivers/net/wireless/ath/ath10k/wmi.c      |  4 ++
 10 files changed, 125 insertions(+), 11 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.43.0

