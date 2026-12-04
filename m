Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400179;
	b=xtfwq8SSIKSxbxu3kZLw2SQQ3QRxzrWZm6IpQOz9oxHDJqMSj2fsS9aJqF1jtAy8xAn9
	 i/l2g/1xb58IE9WV+d7JxDD23eG1eOuQuuw5ES5yhYhYJJj/QXwGri0agMoPPdg2ZXOck
	 AkQoWDEkRmxqW3/LZ28LyUWSTAbFTztv9UHejx0U6jg2G9/Af7e/5/IY0pMkQJtXt7N5Z
	 iTnc+KBDl8QyEXtsqEXRykgRYEKohh3pCcluvZa3a9ZEZPYW/V86LvE7+BJuL/l9GRkYR
	 IilxTXpC+K6kFV79QXt06PNfluqZ/5Ihj1cFv6sFuvzv4tK0lMmzYg6kiMU/FJxKC6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400179;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zG9lwdpze/Dd/qeSlv+BfGK5RlCWRNirHRIa/ppPCSw=;
	b=2KwsIkqi+4rb5g2ofewIcWF2bmRxLTOiiBCp3SEgIJBt61nE3mXQJXSFSjOPbiEAvbnM
	 X37nz6Yx8mA0LMxV7JwvLQbIAwGWfHq9URr+ochiKUwa8tCVokHfS16fkFDi3asYHzd8o
	 NTVi4WPRBcmfsuWb+sEn3YiXi+3NKneFDruJxwLYgCzpqNFSFBCaVV5cneQVgwt0wKUu3
	 I7fhepScOYCMJ2Dn2NIOCMf4gkmbVz0kGfD3FyyeMxDVTaxCGRx+LWbVdLIOdzvRgeHrq
	 GALMqOlLhii9zeS5yWvnbDHLNHz3Yh4rdlWmLpmDQ2bc8du6gp2YYnqPXPsuPadM5Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h68+lLsL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iKUMSlG1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A84A606A33B
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 16:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A84A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h68+lLsL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iKUMSlG1
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EQhKg2725319
	for <linux-wireless@vger.kernel.org>; Fri, 4 Dec 2026 16:02:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zG9lwdpze/Dd/qeSlv+BfGK5RlCWRNirHRIa/ppPCSw=; b=h68+lLsLerZR54+C
	D6YA6AfCF5z3hlYRJXKyXYkEKfM+EITQVzwQotktf/ej6tdfTJeaZtE6uy6+uMK7
	TQ/GApRc6X4YnKqUzGBUcvZw5gBwrj1ZhyvJfsUvEqlbLGsI19XGJecM14BDSa/f
	SctJnr6AwN5bpxEF61yh00qb9HQ4aLH2PQpQRG8HJVjXpci44/wgbQuUJBriqGqQ
	K0sUPSpRI9ytp8tY5kfKIp8GqVCkEe1foxd6cztscGYY1Qk2p13rhX7+bEgFGQT3
	w3rFOj2bCuKwKOMMW47KHJVXO01MWVFtZnRSn8ZUMMPKS6sZO7owBFj2O8tAgqTC
	ENHvIA==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8nhyrq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 16:02:57 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67dabc6d5dfso1834661d50.2
        for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 08:02:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796400177; x=1797004977; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zG9lwdpze/Dd/qeSlv+BfGK5RlCWRNirHRIa/ppPCSw=;
        b=iKUMSlG1YY31LvwCPtAKe12tlt+yq4OqPcHBd+1qUuBYhsWXfh/JepJ76dLZKxgVNR
         WZ3goRv/Jy5nJAE7IEW1XOlLMTJ9LM8k5T5YbcHSrbCS/KY3o8oUXA83WHZOqgae7qya
         Hck+JsqQwjMfk0UanZ8AS5Hy5Zbpz/EOLZHtkNUuw+6LORM226F+R4YD3T1Wm0Xtt7d0
         qJIOeOwaeN8paT3otWmJcVbaP2N5tgMr9NiUTlQ4y407V2kBzzbPt+WShQ+gXYIcwRJj
         1hg433C80eklyVSqgR0iOcv/A5jHdkjjR9o1WBkzWGL3yYEk+fXYXlZ4OOb+YRMX7OPu
         JcPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400177; x=1797004977;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zG9lwdpze/Dd/qeSlv+BfGK5RlCWRNirHRIa/ppPCSw=;
        b=ZscQaK1WMM1X64PtjbPiqw/3PYLnqR33jEBpSPu8rrPi90j1AN00OwqXtm3x4uilS1
         jItKMRRPTRUDMc4aP+YlqK8WMAQ0cbKIez2A4A8V/AKjr/IYkzqY7G1s9B3Eu6rj+/CX
         IsWDRfqeBwGJaQr0FYI/xd4SggTv1J2TDRIsDGCYTiNH6q+x+Ctw5GVcrRhM8dG0Hjmm
         78xUbMBHqQnU/vwVvqiNPQsGIJRwv32n9Xj/I0gqsrVdgVC951NnMdj5cUOAsU5EtWVv
         d0dzq3d9HKV/DR6q7rShpneDy4GHii0UkJsAcD0Y/4vSWn9FNrcnBnIhXPmNBcXIqGu4
         wXpA==
X-Gm-Message-State: AB4q+uH8xX7vP/mkbesjY08ad0+y8sqfeFGD23bDcjBmDps7mM68S0Fc
	mOPNMeccY9iNtTABbCH3DB1NcA/Ud+u+Oa12MmoaUC4T6r7qybV7WEKDwuKBXKZYrJUNykKtrjj
	04qFHyTXOqOQeGXtL/JGANifBwbRvYY3xK09zyY+9ysJlTTZHwfY7YFODj3jdPuIlwQWCoA==
X-Gm-Gg: AZFdTZdE1fcrMDT+bB9pQ+wk2Q6sXZaQVSGdHd2DbvFq+PeTT9yjSzvld9tCW6Bnizd
	sD7yU5hZsD7Pobbt4+BxViSBKCfLgq/FffCWoD2IVB49u0K9s/d0qmQop/XqAmjiy1vSALeY+Dd
	GsRCTU8u5kH5Z6yOhSS+MJN9FC9KzNnapQExIOTnv3wrtvppS8LYK8Aiuaeu8Q0EfU5QJNINpRQ
	t8QwLpHXDUdPZmDbA9sLrXDzQD99zm/Q7VDHRqXIXFCD3TQt6VLhysJC0Ypf5dioRqVePpQvwzN
	wNQZPOzzYX6K04dkzFkzsf/exHxB5BSgPOgp8S4jYtOqAQ5dibT1zw+O4wfXFdCy0J3CKA6buvH
	WX9J0iQ7pxxN1Cj8NQkr26c+9H2AphPtUgRIz0VBjYJNIeEtmM4cJFsyPIFubWHU=
X-Received: by 2002:a05:690e:a44:b0:67d:a8d3:ec62 with SMTP id 956f58d0204a3-67f6a3a8f8amr1280897d50.7.1796400176958;
        Fri, 04 Dec 2026 08:02:56 -0800 (PST)
X-Received: by 2002:a05:690e:a44:b0:67d:a8d3:ec62 with SMTP id 956f58d0204a3-67f6a3a8f8amr1280800d50.7.1796400175923;
        Fri, 04 Dec 2026 08:02:55 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cdc0sm66448905e9.4.2026.12.04.08.02.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:02:55 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 17:02:37 +0100
Subject: [PATCH ath-next v3 2/4] wifi: ath12k: use MICHAEL_MIC_LEN for the
 TKIP Michael MIC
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
Message-Id: <20261204-ath12k-rx-avoid-realloc-v3-2-d98c7fa283ef@oss.qualcomm.com>
References: <20261204-ath12k-rx-avoid-realloc-v3-0-d98c7fa283ef@oss.qualcomm.com>
In-Reply-To: <20261204-ath12k-rx-avoid-realloc-v3-0-d98c7fa283ef@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        P Praneesh <praneesh.p@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: ERpyjszEkm9ldQ3j-UQehjUXKLagFSc0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2MyBTYWx0ZWRfXwlABtStqX0TY
 V/F8L3S92+HIS6Gh1Gj2TC99ePeprkdxp26euluhOoXuqkiCToFcVeRNAdR9KSUDZbnS4KWyorl
 I4w8cx9KqYDZVIZ5T4J17avIUGt/EEc=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b12e431 cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=TY0F2RvhvldOZ2O7BigA:9 a=QEXdDO2ut3YA:10
 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2MyBTYWx0ZWRfX9+ecbmYbVaAZ
 SsVaV0vIrJkM8aBrl3FVZ9qAHeLCcmNG245pnPFCIE/Pkr+UP4hdAxUj7GQN+I90pONW5Yv572c
 MVs0jM3rkFYjUbiuyWcCViAo2copaIQ2oHLIRaUuF0WTZBw5mazt7cSKi88AlJYcvjDLqwFwVnd
 8F0D+e43E1AMXX2U2LWw25p2W2N07qt0AdWd7TrjAqxoWu1WZfEApGqmlxRqc5knYV3DLEwX7pB
 p9tIOKsvb7wX/EU+M/9kWfF6ci7l+G3q/vVii3INk2gbAOaZpoNRcdbMMcHJXAzlVquOT+5BCuu
 xBPcpKauJKbCnrrtPNTkZTS/QvJ6gTDRWXzDDLkaMEEQBcdAh1PfVsQGiSzpJ3WfpNL03h7bnvX
 E/rXnnMGO9oo4hM2APYrqw8dbOPWCS/Fq3a3jqJY9/iFVXzrIE/OY8jV9cbmizDFLbogwG5s/g5
 Dr5cGeu8Qf4at3VK1VA==
X-Proofpoint-GUID: ERpyjszEkm9ldQ3j-UQehjUXKLagFSc0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040063

The Michael MIC length is 8 bytes, same as the CCMP MIC, but use
MICHAEL_MIC_LEN for the TKIP MIC trailers and MIC buffer so the intent
is clear.
No functional change.

Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/dp_rx.c       | 4 ++--
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp_rx.c b/drivers/net/wireless/ath/ath12k/dp_rx.c
index 6003ca901208..063bc3e58236 100644
--- a/drivers/net/wireless/ath/ath12k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/dp_rx.c
@@ -1064,10 +1064,10 @@ static int ath12k_dp_rx_h_undecap_raw(struct ath12k_pdev_dp *dp_pdev,
 	if ((status->flag & RX_FLAG_MMIC_STRIPPED) &&
 	    !ieee80211_has_morefrags(hdr->frame_control) &&
 	    enctype == HAL_ENCRYPT_TYPE_TKIP_MIC) {
-		if (msdu->len < IEEE80211_CCMP_MIC_LEN)
+		if (msdu->len < MICHAEL_MIC_LEN)
 			return -EINVAL;
 
-		skb_trim(msdu, msdu->len - IEEE80211_CCMP_MIC_LEN);
+		skb_trim(msdu, msdu->len - MICHAEL_MIC_LEN);
 	}
 
 	/* Head */
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index 429f826923b2..f151f7de5554 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -1037,7 +1037,7 @@ static int ath12k_wifi7_dp_rx_h_verify_tkip_mic(struct ath12k_pdev_dp *dp_pdev,
 	struct ieee80211_rx_status *rxs = IEEE80211_SKB_RXCB(msdu);
 	struct ieee80211_key_conf *key_conf;
 	struct ieee80211_hdr *hdr;
-	u8 mic[IEEE80211_CCMP_MIC_LEN];
+	u8 mic[MICHAEL_MIC_LEN];
 	int head_len, tail_len;
 	size_t data_len;
 	u32 hdr_len, hal_rx_desc_sz = hal->hal_desc_sz;
@@ -1053,7 +1053,7 @@ static int ath12k_wifi7_dp_rx_h_verify_tkip_mic(struct ath12k_pdev_dp *dp_pdev,
 	hdr = (struct ieee80211_hdr *)(msdu->data + hal_rx_desc_sz);
 	hdr_len = ieee80211_hdrlen(hdr->frame_control);
 	head_len = hdr_len + hal_rx_desc_sz + IEEE80211_TKIP_IV_LEN;
-	tail_len = IEEE80211_CCMP_MIC_LEN + IEEE80211_TKIP_ICV_LEN + FCS_LEN;
+	tail_len = MICHAEL_MIC_LEN + IEEE80211_TKIP_ICV_LEN + FCS_LEN;
 
 	if (!is_multicast_ether_addr(hdr->addr1))
 		key_idx = peer->ucast_keyidx;
@@ -1072,7 +1072,7 @@ static int ath12k_wifi7_dp_rx_h_verify_tkip_mic(struct ath12k_pdev_dp *dp_pdev,
 	key = &key_conf->key[NL80211_TKIP_DATA_OFFSET_RX_MIC_KEY];
 
 	michael_mic(key, hdr, data, data_len, mic);
-	if (memcmp(mic, data + data_len, IEEE80211_CCMP_MIC_LEN))
+	if (memcmp(mic, data + data_len, MICHAEL_MIC_LEN))
 		goto mic_fail;
 
 	return 0;

-- 
2.56.1

