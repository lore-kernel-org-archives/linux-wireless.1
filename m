Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574672;
	b=Y3H/RJUy9ilA8fkPV77DqPuKbDT5O2GdwTciSIny+DX5a7VnoaTp0C8wLc2KkfsTgdWu
	 Y6uX+MOECRAYfI2Oh4mAsAZQNWLMBgMKOgK0luyPK766W9NpXVIPjv7BPKyjI69aXFFYx
	 xjuDTQI4tJaYAScEbO1zqFg5+pIsz0VavaC9C5WufQ3qQFcjEcNoXCCnifmPELJ2b89B6
	 Br61VjyJgqdhe8+yQY1d/ky/+ekxY+pmjEW62rwpUW2GQInpNBf8QmGuU6HtobLiHDMRL
	 7wN8k2ZyhwVrJVCGuPkhvGe3vjh1dE4h6rV2SIIgrH+Ihm+mAWiq9r/VD0Bb3e2a9Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574672;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=H0Sbj0NjoREXUV07oSKcBCsoT7ZrRPQDQ/CzgrDya7c=;
	b=YRPh4Dml94c7zv4d8BBqyEAVCClZZG02PSyMwYRgELM1vyCsF296l0hucVj0Yy1185ZL
	 //c07V9rPeXbQ5YjzkR2VS3lsRlYipaEans2TNIqou3VQx9Ul9rBggcxXBWrXsewzVdp1
	 LqobNYrMrpcVZ7xCqKapy34XqoOBWusluIla+TvVodkZ6Ib3n2EOXE7CPuxTEpyqgj2N2
	 ENyMdVIXX8dqAMQy9C6ryIE1NSaHOTJ/1tlvZjFdql/YXh/gLjUnyCwKyoDnztHoZV4jk
	 mTWNmn2qN5tBswAOlNgCYaTEFRoa/QWzFwPdmsN0wT9EM5ijwbO3HWHHs/ymy4pyKpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NEBA1ixb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D5tjFQ4u;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF7C7606A31D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF7C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NEBA1ixb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D5tjFQ4u
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bopH4144870
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:17:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=H0Sbj0NjoREXUV07oSKcBCsoT7ZrRPQDQ/C
	zgrDya7c=; b=NEBA1ixbqa5uLSySrBVdhOo2jhEsAYYzWH7vT6FKir2Q/RlSKdA
	MtRiL61x0/PHpjcNa8nWv1uVgLGkwhHZJCXRZ6Zc34HLaTM7Kt6ghX1kye1Fq1Ai
	L/7WegYSpVAktSGwE/EqrNWDnEaCeNhUODW0Wwiv7BHnQnmo/BLjr2d5ng50E2ZM
	2Xo4EeEuey7BPkaKnnVAnBuMXBiLNgF11W/NbRu2qMozbt6gcXqornsysjgiUvFG
	KFrhfvCHNEOOn+UXgc3NFNIySEmReKFpYp/+PpEJY4lng6Iz+IesCgXYsE4q93lD
	iXoWhOvLdue+gjjLFT2LcrBJh04afWX3ZVw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ha6bd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:17:50 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9872d437fso1159862a91.2
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 22:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574669; x=1798179469; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H0Sbj0NjoREXUV07oSKcBCsoT7ZrRPQDQ/CzgrDya7c=;
        b=D5tjFQ4usxA93vvJ0C6QtjR7lxg6J1xL2NaMrXgU8xOMARJFyCaS4QQ3UDCu1B7B/G
         0nuxRbDBGPEImM2zMspaWxwNE15boG72G6OLiDhWvcNZKX9SuWYVaaXI2OW7nvdgl28+
         Y1y0rEP+ToFYhVoX5nX7NEiV9b78PyW4Nx8KqVZR6yv+GFpP7B/iF3VrGAlyXYImXPb4
         QYpTJ8Dj0Wbci4FNHyU0UWSh+UEEp6aLpaWKI63nuEm6Na3Lmfg+FbinjkIHqPgCGXJF
         FuTBSSf6TNfX9qNCZQ6j0PQTN0nMApYdRBu24gY4JC+k4XWByDLLJm9XJ5fHSet0vEZ4
         W9Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574669; x=1798179469;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H0Sbj0NjoREXUV07oSKcBCsoT7ZrRPQDQ/CzgrDya7c=;
        b=wz3lAB+16helpvgZwMBmQlPQWdAwQd4X/2x9PglroBOZccKWEOHcBX5WLH67OiMSjo
         Aac1dYscvjjTsz8vJiD7JKqP2dzf4xBUO69z50Kvem91EjNBMnC65lFipzWP4RRVkC4e
         dqZLKvtf5zYZzRX5oaDdtyPLDRjJIqkvetcEvv9Yz0EkhhyE5hMwR9uNi4W24jUZYzQr
         rmyg57G/GZb6rc2Vy09tMnmLdEOrUc/iqQSI+QqrJXr4YpzqAFgtZLG9AcPBpJdYCDSW
         Ks1e6+fCARz1j9IGYX133UrxYSxGxrX1ONFsyMklq+mgWxp0K9jtWALzfUHKVRczol2Z
         EwpA==
X-Gm-Message-State: AB4q+uHrXQx/+OfNwE8OYGKWu1ATG/Yz5VO69pzr1c4gijCjDkY6pdfW
	//TOw34c8rSWIi4rCE6S9w8Nuemtde+kOt5hBU9fGXMHMnUa4PwcI/ZiEJu4fMqX2qSeQNi2HEu
	y/+3WPXQcRTnJg0+M3udgXEQePZJvlmJXEEEt0LMSlMKouqRp14r1EokEWaqu2FoecBusBddJoM
	gmdw==
X-Gm-Gg: AZFdTZeAoEYuyg2yf5eSryePmnOF0LimzZDN51UTqZC1VBe5CK6SbznO0CiGcsIfp3o
	xUmWxT+/WsRJc39uorV/N+HR2oD2u/iDiZAQT0iVkdK5VNTw4irNkEhi9ExL0uC+UsovLP64oWE
	7kur8cV77TEEZwTa5gr6S9MaWc6Q2YZrvtOurduIJFx4ru5MRndhrsEzs4xTzAwRtwGkXUFFppu
	BP1hV1J7p/EUMzp4dCb8bpZrVd/6zaURVFHoDeYlBrRqdM/Emzdd7ujws+0m9HjT0MYRDiEdhhV
	EHVSUYbTRUsJ5zkNK0qWnBze8fcpl6zP6A9t0aipTm0nXmeuRtaCiVeHiBk8fg2CF28RIGKDWkw
	d8xKdzfChfRdRGS+mE0n1tGlBX/y9nA1lwUR8hekkk5ey3/a2hoWaMBbXyn4fIpXAXmMfXm+i5B
	PMA2JnDpB2sHI7g1Y+tU4ei7b94k3SMQFYTwHLb0joC6hrbFZuFHa1GNjhIifUxV16nCSxShEQT
	l8/nw==
X-Received: by 2002:a17:90b:580d:b0:3b8:adaf:db13 with SMTP id 98e67ed59e1d1-3b9701fbfc4mr3125107a91.30.1797574669088;
        Thu, 17 Dec 2026 22:17:49 -0800 (PST)
X-Received: by 2002:a17:90b:580d:b0:3b8:adaf:db13 with SMTP id 98e67ed59e1d1-3b9701fbfc4mr3125082a91.30.1797574668313;
        Thu, 17 Dec 2026 22:17:48 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c3a3sm9988120b3a.5.2026.12.17.22.17.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:17:47 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next] wifi: ath12k: clear group registration state on CUMAC setup failure
Date: Fri, 18 Dec 2026 11:47:33 +0530
Message-ID: <20261218061733.2138292-1-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfXxiPN2sn4dwck
 VndONhG//zZjTnASq1Vi5U7d4K964u2BZ3kaWqkpFYWwFvVIPmaW+MSLahirhun+e3/zNX8L0ES
 bUt4DS0sf4kRr1RstWhBRwfkzAqLem6fXDP3k5B0OBPwuLUbEIX5xikyitQskJ+gaHDAOicI7of
 Tpp4ph824PmScLggjD68HDi0xMDqWOeKZkxbbCQKlQdEgi2D3sRD2vmsdfzHLKiL6LBhZ/gV6Bp
 R3YHT76LULuI+9d+y4AShO/HtZUNnhCOKlIgXQRR8z5AijWaYa+GqWWnCgGhK5bGcRq4JFCZmqR
 J3yKRsAVHbYwkn6v7JrfTCHC+p027lTv1PDq9SfFyxtWVAwPFJwGhKpdww1Sq7jfLMr2f51A47E
 eot7Yb24WgFQDLNjjm3Pp44dQ3LRMnoBjTA64/LU7XuMtb8hsuA9NCyQs/phDv+WbV7qDwKDnwW
 tiHoyRaXTRIP6ICbwYg==
X-Proofpoint-ORIG-GUID: uXGeoJWbLtMXJ96Cyom_-9ZeJ6k4GC_9
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24d00e cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=5eMbuMZNq-drTRX4ZiYA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX92IwhuR2idGq
 mnZIR1lPiCXJbAdl9Fvi5TVv36+8aMGV2GTRDLvY/lswLV8yseNOE2/VtO2WrDCRob/qsMgjMxY
 qBvdC7GJ64IcxU2muyJlwENzTKpIWJc=
X-Proofpoint-GUID: uXGeoJWbLtMXJ96Cyom_-9ZeJ6k4GC_9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024

During recovery, ath12k_core_hw_group_start() reuses the registered MAC
hardware. If CUMAC configuration fails, it unregisters and destroys the
MAC hardware but leaves ATH12K_GROUP_FLAG_REGISTERED set. A later group
startup can then incorrectly skip MAC allocation and registration.

Route CUMAC and MAC MLO recovery failures through a shared cleanup label.
The MAC MLO recovery failure path already clears the registration flag;
reuse the same cleanup for it without changing that behavior. Use
test_and_clear_bit() to clear the flag and unregister MAC hardware only
when it was registered, then follow the existing destruction path.
Preserve initial-startup cleanup and the original setup error.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Fixes: d38f1af852dc ("wifi: ath12k: Add CUMAC device configuration command support")
Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
Note: This change is rebased on the master pending branch.

 drivers/net/wireless/ath/ath12k/core.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 291c2be0c8a7..26ebbfb3f7ed 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1254,17 +1254,12 @@ static int ath12k_core_hw_group_start(struct ath12k_hw_group *ag)
 
 	if (test_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags)) {
 		ret = ath12k_core_send_cumac_config(ag);
-		if (WARN_ON(ret)) {
-			ath12k_mac_unregister(ag);
-			goto err_mac_destroy;
-		}
+		if (WARN_ON(ret))
+			goto err_mac_unregister;
 
 		ret = ath12k_core_mlo_setup(ag);
-		if (WARN_ON(ret)) {
-			clear_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags);
-			ath12k_mac_unregister(ag);
-			goto err_mac_destroy;
-		}
+		if (WARN_ON(ret))
+			goto err_mac_unregister;
 		goto core_pdev_create;
 	}
 
@@ -1308,6 +1303,10 @@ static int ath12k_core_hw_group_start(struct ath12k_hw_group *ag)
 err_mlo_teardown:
 	ath12k_mac_mlo_teardown(ag);
 
+err_mac_unregister:
+	if (test_and_clear_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags))
+		ath12k_mac_unregister(ag);
+
 err_mac_destroy:
 	ath12k_mac_destroy(ag);
 

base-commit: b23861d78e950564e593b39a42cfded93d87a1b1
