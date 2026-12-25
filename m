Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798197233;
	b=hUNbE2UhjfCp5L6F7UWpFFyPmwX0dn6GG7UAhBeZZH6yDbej6MhqwqbHG9XrST06Xucd
	 zTUR6PtH4yjEQDw7woacOqaUaDlbAKPHy7tioLGo8SDNfHL5P4egq2hXaSm0nE4z5m0Eb
	 ntqzv0RKMIHNh1CSaCDHnQsRDuRSbv7bIC2vDgJnjlExd3C4oTp2efBqV1CuBCDkChXKW
	 DIm+8ta+eB79WdbQnlSNZHUnDTPgYgmfZ5vQf/Mb79l+cgtupjcFaPiwdXmLLp2lleC0L
	 PD56o3DctyiQa8VDIYJ05+Bn5WW2Z32kuKU6fyZTJyDr+VqcuVd7RVQX6cDlqIlf57g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798197233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Jnbujh9usKMgvhWfd+Z0x02znB41eeH2gRm4G9Vh64k=;
	b=ZRjWlfqKel5rFRCqUXWf71UT4Xp5P/W/+kh6eRSWRVMK6tc8UGdqAFkMOj2NoUXK18kr
	 qY3xD5WvvEMdppIglVqtF6URSjj9XDSJyufm0m6w3Eqr9PAOwR9S/WQ4LNoZczvQdMGWw
	 KDLznt3+rvnF8sa3IwJboiA9a49iXOUC/0J//lCYA+smsQaN8IBUCYGg4e3goWK+6gAXV
	 VeW9VRoFdxoC0Kh/CWsL76ekYZLp6c8ldgr9gyPcHdONQRAAyEiurs3fjc0B0bEQrpDTg
	 8m2AWswc1t93voX7FjMu+7Hy85NGOZjgMd5sfyPiPjWyiwzqA2m+pRt4k76Vv1W/hEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=remarkable.no;
	spf=pass smtp.mailfrom=remarkable.no;
	dkim=pass header.d=remarkable.no header.i=@remarkable.no header.a=rsa-sha256 header.s=google header.b="D43I/gHz";
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE2C606A33C
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 11:13:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBE2C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=remarkable.no
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=remarkable.no
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=remarkable.no header.i=@remarkable.no header.a=rsa-sha256 header.s=google header.b=D43I/gHz
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c59f95a796eso365139666b.1
        for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 03:13:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=remarkable.no; s=google; t=1798197228; x=1798802028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jnbujh9usKMgvhWfd+Z0x02znB41eeH2gRm4G9Vh64k=;
        b=D43I/gHzAqHfCXZwTa4XHHhPXvv4w6cjPx5GTuPayFwm+bEyUWtKWRaTO9S53MK090
         9Pz5crMpCLTc76R2d8tENLyT3YzQgPEe423zKaRCAdohz0LuaO2RBRMMH8gAwWljFn+q
         ZgN7bexA1ZlvbyGteAT69bR9I6Hy9tz4LCf+CE+nbwFVDxNkxok4OfoDs+fz9BqiJXsQ
         vEbGxx9OVhLQRc7TXdT35c2F8Xo9TNRnuK2sMO30NNR3qvyxZ46WcNKUL3E/1OOLW8yz
         exug1H9Hb2+jiP7pjzw+9LnkiKxSmDUNYFItyVpFSeEFkAl3VBPdQKX/Z1tfSkQ26kly
         76Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798197228; x=1798802028;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jnbujh9usKMgvhWfd+Z0x02znB41eeH2gRm4G9Vh64k=;
        b=kZSbUP6jD5zRSjZiM3XNIhnw2hnuo/kzb3FnwL/7XKsnwHDiULsGKc69nKSgqh59h1
         qAwIyfzz8IV18itSY8tDbHx3k09KRwZjVXcjOQGXmy8Pr+hlnh7U1TU03xZrfBXfqeXr
         preJbJp3bJxmmMEMqM+FQRMCsCEhQujwjl3NpRkSIXTMxcVsMjFPMy2/X4NTnyQpya50
         tcaNu7bRA6/hELuhi6dLlcSLNwde4MwX27orUnA+Ct3cNB61b9aMOWOqn7Cf/6YjQA4Q
         oAmq0mw4EkHkqaP0we6cv2bjEzd3Uf/iRN/tNl5UljQErepvpxIKCpS7eeaKtG1A1Qeh
         LXNQ==
X-Forwarded-Encrypted: i=1; AL+hErHDy2NC0sxKRXHi/kD7JiwG6L9k25vexX9d5uqlsPbOJyr5TjAiJ8oll/JgZDnPSWkNWoGo/I+dINpWNZzFPQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFZpxhdIdgI16Ee61uUucFGtXvDDV/OKJgAImKhQrA2NfygJrHO
	pFeYDfrsIzQH2UpPEQlD6V1HfZalF4FFYmuM4q1jm1INEyEkO2yyGxrCUIKTL98KCT1H9kNZUfg
	8V+r7yFM=
X-Gm-Gg: AZFdTZdQyctH5kt8iLBGM6aevoKVCOADj049ysq67zczRjLNihJrLxCcBK0gHyd1TFg
	/5/rmA8tOfsIATTaeE10tdPuiSt7GypWnUCFNFVQv/xCZnsN3JGcFw48Dq51SThdiSx7kzK5WHd
	RH+zchr7MmPqR9co7REYeTnZp1OMLnSWhuJI44Ndkwwq0aZ2Dg8fobmGe+PoRdZ6BWcHU15dr7F
	6zS5/hZV9+OvV9TrIi1Ot7/CGDJZHLrBVecuDRQyGXUi9+ylVXgUVjNNrKzQOj4gWUfzAtL50B3
	JGDmFduDwk7xPHOFjQliwXlu5BCym+fkmvsI5VhP/+seOxzHL4uSuOEGZ856ohwa+RlMm/c83gj
	Wdq/I0rp3+6wcBypKDahobrvBz+DPyDce1HzN2rMd85j3SNnmVrPf+bZ93tDBaFxkAwD7UxDcpA
	joiU+o6YrktFp0eu119IVVaf6/DGgetxpynf76bfMpka+5/uUNSHcP8cS2AcpwfvUuH6GvdlS0J
	kORnHRH34qvJa0pepsHFoykfZ2ZBOjZzl0XiWT2dTprEqHwkTWs3DNRG9qw+DhyEl9p1mwEFCi0
	BcI6JVtY/LTPfX/vMt7sHtYfeNwulc73t48sMeVibgrkGoFQvnyV3ZE1v/d6TDLVSq4ZRvdrjql
	qnF6kKdqRTg3Sm8TN9+NRcIB5y/m1Y18GVSBGbVxJZPY=
X-Received: by 2002:a17:907:1ca4:b0:c54:9fc0:dfc9 with SMTP id a640c23a62f3a-c59ea80262fmr816937966b.13.1798197228144;
        Fri, 25 Dec 2026 03:13:48 -0800 (PST)
Received: from viktor-ThinkPad-P1-Gen-6.home ([2a01:799:c11:700:fae3:bc5e:7a6:396])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3368sm528070066b.38.2026.12.25.03.13.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 03:13:47 -0800 (PST)
From: Viktor Korsnes <viktor.korsnes@remarkable.no>
To: jeff.chen_1@nxp.com,
	johannes@sipsolutions.net
Cc: francesco@dolcini.it,
	linux-wireless@vger.kernel.org,
	Viktor Korsnes <viktor.korsnes@remarkable.no>
Subject: [PATCH wireless-next v2] wifi: nxpwifi: add manufacturing mode support
Date: Fri, 25 Dec 2026 12:13:32 +0100
Message-ID: <20261225111332.118971-1-viktor.korsnes@remarkable.no>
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

Add NL80211_CMD_TESTMODE commands, NXPWIFI_TM_CMD_MFG_START and
NXPWIFI_TM_CMD_MFG_STOP, to switch IW61x devices between normal and
manufacturing firmware at runtime, for RF and regulatory testing with
NXP's labtool. nxpwifi does not use module parameters, so the mode is
selected through testmode like ath10k's UTF_START instead.

Each command records the requested mode and triggers a card reset.
nxpwifi_reinit_sw() then applies the mode and the SDIO driver
re-selects the firmware image (nxp/sd_w61x_mfg_v1.bin.se for
manufacturing mode). Cards without manufacturing firmware keep using
the normal image.

While in manufacturing mode:
- Skip standard operational initialization and shutdown (STA init,
  MAC/BSS setup, SNMP MIB queries, deep sleep quirks and the shutdown
  commands).
- Reject standard driver-generated host commands in nxpwifi_send_cmd()
  with -EPERM. Only raw manufacturing commands (cmd_no == 0) passed
  from userspace via NL80211_CMD_TESTMODE are allowed.

Signed-off-by: Viktor Korsnes <viktor.korsnes@remarkable.no>
---
Changes in v2:
- Drop the mfg_mode module parameter, as requested by Jeff. Manufacturing
  mode is now entered and left at runtime with the new
  NXPWIFI_TM_CMD_MFG_START and NXPWIFI_TM_CMD_MFG_STOP testmode commands,
  which request a card reset so that the matching firmware is loaded.
- Re-select the SDIO firmware on reinit, as the mode can change across a
  reset.

This depends on the SDIO reset fixes ("fix SDIO card reset deadlock" and
"avoid stale SDIO work bits") from Jeff [1], and on "reset SDIO multi-port
state on device reinit" [2].

Tested on an i.MX8MM board with an NXP IW611 (SDIO) module using
manufacturing firmware nxp/sd_w61x_mfg_v1.bin.se (FW 18.80.8.52, Mfg
2.0.0.63) with NXP's labtool through a userspace shim [3]. The shim sends
MFG_START before the first host command and MFG_STOP on exit. Verified
the normal -> manufacturing -> normal round trip.

[1] https://lore.kernel.org/linux-wireless/20261221114811.42407-1-jeff.chen_1@oss.nxp.com/
[2] https://lore.kernel.org/linux-wireless/20261222153021.290374-1-viktor.korsnes@remarkable.no/
[3] https://github.com/vkn-rm/labtool-nxpwifi-shim

 drivers/net/wireless/nxp/nxpwifi/cfg80211.c | 69 +++++++++++++++------
 drivers/net/wireless/nxp/nxpwifi/cmdevt.c   |  9 +++
 drivers/net/wireless/nxp/nxpwifi/init.c     | 20 +++---
 drivers/net/wireless/nxp/nxpwifi/main.c     | 10 ++-
 drivers/net/wireless/nxp/nxpwifi/main.h     |  2 +
 drivers/net/wireless/nxp/nxpwifi/sdio.c     | 38 ++++++++----
 drivers/net/wireless/nxp/nxpwifi/sdio.h     |  3 +
 7 files changed, 108 insertions(+), 43 deletions(-)

diff --git a/drivers/net/wireless/nxp/nxpwifi/cfg80211.c b/drivers/net/wireless/nxp/nxpwifi/cfg80211.c
index 73a077198654..c2f82cf10645 100644
--- a/drivers/net/wireless/nxp/nxpwifi/cfg80211.c
+++ b/drivers/net/wireless/nxp/nxpwifi/cfg80211.c
@@ -5,6 +5,8 @@
  * Copyright 2011-2024 NXP
  */
 
+#include <linux/string_choices.h>
+
 #include "cfg80211.h"
 #include "main.h"
 #include "cmdevt.h"
@@ -2758,21 +2760,23 @@ struct wireless_dev *nxpwifi_add_virtual_intf(struct wiphy *wiphy,
 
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
@@ -3549,9 +3553,28 @@ static const struct nla_policy nxpwifi_tm_policy[NXPWIFI_TM_ATTR_MAX + 1] = {
 };
 
 enum nxpwifi_tm_command {
-	NXPWIFI_TM_CMD_HOSTCMD	= 0,
+	NXPWIFI_TM_CMD_HOSTCMD		= 0,
+	NXPWIFI_TM_CMD_MFG_START	= 1,
+	NXPWIFI_TM_CMD_MFG_STOP		= 2,
 };
 
+static int nxpwifi_tm_cmd_mfg(struct nxpwifi_adapter *adapter, bool enable)
+{
+	if (adapter->mfg_mode == enable && adapter->mfg_mode_req == enable) {
+		nxpwifi_dbg(adapter, INFO, "MFG mode is already %s\n",
+			    str_enabled_disabled(enable));
+		return 0;
+	}
+
+	if (!adapter->if_ops.card_reset)
+		return -EOPNOTSUPP;
+
+	adapter->mfg_mode_req = enable;
+	adapter->if_ops.card_reset(adapter);
+
+	return 0;
+}
+
 static int nxpwifi_tm_cmd(struct wiphy *wiphy, struct wireless_dev *wdev,
 			  void *data, int len)
 {
@@ -3608,6 +3631,10 @@ static int nxpwifi_tm_cmd(struct wiphy *wiphy, struct wireless_dev *wdev,
 		err = cfg80211_testmode_reply(skb);
 		kfree(hostcmd);
 		return err;
+	case NXPWIFI_TM_CMD_MFG_START:
+		return nxpwifi_tm_cmd_mfg(priv->adapter, true);
+	case NXPWIFI_TM_CMD_MFG_STOP:
+		return nxpwifi_tm_cmd_mfg(priv->adapter, false);
 	default:
 		return -EOPNOTSUPP;
 	}
@@ -4284,14 +4311,16 @@ int nxpwifi_register_cfg80211(struct nxpwifi_adapter *adapter)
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
index c8967fa1cff3..315cac46fdfb 100644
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
index 23f3b6faad78..85b2aff57edd 100644
--- a/drivers/net/wireless/nxp/nxpwifi/init.c
+++ b/drivers/net/wireless/nxp/nxpwifi/init.c
@@ -437,17 +437,19 @@ int nxpwifi_init_fw(struct nxpwifi_adapter *adapter)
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
+		spin_lock_bh(&adapter->cmd_pending_q_lock);
+		WARN_ON(!list_empty(&adapter->cmd_pending_q));
+		spin_unlock_bh(&adapter->cmd_pending_q_lock);
 	}
-	spin_lock_bh(&adapter->cmd_pending_q_lock);
-	WARN_ON(!list_empty(&adapter->cmd_pending_q));
-	spin_unlock_bh(&adapter->cmd_pending_q_lock);
 	adapter->hw_status = NXPWIFI_HW_STATUS_READY;
 
 	return 0;
diff --git a/drivers/net/wireless/nxp/nxpwifi/main.c b/drivers/net/wireless/nxp/nxpwifi/main.c
index 73fa00a9bc0d..e6fcf191eedf 100644
--- a/drivers/net/wireless/nxp/nxpwifi/main.c
+++ b/drivers/net/wireless/nxp/nxpwifi/main.c
@@ -601,7 +601,8 @@ static int _nxpwifi_fw_dpc(const struct firmware *firmware, void *context)
 	if (ret)
 		goto err_init_fw;
 
-	maybe_quirk_fw_disable_ds(adapter);
+	if (!adapter->mfg_mode)
+		maybe_quirk_fw_disable_ds(adapter);
 
 	if (!adapter->wiphy) {
 		ret = nxpwifi_register_cfg80211(adapter);
@@ -1414,9 +1415,11 @@ void nxpwifi_shutdown_sw(struct nxpwifi_adapter *adapter)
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
@@ -1429,6 +1432,7 @@ nxpwifi_reinit_sw(struct nxpwifi_adapter *adapter)
 {
 	int ret = 0;
 
+	adapter->mfg_mode = adapter->mfg_mode_req;
 	nxpwifi_init_lock_list(adapter);
 	if (adapter->if_ops.up_dev)
 		adapter->if_ops.up_dev(adapter);
diff --git a/drivers/net/wireless/nxp/nxpwifi/main.h b/drivers/net/wireless/nxp/nxpwifi/main.h
index db215d87c90a..dbe5b6395d7e 100644
--- a/drivers/net/wireless/nxp/nxpwifi/main.h
+++ b/drivers/net/wireless/nxp/nxpwifi/main.h
@@ -925,6 +925,8 @@ struct nxpwifi_adapter {
 	struct completion *fw_done; /* FW init completion */
 	bool is_up;
 	bool ext_scan;
+	bool mfg_mode;
+	bool mfg_mode_req;
 	u8 fw_api_ver;
 	u8 fw_hotfix_ver;
 	u8 key_api_major_ver, key_api_minor_ver;
diff --git a/drivers/net/wireless/nxp/nxpwifi/sdio.c b/drivers/net/wireless/nxp/nxpwifi/sdio.c
index 9d84c2be8767..2892df617199 100644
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
@@ -393,7 +395,8 @@ nxpwifi_sdio_remove(struct sdio_func *func)
 		return;
 
 	ret = nxpwifi_sdio_read_fw_status(adapter, &firmware_stat);
-	if (!ret && firmware_stat == FIRMWARE_READY_SDIO) {
+	if (!ret && firmware_stat == FIRMWARE_READY_SDIO &&
+	    !adapter->mfg_mode) {
 		nxpwifi_deauthenticate_all(adapter);
 
 		priv = nxpwifi_get_priv(adapter, NXPWIFI_BSS_ROLE_ANY);
@@ -1665,12 +1668,28 @@ nxpwifi_unregister_dev(struct nxpwifi_adapter *adapter)
 	}
 }
 
+static void nxpwifi_sdio_select_fw(struct nxpwifi_adapter *adapter)
+{
+	struct sdio_mmc_card *card = adapter->card;
+	const char *firmware = card->firmware;
+	u8 value;
+
+	if (adapter->mfg_mode && card->mfg_firmware) {
+		firmware = card->mfg_firmware;
+	} else if (card->firmware_sdiouart) {
+		nxpwifi_read_reg(adapter, card->reg->host_strap_reg, &value);
+		if ((value & card->reg->host_strap_mask) == card->reg->host_strap_value)
+			firmware = card->firmware_sdiouart;
+	}
+
+	strscpy(adapter->fw_name, firmware, sizeof(adapter->fw_name));
+}
+
 static int nxpwifi_register_dev(struct nxpwifi_adapter *adapter)
 {
 	int ret;
 	struct sdio_mmc_card *card = adapter->card;
 	struct sdio_func *func = card->func;
-	const char *firmware = card->firmware;
 
 	/* save adapter pointer in card */
 	card->adapter = adapter;
@@ -1687,17 +1706,11 @@ static int nxpwifi_register_dev(struct nxpwifi_adapter *adapter)
 	}
 
 	/*
-	 * Select correct firmware (sdsd or sdiouart) firmware based on the strapping
+	 * Select manufacturing firmware if mfg_mode is enabled, otherwise
+	 * select correct firmware (sdsd or sdiouart) based on the strapping
 	 * option
 	 */
-	if (card->firmware_sdiouart) {
-		u8 val;
-
-		nxpwifi_read_reg(adapter, card->reg->host_strap_reg, &val);
-		if ((val & card->reg->host_strap_mask) == card->reg->host_strap_value)
-			firmware = card->firmware_sdiouart;
-	}
-	strscpy(adapter->fw_name, firmware, sizeof(adapter->fw_name));
+	nxpwifi_sdio_select_fw(adapter);
 
 	if (card->fw_dump_enh) {
 		adapter->mem_type_mapping_tbl = generic_mem_type_map;
@@ -2304,6 +2317,9 @@ static void nxpwifi_sdio_up_dev(struct nxpwifi_adapter *adapter)
 	 */
 	adapter->tx_buf_size = card->tx_buf_size;
 
+	/* Re-select firmware in case mfg_mode changed */
+	nxpwifi_sdio_select_fw(adapter);
+
 	/*
 	 * Read the host_int_status_reg for ACK the first interrupt got
 	 * from the bootloader. If we don't do this we get a interrupt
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

