Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009432;
	b=zjOxGq2hVH2LS9xaMfnlYhHbPK1+Hu9hSf1qKcTaL66oB11G1uhGqQGuJ/3S6Fi+vXAe
	 JUqJRY1lKlEngrBYkfMgiSPnFC/NXqjiGVXYGtyw2rszBmCiuLMFxtCuwAs9RfdoAOdC2
	 ygxQujDHJfG7tOm5SI+UUUus6lUmQd+vw6PokSbH0Fgx9XBTqNJCaL6UdN+9xFYKFWzTe
	 ehazeeJn9Ck6hntTAo7RnF9U1uEhtjhPZPiXHJYJm1izrbefh7VfQMY4GhZS6fUJ4EH/b
	 vsjKdAV/jbwAboe12hKpG4lypNF24GdhxBC5i0HWD22TSoT8emm0UCgwUN9bCNDVzaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009432;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r/xjY+RSOGr8oW2PwpuQ5SI8xfgQ9GViIgWBddIpsuE=;
	b=Dlvom11vHKfLktYGMyj5We1AzfvXVPIDPU7+V8x/x/jU4vZX5wpRq8IfZ4oQP7m9vhUI
	 O/GRc++Ng95i6th2+0+0kiWS6pHMB3rPYzOXpNJJMM7ktzSSOY/LhFR1Mj1d1AWKiQVTz
	 NXLguEDW033i2HCd0OuyCi4YtVyRG7/5RiASU+qnLgUWjOrlPC++X9cZoTT4VID9B60C/
	 5bbo1Ql4mCjEgCFSj4fb8DNekbg+hk24SHu+rByuyilkMAsK53E836gsz5iCgX/yVn/5E
	 Nx2zJquPHT+uZY85yZXwmlTPlK0bXiLhySzR9qOjxx+Os0plnAabvRmO9NG9kUwsEKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LUYS6gJw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bJI14KDZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB537606A698
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 07:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB537606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LUYS6gJw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bJI14KDZ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41K2x355421
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 07:03:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=r/xjY+RSOGr
	8oW2PwpuQ5SI8xfgQ9GViIgWBddIpsuE=; b=LUYS6gJwNBYX2cWqcMA22T6kG1W
	qCRdzvn0QutLlh9MZGOJ5z2669DLIk6ZccwiKrPPMJTarUFph3i9GpGgjlcjXyu8
	g1EfVVTkgRhvRpDyFI/8Kk8INLdvKJF3tEYHVE2y5CRSmux5Tl7cSwAmgCBrcxRT
	Er6E6yVq8uqUilrUWRiBAVsn8nUYVDgCh808pJb3Wvt0l2vp2DdhGdbdR0CcX/hQ
	dbdMYT2HcS4F1DgMeLvcDhYKdosf4nLTUPe0vEhdULF0ihb6VicPH3Wd2pxvd4Q7
	yyp9HNiEaimp3AGXPXJLtCLRMCxwRUseLbPk3YZeV2vk2rX3kng5StDbTAQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj30v3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 07:03:49 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f58b5fe292so17121395ad.1
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 23:03:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798009429; x=1798614229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/xjY+RSOGr8oW2PwpuQ5SI8xfgQ9GViIgWBddIpsuE=;
        b=bJI14KDZEIQEX4K3H4OM+jnoREH/OjNT/7gxji+wHU+EmvwlkliS3Ewh4ECwrb3Xnr
         dcwy7AZlVVcF4bltvmptsD6oSHoDSkJpj+R+rnk15QW8l6WWycZfRawZZmpMcRElCR9s
         LrkB38aX1Dowh+yx3MfnZDBz3+P2sAn+6qrPTtGaHfrCCcRoBB6oIvWfOTbVgPGaXIKw
         j4TZnmQR9KZhmSiKNFdW5F3zb1FAjHH7Z46FWwH5LqkO90s3ktieXhjIhbQGW5FsUv/C
         C4BhZpA242lfv3tvODts7iQQjYZPKGv5w1P6lc4znbSsfLrAmdUzm9tH9fOy1mPNXlOH
         KGyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009429; x=1798614229;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r/xjY+RSOGr8oW2PwpuQ5SI8xfgQ9GViIgWBddIpsuE=;
        b=xF1/N1jkV7alA4tcON4JcMtfgwCPuJg5h9jA13SdwTbwpxOwmFVhXiTf+bzktRogHP
         zajqoZ1+uud5ZT0HsIkUPqS/coDkTjkaj/4vKMZ2KBb84VOAb2u3RDUIf0et5vuIHJJs
         naVcqYlRnGdUn6aiKmx4Ed+VNEjtt54ies41MgypWA2x1vomyB+775AYUvKgnoe5vP4B
         K/APEeU+o4QX4t3uE9MmAcVzHngH/HI67r22Crcjp28V6STMbY+Gu7R68RJJyTfx16X+
         wGkj3Eh6aXUMvZNM17ExmLGA7IZYTbWEk4GbzHQWsn/ieU3YylJp5GQm2RBeUCyg/m4p
         ihcw==
X-Gm-Message-State: AB4q+uGzKL3RE116c9bWm3TI2e4NWOlgP+rUbZtm2vzRsZZl+MtedXkk
	2uoiy3brOxivQTL0gYLms+uIxKlYhFf8assLtD1QXrtUAcDfG/opraQCSKhrL+0GX6g36dg9IKa
	f+xkSCcwS/hq5uzwKroWAyINpbtyizskYpC8WecjhMkaGKjPoK4keYT6a/L4fLlRi9GMoAQ==
X-Gm-Gg: AZFdTZfD2lxj54oMZbmK5NkvV/xyNdZTWiysPfX1BRHYJPePQw/1xR1fe/qpsU5q9W/
	cTiES95X1aTxgnHp/7HRCbDQiYpZ1yR/oUJQMIIrgxkJxeBI8Qid/MJY9eXMEqOfp549Mj+sut5
	ilu2JTAagO5Zr94hDAO+VkUrco76jQrlFl8uEQX67tOktvShENGRK5m/vHK0qwYspFTAvDv4sY9
	QRK2mMNOLGcUcj39ZqEh3+9Z0Gg/+2Qo3knJtyO3qQ9QdaxYeFyH97BRJEKoPSJG+7MLuZx7xMs
	ONEekqKVk01S9VD6NY2i5f9w6eL35XvH/HBn1qjALhuaCHi1eFcn9QuAoEK2KZFY8pFNYGLdwet
	UZNkDuKxoo8g+Gk6+gF39uDoOfjAppYoPn5FPb1I8jfYnTaRZSiTzmDgcqCfvJM5rSuSOrmAlNm
	+9FHTnzQDyG51Qtcml5hXIjVbtGtL+56aSzrEwZANvJwNr79g=
X-Received: by 2002:a17:903:1a0c:b0:2f1:7ba9:17f5 with SMTP id d9443c01a7336-2f7722820b7mr31842335ad.40.1798009428813;
        Tue, 22 Dec 2026 23:03:48 -0800 (PST)
X-Received: by 2002:a17:903:1a0c:b0:2f1:7ba9:17f5 with SMTP id d9443c01a7336-2f7722820b7mr31842105ad.40.1798009428212;
        Tue, 22 Dec 2026 23:03:48 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm85815605ad.2.2026.12.22.23.03.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:03:47 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/7] wifi: mac80211: gate DFS multi-channel combinations by opt-in
Date: Wed, 23 Dec 2026 15:03:34 +0800
Message-Id: <20261223070339.2177493-3-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
References: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2b7255 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=wOVc4LG05g-LnUb9HfUA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: jmJgogvD3mvuDXE7H6ofRhjJHOcVKwDf
X-Proofpoint-ORIG-GUID: jmJgogvD3mvuDXE7H6ofRhjJHOcVKwDf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX9ffZWgRwBOHV
 2MhdCRC9114Lu0l7xAkgy8bt7QlmYkvHvmONJYgfdJi1M0PcafmtiHQHoEtzp3ja9yO6dcoLlRn
 2RAdynffFjR8MdJzBD+SY6CwlBAEor0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX9foCJy6HHS70
 y4n2XZ+VtBuCtEBOPRuZghGGFZF9ajZzoAIpdofTH8M1TmHJcCWhfAjk4BjbotysACb7mUAynHv
 +EFv4p1mg0rrtbm+Hc9A9kaLWaPBck/dRkQXUSdXJ4otfhA4JPhLT6KkBC3RKvnxSuapv+cdcjE
 DUOXPSORP6JBtkNFmJxPlppl/OTThdgrsEQssc5cavfOI1lz03I1chxxKcPTK27gLrVmXu12ij6
 FyaEbV6HCsvGz4rDbR/Nk4qK+1GvTUORlDVIZibzmdQXmL4mg3U8kjmkYncGbpt4HuZ/mb8IO8L
 8IjPQ8pTOSVLk3TCStTQz1PJLyhkiezl1jhjWyrR3tGLRkc7MUKTukktOnK1Q9isUUO8ZiNdEiH
 koFXSWgOTMoIKjZOyAI29NXKNOY5QuzvHyYJAyPCG+zOary0kp8Gy3aUS/0PcGQwW2/OidoCVOk
 Vl5msAQ1xkRhUpA1Pvg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230025

ieee80211_ifcomb_check() unconditionally rejects combinations with both
radar_detect_widths and num_different_channels > 1, even when the driver
sets radar_detect_chan_limit_override. This prevents mac80211 drivers
from using the explicit DFS multi-channel opt-in.

Treat radar_detect_chan_limit_override as an opt-in gate in
ieee80211_ifcomb_check() so that drivers providing channel-scoped DFS
handling can register DFS-capable multi-channel combinations. Keep
rejecting such combinations when the driver has not opted in.

Signed-off-by: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
---
 net/mac80211/main.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/net/mac80211/main.c b/net/mac80211/main.c
index dd00f126f037..10e1b210b3a2 100644
--- a/net/mac80211/main.c
+++ b/net/mac80211/main.c
@@ -1113,9 +1113,13 @@ ieee80211_ifcomb_check(const struct ieee80211_iface_combination *c, int n_comb)
 	int i, j;
 
 	for (i = 0; i < n_comb; i++, c++) {
-		/* DFS is not supported with multi-channel combinations yet */
+		/*
+		 * Allow DFS-capable multi-channel combinations only with
+		 * explicit opt-in.
+		 */
 		if (c->radar_detect_widths &&
-		    c->num_different_channels > 1)
+		    c->num_different_channels > 1 &&
+		    !c->radar_detect_chan_limit_override)
 			return false;
 
 		/* mac80211 doesn't support more than one IBSS interface */
-- 
2.25.1

