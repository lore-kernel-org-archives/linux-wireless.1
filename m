Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.78.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367805;
	b=HpQy/63urpvSdOYJgmI5quY5DewjYmdwzahKtLU/2D/PnOBb3SF3TUmfW1BTkNZIUzq0
	 BjkWizEV+HaIQopXRX6jSEpMV9MOMo2irq5XyBiGGAaEU5pW6VAlZbj0l59oPFFeGHrdL
	 FqhhFE9eBDym6lMUePjWuvCAzE7fP+MyMRRM78q/vj/COi2TVQn+nIPzNQmG+UmA81otv
	 CgVPvWWJCCItfE7xoK/r4XWQs7W0hLwVnmXhqGM5tCJcNyjmeGVeaWSEjldwKTIR4az3g
	 wsr6778J4qszcMEdofBcTAdF46Tj7AnczY9DwS04J9I42/qJXERQg2YiCznPqL0VFkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367805;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uYaDvZnXEafdEcrAQWj/1F5Fd34vjNZTgthjttfGyC4=;
	b=qA90YfRUIWcD0c80nzB6GKO/u7dGdhrUiE0+iu61uEKihn1ZHJ5/LYTwrRmuGSOb7hXH
	 hiujrhuZFtS7MCuHvXzTvSYKH6xG6jsJli0RdGgwR4e+nsiCfWYFXbYqwwCYXPe2yJCR1
	 IYR7p2mW9PkRPnbHy/DpWm4a1OJhVw1Tf3qcPlsbLCB99Gfzn8CwncEEzswKj9R8ZEdkb
	 TN2UU8J17SUUQqlHHw6S8+sGeOOeGOFFupda7T0qPqMqw0w1KidlwE/S2iy7LnwwjQxe0
	 2sS4JW48cBWZpSmeLr8lCa6G57lirymA49NXDBO8kTNFmwBaDcd7ZqJnFcXWwatRyOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=JZn2kLQj;
	arc=none smtp.remote-ip=77.75.78.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.78.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA1AB606A32C
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 20:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA1AB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=JZn2kLQj
Received: from email.seznam.cz
	by smtpc-mxd-64cc55b57b-5nwbq
	(smtpc-mxd-64cc55b57b-5nwbq [2a02:598:64:8a00::1000:a10])
	id 7c520de682a6bf4c7cdc83fe;
	Tue, 15 Dec 2026 21:49:49 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797367789; bh=uYaDvZnXEafdEcrAQWj/1F5Fd34vjNZTgthjttfGyC4=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=JZn2kLQjvcq9YtakpSdJxABp5FeLBptbDoT3X4RIMMGL6pvfNUMj9TUOeTibjgQws
	 3apAhhzAcwbLg1IILPWnKp9MmB2gM6LuKwRpRzVuiVXZkMWr6XQxHknkO6aKP1xNXe
	 jLHjmWv7jEVk0L5jdIe1ihVfZamubkkySfP5+buq/Hl9tlHT1kxXnAzpVg9ozNvdQh
	 GbdxWb52pf77iCs4DABUJiGAjM72+9rxrWszbvkSEcqz8IAtgmMIgErq/vIjL4Ci0U
	 0EmoSMv9R1otb7X7vvB+4s5WkAuOQiiRSnmhBwdc/ZvTcdlxMzvkXy1343+khFlqlk
	 8XUoK4F4hvsxw==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-d844dc688-9l6df (szn-email-smtpd/2.1.8) with ESMTPA
	id a126e8f8-7a95-4847-b672-e435ca3fd96d;
	Tue, 15 Dec 2026 21:49:25 +0100
From: Tomas Paukrt <tomaspaukrt@email.cz>
To: jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	loic.poulain@oss.qualcomm.com,
	a.bondar@8devices.com,
	felix@kaechele.ca,
	david@ixit.cz,
	Tomas Paukrt <tomaspaukrt@email.cz>
Subject: [PATCH ath-next v2 5/5] wifi: ath10k: usb: remove the experimental status
Date: Tue, 15 Dec 2026 21:48:26 +0100
Message-ID: <20261215204826.32040-6-tomaspaukrt@email.cz>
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

