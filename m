Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975003;
	b=JQhErTIqsRS1KrJ0sv4rKPi+6oUz1jNaew5BGWEFM9AYoNO5hMEKaeCECm2YklHNshqn
	 ZunugO627xzKujKM/05ZS2GWBBDcCk5mjDa4SnqhEFyRRyPbVzgE5x6FSPckdflnlq09u
	 bBWby/Ep3M1dU03FqtzDX5Vf/eD5f9g0zcvx1R3NZU+XsGZlBbMRVYTKPTa+WYyUSv1ig
	 wk6UMI7bg4mRPGag9+SLgYrP2r7iIeEFcDxdTsKEA/IVdS/v7cev3RGzgi2HP36nxXd3q
	 RS/VJqG99c0fXunzasaweyvZx4Gz53fv/37F6ee47J27eINUYJMlg7NLsMRf0Q8Jhyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/dXNOhGvFj0efGVedrBgHf2zW36lgDydPSXLuWY6UTc=;
	b=f3xvgWvfjXbCZ2ndvO4OLcqXTdF/YJ2+BVkh4V7/M4kuYNZL79CxaLjYA3XQ5QPC8UDz
	 SYpQfwdMTVmZJbFfkTR3/jEesAxL2HOqCyq6bXi59oP3D/0H1ctgqvqChpVkDkqNzJkmL
	 uYpZ9L0rpn4R/sMDhdh+3bkirj+b0KL668AsB9F9DdzMZDVX5y8g0Ez8hnD3F7d+QTrRn
	 UVIs6BEzkERxyYNJzZEO2wjmK0gEYiSiS8ZoVejX0F+ucXZYvtd6GDJtGSt8YLjL5bGEp
	 o0UY1wg/quE79Oq/ndqlpK55oTYfbsc3eCDrk3Bpz0MAh2fJgZi5tbKIm6d7YG7rdmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=C26y85MK;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C641606A68A
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 21:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C641606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=C26y85MK
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c9883dbd62so1591294a12.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 13:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797975002; x=1798579802; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/dXNOhGvFj0efGVedrBgHf2zW36lgDydPSXLuWY6UTc=;
        b=C26y85MKoakGYf1H8NU32fGvlX57bzOPfiRJ+mHv8oX6gRQ4y7RGodzKlM9YSB4VKl
         Mb9+oWF0RoC1pYaZeQQi9bTXvyBXdhT1Ljl4rHuGWG/I8YYIkHsyA7oT2pn40/0yzUDb
         UoiGMtpvPrf+wlYbGkwZRy90NjvhhMTSpjerRyYmr65+CswRqDc+OQDMMcKxC3EYiNpk
         7lW+XXK8fcLTVk9Fux7lNc5HphzQVPbTTaKxliYSY1xMd92eszFNsI/Q1dbqFNsn1fHg
         RcZmK9q5/x2/86doSH8vwgjm7dXjG6rMzPGJT6XIKsa6Wac3azxNJqc8HdDgrz2A2Tud
         wSGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975002; x=1798579802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/dXNOhGvFj0efGVedrBgHf2zW36lgDydPSXLuWY6UTc=;
        b=Df/aAdBg+K3l+IxhrQgxK2QL+BtgeUWWjTfYfkXfMn5k3y4GB3072vE7VR5QHhfzqa
         PYKlHGitw9DllKTyRoS441qXEWZaUfX66nGacvFQPVb/0vkJF3h6Fs+ZtzIge5UJ+19v
         W1O3f2jjX3qACZeLTlQAEipUTgZF/AOz/fda24hL6F96rSEyF2E0hkjAEsXbNXKonWk/
         3NflTNkOAjgvuAteqZKta/D++ivQExKmVQWJCcV7QkvqdU37IUGsJEb2KeMNhG+2/fMy
         e1R32uIGGD9HxhK3Q4V7S8mCLNjVPU6MiF1NLanuCblbswGBZGH8UrEgDm3gJY+uxJc1
         Pz5Q==
X-Forwarded-Encrypted: i=1; AL+hErFexj6Cuhm2cB02NYfGZb7SRY10DIjrWw/p2KVANjY2PmNI+WhSjijnTdaPbf3RTpL0aCO60FDyhnS5Kd0i4Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHAIguXRyuOkBVWBq4DzmHT1ky1gK4j33v6ASQi4S64djAMYC7r
	IZVa5SQbjlUOEipa/HKXzGxhhesf5N9f65MhiBet/xrHCbiZoww8qzfmbrcza1ck4w==
X-Gm-Gg: AZFdTZdGOuGHcDd9rQfpkezDwGnIOevZDIPn9u7CcUuqHICsNKgneC2KRnXe0oOeOof
	BtfdI6BdCRYPJp6fyH6j5Oq5V5xLYI1mrpGW0OIJ5Kr3tEXpPCYpy7UI3VX/BlDWEgPlhcv+dEI
	6eGtPnGYipYaxECT8T3Y+uRsbIJ0bz8roH94sTFzaEdxm//dajrSjctnqcE20jlQSzCUB9xIt5S
	isBm9Cuf/P2t6quAIgtLT8q47u0RynqA0K7Te0zBVasqWsLCTfb0drRYneggJYN0NcOsrlOjm/Y
	N9M6ixnUZsnp2ey53EI36x4Cu2EhCtCMzhr8cyo8PeWa48BIe+6ctFrDLTFJ1VPxutwcrNFHB8R
	mERTtBRMX637xJ3VnL6BHu068VnFBHcNEUxub1hyN9RjAJ5E8zNDZfsmjYzIeYUHXQZShWgS748
	gBKGAbl3Kq776WeeJiCk0XfD+oTn8HSoUrzX4cpzbjS85pDNNARtJA1Lws9ifRJ9Dye35+SkYN8
	AS8jIMSXj2nDdDE3kddSQH6hh+jzQ931TqwSnr2xDQa4rFwQZ52Ksts7n/sA94osYZYyVMwQOYu
	SBoA/9tuSXCkjf7ojPvP4UjfOLj2mpO/McptoijUJshFOFWjFIh3P5dmgGpkmleyj/Qlr6gZ2kL
	e8RHKWs4XJpyelWpbrr/CmTGHdZZ5OTg9R1TA/llc31By0z3LzAYIoyyWznLdGJeghoIaNmFOuO
	fJtiilGhXtrSeotmaavCXcydGfudbRVDSUm38nphX+mmm9+B9g9nLseMzh5mLPQki7TNly9gqNY
	CpQ+YJ1LBZ0vISXHI3CkFddJcIJLeylitXnO+ZSdSJON4Wi8KCL0E766TTxxNOq+JWwXan13xU1
	t5/Lr99yH68dcz7HqG5hK/LWtBWEJD8=
X-Received: by 2002:a05:6402:2489:b0:6d2:99f8:9884 with SMTP id 4fb4d7f45d1cf-6d2ffda175fmr2107673a12.27.1797975001755;
        Tue, 22 Dec 2026 13:30:01 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3f3ae0924sm388995a12.8.2026.12.22.13.29.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:30:00 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	linux-wireless@vger.kernel.org,
	devicetree@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ath-next 2/2] wifi: ath11k: support calibration data from NVMEM
Date: Tue, 22 Dec 2026 22:29:54 +0100
Message-ID: <20261222212954.1594349-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222212954.1594349-1-julius@bairaktaris.de>
References: <20261222212954.1594349-1-julius@bairaktaris.de>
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

From: Robert Marko <robimarko@gmail.com>

Allow ath11k devices to supply calibration data through a Device Tree
NVMEM cell named "calibration". This mirrors ath10k's calibration cell
support and lets boards use the in-flash calibration data directly,
without creating a firmware file in userspace.

The NVMEM cell is preferred to the existing per-device and generic
calibration files. If it is absent (or cannot be read), retain the
existing fallback behaviour.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Robert Marko <robimarko@gmail.com>
[julius: put the cell after each read, a firmware restart reads it again]
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/qmi.c | 48 +++++++++++++++++++++++++--
 1 file changed, 45 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/qmi.c b/drivers/net/wireless/ath/ath11k/qmi.c
index 7dc07339b9579..a7325fc6782c0 100644
--- a/drivers/net/wireless/ath/ath11k/qmi.c
+++ b/drivers/net/wireless/ath/ath11k/qmi.c
@@ -15,6 +15,7 @@
 #include <linux/of_reserved_mem.h>
 #include <linux/ioport.h>
 #include <linux/firmware.h>
+#include <linux/nvmem-consumer.h>
 #include <linux/of_irq.h>
 
 #define SLEEP_CLOCK_SELECT_INTERNAL_BIT	0x02
@@ -2410,14 +2411,45 @@ static int ath11k_qmi_load_file_target_mem(struct ath11k_base *ab,
 	return ret;
 }
 
+static int ath11k_qmi_get_caldata_nvmem(struct ath11k_base *ab,
+					void **data, u32 *len)
+{
+	struct nvmem_cell *cell;
+	size_t cell_len;
+	void *buf;
+
+	cell = nvmem_cell_get(ab->dev, "calibration");
+	if (IS_ERR(cell))
+		return PTR_ERR(cell);
+
+	buf = nvmem_cell_read(cell, &cell_len);
+	nvmem_cell_put(cell);
+	if (IS_ERR(buf))
+		return PTR_ERR(buf);
+
+	if (cell_len > ab->hw_params.fw.board_size) {
+		ath11k_warn(ab,
+			    "invalid calibration data length in nvmem-cell 'calibration': %zu > %zu\n",
+			    cell_len, ab->hw_params.fw.board_size);
+		kfree(buf);
+		return -EMSGSIZE;
+	}
+
+	*data = buf;
+	*len = cell_len;
+
+	return 0;
+}
+
 static int ath11k_qmi_load_bdf_qmi(struct ath11k_base *ab,
 				   bool regdb)
 {
 	struct device *dev = ab->dev;
 	char filename[ATH11K_QMI_MAX_BDF_FILE_NAME_SIZE];
-	const struct firmware *fw_entry;
 	struct ath11k_board_data bd;
 	u32 fw_size, file_type;
+	const struct firmware *fw_entry = NULL;
+	void *caldata = NULL;
 	int ret = 0, bdf_type;
 	const u8 *tmp;
 
@@ -2461,6 +2493,15 @@ static int ath11k_qmi_load_bdf_qmi(struct ath11k_base *ab,
 		fw_size = ATH11K_QMI_MAX_BDF_FILE_NAME_SIZE;
 	} else {
 		file_type = ATH11K_QMI_FILE_TYPE_CALDATA;
+		ret = ath11k_qmi_get_caldata_nvmem(ab, &caldata, &fw_size);
+		if (!ret) {
+			tmp = caldata;
+			goto load_caldata;
+		}
+
+		ath11k_dbg(ab, ATH11K_DBG_QMI,
+			   "failed to load calibration data from nvmem-cell: %d, try file next\n",
+			   ret);
 
 		/* cal-<bus>-<id>.bin */
 		snprintf(filename, sizeof(filename), "cal-%s-%s.bin",
@@ -2490,6 +2531,7 @@ static int ath11k_qmi_load_bdf_qmi(struct ath11k_base *ab,
 		tmp = fw_entry->data;
 	}
 
+load_caldata:
 	ret = ath11k_qmi_load_file_target_mem(ab, tmp, fw_size, file_type);
 	if (ret < 0) {
 		ath11k_warn(ab, "qmi failed to load caldata\n");
@@ -2499,9 +2541,9 @@ static int ath11k_qmi_load_bdf_qmi(struct ath11k_base *ab,
 	ath11k_dbg(ab, ATH11K_DBG_QMI, "caldata type: %u\n", file_type);
 
 out_qmi_cal:
-	if (!ab->qmi.target.eeprom_caldata)
-		release_firmware(fw_entry);
+	release_firmware(fw_entry);
 out:
+	kfree(caldata);
 	ath11k_core_free_bdf(ab, &bd);
 	ath11k_dbg(ab, ATH11K_DBG_QMI, "BDF download sequence completed\n");
 
-- 
2.53.0

