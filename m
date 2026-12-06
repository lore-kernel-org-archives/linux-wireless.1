Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598286;
	b=a8H9zoRvf2ypoZPz8WeB51+U0RpdV0e9NPkNZsXB1VqB/59iv88yBkCVDyLAiVo5QeSE
	 ENJwFk1JfWTVCS0R406dinMrxsiNgwaxMB8g278YnQsZM+XZpkuXCigUO/5PRvoShydWl
	 OXr6dZI8MIMccpBk8Wv2wooBWw3k/tP9SDGaQ57Lq6DK9McyKIu7a/AuxUI95Fxy2uwS3
	 OG/DPbSAkxYogBMKksvIU7Ao79LrT+CVKhNOIzhAQRYPBqig3bJmwFx7z0ihV1lZq6DBy
	 NtKW5PkB6CRl9jUP224FFZ0sEX2YBUyLKjSfAwdPbbqJ8nH+AmpHKjnTxTZbmTIVVGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NbEd3Lyl9Tvknjpr1bcvvFJFctKnci6h1SjS4E6DF6I=;
	b=BTA3QjYcrtKOB6OBN+hM1T+FcKBVlXoHu26BsBw+VCg6SwrYwmhl3fqzMBILlcHFN/Yv
	 AK6KVX3wKeb0ovUEN5Kykr3t1WNvsJTUYrqbzCyQDQujTaxvyWtavd6Wsrs/2Vjianb6x
	 FqmJWCkUEMAEOlovb6MXrWvsXPjpf0JowddnMFae7PoanbZ42q42U8Y4m6VyMojQkFBWJ
	 X6R6FaCOJYbwbteE1zYRoPZ5GYntavNRMXMv5P6rLyKousKO7UAWQBoNTdtjry6uiifSY
	 DTkbbNAcFsblbLQiShTfccy6ioNA/ElLgtgzyI+H1icgSpwMkky1q8iiwnQ0xQ+x+jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ULBk0yED;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20AFB606A6AC
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 23:04:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20AFB606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ULBk0yED
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5545be0390so150870566b.2
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 15:04:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598284; x=1797203084; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NbEd3Lyl9Tvknjpr1bcvvFJFctKnci6h1SjS4E6DF6I=;
        b=ULBk0yED2iY9Bsf78wlkRHf2BAU46riI8ynIfhu4FFP/uUPN31pwzD2yNhncnlHvHP
         5v40tTwc1PLShtfMgjUqrR3zo4S5yhio/0z/PZM6iWWE3IUaQxl0viO8SMqypj//cE51
         0xS4CvNv3KiIeZ7eEHC+f2n4p73tgBneRr2hew/1dftRshdqXVB/Isq0NxSybHd/Vnyw
         jNq8IVkoWGloTh1m1wJjVna9pT5EY6BOTOIsRPjMpWeHnOkC9/qXb62ps9ccCqLwdo8+
         UZ4/ZdX7fRDF7Q28wGMHzQhKDXuHYBRdnX70N91NKuNZoCuozK85gXRvm4mcGMqYIx1A
         tT3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598284; x=1797203084;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NbEd3Lyl9Tvknjpr1bcvvFJFctKnci6h1SjS4E6DF6I=;
        b=IB+hEzfq0CPOLsB6gnHILgo0K5wxN6h6mR43AjZNRODDPipvvbH5mRZsfL4ESa6wGi
         Q9DzFO6I9I5mJr3pfZLm1hSvZU0rf/NtwDnhziD7ykSyS3pWtdQ+9IqgOQVrg/5xZWPm
         kohBv7GhSwXpTLxNy93HglMhesc0yjB9VpA744CJyMIpscB9MeMNBMRh/lNDJHbZSuz0
         rWOmhL0YVKipzRdjDqkAunNz+afF6iQrvpadfj+zpmWnQijHqDc8MQRnzxKCFJkrETxK
         G/JSZlp53N1mWD50q2ZPtF40kTSdkdGcODuFoPjsK7DKIVfvOC3dKhq9GHwlL7NOLONW
         ePvw==
X-Forwarded-Encrypted: i=1; AL+hErGFQQJeOsvbj2HjWZ2fAETIv1+GvX8p2zwXGwX69jTr40sOKs6G/pSOo3LGYvC6vM34+nyQei/cplsmKArl2g==@vger.kernel.org
X-Gm-Message-State: APuU4Z86cKk/8D+xV+QNNS6Xc4RH/fmMNj+yoPA/r5jl5sjKFGLcqJns
	RziVPgYL//9Qj6779AkypnSSCYl2Y75vIDFETE/LD8R7iVPR/9QbDUMWO8mYjJMaYw==
X-Gm-Gg: AZFdTZcvAc8MFaZNXyxs2Ys3ra9GYGNiOEKliWS2zoXxMKf52/miQjLJAgO6ce8A/kB
	8eG4J4wk4DIFZE2+sePAfqDcC0cnv9F/POhvwoeEIkQkipIqcFCZIkZr9nUlLa10HbDEw+ToLz0
	XoDN+apEEz6p3Xz89Ao1D9rFJcXfWN3c2Btho3lYE+CCwugyp0dj2br8Ej6fxA91yT/oOO9g66q
	dMo1gg6fwFWMXTmrIgyE4J7rs4G7E6zIRDxA8bt20ERPAUbt3ggR3xXWEcXrvA+pfzOQPqoLVpU
	HQh9dDdawHuAlcZHfiW0Z+iedcZkcMD3o5pfWYI5aiyue0YcSp57NBPiB/+Ljkr/RgQK8+52nFQ
	O6ccxFgdP+FJjRbE+La7ZEQ9bHjj727HrnSjRKxSxMvMS1G5ggElfz74xPB9vAKrOucb9v5Nfc5
	AXGjxjfqK4EtXRWyvO3gbIQDKWGXc3LwxaiqvVKaUW0NWL4A10DU61SnxYC6OK2ZG0ih9FwcOj8
	JIi52iUT0h6F+oeuNqSzfydZQh+O/pua6GA5bOpzzOyA7zDdD/42BKyrXH9dI6GmC+zb07bMNM4
	3bLejw4CZkHaRGYJ/x/+cFxqKzUnl+FyhWeJgbiVvNDk0YT5yb7Adbq8ezqhIHCc8K2qWaj4Kmo
	+t1C32Sa+vpYjywceyPcbwwYPyTGKeF43bu0Y3wFhbIofL2Iffr9/LoDGeSATtuTTlAiqJHGklv
	y4gqMMw5FN6ZcRmcAHhnQp8EBiYdYt/r95u0Di5gTeiA2kPyt/MxSk9eFkv+keXfVA3+fjQ7I8J
	i7FuwTf+XfIXGCgNR7KBtO5EdablYMRwdqftGyOL2n7lH2HX/z+WV0Nho34olY664iSYWgMUbHg
	5QPwlQM8GRx/3Vs4SOVTeW3JzG262GYyOoxETFWJvyI=
X-Received: by 2002:a17:907:fd17:b0:c46:6a50:40c2 with SMTP id a640c23a62f3a-c52624b710amr538773066b.39.1796598284495;
        Sun, 06 Dec 2026 15:04:44 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:43 -0800 (PST)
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
	Wen Gong <quic_wgong@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>
Subject: [PATCH ath-next 04/13] wifi: ath11k: cancel the restart work on PCI removal and shutdown
Date: Mon,  7 Dec 2026 00:04:27 +0100
Message-ID: <20261206230436.620621-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230436.620621-1-julius@bairaktaris.de>
References: <20261206230436.620621-1-julius@bairaktaris.de>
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

ath11k_qmi_driver_event_work() queues restart_work when the firmware
reports FW_INIT_DONE after a crash. ath11k_ahb_remove_prepare() cancels
it, but ath11k_pci_remove() cancels only reset_work and dump_work, and
the QMI event work runs until ath11k_qmi_deinit_service(), after
ath11k_core_deinit(). A restart work queued before or during the removal
then runs ath11k_core_reconfigure_on_crash() and the mac80211 restart
against radios ath11k_core_deinit() has destroyed, or is drained by
destroy_workqueue() in ath11k_core_free(). ath11k_pci_shutdown() cancels
the same two works only, so a restart work there brings the device back
up while or after ath11k_pci_power_down() powers it down.

Cancel the QMI event work, which does nothing once
ATH11K_FLAG_UNREGISTERING is set, and then the restart work, in both,
before ath11k_core_deinit() and ath11k_pci_power_down().

Fixes: 13da397f884d ("ath11k: add support for device recovery for QCA6390/WCN6855")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/pci.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/pci.c b/drivers/net/wireless/ath/ath11k/pci.c
index a163168f36176..772eaccc758ba 100644
--- a/drivers/net/wireless/ath/ath11k/pci.c
+++ b/drivers/net/wireless/ath/ath11k/pci.c
@@ -1193,6 +1193,12 @@ static void ath11k_pci_remove(struct pci_dev *pdev)
 
 	cancel_work_sync(&ab->reset_work);
 	cancel_work_sync(&ab->dump_work);
+	/*
+	 * The QMI event work queues the restart work, and does nothing once
+	 * ATH11K_FLAG_UNREGISTERING is set.
+	 */
+	cancel_work_sync(&ab->qmi.event_work);
+	cancel_work_sync(&ab->restart_work);
 	ath11k_core_deinit(ab);
 
 qmi_fail:
@@ -1221,6 +1227,8 @@ static void ath11k_pci_shutdown(struct pci_dev *pdev)
 
 	cancel_work_sync(&ab->reset_work);
 	cancel_work_sync(&ab->dump_work);
+	cancel_work_sync(&ab->qmi.event_work);
+	cancel_work_sync(&ab->restart_work);
 
 	ath11k_pci_power_down(ab, false);
 }
-- 
2.53.0

