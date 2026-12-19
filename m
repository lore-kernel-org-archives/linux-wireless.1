Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660010;
	b=IdWejluOGtjviynZpvJalqowA1SDJJ25Jzm+PSBvek92l/kp0XNeg8ULHukZjshvtyxL
	 O80NYJJ5jDS7XgDEE8ic4+X0W8irrjGnF2u0lvOnqLUCgXpBYrHwXpzLqVS9xg0IYCQ5L
	 ocQOa1rPYFrcv3MKohreW/yd2QocdWVxzjsmEAiCCmRSmpqtmjsvimARcHqpZtKfoQnZT
	 VzSKJjuiHwXMpaMcmXMlP7u85ca9SaucSRco1en37t+LZCv93gaabElU2f3jJ5AhujUiU
	 AUOu+d1MMnq8xE0sB2qCZ/uc5nGiLmAYAsO7PC/1zxaQ3QxO54yBu7/J34b4QFTLqrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=91QvSos4VAetDZuMpHXrTnXFj4AYBXrGx2wZ1jEwC54=;
	b=EwqkBJ24YtDNa2EmqZPGbrCa2wBQMLq2CMNb/mNPSiUMCzumsnXY3UXxFrK09Md9Om2d
	 NNUtg12xEIrbJYLrE9DvBhuTe1HGKKIYmUM8Zj+jL26f5+hAX+i5A3znTeG7pAMhBoJVM
	 1eWDo3l8C7a8ci0iK2NSkTYYjRmPYbVFTMEjYQatlLmg4GcrSfFQpGKuDu6aSzgw6yKI/
	 oqOllt7TTrYGkBg8RwlAjNRbW5N1qO5PG+CyVjSuFW64jQe9Tcgy+U8YumRMWkZq/ygI6
	 BaLZm2zHyL/SXnOzEz+EOYXdR0l6HAwWYgnICyxs+/9ugtu4PC1NnsD3qozsY8b2lOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZFuo6jCb;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF82D606A691
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 06:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF82D606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZFuo6jCb
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c525b413cceso471530466b.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 22:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660008; x=1798264808; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=91QvSos4VAetDZuMpHXrTnXFj4AYBXrGx2wZ1jEwC54=;
        b=ZFuo6jCb3L/ogVn8nO04V8Uc/AUuiqOdN021MlgOWny0mNCNyPUJge/T/+aRG1DtMq
         c/nsejYYdS0Edf/9EU8EPMOJfvoIEbldEroPKz3mZIGvaNpFmABSXBrgAUGnu3FSaB/8
         lNqiZSu0n4BPQcaRyIWXM1OSxNWFELgQ4cRbKL2DrgdkOr1h72PtY4xdep1DUwVGKUOn
         0V3Q1x7I0xtitULnth+DZ37W0g2Felgcq2dXI3vRr+/s9SVKy9cJU15nwOBYsO+GSCnT
         xqmfOsKzC9iH1L7xMmdX2Qnl5vkCAAyF81ErLTp3tvt6okhKEwb47KN+Q8yDexeEwqgk
         92zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660008; x=1798264808;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=91QvSos4VAetDZuMpHXrTnXFj4AYBXrGx2wZ1jEwC54=;
        b=W9EXYYfdccCskVMhmj3yRWZwN3WKBtekyDYfqJvfGdOQJVYJEsfkIg80SOc+j76b5u
         MOZEzhpxvrjmcnmpDzeIwaCjIxTNwolqTHp3ikEw3i2f/JaBobbhuM0ctfPODGwexk68
         hfByBn1Pd3YgOtXR4JxKNSe+7gxv5FNYT366g9QbfslgOEuzWGz8E56AzgHLQcmv/hPH
         Gua92+Kfk3ZVCoyYOYOFYBf4HRk+BYctBNb4nten3U9gm5dlRjpmIfR/ioiSnI4GUKUN
         12ddNs9sWFGW063OPaobCS6TFlCQ/8zBX2DAvVQuW7WsQMoyACGwyzCmE137Ed6LAVGh
         jf+A==
X-Forwarded-Encrypted: i=1; AL+hErFP89w9XEcVFokMZwY4bz76lWbWdQ+HvcOJy+sFAXJGQ7rC/ypERfG5/7q+BYu4sr/zePGla1sO2qTntKIntA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEZdh/4KDEA4HHrx8ZmPMkSV/pZMy1VbebMRDBoNJ46knv9Z+Bk
	GiR3PytTHnwSkeb+UbvmwvZ62hopglg+ioo2rFLX8N0YbaT8HZaLAFWcxPETEj7RYQ==
X-Gm-Gg: AZFdTZcdqEgoTPf6xVMksiit1H+bFKNSQSqgtK3setlc0CSVCUuf9tH+mMBxSVFtB3J
	7WafXarxWhDeSspJttWxDXdXv1C0fzmEfihvRm/PNUjv3AxqdXnoIFlQUD4bUro/RVBdUzViuQM
	j01RL2c8d8sR/0EUe3fnOulT5GKO+NNUhWxDcx6Umzb79X/l4GrXIk8DScUu8pIp6RVbBjYKb3d
	PAVs9DRg4aGXnRWWRLuYLo29ZEiHYR5D00Bu/TMOgWyU9qAhMBHSuiAJyF4fjO9WBZ+L5Px/j90
	oqD8T9AbQGjHewxt0gETWi5omKBy1LLg0EzT6Ih8zLa+KITGRHQi8CjLzPKr5PCN2M4JxYIvatZ
	ovw/RBKHAejpt+nRnG3ub+/1BRWKnZcz6bfBtYAmlIpqqFlL1Ku7OJpnWtIqEtcfxHzZeKppGEH
	aJW6wzug7/taaG1yHvT61fHMNyiDhJ76Ri3Io3F9lPIZTtUewGOPGNYrlpKK/CzQLvRdyPdshzZ
	KYKmVLRzXBTzwe8YtxazvFbTMpY/aq+RePOt6ztbWn6ySdlNn7JpFECVQaKoD6Q62jm9/L3C19H
	PQoBPc5ba9/XOqkS5BtkZXSbr6x7MgGp4jHXlSIAYlkC5pRWpTX81cUGbYs03IE9DKstU0QCnYm
	I6/rGn3hZmy5BmGNJpma99yti7+EotokHWXBgp5jB4m4YUE67JrO/QpusTKVUoZKW4ncN/ZwcbZ
	yWGWWrC/TDLEOmIr+1KSp0dVrVcB/iuDP3ZOTZfxwfAkeQ7+d8hO1tdVepAXqMRrxoi3SIdkH1m
	kWFCfjo9JSjZM9OSCsdMM9xKYWvASVdewi9EFIhBDIEQ4Kq8DPWi130XGayEfKhf/zhlTNJ0XjW
	FUBFyIPNxdfHPj7fjBQ75Cy40Cde+bWDaA==
X-Received: by 2002:a17:907:2dab:b0:c55:93b8:9deb with SMTP id a640c23a62f3a-c599c656a52mr32379066b.20.1797660008347;
        Fri, 18 Dec 2026 22:00:08 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:07 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	lkp@intel.com,
	Harshitha Prem <harshitha.prem@oss.qualcomm.com>,
	Harsh Kumar Bijlani <harsh.bijlani@oss.qualcomm.com>,
	Ripan Deuri <quic_rdeuri@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>
Subject: [PATCH ath-next v2 05/15] wifi: ath11k: clear is_reset before a reset ends
Date: Sat, 19 Dec 2026 06:59:46 +0100
Message-ID: <20261219055956.3803827-6-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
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

ath11k_mac_op_reconfig_complete() ends a reset by decrementing
reset_count and completing reset_complete, and only then clears
is_reset. A firmware crash reported in between queues a reset that finds
reset_count back at zero, does not wait, and sets is_reset; the late
store of the ending reset then clears it again. The new reset runs with
is_reset clear: ath11k_mac_op_start() does not wait for its firmware in
ath11k_mac_wait_reconfigure(), and ath11k_core_restart() treats its
restart as one without a reset and never ends it.

Clear is_reset and update fail_cont_count first, and order those
stores before the decrement with smp_mb__before_atomic(). The
atomic_inc_return() in ath11k_core_reset() is fully ordered, so a reset
that sees the decremented count also sees is_reset cleared, and its own
store wins.

Fixes: 13da397f884d ("ath11k: add support for device recovery for QCA6390/WCN6855")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: was 9/13; moved ahead of 7/15, whose locked end of a reset
    replaces the barrier, and applied to ath-next's reconfig_complete().

 drivers/net/wireless/ath/ath11k/mac.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..432abb6f5956f 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -9288,10 +9288,18 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 			 * the recovery has to be done for each radio
 			 */
 			if (recovery_count == ab->num_radios) {
-				atomic_dec(&ab->reset_count);
-				complete(&ab->reset_complete);
 				ab->is_reset = false;
 				atomic_set(&ab->fail_cont_count, 0);
+
+				/*
+				 * A reset that starts once reset_count is
+				 * down sets is_reset; order the stores above
+				 * before it. Pairs with the
+				 * atomic_inc_return() in ath11k_core_reset().
+				 */
+				smp_mb__before_atomic();
+				atomic_dec(&ab->reset_count);
+				complete(&ab->reset_complete);
 				ath11k_dbg(ab, ATH11K_DBG_BOOT, "reset success\n");
 			}
 		}
-- 
2.53.0

