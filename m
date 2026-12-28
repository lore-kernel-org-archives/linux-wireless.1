Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798418051;
	b=1smwbLKeTaoOFstOibJv6c+fu90Q/MKRy1XYW0WBXlYCrjsnlJr3x0RkxzANLVm0AsrZ
	 UW7tcSpuJvrBdoLLuYOdw6gmr3BO2jaK6X+8aXLQs6gVz/ZpgcsvAaVTHj/XGP1C+z77Z
	 zFfTYrrbuHTgv5xwyjw+xLqowRy7a+IKPorBbLWlkKUi22RAZkAlC28Zg0LPRehbWC5/U
	 rUljcEzHDmQPRRMhSKvW1pfLneFmXge5EvDtkL4F2hhyAzYKk4Cftr48EcSFVsJbA3Cuz
	 GDQCgLBd9FfaGUAzkQpbpryrLQEnIv3l2203Xut52flsZliFjVosGMfK80Z8o4IU18Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798418051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kUiRnCWmbJt3diSdkrU+6dsUjAegRP7kNErsu1YSEDk=;
	b=xPmoE52i0cCNoCKwE3KQpAiwOsqo/3r8Fdx8my6o+3dwokkO5MVgeW9Vt0wNXlFYuhhR
	 6IsneN1r/28UxiMaUgVCW2WrznOqRsSTeJXWy2nNv45cZ5o9vqUW+gqCo6Hb3oXhG7rjv
	 VrbUdqMN26MTuwL7JR/+pA1J3tI/UDnkoF4qqgr6tLNHnWR3Xtj9uBcNjsazWbqfZtbqI
	 jIi0X9DDhU0nil5XXJA2hxUQfL8ja7BdZR25LG9wLwtE3ntmiAPCR/+ehSrMgBiGm4/VC
	 sYi6A070fx/6yoezSTymqbLir1rrU58BkEqtapsOJ4JSDfeMaaM58BADLFo793h7rlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=fireburn.co.uk;
	spf=none smtp.mailfrom=fireburn.co.uk;
	dkim=pass header.d=fireburn-co-uk.20260707.gappssmtp.com header.i=@fireburn-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YWYJQmzL;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD6E8606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 00:34:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD6E8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=fireburn.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=fireburn.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fireburn-co-uk.20260707.gappssmtp.com header.i=@fireburn-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YWYJQmzL
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso34486985e9.3
        for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 16:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fireburn-co-uk.20260707.gappssmtp.com; s=20260707; t=1798418049; x=1799022849; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kUiRnCWmbJt3diSdkrU+6dsUjAegRP7kNErsu1YSEDk=;
        b=YWYJQmzLiilf9blluFxSVY9fTnuFGjU/5mNk2f+S+gBsQSDWjF9Hcqbr52ssl+u58k
         V6/HZxE6zaBhJaJ5errRW/Oi8juA8CakPv53OmtYXhFwD10wJW1xpyYShB1jJaWwtD26
         eL2HqXXWEfad3/TaMWEduscL1VNSoeC0IxTDV795X5U4k5gaGJDSPsTiHoHJwHVFteT+
         wFpttlvv0iotnEZqXbqWnT9F4Cu7r++0A4QMfHrJ8yPJRaKe234WEPThJI2nwWCanoGU
         WMuiGbDf02Hsk2l81JUPh3k3hIBy/Q8hnAaWcTYUonbiXtwQvYeeRM0Q8Ew9WNY8WO0S
         QWzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798418049; x=1799022849;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kUiRnCWmbJt3diSdkrU+6dsUjAegRP7kNErsu1YSEDk=;
        b=FhKyDE2d0pkgQAmaJoYHSIohR2aZsHKVqrG0y2Cz0QU6+ouBWPo1sND2hxetYu5X/e
         KumMBsmt1oXxHQeaAnEgM/0igctutrzz4wiS916Dm6rHIelCNVufbYiZZQCw2BX7vUq3
         dkS2llKBvWZ+AAj561GQRmuRJB5mf/OyseHzwZ1Md5//m0w4e1QpezEuNj5spVkG220Q
         Ul7TD/SlLXMIxqawKMJywOF2+YjEyon6rDvvuRQ+Pk2aIfIXZmBOpDizP6BMdTS+ZrSq
         n5WzpfJhFCOLdC+zO7RQNhM+s266UPR9+Hpb84BjWaJ1DqgTFKoEjHa811TJAZALv4RN
         yI2A==
X-Forwarded-Encrypted: i=1; AL+hErF6xeAYV8g/DaIGtcFQEnQz/cHpsDCkR0Tk24crN109nYbkqFr//DfCKrcxZuCF25Xau57OVJMO+wsM+V0ZpA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHCqbuXBwfws7fbL7InB84nezwF1P3YifK0D8K1fCgXdqTjoUpz
	jeIW4IZvO9BbacB2z1LXZbHnAgf5k6ise84lT4O+yNjgutMGEuK7Rsn9a44oN84UFAwO8sdi7m6
	SJpH8lw==
X-Gm-Gg: AZFdTZe9LqtO8xIwED77qBXM6O3fTsuq9gU0kbzOj6Ah/m+tJGw9GcpwDBxzzqnT/Dr
	rwUTrdHYy+K3ezj6LF8g2GqojP9AvAMONed3K5RUwT6dkr2zmh3QR+Kh8VNHoxvKj4Q/dXcng+y
	Bsm+czWPWIsZA1H/8ylKcN8gNvOJl0yw4zCa/T75ijPyAtgQ53tFFMVyQceM6DYsqIrocjsOOsW
	sUYMX7Vlp9YmJmW2ivRvHkn6siaXzncxAxgTA5nm3E5Xz5Hrc6EgBUSb3ez+dZD6U3Tac+8M4Rc
	7+dDkh49AVPKKlfRiyeyOokgbmA0Ad6drRiahxm8BtucXhJGkDAmncaQI1JwNzau0EGDD8XcVsa
	qi1H2bNwG6k61yWM7WsGRx+IrlA5/WWg1MUQR7t5uH8tiQbeMZoFUtcxA9SB6j1HFNU7f3mhtQ1
	TuoobLaquGpSUwTm5ZY+Ql7ng6keQPDam+LS12KJW9ImaY6LoUx9AuFLdYu4Oy3mNtr/pJ//lG/
	UbbQfggF5tD6BPjJu6pAOaryBiVeGmCIC//YCjFoGPk9DdGHBRWBI/s8OcoquvOEvXtmU8YzlBE
	bq1BwPbW74bH2iR0cKTeR7MYkBTjpcot8q3QyyTMCvymzYr/+yN1uLozM3wqqt7X7c9dufubFeA
	1qcyG1p3ANbIyE0uYLkYxmg==
X-Received: by 2002:a05:600c:c107:b0:4bd:ceae:96c1 with SMTP id 5b1f17b1804b1-4bdcf85bcfamr232023095e9.3.1798418049031;
        Sun, 27 Dec 2026 16:34:09 -0800 (PST)
Received: from axion.fireburn.co.uk ([2a01:4b00:d309:1c00:caf1:6b20:8531:818c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1379f6f89sm33662206f8f.52.2026.12.27.16.34.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 16:34:07 -0800 (PST)
From: Mike Lothian <mike@fireburn.co.uk>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	baochen.qiang@oss.qualcomm.com,
	tvlad744@gmail.com,
	Mike Lothian <mike@fireburn.co.uk>
Subject: [PATCH ath-next RESEND] wifi: ath12k: wake the UMAC of WCN7850 before accessing its registers
Date: Mon, 28 Dec 2026 00:33:59 +0000
Message-ID: <20261228003359.3135784-1-mike@fireburn.co.uk>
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

ath12k_pci_read32() and ath12k_pci_write32() bring MHI to M0 before an
access, which only wakes the link. The UMAC may still be power collapsed.
An access to it is then a bus error in the target, on which the firmware
asserts:

  NOC_error_patch.c:294 NOC ERROR DETECTED

On a OnePlus 11 (SM8550) this happened in about one boot in 65, at the
first scan. The error registers saved in the firmware dumps hold the
address 0x4408c. That matches the TX bank register at 0xa4408c, which
ath12k_dp_tx_get_bank_profile() writes when the vdev is created.

Request the UMAC through the wake register and wait until the target
reports it awake, as hif_force_wake_request() of the vendor driver does.
That driver reads the state from 0x1e04040 and waits for the value 2. The
driver has had 0x4040 for this register, without using it. Reading that
offset returned all ones and the firmware crashed. The comments of the two
registers were also swapped.

Do this for WCN7850 only. QCC2072 shares its ops so far and may need the
same, but this is not tested there.

To test this, the bank register was written at random intervals, with and
without the wake. Without it the firmware crashed in 4 of 4 runs, within
105 writes once the intervals were up to 2 ms. With it there was no crash
in 41200 writes at intervals of up to 200 ms.

Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Assisted-by: Claude:claude-opus-5-6
---
Resent as plain text, as the lists rejected the first copy for its HTML.
The patch is unchanged.

The tests ran on a v7.3 based tree with board patches for the phone. On
ath-next this version is only build tested.

Vladyslav: your WCN7880 reports the same "NOC ERROR DETECTED" [1]. This
patch may not help there, as it does nothing before the firmware is up.
The failing address was in the RDDM dump here, in the error registers the
firmware saves, so a dump from your device may show what it accesses.

[1] https://lore.kernel.org/all/20261112110412.1941-1-tvlad744@gmail.com/

 drivers/net/wireless/ath/ath12k/pci.c       | 19 +++++++
 drivers/net/wireless/ath/ath12k/pci.h       | 14 ++++--
 drivers/net/wireless/ath/ath12k/wifi7/pci.c | 56 ++++++++++++++++++++-
 3 files changed, 85 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/pci.c b/drivers/net/wireless/ath/ath12k/pci.c
index d238603f6..4befaa239 100644
--- a/drivers/net/wireless/ath/ath12k/pci.c
+++ b/drivers/net/wireless/ath/ath12k/pci.c
@@ -1213,6 +1213,7 @@ u32 ath12k_pci_read32(struct ath12k_base *ab, u32 offset)
 {
 	struct ath12k_pci *ab_pci = ath12k_pci_priv(ab);
 	u32 val, window_start;
+	bool umac_awake = false;
 	int ret = 0;
 
 	/* for offset beyond BAR + 4K - 32, may
@@ -1222,6 +1223,11 @@ u32 ath12k_pci_read32(struct ath12k_base *ab, u32 offset)
 	    offset >= ACCESS_ALWAYS_OFF && ab_pci->pci_ops->wakeup)
 		ret = ab_pci->pci_ops->wakeup(ab);
 
+	if (test_bit(ATH12K_PCI_FLAG_INIT_DONE, &ab_pci->flags) &&
+	    (offset ^ ab_pci->reg_base->umac_base) < WINDOW_RANGE_MASK &&
+	    ab_pci->pci_ops->umac_wakeup && !ret)
+		umac_awake = ab_pci->pci_ops->umac_wakeup(ab);
+
 	if (offset < WINDOW_START) {
 		val = ioread32(ab->mem + offset);
 	} else {
@@ -1249,6 +1255,9 @@ u32 ath12k_pci_read32(struct ath12k_base *ab, u32 offset)
 		}
 	}
 
+	if (umac_awake)
+		ab_pci->pci_ops->umac_release(ab);
+
 	if (test_bit(ATH12K_PCI_FLAG_INIT_DONE, &ab_pci->flags) &&
 	    offset >= ACCESS_ALWAYS_OFF && ab_pci->pci_ops->release &&
 	    !ret)
@@ -1261,6 +1270,7 @@ void ath12k_pci_write32(struct ath12k_base *ab, u32 offset, u32 value)
 {
 	struct ath12k_pci *ab_pci = ath12k_pci_priv(ab);
 	u32 window_start;
+	bool umac_awake = false;
 	int ret = 0;
 
 	/* for offset beyond BAR + 4K - 32, may
@@ -1270,6 +1280,11 @@ void ath12k_pci_write32(struct ath12k_base *ab, u32 offset, u32 value)
 	    offset >= ACCESS_ALWAYS_OFF && ab_pci->pci_ops->wakeup)
 		ret = ab_pci->pci_ops->wakeup(ab);
 
+	if (test_bit(ATH12K_PCI_FLAG_INIT_DONE, &ab_pci->flags) &&
+	    (offset ^ ab_pci->reg_base->umac_base) < WINDOW_RANGE_MASK &&
+	    ab_pci->pci_ops->umac_wakeup && !ret)
+		umac_awake = ab_pci->pci_ops->umac_wakeup(ab);
+
 	if (offset < WINDOW_START) {
 		iowrite32(value, ab->mem + offset);
 	} else {
@@ -1297,6 +1312,9 @@ void ath12k_pci_write32(struct ath12k_base *ab, u32 offset, u32 value)
 		}
 	}
 
+	if (umac_awake)
+		ab_pci->pci_ops->umac_release(ab);
+
 	if (test_bit(ATH12K_PCI_FLAG_INIT_DONE, &ab_pci->flags) &&
 	    offset >= ACCESS_ALWAYS_OFF && ab_pci->pci_ops->release &&
 	    !ret)
@@ -1609,6 +1627,7 @@ static int ath12k_pci_probe(struct pci_dev *pdev,
 	ab->fw_mode = ATH12K_QMI_FIRMWARE_MODE_NORMAL;
 	pci_set_drvdata(pdev, ab);
 	spin_lock_init(&ab_pci->window_lock);
+	spin_lock_init(&ab_pci->umac_wake_lock);
 
 	ret = ath12k_pci_claim(ab_pci, pdev);
 	if (ret) {
diff --git a/drivers/net/wireless/ath/ath12k/pci.h b/drivers/net/wireless/ath/ath12k/pci.h
index 70952a52a..0cad787a5 100644
--- a/drivers/net/wireless/ath/ath12k/pci.h
+++ b/drivers/net/wireless/ath/ath12k/pci.h
@@ -20,10 +20,11 @@
 #define PCIE_Q6_COOKIE_ADDR			0x01f80500
 #define PCIE_Q6_COOKIE_DATA			0xc0000000
 
-/* register to wake the UMAC from power collapse */
-#define PCIE_SCRATCH_0_SOC_PCIE_REG		0x4040
-
 /* register used for handshake mechanism to validate UMAC is awake */
+#define PCIE_SCRATCH_0_SOC_PCIE_REG		0x01e04040
+#define PCIE_SCRATCH_0_UMAC_AWAKE		2
+
+/* register to wake the UMAC from power collapse */
 #define PCIE_SOC_WAKE_PCIE_LOCAL_REG		0x3004
 
 #define PCIE_PCIE_PARF_LTSSM			0x1e081b0
@@ -105,6 +106,9 @@ enum ath12k_pci_flags {
 struct ath12k_pci_ops {
 	int (*wakeup)(struct ath12k_base *ab);
 	void (*release)(struct ath12k_base *ab);
+	/* true if the UMAC is held awake and has to be released */
+	bool (*umac_wakeup)(struct ath12k_base *ab);
+	void (*umac_release)(struct ath12k_base *ab);
 };
 
 struct ath12k_pci_device_family_ops {
@@ -135,6 +139,10 @@ struct ath12k_pci {
 	/* protects register_window above */
 	spinlock_t window_lock;
 
+	/* protects umac_wake_count and the wake register */
+	spinlock_t umac_wake_lock;
+	unsigned int umac_wake_count;
+
 	/* enum ath12k_pci_flags */
 	unsigned long flags;
 	u16 link_ctl;
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/pci.c b/drivers/net/wireless/ath/ath12k/wifi7/pci.c
index 6dc674e04..686721743 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/pci.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/pci.c
@@ -4,11 +4,13 @@
  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
+#include <linux/iopoll.h>
 #include <linux/pci.h>
 
 #include "../pci.h"
 #include "pci.h"
 #include "../core.h"
+#include "../debug.h"
 #include "../hif.h"
 #include "../mhi.h"
 #include "hw.h"
@@ -28,6 +30,9 @@
 #define TCSR_SOC_HW_VERSION_MAJOR_MASK	GENMASK(11, 8)
 #define TCSR_SOC_HW_VERSION_MINOR_MASK	GENMASK(7, 4)
 
+#define ATH12K_PCI_UMAC_WAKE_POLL_US	50
+#define ATH12K_PCI_UMAC_WAKE_TIMEOUT_US	(60 * USEC_PER_MSEC)
+
 static const struct pci_device_id ath12k_wifi7_pci_id_table[] = {
 	{ PCI_VDEVICE(QCOM, QCN9274_DEVICE_ID) },
 	{ PCI_VDEVICE(QCOM, WCN7850_DEVICE_ID) },
@@ -56,9 +61,58 @@ static void ath12k_wifi7_pci_bus_release(struct ath12k_base *ab)
 	mhi_device_put(ab_pci->mhi_ctrl->mhi_dev);
 }
 
+/* M0 only covers the link. An access to a power collapsed UMAC is a bus error
+ * in the target, on which the firmware asserts.
+ */
+static bool ath12k_wifi7_pci_umac_wake_up(struct ath12k_base *ab)
+{
+	struct ath12k_pci *ab_pci = ath12k_pci_priv(ab);
+	u32 val;
+
+	/* The handshake needs running firmware. */
+	if (!test_bit(ATH12K_FLAG_QMI_FW_READY_COMPLETE, &ab->dev_flags) ||
+	    test_bit(ATH12K_FLAG_RECOVERY, &ab->dev_flags) ||
+	    test_bit(ATH12K_FLAG_CRASH_FLUSH, &ab->dev_flags))
+		return false;
+
+	spin_lock_bh(&ab_pci->umac_wake_lock);
+	if (!ab_pci->umac_wake_count++)
+		iowrite32(1, ab->mem + PCIE_SOC_WAKE_PCIE_LOCAL_REG);
+	spin_unlock_bh(&ab_pci->umac_wake_lock);
+
+	if (read_poll_timeout_atomic(ath12k_pci_read32, val,
+				     val == PCIE_SCRATCH_0_UMAC_AWAKE,
+				     ATH12K_PCI_UMAC_WAKE_POLL_US,
+				     ATH12K_PCI_UMAC_WAKE_TIMEOUT_US, false,
+				     ab, PCIE_SCRATCH_0_SOC_PCIE_REG))
+		ath12k_warn(ab, "timed out waking the UMAC\n");
+
+	return true;
+}
+
+static void ath12k_wifi7_pci_umac_release(struct ath12k_base *ab)
+{
+	struct ath12k_pci *ab_pci = ath12k_pci_priv(ab);
+
+	spin_lock_bh(&ab_pci->umac_wake_lock);
+	if (!--ab_pci->umac_wake_count) {
+		/* flush the posted access before the UMAC may sleep again */
+		ioread32(ab->mem + PCIE_SOC_WAKE_PCIE_LOCAL_REG);
+		iowrite32(0, ab->mem + PCIE_SOC_WAKE_PCIE_LOCAL_REG);
+	}
+	spin_unlock_bh(&ab_pci->umac_wake_lock);
+}
+
 static const struct ath12k_pci_ops ath12k_wifi7_pci_ops_wcn7850 = {
 	.wakeup = ath12k_wifi7_pci_bus_wake_up,
 	.release = ath12k_wifi7_pci_bus_release,
+	.umac_wakeup = ath12k_wifi7_pci_umac_wake_up,
+	.umac_release = ath12k_wifi7_pci_umac_release,
+};
+
+static const struct ath12k_pci_ops ath12k_wifi7_pci_ops_qcc2072 = {
+	.wakeup = ath12k_wifi7_pci_bus_wake_up,
+	.release = ath12k_wifi7_pci_bus_release,
 };
 
 static
@@ -143,7 +197,7 @@ static int ath12k_wifi7_pci_probe(struct pci_dev *pdev,
 		ab->id.bdf_search = ATH12K_BDF_SEARCH_BUS_AND_BOARD;
 		ab->msi.config = &ath12k_msi_config[ATH12K_MSI_CONFIG_PCI];
 		ab->static_window_map = false;
-		ab_pci->pci_ops = &ath12k_wifi7_pci_ops_wcn7850;
+		ab_pci->pci_ops = &ath12k_wifi7_pci_ops_qcc2072;
 		ab_pci->window_reg_addr = WINDOW_REG_ADDRESS_QCC2072;
 		ab->target_mem_mode = ATH12K_QMI_MEMORY_MODE_DEFAULT;
 		/* there is only one version till now */

base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.98.0

