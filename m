Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448760;
	b=L+6O0GhY2P7C4YiIi9TSDuIDFuvRHf1LLeQyYzytvy7q5xlpn8J8OaZTq9smhOscaPSa
	 iaQ3w216E+xsjonyxIYw+giKz8jRCaqsZEKKbRpA0HlWzpiFUkRZAY3PAyuXlFnFd8tvh
	 qci2DyLbh5jlRv+1PoG9MidFou4fW0OSzGx/lKuwjAP9N+8pvpCdwvQKKwZcqFSEjXzzP
	 eKZ1TOy5lJ1SfFoqOHSR1qrBHx8z0TnHp8E8ooZWA8ULGxC/s5zxnIh8TBdhWlnPZvCJ0
	 wBN+aj3CXuJt1VQ/oGlUN8JW/TGj99ZZejNKmaSP40pyGx6KxzepMFy+LTjqk/Uqs5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448760;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lipoIEV7UV+ZxRRiLGos2TJiY5GPCRzXwNGgla4HCTI=;
	b=jPzkOrTAUdGTa0p1SIL10W3knR8semDI7Pq13n4fDDHotY8pSFJWzdSPKpHh395GT9E7
	 BpOkTzt5L9Lr4Jf1vXEf5+QV2pC5klJdb46x7D+apOqz1jbFjGky+SPowKXyNN1/rcTnj
	 HEi0fS5nSGMuIb0cr1vtSyyQJFDPC14Mo3lWsJ6ZZO/U8qxNR2EBtNZX7cxlXRfKl2cNs
	 b0roS52wT50l8rhoIaNOtLiFIpZO2utPxmEKRYbygBEv0EKZDwjTKl4mTD3d1INYrtczA
	 nmlRdLjFl1f6jeBziZoHbCyqznja9YUitTWicPhMvv202vhWvQ/sj9Rnf/vbq7pPuaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xtcawj+D;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EU7qaQnn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE1AA606A32C
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 19:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE1AA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xtcawj+D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EU7qaQnn
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGIXW3i1030842
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 19:19:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=lipoIEV7UV+
	ZxRRiLGos2TJiY5GPCRzXwNGgla4HCTI=; b=Xtcawj+D6zbcDXLeLdXBKUhB0nk
	DSdKeg856tzZmiQnuR3aY7Fjec9eA9RNkKHvQS+zSR5eOHD+HwSq+ABVpS26Sk8D
	IAIoNixhKhVxtGLcn5qJ+qPOW7ipDM5hfd+PoJEyUHxrDqkpdXeNCj8RFsXJmgEY
	Me5wYOJrSDEGsZ10zk34QeW1EOFoFbp3FToRp1uXFHTQj/0eHvOFLbHHtepmZySS
	JmbBrZwt2QR73xcqfUv93/pixNmevabWVQcSSH3wor/ISia/ch47ij8x79MzrKt2
	zGWEnH02WFpHLMIqaNR2UsSRBdnJo6niIu+SZrBPZttZUXYDJotaLKU8FQg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e07db-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 19:19:18 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so30011925ad.0
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 11:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797448757; x=1798053557; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lipoIEV7UV+ZxRRiLGos2TJiY5GPCRzXwNGgla4HCTI=;
        b=EU7qaQnn8QRbsw52w/w1wsGv+OjwFLGBLQpAvm2pDZ0qLQdvHUX/FaSmRPbNM0yd45
         PcBcz4bjHQns6C8AHGuRb8NnNRrM8zcrhxZCDjyphk8ILdoHX04IfZEiJwTc6UOGJZ9r
         CNyN0kHBXzRKC37GkB/cOcwEAsaDbGfS4HKPIR8j5RuyeqqWgPzpUcJIt1d79Ht3S3n8
         VjmJ0QyR+q01dhLWdoJEiEPcAsO+Gd/QcGL/o7yyqqvGTwEsjKougWtLOniqVlkxIy1S
         fUW31IOurX0a7EsK6YBegldtTOPg9MA0zFFXpcLaWl8xn0xad2K5u4Qm1XDHqbYsXo3l
         cr1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448757; x=1798053557;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lipoIEV7UV+ZxRRiLGos2TJiY5GPCRzXwNGgla4HCTI=;
        b=ZJi5K/O/oBKewKqCc5wfQ91uTbUfWo8XzEk6D8m4KC6ExnlWunmLihTeUCNIETp4+r
         M2893BjuC5ZzlK4NOymMOyW4rj+SHzSm6HtEUGsP36L7bFEvVK15bU0C+dMxdv6Q9cNQ
         MRaQFKo61iQc1KuF0+NcGQMyjdmeg4bPATWkIer1HbRt7KKvC6e42PNR7oe5dSikfmcQ
         57Xc4SfF7HTku059r1frLSE0oo2ksWH5saor1Re2sGwCZcNnyDcsLRpgEWKAqTreccHB
         GH9+/8jzmRMsE5AMx4/G2gbKQlPhFvuW3pUlrW4ry+DFfcjEVfK18RpPKGQMyWcmc2wG
         vQEQ==
X-Gm-Message-State: AB4q+uH8HkODQsUakWg3Shu7HDc7n+iq9owSJY5x4h7hRuqsNGyViKEO
	iDF6ME5O/GyRItbTDPFg5QZdPv/ckcNmFKvHQ6KtRP9L6w1CioyIEGYWURos+2PZvBIdgU1LzUR
	MAoeIi4WNRbINR8aH3iySiqbHaKsjRVC/vRO2eXYE0WSOPqlDczV/TKUyx8R3F5RXlys7bw==
X-Gm-Gg: AZFdTZenoQPSyMbaSw+Nx3AZ86lAO84PIu1mUPs197ZShW54K2/52+XlLFcIfTDQbKY
	wiKwCI2bAGzEueuoBC+tDv6akov1uCH4rJhRCPVFXt4azb8LRQIrny6Y00q7jv4XsA0P6d73Jmw
	fht2L1N2uQpChvbpPJdH9XBc2k45wWNsKA5WNzzYAId6UC+gkC1tgA03d4Ul9zB1EOQCvwxjoCa
	THMjZ0yl/T9VPqzwjq9WdiOAngWKEvsP67e8MF5Di5m4ivj3CdpTDAqHrMKG5wWE1YStEFyf2yL
	lwLmCI0kK877zmt4dud4gM4f4D/xtiF9gV4nQHwfhkuuO2HoG0TH0lwFouhjwBKnYnjLuJjjH9o
	C3u97k1ttISU0eb3nuaAmQJPAGQ5M+29giHUKTDneg7+3lkJfkJ7VWgEWSMSigLkMsuj+RddCY2
	Tjo1jFHXoaX8rWTo8bIN8U7u+rXj+ois3IUuxLC2e+Vg+rB/kMHTLpDR1PSZddFoN6dj+FaORdJ
	jeV
X-Received: by 2002:a17:902:c94f:b0:2ef:da10:bea3 with SMTP id d9443c01a7336-2f51ff5c44fmr38249285ad.11.1797448757279;
        Wed, 16 Dec 2026 11:19:17 -0800 (PST)
X-Received: by 2002:a17:902:c94f:b0:2ef:da10:bea3 with SMTP id d9443c01a7336-2f51ff5c44fmr38249135ad.11.1797448756802;
        Wed, 16 Dec 2026 11:19:16 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9cac2sm54593575ad.50.2026.12.16.11.19.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:19:16 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 1/2] wifi: ath12k: free TX status buffers on DP setup failure
Date: Thu, 17 Dec 2026 00:48:57 +0530
Message-ID: <20261216191858.3801329-2-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216191858.3801329-1-praneesh.p@oss.qualcomm.com>
References: <20261216191858.3801329-1-praneesh.p@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b22e436 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=QaOm6-Dv5XPBVlhtJsMA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: _eNJ-NDEEhVHK0gXSIPzljHCzov0HZKb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfX7rFY4WUvTE41
 n18xNZCP5R+ikDV8so2Motu0/hUvQf7O2NKFE3YxSzRe8ywoIutRIBGrSKKKZmys+2IgunqtLQl
 gKCdzR9yLyZIIIiDlS1avaflyOiefy8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfX7eVspd3lsYJa
 2qgzdj4Dhs+86qAbT7mqj3zQ7XN1o9XxaA5IlwWgaHJxjCb+inosg7fWt8PzkUXKQr6EVdZrNzZ
 m0GBf36978SK3qDTNRAkVm4d6hCZEK1yVSfsgQ87eeyahZEaedeYlFN8LSVJGwIFU46SKp/aNL7
 5gcdbNda7vSKE01sSYWoOcxZu1jLJq01MOgSNWZ3RJeaK/3P/8Hm4lytXmjelecSH9sGZEcH5Zh
 INPo2o4PJbRMZ4Wvp2oTZ3mk452hUkb9STmVVvtEPskn/GN6DQLX4uMOX8DiuaeeGzZEBBRSwhF
 +eHGs2tcto4R8HRQDRRBpG0Q861KTmEbPpFpFjYUp73nfMjtMBWeWF2yrCQrPGk5uSiZBES1/B9
 C6rLbZFvqvPFzKM5AKU2mnmzaQPXyl/ZjhDzWed3o+sJq1e4I1ZsbCzwfXP9TRtGMGTkfzrdhYt
 7OpIz2tAeNigwtU/ciA==
X-Proofpoint-ORIG-GUID: _eNJ-NDEEhVHK0gXSIPzljHCzov0HZKb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160076

ath12k_dp_setup() allocates a TX status buffer for each transmit ring.
If an allocation fails after earlier rings have succeeded, the error
path releases the REO and ring resources but leaves their TX status
buffers allocated. A subsequent RX allocation failure also skips these
buffers. The caller does not run DP teardown when setup returns an
error.

Refactor the TX status buffer freeing loop in ath12k_dp_cleanup() into
ath12k_dp_tx_status_free(). Use the helper in both normal teardown and
setup failure handling to free allocated buffers and clear their pointers
after partial TX status setup or RX allocation failure. Run this cleanup
before releasing the remaining DP resources.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/dp.c | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/ath/ath12k/dp.c
index 12df69c69158..b5990c8a78ed 100644
--- a/drivers/net/wireless/ath/ath12k/dp.c
+++ b/drivers/net/wireless/ath/ath12k/dp.c
@@ -1141,10 +1141,20 @@ static void ath12k_dp_reoq_lut_cleanup(struct ath12k_base *ab)
 	}
 }
 
+static void ath12k_dp_tx_status_free(struct ath12k_dp *dp)
+{
+	struct ath12k_base *ab = dp->ab;
+	int i;
+
+	for (i = 0; i < ab->hw_params->max_tx_ring; i++) {
+		kfree(dp->tx_ring[i].tx_status);
+		dp->tx_ring[i].tx_status = NULL;
+	}
+}
+
 static void ath12k_dp_cleanup(struct ath12k_base *ab)
 {
 	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
-	int i;
 
 	ath12k_dp_link_peer_rhash_tbl_destroy(dp);
 
@@ -1161,10 +1171,7 @@ static void ath12k_dp_cleanup(struct ath12k_base *ab)
 
 	ath12k_dp_rx_reo_cmd_list_cleanup(ab);
 
-	for (i = 0; i < ab->hw_params->max_tx_ring; i++) {
-		kfree(dp->tx_ring[i].tx_status);
-		dp->tx_ring[i].tx_status = NULL;
-	}
+	ath12k_dp_tx_status_free(dp);
 
 	ath12k_dp_rx_free(ab);
 	/* Deinit any SOC level resource */
@@ -1602,10 +1609,7 @@ static int ath12k_dp_setup(struct ath12k_base *ab)
 		dp->tx_ring[i].tx_status = kmalloc(size, GFP_KERNEL);
 		if (!dp->tx_ring[i].tx_status) {
 			ret = -ENOMEM;
-			/* FIXME: The allocated tx status is not freed
-			 * properly here
-			 */
-			goto fail_cmn_reoq_cleanup;
+			goto fail_tx_status_free;
 		}
 	}
 
@@ -1623,7 +1627,8 @@ static int ath12k_dp_setup(struct ath12k_base *ab)
 fail_dp_rx_free:
 	ath12k_dp_rx_free(ab);
 
-fail_cmn_reoq_cleanup:
+fail_tx_status_free:
+	ath12k_dp_tx_status_free(dp);
 	ath12k_dp_reoq_lut_addr_reset(dp);
 	ath12k_dp_reoq_lut_cleanup(ab);
 
