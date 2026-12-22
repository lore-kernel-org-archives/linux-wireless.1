Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976505;
	b=18TS/dq0dNpoCrPHfssLxPW2f//oY+V5N/PDoz0QDP0qbq9qVoK77KtsaRoZiwZAHpMi
	 FPUwFNx2DP2/qpFZkl/8YAnq6OdB2dyDTJT9bnR7JAjy1e9Xj3g/WV7qtDml7ojSzLJSH
	 iKpf/ISsglaTAlOfvmbCsXZtolXKrmK70w7dbz9zHIf/HJ5oALz0hwvUeLDFUJYVkd8Xe
	 G7ArxAgcdU7LSzwJRsTPQuCFmf009MDd0g3uuu1uuAMrR/kDKjoiT75yLIFN45UBl6iU1
	 UWpy0ntdkg3ctCsTmTSF0wakljV/LXDPR+jpzmr6CMwpmcquotHQQYfmo6WqPm75eQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/5ddTZNX36qn//rZAK2Vn8SOoMhc+SWGHIYQSqBMRBE=;
	b=cW9N2UqjlNQ6QzXK3Z23/tMn/t+iM1Dx9VcEZFU0ViSOumUpVk9beORTZQEDXzjOTCUr
	 uyMUn1AraHpLSIT46LQFkCyCI1aq5CMFV4q3hZ5nqHQsdP4Zp2vmf8HNWGyAHU6b0L4bn
	 Yh9yab0QqGAemlAzkcxsey7sAn9QM0jz0cHF8JohOhAPBiIhbj6hpNStiYY3nSxC+iv95
	 zDFNSrE/wzk7syy3UzG4LyN0OcNFzHo3uekEwrQlcageEirhVPaVEMHAXcLMvid5Dv+Je
	 jfqwTmHRZSZCQvu+qo5N4m/HEqNF0EyKUNAubPdnbyDazWu2H5K4y5ItjmgmuFlCdMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cMC1eERT;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C681B606A33A
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 21:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C681B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cMC1eERT
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c56c8410f28so263378666b.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 13:55:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976503; x=1798581303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/5ddTZNX36qn//rZAK2Vn8SOoMhc+SWGHIYQSqBMRBE=;
        b=cMC1eERToX8L7bRuW7eIdk94uD8y8iHM3Mu1cwYFR+slqpH81f0QFCXIowvPFvEF4s
         93+dN6KOvWOGRmO5o0kPQOU9Y91jyAplca6Ro08VCjqrwFLxrnLNn09NgxTMQwYNhUF1
         tkWeas4lSk9co8RHjCLdg8o6pkR07xaKPm0P33/p6upW+jWZsNKPFN2fGJiOpQGel7sc
         aUBvb/BMiY5fJ3cAsTM4riXCrDnNqzBqjpFb/2rgqgsWldRDCr+oePGXDGb089X5y0o9
         e3+yQIHxBqLUAUSAxZVSbI4eIkQ0acqWVVkVBJ7aZo1ek6k9TqXK/PMyAqgyiCHZmN1+
         506A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976503; x=1798581303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/5ddTZNX36qn//rZAK2Vn8SOoMhc+SWGHIYQSqBMRBE=;
        b=Bd2e4Q/4zUhTON/OkgnwVu7djbZZ6cFhnlHTOeKrxubZLNT3P5S7+5rICcgT6/hwRp
         aK97I/FcFyxXLHMKflgei7GDJIJcQdxjRSlX6yuoTEuog9xF9/QfRw1q/ydEaTKQoqcM
         FYyuwXn77miyXnWvJw7Ib8sO6S6eRCCbF6TbueLIZl3B6ipAGjKCL6E6osEaFkKFWq9H
         /aNRLjrjghJQLv+UwhafW84ct/jyYfniUO7JgEiZAl6eqgVDp2KtFIvk+PcIuL/4IgqB
         demZJ5ncGSPf4XH235fTY72RoxUrv1aTjIN6GyJFTm/NIKZLb7ezLbcLnt5Susgixz0Y
         G2gA==
X-Forwarded-Encrypted: i=1; AL+hErFEt1TbUxlFGIuTGMYqMmBmDiHCenfOFfBXUnB2J2CjD1gYGsqvGqpIuUHUlLPi9BmLDi2FvQouy0h+BxxsBA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEWQDoPNRBlUQueIaqRWboIwtibiEQKpm7qpSw0G37Gw+pdLJ/r
	gBAE4UJB+UxsHu+bg4kO94ZNLDUGTm75hqNI2PiTL4kLeGggQKKThmgl0GIJyU9UIA==
X-Gm-Gg: AZFdTZcFnqILAvHOGHIaiD1GeTQtPiH1eKlPqc9h/kX8vz4vLLj0GVDn+cVboSs4xtO
	SdIW/YgxjWJ0QaknT8A20H0CSySzEFVoXLdlp+4ay5hrWL3mHhCYNlkT7b39LEDoTkjGL5fBmAv
	hJlLh7gRCKOZPZ9YkkHplLO4pYkpgKAQ7cPhNmb2EckqtKctxm21O3aL9/sy4/mHdveyJAzC4RI
	Ak7jn7RLVqmKVahUShMeN30+1RGCUMrylAuTu/U/qTaZM0+vWdO5YiFZrxlQ0sVSPyF1ejUlbBJ
	WZf1E/omICm6sWtoLzr0Vu9XXRFJZYZz5d2vLJRYKU6c7NmH3Z3MydMeSKFcW9fW2UYKvJHgLYg
	H+t9bpVvtlH7TLOi6XlrZSmpdcCw8XJjB8vZJ95vsy4KU4qPBfTWOVhNXSKrTGxINpW15WgiwML
	2OEWziWUQJX6VBRGdkzBp/+5OZ1UYOWDctXt7iy6vW9DS20Cvg8/aKu3jM8lnjozKpTsqC3WSE3
	8Tk/5u67cQ/n6eomMr4jpAZZsdIltYEH1aByz6HXXXar4a9502FOKWEXUIAq/Q5zQ+O+JyCrPF1
	YMlPypudgTiFDVf5KtZrBim3fPDACuD/IeJKDVwTBiEwgznw68p9OqH1M68fO2icl7MRbYDQFfp
	vEpysGDG9lmCIJa3SDwumv34qG/W+fG4KnMzVYoTpd0/dqQCU3oruZ5U8joWGKgf3IrLI/+j8aI
	JsuEVmljJSsCkINplCrH2E40FeR1ZRIv1LDgRqBzZv1/0s7BjUr0lQyOLxUDl5EO68erZ+AQVov
	b2Lh81pBwDrQipRn6mLgIHL13VGmFWvSp3kpo26WOl9WY40FdKjKBfDm0GAc3zptJwcgF4+dEzu
	fId+bUjwnKqJCKVYsP4i/Jdcve1STN8=
X-Received: by 2002:a17:906:c142:b0:c52:6be9:86fc with SMTP id a640c23a62f3a-c59e141d814mr354514366b.32.1797976503117;
        Tue, 22 Dec 2026 13:55:03 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:02 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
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
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH ath-next v5 01/15] wifi: ath11k: initialise the CE descriptor waitqueue once per device
Date: Tue, 22 Dec 2026 22:54:43 +0100
Message-ID: <20261222215457.2646267-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222215457.2646267-1-julius@bairaktaris.de>
References: <20261222215457.2646267-1-julius@bairaktaris.de>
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

Firmware crash recovery reinitialises tx_ce_desc_wq in
ath11k_connect_pdev_htc_service(), reached through ath11k_core_start()
and ath11k_wmi_connect(), while a WMI command on a device without credit
flow can still sleep on it in ath11k_wmi_cmd_send(). finish_wait() then
unlinks the waiter from the reset list head:

  list_del corruption. prev->next should be ffffffc084293648, but was
  ffffff80075109a8. (prev=ffffff80075109a8)
  WARNING: CPU: 2 PID: 1782 at lib/list_debug.c:62
  __list_del_entry_valid_or_report+0x134/0x174
  CPU: 2 UID: 101 PID: 1782 Comm: hostapd
  Call trace:
   __list_del_entry_valid_or_report+0x134/0x174 (P)
   finish_wait+0x68/0xb8
   ath11k_wmi_cmd_send+0x150/0x2f4 [ath11k]
   ath11k_wmi_vdev_set_param_cmd+0x64/0xd8 [ath11k]
   ath11k_mac_op_bss_info_changed+0xe8/0xf6c [ath11k]
   drv_link_info_changed+0x128/0x180 [mac80211]
   ieee80211_link_info_change_notify+0xe0/0x100 [mac80211]
   ieee80211_change_bss+0x1bc/0x250 [mac80211]
   nl80211_set_bss+0x1a0/0x328 [cfg80211]

Initialise the queues once in ath11k_core_alloc().

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: f951380a6022 ("ath11k: Disabling credit flow for WMI path")
Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Tested-by: Florian Maurer <fmaurer@disroot.org> # IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)
Tested-by: Christopher Griffin <christophergriffin05@gmail.com> # IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c | 5 +++++
 drivers/net/wireless/ath/ath11k/wmi.c  | 1 -
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index b58dce1332449..767210dcfdbe8 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2744,6 +2744,7 @@ struct ath11k_base *ath11k_core_alloc(struct device *dev, size_t priv_size,
 				      enum ath11k_bus bus)
 {
 	struct ath11k_base *ab;
+	int i;
 
 	ab = kzalloc(sizeof(*ab) + priv_size, GFP_KERNEL);
 	if (!ab)
@@ -2770,6 +2771,10 @@ struct ath11k_base *ath11k_core_alloc(struct device *dev, size_t priv_size,
 	INIT_LIST_HEAD(&ab->peers);
 	init_waitqueue_head(&ab->peer_mapping_wq);
 	init_waitqueue_head(&ab->wmi_ab.tx_credits_wq);
+
+	for (i = 0; i < ARRAY_SIZE(ab->wmi_ab.wmi); i++)
+		init_waitqueue_head(&ab->wmi_ab.wmi[i].tx_ce_desc_wq);
+
 	init_waitqueue_head(&ab->qmi.cold_boot_waitq);
 	INIT_WORK(&ab->restart_work, ath11k_core_restart);
 	INIT_WORK(&ab->update_11d_work, ath11k_update_11d);
diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 82f85df481cbf..5f2412982229d 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -9102,7 +9102,6 @@ static int ath11k_connect_pdev_htc_service(struct ath11k_base *ab,
 	ab->wmi_ab.wmi_endpoint_id[pdev_idx] = conn_resp.eid;
 	ab->wmi_ab.wmi[pdev_idx].eid = conn_resp.eid;
 	ab->wmi_ab.max_msg_len[pdev_idx] = conn_resp.max_msg_len;
-	init_waitqueue_head(&ab->wmi_ab.wmi[pdev_idx].tx_ce_desc_wq);
 
 	return 0;
 }
-- 
2.53.0

