Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181418;
	b=Q48xdIJ5oPHh0tC5rxidDhvJIrh9I90I4Ftr0sRzVxXrP5NQhv4BHLLQqGE39h4svcZo
	 /SIZfRJUL7klz0tdaBmLPr2at5Tk8wxCqG2MYYe6BjSvk9xDaW9uo6+PkfKqtlOEZGYI8
	 81QtNBOXbqK7a4jZgGIao76WCEqPyigomhUlTK7aBuLI/pxv2g+qT+dU8L3EuIxtdN2G6
	 1A71a0E8C2bnMbMt5dKkHDijkDCqUeOgGgfIiigmwMRISBWMkQVx9+8PPGxT2WfiUJPzG
	 HH7IGu/pbmXKrUYONXj4iHCdOTjDwqLIrZ/Gq+Hs3CS7tMnVF7jkhgmY3sI3gQjpjuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181418;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=djysv3iPEbG8e0THIeTIUp0AuFNXnswBL6tBuIsD+jM=;
	b=epV+6IheUgnLXsWi7KU/rSKaa4qLFQia30Nz7xe7N1koCxRGe4cE4FcBI5iiW47FLoyv
	 coWQ0bX/Tw6+H3qKkb5nRYPvu3NjfWCG3DTKKonSqt7lMX7NxbHpBQqrEHbDb7a88VYBg
	 A0+HnVaJGWnkREXVS87YyEq67UtGNjW7UmPFdrluCbtj+rCzmL+86vxJXBr+H4jPXtkbO
	 Y/fqTiz1C2P1z+3D4AvB7llk5w2Pwybg+UKAAz10jckXYhY35pAFNZEp7hc9oZVZile5s
	 s1IGD611KHIULT8p/m8V9nF149hF6sOpL4ezNB1BbsS2BGlGs+8/0prfGhTo44N8IEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UyaRMXd+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d5G196+E;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3628A606A699
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 03:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3628A606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UyaRMXd+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d5G196+E
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22umEn1038237
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 03:16:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=djysv3iPEbG8e0THIeTIUp
	0AuFNXnswBL6tBuIsD+jM=; b=UyaRMXd+jKmGpPmiATRmEA8EfSCPwHqaPnbA4w
	3so0qnopqrbDPd5yVUOkyjdbSequEWM3220Kp7BjmDUaK1cjJZGncn5bmhXq8Mss
	abP4lowRfpSsg7gG2PX9KGtneFjYjTrfv2pU87SX5C5fBXU9U1iFauvIgo/H2jgb
	fW5q/tilhSP5ZEGoQp4qCyGzwKj2B7phGf6kA29q3TIToUbR/6Ss5eDM+4+GyZx3
	5jtNgcqQJvc6cbPow/tMyQRZCvZyr7SV3AyVy6h4ZzCm0tLC1aXwONJBFo11yXps
	r/uyjv6O0IySGhQRctPky54HlMAyFk1ROc6TIt26GX9UDTwg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m89egw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 03:16:57 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3846d5f54c1so13683825eec.1
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 19:16:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796181416; x=1796786216; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=djysv3iPEbG8e0THIeTIUp0AuFNXnswBL6tBuIsD+jM=;
        b=d5G196+ERALlXXDCAw3yZGNxZKkFh/I2yVtXdj0qQtTVhFeVYxOGOZ0Vl8KM1CPK/9
         6mkf7pfFId9TgVy3cja5B0zD1CxbHSzxNLYCdOGLDmS6WDGsO4+Y4Eaf/UwfHjAO4ljJ
         id3cJ9j5uFgzCxGz3hhrL6567/0KGHpYpmj2WBsrgJDMuGaFsTlWaSxih0hrePhbaE7w
         BMcC7LBNusFmZ3Pq9/9Kxmdv0bcG92h2FK4DPU0HsoAKkIVdt59JKqo9S1vE+S3bHoCA
         O3iX5w4w9G6XNQky1gCbx+CjVNl6KS/bz0qN4LUOEQj81RKJt9djmCG0G25a+jf5MCo+
         ecZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181416; x=1796786216;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=djysv3iPEbG8e0THIeTIUp0AuFNXnswBL6tBuIsD+jM=;
        b=dYbt79/az0+nV7QoLbQauoGqYKDtrf6W9A0ANYtiWNqD183n1RvgHriwayWsPyNS80
         qvJTTQ1S7yiOowN8I+fsoDYgHs8kh4lOsVXv8YLVtbZwdbi+m8a31lLr0UUUmQWSevYD
         MTK9NuXB7gfssZtmCanS+e3vykWlHymRQSql0GA9Z4OXuDkRVOMdq8zjWbSSxu6PD2QI
         95FLX/UN5bXii23jJDkL1jaPPi4rJpqSfdyEWdf09FGW7XueMh5VZWHfID7r3QiRNmxj
         F/DUB41NcGrl++AIhwyGTxyPaf1Eqti63WKB1MS1O3aX8JfUZwi+A0v15x66ihzgfSKI
         moXA==
X-Gm-Message-State: APuU4Z/w4p8e+P4JGZmtSog7QLTNsJW4obLbfbksN8T6u9RvAnPEUbzF
	SyxlojNm5Jeay0jixfT9h8GxnBL4L5C/PAiCeRz5dQFArXrw4m5ijUzxgpE9WakuWdyyk81HVkb
	NTNw8t8pUEW3WRmgwLf7vNKlvE91holMD4ZvSJB5GaWgIFClYpyntmRhSRrQrOZMXT3ritK/zTd
	RpqQ==
X-Gm-Gg: AZFdTZe5vwj0YwYhnt85zOuVNYPaKeYN7r9ORLv9bD7stEOquViVWHrJk8lh92WaIjg
	y0DK+DVCabGLYcCdpgjUZTDhZkuaaJi6+byDbmBmgeIH4qSqFtwJzB335ByE3Iv8n6txFS1y3cf
	hN3ia7wt+ZqOSVMJkSCjit/01fXqDcETvuRXHtolIR3X5blOw0rZjmZ2qS5Sue577Y/DfHQqdYa
	goK2az+6yTTg6OzRnXyOOaxWeOHYgSL5/KwCPdWE9gUHPWJyZq8aq5W0/vIJy3wygjqXIfyxLXt
	bIl92bhDCFzT9/3MmxSYkLtyjgcFgMnEqbbMYtDtv0gORdbymbzaPboSQ08YxH8y/baLtWh3Akv
	PffIZPYWbZ80vKOtfOwnWlZz5PXsWrBz/NRbtmIO7RE+xMixCSQcdQ6/VxYqRbj36+KGQSDiXGM
	kSRGpM1zoQL7VUwZoajNWs8sdluAYMcDMKibpYI3TY3dHKvMtm3Dm6kIk5avIwZGAIYxSWLpsc
X-Received: by 2002:a05:7300:e9cd:20b0:387:2d4d:596e with SMTP id 5a478bee46e88-3872d4d5a9emr2392942eec.38.1796181415886;
        Tue, 01 Dec 2026 19:16:55 -0800 (PST)
X-Received: by 2002:a05:7300:e9cd:20b0:387:2d4d:596e with SMTP id 5a478bee46e88-3872d4d5a9emr2392921eec.38.1796181415422;
        Tue, 01 Dec 2026 19:16:55 -0800 (PST)
Received: from hu-aarasahu-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm143183693eec.11.2026.12.01.19.16.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:54 -0800 (PST)
From: Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 08:46:40 +0530
Subject: [PATCH wireless] wifi: mac80211: remove station before clearing
 AP_VLAN links during teardown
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
Message-Id: <20261202-remove-station-before-clearing-ap_vlan-v1-1-3cce92a0d35e@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAJeND2sC/yWNUQrCMBBEr1L22wXbShWvIiJJnNaVmpbdGIXSu
 xv1Z+Axw7yFDCowOlYLKbKYTLFAvako3FwcwHItTM226eoSrHhMGWzJpTJlj35ScBjhVOLAbr7
 k0UXu4etDaPdttwtUzmZFL++f6EQvUYwwo/O/sae/I6Svh9b1A8zojfuUAAAA
X-Change-ID: 20261202-remove-station-before-clearing-ap_vlan-feb18c37364c
To: Johannes Berg <johannes@sipsolutions.net>,
        Muna Sinada <muna.sinada@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org,
        Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAxMiBTYWx0ZWRfXypNaSHrv4ER/
 mtJsWna7lxc5hoE/g4N6EzJCA8sTWVvDJdyDPZpeQV8mMBJuCSwFT+dEUf8rp4jpGLTZrt7DupR
 4jCCnM9Qw7RMl/OOd4DWGutxDOH9Yy4=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0f8da9 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=LJAN3CQrLW2oDQyv4R8A:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: FcOQbNgATQUV6OHRLS0D2Q4_cQyCKCMY
X-Proofpoint-GUID: FcOQbNgATQUV6OHRLS0D2Q4_cQyCKCMY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAxMiBTYWx0ZWRfX5H0uSWkkwPGh
 3SLmMm6GaI8wKrhOPeMgQyLLQ5qVirCR9RstzyNUjntKH16QJMjmvuYTa7eszOFbDQKkWq8Zxot
 /i5XluEikRlDCIf16Ia0nP3krF/W74zhobIfwV8oLQD35yqtozX4jT9fvML4X2EWvUqH9zt7Rup
 V1woCuQh+wvQu8cJSCKN+T6z3BeAmN+Wc6NN75DMh//yUOjk8qJ6z990YZEB4IeZg+5Szzd6Azv
 uFnvIFVZiAj3RBi0CwVRzz6oVF9r84NaQri/NZvBiswvcA7FmnpsoJI+rEJ7+6bov4hzPUc79Fb
 0qA42fgyaEdd5KhlhShLpKoa6KO7lW4zxYpra42CSFZ+PAq4GQQdM68MJ5MWEwtO5ijnCjK6/PL
 OuMhYlz8SjWkaORznn9sf4Oh1OlovgT/NimjZuMJwbsKXCjsc1zlo2kt5K5jDj6Vd9MDsYoIKyR
 4Jfe8aNzCrSM/IZ+CMA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020012

When tearing down an MLD AP_VLAN interface, a station may still be
present when the AP_VLAN links are cleared. Clearing the links eventually
calls ieee80211_vif_update_links(), which expects all associated stations
to be removed before the interface link is changed.

If the station is still present, it gets flushed from sta_info_flush()
during the link update, causing the following warning:

WARNING: net/mac80211/link.c:362 at ieee80211_vif_update_links+0x161/0x917
Call Trace:
ieee80211_vif_update_links
ieee80211_vif_set_links
ieee80211_do_stop
ieee80211_stop
cfg80211_shutdown_all_interfaces
ieee80211_remove_interfaces

Move ieee80211_apvlan_link_clear() after the sta_info_flush() in
ieee80211_do_stop() to ensure that all stations are removed before clearing
the AP_VLAN links.

Fixes: 90233b0ad215 ("wifi: mac80211: Create separate links for VLAN interfaces")
Signed-off-by: Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>
---
 net/mac80211/iface.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/mac80211/iface.c b/net/mac80211/iface.c
index b6ed6541bc42..52cb4f47e938 100644
--- a/net/mac80211/iface.c
+++ b/net/mac80211/iface.c
@@ -511,9 +511,6 @@ static void ieee80211_do_stop(struct ieee80211_sub_if_data *sdata, bool going_do
 	case NL80211_IFTYPE_MONITOR:
 		list_del_rcu(&sdata->u.mntr.list);
 		break;
-	case NL80211_IFTYPE_AP_VLAN:
-		ieee80211_apvlan_link_clear(sdata);
-		break;
 	default:
 		break;
 	}
@@ -537,6 +534,9 @@ static void ieee80211_do_stop(struct ieee80211_sub_if_data *sdata, bool going_do
 		     sdata->vif.type != NL80211_IFTYPE_NAN &&
 		     sdata->vif.type != NL80211_IFTYPE_NAN_DATA && flushed > 0);
 
+	if (sdata->vif.type == NL80211_IFTYPE_AP_VLAN)
+		ieee80211_apvlan_link_clear(sdata);
+
 	/* don't count this interface for allmulti while it is down */
 	if (sdata->flags & IEEE80211_SDATA_ALLMULTI)
 		atomic_dec(&local->iff_allmultis);

---
base-commit: 711d8d84f73b10c5706501b720f3e3702c0afca5
change-id: 20261202-remove-station-before-clearing-ap_vlan-feb18c37364c

