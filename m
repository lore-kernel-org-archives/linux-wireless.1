Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796197264;
	b=oSG2m9Onf+s/xp+cDsjYZLr0GybCbuSZwv0e/9pLNGCSRmYBeCjmkQGg/T1uj0YVLXgg
	 EMwe+8B1e7LhaD6I9ZQh6MljKFRyxclbnY+0ZSYSvJeTucbPto7QcKZUYr9zfG1KUFcFb
	 Ys7I7dHhYu6+NLSfvKhnLhFZG7b8JB/wB6jQgf3zJ8hNw8fniseLGLZncfDCGjjidNemW
	 Iy1My8oxjH93HhHuHFRHLDRMRyNxpRsLvcdT2+nqFlzA4SNImiOQIyMUYhp3ip3B1Ex69
	 ZTC4u80foCZfLjdSWrfgSKjGexx0ZxcHD7H2Tf5CHNC1sIaReHNSNVvlW2LTUIoe0tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ry66AGvM4eqdL7UuNUOygnpJrWk++WSo++zr6yQPjh0=;
	b=VpPECEGaDHbd0KitECkHkU2XyjGtadAgazSjvRHPQVugif0Gg1Bs1mseYduSs1FALxO0
	 gblOMUYZYM2pussXFiok9w2X+hrmFmDNEmspxo//qFbhLwf1TvwMU7oeE/FALHb1fRCUe
	 GDxEV38Ps16eMx3yuxCYnIaqPS56jih5SpEABjIdz9li8DKG9RvLXsp1Y9617dQijb3Nj
	 uZ13gYDynpFjgYfwOnmtYYY/xfnd9zosKjUVoNv4I0j7F5HY0MBgMrYooICbg8KwuqYtw
	 nq+Hb3lXOmAObDaeHM8mazIKHKE4Fkpe24U5VagoqZzQuozUriDNSeJjHr2fHJ61pVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rRwQH4yH;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABB36606A322
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 07:41:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABB36606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rRwQH4yH
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0918f9e6cso43299975ad.1
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 23:41:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796197263; x=1796802063; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ry66AGvM4eqdL7UuNUOygnpJrWk++WSo++zr6yQPjh0=;
        b=rRwQH4yHCSzEJ5LrxTZztD+PWN7B+erh9I8uIrvZ7dWmgnHhrMhyakS/fR3N7DJDBt
         qVkKGwY45KhVQuEQLzKK2tz6FYdJZXwX32rV+Ni8J5MF0M8tBwOp1z8ZRWNpcsLBnfLT
         ELInotTj/fBMISE5Rw+i9npAhKhrD5qNtSFfsoYXskWydaEWrRSuABjFVKR8CPD5wP+M
         7fdMVXeM97IQmdslhc0nn8GGVCKmlS8rIdO3tYo1zqxL35emMnSZR/I3sr0YLMBf5Tw2
         8rEaHSRqSF/ItHFrzBDWCMJEYUxmoCBFOpA3wfmMoNnHR3EYmX+ECOkC6k1nScSAx8Ee
         SpKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796197263; x=1796802063;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ry66AGvM4eqdL7UuNUOygnpJrWk++WSo++zr6yQPjh0=;
        b=MHRGLKe5KiMF4H/RiNyjyv4K1I857bdXA8yGl9BXHl+alwOMx9PNUHt36j0H3CrSv5
         aB7d9bikoGMRZn6W6hAVmQkSYQWEUvaZB6/8sDZyO0SXPXgZxGIVAu8JRMI2RmeQ7lXE
         e0cFBphCd3VEpTms3Zh+37hbF1Y1MBwXFaXgLdMASRrC0JknOmuxDaQvcJUJVLQUJ+3T
         3FVIT54eAQ/zSmRcesiY3zCf8Y5O2tlC1BzT07vAmqCkD+adKtepKT/Y8jgStnAl8mnD
         PSB3QTs85J+AVaCKXWhLiLEcPYcLpQIr3W6t4JuIEL3xxEUXfCIsrQ/7udoVULN9m+UU
         WRog==
X-Gm-Message-State: APuU4Z/sWTzahc+ozDoV9k80IxVVk7xfK+dJ0jcmsbieyh4i0qAXlVJH
	QaeNMerGaNhIaIhu1vGUa+56izPgZW0n05kFIrrJ6vsW2nXwG2VS8zCJpAi/dRBaU5tprw==
X-Gm-Gg: AZFdTZcCydNZxuaX879CEDc1NKVjbl3TDEH7nrV6PxmutsdAJ0uFqTCCPye69LlNrPq
	Ab75B99d5SE/OEbdlYM1bgOjWnOHwjaNnQDK78OvXfEayUYii4+OKdr7TCVLPWllXHYiwzzBv9P
	gGaXfB/eNfcB+HD2AbpEhZjrH2UyTQhCeacmI6SutzYZrUxLpYMGRZt5e0SkI4PwddP41rGhP8S
	73uTMmko7pJ2OQ+nskeB6+VJ4xYfIByqGbADgMAOG7GzZtYNsnfYedScBm/W7zsssSLxrbIRwaW
	TsR6bPp7NI27nM27BudemHI8gCyMDxSgUYI6QslXhhAy5RbFbKCSVwX2BK8t5as4UPW886zfaBG
	FDFWwqBB29WWHAnmkDqQHXPx6FuMYjg3EAPx76QunhG3xzlGG2/dDe/P6EbAx2R5Yfh2Ke37pw6
	xK6+UqOES23VhGO9eJnbXsKAQykyVKnQdVaXVg5evcXDUGCUSKR8JMBnJZb5Gizpbvygr7KG9qI
	SbzBLfqQB7UDEU2+YhT79GF/rJOlhe0++YYC+8ENA+ad2UhDh0Ozt//rVUWUI7VjVmdibqnS/AZ
	1/aCIIwjZSBK2Hbu6F3u4fWMc/ujZbQ47uoUCaD2lhde0B/W7wlimS6xbbrA2lc2x9UZCe58EA=
	=
X-Received: by 2002:a17:903:2f90:b0:2df:ad58:cf54 with SMTP id d9443c01a7336-2f03f2158a7mr359481995ad.34.1796197262751;
        Tue, 01 Dec 2026 23:41:02 -0800 (PST)
Received: from lenovo.localdomain (211-23-53-87.hinet-ip.hinet.net. [211.23.53.87])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c42a6sm198620915ad.23.2026.12.01.23.41.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:41:02 -0800 (PST)
From: Yu-Hsiang Tseng <asas1asas200@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Jeff Johnson <jjohnson@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Yu-Hsiang Tseng <asas1asas200@gmail.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	ath12k@lists.infradead.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH ath-next] wifi: ath12k: hold RCU read lock when dumping vdev and beacon fw stats
Date: Wed,  2 Dec 2026 15:40:58 +0800
Message-ID: <20261202074058.87337-1-asas1asas200@gmail.com>
X-Mailer: git-send-email 2.56.0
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

Commit 4498664e2d58 ("wifi: ath12k: use lockdep_assert_in_rcu_read_lock()
for RCU assertions") changed the assertion in ath12k_mac_get_arvif() from
WARN_ON(!rcu_read_lock_any_held()) to lockdep_assert_in_rcu_read_lock().
The old check was also satisfied by any non-preemptible context, the new
one only by rcu_read_lock().

ath12k_wmi_fw_vdev_stats_dump() and ath12k_wmi_fw_bcn_stats_dump() call
ath12k_mac_get_arvif() from the debugfs fw_stats open handlers with the
wiphy lock and ar->data_lock (spin_lock_bh()) held, but without
rcu_read_lock(). On a !PREEMPT_RT kernel with CONFIG_PROVE_RCU=y, opening
fw_stats/vdev_stats or fw_stats/beacon_stats is therefore expected to
trigger the WARN_ON_ONCE() in ath12k_mac_get_arvif(). PREEMPT_RT is not
affected, because spin_lock_bh() takes rcu_read_lock() there.

The warning is a false positive: link vifs are only torn down under the
wiphy lock, which both paths hold. Take the RCU read lock in the two
helpers anyway, as ath12k_mac_get_arvif() documents and as all its other
callers do.

The two callers were found by code inspection, following up on an
automated review of the above commit [1]. An AI coding assistant was
used for the analysis and to draft this patch and changelog.

Compile tested only.

Fixes: 4498664e2d58 ("wifi: ath12k: use lockdep_assert_in_rcu_read_lock() for RCU assertions")
Link: https://sashiko.dev/#/patchset/20260422180814.1938317-1-asas1asas200%40gmail.com [1]
Signed-off-by: Yu-Hsiang Tseng <asas1asas200@gmail.com>
---
I don't have access to the WCN7850 machine at the moment, so the splat
itself is not reproduced; the analysis is from reading the code. I'd
appreciate it if someone with hardware and a PROVE_RCU kernel could
confirm.

The review in [1] also claims a use-after-free in the fw stats RX path
on PREEMPT_RT. I don't think that one is real:
ath12k_wmi_tlv_fw_stats_data_parse() takes rcu_read_lock() around its
use of the arvif.

Build tested on x86_64 with CONFIG_PROVE_LOCKING=y and
CONFIG_ATH12K_DEBUGFS=y, W=1, no new warnings.

 drivers/net/wireless/ath/ath12k/wmi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index f41138a7c6..942a3a6cf0 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -8038,6 +8038,8 @@ ath12k_wmi_fw_vdev_stats_dump(struct ath12k *ar,
 	u8 *vif_macaddr;
 	int i;
 
+	guard(rcu)();
+
 	len += scnprintf(buf + len, buf_len - len, "\n");
 	len += scnprintf(buf + len, buf_len - len, "%30s\n",
 			 "ath12k VDEV stats");
@@ -8116,6 +8118,8 @@ ath12k_wmi_fw_bcn_stats_dump(struct ath12k *ar,
 	u32 len = *length;
 	size_t num_bcn;
 
+	guard(rcu)();
+
 	num_bcn = list_count_nodes(&fw_stats->bcn);
 
 	len += scnprintf(buf + len, buf_len - len, "\n");

base-commit: 92adc530e9b0c1f680a3b78326e069b55ccf2029
-- 
2.56.0

