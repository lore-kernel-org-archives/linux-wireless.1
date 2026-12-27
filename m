Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798334361;
	b=qOtdYf1dFV+TdcLxJoMsa9LKod31+lK4J18Tn/ypyIl5S1RJxqSQKsRhWTOXs+YDZxis
	 fPOoRa1p3PYFMe1LSzrOds2aIcGnTpQcVw1jJb/N+YwiFnMHWYIlx8/2B78M2RkC73gfg
	 wgeDo992fu6r42MxPQVrV3hmvc2VzVYJh64vkudQtDo/OE7Qdhe8NR2IsL81jzwJFB6B2
	 b59QsOJTMO+tjlrC46fycheEzQChjQcW+fqounb9Etfgtj15PLx7SBEXGlYWvH6nQfNjA
	 ptShW0DCip8tApbbgha0aD+NTnAb3HQc9rK5tqLHOvJLAxAGfxktKcYW2KyvmOp967A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798334361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HIeAFuEbkNkkGw6lDUVs6Ol7J5u7MdBvQqVSlsGQlLA=;
	b=KvhP7FcXZsULl1dcV21c2G0RUkieNCupqlii30VGOUCkXoat2tGuqmoJlwpMQa4iWLT3
	 +vyBZ1t2dzziyJNwf3UkLH+ePtdV1dPY+/vaBpqI+EDglnR3H45JGs+U8rbfQt3spT1f/
	 cN84Oii9XV5dqjfn8iuWxhp/iJjFEuwNidC899073tR3oB4Lbxtozi1mu2+OdZO0R2rzw
	 140zzc6BXQ2HJY8EOmjjdvakTZrWqZaL/dxZTpo4d4U5142eFQBtHJdYJG0AfYnQYW8HT
	 e/PdkMbKFFEmSXPbUbcm+6bkoUj0rMnwMV4/cooxX0MtA2o4/j7iE8WdYk2hQTMYsNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oqpwTLRS;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83BCD606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 01:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83BCD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oqpwTLRS
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bc1dd0b316so890881a91.1
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 17:19:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798334360; x=1798939160; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HIeAFuEbkNkkGw6lDUVs6Ol7J5u7MdBvQqVSlsGQlLA=;
        b=oqpwTLRSyncq4P+LFx5vh3m5LDSDSrnAvvFp4UoMIWkK6fyNOl1FS7QRvWfrQ5Lyw2
         lBiH03oMKjIM/GmqQpDvdTjZGGq1LlqKavsuZbYZHfM0zTc23ViXDaF2X/9E6uw5ZmX+
         hl2Ejn/cGwwQfPvHwXg330j4iogWZ0dIWgXpWRuIn3Cn33H7SddGUO7/Tw2IOAU3XDuq
         VM1irs0zS4H2I+eEbuYb7JzqCpLl0I2TCqo9IEl69H+HIvvz3jnT/PbzCi5rA3BExCEd
         R6FedyU8iAGbH0OpT0FX5J+x2Anc0DV78qQW12sEOg9fUyd/gPF4kHEVczk7oXyp+Yl1
         mNew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798334360; x=1798939160;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HIeAFuEbkNkkGw6lDUVs6Ol7J5u7MdBvQqVSlsGQlLA=;
        b=gYbq5SZCpTdASQmXiaH/db5nrjMCyjveCiQjwwlTi3VuZYcBJ7p9bAt+dVv4EZ6ta/
         1F/ggmU52jUVKQfkCJCC4uNfuXd1C2eKQOkseL7fKRvww5Eol0v/AOGmMFCHY8toXOTi
         rerfPkRCBGLhXQUGnHouyyZaAqqutksdTC2DgFNJP6CBqeB+pSstkEJy+PhJTPmnF50Z
         zVfqyxrhehvw+dSWaLXVFOnEUxeTbon1LOnQ6xIZTjO4I1BJWM3meTq46jFCK1vz78L0
         buwS2zzZT0kbhpDDQ1xJJejLM2IFG93KfuRlkfY2RgVo7URDhDhh+CrzwJEdDIlJBbIy
         HU0Q==
X-Forwarded-Encrypted: i=1; AL+hErGahSKSoRa+t772R3e9MCdpxzp8YqZUnlUyBEv+W7kRx9VEX26O32ivrik4X4BlaKZz+QNn53frv9YGAbM5qQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGAxxqJ/2VmSg4V49TlCVbD2Yz0vJ5wbjrX36fW5okXQlkJZ5O9
	3BF4hUT/G3npGTFoo8D/MSWJc/M3dui3BrbaZe7mHZjwvMuDWeHWMo5Y
X-Gm-Gg: AZFdTZda9REioSqgwuW55eIQTUAOEE0UReW8MiVLfpnO4TNzu1N2jOBRzYwd7MAcglx
	L3bHcBtMbYykYpdoCFiYzrFalVI0nYX08X39IBM7rZBL5vL2+X5i6N1Ypkp9Gd8dkrysArmOySg
	CDENBsmZQqVeDmvOj5jD4pUg9VME1PejJq97pQJVuyG9MOzNa55AcLuL3uaaBf5P9IHYid21fSf
	fkdxf2wI9mE+Rt5DZXhAjW6GAG3Q8qRuRIHfq50cCI4jSr3ea6dvE+oNpp0v+59MyruBApTLC48
	aoaP4s2GuupLmdwafgheIvWoB6lPY9d0Ayz3OT4otkB6C4KEFVc56cVv9HFyHra9W2vUYzqKlF+
	wxzHsVk4RwMEccd9Hh9x4PnA7y98aSc+aJxuC87W0Y5wBrAKFfihLbrNFQvWyNLd9h7TV7DWX2N
	OMeY68ErN65ryFyG7HYpbpdTnspqhHHsNvgI8ELuwJf+d3rJpev+bNIUyi2YfhJ8aEyBsPjkOFb
	jgIk/Esk98fQyBVduweUDSytZNLCjDCSf1gSillNcCMz3UhEDjMaCFfVZmXrv1kLHfEyjjGK/w2
	rGTFUcoCIWLUU0ZqblISnymIBilnienXHNM5jf2gVwVkHFhpeVUZB2nqkD8wYP0LJL0P7VTZMaR
	dpTYdF/UqMISBPs1daNN1KddLWQWHyrlxfvJWPbal2HaZBe0+ox2PfDp0pgXe4pwEW0igyRpa8S
	uJyPUd9mVpVvpVZEH4fs0J56Fv3EWGSQzPkTPFEW3xQwRfkJ9yUCCwwqEJtpE/tyTd88JdYc3zS
	o99BQFz
X-Received: by 2002:a17:90b:3c83:b0:3b9:730d:678c with SMTP id 98e67ed59e1d1-3bbbb42112dmr10239646a91.20.1798334359881;
        Sat, 26 Dec 2026 17:19:19 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbf8da3b87sm17928247a91.6.2026.12.26.17.19.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 17:19:19 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Kees Cook <kees@kernel.org>,
	"John W. Linville" <linville@tuxdriver.com>,
	Sujith Manoharan <Sujith.Manoharan@atheros.com>
Cc: "Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-wireless@vger.kernel.org,
	linux-hardening@vger.kernel.org
Subject: [PATCH ath-next] wifi: ath9k_htc: check the length of TX status events
Date: Sat, 26 Dec 2026 17:19:06 -0800
Message-ID: <20261227011906.1240846-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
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

ath9k_htc_txstatus() takes the number of entries in a WMI TX status event
from the event itself. It only checks that against the most entries an
event can hold, not against the number of bytes that the device sent. For
a short event, it parses uninitialised bytes of the USB buffer as TX
statuses, which can complete the wrong frame or queue bogus entries on
the pending event list.

Make the entries a flexible array counted by cnt and drop the event if it
is too short for them. That also bounds the count, so remove
HTC_MAX_TX_STATUS and the WARN_ON_ONCE() that the device could trigger.

The open firmware always sends events with room for all 12 entries, so
this does not reject any of its events. The problem was found by code
inspection with the help of an LLM and has not been seen in practice.

Fixes: 27876a29de22 ("ath9k_htc: Add support for TX completion")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/ath/ath9k/htc.h          | 3 ++-
 drivers/net/wireless/ath/ath9k/htc_drv_txrx.c | 9 ++++++---
 drivers/net/wireless/ath/ath9k/wmi.c          | 2 +-
 drivers/net/wireless/ath/ath9k/wmi.h          | 9 +--------
 4 files changed, 10 insertions(+), 13 deletions(-)

diff --git a/drivers/net/wireless/ath/ath9k/htc.h b/drivers/net/wireless/ath/ath9k/htc.h
index 6fc681ae3edb..12fc659093bc 100644
--- a/drivers/net/wireless/ath/ath9k/htc.h
+++ b/drivers/net/wireless/ath/ath9k/htc.h
@@ -585,7 +585,8 @@ void ath9k_htc_check_wake_queues(struct ath9k_htc_priv *priv);
 int ath9k_htc_tx_get_slot(struct ath9k_htc_priv *priv);
 void ath9k_htc_tx_clear_slot(struct ath9k_htc_priv *priv, int slot);
 void ath9k_htc_tx_drain(struct ath9k_htc_priv *priv);
-void ath9k_htc_txstatus(struct ath9k_htc_priv *priv, void *wmi_event);
+void ath9k_htc_txstatus(struct ath9k_htc_priv *priv,
+			struct wmi_event_txstatus *txs, u32 len);
 void ath9k_tx_failed_tasklet(struct tasklet_struct *t);
 void ath9k_htc_tx_cleanup_timer(struct timer_list *t);
 
diff --git a/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c b/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c
index 31ddbc1c7c03..ee69a37b4010 100644
--- a/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c
+++ b/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c
@@ -651,16 +651,19 @@ static struct sk_buff* ath9k_htc_tx_get_packet(struct ath9k_htc_priv *priv,
 	return NULL;
 }
 
-void ath9k_htc_txstatus(struct ath9k_htc_priv *priv, void *wmi_event)
+void ath9k_htc_txstatus(struct ath9k_htc_priv *priv,
+			struct wmi_event_txstatus *txs, u32 len)
 {
-	struct wmi_event_txstatus *txs = wmi_event;
+	struct ath_common *common = ath9k_hw_common(priv->ah);
 	struct __wmi_event_txstatus *__txs;
 	struct sk_buff *skb;
 	struct ath9k_htc_tx_event *tx_pend;
 	int i;
 
-	if (WARN_ON_ONCE(txs->cnt > HTC_MAX_TX_STATUS))
+	if (len < sizeof(*txs) || len < struct_size(txs, txstatus, txs->cnt)) {
+		ath_dbg(common, WMI, "Short TX status event: %u bytes\n", len);
 		return;
+	}
 
 	for (i = 0; i < txs->cnt; i++) {
 		__txs = &txs->txstatus[i];
diff --git a/drivers/net/wireless/ath/ath9k/wmi.c b/drivers/net/wireless/ath/ath9k/wmi.c
index d35dffd3483d..43265fe92e7e 100644
--- a/drivers/net/wireless/ath/ath9k/wmi.c
+++ b/drivers/net/wireless/ath/ath9k/wmi.c
@@ -185,7 +185,7 @@ void ath9k_wmi_event_tasklet(struct tasklet_struct *t)
 			}
 			spin_unlock_bh(&priv->tx.tx_lock);
 
-			ath9k_htc_txstatus(priv, wmi_event);
+			ath9k_htc_txstatus(priv, wmi_event, skb->len);
 			break;
 		default:
 			break;
diff --git a/drivers/net/wireless/ath/ath9k/wmi.h b/drivers/net/wireless/ath/ath9k/wmi.h
index f9c0fe54a884..dfca37c73156 100644
--- a/drivers/net/wireless/ath/ath9k/wmi.h
+++ b/drivers/net/wireless/ath/ath9k/wmi.h
@@ -41,13 +41,6 @@ struct wmi_event_swba {
 	u8 beacon_pending;
 } __packed;
 
-/*
- * 64 - HTC header - WMI header - 1 / txstatus
- * And some other hdr. space is also accounted for.
- * 12 seems to be the magic number.
- */
-#define HTC_MAX_TX_STATUS 12
-
 #define ATH9K_HTC_TXSTAT_ACK        BIT(0)
 #define ATH9K_HTC_TXSTAT_FILT       BIT(1)
 #define ATH9K_HTC_TXSTAT_RTC_CTS    BIT(2)
@@ -75,7 +68,7 @@ struct __wmi_event_txstatus {
 
 struct wmi_event_txstatus {
 	u8 cnt;
-	struct __wmi_event_txstatus txstatus[HTC_MAX_TX_STATUS];
+	struct __wmi_event_txstatus txstatus[] __counted_by(cnt);
 } __packed;
 
 enum wmi_cmd_id {
-- 
2.98.0

