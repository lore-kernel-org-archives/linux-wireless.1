Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032251;
	b=tSe86vQOJ8lyqNt1L2wAFDM69WP6mU166Jpt+xSgebz2pXmDd0oiryttjtbaR5dmWg74
	 s9kf7OQTM8Op1eyq5m73Tajc7RM0o1Vv6ddMsFsaYiDQn9fmrlthxwrl7iHHPTfOz5QyZ
	 HYqsBCMxzb5MaZgFERQOHq3LEaSmTH3vY7kdO58mpi3qJD4xtkRnvqOHCPKI2QI98+kBy
	 2yUQ3BkVTmshzw7maSND/cf48OtGPsk6qdbWNkyCHY1IzIEd1ruBjw8J9kq+q1lGWVrZl
	 N0T63BIkGgUY0mpDRQbp6BgeQQzsVHndqxLg43jLyeraoVj+KmXL2FEd3NwdwRSv2uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pvFdOc6cYmZWjNT4K6BXCAXKJuWK2Y6lI0Iz4iAGipA=;
	b=0jZB//Lzrcjgp7fDmm2vLRBp26lMas5Zg2tiK3g6UBnqjbRGeFb6gDBYOhTxBO68hlHw
	 SiaqjviqkB/BAX6E11xBhGiAZwBRIYVp/jUZMSzJIqtG7nStISUg2QMt4+ga6xiIsh+eD
	 43wcJlnMocssmu5yMQ/YK+a08/Dn9cO6Jei6kICnE8YrtJLmVKxVrVvAuKwaNZ7gUJTug
	 hVXHjMVmA7F3gmNzXsJhHD0Rf3Wx4Rz1MZQ7dUtfpjEvlpBgawKJiGOf7lGDXM9nVL4kF
	 H4OLGZMHanzHFuVt2BKIMPEf5Z46yKK9em2AjJ59kNksR+bHgj3VkrGhuYfDhGwUPHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zai0QAh8;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30051606A330
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30051606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zai0QAh8
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so9313522f8f.0
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 01:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796032249; x=1796637049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pvFdOc6cYmZWjNT4K6BXCAXKJuWK2Y6lI0Iz4iAGipA=;
        b=Zai0QAh8nwp0Rtthi6AvVDcHxNuMbuO4pEYtoBs4cQs6dyGdPWXjm4Lpee+kUX6DYd
         UhEyw2r0ax2t3T8ZA1eyfyxmiMU65BCZsCfHy8VmhnztCU8DMMIKFkZa7DCyFIelYSYD
         SfVm3jaust5FlKJXYMNqGIsD8lhjsZzQ4kj9QOPe6LJFvxEuGLVK7+SsStt8wEhOGnWx
         0ih4Bmn2RftxY/5ZRtSnHXegCMySS+dEZNFykCVB2e8kHFU4LgWhnoTBSPnas+XqgLRG
         +KAlblxM7yyW5YtV/G6BToyBk9lzyuRRma1dO//ikJjdypHZh03QPz7o2GSQolNF+RWK
         9LHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032249; x=1796637049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pvFdOc6cYmZWjNT4K6BXCAXKJuWK2Y6lI0Iz4iAGipA=;
        b=IiEFcOOspt1G/PtAz92Y0uU3m5lg2pHwOzwiZ1nmZtB7in4i1AvCZqg/CYLrL35pFq
         2woyMx0O97u52ptgGCO7Z6Jyjol60KkrqYeUgade2c7wKnuqJrOOn+6pjFtojVoumBjw
         bI6lNdeE/cFLMWJmdIHKgXM56vwoymEH4DdFBpUp9Bxqx1HTfBGJtVzTuvICSZuPoVRY
         M3vCRctTd8q2euFhViI4OE+hC5uTJrRY5uTzi31JQKCVJFDE4X64i4shC52IxAQZsnFL
         +/gLNpmlguma6sr1HBqzNfXh2t/+U3xSqVi8i1PfvlohsaQaYa+9M2VPzNmwNJYS7j3P
         MhxA==
X-Gm-Message-State: APuU4Z83UIKiqZyV8RdBdJE1J4jWQzkZjzMgHg0F0fZX6CmL53ZSXAMe
	SovO2KAWtNEuNbZM2IZLUPRwTjB/pJ3E2ED6r1PnbAW+/sWY73oXk66izg09R9gD
X-Gm-Gg: AZFdTZe2s1jWdgdDaxtUXHhB5/1PG6i3cfj7d1GQrxiD+0Sm1ErqodqstY2xQyAFaKd
	waNhjvMSwWrEkTrA3gsrHb5DpMakx3+PjgVuCLKJscamAdsukVkbNaxfX0CxQajXvVgOSd/paqM
	vLmrFJiedTJadzry3Pm8FcNPdyVOop6c+wSKYyLECs8/d9T+8p5TvlTbKd0pxvC7zOMs5vjk+45
	L6SzS2pDgWiYRFkWAT/hRZ5cJr1pjdtdKcMOMxExTtCFFjGThTBte3O7pr/8RCohsICzg7Bu9Rw
	ek4q93aRUWNEAIuDZ/UnhBePIKbzXAgITz9HPPDD85+ELPAf6maw+a8hItGzitjb8MiNwL92rPM
	BPF9onKmVfmLnTm3or1cO1I3MhhIziNFXQ0ax+Pyt/ukiZ16apHYRsbKD7eP+GnXS8vvBQrAesg
	LS4SvcEyr9d6Wy0a8rMIVxFQ2mVCaNZ0iKmsPsdKY71hbHuSsotyf+5QAEUpaux4/OuqRWkq1zV
	DyLonLEB7G15dqScDZ8A4twVt4mhc2VSKpNpWoSSJEYISLrKIUjFhWnp0czNsnikf4BrrBy1mxm
	1raV8sATTsaQ9vhvHYzthChvKQI8LToMQMKdxiIMzEPaxKIcbzjf9MZlFC+hlgXmOk5Mb0auQTA
	tv78I+ZvTz1YEP01HwMzXgsCjWsMfNn31iRPmD1Yu5Usp36rvEJebG/WDBwz2psZRbp05U1+fD2
	oGkQNk40aqCChPZC0n9ZC4x3wOMVOSgjsGN0q55r7fYyD29LduxOOB
X-Received: by 2002:a05:6000:1861:b0:48d:f99d:a0d3 with SMTP id ffacd0b85a97d-4abb8f8bfaamr69085320f8f.46.1796032249489;
        Mon, 30 Nov 2026 01:50:49 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1080-8fd8-c252-0ba8.ipv6.o2.cz. [2a00:1028:8388:a84e:1080:8fd8:c252:ba8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b5f6sm59591566f8f.34.2026.11.30.01.50.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 01:50:49 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH ath-next 6/9] wifi: ath6kl: take the AR6006 MAC address from DT
Date: Mon, 30 Nov 2026 10:50:39 +0100
Message-ID: <20261130095042.41330-7-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130095042.41330-1-pepe.schlehofer@gmail.com>
References: <20261130095042.41330-1-pepe.schlehofer@gmail.com>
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

The AR6006 board data carries a default MAC address. On the Xiaomi
AIoT AC2350 it is the Atheros default 00:03:7f:20:01:42, so the real
address has to come from the board. Qualcomm's ath6kl-3.5 driver takes
it from a module parameter and writes it into the board data.

Read the address once at probe with of_get_mac_address() from the node
of the USB device, so mac-address, local-mac-address and nvmem cells
work. This happens before any firmware is loaded, so a deferred probe
frees everything on the existing error path. A missing node or
property is not an error, and neither is a kernel without nvmem
support. Other errors are logged and the board data default stays.

Write the address into the board data before the upload, also on
resume and recovery. The MAC sits at offset 8. The checksum at offset
4 is the inverted XOR of all little-endian 16-bit words of the
uploaded board data. Also set the option that keeps the firmware from
taking the MAC from OTP, as the vendor driver does.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
On the router the address came from local-mac-address in one run and
from an nvmem cell in another, both added at runtime to the node of
the USB port, and the firmware used it. With nvmem-cells pointing at a
node that is no nvmem provider, the probe was deferred and left no
netdev. After the node got local-mac-address again, reloading the
driver probed the chip without a reset in between and booted the
firmware. Resume and recovery did not run.

 drivers/net/wireless/ath/ath6kl/core.c |  5 ++
 drivers/net/wireless/ath/ath6kl/core.h |  4 ++
 drivers/net/wireless/ath/ath6kl/init.c | 77 ++++++++++++++++++++++++++
 drivers/net/wireless/ath/ath6kl/usb.c  |  3 +-
 4 files changed, 88 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath6kl/core.c b/drivers/net/wireless/ath/ath6kl/core.c
index 9762de89e..792a8b1f8 100644
--- a/drivers/net/wireless/ath/ath6kl/core.c
+++ b/drivers/net/wireless/ath/ath6kl/core.c
@@ -110,6 +110,11 @@ int ath6kl_core_init(struct ath6kl *ar, enum ath6kl_htc_type htc_type)
 	if (ret)
 		goto err_power_off;
 
+	/* before any firmware is loaded, so a deferred probe leaks nothing */
+	ret = ath6kl_init_read_dt_mac(ar);
+	if (ret)
+		goto err_power_off;
+
 	ar->htc_target = ath6kl_htc_create(ar);
 
 	if (!ar->htc_target) {
diff --git a/drivers/net/wireless/ath/ath6kl/core.h b/drivers/net/wireless/ath/ath6kl/core.h
index da85c8dfb..d9b12dacc 100644
--- a/drivers/net/wireless/ath/ath6kl/core.h
+++ b/drivers/net/wireless/ath/ath6kl/core.h
@@ -716,6 +716,9 @@ struct ath6kl {
 	struct ieee80211_channel channels_2ghz[ATH6KL_NUM_2GHZ_CHANNELS];
 	struct ieee80211_channel channels_5ghz[ATH6KL_NUM_5GHZ_CHANNELS];
 
+	/* AR6006: MAC address from the device tree, zero if there is none */
+	u8 dt_mac[ETH_ALEN];
+
 	enum ath6kl_state state;
 	unsigned int testmode;
 
@@ -992,6 +995,7 @@ void ath6kl_cfg80211_vif_stop(struct ath6kl_vif *vif, bool wmi_ready);
 int ath6kl_init_hw_start(struct ath6kl *ar);
 int ath6kl_init_hw_stop(struct ath6kl *ar);
 int ath6kl_init_fetch_firmwares(struct ath6kl *ar);
+int ath6kl_init_read_dt_mac(struct ath6kl *ar);
 int ath6kl_init_hw_params(struct ath6kl *ar);
 
 void ath6kl_check_wow_status(struct ath6kl *ar);
diff --git a/drivers/net/wireless/ath/ath6kl/init.c b/drivers/net/wireless/ath/ath6kl/init.c
index 745c49fcd..405df673b 100644
--- a/drivers/net/wireless/ath/ath6kl/init.c
+++ b/drivers/net/wireless/ath/ath6kl/init.c
@@ -22,8 +22,10 @@
 #include <linux/errno.h>
 #include <linux/export.h>
 #include <linux/of.h>
+#include <linux/of_net.h>
 #include <linux/mmc/sdio_func.h>
 #include <linux/vmalloc.h>
+#include <linux/unaligned.h>
 
 #include "core.h"
 #include "cfg80211.h"
@@ -1223,6 +1225,77 @@ int ath6kl_init_fetch_firmwares(struct ath6kl *ar)
 	return 0;
 }
 
+/*
+ * The AR6006 board data carries a default MAC address, the Atheros default
+ * on some boards. A board can give the real one in the device tree
+ * (mac-address, local-mac-address or an nvmem cell). Read it once at probe.
+ */
+int ath6kl_init_read_dt_mac(struct ath6kl *ar)
+{
+	int ret;
+
+	if (ar->target_type != TARGET_TYPE_AR6006)
+		return 0;
+
+	ret = of_get_mac_address(ar->dev->of_node, ar->dt_mac);
+	if (!ret)
+		return 0;
+
+	eth_zero_addr(ar->dt_mac);
+
+	if (ret == -EPROBE_DEFER)
+		return ret;
+
+	if (ret != -ENODEV && ret != -ENOENT && ret != -EOPNOTSUPP)
+		ath6kl_warn("failed to read the MAC address from DT: %d\n", ret);
+
+	return 0;
+}
+
+#define AR6006_BOARD_DATA_CSUM_OFFSET		4
+#define AR6006_BOARD_DATA_MAC_OFFSET		8
+#define AR6006_HI_OPTION_DISABLE_MAC_OTP	BIT(6)
+
+/*
+ * Put the MAC address from the device tree into the AR6006 board data. The
+ * MAC sits at offset 8. The checksum at offset 4 is the inverted XOR of all
+ * little-endian 16-bit words of the uploaded board data, taken with the
+ * checksum field zeroed.
+ */
+static int ath6kl_ar6006_set_board_mac(struct ath6kl *ar, u32 board_data_size)
+{
+	u16 sum = 0;
+	u32 param;
+	u32 i;
+	int ret;
+
+	if (ar->target_type != TARGET_TYPE_AR6006 ||
+	    !is_valid_ether_addr(ar->dt_mac))
+		return 0;
+
+	put_unaligned_le16(0, &ar->fw_board[AR6006_BOARD_DATA_CSUM_OFFSET]);
+	memcpy(&ar->fw_board[AR6006_BOARD_DATA_MAC_OFFSET], ar->dt_mac,
+	       ETH_ALEN);
+
+	for (i = 0; i + 1 < board_data_size; i += 2)
+		sum ^= get_unaligned_le16(&ar->fw_board[i]);
+
+	put_unaligned_le16(~sum, &ar->fw_board[AR6006_BOARD_DATA_CSUM_OFFSET]);
+
+	/* keep the firmware from taking the MAC from OTP instead */
+	ret = ath6kl_bmi_read_hi32(ar, hi_option_flag2, &param);
+	if (ret)
+		return ret;
+
+	param |= AR6006_HI_OPTION_DISABLE_MAC_OTP;
+	ret = ath6kl_bmi_write_hi32(ar, hi_option_flag2, param);
+	if (ret)
+		return ret;
+
+	ath6kl_dbg(ATH6KL_DBG_BOOT, "board data MAC set to %pM\n", ar->dt_mac);
+	return 0;
+}
+
 static int ath6kl_upload_board_file(struct ath6kl *ar)
 {
 	u32 board_address, board_ext_address, param;
@@ -1310,6 +1383,10 @@ static int ath6kl_upload_board_file(struct ath6kl *ar)
 		return ret;
 	}
 
+	ret = ath6kl_ar6006_set_board_mac(ar, board_data_size);
+	if (ret)
+		return ret;
+
 	ath6kl_dbg(ATH6KL_DBG_BOOT, "writing board file to 0x%x (%d B)\n",
 		   board_address, board_data_size);
 
diff --git a/drivers/net/wireless/ath/ath6kl/usb.c b/drivers/net/wireless/ath/ath6kl/usb.c
index 945984c3d..2f08dba57 100644
--- a/drivers/net/wireless/ath/ath6kl/usb.c
+++ b/drivers/net/wireless/ath/ath6kl/usb.c
@@ -1161,7 +1161,8 @@ static int ath6kl_usb_probe(struct usb_interface *interface,
 
 	ret = ath6kl_core_init(ar, ATH6KL_HTC_TYPE_PIPE);
 	if (ret) {
-		ath6kl_err("Failed to init ath6kl core: %d\n", ret);
+		dev_err_probe(&interface->dev, ret,
+			      "Failed to init ath6kl core\n");
 		goto err_core_free;
 	}
 
-- 
2.54.0 (Apple Git-157)

