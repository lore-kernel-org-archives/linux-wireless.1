Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050538;
	b=YHEsatnG73MRSruVWErYdZTjb8685+3mT6+FRZNesYYFEwjQ6zjoWw9gkOGAxH4PsyGw
	 1DZoeH31xKbPcsbA4f/pLlkK2l2gRBsM4sPgf7XBc8EhHFMDcrqjXvauI5Qjcb0I9R7Gg
	 qu+BrPr8Vc1bmqjfpNcnwmGBqw70edBJeoKkPOpfe9gV6cz14M4fv6O7KOrlevf6cxDLG
	 DTrNkoQ0l+bDJHvNMQxZra8QGQZo9ZbE/RdzRIOpS21GaJxZZ0yG+LQ99SZks/P5S3G4l
	 tC8H2ND1m3F6FUfBWeOQ3UW8p3zRlfQAlwyMxqIfq339o03tXZQeeNU6yXt5KmajuTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=LV78SkP4Ao7S5S6MZgDtDAu2XoeguXFaKcf/5kCs8AM=;
	b=Z5wFxfXxErKYCNuYDB3aM5vhKYV/SDc7bGz3P5zm3iWwzft3R28w6VgHJF1eXAHT9Yvw
	 oq/2xVOr0TnghEWA+gRqEBfxVFp3CCZutZgb9s/TcH8dXZZ321hpIv0yQ4NoWuwUQ5oqO
	 YUkp5I8o37acoN3JTiNtcVlvOVjkRO6EBePYfZH9znBncuHmXETuZRuaRk2TlH6bOO2zO
	 s9U/Jr9DTm1QsozysL07LyJlMcZLkwzUIUpkGCanGBVIDRglB93o3vSqVFYjRwoMkmhz5
	 ea6HD2XnSSlOm3xuEOZps4bsRzNErwVrZRnPvcXt9MhWzpybZqYeh6Wk1hMIkDVzaPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=No8htNAy;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 050F1606A32E
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 14:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 050F1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=No8htNAy
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-49d05d51553so72864505e9.2
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 06:55:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796050536; x=1796655336; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LV78SkP4Ao7S5S6MZgDtDAu2XoeguXFaKcf/5kCs8AM=;
        b=No8htNAymdtD82jIKyuWZaAUhpbX5nRYG3OG7OWoudz/lbyJxU3ri4iZbEmaboX90Q
         Uv6rY4EaAzRXP/EZuds04l03A7adC9sslZpS8Mo/V07E3t3yhMr/xvuptuV+wutvGVxT
         PZO1SvkCz+O+jEVwJhmtNfFc52sPijp0D7dH+KTL9I9WGPKSjMcmFzXU8llTXNG45Fdz
         tiRq8etdokEMNvpEVcGtOXoMC8WTFUIJZzAVkjECrn0Ifnfr+/eZCiJs7rrozB3NSwI/
         c3iun6jhQcdK/ehiPoRI26GniaVcBrypTWDn070DaCJiaXR1yilM4EAgKqfML7vMjD9h
         0kzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050536; x=1796655336;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LV78SkP4Ao7S5S6MZgDtDAu2XoeguXFaKcf/5kCs8AM=;
        b=HiJ8iSCtHVc4OVQ8KB496dpNougKJiM+NxOvaBcCNIxF0R1UoLk/zA9svzh3vKNJVa
         jISJdRWjlcfi6eL+GCn4UeLaUgABnc/a0VUkA/IOv+5nc9GvnQetiUEvv8d4b53sZUUW
         d9COrOzL3okKGrPRq9Z1GmU1VgNnV7GSm+qHK702Q3gkZrlnaqK9pB1pBWvwNykLsD4d
         aFVTPNNK4B0M8KoHvE5VtUS6AGZEqtYCCrC/+BpPfUIxyoVCFPnjExx2RuXf1QNVAuvE
         YvhP/mkei6jsQ3L39VTMot/0mY+hBhsu049ovMr8uh1Ltc68D6KgnbZDTi4/zeX6ZnNZ
         Hgbw==
X-Gm-Message-State: APuU4Z+IGLkq24dB0mfsviYzcRRYmi2nYYSMDoD43/unrBaYz8f/4hs6
	IK7jPfQBHzWp0lC+olK58FqqvbRosLrTd4s8Lt0tOenrAJJcN25pxFBR
X-Gm-Gg: AZFdTZeObKtgJOBp0n3vvub+qnWR4DZ9kWrBLzdnt9ZazQIh4hz12dL1lu8/3yy7uuD
	GVXCGVjihsm1jCjD2jcbEDwaVRn9jdgabDkquiLC/3jKmS03uXx7RXbLFgdJMqN/KslcjY6QhnK
	mtSDxleiJg1EXNwfx+IhM2FvtbAVnDShaawYIQa6q0/9IUfQlpY2dgPd9dQTAjA4toDn01PuAx1
	PIq/scovATInZujOd/5Q/zL9gCgWSK2gc2G5lylZLb0zabnqU7Yb+15nK02FarN/lRbaAG087R6
	xVOspnPg0CEV5eX72EfxSy7rmVUBRepJhLMPkUnWlyRgJieVuMO4BH2EloR0BVc0HT0HjCe15kB
	u8dzfgeobKXr5j4n8OCoJkVUc5x0baTYDSzPZNQU35H4rzsSMwNUAfggNsjoIa2eZ9o6Lg//S9E
	gTVHOVKcUwV6g5USpBoSUxXTbigVFP07eqBruE7i9AJJ7gW0U/nDzFmf2eNb7kGlemVKeoCa6F4
	0JEijTAJRAiNa/mSLFa/kOYtL7ie0JjVMIY/eDZvtiP7Gvx6r9M4KLn703nPSxnFWzm/pKnI82I
	IT8HrwWl7gartQBViyzybE83CToFNa/QEJg0ET/fGzoEQ7MKa46+0+qF6HFiVrwHPEYevRbcTQ9
	koa/pdd0ZShF406Uc29MC/3Gt229us0GjWeBlClpcmIkhuZkFLQ==
X-Received: by 2002:a05:600c:a085:b0:4a2:526b:d410 with SMTP id 5b1f17b1804b1-4bb8881092bmr687810465e9.13.1796050536066;
        Mon, 30 Nov 2026 06:55:36 -0800 (PST)
Received: from [127.0.1.1] (freebox.vlq16.iliad.fr. [213.36.7.13])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm65091355f8f.42.2026.11.30.06.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:55:35 -0800 (PST)
From: Nicolas Escande <nico.escande@gmail.com>
Date: Mon, 30 Nov 2026 15:55:04 +0100
Subject: [PATCH ath-next 1/2] wifi: ath10k: disable thermal reads on
 unresponsive firmware
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-ath10k-thermal-v1-1-e6c41c772b6c@gmail.com>
References: <20261130-ath10k-thermal-v1-0-e6c41c772b6c@gmail.com>
In-Reply-To: <20261130-ath10k-thermal-v1-0-e6c41c772b6c@gmail.com>
To: ath10k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, effeffe99@gmail.com
X-Mailer: b4 0.15.2

It has been reported that WCN3990 with WLAN.HL.3.3.1-00694-QCAHLSWMTPLZ-1
(at least on a Motorola Moto G 5G Plus SM7250) does not respond to the
WMI_PDEV_GET_TEMPERATURE command. Meanwhile, sporadic failures to read
the temperature have been seen on at least QCA9984 and QCA9888.

To handle unresponsive firmware, if the first 3 temperature reads time
out, stop trying to read the temperature and return -EOPNOTSUPP early
on subsequent calls. If any read succeeds, assume the firmware supports
thermal reads.

Tested-on: QCA9984 hw1.0 PCI 10.4-3.10-00047
Tested-on: QCA9888 hw2.0 PCI 10.4-3.10-00076

Signed-off-by: Nicolas Escande <nico.escande@gmail.com>
---
 drivers/net/wireless/ath/ath10k/thermal.c | 10 ++++++++++
 drivers/net/wireless/ath/ath10k/thermal.h |  2 ++
 2 files changed, 12 insertions(+)

diff --git a/drivers/net/wireless/ath/ath10k/thermal.c b/drivers/net/wireless/ath/ath10k/thermal.c
index 9bb486f8e920..96fd769aa0a3 100644
--- a/drivers/net/wireless/ath/ath10k/thermal.c
+++ b/drivers/net/wireless/ath/ath10k/thermal.c
@@ -75,6 +75,11 @@ static ssize_t ath10k_thermal_show_temp(struct device *dev,
 		goto out;
 	}
 
+	if (ar->thermal.read_timeouts == ATH10K_THERMAL_MAX_TIMEOUTS) {
+		ret = -EOPNOTSUPP;
+		goto out;
+	}
+
 	reinit_completion(&ar->thermal.wmi_sync);
 	ret = ath10k_wmi_pdev_get_temperature(ar);
 	if (ret) {
@@ -91,10 +96,15 @@ static ssize_t ath10k_thermal_show_temp(struct device *dev,
 						ATH10K_THERMAL_SYNC_TIMEOUT_HZ);
 	if (!time_left) {
 		ath10k_warn(ar, "failed to synchronize thermal read\n");
+		if (ar->thermal.read_timeouts < ATH10K_THERMAL_MAX_TIMEOUTS &&
+		    ++ar->thermal.read_timeouts == ATH10K_THERMAL_MAX_TIMEOUTS)
+			ath10k_warn(ar, "firmware does not report temperature, disabling reads\n");
 		ret = -ETIMEDOUT;
 		goto out;
 	}
 
+	ar->thermal.read_timeouts = ATH10K_THERMAL_MAX_TIMEOUTS + 1;
+
 	spin_lock_bh(&ar->data_lock);
 	temperature = ar->thermal.temperature;
 	spin_unlock_bh(&ar->data_lock);
diff --git a/drivers/net/wireless/ath/ath10k/thermal.h b/drivers/net/wireless/ath/ath10k/thermal.h
index 1f4de9fbf2b3..c25795307363 100644
--- a/drivers/net/wireless/ath/ath10k/thermal.h
+++ b/drivers/net/wireless/ath/ath10k/thermal.h
@@ -10,6 +10,7 @@
 #define ATH10K_QUIET_START_OFFSET       10
 #define ATH10K_HWMON_NAME_LEN           15
 #define ATH10K_THERMAL_SYNC_TIMEOUT_HZ (5 * HZ)
+#define ATH10K_THERMAL_MAX_TIMEOUTS     3
 #define ATH10K_THERMAL_THROTTLE_MAX     100
 
 struct ath10k_thermal {
@@ -19,6 +20,7 @@ struct ath10k_thermal {
 	/* protected by conf_mutex */
 	u32 throttle_state;
 	u32 quiet_period;
+	u8 read_timeouts;
 	/* temperature value in Celsius degree
 	 * protected by data_lock
 	 */

-- 
2.56.1

