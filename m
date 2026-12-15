Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.78.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367791;
	b=dH/Oj3if0agBUd89bzsG2dF0YdnFGMUthMNBu5zrSqo5rSswkeWWcs6b8U2t0vZY49bJ
	 cUjyNnDyixdNaWYc+QWWXKSAsmYtZrPFZM1xQvAuaru9OvgfPch+gukT69tqfTHjlPe8y
	 uj9ZTkyp78q2yfhGFYxJ1rYV598ICT0FwEK/mw8lF/WMyxNomHrOiIAYfBbOBkoWRH97m
	 8AN35qM+FIPOndIIzZA2HtLE/a2AcJbUPgoHwVdCqV1hoZVhwvaY4v4pUNq6I9aJZJLb7
	 aJREAAfaGrN6gJludNq5gWoNzr3pffS6bXPC6K13TV8apfrIwjUfOLl0jr/ro+kQlVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367791;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Xjg6ByMEQlT7yH56TWPDkF+otCcnj9vRKbjwA0fd9NA=;
	b=Oxlquz89YL3VZptqcnFang/EwtNvHEWL/5Jn6mxTK91JCd/4fxbXLypRUGorXSTpHWZc
	 mqjnl7M/bYkOh1VcOmZNfcmpiKjIjiEqvohL/nk1rHsOEG/BhlPOikuTVFUUCw2JWaEBA
	 Z6uqI4iYgCaM8dV5gy7f39pDVtnUYDVA+i7ji3nBbDzuPlhD4cc8aVx4NCrsDoRvIdhGV
	 1SCWN/lbUJObZ91sBvrYMW5tPB9whLvUvUrijenRIZAXK6sFyFSeVNXxbqhdpecih649M
	 RmtSImKBQsbC/G77UmZg6+T/2VveWS1EIcJNjmKIk+WinCPQuLLukpezCqd1x55LfzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b="TkGyZ/jE";
	arc=none smtp.remote-ip=77.75.78.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.78.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC92A606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 20:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC92A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=TkGyZ/jE
Received: from email.seznam.cz
	by smtpc-mxd-64cc55b57b-5nwbq
	(smtpc-mxd-64cc55b57b-5nwbq [2a02:598:64:8a00::1000:a10])
	id 1aae2014e45a92be1a20ae0c;
	Tue, 15 Dec 2026 21:49:16 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797367756; bh=Xjg6ByMEQlT7yH56TWPDkF+otCcnj9vRKbjwA0fd9NA=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=TkGyZ/jESPBMcGM+sUfhXThpg85EZwW9CXRzWPCTy3gcBEEt5OZ945RBeQEQ3bAh6
	 0TV4vmQf5XWEvimvICI9vW/1CXQt788n2HIzEhenHnUNi8Gf+GMDneI+pJYinyu9rF
	 Nrn0zGwXFhKPOLRkYY/74gjK0IRozcqHGvaShB3pgXRd28NQUSM7NbRd5F8kF/gaaR
	 0snypq7byd6/Jfblr9u1Skw5lmIQ6kBSiI+lilhOh1espFWn3nWdRDIDQi6E44oYbb
	 N6wkwped/YLlw6zH0uWInwYwsWeTf1RLHVlEcn2ywJplSAngUnmkET97tDn4od7m55
	 4Q8YWYfq7YvmA==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-d844dc688-9l6df (szn-email-smtpd/2.1.8) with ESMTPA
	id bb06928b-0085-478c-aeb2-cc32361052c7;
	Tue, 15 Dec 2026 21:49:15 +0100
From: Tomas Paukrt <tomaspaukrt@email.cz>
To: jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	loic.poulain@oss.qualcomm.com,
	a.bondar@8devices.com,
	felix@kaechele.ca,
	david@ixit.cz,
	Tomas Paukrt <tomaspaukrt@email.cz>
Subject: [PATCH ath-next v2 1/5] wifi: ath10k: complete key installation on WMI event
Date: Tue, 15 Dec 2026 21:48:22 +0100
Message-ID: <20261215204826.32040-2-tomaspaukrt@email.cz>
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

Key installation waits for the HTT security indication, but some
firmware sends it late or not at all. QCA9377-7 (USB) sends it for a
group key up to 5 seconds after the installation and never for a
pairwise key deletion, so the wait times out and the station gets
disconnected:

  usb 1-1.1: failed to install key for vdev 0 peer c4:93:00:3b:6c:f9: -110
  wlan0: failed to set key (2, ff:ff:ff:ff:ff:ff) to hardware (-110)

QCA9379-3 (SDIO) shows the same issue on group rekeying.

WMI_VDEV_INSTALL_KEY_COMPLETE_EVENTID arrives within a millisecond for
every key installation and deletion, so complete the wait on this event.
Once the firmware is known to send it, stop completing the wait on the
HTT security indication, so that a late indication cannot end the wait
for the next key. Firmware without this event is not affected.

Tested-on: QCA9377 hw1.1 USB 0.0.0.111
Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
---
 drivers/net/wireless/ath/ath10k/core.h   | 1 +
 drivers/net/wireless/ath/ath10k/htt_rx.c | 3 ++-
 drivers/net/wireless/ath/ath10k/wmi.c    | 4 ++++
 3 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireless/ath/ath10k/core.h
index dfee432615eb..1d325b4e4203 100644
--- a/drivers/net/wireless/ath/ath10k/core.h
+++ b/drivers/net/wireless/ath/ath10k/core.h
@@ -1154,6 +1154,7 @@ struct ath10k {
 	u8 cfg_rx_chainmask;
 
 	struct completion install_key_done;
+	bool install_key_wmi;
 
 	int last_wmi_vdev_start_status;
 	struct completion vdev_setup_done;
diff --git a/drivers/net/wireless/ath/ath10k/htt_rx.c b/drivers/net/wireless/ath/ath10k/htt_rx.c
index ab2d373b4750..72dc3d928168 100644
--- a/drivers/net/wireless/ath/ath10k/htt_rx.c
+++ b/drivers/net/wireless/ath/ath10k/htt_rx.c
@@ -4180,7 +4180,8 @@ bool ath10k_htt_t2h_msg_handler(struct ath10k *ar, struct sk_buff *skb)
 			  __le16_to_cpu(ev->peer_id),
 			  !!(ev->flags & HTT_SECURITY_IS_UNICAST),
 			  MS(ev->flags, HTT_SECURITY_TYPE));
-		complete(&ar->install_key_done);
+		if (!READ_ONCE(ar->install_key_wmi))
+			complete(&ar->install_key_done);
 		break;
 	}
 	case HTT_T2H_MSG_TYPE_RX_FRAG_IND: {
diff --git a/drivers/net/wireless/ath/ath10k/wmi.c b/drivers/net/wireless/ath/ath10k/wmi.c
index 67be6e8171cd..3192647e8816 100644
--- a/drivers/net/wireless/ath/ath10k/wmi.c
+++ b/drivers/net/wireless/ath/ath10k/wmi.c
@@ -5339,6 +5339,10 @@ void ath10k_wmi_event_vdev_install_key_complete(struct ath10k *ar,
 						struct sk_buff *skb)
 {
 	ath10k_dbg(ar, ATH10K_DBG_WMI, "WMI_VDEV_INSTALL_KEY_COMPLETE_EVENTID\n");
+
+	/* the HTT security indication may come late or not at all */
+	WRITE_ONCE(ar->install_key_wmi, true);
+	complete(&ar->install_key_done);
 }
 
 void ath10k_wmi_event_inst_rssi_stats(struct ath10k *ar, struct sk_buff *skb)
-- 
2.43.0

