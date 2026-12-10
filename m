Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932743;
	b=5iNmCrunLKAlC2mrhVH1mpOQtp4r8lHPapMr5zWq1yCnp20U58XO7GvzmE0/lDkJxy7h
	 L18ElCDQq5ZtpH5XmdRSvMkOYNKSFlUBEh66ZmDEPlf35gLp+YChbacs1J/28wwZyEB2n
	 54E8iwQ0QjCpjoiGnE3VXDAiLTIjTR1NHKLB2uU0c87GchYemVLXUtXCIXzBMaQ1aOnXe
	 DdVqiTZecFT3AbdS6+CDJhv97PNHl+FY6nhEZp7PEFng4ioIbGBGoKw9PmOy0o1LRCwdj
	 TblWJhfnSOD/m1+aRNN4FgDhmqNXgPCtW74DZKbX1apuqYg5sGulMqyjz8x2mJN2UPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932743;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4bc3H1Xn9DCyQvLmYq8neNU6caq1PjJN/9EJnbORbe0=;
	b=062Af5Qh9cv6WPWuhtOmOGHdm4YORjGHdWdO8eX2ts7TuVk7CFIbbKy+XpbnbBKXSj0L
	 zDifW6dgUia3ZW8Yof3jVgAKqUYFdNxYuEkIGi933NyZra3ccGcBDk5SUBNLwUKe0K73X
	 OCgi6piVECQeAQ/eiPDYgN4e/QaFOfUK5o6Oi4OC1X3u9v2KQZ2DnWIcQVI180w0mRo8u
	 DekGqvWJf4EdlnnZ+5BK9ngXbpQqBsMVd7LFsFX3djVHv083VSYin3sExRUBc8u2MNw6U
	 8/FkPz6wD/gEtIYtpys7reQrRzWGWmnWUnMsWBYkxJV7SGBR9Xdv12NBf9XlREeq76A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q4Pq5Dyb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FezEY0Rs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69953606A6AB
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 19:59:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69953606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q4Pq5Dyb;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FezEY0Rs
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAJkitt1779829
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 19:59:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=4bc3H1Xn9DCyQvLmYq8neN
	U6caq1PjJN/9EJnbORbe0=; b=Q4Pq5Dybbo/t49oAWhXVfph/GPM6blBJBHcpKL
	eeb6WYOgPwpJv4ccNJWSuBcod0vYF9wEa3NvA6wZ+0RCiP+m+jHmt8W7QwL8aNpi
	jKbdIMuCiNxSY3qKfUGt2BQ5tSLhjQ46qLyI6bCvoCHasCwBvMTc3pTkf0vkWpLe
	ZUahE1kABzDSvGiJt6C9jLZ6r2CtEohz3AT5wyXKvVyWP9PtKpvdrWlr1UohHhOb
	A7iArrajBP2br+BZLya9YaCbLvQLi4e1YiB23ISUMb97hsKXd6n8B3mKVpUixLo1
	hZeqpVR2TOoxr8ZZSY5HF/GrCT+0kVjC/LJy+jVplchslXcw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hd83bt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 19:59:01 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a0f79047so97830eec.1
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 11:59:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796932740; x=1797537540; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4bc3H1Xn9DCyQvLmYq8neNU6caq1PjJN/9EJnbORbe0=;
        b=FezEY0RsWQG8f3jFfD0b9e95Yuuu+hQSy2WZjQbLz5RJ4EocWYNpKZm4HTMGmE26qY
         0/Wzuu8/343TIRj7XoQNOmfLLQyvG47RXmn6t2hJmwkkeuJ329i+u6/3fzwEQUH0nUM5
         JAj4WXAQCCUZwfnVNKLAFm9PZdLwBFgyZMfsxHyFiy+rjoqTZs1WnTR0zY8X0EsKS165
         sMV+F2f99FwQMEmnJLmrneg7LJsITlL5vV5mCrrqK09N5s8oXWayIB7AYqdbj1yrJDkg
         kK3vqi1yjNKLQYvkrcXB1IOWv8LAMgYxp2MeMg8ULzLhQZnGGhPpQGXbbJ2wDdhXrHru
         wz9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796932740; x=1797537540;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4bc3H1Xn9DCyQvLmYq8neNU6caq1PjJN/9EJnbORbe0=;
        b=vxg2wHtVQjR2CbdrXcQjNVZi3WGr+1rHSg2do5XidAPS16UUfkeno/T3opJ6giwiSu
         NtWC/Y3FLDsMRDnNvepkHTJ2IAg1AzNzZzeDuFaAK/I0wjoojA7SBIz3aub2/ryyvFTu
         M6ZL9Rf1zixe829Jf91YMy1BvyoDaQLDAHqa57SyVP3me82T7WepNoAW6r4Aqc19R8+s
         Jm9aQT9uEWZUsUWAWUQAG7BAaxRcGzkQbJuPpbmUOrPk1lvW+QOAKtERTBPvNdyl2Dlg
         1iHlTcCR+htwnXT37x37LORUN9zxflPbe/W/BYTEDspTShTXE2HPlaxyGQtXM/fv/DjM
         2b4w==
X-Gm-Message-State: AB4q+uF5roeulKrDLEGZXjq1O+m+XN0SgelZzB4JJMFS9Tk1XBBrROId
	A1S+QOiQBQ/peKVf78JMgVFZDCaTT9vS8sMj6DnNzQyf8LGfX5xnbk32i+lp37W1XhMjXJpPO5u
	fUEoQ9Qk2FNbtPAVbPtNIIhZ+FznHt9ngwmH+UHD+EIHbWWTyWiCsUt2diaHI+3UjRhjvsQ==
X-Gm-Gg: AZFdTZcWjP1g0TnN7aSg5bzdCOXtjkvpRWWNDcbUUXjLBPwChAQtXizpCrdM7kYvSwC
	DMSaB20nBEbAdM80wOj2vCvigJEFFY+BIeWezp9m6fvEaSr470PtuS+y3J2mFeEA5DhC928yPIC
	9RWsrxxRGWhV7QZu4zNaDwEQ/8SZeLsoK/d27Jotk8M9+ZYcAzlIG+v6ftFiFAMQuYUrTJBwcG8
	GYrHwe96atuzrEzc8E9Gbg27trxr5FdWzEdJFfw6vm+90cdUlMs4Vw1LS8qWI5lT+wBBBsUPMLc
	aC1Fji/TZHSpp5ZJYLe8gwQr1S4m+p83KJ2ZpdjCyVoZJ0i91wUJmbGasY2foxzdX8Gi2QiTpwQ
	stJ7jhFMdVcK251B1WsIZcaweAULwvbtBuuzyC+To/9FTJInI8d95HOJ0Dihw4zZkEAZeIcilA0
	PrVruXyESSHwKiHdb3yQxgUYD89U7r
X-Received: by 2002:a05:7300:1892:b0:386:aaac:7017 with SMTP id 5a478bee46e88-389e3652a4cmr198680eec.26.1796932739760;
        Thu, 10 Dec 2026 11:58:59 -0800 (PST)
X-Received: by 2002:a05:7300:1892:b0:386:aaac:7017 with SMTP id 5a478bee46e88-389e3652a4cmr198640eec.26.1796932739054;
        Thu, 10 Dec 2026 11:58:59 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e3558c7dsm427181eec.11.2026.12.10.11.58.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:58:58 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 11:58:56 -0800
Subject: [PATCH ath-next] wifi: ath12k: remove gfp parameter from internal
 dbring APIs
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
Message-Id: <20261210-ath12k-dbring-atomic-v1-1-4bf6581d8006@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAH8EG2sC/32OwQ6CMAyGX8X07AjdkomefA/DYYwCVdl0A4Ihv
 LsD716afGm/v/8CkQJThMthgUATR/YuAR4PYDvjWhJcJwaZS40Sc2GGDuVD1FVg1ybyPVtR6UI
 XSlk0hJDUV6CG5z32BskQjuYByt8mjtWd7LClbrcdx8GHz95gwt34/2xCgUJbKU8NqnORq6uPM
 XuP5ml932dpQLmu6xe4f1HR2wAAAA==
X-Change-ID: 20261210-ath12k-dbring-atomic-b686833c1ae1
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-GUID: zampZSQaxLlzTfGlKNTG21ouyXP93_K8
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1b0485 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=3gzGNSFlTK4jAK7UmXoA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: zampZSQaxLlzTfGlKNTG21ouyXP93_K8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3OSBTYWx0ZWRfX8L5/IeuQdl4c
 AZH982vgbnQPHsGJr15ffQGN5zEJzT3Yfz89MfPPLaQzkokNd83GjWojKCj1zSuxbzssCdDn24S
 8f6sbYS4+MWk1suOifLsMLw3agpg+/1weipnej3qkC/Fgjk/esNSjIR7YOQVYxWGUdtMpNEDNgo
 yRBsLWbePooLPryej4Yds/p6ujmIWZgkXTVqCI0LECGnajZbOdCSNL99WYiDyVcmVNCVdtQLt/J
 WFqv7BmRRaC8tApZegXOIMznScM5dMO4hocZ2YqMtLONdPkkdXtwU1FvoVm/e/Q/jeDUT9+isSD
 7ddjg5CFECt1KaBwuHQ9gtp3bM4SvFbO1y66rl0ozK8m+fZI71bpvwQoDbRVFbjIBNT+jZ3breV
 vuG/fSkgzW0zo2QoqdmEEyuOlMvRKjLi8C/k16sY0YmNS3K0nSL8J1QIqfV7WoAb2t3q2Vrx5bY
 mIJVBFrD3DJ7SN/7ihQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3OSBTYWx0ZWRfX5BoAx7sS5GzZ
 XxkbHgq1vPujH3gbvE3rF2qAmt6aUcET9QhKDNzWB8z6/eYL3VZdH5hzJcgmBuNmfFAhzug+XTI
 d7fgJpOCCvXJPGnPNGdLCf4rR2LXuvs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100079

ath12k_dbring_fill_bufs() allocates buffers with kzalloc() in a loop
while holding srng->lock, and the ath12k_dbring_bufs_replenish() it
calls allocates an IDR entry with idr_alloc() (and asserts srng->lock is
held via lockdep_assert_held()). Both allocations take their gfp mask
from the caller, and ath12k_dbring_buf_setup() passes GFP_KERNEL. A
sleeping allocation while holding a spinlock can sleep and deadlock.

Both functions only ever execute in atomic context: bufs_replenish()
requires srng->lock to be held, and fill_bufs() holds srng->lock across
its allocation loop. The gfp parameter is therefore a false degree of
freedom - no caller can legitimately pass a sleeping gfp mask, so the
requirement for an atomic allocation belongs to the implementation, not
the API. Drop the gfp parameter from both functions and use GFP_ATOMIC
directly at the kzalloc() and idr_alloc() call sites.

Compile tested only.

Signed-off-by: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
---
Issue found by automated patch review and fixed via an LLM. The patch
was verified by me.
---
 drivers/net/wireless/ath/ath12k/dbring.c | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dbring.c b/drivers/net/wireless/ath/ath12k/dbring.c
index f71ec2a58469..ae3413419787 100644
--- a/drivers/net/wireless/ath/ath12k/dbring.c
+++ b/drivers/net/wireless/ath/ath12k/dbring.c
@@ -10,8 +10,7 @@
 
 static int ath12k_dbring_bufs_replenish(struct ath12k *ar,
 					struct ath12k_dbring *ring,
-					struct ath12k_dbring_element *buff,
-					gfp_t gfp)
+					struct ath12k_dbring_element *buff)
 {
 	struct ath12k_base *ab = ar->ab;
 	struct hal_srng *srng;
@@ -37,7 +36,7 @@ static int ath12k_dbring_bufs_replenish(struct ath12k *ar,
 		goto err;
 
 	spin_lock_bh(&ring->idr_lock);
-	buf_id = idr_alloc(&ring->bufs_idr, buff, 0, ring->bufs_max, gfp);
+	buf_id = idr_alloc(&ring->bufs_idr, buff, 0, ring->bufs_max, GFP_ATOMIC);
 	spin_unlock_bh(&ring->idr_lock);
 	if (buf_id < 0) {
 		ret = -ENOBUFS;
@@ -74,8 +73,7 @@ static int ath12k_dbring_bufs_replenish(struct ath12k *ar,
 }
 
 static int ath12k_dbring_fill_bufs(struct ath12k *ar,
-				   struct ath12k_dbring *ring,
-				   gfp_t gfp)
+				   struct ath12k_dbring *ring)
 {
 	struct ath12k_dbring_element *buff;
 	struct hal_srng *srng;
@@ -95,11 +93,11 @@ static int ath12k_dbring_fill_bufs(struct ath12k *ar,
 	size = sizeof(*buff) + ring->buf_sz + align - 1;
 
 	while (num_remain > 0) {
-		buff = kzalloc(size, gfp);
+		buff = kzalloc(size, GFP_ATOMIC);
 		if (!buff)
 			break;
 
-		ret = ath12k_dbring_bufs_replenish(ar, ring, buff, gfp);
+		ret = ath12k_dbring_bufs_replenish(ar, ring, buff);
 		if (ret) {
 			ath12k_warn(ab, "failed to replenish db ring num_remain %d req_ent %d\n",
 				    num_remain, req_entries);
@@ -179,7 +177,7 @@ int ath12k_dbring_buf_setup(struct ath12k *ar,
 	ring->hp_addr = ath12k_hal_srng_get_hp_addr(ab, srng);
 	ring->tp_addr = ath12k_hal_srng_get_tp_addr(ab, srng);
 
-	ret = ath12k_dbring_fill_bufs(ar, ring, GFP_KERNEL);
+	ret = ath12k_dbring_fill_bufs(ar, ring);
 
 	return ret;
 }
@@ -324,7 +322,7 @@ int ath12k_dbring_buffer_release_event(struct ath12k_base *ab,
 		}
 
 		memset(buff, 0, size);
-		ath12k_dbring_bufs_replenish(ar, ring, buff, GFP_ATOMIC);
+		ath12k_dbring_bufs_replenish(ar, ring, buff);
 	}
 
 	spin_unlock_bh(&srng->lock);

---
base-commit: 851c0117ee50b0e5c417cb9f85f14b43c369fb70
change-id: 20261210-ath12k-dbring-atomic-b686833c1ae1

