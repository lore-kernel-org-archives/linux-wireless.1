Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267850;
	b=EaBL6l3RR+RBjw85lypFnVWRKwSgdVEWotXr4aijX/hOuhzQlgu+6jfd3hioHmh20Yp6
	 opPg19QWeeTxRFUWpp0wVZhV5fQH+IJoXuTm3bxxl7Kyz1xK+BuISacrLcFXcraE9ouoE
	 4GjX+4iPY3OM0U2IM9zir1ls1TD1dc2ktvlGvsyGTOA9tdgPd7VcUfQh/EKj3vvpPCIw9
	 i7UCnRHo97tnYwiMlD0ydqrmc36IhCuT4y8VjfVjKacL615TwCu+ZftM6EqgPLUXZmcXp
	 L2UPKJMZcsqmL9nEr1iVxx1oAwRHZaCibXDzpjcAvNF9nU75cGLUmSjxqjADrxjkZ2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267850;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jklkwa6hTjjN0D7UVZAGae3iXpdVlR0I8yIx7/zyihk=;
	b=CcQ81caX1DheS/2/DcUXubkHwxWj14t20p9R39iCuQAlkVef2LmwUmSlM9nGOENUIvmx
	 Fz53mS4FsK+VwbyBgry1cH/63XUnqE3nBXlbUzZs6PLy8NaXBqdiLJYV2PGFg4pEBqoGE
	 0Kx2tatJv1bQKa5pbnA4ovZ7X7kCZ35axLqtEjr7NjpKM3oV0MLwx3yBHtl/+2g49h49N
	 0OSK+ANurlW+5VmH6iRJjwlQCJ6uzpCmWKTB3flOHoHPEL/NqhsZKElmYcJzrlhk2Gc0U
	 XeR6tUifyj4mv+x9ONk8Or8KD8Ebalku/5WrIFiKNo8/xr1gXKgtsZCki0c/aQFYX2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kCQmRJW2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MNgOp0cd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A39F606A31D
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 17:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A39F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kCQmRJW2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MNgOp0cd
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGBFWx4010037
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 17:04:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jklkwa6hTjj
	N0D7UVZAGae3iXpdVlR0I8yIx7/zyihk=; b=kCQmRJW2CTH1I+O0umO9ZmTrIO4
	j3vSO4YxExRznx3upJtE6f4f7YBQ1jtCJkk4qAIhtK2vvZmjMLTl/v0r+wEkvxMa
	Sws/XNvzCsBsUKKOW18vXtX9ZkMjL/GJHO71kBpCv6xUTbm8dJP7BT32OFg2/DMk
	pKjJ81gkoc3rWopKnFQ2vHgeo2ZVw4J1UANk9vtsT9T0rH1D41tP0HxEJ6ylGKhi
	/fPcARPxfp8Onms9NesiepUgWzK76kqc0yNq7+PJRpiRVNRRvCOKdGnlQUYXVv+s
	HmD/5DTzxjsqKegVlNU83lXvCRu7uyKZh1Z/mhfuULc5VkeHj6EKoNBL37Q==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1ksfsw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 17:04:07 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so4793573a91.1
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 09:04:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797267820; x=1797872620; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jklkwa6hTjjN0D7UVZAGae3iXpdVlR0I8yIx7/zyihk=;
        b=MNgOp0cdW6QtJpwDDJofE4gOdKTq7L0FNDj5Z3MQbP5cd4Uw3tcfIzPxDTbwemlK0D
         N/69O8IVpDZ7bbxjuGqvE17O9sq3w2IIfaEru4580+5F4ZczsYvLvMA7kGqI7Z1D9qot
         N3F32EMEGUWCcM9ZwhCGhMxLq1LMJ6sxWCBlXGpzzmN1yhENJLiD4VabtYkqDyywpr1k
         VTkZE23gBgt02nolz5//GdwYnu84ctGBe+BtRV4hKyJ+bHdlUUx02TIyDzFIQKtbCqa6
         EZEcTJaiU1eW0szOtnI2BPQrHHGkWWodBgBnZhce3s+Qm4WTdFPOryFq+TbQZDxjAMUO
         J9zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267820; x=1797872620;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jklkwa6hTjjN0D7UVZAGae3iXpdVlR0I8yIx7/zyihk=;
        b=T0WzMNd1/VoUfp+99oVQBcA+S3fJ847QwaPZTRJl3mVUpY4ykXq88nQbynY8pm7Fro
         WKw170biAUyuLUPGixIYb1M+tMvNUV54lXs19t5ahl/T4y7bWQ6XM4Av5mRTkgW3Qs5J
         NrPRLhnykftfWYjKroTr2dfl3mr/zvnZISGnoVc+z3LoF324LzR/cSrApaFs3/Xh3ezZ
         pho9w/2aXcB5ZiPLV+LWV8NU8DDst95MAwiEgY5Xw3GHgp1CK8CCbQ6EV69bWOVzVCS3
         /0C4nr+plDNuOHLcoI4v4P+or5aA5K5EadEORfNPyeQavpBA5nBoQY4ei9Ms/rllX2OJ
         VYHg==
X-Gm-Message-State: AB4q+uHJ40zrcO7IxPuUNwLRlXLs+l3doqRnEaaK5PG9KfknfH/oEm1M
	aiovXiZfnmlZ9Jnekn0QaQi+92zzCR2UNMrUnfSos2YPQ2BO5SaMQb5gN4lkFpkMRqlfAwB2RtW
	rsGeU2fsE8PFFtrlMNwWuYzK8ad7LzB4AvD0F/42Vht7OJMU84lgs20Z1JcOtVTjtTiZTj/LpWc
	TjXw==
X-Gm-Gg: AZFdTZfT2bq7qqFO86ZE0HpUhATGeNNWaRbRLNY4XERuWCKLu0ljDvDeIZYIVGonKt1
	FqVixaHNLiwwndzE0xkpT6+ppYmlSDrzxObTy00dfrKgFSYVgJygrkFs/4Oo+7acEIztqzl0tVn
	qDGCooTN1vsbXyzyjqZK+VKoncSeVnKEQgWUHHTYx5NlyP8AFsL87m6D8r5hs/ykc+lJkce5Vh3
	0uqIsnuYdBuJUtrP5SyO9cZaopsKqEvjDOzjZuEGLPTEfQRLS2Lz8uAjzqPHSopxJVytouVVzfD
	5PZF2rm1BG9zPy1bOw9X2ssq+W2nxoufMCs/4lMx8lVXsEXfkrJuC7sHZAV26Nm2p8pNM0/YJuB
	qI9wvygywpUa5VAmLHgUi1IUIlaOqH1i5/DzKPw9sM5FFbE0xz7WdNmf2BBioXtDOMWzHYq4SoF
	w+hFjFceGKHsFRa7XgFCd5xV0MhaRvhSso+1g/asyz7uxJ8Vlk7ZS+Eev2yZeBqyP8MA==
X-Received: by 2002:a17:90b:39cb:b0:3b4:1714:5bfc with SMTP id 98e67ed59e1d1-3b8ea02f797mr5920122a91.61.1797267820038;
        Mon, 14 Dec 2026 09:03:40 -0800 (PST)
X-Received: by 2002:a17:90b:39cb:b0:3b4:1714:5bfc with SMTP id 98e67ed59e1d1-3b8ea02f797mr5920074a91.61.1797267819369;
        Mon, 14 Dec 2026 09:03:39 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b55a3c4sm802474a91.1.2026.12.14.09.03.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:03:39 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 3/4] wifi: ath12k: separate WBM idle ring cleanup from link descriptors
Date: Mon, 14 Dec 2026 22:33:07 +0530
Message-ID: <20261214170308.676922-4-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214170308.676922-1-praneesh.p@oss.qualcomm.com>
References: <20261214170308.676922-1-praneesh.p@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfXyCoUSOFSU1MY
 7IoOFwDaiPjTPY5KYkcHfgDsnBnUS/Tz8uWA+LAbW0QzcJFkaQ7vna2NtKB8KJxbCW44CPu3PGQ
 L5T2HbK6Vn9KJnAH1hZND76kxRIVPujmJ/RNOfomFSoDkP4jkr85bZsQwP816OCqtaJsBlPkwwj
 fbLpZLd4sngD8QNt1bCtpuelZI+raeWWJVxyH7imsCC8sDNZ3smqOz0idET/KjTkHJrhOmKs5wm
 jxGdLgq74KBT3u0pe/W2QRx8lcbyW71ac2o0c9HLnkUmmx7mIHeQAKkDncjo1h5I7krOQQuC4ui
 qN8gYFrRi6Bmkby8W6apnyo73/GDZEDIuwLobkSDOUvkqWo9CynUt41bqgpXGLOuSNCcS38EubF
 0BNmdEPBWj/yFCActebetQ9JQcKCU+DH7G2skXJKQ+mcSHCSxDxanMbeXm1muNSfpwnqDD9J+rk
 dzjdV/iHZnOl5WfqkyA==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b202188 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=nG0NEfQD5jfcOfFdmVAA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: KkbrwyghpTLAp5uOe92qSnjcYBOdEjbZ
X-Proofpoint-ORIG-GUID: KkbrwyghpTLAp5uOe92qSnjcYBOdEjbZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX4Mj6Rf3dqW13
 oICFFqxmeKEvV5n8W/5k5QGMixNm3HzyfArrJmdHJRospXxu9hAoM17NhjGCcLcejbQaoO+NXEY
 6tiwbfbl7wvwCuUyoKLTggxik7f6QCg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140067

ath12k_wbm_idle_ring_setup() allocates the idle ring before link
descriptor setup. If ath12k_dp_link_desc_setup() fails, it unwinds its
descriptor banks and scatter buffers, but DP setup skips releasing the
previously allocated idle ring.

Add a dedicated idle-ring cleanup helper and a shared failure label
after descriptor cleanup. Jump to that label when link-descriptor
setup fails, releasing only the previously allocated idle ring. Later
failures fall through descriptor cleanup before releasing the idle ring.
Call both cleanup helpers explicitly during normal teardown.

Remove the ring argument from descriptor cleanup, keeping descriptor
banks and scatter buffers separate from idle-ring release.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/dp.c | 22 ++++++++++++++--------
 drivers/net/wireless/ath/ath12k/dp.h |  3 +--
 2 files changed, 15 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/ath/ath12k/dp.c
index b50aed66f7af..12df69c69158 100644
--- a/drivers/net/wireless/ath/ath12k/dp.c
+++ b/drivers/net/wireless/ath/ath12k/dp.c
@@ -700,15 +700,20 @@ static int ath12k_dp_link_desc_bank_alloc(struct ath12k_base *ab,
 }
 
 void ath12k_dp_link_desc_cleanup(struct ath12k_base *ab,
-				 struct dp_link_desc_bank *desc_bank,
-				 struct dp_srng *ring)
+				 struct dp_link_desc_bank *desc_bank)
 {
 	ath12k_dp_link_desc_bank_free(ab, desc_bank);
 
-	ath12k_dp_srng_cleanup(ab, ring);
 	ath12k_dp_scatter_idle_link_desc_cleanup(ab);
 }
 
+static void ath12k_wbm_idle_ring_cleanup(struct ath12k_base *ab)
+{
+	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
+
+	ath12k_dp_srng_cleanup(ab, &dp->wbm_idle_ring);
+}
+
 static int ath12k_wbm_idle_ring_setup(struct ath12k_base *ab, u32 *n_link_desc)
 {
 	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
@@ -1146,8 +1151,8 @@ static void ath12k_dp_cleanup(struct ath12k_base *ab)
 	if (!dp->ab)
 		return;
 
-	ath12k_dp_link_desc_cleanup(ab, dp->link_desc_banks,
-				    &dp->wbm_idle_ring);
+	ath12k_dp_link_desc_cleanup(ab, dp->link_desc_banks);
+	ath12k_wbm_idle_ring_cleanup(ab);
 
 	ath12k_dp_cc_cleanup(ab);
 	ath12k_dp_reoq_lut_cleanup(ab);
@@ -1560,7 +1565,7 @@ static int ath12k_dp_setup(struct ath12k_base *ab)
 					srng, n_link_desc);
 	if (ret) {
 		ath12k_warn(ab, "failed to setup link desc: %d\n", ret);
-		goto rhash_destroy;
+		goto fail_wbm_idle_ring_cleanup;
 	}
 
 	ret = ath12k_dp_cc_init(ab);
@@ -1632,8 +1637,9 @@ static int ath12k_dp_setup(struct ath12k_base *ab)
 	ath12k_dp_cc_cleanup(ab);
 
 fail_link_desc_cleanup:
-	ath12k_dp_link_desc_cleanup(ab, dp->link_desc_banks,
-				    &dp->wbm_idle_ring);
+	ath12k_dp_link_desc_cleanup(ab, dp->link_desc_banks);
+fail_wbm_idle_ring_cleanup:
+	ath12k_wbm_idle_ring_cleanup(ab);
 rhash_destroy:
 	ath12k_dp_link_peer_rhash_tbl_destroy(dp);
 
diff --git a/drivers/net/wireless/ath/ath12k/dp.h b/drivers/net/wireless/ath/ath12k/dp.h
index 0e7e722f8b11..440e8835921e 100644
--- a/drivers/net/wireless/ath/ath12k/dp.h
+++ b/drivers/net/wireless/ath/ath12k/dp.h
@@ -841,8 +841,7 @@ int ath12k_dp_srng_setup(struct ath12k_base *ab, struct dp_srng *ring,
 			 enum hal_ring_type type, int ring_num,
 			 int mac_id, int num_entries);
 void ath12k_dp_link_desc_cleanup(struct ath12k_base *ab,
-				 struct dp_link_desc_bank *desc_bank,
-				 struct dp_srng *ring);
+				 struct dp_link_desc_bank *desc_bank);
 int ath12k_dp_link_desc_setup(struct ath12k_base *ab,
 			      struct dp_link_desc_bank *link_desc_banks,
 			      struct hal_srng *srng, u32 n_link_desc);
-- 
2.43.0

