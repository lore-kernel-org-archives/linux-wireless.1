Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868509;
	b=5c7IzkuElKlDB+OQRTNK6instZBqzRjecH/M5YO3Hk05j8tImJ/Gp/nHYn2rSU7X0OiS
	 dmEP4fAbZH4+ks77J4T12og+2ck1JGZu1jUfK+dUgYBTMe1Qxn6csOUBWaeOZAJt8P4d3
	 AlLpMDpRwERr5+7KYwJJZo54JNV4hBoov/7dApyXEujezWycXpH+Vb6x1st3BL5AtTK+i
	 9TVHki3G7tmA6GBL3HIN9SuV869uCbBU3bHw90wPoG31gyXpRv8S+jFNQ9cfFlglO9R3t
	 9YD8qbIpl8bzNRF/+MA7as/KtWp7pv3Qq2YzfE26Gbnfuw2ZbIg2E+jf6nWUK2kYjig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868509;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=upW7ZDEMNIXiHz6cnv1qH84D4ow31qXbBcfQAwywt24=;
	b=ILDrmzht6xBa6uYX/DsFYITQXMnb43WRJcu6xEpnt8dOEPqgnUWcJNJLIm+eeL/CH+Ll
	 /zqTDy5CA+4hmh6tf1lizuX40P75qASCnZRZxsm7/shE5qZEiEDvLAHmorUYqMVwn03YF
	 U4OPFe0t4e2ZJxuuj2nYiLwQCdqJTi1xiTt9ZAmKhF+1Id0xjSsU3iLPKsEdNWJBjzF3w
	 vVvDmxk/NdS+uGA+m4nezgjaoeMzi1wJB86aXpJu3fdxCtJKQM4KElg5Fy6IcYVOeA4kq
	 EmhmFHwDn0RhJYC0QLapizaXRbQPepRnpFPCwr4I0ZpCpsFnbmaTTEh9G2DW1LZul3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JDsadXVy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fpVCLUxw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 096D0606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 02:08:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 096D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JDsadXVy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fpVCLUxw
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9JeDtl3562441
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 02:08:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	upW7ZDEMNIXiHz6cnv1qH84D4ow31qXbBcfQAwywt24=; b=JDsadXVye/cDOwoQ
	AAPXdYnjictfY1WFXqx1jCTEu/EHfmiCPFHHAG83vOwmZzXBbpHKignq+pXKBKD2
	VABtUfpLAINfNtFmgzSAUigxc5xAveiucl0idVv/p7UMmyCQVlXvlsEzRIHbgZsl
	UE0s/JZt5i72pu9o5+B8YqoCwph7y7UPOLkTsR6kn+6IFdmqvMkQdZ05yCPLtgHy
	bw5AAG4poOz+nkGTz1n2YeFF8kEreX0l9f+o1kX8TLN9393ndmRdnXGvfvEToiEt
	YoLyWOfuSI3d/i+/k3YvFXovF9EX3C0uNa22pjUwYxNsVWeqeY/OIxlhtXCCQNoF
	ufOJDg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfdbps59d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 02:08:27 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8d3a6306dadso154074b3a.3
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 18:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796868506; x=1797473306; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=upW7ZDEMNIXiHz6cnv1qH84D4ow31qXbBcfQAwywt24=;
        b=fpVCLUxwvaG1zWGQloIVl8gWYh9ROWdKoD/eyYLFVQxHZDv/NRH9o9meDj8acBgHwl
         S0GrTrgGJ2WqWVydfxnic6z74i8nm4SKCe6DcGQipVfIerWkVwD1WjRq/v2xEsuYnMMz
         G3XwX1bCCpp8cPI6tonxgLP5JWZI2r0GeZiCIIBya8dZrMO51wR5XEhFcabS8pVv3Vlx
         G4nGkKhdusdtFZPyC7sxFSEAxoZpxz+yoGZj8sF5vjuEEoQmetRYqHm+vI1FcTejBGai
         dZ0wg3yYjcMlWSiUGl4puPBO3FOiTQ8+nqwAmBy9uDmXK6KoMPHfzBwX2JWsr4APqjhz
         h04A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796868506; x=1797473306;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=upW7ZDEMNIXiHz6cnv1qH84D4ow31qXbBcfQAwywt24=;
        b=ZgCdtCAJbXoDPDg8hhHPdq7JgsPbR9q1nEDa+rr0tvntfWd9tskIMT4AnE9iIM1l2T
         BuioBJtQztJEO7PwtKOp6iAJkVkm2KWYHhLzyV1rl/ORQ5gpyPU5dnnLTV1bP69pm0mS
         EN8DE8urMHB/6tDLPcNdK2n3sK2xnL5p2U53KB6XzKVwRr0YbJlryCQY7MhwjA2MKSB3
         gyE0ITEBmFL1NvbY81kDqcnyLlUeujC5bfmjxg6C9zEFFS2ExVn9WZnHJqkWaa5Hiwvx
         cOjtlfMl8PUoN0fr6Say0s0VdGtQb8nxNpg9fAO+90TFa0E4F5NSjime0MJGmS8v6zfA
         LJDg==
X-Gm-Message-State: AB4q+uH1p47MAt624YewVTHML/ywDFFy62pbz+kUJFLdtGiwK/QRKSnu
	g24AbH+L5mjPWt3e9A7N+zxkq2hx2YxwQtAkxfaBfBxBeHdc1Z+sKgZFBXMhwYdYLUvelsLBOTa
	pNrlQKPKF5Y+PgmlIJ5n6Y/u5etx8TPQZ0E25qBq+VMP2wlPyHUHwV1fpad8i7Vfs/4qfj/itNO
	kuE1Dj
X-Gm-Gg: AZFdTZdzaLjr73CzMcvZWPpJNpqyST7IeuHVLZhNijclgAekIUazr51UVpSBANxGf+e
	4roPyKHUKV+FXEJKF+gjCb9XDcf+Qln4ohCmwb+LzIBOyKKCCBsFNN/L04LyUjc4muLnBiUc7Tr
	q6vhiWeH0SX80V3tdV6rFxizPYld3AdC7lbwSw96hE8bAcVnBEmkSxMBKuYO0CGb6gtxd7CkehG
	PzCaqhvulgW+O6mj5X1T9PSYMKilLrfVQeZhqGjMRHj2jrE+aLBE4KC657uOnEwV7g+pe2rxVjv
	wkw40Nv6ZpZUiaOeKFgJquzqQT6khGuErv0QdvYtwnc1E5SmpcvB72sx3HEi1lWkkSozcvhnUPi
	XTVUoDxlibPYGvjf/XZBLz6r2E5LReOHOTzoUW+BM+JOh4n0t2UXOIS1aKOBWNaYb+L/Q+Y3biF
	Jstp3LPugUEsVRWrTzOMoo4RYuc7tw
X-Received: by 2002:a05:6a00:3492:b0:8e2:eb7:35b3 with SMTP id d2e1a72fcca58-8e4ff5deef6mr5092686b3a.28.1796868506301;
        Wed, 09 Dec 2026 18:08:26 -0800 (PST)
X-Received: by 2002:a05:6a00:3492:b0:8e2:eb7:35b3 with SMTP id d2e1a72fcca58-8e4ff5deef6mr5092675b3a.28.1796868505765;
        Wed, 09 Dec 2026 18:08:25 -0800 (PST)
Received: from [127.0.1.1] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcf10sm2752901b3a.4.2026.12.09.18.08.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:08:25 -0800 (PST)
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:08:16 +0800
Subject: [PATCH ath-next v2 1/3] wifi: ath11k: factor out choosing and
 copying the regd to apply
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
Message-Id: <20261210-ath11k-sync-regd-v2-1-6b9a4f6cabeb@oss.qualcomm.com>
References: <20261210-ath11k-sync-regd-v2-0-6b9a4f6cabeb@oss.qualcomm.com>
In-Reply-To: <20261210-ath11k-sync-regd-v2-0-6b9a4f6cabeb@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAwOCBTYWx0ZWRfX8FqWZFePvBog
 HT78IRq2YGA3PU0DfXf4qFdcwZZvLK6cE+5T6FBBRVv3asqy6JQGbuPAy4sBuX2H2jZSauiO227
 8MCItSK86gM1wA45cIY+Edn7onNyQt8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAwOCBTYWx0ZWRfX8xP0rsOAq44x
 XgTDAKU8FMJTsSFamA1ZFU449Et/VaTLYYKhVlq123WLpM7/0Aaf6++XiI00jKanEw96qI8K24k
 EvLSehPmv3AJoI83amKu7e+mpznDEyXfPpjxp6t6z/tk+qesvBx1FApuhMFQCK2JM7f6nYx1Kr8
 kn3afkIoRJnoswcBe7FEQemBlqQHc8kDTMR+1r9rtWIFiamRGb1zyu93SyfFFp7kc1xeb0fHbb5
 vhY/XYm272yjtI8Wd3SS6e2N4/Ic2Sk3lByK/DK+8keMx4+VmNqczrL+171pKrnjpqlXVRLMnq0
 tyxPwdqjTqfKFDrBEKOf5bl1j7Xfgdvm/RFG7dW2tJDGvp2ta+qg82hxr8yWFUZRMCzi1xCtd/F
 ju6tn19Vdjr4ANTkH4dny6mZNYap5MkhXVJ9xyAL55OJ1xRFRAnI9M/OIKU+UNS39xpaeOCvUxe
 mmlBLAcrlONlvjyNv/A==
X-Proofpoint-ORIG-GUID: deIhjWwBCkNmrA-0-Br7BlsDz1GJf-DG
X-Authority-Analysis: v=2.4 cv=ZYKIpcVA c=1 sm=1 tr=0 ts=6b1a099b cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=Y6asGC4b2py-SxfbKbEA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: deIhjWwBCkNmrA-0-Br7BlsDz1GJf-DG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100008

ath11k_regd_update() does everything in one function: it picks the regd
to apply, copies it and then hands the copy to cfg80211. This makes the
function long and hard to follow.

Move picking and copying the regd into ath11k_reg_dup_regd(), so that
ath11k_regd_update() only deals with handing the regd to cfg80211 and is
easier to read. While moving it, replace the manual copy with kmemdup().
The "!regd" check goes away as well: one of the three regds is always
picked, so regd is never NULL there.

Also rename ath11k_regd_update() to ath11k_reg_set_regd(), which says
what it does and matches the ath11k_reg_ prefix used in reg.c.

No functional change.

Tested-on: WCN6855 hw2.0 PCI WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.41

Signed-off-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/mac.c |  4 +-
 drivers/net/wireless/ath/ath11k/reg.c | 73 +++++++++++------------------------
 drivers/net/wireless/ath/ath11k/reg.h |  2 +-
 3 files changed, 25 insertions(+), 54 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 04acd526a3ab..0ffb4a3b75f6 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -10650,9 +10650,9 @@ static int __ath11k_mac_register(struct ath11k *ar)
 		ar->hw->wiphy->sar_capa = ab->hw_params.bios_sar_capa;
 
 	/* Apply the regd received during initialization. */
-	ret = ath11k_regd_update(ar);
+	ret = ath11k_reg_set_regd(ar);
 	if (ret) {
-		ath11k_err(ar->ab, "ath11k regd update failed: %d\n", ret);
+		ath11k_err(ar->ab, "failed to set regdomain: %d\n", ret);
 		goto err_free_if_combs;
 	}
 
diff --git a/drivers/net/wireless/ath/ath11k/reg.c b/drivers/net/wireless/ath/ath11k/reg.c
index 1030e119fd90..3f3273c5c87e 100644
--- a/drivers/net/wireless/ath/ath11k/reg.c
+++ b/drivers/net/wireless/ath/ath11k/reg.c
@@ -223,71 +223,42 @@ int ath11k_reg_update_chan_list(struct ath11k *ar, bool wait)
 	return ret;
 }
 
-static void ath11k_copy_regd(struct ieee80211_regdomain *regd_orig,
-			     struct ieee80211_regdomain *regd_copy)
+static struct ieee80211_regdomain *ath11k_reg_dup_regd(struct ath11k *ar)
 {
-	u8 i;
-
-	/* The caller should have checked error conditions */
-	memcpy(regd_copy, regd_orig, sizeof(*regd_orig));
-
-	for (i = 0; i < regd_orig->n_reg_rules; i++)
-		memcpy(&regd_copy->reg_rules[i], &regd_orig->reg_rules[i],
-		       sizeof(struct ieee80211_reg_rule));
-}
-
-int ath11k_regd_update(struct ath11k *ar)
-{
-	struct ieee80211_regdomain *regd, *regd_copy = NULL;
-	int ret, regd_len, pdev_id;
-	struct ath11k_base *ab;
-
-	ab = ar->ab;
-	pdev_id = ar->pdev_idx;
+	const struct ieee80211_regdomain *regd;
+	struct ath11k_base *ab = ar->ab;
+	int pdev_id = ar->pdev_idx;
 
-	spin_lock_bh(&ab->base_lock);
+	guard(spinlock_bh)(&ab->base_lock);
 
-	/* Prefer the latest regd update over default if it's available */
 	if (ab->new_regd[pdev_id]) {
 		regd = ab->new_regd[pdev_id];
+	} else if (ab->default_regd[pdev_id]) {
+		regd = ab->default_regd[pdev_id];
 	} else {
-		/* Apply the regd received during init through
-		 * WMI_REG_CHAN_LIST_CC event. In case of failure to
-		 * receive the regd, initialize with a default world
-		 * regulatory.
-		 */
-		if (ab->default_regd[pdev_id]) {
-			regd = ab->default_regd[pdev_id];
-		} else {
-			ath11k_warn(ab,
-				    "failed to receive default regd during init\n");
-			regd = (struct ieee80211_regdomain *)&ath11k_world_regd;
-		}
+		ath11k_warn(ab, "failed to receive default regd during init\n");
+		regd = &ath11k_world_regd;
 	}
 
-	if (!regd) {
-		ret = -EINVAL;
-		spin_unlock_bh(&ab->base_lock);
-		goto err;
-	}
-
-	regd_len = sizeof(*regd) + (regd->n_reg_rules *
-		sizeof(struct ieee80211_reg_rule));
-
-	regd_copy = kzalloc(regd_len, GFP_ATOMIC);
-	if (regd_copy)
-		ath11k_copy_regd(regd, regd_copy);
+	return kmemdup(regd, struct_size(regd, reg_rules, regd->n_reg_rules),
+		       GFP_ATOMIC);
+}
 
-	spin_unlock_bh(&ab->base_lock);
+int ath11k_reg_set_regd(struct ath11k *ar)
+{
+	struct ieee80211_regdomain *regd;
+	struct ath11k_base *ab = ar->ab;
+	int ret;
 
-	if (!regd_copy) {
+	regd = ath11k_reg_dup_regd(ar);
+	if (!regd) {
 		ret = -ENOMEM;
 		goto err;
 	}
 
-	ret = regulatory_set_wiphy_regd(ar->hw->wiphy, regd_copy);
+	ret = regulatory_set_wiphy_regd(ar->hw->wiphy, regd);
 
-	kfree(regd_copy);
+	kfree(regd);
 
 	if (ret)
 		goto err;
@@ -1007,7 +978,7 @@ void ath11k_regd_update_work(struct work_struct *work)
 					 regd_update_work);
 	int ret;
 
-	ret = ath11k_regd_update(ar);
+	ret = ath11k_reg_set_regd(ar);
 	if (ret) {
 		/* Firmware has already moved to the new regd. We need
 		 * to maintain channel consistency across FW, Host driver
diff --git a/drivers/net/wireless/ath/ath11k/reg.h b/drivers/net/wireless/ath/ath11k/reg.h
index fed9bedc52ef..e3c8d3824130 100644
--- a/drivers/net/wireless/ath/ath11k/reg.h
+++ b/drivers/net/wireless/ath/ath11k/reg.h
@@ -39,7 +39,7 @@ ath11k_reg_build_regd(struct ath11k_base *ab,
 		      struct cur_regulatory_info *reg_info, bool intersect,
 		      enum wmi_vdev_type vdev_type,
 		      enum ieee80211_ap_reg_power power_type);
-int ath11k_regd_update(struct ath11k *ar);
+int ath11k_reg_set_regd(struct ath11k *ar);
 int ath11k_reg_update_chan_list(struct ath11k *ar, bool wait);
 enum wmi_reg_6ghz_ap_type
 ath11k_reg_ap_pwr_convert(enum ieee80211_ap_reg_power power_type);

-- 
2.25.1

