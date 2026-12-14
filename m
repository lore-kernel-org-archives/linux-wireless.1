Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267820;
	b=HJMABweIx6pCimtn71+nGNth4W7vAUz9H/pVnq9ZMnm1nIJnZQOnt1Vj3gFTvBnnxNMG
	 SZVGeovjnZLtgsGONxFUIpHd5fnJJK14Udq3BkuY6YQSUd5XCkf5E9BmRvq0L3irhhcgk
	 In/rTLNET8mvKyAl9BYEA5ddDxWm9FZGJP+LCZZFbY+9PrqEpiPWWGJo3LaMQuHzUTnQP
	 p399HJtyFUImPbbZDfCcMGUFOiB9lHjI2UEXe19NbbjrkcNYhoh+aeyCT9khPM2kjIhwj
	 RIeCwEt+u6uchz0uPLN31P9brUGGqV5WQXnbE8D7VVQDaKT87M+oJVZTISVs00Q/7Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267820;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KRT2BbJbCvSGd0++TUBO7qFmt/cC2HuzBtS6oNUPs5g=;
	b=hYc+be5s1RG2sGPtK9bw4eNgvd6LPhHuwvxdyG7wtugZEACQxCCpNkPlFZqlEMyAz98u
	 ticgndRvE6m+LgIyzTy9HaH5voTvcCXOVwlZL5eWIh1xvQWF9IXAbKyv+IJik9nHuDt0C
	 9z5aRV5JFyerzz4+okCccU7uPwDX2ihtKs6pdRdkinOCBbWrONfjlysLIdVYSoNJ1MbaT
	 toYIZ76w9cKjL/v1QRvjTN+lzM4xTCJUkd3wK7uw+7kPd+ygFhUFPKUs2E3B7Aaktr55s
	 eMwV9GyISIRL/nboSQ1nwxYSpSqTTJfnz1VoUZI5C1qh5iVmLyQkMDv8vH3qQRkXbng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pu2vN9T1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kST2qEHV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 373B7606A334
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 17:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 373B7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pu2vN9T1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kST2qEHV
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAwdH1464913
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 17:03:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KRT2BbJbCvS
	Gd0++TUBO7qFmt/cC2HuzBtS6oNUPs5g=; b=Pu2vN9T1vQHXBQdAbJ/UQjN4a4B
	xbNPGVdCy+MmgateDN5Vc/ZmrCcs+UJf+HTENt/sxP8JYGhFqznCSfPrvfpl263u
	19o0DCYjpx6B3BSQU8YUSCR1gWdCjjLXJNA4zEF3O/OPq+GOw8BVmV0hZtmb3TJ1
	Uer0atG0Qz3yz2E4wGtBLLOemC61RJysRcW/RriYQhfPsllZdNpa3N5bIBtMs9gV
	MdcpZK5sOQGxcyhWuUQ+r4RHf4DXn4kGGiuYPSkiafHSOSBjeaqqG1KKTfd5gEYo
	srG+xzfeD7/qKk6lJ2kQCEQBmUe+82tSzYXKAT3iyukrL+SLKe9+oijqUag==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpj0tb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 17:03:38 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso2305752b3a.1
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 09:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797267818; x=1797872618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KRT2BbJbCvSGd0++TUBO7qFmt/cC2HuzBtS6oNUPs5g=;
        b=kST2qEHVVAiDQn02OlcOY5eXTPGS8xjzBrsbo+b4ka5XKjf08rqJHKcZbYBo2IL0dz
         YlLgNxKb8u9YGs8ZTRDyfVqkp9o2Gbqb2BJ8bLEfeGFMWXmOQS5AW2y2N1j/YFb0I809
         aKrgo4NdFlZG1kKxGcQ6TcG5qS8bgLyx/0Dd9lH9KjKVOcRLmA0IqK7mbWC2ln5Lmeo2
         Ey7L0JEZ2dSXqTlLPamr8svzIglgjUM0T4+WogLk6bDgWmQr+/YFaPC5JEk6qQ6TeXBt
         GqJwcbYvwDscOle+iljNOCXNm8wnCXN1rjONFmEUTd9oxFMLqHXXd7jf4PzuiByeBQis
         A9tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267818; x=1797872618;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KRT2BbJbCvSGd0++TUBO7qFmt/cC2HuzBtS6oNUPs5g=;
        b=zguZKO2SKGGjX5q+XtvbAhbpmXJQBDldz5ehq6DeF6AMk4v+l8XxHgpD8+auiTeAdG
         Hacc8P1GRGKDjeMgVbFo8zGpj4VT1qZE3txTUrmbyG86fFgHB3X+t9JDydvYzjNKkPx1
         r9r1so6wI5nBKo/xPH2mBh+Yv2J/rlC/1Vkc4YR/P/Z3+ANsN61/LGTebA9KPXuiGjRU
         PviHqlsMNV9umYhks2HvUNquPWGo5R5TFhQC60iF40QDkBobc/KyLpJq895mT7M06ddB
         564v+g4RwwKu2cT/E94kGUupqppj8p7OAyvOxFN89MuOci7QPbHfHNYVflmm+Mg/bcpx
         qyAw==
X-Gm-Message-State: AB4q+uFQn+/dlHsWw8oFTEnFxRNC/yK2dqSrZ3/niSfzDK5NYgSq13o0
	9yKCyeSiuD19lPnnHDvkcnCc8iR42loy6LXCqEyMvDr036Pmjbm5+z9XMFBCaMCbZdhjDQ9OJlN
	1VJLLQzouM/qcAQt4dyv60cqf5jzX2fed4trxCZb/1Lb4EXJjz15U9MDsXMYZvWlYR6S1iBo65l
	4i+Q==
X-Gm-Gg: AZFdTZf9olg18XOKdO426Pw605izo0xT8eWVivH09l/KoxE32251dKqOhSJz+qlnMzw
	fV1Ar7PjQDfzjl0wKOHRj1/0G6tthtKsd/ivm8see3d005rCBEPNvLw23ozXe6KBj+4gPQB+zkn
	On/YG2712syPQ1ExBCD5I/0gbAlSYutUaUIBqUynX0b/I83nHw62a9vSlEjX/5FVcdZllL0eluJ
	wq00vVPJjPA8Yfn1V9scvx6T2Nhq+nExmh5MTthI+bzk7+5jGcP7Vt7HKQNlQpIINNsHt5qUwH1
	ZkJo6C4w+ZQYDuecbBqzKbmMRqUz+p/n1DZYSmgN9elD7RMc9MqjTmDmJ+fPD14L8qWe6Lf6FeO
	MzEuq/YIfBIwfPlO72E5B5X/b/st5f26luN29STA+LNUqH2AAmGJwq/cjfchyw+sP6cod+9pvbG
	Kix/ilSP4CuqE58Y9v/sCAsIowN8yIfDLpeG1SZqf5P+brf8oKiNZtXW3z9erOX2xiHQ==
X-Received: by 2002:a17:90a:c88b:b0:3a8:92a3:8baa with SMTP id 98e67ed59e1d1-3b8e9fecd1cmr4964069a91.27.1797267817941;
        Mon, 14 Dec 2026 09:03:37 -0800 (PST)
X-Received: by 2002:a17:90a:c88b:b0:3a8:92a3:8baa with SMTP id 98e67ed59e1d1-3b8e9fecd1cmr4964031a91.27.1797267817395;
        Mon, 14 Dec 2026 09:03:37 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b55a3c4sm802474a91.1.2026.12.14.09.03.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:03:37 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 2/4] wifi: ath12k: simplify WBM link descriptor helpers
Date: Mon, 14 Dec 2026 22:33:06 +0530
Message-ID: <20261214170308.676922-3-praneesh.p@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX1TSZ5J6YX1Vb
 nrlD1OetZpo9080VyG1Vo+JUrGKCjIC5DoY8o004yy/jjEpWrcJyUT+0tEVWIC9kPxjl3bwQv8X
 4FCJIpxy5q57n2gGEZruZL1vn2/EjsDh7dIGPVdRUVanpt7gnC2YPDhcxtQJ/CLuITRORkzdD0R
 /WfdsWrZXSAHLroypvoINJW2H13TcBtUottNMvXZf3x88iuH1Vyi6GH5gGY3OzpcnWi4WefbLeZ
 6pmfftjUcf9SW2qp5R4LeyFBbb//bv1gyzSbSffT3HCq4dYgbnzcDPZRX3TRvjuKi2RDw4GujtO
 GLHX/rB5oNECL4Cz1x8pDCMpcwnB1LqbpkrIBLJ0odio9tic6UZAYtBxbHGeB9chuXm0Q71Mnu7
 ta/aZvr/T+q9zmDOdWbSwcDsGG1NqNGW3Vhg/vQvyMNdUE+NaHtInUuPpODQ2Q5N6W0paZkMDm8
 QnLhRWwOyhro5epFyBQ==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b20216b cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=8wF7iV_mWXUwP5hBs3wA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: I9gWX34EQ5pFxZB9TIK9tuF6UPmhQP1t
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX6qpfNOB3Jx2R
 +2NsBpyJn4rIQ1SsS6vqQZed771v4Dmnw96DtjZC8PISBCLycNK4LgXJzEPDmMolvazvAJCOnsV
 tIHFp7VjCqGQR5M8RaXNjQZlm7L3634=
X-Proofpoint-GUID: I9gWX34EQ5pFxZB9TIK9tuF6UPmhQP1t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140067

All callers of ath12k_dp_link_desc_setup() and
ath12k_dp_link_desc_cleanup() use HAL_WBM_IDLE_LINK.

Remove ring_type from both helpers and their callers. Use
HAL_WBM_IDLE_LINK directly for the entry-size lookup and remove the
monitor-ring conditions. Preserve the scatter allocation-size threshold
and the existing cleanup order.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/dp.c | 22 +++++++++-------------
 drivers/net/wireless/ath/ath12k/dp.h |  5 ++---
 2 files changed, 11 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/ath/ath12k/dp.c
index d49576d29da9..b50aed66f7af 100644
--- a/drivers/net/wireless/ath/ath12k/dp.c
+++ b/drivers/net/wireless/ath/ath12k/dp.c
@@ -701,14 +701,12 @@ static int ath12k_dp_link_desc_bank_alloc(struct ath12k_base *ab,
 
 void ath12k_dp_link_desc_cleanup(struct ath12k_base *ab,
 				 struct dp_link_desc_bank *desc_bank,
-				 u32 ring_type, struct dp_srng *ring)
+				 struct dp_srng *ring)
 {
 	ath12k_dp_link_desc_bank_free(ab, desc_bank);
 
-	if (ring_type != HAL_RXDMA_MONITOR_DESC) {
-		ath12k_dp_srng_cleanup(ab, ring);
-		ath12k_dp_scatter_idle_link_desc_cleanup(ab);
-	}
+	ath12k_dp_srng_cleanup(ab, ring);
+	ath12k_dp_scatter_idle_link_desc_cleanup(ab);
 }
 
 static int ath12k_wbm_idle_ring_setup(struct ath12k_base *ab, u32 *n_link_desc)
@@ -749,8 +747,7 @@ static int ath12k_wbm_idle_ring_setup(struct ath12k_base *ab, u32 *n_link_desc)
 
 int ath12k_dp_link_desc_setup(struct ath12k_base *ab,
 			      struct dp_link_desc_bank *link_desc_banks,
-			      u32 ring_type, struct hal_srng *srng,
-			      u32 n_link_desc)
+			      struct hal_srng *srng, u32 n_link_desc)
 {
 	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
 	u32 tot_mem_sz;
@@ -789,12 +786,11 @@ int ath12k_dp_link_desc_setup(struct ath12k_base *ab,
 		return ret;
 
 	/* Setup link desc idle list for HW internal usage */
-	entry_sz = ath12k_hal_srng_get_entrysize(ab, ring_type);
+	entry_sz = ath12k_hal_srng_get_entrysize(ab, HAL_WBM_IDLE_LINK);
 	tot_mem_sz = entry_sz * n_link_desc;
 
 	/* Setup scatter desc list when the total memory requirement is more */
-	if (tot_mem_sz > DP_LINK_DESC_ALLOC_SIZE_THRESH &&
-	    ring_type != HAL_RXDMA_MONITOR_DESC) {
+	if (tot_mem_sz > DP_LINK_DESC_ALLOC_SIZE_THRESH) {
 		ret = ath12k_dp_scatter_idle_link_desc_setup(ab, tot_mem_sz,
 							     n_link_desc_bank,
 							     n_link_desc,
@@ -1151,7 +1147,7 @@ static void ath12k_dp_cleanup(struct ath12k_base *ab)
 		return;
 
 	ath12k_dp_link_desc_cleanup(ab, dp->link_desc_banks,
-				    HAL_WBM_IDLE_LINK, &dp->wbm_idle_ring);
+				    &dp->wbm_idle_ring);
 
 	ath12k_dp_cc_cleanup(ab);
 	ath12k_dp_reoq_lut_cleanup(ab);
@@ -1561,7 +1557,7 @@ static int ath12k_dp_setup(struct ath12k_base *ab)
 	srng = &ab->hal.srng_list[dp->wbm_idle_ring.ring_id];
 
 	ret = ath12k_dp_link_desc_setup(ab, dp->link_desc_banks,
-					HAL_WBM_IDLE_LINK, srng, n_link_desc);
+					srng, n_link_desc);
 	if (ret) {
 		ath12k_warn(ab, "failed to setup link desc: %d\n", ret);
 		goto rhash_destroy;
@@ -1637,7 +1633,7 @@ static int ath12k_dp_setup(struct ath12k_base *ab)
 
 fail_link_desc_cleanup:
 	ath12k_dp_link_desc_cleanup(ab, dp->link_desc_banks,
-				    HAL_WBM_IDLE_LINK, &dp->wbm_idle_ring);
+				    &dp->wbm_idle_ring);
 rhash_destroy:
 	ath12k_dp_link_peer_rhash_tbl_destroy(dp);
 
diff --git a/drivers/net/wireless/ath/ath12k/dp.h b/drivers/net/wireless/ath/ath12k/dp.h
index bac433ad0a7a..0e7e722f8b11 100644
--- a/drivers/net/wireless/ath/ath12k/dp.h
+++ b/drivers/net/wireless/ath/ath12k/dp.h
@@ -842,11 +842,10 @@ int ath12k_dp_srng_setup(struct ath12k_base *ab, struct dp_srng *ring,
 			 int mac_id, int num_entries);
 void ath12k_dp_link_desc_cleanup(struct ath12k_base *ab,
 				 struct dp_link_desc_bank *desc_bank,
-				 u32 ring_type, struct dp_srng *ring);
+				 struct dp_srng *ring);
 int ath12k_dp_link_desc_setup(struct ath12k_base *ab,
 			      struct dp_link_desc_bank *link_desc_banks,
-			      u32 ring_type, struct hal_srng *srng,
-			      u32 n_link_desc);
+			      struct hal_srng *srng, u32 n_link_desc);
 struct ath12k_rx_desc_info *ath12k_dp_get_rx_desc(struct ath12k_dp *dp,
 						  u32 cookie);
 struct ath12k_tx_desc_info *ath12k_dp_get_tx_desc(struct ath12k_dp *dp,
-- 
2.43.0

