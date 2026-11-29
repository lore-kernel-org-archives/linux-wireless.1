Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795967235;
	b=PO8pqkt2HMPbCF9eEz68CuGAqnDt5ZGCMJqes9dgVvkTfUZ/49QZS2wkmt+l8g3vbBhD
	 rxFimhaTqh+chGIwEFMiSIe9eN9U3VHMghIEiq6T0W4Lk8yN50qijwtyMJesVhMdx2L4Z
	 CvkrvY4IKOKH6iL13+D1JJ3gwS4/yEWoSPCIACwoP+O1eH8mriteoLOiJnlcuMr6rYAOu
	 t5ddBQNsnpfI1pfLTbElQeP1szp/u/6/oqK3f4p/Oz1L/Bu/IT943igDulW0AoKDiDsd9
	 VT6f4vSV9UNLDRwk9GNmKS2Hyc5ZmTBle7UE5TxErHnTtko9GLyY+5RU4rmN8saAimg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795967235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r+Y5gcSJT751xumyNaFt+MAGHV1+NY5NBYzUzo2nkmA=;
	b=A+adlLMPOd8TEBOt7rSHw1XTxY7g7V4651xSI46fZWIHCP+/zz7ccFcsJvHdwiwn7TFf
	 8RD0EBYl5z09Rse2rHSMd891NPYBefRAxmwztHMn0HZM2zKUc9ggRau1Az+4ZPsY1XC6S
	 BrDRBTf/n7/oR3Y5SDSmDctEPilU0Pb98k347SDVWFHlPrKZAgTmRWMrmrmLmikI5Hrt4
	 BapREtkQ6hIBMG1yw55gDRZrhL7SBEVDYrrj/BgbDptcKXQnPId96AcsKpxEhpSmc4M4i
	 6p0rI9Xgqi2kiP5y2Q2obB01odryjmB7UCv3w4uJpF9gYhHYBH6lPbKZz+4LJ0SaGLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dFGZLndu;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D0A606A325
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 15:47:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4D0A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dFGZLndu
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb606491faso50121895e9.3
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 07:47:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795967233; x=1796572033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r+Y5gcSJT751xumyNaFt+MAGHV1+NY5NBYzUzo2nkmA=;
        b=dFGZLndueIbQ4v9P7Bj2aGYB/CVZucQManSSv4JJyRf/srNkTmZxEYQDBA7clAh7QU
         JidPfJmnzaYfguJWFQxES5jnxVUWdAFXvAiCQvLSyylW4OsTlIxZBm1Piq9DxzA1Oi0b
         rkyTWq8Kbklqrf9fppsc2vnsWOVZUkUSVB6xvpPmoRAfHLiRxqRNRrF6YjSrS5IWraua
         DiaVly30ByopkT42SNkDl8MqvBrRWdFu+XIs+7/p6V/ocgmc4LwTXSXW1MgrzfW0etXX
         BirQOgXrhc95nH3uySzoa9+J4+jGdLIsvzjRBI0Lk/tnQvyg+Vybv/VKyK4np3LQrEVB
         KsUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795967233; x=1796572033;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r+Y5gcSJT751xumyNaFt+MAGHV1+NY5NBYzUzo2nkmA=;
        b=GJKvNR8u9Ph8pJR5Y0qOfB8CKjt9N1fVazGaOoQ1T68vILwnkY+8L3naXn6MSY5YmC
         IEr6StLL/61zWuwzhyTABy/rXVX7KAf8Gw53NwG+KBSljNF27tsC4xpT9TurQEGzCJfr
         6v0A+64m/8ghfjgYNnGw3/T1Y7nHMltyKi2shSJ7khDf/Qu4T2KMUrlILw41hQ5B/qot
         76RSZ+wyC9OZIswGKZZyYnRhxK3tOF2Br9B9veQoX8KCSbPR6GfBPpRYKgBiuqm+UEF7
         AsKBYP3wHAwI76gEvvwEvph4OsiShNHk+vl3sK3b5e4cEp78zRSwt5tutp4MVMi4UKxA
         cyhg==
X-Gm-Message-State: APuU4Z+wlaFFjbImumoHHX1gXitYaDJYnOTSNZyJjhKr8kUdOtA1BgEx
	iJh9OwSjiuznBUVLwA/AEPfAsnxSWVjbEttlTEGTlIpYwOxDXg9FjUHp7MyQau9F
X-Gm-Gg: AZFdTZe2QiQtnlY8J9wJ78VaCnTYS4g/QpsxivjaW1CG/vVx0QxVuUSCCaEbIzYxD3X
	37C/f/KC4bMJ5bWVFGCyAO1uBClP1auQ2EleKowQ2Or/EDz6o+qjsFD4qIM2c3imlNmXCTFb4TE
	YmwJc9alwnRGoXaC01xS5Vg/0DArpg+Z89+3SdYC3n/NvIDNVpULVF1LnaN4ocr8kaszyVTWER9
	iCeEjcM4Ozr4gzOIxaYB9DFSPtkU/8ZZLgoIijEf2lpo2WpJeplUZDRrABc/EoQlAxkSI9pswhQ
	vVVcM0CU4jK39SPvh4ekVbEH1dPnt4xVijI/pXis+qwF4VxO6WM7Gn31l2+7leLr/EXo9nHPblE
	O578eSXE8K/FgqBuvqNiMri6vMKA8uh2jk9jyhRa/138Ge723vSc82sA9Zyl/tsZaj1kU0cXaMu
	UFf08X3QBqidBvdG2sKUzp07XaJW1u/aXCwgZetlS2HSOcxRuKgyiszmJR1/JsFF2t3oWc5j8Ng
	UhsGnUZqyppiuJKBjVEp/3D9XgoyjUhGtlAjDvYmbr/0gdUnO1NZxacZ58mGDMa6Z1QxlFJNLRT
	l0LeU6TcbVAXMrAqVdc+ntnxosW8zhOcCu+wn14Yn6YjDcziQ1vorjcV4TKjDFncrGtCUw9P05W
	75wsrdb2l4z0M2H7Imh8bczBN/bdG0P6zCKE0QV96BzOmaA3ND9FP73mj7suquq8uzUgofzbsxy
	bhnOc21dWhCnnPSReNY2LfQeF0NJZCc7BI8dPPVSPepUm/OdDpBfhI942Kl2iUlINfFtEdUTbM/
	Q==
X-Received: by 2002:a05:600c:4e0d:b0:4a5:e6fd:65e5 with SMTP id 5b1f17b1804b1-4bb88922a67mr588297055e9.31.1795967232983;
        Sun, 29 Nov 2026 07:47:12 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1080-8fd8-c252-0ba8.ipv6.o2.cz. [2a00:1028:8388:a84e:1080:8fd8:c252:ba8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8526cbd0sm1161558905e9.0.2026.11.29.07.47.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 07:47:12 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH ath-next 1/3] wifi: ath6kl: use little-endian BMI command fields
Date: Sun, 29 Nov 2026 16:47:08 +0100
Message-ID: <20261129154710.86640-2-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129154710.86640-1-pepe.schlehofer@gmail.com>
References: <20261129154710.86640-1-pepe.schlehofer@gmail.com>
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

BMI command fields are little-endian, but ath6kl copies u32 values in
host byte order. This makes BMI commands fail on big-endian hosts, and
the first one, BMI_GET_TARGET_INFO, times out.

Use put_unaligned_le32() and cpu_to_le32() for the request fields and
get_unaligned_le32() for the 32-bit replies of BMI_EXECUTE and
BMI_READ_SOC_REGISTER. Memory payloads stay as they are. Also decode
the target info fields in the log messages with le32_to_cpu().

Fixes: bdcd81707973 ("Add ath6kl cleaned up driver")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
Tested on a big-endian QCA9563 with an AR6006 hw1.1 USB device, using
local AR6006 support patches. Target info, register accesses, memory
writes and the LZ upload work, and the firmware boots. This chip does
not use BMI_EXECUTE or BMI_SET_APP_START.

 drivers/net/wireless/ath/ath6kl/bmi.c | 55 ++++++++++++++-------------
 1 file changed, 29 insertions(+), 26 deletions(-)

diff --git a/drivers/net/wireless/ath/ath6kl/bmi.c b/drivers/net/wireless/ath/ath6kl/bmi.c
index 5a9e93fd1..771cd7270 100644
--- a/drivers/net/wireless/ath/ath6kl/bmi.c
+++ b/drivers/net/wireless/ath/ath6kl/bmi.c
@@ -15,6 +15,8 @@
  * OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.
  */
 
+#include <linux/unaligned.h>
+
 #include "core.h"
 #include "hif-ops.h"
 #include "target.h"
@@ -23,7 +25,7 @@
 int ath6kl_bmi_done(struct ath6kl *ar)
 {
 	int ret;
-	u32 cid = BMI_DONE;
+	__le32 cid = cpu_to_le32(BMI_DONE);
 
 	if (ar->bmi.done_sent) {
 		ath6kl_dbg(ATH6KL_DBG_BMI, "bmi done skipped\n");
@@ -46,13 +48,14 @@ int ath6kl_bmi_get_target_info(struct ath6kl *ar,
 {
 	int ret;
 	u32 cid = BMI_GET_TARGET_INFO;
+	__le32 cmd = cpu_to_le32(cid);
 
 	if (ar->bmi.done_sent) {
 		ath6kl_err("bmi done sent already, cmd %d disallowed\n", cid);
 		return -EACCES;
 	}
 
-	ret = ath6kl_hif_bmi_write(ar, (u8 *)&cid, sizeof(cid));
+	ret = ath6kl_hif_bmi_write(ar, (u8 *)&cmd, sizeof(cmd));
 	if (ret) {
 		ath6kl_err("Unable to send get target info: %d\n", ret);
 		return ret;
@@ -102,13 +105,13 @@ int ath6kl_bmi_get_target_info(struct ath6kl *ar,
 
 		if (ret) {
 			ath6kl_err("Unable to read target info (%d bytes): %d\n",
-				   targ_info->byte_count, ret);
+				   le32_to_cpu(targ_info->byte_count), ret);
 			return ret;
 		}
 	}
 
 	ath6kl_dbg(ATH6KL_DBG_BMI, "target info (ver: 0x%x type: 0x%x)\n",
-		   targ_info->version, targ_info->type);
+		   le32_to_cpu(targ_info->version), le32_to_cpu(targ_info->type));
 
 	return 0;
 }
@@ -143,11 +146,11 @@ int ath6kl_bmi_read(struct ath6kl *ar, u32 addr, u8 *buf, u32 len)
 		rx_len = (len_remain < ar->bmi.max_data_size) ?
 					len_remain : ar->bmi.max_data_size;
 		offset = 0;
-		memcpy(&(ar->bmi.cmd_buf[offset]), &cid, sizeof(cid));
+		put_unaligned_le32(cid, &ar->bmi.cmd_buf[offset]);
 		offset += sizeof(cid);
-		memcpy(&(ar->bmi.cmd_buf[offset]), &addr, sizeof(addr));
+		put_unaligned_le32(addr, &ar->bmi.cmd_buf[offset]);
 		offset += sizeof(addr);
-		memcpy(&(ar->bmi.cmd_buf[offset]), &rx_len, sizeof(rx_len));
+		put_unaligned_le32(rx_len, &ar->bmi.cmd_buf[offset]);
 		offset += sizeof(len);
 
 		ret = ath6kl_hif_bmi_write(ar, ar->bmi.cmd_buf, offset);
@@ -215,11 +218,11 @@ int ath6kl_bmi_write(struct ath6kl *ar, u32 addr, u8 *buf, u32 len)
 		}
 
 		offset = 0;
-		memcpy(&(ar->bmi.cmd_buf[offset]), &cid, sizeof(cid));
+		put_unaligned_le32(cid, &ar->bmi.cmd_buf[offset]);
 		offset += sizeof(cid);
-		memcpy(&(ar->bmi.cmd_buf[offset]), &addr, sizeof(addr));
+		put_unaligned_le32(addr, &ar->bmi.cmd_buf[offset]);
 		offset += sizeof(addr);
-		memcpy(&(ar->bmi.cmd_buf[offset]), &tx_len, sizeof(tx_len));
+		put_unaligned_le32(tx_len, &ar->bmi.cmd_buf[offset]);
 		offset += sizeof(tx_len);
 		memcpy(&(ar->bmi.cmd_buf[offset]), src, tx_len);
 		offset += tx_len;
@@ -259,11 +262,11 @@ int ath6kl_bmi_execute(struct ath6kl *ar, u32 addr, u32 *param)
 		   addr, *param);
 
 	offset = 0;
-	memcpy(&(ar->bmi.cmd_buf[offset]), &cid, sizeof(cid));
+	put_unaligned_le32(cid, &ar->bmi.cmd_buf[offset]);
 	offset += sizeof(cid);
-	memcpy(&(ar->bmi.cmd_buf[offset]), &addr, sizeof(addr));
+	put_unaligned_le32(addr, &ar->bmi.cmd_buf[offset]);
 	offset += sizeof(addr);
-	memcpy(&(ar->bmi.cmd_buf[offset]), param, sizeof(*param));
+	put_unaligned_le32(*param, &ar->bmi.cmd_buf[offset]);
 	offset += sizeof(*param);
 
 	ret = ath6kl_hif_bmi_write(ar, ar->bmi.cmd_buf, offset);
@@ -278,7 +281,7 @@ int ath6kl_bmi_execute(struct ath6kl *ar, u32 addr, u32 *param)
 		return ret;
 	}
 
-	memcpy(param, ar->bmi.cmd_buf, sizeof(*param));
+	*param = get_unaligned_le32(ar->bmi.cmd_buf);
 
 	return 0;
 }
@@ -305,9 +308,9 @@ int ath6kl_bmi_set_app_start(struct ath6kl *ar, u32 addr)
 	ath6kl_dbg(ATH6KL_DBG_BMI, "bmi set app start: addr: 0x%x\n", addr);
 
 	offset = 0;
-	memcpy(&(ar->bmi.cmd_buf[offset]), &cid, sizeof(cid));
+	put_unaligned_le32(cid, &ar->bmi.cmd_buf[offset]);
 	offset += sizeof(cid);
-	memcpy(&(ar->bmi.cmd_buf[offset]), &addr, sizeof(addr));
+	put_unaligned_le32(addr, &ar->bmi.cmd_buf[offset]);
 	offset += sizeof(addr);
 
 	ret = ath6kl_hif_bmi_write(ar, ar->bmi.cmd_buf, offset);
@@ -341,9 +344,9 @@ int ath6kl_bmi_reg_read(struct ath6kl *ar, u32 addr, u32 *param)
 	ath6kl_dbg(ATH6KL_DBG_BMI, "bmi read SOC reg: addr: 0x%x\n", addr);
 
 	offset = 0;
-	memcpy(&(ar->bmi.cmd_buf[offset]), &cid, sizeof(cid));
+	put_unaligned_le32(cid, &ar->bmi.cmd_buf[offset]);
 	offset += sizeof(cid);
-	memcpy(&(ar->bmi.cmd_buf[offset]), &addr, sizeof(addr));
+	put_unaligned_le32(addr, &ar->bmi.cmd_buf[offset]);
 	offset += sizeof(addr);
 
 	ret = ath6kl_hif_bmi_write(ar, ar->bmi.cmd_buf, offset);
@@ -357,7 +360,7 @@ int ath6kl_bmi_reg_read(struct ath6kl *ar, u32 addr, u32 *param)
 		ath6kl_err("Unable to read from the device: %d\n", ret);
 		return ret;
 	}
-	memcpy(param, ar->bmi.cmd_buf, sizeof(*param));
+	*param = get_unaligned_le32(ar->bmi.cmd_buf);
 
 	return 0;
 }
@@ -386,11 +389,11 @@ int ath6kl_bmi_reg_write(struct ath6kl *ar, u32 addr, u32 param)
 		    addr, param);
 
 	offset = 0;
-	memcpy(&(ar->bmi.cmd_buf[offset]), &cid, sizeof(cid));
+	put_unaligned_le32(cid, &ar->bmi.cmd_buf[offset]);
 	offset += sizeof(cid);
-	memcpy(&(ar->bmi.cmd_buf[offset]), &addr, sizeof(addr));
+	put_unaligned_le32(addr, &ar->bmi.cmd_buf[offset]);
 	offset += sizeof(addr);
-	memcpy(&(ar->bmi.cmd_buf[offset]), &param, sizeof(param));
+	put_unaligned_le32(param, &ar->bmi.cmd_buf[offset]);
 	offset += sizeof(param);
 
 	ret = ath6kl_hif_bmi_write(ar, ar->bmi.cmd_buf, offset);
@@ -432,9 +435,9 @@ int ath6kl_bmi_lz_data(struct ath6kl *ar, u8 *buf, u32 len)
 			  len_remain : (ar->bmi.max_data_size - header);
 
 		offset = 0;
-		memcpy(&(ar->bmi.cmd_buf[offset]), &cid, sizeof(cid));
+		put_unaligned_le32(cid, &ar->bmi.cmd_buf[offset]);
 		offset += sizeof(cid);
-		memcpy(&(ar->bmi.cmd_buf[offset]), &tx_len, sizeof(tx_len));
+		put_unaligned_le32(tx_len, &ar->bmi.cmd_buf[offset]);
 		offset += sizeof(tx_len);
 		memcpy(&(ar->bmi.cmd_buf[offset]), &buf[len - len_remain],
 		       tx_len);
@@ -477,9 +480,9 @@ int ath6kl_bmi_lz_stream_start(struct ath6kl *ar, u32 addr)
 		    addr);
 
 	offset = 0;
-	memcpy(&(ar->bmi.cmd_buf[offset]), &cid, sizeof(cid));
+	put_unaligned_le32(cid, &ar->bmi.cmd_buf[offset]);
 	offset += sizeof(cid);
-	memcpy(&(ar->bmi.cmd_buf[offset]), &addr, sizeof(addr));
+	put_unaligned_le32(addr, &ar->bmi.cmd_buf[offset]);
 	offset += sizeof(addr);
 
 	ret = ath6kl_hif_bmi_write(ar, ar->bmi.cmd_buf, offset);
-- 
2.54.0 (Apple Git-157)

