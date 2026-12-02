Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207349;
	b=MUuV1ckS5/j2RScBElgosXaVqa2na265HdwTuwYmRuzv2qD22sHRRgYj1OX/5Jx5sA4X
	 WQlR6Ynckr0TrarB3h+YbE14bJA13+CxAapOY1U5OewEvaUP54dgcb7kliOlxVhvuyTES
	 ZChR375/64af96Mn3SUTw0hPeZ6BmIoF2Qp//DhlsPTNaZmcAapRNDl1cw3Z9SWTo/8ym
	 d+ftXAMAUJqitVJpIKDtqb/d8oz3tHTGihh8iUcw7/baFNxoQZyEQMAY+MiRv6jE8HyHd
	 wcoIUaJu2TmG5CMQg1x2zoosWgRSDy3xRGnS7jkowUgLdO+QcF4JeHTlAVwcaAqcDyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207349;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gCUmndHvfUK2aBa25gfg5CPb5Ks7FudN4jOcM0ds+zg=;
	b=Ad4eokmjVND9/78BJSLJ2E/O9f5oAS30BxDEgsk+4pxOQ7Gw3JlaloM3NO2XYkvY/Xnm
	 R2jkux8v+1JOWUDS4MnI9LL38byXXmXsBrx4RDMawBafLOqhd3qHg82GyiocA2rrxNvYl
	 fEZggt5YwC8TpFgbn5ebn2/IUukfX+vFHd1rA3StQAZ4/MC5InBucmtbPJz0f7e70Lp3q
	 t9lSN7orU0sgjKPs6PIlZAcuLI+5Liwf8ZoyX/uH12ATdUpoyAxxRVXY04VpobIaMpUIl
	 dGa0Wa1fyhkLP9ZbLs6cG7sgRnQp264Nz0Qe+wNHyxPTif8S1h5badedd0Ta0hmtR+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VCyTYWCs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b2JHOIWb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01778606A685
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01778606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VCyTYWCs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b2JHOIWb
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p6xX2382937
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 10:29:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gCUmndHvfUK2aBa25gfg5CPb5Ks7FudN4jOcM0ds+zg=; b=VCyTYWCsTzLrLr/r
	Z3BFonIdSAXOydSiBRMI46kxcsOIgWKOteFPNd8C47v2Wvc0mfmlBnFHpe/iV89T
	LuU0g1pkbYz3cmHbLIUBq+l7fGoObPEPLQm1j2oRMozUf0PSSbuqdeqbObdGBSLp
	hTSiU0TA3Kt11aI5FOVMQd/LfLINFsw3ziZZoUUWjSdbGP+MHNi8U/v4n5MsJknL
	c92h6iWx7w038+8lnDbiCkYLoJJGb+um4jrmAPmgC3iCJJWKDD0XnAZk2UPPb34v
	lKdLcsTxMchhxEjkpICknVYo2zuyNLAeam3beLCiNUZgQUGmfielpGyQQ5KRJ+KE
	V0FAvw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9jv96-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 10:29:08 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cc73895c7d5so7650270a12.1
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:29:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796207347; x=1796812147; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gCUmndHvfUK2aBa25gfg5CPb5Ks7FudN4jOcM0ds+zg=;
        b=b2JHOIWbDmHEWUcrDre0vkzv7bq4tHaI8PCii5eA/OkNkgsqcAsY3U6QXtz4qMuJr8
         JDYIgmvaOZfev0QIhbwoqG878quxUjbxRpVn52kApIs6F3PnkPPTSen3OeUSbR2ad2zk
         IpONxli1p27k4DlKsZAoOPkmZYSANmYa351nS2s6XBrDOcGvTJ0zNspO4FWK9AynMEYZ
         Y0b8bD3DnSN0cNgb0LWXyPqP5OXB0dacpxkZGp6w5qtGipnHSylbWNdMGmsJ+OiLJUOZ
         T7wUol8az1Qrk1Zw0Y3yFaLNMDiXwJEPAfwhWNMXA7odYMCtpq2EAti9FMC/hP3fKgsS
         XwXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207347; x=1796812147;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gCUmndHvfUK2aBa25gfg5CPb5Ks7FudN4jOcM0ds+zg=;
        b=pT5V+pS+1DnqJOa3W/vhKPkBaAhLmVKPSnmKNLR8lDvmWE8hbmH6boXrDtFOFv5SAt
         yRczKf3MM9iVTf7u8DQ7LgyJV5K+4xrQO++Ky3IUFTEHGGdL7xecA/s0nGFIiRYDa3ty
         oGaRon4ZvgAcrkgFRCZj3USp9EldRNUf4kr0CRyX3G8rXyCbiUiWKgVawek4oL0AmFZ8
         8TyFJVejbt2BdemDe3oO/7qhEC5g2vV1wJflKlHQ+yNlYnYS60tszCwKD+jExadQG280
         I1+AmaM1rG7F2OiPPHChZLt8XukwCWD19CftUACAddEGDNm864PDiSr2wvFX7sowdJOQ
         XXHA==
X-Gm-Message-State: APuU4Z+Ms7Ug0cwcMcOJoG0amFBNvVTznZrUop8sTR58KOyQK9/5wyLb
	iuRfm8w5sXm5J/JYc8rC5ZoTaDpPaokcOzi/GIkOssHnDTruudJCp6hXeUSVFsiL4S5RkiSy0qQ
	+2ax9T8HZ2t/g2WQen4uF9+oFgHidMjnhdK1LGgdlOC5xZpnFXkwu6k8/LuS+NdZ7Qkqq
X-Gm-Gg: AZFdTZcNlp+8rACesiWq9gG0zNFxk1Nvamnsi9QFUs8kGeY0Agx+bef+Zfw/de3Odep
	/EQBmiatP1AvC6vsjAiMpZtAsI/nJlP1Wso9KON3YdXsGdZTDlNOaGZAGUloV0m5SRACM7CTOhx
	O/SUcE1T2qVlztL3Na/U05pKaZg9z4FNpMDYkUGFll7LQRa8A9oY/69iHSrL0k9IsgIpLOBqZX+
	Dsj9YDIvc2w7LFRDRWzAKIRREgnZCaBKjCpVMkEn6CdjLVmPtqJ/0iQXKKV38e/a/9/iwsQzUMr
	4v6jZtzR86gtre+p5dr00y1JHk6mfMX5JSwlR9dfXtkUlXsvIbFUVhuPGApgCa8KTCPkifY+M3c
	dvUlqbdEKqhxD4oiKTbFVjoHRrv7axs4PaUjczdrivUbsgDT2XM5Z8NmN96L8Ax2pItzwgLpwvz
	yiO84BP0Un2T5jEgr068k7G9LCI9k3XoSd/AdiAPLbyLTnaEcVz3Kxg2t5QM8Y3h9ab4t8GYo=
X-Received: by 2002:a05:6a20:ef0b:b0:3e2:278c:297a with SMTP id adf61e73a8af0-4014a17a559mr38328708637.6.1796207347445;
        Wed, 02 Dec 2026 02:29:07 -0800 (PST)
X-Received: by 2002:a05:6a20:ef0b:b0:3e2:278c:297a with SMTP id adf61e73a8af0-4014a17a559mr38328684637.6.1796207346917;
        Wed, 02 Dec 2026 02:29:06 -0800 (PST)
Received: from hu-pooventh-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d026d6fsm21699027a12.19.2026.12.02.02.29.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:29:06 -0800 (PST)
From: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 15:58:10 +0530
Subject: [PATCH wireless-next v5 15/19] wifi: mac80211: pass rx_data
 directly from ieee80211_rx_list()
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
Message-Id: <20261202-smd-v5-15-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
In-Reply-To: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
        pooventhiran.g@oss.qualcomm.com
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0ff2f4 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=EAF-uaIhpiOi2IB4_v8A:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX5i1hw7oySohF
 ZPn3XU6HaKhS6Atnycp11oyxiXoD2UR9ty6+k1QVLvWxRpexgYBb/bVMvdRSpiYT/1n8AWugarT
 bQANJOoSqisqRJa3ctBS3JdTyOhyQNo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX/CwvToewpAZ8
 yEJbzIHgUC9E4F5OWEghHS3rduCfHaL7fHN7gJd9PzZKk4NRIAJxZlMMazFt587LcRfQzV+x+Nz
 vAkHR66fGmewmD/dXLHfylhheMIXWh3zITftQMboSebdqqmgZLHKWV549Fndm+ojwp5UxpVJ/m5
 9kyxbVQL/oH1V6N6T1exCto2XEz1V8i4vFqXEpAiaD7Rjq86KQkUf8eh1f3NUedcgEW/PyKm8XV
 06Wbykep5Sf7N+or/JCCxKryOomEkBl8kH0oGduN02048keuJS/hodxLfcISr108sO0HyUZbj1S
 OIWYiFOJALkxUp2EUtr3APnmNezVcBxh3wIH7Md/+QLw18+pkbv6MsFQ8RSeK1n2thaD/MYlCN2
 h6wtA+85YQqJfR9hofdTRKMYCx1ngSvad8FGx8FbyPjWSgFsxTubBX/6DyDgmGFhzft2S7kaJUl
 vnbBIjoK0R0bhVugPFw==
X-Proofpoint-ORIG-GUID: Hkvo1WmCT9o3mzvCzyL5FLlfKeYuX0rN
X-Proofpoint-GUID: Hkvo1WmCT9o3mzvCzyL5FLlfKeYuX0rN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020041

rx_data is currently defined inside __ieee80211_rx_handle_packet() and
is passed to the rx handlers called inside. Define it early in
ieee80211_rx_list() so that new transient data that live just between
the driver and mac80211 interface layer can be passed to the rx handlers
as well.

Signed-off-by: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
---
 net/mac80211/rx.c | 60 +++++++++++++++++++++++++++----------------------------
 1 file changed, 30 insertions(+), 30 deletions(-)

diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index a152471151a9..d7d662c9ccd5 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -5432,7 +5432,8 @@ ieee80211_link_from_freq(struct ieee80211_sub_if_data *sdata, int freq)
 static void __ieee80211_rx_handle_packet(struct ieee80211_hw *hw,
 					 struct ieee80211_link_sta *link_pubsta,
 					 struct sk_buff *skb,
-					 struct list_head *list)
+					 struct list_head *list,
+					 struct ieee80211_rx_data *rx)
 	__must_hold_shared(RCU)
 {
 	struct ieee80211_local *local = hw_to_local(hw);
@@ -5442,16 +5443,14 @@ static void __ieee80211_rx_handle_packet(struct ieee80211_hw *hw,
 	struct link_sta_info *link_sta;
 	struct sta_info *sta;
 	__le16 fc;
-	struct ieee80211_rx_data rx;
 	struct rhlist_head *tmp;
 	bool rx_data_pending;
 	int err = 0;
 
 	fc = ((struct ieee80211_hdr *)skb->data)->frame_control;
-	memset(&rx, 0, sizeof(rx));
-	rx.skb = skb;
-	rx.local = local;
-	rx.list = list;
+	rx->skb = skb;
+	rx->local = local;
+	rx->list = list;
 
 	if (ieee80211_is_data(fc) || ieee80211_is_mgmt(fc))
 		I802_DEBUG_INC(local->dot11ReceivedFragmentCount);
@@ -5483,8 +5482,8 @@ static void __ieee80211_rx_handle_packet(struct ieee80211_hw *hw,
 	}
 
 	hdr = (struct ieee80211_hdr *)skb->data;
-	ieee80211_parse_qos(&rx);
-	ieee80211_verify_alignment(&rx);
+	ieee80211_parse_qos(rx);
+	ieee80211_verify_alignment(rx);
 
 	if (unlikely(ieee80211_is_probe_resp(hdr->frame_control) ||
 		     ieee80211_is_beacon(hdr->frame_control) ||
@@ -5504,9 +5503,9 @@ static void __ieee80211_rx_handle_packet(struct ieee80211_hw *hw,
 			sta = sta_from_pub(link_pubsta->sta);
 			link_sta = rcu_dereference(sta->link[link_pubsta->link_id]);
 
-			rx.sdata = sta->sdata;
-			if (ieee80211_rx_data_set_link_sta(&rx, link_sta) &&
-			    ieee80211_prepare_and_rx_handle(&rx, skb, true))
+			rx->sdata = sta->sdata;
+			if (ieee80211_rx_data_set_link_sta(rx, link_sta) &&
+			    ieee80211_prepare_and_rx_handle(rx, skb, true))
 				return;
 
 			goto out;
@@ -5526,13 +5525,13 @@ static void __ieee80211_rx_handle_packet(struct ieee80211_hw *hw,
 				continue;
 
 			if (rx_data_pending) {
-				ieee80211_prepare_and_rx_handle(&rx, skb,
+				ieee80211_prepare_and_rx_handle(rx, skb,
 								false);
 				rx_data_pending = false;
 			}
 
-			rx.sdata = sta->sdata;
-			if (!ieee80211_rx_data_set_link_sta(&rx, &sta->deflink))
+			rx->sdata = sta->sdata;
+			if (!ieee80211_rx_data_set_link_sta(rx, &sta->deflink))
 				continue;
 
 			rx_data_pending = true;
@@ -5550,20 +5549,20 @@ static void __ieee80211_rx_handle_packet(struct ieee80211_hw *hw,
 				continue;
 
 			if (rx_data_pending) {
-				ieee80211_prepare_and_rx_handle(&rx, skb,
+				ieee80211_prepare_and_rx_handle(rx, skb,
 								false);
 				rx_data_pending = false;
 			}
 
-			rx.sdata = sta->sdata;
-			if (!ieee80211_rx_data_set_link_sta(&rx, link_sta))
+			rx->sdata = sta->sdata;
+			if (!ieee80211_rx_data_set_link_sta(rx, link_sta))
 				continue;
 
 			rx_data_pending = true;
 		}
 
 		if (rx_data_pending) {
-			if (ieee80211_prepare_and_rx_handle(&rx, skb, true))
+			if (ieee80211_prepare_and_rx_handle(rx, skb, true))
 				return;
 
 			goto out;
@@ -5635,14 +5634,14 @@ static void __ieee80211_rx_handle_packet(struct ieee80211_hw *hw,
 		if (link_sta && link &&
 		    ieee80211_rx_valid_freq(status, link)) {
 			if (rx_data_pending) {
-				ieee80211_prepare_and_rx_handle(&rx, skb, false);
+				ieee80211_prepare_and_rx_handle(rx, skb, false);
 				rx_data_pending = false;
 			}
 
 			/* No valid_links check as we need to RX beacons */
 
-			rx.sdata = sdata;
-			if (ieee80211_rx_data_set_link_sta(&rx, link_sta))
+			rx->sdata = sdata;
+			if (ieee80211_rx_data_set_link_sta(rx, link_sta))
 				rx_data_pending = true;
 
 			continue;
@@ -5652,22 +5651,22 @@ static void __ieee80211_rx_handle_packet(struct ieee80211_hw *hw,
 		link = ieee80211_link_from_freq(sdata, status->freq);
 
 		if (rx_data_pending) {
-			ieee80211_prepare_and_rx_handle(&rx, skb, false);
+			ieee80211_prepare_and_rx_handle(rx, skb, false);
 			rx_data_pending = false;
 		}
 
-		rx.sdata = sdata;
-		rx.local = sdata->local;
-		rx.link = link;
-		rx.link_id = link != &sdata->deflink ? link->link_id : -1;
-		rx.sta = NULL;
-		rx.link_sta = NULL;
+		rx->sdata = sdata;
+		rx->local = sdata->local;
+		rx->link = link;
+		rx->link_id = link != &sdata->deflink ? link->link_id : -1;
+		rx->sta = NULL;
+		rx->link_sta = NULL;
 
 		rx_data_pending = true;
 	}
 
 	if (rx_data_pending &&
-	    ieee80211_prepare_and_rx_handle(&rx, skb, true))
+	    ieee80211_prepare_and_rx_handle(rx, skb, true))
 		return;
 
  out:
@@ -5688,6 +5687,7 @@ void ieee80211_rx_list(struct ieee80211_hw *hw,
 	struct ieee80211_supported_band *sband;
 	struct ieee80211_rx_status *status = IEEE80211_SKB_RXCB(skb);
 	struct ieee80211_hdr *hdr = (struct ieee80211_hdr *)skb->data;
+	struct ieee80211_rx_data rx = {};
 
 	WARN_ON_ONCE(softirq_count() == 0);
 
@@ -5839,7 +5839,7 @@ void ieee80211_rx_list(struct ieee80211_hw *hw,
 			__ieee80211_rx_handle_8023(hw, link_pubsta, skb, list);
 		else
 			__ieee80211_rx_handle_packet(hw, link_pubsta, skb,
-						     list);
+						     list, &rx);
 	}
 
 	kcov_remote_stop();

-- 
2.34.1

