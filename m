Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086380;
	b=JoK40G8eaOSi3cHOPoOjBBHHy+F07JxcFTqCXx97pfIrId1DR3IB3rMDOiTqyc+DWAI3
	 dkCoQzvIIHL02FvVPCkqlzv9bah6IsbicwsPB67g0lXkr9wmAak4Kha5bBhaNogl4rk2P
	 hR72QPUKYZ4iuWDQFt72J3zIZx7dlSJVapKf3NFUU2lMGynUmpYwf/w0RgkIDuuQsfr0r
	 ZiB2uJ9RydRLG/s/lURCp2PP5111z/B2WkRmaCXYYFennj+2eAqmKOmF/ximLKgdOb0RT
	 WAuOwbZOfmZIdNwJTQR+9TGL79jPfP97J7ilqPmr4M+OZ+OEaA/9exC9YgfHNMbMxMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IF7/6eRttocxWeVslAYXJPZTlc9shScApALzz1ZedHo=;
	b=hdXuW0A7cFQKscsygF+4QDKrKQhqzicKrPC0VUHxLC+vl4Bvt6x5pkGp4nPPZnfdJyEi
	 4AnOFI6sFLuA31ocbmJZ5wUIPxFEOtnN4/F+CdWbES66NFN1oNfkF83qPJOz7wY0BYFDr
	 GddG7gGYDpOAwmLB5EyZWi9g8Tky9fKLOqPO0HQ/9dMhwcelUugRfs5Zt0ccE5rfc/gl6
	 n6pbaHqXlAoc1IfgITQ1HVabO2Kb4+eV89fmp7rfGai05yHvbBLauVNTJpdkPH3iF0luJ
	 1/Hz0Ya8C0EbaFXoQcLKA+6qgMNtuPRbzjpnWfTDIvgBSoxcRFdcmS/YCiTSXyL8X7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dnWFSGBh;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76BCD606A325
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 14:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76BCD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dnWFSGBh
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b546061d58so4369897c88.1
        for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 06:39:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797086379; x=1797691179; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IF7/6eRttocxWeVslAYXJPZTlc9shScApALzz1ZedHo=;
        b=dnWFSGBh8xfHegu/cl2xcKavwqyUxOFao51K9sPYJL4C8IwkajxFFUtPs41bcSLLAN
         Owt5HgGyJH/ZAivHTtCbQL+HjHNLPYgtDEwFi4m0nBLFU4KGAXtoEBYnGQSi3OAn4TkQ
         cU1NdpSMK+XhOJRF15A/YvL4vww6g0Jdu3Ze43Sd3C04C+KjIgIeGH5+E4NCNRUBgDfb
         xU5I5dXPlA5ZJzm5heKFCCEDXRwdj8ttUHP3xQUHmBg3NKPa2bHpDsp+sOvDmcsecBvp
         DZCiEvFaC/t/ifaHHwCmalhI/Z/MhsTjGoMG+XKvOII/WhH160mFx1B4Yn9rKSTbYEF7
         hDIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797086379; x=1797691179;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IF7/6eRttocxWeVslAYXJPZTlc9shScApALzz1ZedHo=;
        b=ug8yoGOMeJIsKbgRP+JnnW0N7kudeWVQDZ9pCigJdWr8hhG8UU0yhFI2/9o8KdwZ4p
         GDQPQ/9ay+V9KihMt4yuxjLC3gNhYH8fJgZaawItXwtjIIjh6a7B2JPxc+yHdshzOIsl
         Rh/Qn2gpPK7u1xFbmcYV4uIoapXhslDLFa5OvU4yXZiUFanXZVLoEAdvPZ8Mps8DNRN/
         8ViQFi1ne4vvaA09DeV6iL7V5vKZbpdTClNlPtNLKgSc0f5Km+01gFwuts4aCQttxTsC
         yE/kDnQCf+slmtw7pff7huqwKnEns9LZA/1qGAmFu+yro6d/GaWvV5ConZG2ga66nry9
         CozA==
X-Forwarded-Encrypted: i=1; AL+hErFf4NS3OBnSqzlF0bI03VrxJXqX3e/Qhl00qtAJcSHhxWX1oMDLy1mFJeHAtws0QkC5ipvtQvM1pkVQz2cAWA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9AaBD1h4nzKHS9F0A8eqLHIVmCHyFx0Ugz7ZF65t7vzuHcl9h0
	sjPB8Dj8w3NeyTPhPyOs1e5aj7+/MCminzdD3Vw1w9wUhGrWsIIOf9Ax
X-Gm-Gg: AZFdTZcYrXlrM5bsuev9R42TJLEFFTkQ75bown2CaDqZ9F2jrFVSDcoiF7ArTt+/jS1
	DcahQWi5ueu4b5R3RLP5abBD+aZj5F05xiLJVj5YgZcROUR3zSp28gDEzzFfJN75wMklI2guq8r
	q0NX1hDWB7xaRJKt01I3n+CeeMVEhLtQvDEAEFUBQ3Psw72wM1OCBjs4H2C+Tsl7aTyYsbD15J6
	iZ8Opf2P4DxrP9eM67c6Nq3ca6SZjaYXLfzwJkKbCkwNzhM4MU8MHXjIjLOxeNNmARoVF2747aS
	nCHF75zSIbjXGSavMXK3QkQN0WUqxK7C1KHVUgUYDw01JXNjO8xYGleQclpZUEmMV7q4ehl7Rb0
	lmUL8ieCulQl3fwx5BkpiYMJnNZWsh5tvR9m0aqyXryRudBLilHhf+cablNMsx4bh5a7781a5t7
	9Dc+5tVFsuL+daczdpdQHZmvcOkmHz7H08VLhSLHEqTZ94WX1bC9AoqagbNpeYfir20GNAiKMXK
	98C8Eoyytcc36wOXYBiSflevQcyV8fmG2/GjVfO0B4StoEx0+BJJMvRb1vz8VHPrS+orZIKafW+
	aJ1vS1JE+ObeB8sFNBmDSy6+O7TiENlokcRm/8f/aX5ZAJUSQ/V/CtaM3b9ol152As0wmHsc0q3
	I0P87nrIEfJC23AwY8t53CDEd
X-Received: by 2002:a05:701b:42cb:20b0:1b6:1ed4:a11 with SMTP id a92af1059eb24-1b6252bc761mr746567c88.28.1797086378434;
        Sat, 12 Dec 2026 06:39:38 -0800 (PST)
Received: from localhost.localdomain ([2804:7f0:b101:e75a:8c19:41af:a7dc:2265])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6221366c9sm7301275c88.6.2026.12.12.06.39.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 06:39:38 -0800 (PST)
From: Joas Antonio dos Santos <joasantonio108@gmail.com>
To: chunkeey@googlemail.com
Cc: Joas Antonio dos Santos <joasantonio108@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] wifi: p54: only accept the known Longbow calibration layout
Date: Sat, 12 Dec 2026 11:39:35 -0300
Message-Id: <20261212143935.59794-1-joasantonio108@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

On Longbow front ends p54_scan() copies one power-limit entry and one
calibration curve entry into the fixed-size scan body, using the
entry_size taken from the EEPROM:

	memcpy(&body->longbow.power_limits, ..., output_limit->entry_size);
	memcpy(&body->longbow.curve_data, ..., curve_data->entry_size);

The _CUSTOM variants of both records take entry_size straight from the
record through p54_convert_db(), and PDR_PRISM_PA_CAL_CURVE_DATA derives
it from points_per_channel. Nothing ties these sizes to the 260 byte
Longbow scan body, so an EEPROM read back from a malicious or broken
device can make the copies run far past the end of the skb and corrupt
the slab as soon as the interface is brought up and a channel is set.

The known Longbow EEPROM (p54spi_eeprom.h) uses 26 byte power-limit
entries and 238 byte curve data entries, without an offset. With those
the copies land in the scan body plus two bytes that are overwritten by
the RSSI data put right after it, which is how the firmware has always
been fed. Rather than changing what p54_scan() sends, reject any other
layout for Longbow while parsing the EEPROM, so existing devices keep
working and nothing larger can reach the copies.

Suggested-by: Christian Lamparter <chunkeey@googlemail.com>
Fixes: 6917f506a03b ("p54: longbow frontend support")
Cc: stable@vger.kernel.org
Signed-off-by: Joas Antonio dos Santos <joasantonio108@gmail.com>
---

Notes:
    Changes in v2:
    - Validate the Longbow calibration layout in the EEPROM parser instead
      of failing in p54_scan(), as suggested by Christian. v1 compared the
      curve entry against 226 bytes and would have rejected the 238 byte
      entries of the known Longbow EEPROM.
    - v1: https://lore.kernel.org/all/20261211125213.14026-1-joasantonio108@gmail.com/
    
    Found and fixed with the help of an AI assistant; I reviewed the
    analysis and the fix.

 drivers/net/wireless/intersil/p54/eeprom.c | 28 ++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/net/wireless/intersil/p54/eeprom.c b/drivers/net/wireless/intersil/p54/eeprom.c
index 0475222d54fc1..3f97337e7483b 100644
--- a/drivers/net/wireless/intersil/p54/eeprom.c
+++ b/drivers/net/wireless/intersil/p54/eeprom.c
@@ -732,6 +732,26 @@ static struct p54_cal_database *p54_convert_db(struct pda_custom_wrapper *src,
 	return dst;
 }
 
+/*
+ * p54_scan() copies a whole output limit and curve data entry into the
+ * fixed-size Longbow scan body. Only accept the layout used by the known
+ * Longbow EEPROM (see p54spi_eeprom.h): 26 byte power limit entries and
+ * 238 byte curve data entries, both without an offset.
+ */
+static bool p54_longbow_cal_valid(struct p54_common *priv)
+{
+	const size_t limit_size = sizeof(__le16) +
+		sizeof(struct p54_channel_output_limit_longbow);
+	const size_t curve_size = sizeof(__le16) +
+		sizeof(struct p54_scan_body_longbow) -
+		offsetof(struct p54_scan_body_longbow, curve_data);
+
+	return priv->output_limit->entry_size == limit_size &&
+	       priv->output_limit->offset == 0 &&
+	       priv->curve_data->entry_size == curve_size &&
+	       priv->curve_data->offset == 0;
+}
+
 int p54_parse_eeprom(struct ieee80211_hw *dev, void *eeprom, int len)
 {
 	struct p54_common *priv = dev->priv;
@@ -902,6 +922,14 @@ int p54_parse_eeprom(struct ieee80211_hw *dev, void *eeprom, int len)
 
 	priv->rxhw = synth & PDR_SYNTH_FRONTEND_MASK;
 
+	if (priv->rxhw == PDR_SYNTH_FRONTEND_LONGBOW &&
+	    !p54_longbow_cal_valid(priv)) {
+		wiphy_err(dev->wiphy,
+			  "unexpected longbow calibration data layout!\n");
+		err = -EINVAL;
+		goto err;
+	}
+
 	err = p54_generate_channel_lists(dev);
 	if (err)
 		goto err;
-- 
2.39.5 (Apple Git-154)

