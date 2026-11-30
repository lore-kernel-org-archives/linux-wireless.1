Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032247;
	b=YEHmzs7LT2rYBr2a2ZaoXkK1nZvDelAvODkY0drm5Iuq0DDtmZX0VNpjW4Qrj/rz+t8v
	 dygmycE0zKEKFBWikyjgYYhUT0Mhx2Eoc+tUZdxHxgs9YW9vNWIAZFrmaqnZ7NWheGykm
	 EzlKsGQMqa1lDe5qlyYg9O7g6HypHVL1HXi32I4axM9JiHyT7gE+z0iET8X8nAstUCnjs
	 opBoShBiHa6ic240uyULg2qItnsTM6LNmJX232PWGLkh2OEgeQNK7hfYSb1yZvEiA7Pe4
	 zFgv9B+ep4xn6ptO+Vw/8EON8ygKcZRIsTgaEkX+4sYGULGuLIAtU2jO45Ul0/CJ7lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NG8rlJuJiwoKlDKRmt04b/TFjQyPEf47ciX34HWvZxo=;
	b=fwDUdX/YjFlcuFFz/uZwEquxVRqC/i97Zq7WfS+9dZ6ra8L1ggPe38K8imFqNB+gLcAl
	 zB5hGJwxJgS83hslfuir2M0mVHJo4j0YxgAVYLZOUZVZ4jn8gdQ1/fT0VO2DjZ4wuSX9P
	 dV0SQvpfyk251SzM/oKr5fXldvR2aHHLDVjRq9NMdYvYo4pbpZ9ouQNkHhHT3lKa21wAZ
	 Nnz05ebmwCHb66hDHB589XhDEMR1SfZ5CrfNs/rgXZ3pUUio3/W6xgNciW8V68BnQ/nji
	 CIv7QlxUvL2PXBA3/8FL942SVstK/0zOrqBdw1127UlecO3GRs/0yrc89ydRhpzB4dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJxcjGUJ;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 526BC606A32F
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 526BC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJxcjGUJ
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so6323228f8f.0
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 01:50:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796032246; x=1796637046; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NG8rlJuJiwoKlDKRmt04b/TFjQyPEf47ciX34HWvZxo=;
        b=JJxcjGUJmSles9jMOFR2jPBSaJjoVi+2231fLXZuzmr+22QrLZVeIGom/XUfUOj2Lp
         RobjT+lbcgfBhIBUUwyPAkNHseuJ9rXFHjbCCawwG8KaykgpwanV4PtIubj0MvR1kSOf
         pEF2LdpMhYtDK0LQggeJEFSRPx0OMLJ238RUlqTvxgYyhRKwdoyZd/z9blCcZzN0P+Sx
         wFTjz6OrsI8wTjChtWODs96EZjKCE6BRfHhVsel3Fa9D5Kmn7ydokujjGd3uL1tBd3sp
         /9h6gKjkfeoLKxvs3uftv5/alUKrfq3pwZXxxa/AwqaKHQXVoK7V4Hf+Wi9Ew/DIBZz9
         1EPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032246; x=1796637046;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NG8rlJuJiwoKlDKRmt04b/TFjQyPEf47ciX34HWvZxo=;
        b=zTwv6M1UGp3K0TcL6WrL6HicVuHt1j+lpcAMQrcN04vQNqWetnpUpMtmuCRlSZ6LSz
         mI74GdoQavmobi5VPchw8tLnoeR6vkBTN1TkcnuFKSPXJjyYEnGN2lxeVVboHuwpi4BY
         C4QnKIuK3HxmRL7HLK9YZ2IcBRdERa0hPgRpEtodO2LMA+9T7WIuBKxRkDrzdlYMzSK/
         7tx1kh74NMMdoWSYTupH2/m3NK5z+pqfwBSMO5AeTMu2cVBikiepPpFVpGsgFgRibBs0
         HPGvqXNMgX0e/rNHY+b135Idgc4Sxv/tSF7QRCeBQLGTDIuT8nKBRz1+FhKjJu6JtRfj
         GQog==
X-Gm-Message-State: APuU4Z/hZVSTKovKKIh7FE6x/5sAg8Qrw7UWfSUt8IqlWxaEc7Q7Kko6
	vNtz90xG0rUSmhPV4PcB2NPS0nzAjhgswInrouiQcCkp1ikY+F3XbjCHxiKk+5oO
X-Gm-Gg: AZFdTZerwqf0/d9ueXV4gaau5efN0mp2hKMmkl6iGgIIHqZqR1zCjYt6yXxgwVnIqEN
	9nVNZHA45Is7zvDULxUzyY0duAOJU/DocCpdILZvVVC2c2bxHQ+i7aPZhMQGrhCHHczr7FUdlhD
	TtgwWeA2B6w9y8NQt1+lJxZUgaNV7bdslnUriiImmvxepFWADU4BK8Eadven2n8jDAlzjiPTT6c
	A6hlINyCH5Lp/ZAUp30Yr8/WYCvVWtzSMpgxbKOerdLQASfDq4oTUFX1fFPF0d/dqFG0ohpU6mE
	C30if2UHn2r2mfW5nOuMMMXI4bjpOCyqdyKiES3ulaODNgveADZc3L7diVNs4BM38NCR4f4JsjC
	+j2YVISkFUDLDIYUx0RYToeyKnVIZmm6/2mb8qpyGn6YbqadQbE+k24GCV6IDoPvxYYArowPpoI
	jPfoJYezCGcJ913x71utcmVAIhc1D01NlnkAZSRUC5KYB32PCd9yxc1vzjG/0oZbqaoFLFZq0dl
	h+1vlgyUhqHqsCGqS5vgd4JsRLFxY9huXp9yKM0eSDafQ0gNDYKHx8N53XDGddzvQvVUQhT6EYf
	ux50EoiIaem6/LROYMtLzKc8w6g18bIdFALN6DTirQwr4/PKqVCOaJFkdJa2cYX2z9HAoSmUnDJ
	iuKgk3UemOQ2tKoHYVJ/7hc0pg2MQa9w1/gRyDwb75gu9a7wg6wqlD1ZodDy4zCSHqXDkFLHTPG
	PDhb25tnjWTNEIJwu4vg4IQ5atzwMPz7uYnePZFMMemMOiw+XPPZNB
X-Received: by 2002:a5d:5f89:0:b0:4bb:5041:67f5 with SMTP id ffacd0b85a97d-4bb5041680bmr32583511f8f.0.1796032245563;
        Mon, 30 Nov 2026 01:50:45 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1080-8fd8-c252-0ba8.ipv6.o2.cz. [2a00:1028:8388:a84e:1080:8fd8:c252:ba8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b5f6sm59591566f8f.34.2026.11.30.01.50.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 01:50:45 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH ath-next 1/9] wifi: ath6kl: add AR6006 hw1.1 support
Date: Mon, 30 Nov 2026 10:50:34 +0100
Message-ID: <20261130095042.41330-2-pepe.schlehofer@gmail.com>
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

The AR6006 hw1.1 (version 0x31c80002, target type 6) is a USB chip,
for example the QCA6006 in the Xiaomi AIoT AC2350 router. It is close
to the AR6004 hw3.0, so most AR6004 branches apply to it as well.

Add a hw_list entry with its own host interest area at 0x00428800,
board data at 0x46e400 and a 40 MHz reference clock. The values come
from Qualcomm's ath6kl-3.5 driver. Like the AR6004 it needs no
BMI_SET_APP_START and no write to the analog PLL register.
ath6kl-3.5 skips both for the AR6004 and the AR6006.

The firmware does not use HTC credit flow control on USB. Add
ATH6KL_HW_NO_HTC_CREDIT_FLOW and set HTC_CONN_FLGS_DISABLE_CRED_FLOW_CTRL
on all service endpoints for it. The fw.ram.bin firmware (API 1)
carries no capability list, so enable 64BIT_RATES, MAP_LP_ENDPOINT
and NO_IP_CHECKSUM for it, as is done for older AR6004 firmware.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
The series ran on OpenWrt 25.12 (backports 6.18.55) on a big-endian
QCA9563 router. The firmware booted, station mode joined a WPA2
network and got a DHCP lease, and AP mode associated a WPA2 client
with unicast data both ways.

 drivers/net/wireless/ath/ath6kl/bmi.h    |  1 +
 drivers/net/wireless/ath/ath6kl/core.c   |  8 ++++
 drivers/net/wireless/ath/ath6kl/core.h   | 11 ++++++
 drivers/net/wireless/ath/ath6kl/init.c   | 50 ++++++++++++++++++++----
 drivers/net/wireless/ath/ath6kl/target.h |  8 +++-
 5 files changed, 69 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath6kl/bmi.h b/drivers/net/wireless/ath/ath6kl/bmi.h
index 397a52f26..af2f464ee 100644
--- a/drivers/net/wireless/ath/ath6kl/bmi.h
+++ b/drivers/net/wireless/ath/ath6kl/bmi.h
@@ -136,6 +136,7 @@
 #define TARGET_VERSION_SENTINAL 0xffffffff
 #define TARGET_TYPE_AR6003      3
 #define TARGET_TYPE_AR6004      5
+#define TARGET_TYPE_AR6006      6
 #define BMI_ROMPATCH_INSTALL               9
 /*
  * Semantics: Install a ROM Patch.
diff --git a/drivers/net/wireless/ath/ath6kl/core.c b/drivers/net/wireless/ath/ath6kl/core.c
index 1ed773eca..9762de89e 100644
--- a/drivers/net/wireless/ath/ath6kl/core.c
+++ b/drivers/net/wireless/ath/ath6kl/core.c
@@ -141,6 +141,14 @@ int ath6kl_core_init(struct ath6kl *ar, enum ath6kl_htc_type htc_type)
 				  ar->fw_capabilities);
 	}
 
+	/* AR6006 fw.ram.bin (API 1) carries no capability list */
+	if (ar->target_type == TARGET_TYPE_AR6006 && ar->fw_api == 1) {
+		__set_bit(ATH6KL_FW_CAPABILITY_64BIT_RATES, ar->fw_capabilities);
+		__set_bit(ATH6KL_FW_CAPABILITY_MAP_LP_ENDPOINT,
+			  ar->fw_capabilities);
+		__set_bit(ATH6KL_FW_CAPABILITY_NO_IP_CHECKSUM, ar->fw_capabilities);
+	}
+
 	/* Indicate that WMI is enabled (although not ready yet) */
 	set_bit(WMI_ENABLED, &ar->flag);
 	ar->wmi = ath6kl_wmi_init(ar);
diff --git a/drivers/net/wireless/ath/ath6kl/core.h b/drivers/net/wireless/ath/ath6kl/core.h
index a0b236eee..747ff2079 100644
--- a/drivers/net/wireless/ath/ath6kl/core.h
+++ b/drivers/net/wireless/ath/ath6kl/core.h
@@ -165,6 +165,8 @@ struct ath6kl_fw_ie {
 
 enum ath6kl_hw_flags {
 	ATH6KL_HW_SDIO_CRC_ERROR_WAR	= BIT(3),
+	/* the target does not use HTC credit flow control (USB) */
+	ATH6KL_HW_NO_HTC_CREDIT_FLOW	= BIT(4),
 };
 
 #define ATH6KL_FW_API2_FILE "fw-2.bin"
@@ -244,6 +246,13 @@ enum ath6kl_hw_flags {
 #define AR6004_HW_3_0_BOARD_DATA_FILE	      AR6004_HW_3_0_FW_DIR "/bdata.bin"
 #define AR6004_HW_3_0_DEFAULT_BOARD_DATA_FILE AR6004_HW_3_0_FW_DIR "/bdata.bin"
 
+/* AR6006 1.1 definitions */
+#define AR6006_HW_1_1_VERSION			0x31c80002
+#define AR6006_HW_1_1_FW_DIR			"ath6k/AR6006/hw1.1"
+#define AR6006_HW_1_1_FIRMWARE_FILE		"fw.ram.bin"
+#define AR6006_HW_1_1_BOARD_DATA_FILE		AR6006_HW_1_1_FW_DIR "/bdata.bin"
+#define AR6006_HW_1_1_DEFAULT_BOARD_DATA_FILE	AR6006_HW_1_1_FW_DIR "/bdata.bin"
+
 /* Per STA data, used in AP mode */
 #define STA_PS_AWAKE		BIT(0)
 #define	STA_PS_SLEEP		BIT(1)
@@ -888,6 +897,8 @@ static inline u32 ath6kl_get_hi_item_addr(struct ath6kl *ar,
 		addr = ATH6KL_AR6003_HI_START_ADDR + item_offset;
 	else if (ar->target_type == TARGET_TYPE_AR6004)
 		addr = ATH6KL_AR6004_HI_START_ADDR + item_offset;
+	else if (ar->target_type == TARGET_TYPE_AR6006)
+		addr = ATH6KL_AR6006_HI_START_ADDR + item_offset;
 
 	return addr;
 }
diff --git a/drivers/net/wireless/ath/ath6kl/init.c b/drivers/net/wireless/ath/ath6kl/init.c
index b91d96cb2..8d1a1aa8a 100644
--- a/drivers/net/wireless/ath/ath6kl/init.c
+++ b/drivers/net/wireless/ath/ath6kl/init.c
@@ -187,6 +187,27 @@ static const struct ath6kl_hw hw_list[] = {
 		.fw_board		= AR6004_HW_3_0_BOARD_DATA_FILE,
 		.fw_default_board	= AR6004_HW_3_0_DEFAULT_BOARD_DATA_FILE,
 	},
+	{
+		.id				= AR6006_HW_1_1_VERSION,
+		.name				= "ar6006 hw 1.1",
+		.dataset_patch_addr		= 0,
+		.app_load_addr			= 0x1234,
+		.board_ext_data_addr		= 0,
+		.reserved_ram_size		= 7168,
+		.board_addr			= 0x46e400,
+		.refclk_hz			= 40000000,
+		.testscript_addr		= 0,
+		.uarttx_pin			= 11,
+		.flags				= ATH6KL_HW_NO_HTC_CREDIT_FLOW,
+
+		.fw = {
+			.dir		= AR6006_HW_1_1_FW_DIR,
+			.fw		= AR6006_HW_1_1_FIRMWARE_FILE,
+		},
+
+		.fw_board		= AR6006_HW_1_1_BOARD_DATA_FILE,
+		.fw_default_board	= AR6006_HW_1_1_DEFAULT_BOARD_DATA_FILE,
+	},
 };
 
 /*
@@ -327,6 +348,9 @@ static int ath6kl_init_service_ep(struct ath6kl *ar)
 
 	memset(&connect, 0, sizeof(connect));
 
+	if (ar->hw.flags & ATH6KL_HW_NO_HTC_CREDIT_FLOW)
+		connect.conn_flags |= HTC_CONN_FLGS_DISABLE_CRED_FLOW_CTRL;
+
 	/* these fields are the same for all service endpoints */
 	connect.ep_cb.tx_comp_multi = ath6kl_tx_complete;
 	connect.ep_cb.rx = ath6kl_rx;
@@ -624,7 +648,8 @@ int ath6kl_configure_target(struct ath6kl *ar)
 
 	if ((ar->target_type == TARGET_TYPE_AR6003) ||
 	    (ar->version.target_ver == AR6004_HW_1_3_VERSION) ||
-	    (ar->version.target_ver == AR6004_HW_3_0_VERSION)) {
+	    (ar->version.target_ver == AR6004_HW_3_0_VERSION) ||
+	    (ar->version.target_ver == AR6006_HW_1_1_VERSION)) {
 		param = ar->hw.board_ext_data_addr;
 		ram_reserved_size = ar->hw.reserved_ram_size;
 
@@ -1247,6 +1272,10 @@ static int ath6kl_upload_board_file(struct ath6kl *ar)
 		board_data_size = AR6004_BOARD_DATA_SZ;
 		board_ext_data_size = AR6004_BOARD_EXT_DATA_SZ;
 		break;
+	case TARGET_TYPE_AR6006:
+		board_data_size = AR6006_BOARD_DATA_SZ;
+		board_ext_data_size = AR6006_BOARD_EXT_DATA_SZ;
+		break;
 	default:
 		WARN_ON(1);
 		return -EINVAL;
@@ -1293,7 +1322,8 @@ static int ath6kl_upload_board_file(struct ath6kl *ar)
 
 	/* record the fact that Board Data IS initialized */
 	if ((ar->version.target_ver == AR6004_HW_1_3_VERSION) ||
-	    (ar->version.target_ver == AR6004_HW_3_0_VERSION))
+	    (ar->version.target_ver == AR6004_HW_3_0_VERSION) ||
+	    (ar->version.target_ver == AR6006_HW_1_1_VERSION))
 		param = board_data_size;
 	else
 		param = 1;
@@ -1372,9 +1402,10 @@ static int ath6kl_upload_firmware(struct ath6kl *ar)
 
 	/*
 	 * Set starting address for firmware
-	 * Don't need to setup app_start override addr on AR6004
+	 * Don't need to setup app_start override addr on AR6004 and AR6006
 	 */
-	if (ar->target_type != TARGET_TYPE_AR6004) {
+	if (ar->target_type != TARGET_TYPE_AR6004 &&
+	    ar->target_type != TARGET_TYPE_AR6006) {
 		address = ar->hw.app_start_override_addr;
 		ath6kl_bmi_set_app_start(ar, address);
 	}
@@ -1431,7 +1462,8 @@ static int ath6kl_upload_testscript(struct ath6kl *ar)
 	ath6kl_bmi_write_hi32(ar, hi_ota_testscript, address);
 
 	if ((ar->version.target_ver != AR6004_HW_1_3_VERSION) &&
-	    (ar->version.target_ver != AR6004_HW_3_0_VERSION))
+	    (ar->version.target_ver != AR6004_HW_3_0_VERSION) &&
+	    (ar->version.target_ver != AR6006_HW_1_1_VERSION))
 		ath6kl_bmi_write_hi32(ar, hi_end_ram_reserve_sz, 4096);
 
 	ath6kl_bmi_write_hi32(ar, hi_test_apps_related, 1);
@@ -1445,7 +1477,8 @@ static int ath6kl_init_upload(struct ath6kl *ar)
 	int status = 0;
 
 	if (ar->target_type != TARGET_TYPE_AR6003 &&
-	    ar->target_type != TARGET_TYPE_AR6004)
+	    ar->target_type != TARGET_TYPE_AR6004 &&
+	    ar->target_type != TARGET_TYPE_AR6006)
 		return -EINVAL;
 
 	/* temporarily disable system sleep */
@@ -1477,8 +1510,9 @@ static int ath6kl_init_upload(struct ath6kl *ar)
 		   options, sleep);
 
 	/* program analog PLL register */
-	/* no need to control 40/44MHz clock on AR6004 */
-	if (ar->target_type != TARGET_TYPE_AR6004) {
+	/* no need to control 40/44MHz clock on AR6004 and AR6006 */
+	if (ar->target_type != TARGET_TYPE_AR6004 &&
+	    ar->target_type != TARGET_TYPE_AR6006) {
 		status = ath6kl_bmi_reg_write(ar, ATH6KL_ANALOG_PLL_REGISTER,
 					      0xF9104001);
 
diff --git a/drivers/net/wireless/ath/ath6kl/target.h b/drivers/net/wireless/ath/ath6kl/target.h
index d5eeeae77..83a8bf0b5 100644
--- a/drivers/net/wireless/ath/ath6kl/target.h
+++ b/drivers/net/wireless/ath/ath6kl/target.h
@@ -25,6 +25,9 @@
 #define AR6004_BOARD_DATA_SZ     6144
 #define AR6004_BOARD_EXT_DATA_SZ 0
 
+#define AR6006_BOARD_DATA_SZ     6144
+#define AR6006_BOARD_EXT_DATA_SZ 0
+
 #define RESET_CONTROL_ADDRESS		0x00004000
 #define RESET_CONTROL_COLD_RST		0x00000100
 #define RESET_CONTROL_MBOX_RST		0x00000004
@@ -143,6 +146,7 @@
  */
 #define ATH6KL_AR6003_HI_START_ADDR           0x00540600
 #define ATH6KL_AR6004_HI_START_ADDR           0x00400800
+#define ATH6KL_AR6006_HI_START_ADDR           0x00428800
 
 /*
  * These are items that the Host may need to access
@@ -332,10 +336,12 @@ struct host_interest {
 /* Convert a Target virtual address into a Target physical address */
 #define AR6003_VTOP(vaddr) ((vaddr) & 0x001fffff)
 #define AR6004_VTOP(vaddr) (vaddr)
+#define AR6006_VTOP(vaddr) (vaddr)
 
 #define TARG_VTOP(target_type, vaddr) \
 	(((target_type) == TARGET_TYPE_AR6003) ? AR6003_VTOP(vaddr) : \
-	(((target_type) == TARGET_TYPE_AR6004) ? AR6004_VTOP(vaddr) : 0))
+	(((target_type) == TARGET_TYPE_AR6004) ? AR6004_VTOP(vaddr) : \
+	(((target_type) == TARGET_TYPE_AR6006) ? AR6006_VTOP(vaddr) : 0)))
 
 #define ATH6KL_FWLOG_PAYLOAD_SIZE		1500
 
-- 
2.54.0 (Apple Git-157)

