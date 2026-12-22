Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976507;
	b=gunve26PsqH1+gL6IvKonJ0K/QWRb/CivZXb4oSYjo+iblQSto9DTwxI2vIiZJxU9KTH
	 JL8GNUlfTtWj20l1pzUf+ffDFTUs/h3HP2jYzGyf3OMZXxEdMWJq9/SjS3xc86F5OCsTa
	 2J9Ct5BOzYpBVgg+iFp9Ps0ZDg8Em2ccyZm3YUSIuxAPRX5kzDRd5XRlc7aB74LCWSaDN
	 KMEn9hqJy3whcklGQbnkFS75/Jf6Ad5m9Gn9D2lvkI9b1xYVZlXoR0WztBn1ES1IJLQDD
	 +pPTZ65Z6yUjEjROp6FJmoU6JsYrwM2KLIclq5Wtg/DxopXQ1Wdkp7STZQ0pXn6rjdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xt/ldQXEJ1Il7aXbfGn8bMgDx0C9poaATzqnYxipCRU=;
	b=p12qGAInNwWhaMMyaa8qPqXvGhh9sCjh41BNI06zbiAMmOLafeNzYsfy4IBfbgN7GTl3
	 OhqWQ69jIxHAveyPPfLsFXC33CduoZYB/JAE518d6x0Y5n8NT50cNjPJkmPmTQkN2gg/Q
	 YuP8TdgUMX3wk4FYgf3IvtFt4B6gDxlVj4Inw3et81TONTWk8vlNw4NBlhSNbrJXQ5DmS
	 RSQFJb8sQRCIWnVnuqfOCl2EAjo59jOCQi8wKvTY/0+GfAVUq7VmHRM0i4jihl1biFpSV
	 f9Im9Q8Kp8IiTEFfSK4TXWMS++y7yPbKeYTNtHdjZU9TlMYRnd5blecjPECNq7E88LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=eZ+Ov+Ba;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71078606A684
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 21:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71078606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=eZ+Ov+Ba
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6d353b3a710so1293268a12.1
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 13:55:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976506; x=1798581306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xt/ldQXEJ1Il7aXbfGn8bMgDx0C9poaATzqnYxipCRU=;
        b=eZ+Ov+BaJ6eDc53Iv0MJsvFi1he/m53Q5vrTN8iTgVdDeCETBmN4yYcXdBBvd/xRFB
         S3Pqq/aok1UyyPwtMlSs3XCWL+7QLkPdDTT/ENeWKNa7ejlamj/Ht+SN9pd7zdMVz9uq
         wZwf+TckeFd7L3z7R9ZJJZMjLIKgQ6HRfkFGPdRjeqBBjEwI78o00YJ57e1Kj7/zrdxZ
         RjSHHCRanTk1tZ/zoiS/QGqLAf2dPtim3+zKa9HZJ++gLT9EbVtP6D/o1Lm7ahpeI2R/
         OBOkhxNLRmchYvQvTtG48PPaZMJE6JeqTcqs3os7me4MEffKTLZozTqrsyMjYuJ+/xmk
         dMHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976506; x=1798581306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xt/ldQXEJ1Il7aXbfGn8bMgDx0C9poaATzqnYxipCRU=;
        b=PAznfu+MLJ8L0EROlbRDlNtO/l0qv/Pl5fAgPDeUAAEkfzWErXVF2lofY6TGW6PkN/
         oKqKPZsg22VGTk/QHzoe1SKXOFDKgATSCMa/Bb2NT/ImPJFOwQky1KkrmSbsvvkFGWWl
         0DiFO5DekKXrbJHjHxZmQ8psrbIH7QBbvtFx1MQZX40YVRPZA7WelYynHXThO8fj0trg
         08qgw6EvHC0C7e/ezcAtiDk3xoqBreHFLlwr3BFZ0I+DzlACqgYNHItBncLbBBiFX0jR
         UtxSxYyRcuxyqUSXvBxBb1mbDdF4gEARFmoDsc+HInxDWtxTpSVDujgsTY5VB/9vbhCH
         wM1g==
X-Forwarded-Encrypted: i=1; AL+hErGUY/Bm0l8/7f40QIlGLKm9uV8GRC203tZbvwh3gSo2XLWvrsDdYCt2y+XwCv7LJ/DB7X0Wu6KKVzapNpNPBg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEXdxoByv75tjGZMuiNz/8gd50Lxdp/YHF2i7fU3AS1Gsqg7sPr
	Nxam/UvbVzyNtph5i1DgC1GBgZ7J8AoxKy2W4uZaNsfiO/RspjkcJqMy5AyqCTwZgQ==
X-Gm-Gg: AZFdTZeDbwawntYd0D5TNPMiTv7ygzEkshnatAEQ7r9aZ2D3E+ZCEA6D53A6hPhON9z
	eviUMfAFPErhTrW3xLJnKIwIQ57RyLuFZj1dv8XkBU2cwuIg0bCUirVEowrpZmUM1SW7sMO7PyK
	L2V+dEjnwf97dJ2TKdFYWV/EVeYtRV4CBFjHORF9z6P8j21Mvkn0CKPbjZ0MkPd7+hR9Y3IviZc
	eAWbw32gXsehjIMCNiLfkdxMsfjOgozF50ZUAuiyg4Flz+l+jeI8nJr6sFpb9AGpKbrd05NVP6t
	e5B1OEzN6k0QdZWrnJl6xTIWUS8cii5e9TvqNsxiXrsTgUKTWIkEOW7WahS375/kCtnsQAAAZnB
	xH7f8/bXdN1Z8CjHBA/7cdXcBHNNQQqq7CsAgxXcsOuFJpyPsHcteQTSgbZAtnaCuqiVdW9ylW7
	PSdT+5X4Vvf08+o8QSmRTmJXqgz+voK6TrIp5VfEPOhVdCxmiooVHbltQJxAHJ+XtsAZJeRrenG
	rrIiw6VHiLR2VoDvYLa91FXi3h/uNguOPjxa8v5eGqlrcvt+ujf99FlPyhkqIvrMFn8aTxXde9S
	Ry/U6vx2jwyKOg7mD9ckZ7xZXRlyn7xdSgNYcgvY+vXmMU+sbn+6trS9JyAV+RwXpCVEJuRLoCp
	2mQZmz09YnBI4UuozbcpMJEIvrGqZiBsL+9xkUrQ6fa+Fz58DuwJavqbu1RcwNgummJUtr8bl+I
	zODh5qGFupvsTemnbjokZa/MGlgo1QuU+8gelwClN+snncltGGeCX25FgphYopikoRliKFg4koN
	eLzBH6s4swhm3TEc5wodGgIEDYZaKH8m69LHc+ESMu+NagunSdG8LKAf2ygTEcjUMZ3cXANZtoT
	O0BOWAw2t+rIBn0reEYoc2HWwQODX6eSyNSmOaNZQPCaW7iz7zTE
X-Received: by 2002:a05:6402:5110:b0:6bb:d63d:e29e with SMTP id 4fb4d7f45d1cf-6d2fcc61470mr2090902a12.5.1797976505705;
        Tue, 22 Dec 2026 13:55:05 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:04 -0800 (PST)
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
Subject: [PATCH ath-next v5 02/15] wifi: ath11k: keep the radios when a firmware recovery fails
Date: Tue, 22 Dec 2026 22:54:44 +0100
Message-ID: <20261222215457.2646267-3-julius@bairaktaris.de>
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

On a firmware crash recovery ath11k_mac_allocate() keeps the registered
radios, but the error paths of ath11k_core_start() and
ath11k_core_qmi_firmware_ready() still call ath11k_mac_destroy(). A
failed recovery thus frees an ieee80211_hw that mac80211 still uses and
leaves ab->pdevs[i].ar NULL. A frame bridged to the radio then follows
the freed hw:

  Unable to handle kernel paging request at virtual address
  ffffff8316cfd480
  pc : sta_info_hash_lookup+0x4c/0xe4 [mac80211]
  Call trace:
   sta_info_hash_lookup+0x4c/0xe4 [mac80211] (P)
   sta_info_get_bss+0x1c/0x78 [mac80211]
   ieee80211_lookup_ra_sta+0x124/0x14c [mac80211]
   __ieee80211_subif_start_xmit+0xb8/0x3a0 [mac80211]
   ieee80211_subif_start_xmit+0x50/0x750 [mac80211]
   dev_hard_start_xmit+0x98/0x120

and driver removal dereferences the NULL ar:

  Unable to handle kernel access to user memory outside uaccess routines
  at virtual address 0000000000000000
  pc : ath11k_dp_rx_pdev_free+0x34/0x12c [ath11k]
  Call trace:
   ath11k_dp_rx_pdev_free+0x34/0x12c [ath11k] (P)
   ath11k_dp_pdev_free+0x4c/0x84 [ath11k]
   ath11k_core_deinit+0xdc/0x168 [ath11k]
   ath11k_ahb_remove+0x30/0x90 [ath11k_ahb]

Destroy the radios only when ATH11K_FLAG_REGISTERED is clear, as
ath11k_mac_allocate() does.

ath11k_core_pdev_create() has the same problem with the registration.
During a recovery ath11k_mac_register() and ath11k_debugfs_pdev_create()
return early, but when a later step such as ath11k_spectral_init() or
ath11k_cfr_init() fails, the error path calls ath11k_mac_unregister()
and ath11k_debugfs_pdev_destroy(). The first unregisters the radios
from mac80211 while ATH11K_FLAG_REGISTERED stays set, so driver removal
unregisters them a second time. The second removes the debugfs tree of
the device with the macN directories, while ar->debug.debugfs_pdev
keeps pointing to the removed directory; the next recovery's
ath11k_spectral_init() and ath11k_cfr_init() create their files under
it. Undo both there only when ATH11K_FLAG_REGISTERED is clear as well,
which is when this call did them.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: 0366f42640a4 ("ath11k: Move mac80211 hw allocation before wmi_init command")
Tested-by: Christopher Griffin <christophergriffin05@gmail.com> # IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 767210dcfdbe8..f7afdd5e01b61 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2074,11 +2074,13 @@ static int ath11k_core_pdev_create(struct ath11k_base *ab)
 err_thermal_unregister:
 	ath11k_thermal_unregister(ab);
 err_mac_unregister:
-	ath11k_mac_unregister(ab);
+	if (!test_bit(ATH11K_FLAG_REGISTERED, &ab->dev_flags))
+		ath11k_mac_unregister(ab);
 err_dp_pdev_free:
 	ath11k_dp_pdev_free(ab);
 err_pdev_debug:
-	ath11k_debugfs_pdev_destroy(ab);
+	if (!test_bit(ATH11K_FLAG_REGISTERED, &ab->dev_flags))
+		ath11k_debugfs_pdev_destroy(ab);
 
 	return ret;
 }
@@ -2232,7 +2234,8 @@ static int ath11k_core_start(struct ath11k_base *ab)
 err_reo_cleanup:
 	ath11k_dp_pdev_reo_cleanup(ab);
 err_mac_destroy:
-	ath11k_mac_destroy(ab);
+	if (!test_bit(ATH11K_FLAG_REGISTERED, &ab->dev_flags))
+		ath11k_mac_destroy(ab);
 err_hif_stop:
 	ath11k_hif_stop(ab);
 err_wmi_detach:
@@ -2316,7 +2319,8 @@ int ath11k_core_qmi_firmware_ready(struct ath11k_base *ab)
 
 err_core_stop:
 	ath11k_core_stop(ab);
-	ath11k_mac_destroy(ab);
+	if (!test_bit(ATH11K_FLAG_REGISTERED, &ab->dev_flags))
+		ath11k_mac_destroy(ab);
 err_dp_free:
 	ath11k_dp_free(ab);
 	mutex_unlock(&ab->core_lock);
-- 
2.53.0

