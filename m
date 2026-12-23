Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.76.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042208;
	b=BFuq2pUfxM4BC9UCVuYHU0r+6EtnWIxJcRtuc9V2xYmOn0Rpd1S1wtTKQ//qB7gOaWpn
	 2QsOKOXNhvC8j6bORO9bmqoxZbRvbqC1fsAt1r3npMn8GRUhtAPFOoje7Yu1JfiKB3nKz
	 UrpqiLGFduYBQtUzN39okZLlqLFQKsRsTExdyQyy98aDMmr71LJhPn21xQwE5mUXS89/B
	 f20c7xYXQC7rhHXkbHedZS6knkulKm9CI21rYQTH1pqfRwk8Pkrv2TcMgVUIuZVVV4YP0
	 09TZsS6euSW2get1Nk60mh7gBt2o3mQuFEh77oV9RiFlhfy221vCabe6hvWfyOsCWvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042208;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VOXTIrLnID9EPmnl2tY1PZgGGNnEq9W468GmRz/6KP8=;
	b=RI8Uj24j1VbI1go6FhckVvMxhi8khPDfUHHx1eDvrpcWZ4iWP6818zjikMNUZjzLitLD
	 dlnyq4R1t79ZYDWG123ewbVWUcRdeBy/RROMa95lXmMrYouQPeMQcW4R0BE4VCtl4yCRy
	 bdH5aCnKk5Yt5ZML9qtHPXlVXm5WJJbP8zeF7DkntytPacHqSHfoCJZ483JslsYoY9/YT
	 3OpVWssQx9uT3ulYC5gbF9ee+PRx1+9Iifen1BfoixyRXRLzCKw43wwJ1PiL8LjoDslo2
	 i8EnwWmpDQrIYyYQp3NxcpYaWjLbiY/sRc7twuv31hHesexj1+jioP+ftUr8/L38TwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=puvyxrJa;
	arc=none smtp.remote-ip=77.75.76.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.76.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED0B606A337
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 16:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ED0B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=puvyxrJa
Received: from email.seznam.cz
	by smtpc-mxd-5dbf88b787-cbvv8
	(smtpc-mxd-5dbf88b787-cbvv8 [2a02:598:128:8a00::1000:a11])
	id 63371bb79dc3a91d63b995af;
	Wed, 23 Dec 2026 17:09:16 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1798042156; bh=VOXTIrLnID9EPmnl2tY1PZgGGNnEq9W468GmRz/6KP8=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=puvyxrJahyXj+c+Gf8FR5MaQmolisPze0LiFAbhgjX7WsPCj05fnVz/PFKEszTpt1
	 yxXCgmMOCIl2buoKGQGZq4L8GyH1EMvZYkBTilockjpZ8HgM1KPBWk1LBYmYynFUCR
	 658GPfGDCRsL3dj3TvztllQJHLUEEkQbii4dGvRCviOlh8Cw39uLF23d6fM4d6Y256
	 2ZLR19UweFCQXYVo7r7XQ3RgcSnkIo+tQquEPknvJsXQCA64uYGCh3omsil73nmdMe
	 zYgdhkA8p3WWE8kMCRdv6t8jFMhvG6mJ+qWGmSSF7KTQnpOiy37puGf5zIWEyCkTYh
	 SJUoyQY3HGgxA==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-5dfd47847-k67kg (szn-email-smtpd/2.1.9) with ESMTPSA
	id 265a6247-2fce-4101-915e-f54852cbf471;
	Wed, 23 Dec 2026 17:09:06 +0100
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
Subject: [PATCH ath-next v3 1/5] wifi: ath10k: complete key installation on WMI event
Date: Wed, 23 Dec 2026 17:08:30 +0100
Message-ID: <20261223160835.23435-2-tomaspaukrt@email.cz>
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

Key installation waits for the HTT security indication, but some
firmware sends it late or not at all. QCA9377-7 (USB) sends it for a
group key up to 5 seconds after the installation and never for a
pairwise key deletion, so the wait times out and the station gets
disconnected:

  usb 1-1.1: failed to install key for vdev 0 peer c4:93:00:3b:6c:f9: -110
  wlan0: failed to set key (2, ff:ff:ff:ff:ff:ff) to hardware (-110)

QCA9379-3 (SDIO) shows the same issue on group rekeying and WCN3990 on
pairwise key deletion.

WMI_VDEV_INSTALL_KEY_COMPLETE_EVENTID arrives within a few milliseconds
for every key installation and deletion, so complete the wait on this
event. Once the firmware is known to send it, stop completing the wait
on the HTT security indication, so that a late indication cannot end
the wait for the next key.

The 10.x firmware branch does not have this event, so the HTT security
indication still completes the wait there.

Tested-on: QCA9377 hw1.1 USB 0.0.0.111
Tested-on: QCA9379-3 hw1.0 SDIO WLAN.NPL.1.6-00163-QCANPLSWPZ-1
Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
Tested-by: Michael Auer <mick@yoxcu.de> # OnePlus 6 (WCN3990)
Tested-by: Felix Kaechele <felix@kaechele.ca>
---
 drivers/net/wireless/ath/ath10k/core.h   | 1 +
 drivers/net/wireless/ath/ath10k/htt_rx.c | 5 ++++-
 drivers/net/wireless/ath/ath10k/wmi.c    | 4 ++++
 3 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireless/ath/ath10k/core.h
index dfee432615eb..d403458e359f 100644
--- a/drivers/net/wireless/ath/ath10k/core.h
+++ b/drivers/net/wireless/ath/ath10k/core.h
@@ -1154,6 +1154,7 @@ struct ath10k {
 	u8 cfg_rx_chainmask;
 
 	struct completion install_key_done;
+	bool has_wmi_key_complete;
 
 	int last_wmi_vdev_start_status;
 	struct completion vdev_setup_done;
diff --git a/drivers/net/wireless/ath/ath10k/htt_rx.c b/drivers/net/wireless/ath/ath10k/htt_rx.c
index ab2d373b4750..179bb3c3574d 100644
--- a/drivers/net/wireless/ath/ath10k/htt_rx.c
+++ b/drivers/net/wireless/ath/ath10k/htt_rx.c
@@ -4180,7 +4180,10 @@ bool ath10k_htt_t2h_msg_handler(struct ath10k *ar, struct sk_buff *skb)
 			  __le16_to_cpu(ev->peer_id),
 			  !!(ev->flags & HTT_SECURITY_IS_UNICAST),
 			  MS(ev->flags, HTT_SECURITY_TYPE));
-		complete(&ar->install_key_done);
+
+		/* legacy key completion for firmware without the WMI event */
+		if (!READ_ONCE(ar->has_wmi_key_complete))
+			complete(&ar->install_key_done);
 		break;
 	}
 	case HTT_T2H_MSG_TYPE_RX_FRAG_IND: {
diff --git a/drivers/net/wireless/ath/ath10k/wmi.c b/drivers/net/wireless/ath/ath10k/wmi.c
index 67be6e8171cd..6e97a92f078e 100644
--- a/drivers/net/wireless/ath/ath10k/wmi.c
+++ b/drivers/net/wireless/ath/ath10k/wmi.c
@@ -5339,6 +5339,10 @@ void ath10k_wmi_event_vdev_install_key_complete(struct ath10k *ar,
 						struct sk_buff *skb)
 {
 	ath10k_dbg(ar, ATH10K_DBG_WMI, "WMI_VDEV_INSTALL_KEY_COMPLETE_EVENTID\n");
+
+	/* rely on this event only, the HTT indication may come late or never */
+	WRITE_ONCE(ar->has_wmi_key_complete, true);
+	complete(&ar->install_key_done);
 }
 
 void ath10k_wmi_event_inst_rssi_stats(struct ath10k *ar, struct sk_buff *skb)
-- 
2.43.0

