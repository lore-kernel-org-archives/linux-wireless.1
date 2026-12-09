Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781486;
	b=upj/WaZoP9k5L5L3uZkIx7myZ8xSqrWqw6uLd+8C0s4P3jpM+3oaJDHSO4EbTUQ6+kDG
	 gbltJXnM9VfboJB7hmF/gFRb+DyA+0HAD1PxCNbZS3PAnbn6mWvZ12WJbUmUSg8nANHow
	 Gyjgt9mc7+pI5/5VfJQj9EPnSsXNOm393P4FVWoFHjUrD7l/QSVbYmozxrt5tkceaWCJP
	 EnriZylajUcUC9R9uPBPXhWTdUPWNdcfpC5gEIoWP8a37ltBYX5wAXWZmoFkUHgE6P6sQ
	 psTo9loVFaG6P2FnM9Nf2wpdAQrdix3SaokfSdjzq4cZ2SudVJqYOLWWHUtudUNpnNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781486;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=upW7ZDEMNIXiHz6cnv1qH84D4ow31qXbBcfQAwywt24=;
	b=uNXdHzjRZKpjBTFe9I2V//S7NvWe7TqnKjU0EFE1TV7Ctc7scIKyhkT74OLojM5m0YGw
	 G8OV7Yi14OT1VFGF8Wig9nR8ra21e46dtn7maMcAaRNMyb4yx+Fjctps1ayuzzd3mbmVG
	 jrX9vUenF6Sz/c5WAKoA7KkT0RkPDmOybRCBitwaceuL6ZhrWA5IhagkZvFgNsx7T9IMN
	 ozHZA5ECezBUJgz2QNRXBbJQPHxbBmrVVxRO4gEW58iWl4rp27W6F477YLgew/gLnRRWD
	 HDY1URitazshIGegYJfZ6emSvCNQfJBBizWo6ca1nZWOJmPkPRlA44QjnG4NzbWgXoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a6x2yULB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ANKLT4vC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80824606A334
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 01:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80824606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a6x2yULB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ANKLT4vC
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KjwMs495289
	for <linux-wireless@vger.kernel.org>; Wed, 9 Dec 2026 01:58:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	upW7ZDEMNIXiHz6cnv1qH84D4ow31qXbBcfQAwywt24=; b=a6x2yULByd0Ll1Or
	JKiiWnVWO/6VDKNv+8IGRMDD9zc1Hrh6TeIMWXPEXJU7hasdswzbSwMEmqaiaeqn
	qn9vIl8e5+QQpuWlT2Dtr/1LsSYdilSLq82FWXJUfPY65iIxROfy2DQDtgw/xq6E
	/TLSYpgzHKO98fGuWOOyefurKF28lgVitIa40oisj7Y8QBwQPW6GyBxvV/1gTnnx
	TZNGOVzWYkNqk/SLD8Gc52RqbJO3KKi5nyOWgE/3KUqYS4MpZpyWSKdlm6SZyNcW
	grTKPjrZmWxPeddXU8W3CsICtslQevHTdzOfoPVzG1JQZ42vVCoCjAluojQNuI3q
	/pCm0w==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jej2j2y1d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 01:58:04 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f02c63901aso4538515ad.3
        for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 17:58:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796781484; x=1797386284; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=upW7ZDEMNIXiHz6cnv1qH84D4ow31qXbBcfQAwywt24=;
        b=ANKLT4vCodHHayncuI4dlZyjtPf6R6/xJEY/eZgQ3nabi6LEVkRv+FtHnXjcMm4qQk
         /7F4yTqP+B+31oaOim6L4q1i+l7Pfionrd8VEMSNBICUWJn2BMP0eiLqPAWX0aXeJTiC
         W/2lCKpXqcfxLCUz6qr4hZpCCSZd1E+EqZEgc/4gLjqDZg84FmrpqwLRsfRfq1bygXjT
         8AugP/hMK7+AH9Y6AVtaykAvQC1q27xtRNnynnnNXvIhhHWeEj0qgF0fFKnIZIdKMF6r
         +0ddYpjN6Gau1qFPhszRKASTUJWgqMz9cfTlV95Ze9yEyDRRkVcOg6/bX/eru44UgAs7
         mpQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781484; x=1797386284;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=upW7ZDEMNIXiHz6cnv1qH84D4ow31qXbBcfQAwywt24=;
        b=iIuiKc56uKOlEQoazsVwIgPUHX1mJi+kFXjsgf7gZpN9S5tgVsdsn/p824Qw6tEpnu
         fbI1vH7R3SA2DHn9SzwThIapur3cn2r5H0GBgvxpoYh9OHmlp1I6e8zcYWk6MKP+LS03
         HvpAqxTdw5IdfRhv8O0B3IZdVdUjEo5Rer/rgWIzu8D51u3nLbcpsC6QX/apTDajAQtX
         UQnfpPyVQsiIpFGIjHs3/43cn0/lo4oCdCDMuAAcy6w7n80nmiKtoNEs18a6IaPNd/n6
         4r61SAXsAWojzW5TC5Rd4TCpwaS7EOAa9ccrVP3eyHu58vFYR2xDj3DhH+mEGaK9+dVs
         /j+Q==
X-Gm-Message-State: AB4q+uE91metYEdcM7MPivWuq1uxZfgoYDoNsyhvqF/yOKJTXVscoYMU
	grnWVggiIo3UFsyvt2LJOCV/Ugt883G6N9Tldsz9lyfIjdbbO2i3MhT8c/N0t0q2BbhzAxil7aP
	qm432zE7pz8lJ/52CMULyFFUa3dP9wiAQmSIcvnQqJFaV+uC59qy8SDv3tGrcbSfb6ZuN7g==
X-Gm-Gg: AZFdTZd4uhhHRSrnoB1zkd20O7fbparUYGi3piHLs6cgToZDihD4oeg/BwW8vUQ52XM
	BUQadQqVSjeU1aUIjnHslISK2KtOpJ61C+FG8J7noxkVeH7YxU63eQI/I4Mb3AVGj/l3Rl/N38/
	yvP6BfOwIo2C1gp5FMKTl0hJvP236pjWVcHl938hqR0bfB8xrTXUSlOJlTyvkirfW+KJ1oI/+TJ
	FJGFi5ui86jn0wOH63tK5ZKtNUTmeDGdi6m9jYw4CH/XvnHlXw6/iLKLOMxiYU03fkTvPq6MU6L
	tWi1ElJcPf1ofNdPoRWONQLPPzdUdDqcsf/dfK7m64TgG92j6B26DiB6oBnfI0t+stzNznKu80Y
	bh6Zq0NFMmkFgq/pViYAVBhcb0Dr4wT6xo8xwQ6fHAwht8bnSkJ+PfPRVo+Kv2CJk+9r9iR93iB
	BaGY9ZtxNCtH8d4gA/dCp9QIhXOT3L
X-Received: by 2002:a17:902:d4c3:b0:2f0:3e48:8ce9 with SMTP id d9443c01a7336-2f42c575b82mr12858765ad.61.1796781483921;
        Tue, 08 Dec 2026 17:58:03 -0800 (PST)
X-Received: by 2002:a17:902:d4c3:b0:2f0:3e48:8ce9 with SMTP id d9443c01a7336-2f42c575b82mr12858565ad.61.1796781483469;
        Tue, 08 Dec 2026 17:58:03 -0800 (PST)
Received: from [127.0.1.1] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c4e59sm5044035ad.30.2026.12.08.17.58.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:58:03 -0800 (PST)
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 09:57:04 +0800
Subject: [PATCH ath-next 1/3] wifi: ath11k: factor out choosing and copying
 the regd to apply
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
Message-Id: <20261209-ath11k-sync-regd-v1-1-c453e7e7bda4@oss.qualcomm.com>
References: <20261209-ath11k-sync-regd-v1-0-c453e7e7bda4@oss.qualcomm.com>
In-Reply-To: <20261209-ath11k-sync-regd-v1-0-c453e7e7bda4@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: UJ_Ev7SCB2nmyjRfAZsqHue_SCLcy5cz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX+65qmD5BKdQ9
 LU1T3EDzgxG1v6kq0xYAR/n+rvLvpMypY0+dfhm/UGklfwBxLn58TCwfLgfoAmqNXGqKMTxhYZx
 70B6kYHIPbZvj7x99kNcfAzVKDUyhNuq2f7b7xNcyUFoEQ046udAGE/KM8v/7dTBjeJZ7mTxsoR
 4yF38VDvJ4tQG4kS+nQvzcNsh4ykWDKSmHocbyJK4+TpcfkFHuOt5zt4RHggAQgrA5tgUo9ljDL
 lng+MOdXa2YQSO2LyQ7MQPb62G3gQCK64p/gVUD9HLgDlF7T4HCftZ6nHgrtcFuTxtltUJj3gdW
 qzjvRAHlUrt/T14nU5rzZTh5fjlJrZaJrRLkgBlrHa2t4ZBwsuZ9yOKmk4dh3R8TxMmGLLGe6zo
 HXmZb87h8F+BdOcdwZUWG6sHVDqs1jOn76bBlT4eHiSyIoSkKi0F7YN/TjGe/8WY9hZOzKz1t2/
 R0JDthNsDvsoaME1iwg==
X-Authority-Analysis: v=2.4 cv=XI+l2ghE c=1 sm=1 tr=0 ts=6b18b5ac cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=Y6asGC4b2py-SxfbKbEA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: UJ_Ev7SCB2nmyjRfAZsqHue_SCLcy5cz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX2sEvi4RM8LPn
 11sUaCLfQ10vuQC/OJa3fLNoCaCKXQxwppQTGiDIvhPfZY9k4Tpf58Knod2AAu43FmKhGqUcWbT
 PWgFsWSSFyQCGLwcMXY2uhgHumTVfM8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090006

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

