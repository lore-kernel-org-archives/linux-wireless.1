Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028389;
	b=VR3vF/CgCmC0XDWayNfFyyhRJiRJ8ymV62JcoA1ZRcG0X91EBHzKnxhSoyr32vw0/oTj
	 lIFclgoHF9vz2HLOg5h/mAlDysozf6YKDryk9XmWwYAkKrKXF+59LkyQvpaddF0OcfcYL
	 qSxiW2eedy9pLsMFSeRRLNzNoyAjbCQU9+q6xhFkzLtxn6l6OW4euXT+UkuaAEwHhRF/R
	 ulr+sXE4Bk9umVr7jiuFzHhkLXT6QP/D48YP5+2zpBmhdO9731u7N126KWP1f5B0QzlG3
	 irDopz9wuYJH8kSXnqnlVlJxZP9JkYKXyUNomcsEmLWOtRQpwGv6bxwUrkRYUmyfT8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WPzc2XpCFawcGinjnKv9yMVYzjAdAfDqyuKWQIEeibY=;
	b=xlhsLSJs5OHFfJQM9FoNBHpYXUh+n+5/6I40VweBi1ir6BfXo6URK3ouih3FeNNDgZyu
	 jEIIkTeCey/icE5f7shUA/kla8X9AA9RfgAbINR8UF3nevyFfl6sor1cjLUTf+4+ZnI/k
	 bZXhxfrfkBN7NmHi0gjdCBUNg9Gwx+O3YOcyE7HGfLr1JtKkxM77/zFUXN6urxeTRy6gk
	 jv0Vvgm+LrkRlhVCNhphc3fAzjZF/vl88dAcbwp8auMPM4mUlEZogY206d6uP3F03XMxK
	 9Xw3FtCelVV96aANQ3yi6k/UrYrBDRlNpwJx+afs3Cnaeq1KzYOrNmOruoSPHnhe47w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=remarkable.no;
	spf=pass smtp.mailfrom=remarkable.no;
	dkim=pass header.d=remarkable.no header.i=@remarkable.no header.a=rsa-sha256 header.s=google header.b=GBUnpMyw;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A29606A33D
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 08:46:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09A29606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=remarkable.no
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=remarkable.no
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=remarkable.no header.i=@remarkable.no header.a=rsa-sha256 header.s=google header.b=GBUnpMyw
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c4d21051042so671847066b.0
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 00:46:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=remarkable.no; s=google; t=1796028386; x=1796633186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WPzc2XpCFawcGinjnKv9yMVYzjAdAfDqyuKWQIEeibY=;
        b=GBUnpMywjsLyTFw37eSbmj+DyE0/oDq2P65sdUKfkWWL1cpMR9RczxEwEwPSbCebRp
         ptnQcGeqcgPt5rubA7TSY5XTy3ydDuLrJRSwb/a1R/ubph/aTGq7CoMzPCWJAGf7FC7I
         ls+nAsY9UHOVoct3hRVcS0O4ucKHy9VlbLON1aRdPVyqp4ZEKl4MVyhrJh2DTAd3W6Od
         IC4Q44SwMSR0e9rDtGKt7cZbPWMHR5weoyEw7vBsBIoHzOGGJj73O88OO8b3XUN46Kfa
         fCJAK0X/XJ3lKSINqKhkprzAvJkHHil4IcIjwuIymoElvDvPZnfRcatGefp5AcrgRr/I
         ofog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028386; x=1796633186;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WPzc2XpCFawcGinjnKv9yMVYzjAdAfDqyuKWQIEeibY=;
        b=hm+FF9k0++QmnkSzcVY4+m+eQfeRdPvMAZ8QOmFLxtbFWNGgqAflnGX1ucLOdx16Bp
         Frm3C9j6vw8XqcgXhmJSeCQRrQAMNEw3n+qEU1BB7A2GKiJ56bVDKLZ1sZK1dcMkh7Np
         15WZ5ed3A9gtt/QlVj7rzAP5y0/jvywlD6Jupz/YJhAKTFXunD1UdmMW07Ygm0VdV6B/
         6pmvD23TwFNuwUTnl8T8Kw3MJ75S1myBtAUybRaWfz43XKGTwgjp6NVJnm38jU1RnJe5
         A9FtYU4d56A2dNa/Gm2gKfbYbQ/AZZ+SK7es407oD5CeKGDG5O+Zuo1T/8OPWpDBAIUz
         pOWw==
X-Forwarded-Encrypted: i=1; AL+hErFgu3m7D9SXX7tpVSpvwpHtdrYICx7HqUHn1RUaFEK7rJJfL89vkwRleS4u5USuoVsq3PfuZfsH2yo4kGEXtg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8NHaE0e5mtCI4POOSxkYuH9XKeU3sx8F3Y329eGk+rffL6PeCO
	Q4KN/6FFP+CDRtFSlRjpTQqBRrnssyZjvpc7Xbut/jZYasjZfXnENlvYdshOIcwyj/yRz10BR94
	iCM8Agxg=
X-Gm-Gg: AZFdTZe0PEUxfK3KOTMC1H50xMGhXC+i+joPrwNDLY43YHvaXGSU+TZR5RmABGt48Ks
	H03f/hX4Fn/7PJ6OwU0jfYNtkny0tlQBh9BpuC4DRuT+0Eu4A8dIyP+T3ZX0dlkW5Zjxk9DdHte
	mz8N/Ocp0W2XFwhLKGwz3eigVwSazYzAkh7WYMm3FBdreHiohJwTUTYyL2MGNUKwboea9BucfP4
	hv2vVCtrqXQo2jTlhU1jEvctL+mwsLvXhjrW4VN030hB+7E8+/8D/nRRG1nSm9v8l2MtNPvnhb8
	MYCew/6UUMUa66F27/R2LYwjjNl6GxHeGXSNDYjI725pEx5Dxum16+6oEDZqBuHzxV2luEa+o+0
	RsI/iagUGh22JxquUrgcsbLLiQomrh/2OrDR642NHgNr43TaKfMk0N31dnUYd2nYmhl7Gy/UgFH
	pj70I+M5OPmY+zjWesE0BY99bY7xohTJ5aAWWAfNThypGsV1J8LAQDdWOagyBDdyjcgC82e+XxT
	FFkbDJUhr+ayb6IxMqX4m1ejA0mDNRQEIHvC7G7g3NUzHIgV5V8E+HoagCAENUoOmiO6b6RRYfH
	Rc5SxyeBS3Ucfr2cU0qQJpcXHzyRq+4vBmXC9QBn8vvR
X-Received: by 2002:a17:907:7295:b0:c51:c6e1:3cf4 with SMTP id a640c23a62f3a-c51c6e14021mr1074486866b.6.1796028386221;
        Mon, 30 Nov 2026 00:46:26 -0800 (PST)
Received: from vkn-desktop.lan ([213.52.63.204])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea6e29sm1115184266b.43.2026.11.30.00.46.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:46:25 -0800 (PST)
From: Viktor Korsnes <viktor.korsnes@remarkable.no>
To: Jeff Chen <jeff.chen_1@nxp.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Francesco Dolcini <francesco@dolcini.it>,
	linux-wireless@vger.kernel.org,
	Viktor Korsnes <viktor.korsnes@remarkable.no>
Subject: [PATCH wireless-next] wifi: nxpwifi: add manufacturing mode support
Date: Mon, 30 Nov 2026 09:46:12 +0100
Message-ID: <20261130084613.30895-1-viktor.korsnes@remarkable.no>
X-Mailer: git-send-email 2.55.0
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

Add a mfg_mode module parameter to support booting NXP IW61x devices
with manufacturing firmware, mirroring mwifiex's mfg_mode parameter.

Manufacturing firmware must be selected at probe time before the wiphy
or debugfs interfaces exist, so a module parameter is used to request
the manufacturing firmware image.

When mfg_mode is enabled:
- Load the card's manufacturing firmware (or fail with -EOPNOTSUPP if
  the card does not define one).
- Skip standard operational firmware and interface initialization
  (STA init, MAC/BSS setup, SNMP MIB queries, and deep sleep quirks)
  as well as operational shutdown commands on teardown.
- Reject standard driver-generated host commands in nxpwifi_send_cmd()
  with -EPERM, allowing only raw manufacturing commands (cmd_no == 0)
  passed from userspace via NL80211_CMD_TESTMODE.

Signed-off-by: Viktor Korsnes <viktor.korsnes@remarkable.no>
---
Tested on an i.MX8MM board with an NXP IW611 (SDIO) module using
manufacturing firmware nxp/sd_w61x_mfg_v1.bin.se (FW 18.80.8.52,
Mfg 2.0.0.63). Verified end-to-end NL80211_CMD_TESTMODE command/reply
handling (FW version query, get/set RF channel and bandwidth, RX packet
counters) with NXP's labtool via a userspace ioctl-to-nl80211 shim [1].

[1] https://github.com/vkn-rm/labtool-nxpwifi-shim

 drivers/net/wireless/nxp/nxpwifi/cfg80211.c | 42 +++++++++++----------
 drivers/net/wireless/nxp/nxpwifi/cmdevt.c   |  9 +++++
 drivers/net/wireless/nxp/nxpwifi/init.c     | 14 ++++---
 drivers/net/wireless/nxp/nxpwifi/main.c     | 14 +++++--
 drivers/net/wireless/nxp/nxpwifi/main.h     |  1 +
 drivers/net/wireless/nxp/nxpwifi/sdio.c     | 17 +++++++--
 drivers/net/wireless/nxp/nxpwifi/sdio.h     |  3 ++
 7 files changed, 69 insertions(+), 31 deletions(-)

diff --git a/drivers/net/wireless/nxp/nxpwifi/cfg80211.c b/drivers/net/wireless/nxp/nxpwifi/cfg80211.c
index c10fddbe2973..18b209dbe791 100644
--- a/drivers/net/wireless/nxp/nxpwifi/cfg80211.c
+++ b/drivers/net/wireless/nxp/nxpwifi/cfg80211.c
@@ -2754,21 +2754,23 @@ struct wireless_dev *nxpwifi_add_virtual_intf(struct wiphy *wiphy,
 
 	priv->netdev = dev;
 
-	nxpwifi_set_mac_address(priv, dev, false, NULL);
+	if (!adapter->mfg_mode) {
+		nxpwifi_set_mac_address(priv, dev, false, NULL);
 
-	if (type != NL80211_IFTYPE_MONITOR) {
-		ret = nxpwifi_set_bss_mode(priv);
+		if (type != NL80211_IFTYPE_MONITOR) {
+			ret = nxpwifi_set_bss_mode(priv);
 
-		if (ret) {
-			nxpwifi_dbg(adapter, ERROR,
-				    "%s: err_set_bss_mode\n", __func__);
-			goto err_set_bss_mode;
+			if (ret) {
+				nxpwifi_dbg(adapter, ERROR,
+					    "%s: err_set_bss_mode\n", __func__);
+				goto err_set_bss_mode;
+			}
 		}
-	}
 
-	ret = nxpwifi_sta_init_cmd(priv, false, false);
-	if (ret)
-		goto err_sta_init;
+		ret = nxpwifi_sta_init_cmd(priv, false, false);
+		if (ret)
+			goto err_sta_init;
+	}
 
 	dev_net_set(dev, wiphy_net(wiphy));
 	dev->ieee80211_ptr = &priv->wdev;
@@ -4226,14 +4228,16 @@ int nxpwifi_register_cfg80211(struct nxpwifi_adapter *adapter)
 		}
 	}
 
-	nxpwifi_get_802_11_snmp_mib(priv, FRAG_THRESH_I, &thr);
-	wiphy->frag_threshold = thr;
-	nxpwifi_get_802_11_snmp_mib(priv, RTS_THRESH_I, &thr);
-	wiphy->rts_threshold = thr;
-	nxpwifi_get_802_11_snmp_mib(priv, SHORT_RETRY_LIM_I, &retry);
-	wiphy->retry_short = (u8)retry;
-	nxpwifi_get_802_11_snmp_mib(priv, LONG_RETRY_LIM_I, &retry);
-	wiphy->retry_long = (u8)retry;
+	if (!adapter->mfg_mode) {
+		nxpwifi_get_802_11_snmp_mib(priv, FRAG_THRESH_I, &thr);
+		wiphy->frag_threshold = thr;
+		nxpwifi_get_802_11_snmp_mib(priv, RTS_THRESH_I, &thr);
+		wiphy->rts_threshold = thr;
+		nxpwifi_get_802_11_snmp_mib(priv, SHORT_RETRY_LIM_I, &retry);
+		wiphy->retry_short = (u8)retry;
+		nxpwifi_get_802_11_snmp_mib(priv, LONG_RETRY_LIM_I, &retry);
+		wiphy->retry_long = (u8)retry;
+	}
 
 	adapter->wiphy = wiphy;
 	return ret;
diff --git a/drivers/net/wireless/nxp/nxpwifi/cmdevt.c b/drivers/net/wireless/nxp/nxpwifi/cmdevt.c
index 2f96ebe7b47f..c018d2c1412d 100644
--- a/drivers/net/wireless/nxp/nxpwifi/cmdevt.c
+++ b/drivers/net/wireless/nxp/nxpwifi/cmdevt.c
@@ -470,6 +470,15 @@ int nxpwifi_send_cmd(struct nxpwifi_private *priv, u16 cmd_no,
 		}
 	}
 
+	/* We don't expect commands in manufacturing mode. They are cooked
+	 * in application and ready to download buffer is passed to the driver
+	 */
+	if (adapter->mfg_mode && cmd_no) {
+		nxpwifi_dbg(adapter, CMD,
+			    "Ignoring commands in manufacturing mode\n");
+		return -EPERM;
+	}
+
 	if (priv->adapter->hs_activated_manually &&
 	    cmd_no != HOST_CMD_802_11_HS_CFG_ENH) {
 		nxpwifi_cancel_hs(priv, NXPWIFI_ASYNC_CMD);
diff --git a/drivers/net/wireless/nxp/nxpwifi/init.c b/drivers/net/wireless/nxp/nxpwifi/init.c
index 6e03aac54694..c7c2f1e3f9b2 100644
--- a/drivers/net/wireless/nxp/nxpwifi/init.c
+++ b/drivers/net/wireless/nxp/nxpwifi/init.c
@@ -436,13 +436,15 @@ int nxpwifi_init_fw(struct nxpwifi_adapter *adapter)
 			return ret;
 	}
 
-	for (i = 0; i < adapter->priv_num; i++) {
-		ret = nxpwifi_sta_init_cmd(adapter->priv[i],
-					   first_sta, true);
-		if (ret)
-			return ret;
+	if (!adapter->mfg_mode) {
+		for (i = 0; i < adapter->priv_num; i++) {
+			ret = nxpwifi_sta_init_cmd(adapter->priv[i],
+						   first_sta, true);
+			if (ret)
+				return ret;
 
-		first_sta = false;
+			first_sta = false;
+		}
 	}
 	spin_lock_bh(&adapter->cmd_pending_q_lock);
 	WARN_ON(!list_empty(&adapter->cmd_pending_q));
diff --git a/drivers/net/wireless/nxp/nxpwifi/main.c b/drivers/net/wireless/nxp/nxpwifi/main.c
index 73fa00a9bc0d..7370f991b2fe 100644
--- a/drivers/net/wireless/nxp/nxpwifi/main.c
+++ b/drivers/net/wireless/nxp/nxpwifi/main.c
@@ -18,6 +18,10 @@
 
 static unsigned int debug_mask = NXPWIFI_DEFAULT_DEBUG_MASK;
 
+static bool mfg_mode;
+module_param(mfg_mode, bool, 0444);
+MODULE_PARM_DESC(mfg_mode, "manufacturing mode enable:1, disable:0");
+
 char nxpwifi_driver_version[] = "nxpwifi " VERSION " (%s) ";
 
 const u16 nxpwifi_1d_to_wmm_queue[8] = { 1, 0, 0, 1, 2, 2, 3, 3 };
@@ -43,6 +47,7 @@ static struct nxpwifi_adapter *nxpwifi_register(void *card, struct device *dev,
 	/* Save interface specific operations in adapter */
 	memmove(&adapter->if_ops, if_ops, sizeof(struct nxpwifi_if_ops));
 	adapter->debug_mask = debug_mask;
+	adapter->mfg_mode = mfg_mode;
 
 	/* card specific initialization has been deferred until now .. */
 	if (adapter->if_ops.init_if) {
@@ -601,7 +606,8 @@ static int _nxpwifi_fw_dpc(const struct firmware *firmware, void *context)
 	if (ret)
 		goto err_init_fw;
 
-	maybe_quirk_fw_disable_ds(adapter);
+	if (!adapter->mfg_mode)
+		maybe_quirk_fw_disable_ds(adapter);
 
 	if (!adapter->wiphy) {
 		ret = nxpwifi_register_cfg80211(adapter);
@@ -1414,9 +1420,11 @@ void nxpwifi_shutdown_sw(struct nxpwifi_adapter *adapter)
 	reinit_completion(adapter->fw_done);
 
 	priv = nxpwifi_get_priv(adapter, NXPWIFI_BSS_ROLE_ANY);
-	nxpwifi_deauthenticate(priv, NULL);
+	if (!adapter->mfg_mode) {
+		nxpwifi_deauthenticate(priv, NULL);
 
-	nxpwifi_init_shutdown_fw(priv, NXPWIFI_FUNC_SHUTDOWN);
+		nxpwifi_init_shutdown_fw(priv, NXPWIFI_FUNC_SHUTDOWN);
+	}
 
 	nxpwifi_uninit_sw(adapter);
 	adapter->is_up = false;
diff --git a/drivers/net/wireless/nxp/nxpwifi/main.h b/drivers/net/wireless/nxp/nxpwifi/main.h
index bb2b4c77ed91..434833242cfd 100644
--- a/drivers/net/wireless/nxp/nxpwifi/main.h
+++ b/drivers/net/wireless/nxp/nxpwifi/main.h
@@ -925,6 +925,7 @@ struct nxpwifi_adapter {
 	struct completion *fw_done; /* FW init completion */
 	bool is_up;
 	bool ext_scan;
+	bool mfg_mode;
 	u8 fw_api_ver;
 	u8 fw_hotfix_ver;
 	u8 key_api_major_ver, key_api_minor_ver;
diff --git a/drivers/net/wireless/nxp/nxpwifi/sdio.c b/drivers/net/wireless/nxp/nxpwifi/sdio.c
index bdc8834fe428..1baa7a26a9ba 100644
--- a/drivers/net/wireless/nxp/nxpwifi/sdio.c
+++ b/drivers/net/wireless/nxp/nxpwifi/sdio.c
@@ -85,6 +85,7 @@ static const struct nxpwifi_sdio_card_reg nxpwifi_reg_iw61x = {
 
 static const struct nxpwifi_sdio_device nxpwifi_sdio_iw61x = {
 	.firmware = IW61X_SDIO_FW_NAME,
+	.mfg_firmware = IW61X_SDIO_MFG_FW_NAME,
 	.reg = &nxpwifi_reg_iw61x,
 	.max_ports = 32,
 	.mp_agg_pkt_limit = 16,
@@ -151,6 +152,7 @@ nxpwifi_sdio_probe(struct sdio_func *func, const struct sdio_device_id *id)
 
 		card->firmware = data->firmware;
 		card->firmware_sdiouart = data->firmware_sdiouart;
+		card->mfg_firmware = data->mfg_firmware;
 		card->reg = data->reg;
 		card->max_ports = data->max_ports;
 		card->mp_agg_pkt_limit = data->mp_agg_pkt_limit;
@@ -390,7 +392,8 @@ nxpwifi_sdio_remove(struct sdio_func *func)
 		return;
 
 	ret = nxpwifi_sdio_read_fw_status(adapter, &firmware_stat);
-	if (!ret && firmware_stat == FIRMWARE_READY_SDIO) {
+	if (!ret && firmware_stat == FIRMWARE_READY_SDIO &&
+	    !adapter->mfg_mode) {
 		nxpwifi_deauthenticate_all(adapter);
 
 		priv = nxpwifi_get_priv(adapter, NXPWIFI_BSS_ROLE_ANY);
@@ -1672,10 +1675,18 @@ static int nxpwifi_register_dev(struct nxpwifi_adapter *adapter)
 	}
 
 	/*
-	 * Select correct firmware (sdsd or sdiouart) firmware based on the strapping
+	 * Select manufacturing firmware if mfg_mode is enabled, otherwise
+	 * select correct firmware (sdsd or sdiouart) based on the strapping
 	 * option
 	 */
-	if (card->firmware_sdiouart) {
+	if (adapter->mfg_mode) {
+		if (!card->mfg_firmware) {
+			nxpwifi_dbg(adapter, ERROR,
+				    "manufacturing firmware not supported\n");
+			return -EOPNOTSUPP;
+		}
+		firmware = card->mfg_firmware;
+	} else if (card->firmware_sdiouart) {
 		u8 val;
 
 		nxpwifi_read_reg(adapter, card->reg->host_strap_reg, &val);
diff --git a/drivers/net/wireless/nxp/nxpwifi/sdio.h b/drivers/net/wireless/nxp/nxpwifi/sdio.h
index e9881448fe2f..340c600f4563 100644
--- a/drivers/net/wireless/nxp/nxpwifi/sdio.h
+++ b/drivers/net/wireless/nxp/nxpwifi/sdio.h
@@ -11,6 +11,7 @@
 #include "main.h"
 
 #define IW61X_SDIO_FW_NAME     "nxp/sd_w61x_v1.bin.se"
+#define IW61X_SDIO_MFG_FW_NAME "nxp/sd_w61x_mfg_v1.bin.se"
 #define IW610_SDIO_FW_NAME     "nxp/sd_iw610.bin.se"
 
 #define BLOCK_MODE	1
@@ -225,6 +226,7 @@ struct sdio_mmc_card {
 	struct completion fw_done;
 	const char *firmware;
 	const char *firmware_sdiouart;
+	const char *mfg_firmware;
 	const struct nxpwifi_sdio_card_reg *reg;
 	u8 max_ports;
 	u8 mp_agg_pkt_limit;
@@ -256,6 +258,7 @@ struct sdio_mmc_card {
 struct nxpwifi_sdio_device {
 	const char *firmware;
 	const char *firmware_sdiouart;
+	const char *mfg_firmware;
 	const struct nxpwifi_sdio_card_reg *reg;
 	u8 max_ports;
 	u8 mp_agg_pkt_limit;
-- 
2.55.0

