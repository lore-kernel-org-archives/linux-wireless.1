Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577131;
	b=VeMFT29Vr2Rq691RkqaBoxPy6WoV3vbe2FVwCttDOqUe/CCVQdY4cooNnSjudS7Y51QH
	 esUTIDDlt0t95Yy0O3If15+EfoE3C3xPFLYkGyjmQd3auL5Tz8l4o36KKxmo/qNtfL3Nx
	 QnAzs/tLmyR4s15kNxWuvB4ikCJO15WjgMtV8+FrtfrqlvolBP3gjjYQ8GeEsaeg7UZvt
	 uSDzwyaEVZLb7xOS9/VmIcANiQSdGpUOr9r7G3CwDW0rjgGAG4XvLmNWB84MRW3w127G3
	 YrI9GoxTzAkrEAPPoqgIjQ4bfTDp5OAVtF0J+yQe6eQOD/g6R+1YsLTvHqTpBfQhk3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577131;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x3zQetBf45/PcAJx9KZKPNE9BkuNZOu5/6iTj0w8p1g=;
	b=lfRc3CaqnBf8n8WYf7UGynf9LiuZazivYt4F0+Btvf/KdzvxJMV8CW3HLCMpc151iKTn
	 h88hm5shmV9DlpsSsqyEsDCdnW9ESFrc+IKCAFpGJySpcqmSFUxHaJK7uqv5vn5PxCOEm
	 V3BVSDNuER62Bj6HzPPabjuqNmr0FqJVVszyDh5Vy2YwYRtw/JJJ6EwMzF0C5YhuiY7CA
	 uzKsbb/dx6OxgHNrc/CAwD6vXCHuFQ8P5El0MxeEEEH+lkGo/g2XNRH+9Ouc0matyppkt
	 nDJtuS8glCAYBTGwfLX1D7+GPfHIrYU4dxP9S0AV8jkA0hLw+D0wzphdGoRCeIMISGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F+mCAL6D;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EORsoq6E;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45452606A684
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45452606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F+mCAL6D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EORsoq6E
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3cIrG2107006
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:58:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=x3zQetBf45/
	PcAJx9KZKPNE9BkuNZOu5/6iTj0w8p1g=; b=F+mCAL6DhuOSPaVC+lqqJ9o3gMX
	F9aCcpDcuYR6KlHhIZLNDKVSJGPdeLEc64XBAP9vpQOO4IhSfN1VRYVTaUqm3OqY
	Vu1IYem3qeJezgKziJc2IvJfh1kRZz44x6LlK+2ZeS4g//kEFxANSQAutPhj7q3A
	Z8lElXONnafriOVKGQsVWA2y5L52hpglxLlz1d6kNDak4BjkZMJYdAxRfkORKYBv
	GQg5AnNtRXAEsKzz6S9AnOZoQPNYqpOoFDOqzT/RT8lma7MfEhq7CCrKQfKFFuL+
	GIgUJULCsBOgXr+BaFrKcBdm6rFbs7xZfLZMEk83e3o8abTr85ak90v2Ppg==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp882a3p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:58:48 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b608b74904so1523944c88.0
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 22:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797577128; x=1798181928; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x3zQetBf45/PcAJx9KZKPNE9BkuNZOu5/6iTj0w8p1g=;
        b=EORsoq6EmXAh6DcDEiK1NARv2lGHWAK1ABa/VTb1CTlV8fx3+ZDXNq+XPBNY9iz9Oe
         CzkANTeMG+oZWn6sTHa1nFNjtacMpV3Ue01/U6p83O28Hnt0EHh1DoTYtIztt7180R0o
         iMk145sFV0Kyki1989GeE5LpR7toNrxNkpt8S3m4SInEZm/fZpYcQ8CryYSD+PRPdoRB
         0L4oI7ENWCZYbK15ZB1LSEBJFrsYhAPTRtsyLThXiz7RTGMMoxiF0A98q/jDXZXWwprM
         D4wC5/GP8j/Kl6P9A2yiKSYEJvfn40McB8xTVg2yuJ7PYqmwwa8YmwvVmmHnhn7KSsmm
         NYJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577128; x=1798181928;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x3zQetBf45/PcAJx9KZKPNE9BkuNZOu5/6iTj0w8p1g=;
        b=f/bv7m/EWFMi9uN9MPLF5hUzHExCOepW/DAOUUHiVUe4uPqxy4yG5kfhcFT0SDOKfZ
         eVcs5dWCyIQoRbxVT+twetz3g8Yyl0o5ObWiKAENKcwd2sIfoMr2+OLp1gq3w7lvqpXb
         PAwL9hY8WQz7lQV0w9dPNdLmW1Bd01KSGUrUhEbyQ0cD/GUKOpeqNaNKgA8sjZkSIjYa
         LvN41XCJpugytaEB3vgC4L2ZSuznAAnN31UDIqifD4BHwR39ic/Gm3voXdDC51x0cY1L
         Q16XJ6GUZttJf/enZs8A3BVCwb4g8liAQRKL6pOL1bJg0D64wQ8lEfJFoX1sLAVCx6OF
         pd+A==
X-Gm-Message-State: AB4q+uESog9VHPqVK/2ugG5RyOEvVrnnPGbKLD71BirMb8Ii4kBNUHbZ
	Ht04i54ONU9+GsnXrmOxUZGDTBq6oU0PgRZKDn7a0xA5FCYYVGPEOKEjW6DCGmbThqxp7u/u8YD
	SfEdrr5b5tx1+Dwew3Mfv37h8RbW42KDm5AWqzXZBNFgk5IFtva1wg2948hUXWvXrMjOURw==
X-Gm-Gg: AZFdTZd0yDl2X7TpuNaAfKvBqrzooU44XFWJVHiCpWzxC6oTmQ8QqPg+6kwTMuOr+Ek
	+eutUu3503x4g6F1eVAnIXBh+6OKHbgvCp/FM1uKgXYGrrKHumZPmnbkNkXUFzhsrvbirbsn4yB
	Ynu1QMe1MsH9tH5cVOUQ8+xEZz4+ixJ/Tq7HfpHErlSk2jE1E6i5QX7REhvjCK0+UrApr4boLT9
	Iw4nRmTA5j8Rel2NcCdHaYuKfChyGA4PWDU+X/MYHtr+vvO5MHDU+yZkPVVJQ0QzqFFWwPPYKaK
	KV/KSYgbPu3qZB0YvbiwJM71HGcMGWLBnVlFbGZTT/8SKY2nzYMGqeNTDphNuzWtV6QjAhd8Sgp
	82aBq6Z/8Gxqv62WQbwjzbJzcB9aePZ1rSWisCABtfa7kHvhz48wRhCsReaAg9wruyPXYwj9u8c
	w96ZvWrigGNwldIU653YxxGvdFvgwrWFzZhsvpzHhT33Ji6NG3cwsbOQacIAuvYj6fkxGm0rUf2
	dUNtA==
X-Received: by 2002:a05:701a:6957:20b0:1b6:2426:d846 with SMTP id a92af1059eb24-1bc08327a2fmr4148978c88.17.1797577127982;
        Thu, 17 Dec 2026 22:58:47 -0800 (PST)
X-Received: by 2002:a05:701a:6957:20b0:1b6:2426:d846 with SMTP id a92af1059eb24-1bc08327a2fmr4148964c88.17.1797577127458;
        Thu, 17 Dec 2026 22:58:47 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm22627279c88.12.2026.12.17.22.58.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:58:46 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 1/9] wifi: ath12k: free SRNG allocation on setup failure
Date: Fri, 18 Dec 2026 12:28:12 +0530
Message-ID: <20261218065820.2192534-2-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
References: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: Co9atrDguKuQYKbOVgDK7N_6FhifLxw6
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b24d9a9 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=_L6H9NsnjaSOj343Z64A:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfXyYvk5BR8zJJ9
 r3h7GRHB9Hq0838TLAbjQz1VwP6Sb+8MpSzE69FjyR1N6oqKKxgFSXzcVTXz8z1GASqP0tDDrdv
 Udk1L57YfvQpK6vnh2VdfZDX5ESKY0L8ZbiBhzlw9PHRDfeIvUqyz5YBQO4HN565n4CURxB3Lj3
 kEQYjl8/JqIhKnr/cP1rWYveDWg15S/epuq3kPg2sSWsuW90pYahWsb+jJ/rWnqT3emy6yzPytN
 Sp0J5Qh/0YaBcKG7SVtnCO7hOTeJYPnxGJeiwYkKCv7wo+ZEUxwNYxhD8EQNskLCUfUH+qVTQU7
 A6sr6PfJvli2XN4sY/iOBEteFK6G7PRC58dn72JPaSF1TZEnuINvTRBDPVyQ/AUH+vyYcZL19C3
 LutJmNhugMTaoiZrU/akwpQ39Fhydy6OTxjove3WOa8emEbT0r+8NNXg8U3tSK/dnGFiF2yRpTk
 Logq/Lebxa/kEw5IS1Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX862jPBTC1zGE
 SKXfknwTD18AMEF8UneYIrnyNyNkDo5nnH+n3IGtFb37HMcypumCqfeYK0vu6Xsnms58vf3DR3d
 pM2J9FR+AZYu78rTn1NbBsCRpm6D5hM=
X-Proofpoint-GUID: Co9atrDguKuQYKbOVgDK7N_6FhifLxw6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180027

ath12k_dp_srng_setup() allocates DMA memory before configuring the ring.
If the ring type is unsupported or HAL ring setup fails, it returns an
error without freeing the allocation. Existing callers release the
allocation through their cleanup paths or device teardown, so this does
not currently cause a memory leak.

Free the allocation and clear its pointer before returning these errors.
This makes failed ring setup unwind its own allocation and allows the
architecture-specific setup paths to return errors without separately
cleaning up the failed ring. Existing cleanup remains safe because it
checks whether the allocation pointer is NULL.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/dp.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/ath/ath12k/dp.c
index fd23f49eb69b..442765315ac1 100644
--- a/drivers/net/wireless/ath/ath12k/dp.c
+++ b/drivers/net/wireless/ath/ath12k/dp.c
@@ -321,19 +321,24 @@ int ath12k_dp_srng_setup(struct ath12k_base *ab, struct dp_srng *ring,
 		break;
 	default:
 		ath12k_warn(ab, "Not a valid ring type in dp :%d\n", type);
-		return -EINVAL;
+		ret = -EINVAL;
+		goto err_cleanup;
 	}
 
 	ret = ath12k_hal_srng_setup(ab, type, ring_num, mac_id, &params);
 	if (ret < 0) {
 		ath12k_warn(ab, "failed to setup srng: %d ring_id %d\n",
 			    ret, ring_num);
-		return ret;
+		goto err_cleanup;
 	}
 
 	ring->ring_id = ret;
 
 	return 0;
+
+err_cleanup:
+	ath12k_dp_srng_cleanup(ab, ring);
+	return ret;
 }
 
 static int ath12k_dp_tx_get_bank_profile(struct ath12k_base *ab,
