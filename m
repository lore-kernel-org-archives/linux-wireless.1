Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410285;
	b=1QAK/UwenQQQ9H4QjejlvRHsXXjXN8To+TXWO9A9ImT1HWxSjKPv5ooe0/llhnXyt3RQ
	 8vhC0Bawmz9VTvdEAr0wdj4kCltDbuadYjlIDtAqL+SZ4jkfvb2hJ1VAGHd90dZdw9QU7
	 LuAfTptT8BE2OCePIOLyi2C89LD6KEiXbn/1YfnNhogVWmoECwQ9QM6ghLx56j6YNh7wG
	 8RN0ImdC3M8TuLjztD7oBuuTWbRluftZpTSE2kO7OZkShrDB6Y5t1fizLeUnQjqeiGjyF
	 fbmm4TPGTnqAxSKSjH8dy06K7+nk+OCOc8TrXnC3bi14MzHBjNO6NhufHnJ8mUeQQ0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=k/k6TO+PW87M89qc4/im/+kbSca9GMVJc6Jova6ZzuM=;
	b=tvJiSJRc+iSi67A9RrJjOto15yyttUu41FsziDABB442CWYUjpQn7umhyZ/ea8n73mf4
	 hHGJoF87hAHWQKhgk6k/XTt3RoUGNeRsK60AtHix5Ed7fD/EObHNDo2bMGSyMJsNZrm7Y
	 qUTQ1lBpzb8USilZc++ZTdqaO5o3juy43CsR7Jsc5eD5iAO12WbrPDLEfmAQNQNITLnSM
	 mDGTvRiVg/hNfnWJER26iw8aT8AuQckYCDgNO1+Utgth7uWW221NVdrAYXrs4jEPUihsm
	 kYE5hjyAZZS7aFxdb3wTKMDhC3Dm1zKKdFmvWfGD6l3cusiL3ymoiSjIgchvn6H6bzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bW7/slir";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E4D8606A32C
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 18:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E4D8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bW7/slir
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-385d8a00598so1745302eec.1
        for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 10:51:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410283; x=1797015083; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k/k6TO+PW87M89qc4/im/+kbSca9GMVJc6Jova6ZzuM=;
        b=bW7/slir/Z6PmgM76lnbYAhKlNiyxpWAEkjGdC1oz8k8lbUo7r3Vtj41SUBVsTE3/3
         GgcnQDvbzayX9d3h1EUEnYZE5bgT5wv7O+mdgSfzvnZdom0Vtv86D6H65aFuSd22G6yF
         UqDtNPTLeIzH4JrW0nFJuIw1NkwaGmrlKqtYmCbocbZ+VsPgWyIKROq6Yq+CYsus7+tT
         1TMxkfCzFYpVEgxlLTkia1ICcNMA3qS8UvD2eWanMRISRDpLCdpmittf/VytY9UvZjiQ
         NcJqJCjMdL0xDeuqIAhaqelxoGUKBt+BrFi9uXkE1N3Css3orLgnWcIEhRTOYHq0Blj4
         3zhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410283; x=1797015083;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k/k6TO+PW87M89qc4/im/+kbSca9GMVJc6Jova6ZzuM=;
        b=RKGLNk292Dan3iIaAlML/aciwzUaZq4QEQ20q0o+ggIp1Tax/l323IGD1PEtobZ8Rd
         n2rU5VW0eLMY2nvDMlkDyMod9qmevK6AAPLZQoceQfYsrVfatkbRlRqa8udHIkbVoTiv
         V/6nw2zMwhqDsOe79j9bnPWYw80i1MqUeZkxkl9KJEzIqggXZnG4gqRP0QWXp4/qC+xl
         g3fpC5Hu7E2NVR662udSv9flmv2U8hhJHvCJrwvYgLAQoyoX/TlWXWwg/W5XCOkmoDko
         M7iL+BEtlvs9pKjLo5zm11MfJlH04xuaerXBl2GoNRrsoOulGDFVfLE7Anru/VQ9H/NS
         Yc8g==
X-Gm-Message-State: AB4q+uEt6aTicWQ3z0vWUAZiNo6MFUxm4QV9oC44YFt7lDzRupNx9uOf
	L5Irf2Ccn+8EHIbLFcNEfsPZ71OhuooPOShvE21jJ0qjxuUCCFMm8gpO
X-Gm-Gg: AZFdTZcvR82SOopF+vihdd6EzTiRPqDxiA8XHK/Jj/25ttYbNFpdgC9z7pa5t7JC7V0
	hG0mT33Q6Jeu5J/6Cxgsjm2zBx38j+mYjuK6Dyx9ZRhdQba2yNsyw4Tdv5KO/lwhcR0mpKJ3ZHi
	Y+7XulMQiuH2fwaaWW5pF6+1PelXN/Ej8CLHNFbey0WxpAX7CkhiQ1UzmnUxWA/4ttTgIFCPG3a
	tIcXkepJLMFseHSGu7eEKIlFVGoe/CH+lSAjy5kDOF/KVymWDXq4wOtiR4Jno4ZqogwrrTzPw0b
	/zyluLTjPUVsYInE2mVg7ZH19KZlEuONnj8Fu1zqcWTToprCG2xffyVKRh0AkAfDTtclx14LmwS
	wM6+vOhsGnOreI42Vc+fXXFwQiY+qiR/TY/k/HYHVNxNzgInlul1fiQTudoXXjY0NUUoqxMj1qG
	h5vKKYyxeDmleUiEyAbTrsdvpYjTWn2uciGfrlkSlRlckeCPIyPQ8OXe1W0iDda5rFzxa//Wr1H
	x8XZar1WZNSsbEWv8R7lOOf7PjzDZNj8I0t3e8FJSuE2OsbCK01VU1vjEVmEavpW8PuQxA/hf2k
	NQJMB+kzfQqkUqy9GNe+se2hGTjl9XlqkcfXowfBqYnrIVI1VjXYVVSdQUTZDAYlllc=
X-Received: by 2002:a05:7301:5f8a:b0:387:4e3b:1f69 with SMTP id 5a478bee46e88-38752139c13mr3507412eec.14.1796410283222;
        Fri, 04 Dec 2026 10:51:23 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm10055587eec.20.2026.12.04.10.51.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:51:22 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH ath-next] wifi: ath11k: Hold the ring lock when returning a monitor link descriptor
Date: Fri,  4 Dec 2026 10:51:20 -0800
Message-Id: <20261204185120.1688129-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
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

ath11k_dp_rx_monitor_link_desc_return() writes an entry into a source
ring with ath11k_hal_srng_access_begin(),
ath11k_hal_srng_src_get_next_entry() and ath11k_hal_srng_access_end().
All three assert with lockdep_assert_held() that srng->lock is held, but
this function never takes it. On chips with rxdma1_enable (IPQ8074,
IPQ6018, QCN9074, IPQ5018) it is called for every link descriptor in
monitor mode, so a kernel with lockdep warns three times per call.

The ring it uses there, rxdma_mon_desc_ring, is only written by the
monitor path under pmon->mon_lock, so this is not a data race today.
The function would also pick wbm_desc_rel_ring on chips without
rxdma1, and that ring is shared with ath11k_dp_rx_link_desc_return(),
which takes srng->lock. No current caller reaches that branch.

Take srng->lock around the ring access, as
ath11k_dp_rx_link_desc_return() and ath11k_dp_link_desc_setup() do. Each
ring has its own lock class, so nesting it under the destination ring
lock held by the callers does not trigger lockdep.

The missing lock was found by a static check that turns lockdep
assertions into Clang context-analysis requirements on the callers.
Compile tested only.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by a compiler-based check, part of research at UCSB SecLab.
    A lockdep_assert_held() at the start of a function is turned into a Clang
    context-analysis requirement (__must_hold) on that function, and Clang 23
    with CONFIG_WARN_CONTEXT_ANALYSIS then checks every caller. No LLM was
    involved in finding the bug. The patch and changelog were drafted with
    Claude Opus 5.5. I reviewed the patch and take responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64, clang 23,
    allmodconfig). Not runtime-tested; I do not have this hardware, and I
    have not seen the warning myself.

 drivers/net/wireless/ath/ath11k/dp_rx.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b343a5..e3844bfb0dd5 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -4542,7 +4542,7 @@ int ath11k_dp_rx_monitor_link_desc_return(struct ath11k *ar,
 {
 	struct ath11k_pdev_dp *dp = &ar->dp;
 	struct dp_srng *dp_srng;
-	void *hal_srng;
+	struct hal_srng *hal_srng;
 	void *src_srng_desc;
 	int ret = 0;
 
@@ -4554,6 +4554,8 @@ int ath11k_dp_rx_monitor_link_desc_return(struct ath11k *ar,
 		hal_srng = &ar->ab->hal.srng_list[dp_srng->ring_id];
 	}
 
+	spin_lock_bh(&hal_srng->lock);
+
 	ath11k_hal_srng_access_begin(ar->ab, hal_srng);
 
 	src_srng_desc = ath11k_hal_srng_src_get_next_entry(ar->ab, hal_srng);
@@ -4569,6 +4571,9 @@ int ath11k_dp_rx_monitor_link_desc_return(struct ath11k *ar,
 	}
 
 	ath11k_hal_srng_access_end(ar->ab, hal_srng);
+
+	spin_unlock_bh(&hal_srng->lock);
+
 	return ret;
 }
 
-- 
2.25.1

