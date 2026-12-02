Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198351;
	b=Rp0X2Jka+89WItc7Sf1jTQKGrznbDvztwBddkhq1YZYn4ULZJapAEivaYVW86TeTGkSK
	 eewfPuEmM+WfLNMRajhTEmruE9ceMR0/jrdyccaKeiMWfHBF8V+WYpRnWfKgP4Im9NMbO
	 bZXpRubaNH24cVMaXuswQpgby4bA94dsDJz8iFUW/2HO0TibD3uHKTJ8Aylyf83knGvBS
	 Oe+A5WxjvEsYYlDoUC96tUvJgOPrfHyYSt3Qgy4tJZn4cNwmZNrvXDkOjQd9EDfxA2SIm
	 Q1dtIV3M+qw+vbG/QEbfCbO/h+s3s5to8aEJFp4oHPe79RJ0gWq/997Hr+J7HEhSY0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198351;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SW4RgGCEXo2vT+QxN+Vdwul+/MTxpWgRHzI4kqJAD1A=;
	b=njDRQOkjtbnYbixJhjuU0N8ZFlNZcF49DCEi9ZIdn7gB6XAkntMmdNHEA2NSqlpPQj7A
	 QEPDBI2JXOlauu79l0q9XYrM2bW4eahia7rBkQVKF9sm1LgtauktqLSe4hoWeVPC6n6cI
	 3C19aVLQqpjndbPi8UHcZ/Z8QPFGhI88o88/GFKwPjaKHuo4ibJMcCCuarLDvfcXA+WrT
	 uPZ0bmBH2MekaQv7hEy1Y3q9+0gxKAcnLYUZk9WegmPRObZ+q+xb9QUfU9zEg1VV9YA4S
	 6bjlyGiIyMfWzPc8IS4a5otfbwIcVqzdX/fNXUMGdCIM4cligw3PDQcBlRxobVzLMjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F27ZnWbA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RgVOruZ4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDDE9606A32E
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 07:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDDE9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F27ZnWbA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RgVOruZ4
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p39R854732
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 07:59:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=SW4RgGCEXo2
	vT+QxN+Vdwul+/MTxpWgRHzI4kqJAD1A=; b=F27ZnWbAObIbcA1X9snpgfFuaYO
	eRG42TClPzmLDs2UodZKI5435d//c+gpG6iVaK/QQNH0bf9BMbLXHfnT6WCcuIB4
	v+j5zZkRbFU7PHcEFp3knw5Gdd8gmwsc6xGYQEYrHMufPUzkkOJHunPB3oUG4Nd7
	5o001rz1V42Pr4/+7rfmdBu45rdHm7Cg9JxFdRsSwMaWay/DmZY0vvZmgtPKKRd1
	LdfPR1JAV4whxi9GeuyXLZzhFi8mKzBIamHvmZ04NHXl1j5+9yH+0LgSk6VIVCl3
	blS7L6+DTkeNnw1dwDT10E1ZOIqbpzSdum1gTJsAiRizah0ZBSmZzjMPR8w==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kyag6k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 07:59:10 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b427e5a37dso10918583a91.2
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 23:59:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796198349; x=1796803149; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SW4RgGCEXo2vT+QxN+Vdwul+/MTxpWgRHzI4kqJAD1A=;
        b=RgVOruZ4CVUo2Jfq/IfFTVM6EYcfPY+CqmylRakmdxxesKm528J3D7YhKEFSfwYolN
         8YXckuMufTVk8KHgDvqrQjlauu7QmDZRCUsu/SdQjcvIzzuLRAVYtipF6gOiZmxt7b5u
         4EMBQOpN55oyAqXwFfeiwIUN5g6KnQ+PN5yteebGpm3YB3W63izuDLXRvr+hnEg7l/2d
         uITCd1GE8e/jRSACpZE+rSka+GhuvR+X2O5ydh3mxwG24bQ+21O7fwA1rfzwmmsgn5hb
         d5zY68ASzIBJJik1q9wQRcHU8Pb8NkxTwXeULCovSPD1epadcReQoVGB1QYlHQ/NpFMk
         uVlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198349; x=1796803149;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SW4RgGCEXo2vT+QxN+Vdwul+/MTxpWgRHzI4kqJAD1A=;
        b=voJrq481UZAhaA43kIr8rdqvZlYUTayZgdowk6KZTc0Smc9f+NxRQp1xA6tIFnVGat
         e8wyyJhB8EHAgxc3GG5ycj8mHrQhrzYgkaSYfJ6dMur6qUckliRb5g5suag/iJSBYEqC
         1paY6ll8oSRO0Xz7BIMwmMWxIEOPu0F0rvyVBWPoPbNyzQjtU2KIPFaG3Hobw2GWSRxb
         Pw/e7hTFGCYOVSQNHBCFvDpi/rp/wnhM6ftephx4A6Kdet4v4Borjk/n1esSz6NgJHlW
         RTedCXBTqvRwikusw1UmeTTemim4bjvUaHt9hTHUyWnr57PKglRTr8oBr2N3NXz8YFMx
         HckQ==
X-Forwarded-Encrypted: i=1; AL+hErHcrmnaYUB103UrVWn3hIk1oaAYqEQoZQVkUuRdd7vu3WHvCycs1Tx8YBpnre/Qj7SzL2cbeG8CmdXTfWuLIg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8YPCrD9bKq+iP76p5gZwYjmm6VWHwLR7N6QpPpiU2CjXIqhMcX
	vqtju5bPmraqfmeFmTWQBUpOJT/1RoXzQ2SoJi2n/V0zzJrcLsnbHBK9atynKuGFAEAJxQ0Er4I
	tFo1gaajj5mH3iCF0XPfWFAuTuOSeb+L7JnSWWFGcOwwLwtq4ebsGD5GshQd0+LUT4HeUFg==
X-Gm-Gg: AZFdTZfGrtMSGA6ziDo1UO4HAxE+ea2ME4TNLtUmuJ2YIjhSXL3319FuPMt/Su2UYb9
	hdzG5qwuyNwqNrJwMq5ZOuwb9pfgB6eRFINaBogUAcj4s6Dp/eo+hw6cHV9tZcYxUVMCIE2oAdP
	qajXybDdgmS/XxFIWYrIpQF714SjGoAgzUn1GkUXlVQWTGu4ST6qXM22MikuGWQlNUgxmWuHVBg
	hvCDeDtRGofXE+9dF5fvPXxCpC2I3c+IXaLmRZnrLWBHpNGt0eLq7nHAdvYVPq/+THCtSxV6UQL
	PDQnNAH3PWvy4/4k38Hi3FNbW55MT1ALW+gjARr/gn0pQHY7YOjCcAO4hZx05xTTTYtAbpr/0Yq
	Bpfm27FslLTtxTPzk6n6QPHsReNO6yWqtImugh5MlkFJLVE77ppbi3Akl9vLx72Q3NicrsyYj3z
	44mUMvRG1sugzEh8kik1TD2qO7qFxN4x0=
X-Received: by 2002:a17:90b:17cd:b0:3b0:bc3c:3e7 with SMTP id 98e67ed59e1d1-3b41c8ffaaamr38043892a91.10.1796198349298;
        Tue, 01 Dec 2026 23:59:09 -0800 (PST)
X-Received: by 2002:a17:90b:17cd:b0:3b0:bc3c:3e7 with SMTP id 98e67ed59e1d1-3b41c8ffaaamr38043870a91.10.1796198348838;
        Tue, 01 Dec 2026 23:59:08 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde9bb05981sm15810382a12.26.2026.12.01.23.59.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:59:08 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v3 4/7] wifi: ath12k: skip links without channel context in ath12k_mac_get_vif_up()
Date: Wed,  2 Dec 2026 15:58:51 +0800
Message-Id: <20261202075854.709417-5-miaoqing.pan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202075854.709417-1-miaoqing.pan@oss.qualcomm.com>
References: <20261202075854.709417-1-miaoqing.pan@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fcfce cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=gfZQdUK8Rj-w2-3WJ4IA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfXx+s6HBA/5Bpd
 dywgIrareVSf07fQY7rejSU4uv+bES/dVUWt6fwzCPAU4gzOmUtzaQoQijFIeNnjeuL/g0t6TnZ
 a8FRUg8hsNjDw3H+kfXYdgPLwqE6B+o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfXyGDMM1NifBN/
 WnEW/AanVJZCg8bqfUxZkJBHQLg1BcntBxtOVHoyXrs2tC1h5CBTVXJF97F9U951PSTgVpEXUiP
 TiCC0IC0dnjatf75IJ6QNgAdlbQiYjU0f8KFcrtMSASzkLgLkgnI/BKFjtc/rGwaae2BoIj7KOm
 wIATGTQp71lfx7s9lqqdCM+LH8O3zJViMPnr6pYKVZY56I0tX2i/2XiZZbdh4vItkQPZbpv5mC9
 UXYMf8FqziIi+aiHD+8Qr158gqcZhzOPZnfVaHML6HSTmz7C1bz67SRL7dW6nvBDQrX7pCrIHCp
 W0iXXukOP9ubXB9a3YXd3rFzFy5QSzmSUEl4K4xZNCGaJM3Sdis7Uzkbq7hPdTNWxzknb69mmF6
 XX9ra4nhBrDjPXocZBc2rZ6U5tdkeJwADq4WHK2q/XTOC44GmjOCbzZDVl84W7mjxdLcd1oEqlP
 gFd16CYCP7haAJTpx0w==
X-Proofpoint-ORIG-GUID: zCNfo-AiAq-QnloXL4VM51OkYnlGFuJ1
X-Proofpoint-GUID: zCNfo-AiAq-QnloXL4VM51OkYnlGFuJ1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020031

Active-link deactivation releases the channel context of a link while its
vdev stays up in firmware. ath12k_mac_get_vif_up() returns the first vdev
that is up, and that vdev is used to derive the target pdev. It could pick
such a deactivated link, and ath12k_mac_get_target_pdev_id_from_vif() would
then find no channel for it.

Skip links without a channel context in ath12k_mac_get_vif_up(). The
WARN_ON() in ath12k_mac_get_target_pdev_id_from_vif() is kept, since
callers reaching it are expected to have a channel context.

Tested-on: QCC2072 hw1.0 PCI WLAN.COL.1.0.c2-00277-QCACOLSWPL_V1_TO_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index d454031a231d..4478a7ac5253 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -953,12 +953,23 @@ void ath12k_mac_get_any_chanctx_conf_iter(struct ieee80211_hw *hw,
 static struct ath12k_link_vif *ath12k_mac_get_vif_up(struct ath12k *ar)
 {
 	struct ath12k_link_vif *arvif;
+	struct cfg80211_chan_def def;
 
 	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
 
 	list_for_each_entry(arvif, &ar->arvifs, list) {
-		if (arvif->is_up)
-			return arvif;
+		if (!arvif->is_up)
+			continue;
+
+		/*
+		 * A deactivated MLO link keeps its vdev up in firmware but has
+		 * released its channel context, so it cannot be used to pick
+		 * the target pdev.
+		 */
+		if (ath12k_mac_vif_link_chan(arvif->ahvif->vif, arvif->link_id, &def))
+			continue;
+
+		return arvif;
 	}
 
 	return NULL;
-- 
2.34.1

