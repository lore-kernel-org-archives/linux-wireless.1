Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191770;
	b=HEHs+2UAfU2JMnlwjtwcnbyd8DiRL01pfu4kImQ9qBeqLr3mbB9C3cLBumPEow75H8Z1
	 /ab2SqIEEAVb0L+7QwH/OCEplVrsLsqHQz3lPK/0C4nNvlrMM2lKgG6zEpQsdASZ67COu
	 /gSSrvGv/TkliOLxNhNnKZUpD+pVfPxRkPAWhuDmBOBcGE3TGy/s2votWmNshK7yHzDmN
	 gCX2enOEO9hh8MWEGj7DeiQjfsTSDqLPcSsHpjiyPc0czWT4N8DdlTB+eoLEH0QMr6wDP
	 imCPYH2M8l9DqCp1V/aLrSnmXtLC1sYil7lPnb83j15L3rJ+tkdONSiZUBLYIcUgJVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZS2IEnwVn7wLIIY2/K55aF5RzyXMKN+PFOnOkdjwN9U=;
	b=Wzst7262nWx1ROG5cyW6bNR7LNdQQjBKGn2XA9KBeHv7YN6vscxSxOglh6woANi0+Sj+
	 hJ/ZIV8oQGNB4WoX58mVtNSz3W3aI6Wvc0iK3d/v6Bdiu4fTNrmypZfgbR59OmNdE6qdt
	 VwUT+B+5jaUa/eyEYqVLGSdQeV0bSuxEknAVgbfMwBBb83fCr2Xiisn4dtivt54YjqdU4
	 MqzHtTp9x/gKOouYe3B+DFvON6j0+spH8lFimHUKzt+rHjoUDgdwP0k9L8SHxk5i3B9GZ
	 SvSOp0X5em8zUJlICd2oD0Tk1W+3aMvfTfg05upvhcVtD+oUXWAGcmQiSU3qCgxs6fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dOpIlgsl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Fl/wfYn4";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D25606A329
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 06:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16D25606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dOpIlgsl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fl/wfYn4
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22um0l1038247
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 06:09:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZS2IEnwVn7wLIIY2/K55aF5RzyXMKN+PFOnOkdjwN9U=; b=dOpIlgslVx6BqS5R
	5En85RxkeE+yqv7NhOJ8yB551DS5jDNiQ/49BTMhI8hfHnLxWXYRWs05VV/q1Bsy
	ukEaaiAoPG7QZKDWuLJML0wy1n3houfYG5SeyOwyXgBxx2N7VoVDylfHg/Hk0tNa
	bbGt9l25AezA5GUPhiClkdzUBH2ctjDBkMX7BxlORiSbxY8g1oQFZAzVON+PaUJB
	OhpF58qfReffESewk0F2wGz3RU27Bq/XqWdzw2Ofyx4i/Uqj48TM1C+Q6G1vr5US
	ZmKJUV3zscn5KFj/Q1nD6nML7Twje29hcFl2JY2aEWwNzXgjxUHZcywe2A1g9on+
	hMYxlg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m8a0pe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 06:09:28 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-382af5cfc58so5740862eec.0
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 22:09:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191768; x=1796796568; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZS2IEnwVn7wLIIY2/K55aF5RzyXMKN+PFOnOkdjwN9U=;
        b=Fl/wfYn48FGZKMB7vUB74nsXBlF1HVvWXIT1RVebHRjJUB59acM0BceCsTXgtIG1Ot
         rolG6qAPJ2OLHZtKeVw3FsiylW8HSVATfLMoDkIi/UUpmgE5ckjkdBlW3GZ5ajB1EgLA
         8F6WQdH2Xilu/fCq5YBar3sD7Ni5Na6n03e1qi53swKVHfwLXlbOJ5V9fflwzYNUwbzT
         1r/YP+YrLJ3zK3d2PYs+8cj4Heiz4tkZkQ0g1cYYOf5gbXApfXKMvPRfFIEiuWPKvmng
         GN76zPqL5ihuv59DS6TY9g+L/UhP1fHNgQFomBXnkZLYmyrsnaIusg9PFmWlrXHd5iFe
         9BqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191768; x=1796796568;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZS2IEnwVn7wLIIY2/K55aF5RzyXMKN+PFOnOkdjwN9U=;
        b=fEOUHoFNGbaahcRvZ8Djc1ivhUb+dEynovtkxGwYJKHiJlsO3DGJ5pQglvACqlu+Jc
         v3CSBYQnlLN/6v9MWVYBiEAOc9t70IMW4+FlR0nfkK7f/B/lBg6Ogz32QN9Mpr+LTQcp
         aR79tbWdgJ9bsAOnmeSwyb0JQjo1ZOSftBAgvcNBvWoGAeGNR0AGsbt3UdSLWFP23a+h
         do6cHvZ08DYtuhBTMVwwny5rS9rqM96XeDYCMzyCadRz0/Br2/Zqn7IjrBZhI2Q+weu1
         Gf84LOxnY4ReEsimyGWbk3S8MgalYiQoyJRxmuXKk4kFtrpk5v+zwOzmOFNAKE6KyEOx
         wc4Q==
X-Forwarded-Encrypted: i=1; AL+hErHwJX/IYD0r0SI4d0dpWtA8jP0WfZ33W2osMLn5moAy4OvKxQBt2DyyMGZpD9B67eMaLiWxwj19H9nhJSyZAQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+XpdRPUtaQfUbvdQck3EWosCC8hxCXUkJabz4G0rcmnzoYquUk
	CiEDMuuNDgKryh2Rqts81Db9wYyM7rFwjKhIBL6U7O7xbcQfJwCINeIWmjBonNrwb05IbyguFjY
	tr7lsqu+Lz52DbgO1gjQf9BXEc/R1SE7GF1Vz1FWta3w+XsbUg0vAbz52EUs8WIkR0w48khFtn7
	U4TnLB
X-Gm-Gg: AZFdTZeteb5PZUbfEWuHXLHH66UVWTdZ7wDQD59CCMDAFLvF1/XdQKLpf5PeAl+pz8g
	udZ7DEkYCgm6EXNkEEaM75YgHn12pjxNgrPgSva9HmQva9HIffWoCMYIYBkOVlNNcu2XLyaSN8N
	iyXfsj7Xs/ne2JOnpgu4vBTgZ1ab7Nsz8M5UhQKO3xsD3yxva3Ev6p4xyedWveiU3iRrpRBEWxr
	kxs/J0RPAeZvGu2rbJPZFjh0ynUtzSggVHu34aM5i4wnVUzBoXhHV5OuGrGhfWtJ+ImSYuFpo7h
	5dNkBOHyB3b+ZsVnJahCFTgVCRb1ehGWVl9mzDXtCoF4OJCSXqdje+QR30Ov7Gtm54r4tl2Yhda
	c/9we3QPWdkGKPS4VzuJ0cPgWsDjYJ59dXNPmmKFNFXni6ThMXjSh2TUIg1hQxqohH/UEO36ZaE
	EjbdVaUyhw2LgOzRR43gRhC545
X-Received: by 2002:a05:7300:c00f:10b0:384:bc32:fe6b with SMTP id 5a478bee46e88-3856e63b194mr45018307eec.13.1796191767569;
        Tue, 01 Dec 2026 22:09:27 -0800 (PST)
X-Received: by 2002:a05:7300:c00f:10b0:384:bc32:fe6b with SMTP id 5a478bee46e88-3856e63b194mr45018286eec.13.1796191767060;
        Tue, 01 Dec 2026 22:09:27 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:26 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:12 -0800
Subject: [PATCH ath-next v5 03/12] wifi: ath10k: shorten the recovery
 timeout to 10 seconds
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
Message-Id: <20261201-recovery-v4-v5-3-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=1360;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=btfWnBY4VxyQSS4Io79nt93ZFG9WrZslz0YUh4FKXmY=;
 b=l9vPAVmurz66BcGqVT32qMJ3xDEAe89BY083Ush/PK/rU/7i9UHfXrn14BRFqXZiSuamWUW+h
 ZDmPiQfHaBUD0HFLNxfAjLG2YJ0xIJzMjObq7DVK2GFx5oYPp7dmyYf
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfXxBWup6lEskye
 DT0+WXzCuhywy85PLy6bQ1v83zMEGscgXnjfxdVwQyxzndK5n3qHR5XzvlG0doYAenvLviqH8hR
 1G0UaGsm7Dn42qeeP6gp27rv5KUvluE=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0fb618 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=x9xSq-7xJWTp6YDNavQA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: yc4gW_VAp0d1CC-2JmrCjHbQNE0ElVnq
X-Proofpoint-GUID: yc4gW_VAp0d1CC-2JmrCjHbQNE0ElVnq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX/ObK8I1qRWb/
 zK6LxguoOtn13Inr41W9Th9F3ih1JfLw7tvtdCb7tsWZAriEbHQ/j6MOaKxWb6zRgiHUuQ29/9P
 lpPJ9iE+/QPDAHZcCJ22ECEnWvvnPnkbkv7f2hQI7YbYZMMzxw6dUeUXoLXvJh7mh7melHnja1Y
 JAZzw3hfsNblysBPhENLfLz1B/23MWO68hPgazkUfPP2/ywYf0UpkVKgK+1mBtXwauYtuXSFSQ9
 4dviCAaZuikyHKzftwxCAjjHoRRBiE33elEe+rPcxwTIX/eCcrSNSFTyPL1tfvUmFw63SI7fxXr
 aujSiuh7tfaGtmpBdSBZRKruewaYkr/0gbD6FMxinPNUjHPD3zVbetVD72zQJHxLtV04X3Seei0
 QUQSoHcpMauVKxgSa9+UlcZlRE2M3xACk2liKqkLQuzL0mLLKeG7WqoapzQ17qK4H0l0UFtQbTl
 XrUIReGlVRMjpm+J5Vg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020024

A recovery that does not complete within ATH10K_RECOVERY_TIMEOUT_HZ
(20 s) marks the device WEDGED. Some platforms configure suspend
watchdogs as low as 25 seconds, so a recovery stuck during suspend can
consume nearly all of that budget before the device enters
ATH10K_STATE_WEDGED. That leaves insufficient time for blocked callers
to exit and for the driver to complete the WEDGED transition and shut
down.

Reduce the timeout to 10 seconds.

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/core.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireless/ath/ath10k/core.h
index 2e100dd246e2..3e4d19289de1 100644
--- a/drivers/net/wireless/ath/ath10k/core.h
+++ b/drivers/net/wireless/ath/ath10k/core.h
@@ -87,7 +87,8 @@
 				  IEEE80211_IFACE_SKIP_SDATA_NOT_IN_DRIVER)
 #define ATH10K_ITER_RESUME_FLAGS (IEEE80211_IFACE_ITER_RESUME_ALL |\
 				  IEEE80211_IFACE_SKIP_SDATA_NOT_IN_DRIVER)
-#define ATH10K_RECOVERY_TIMEOUT_HZ			(20 * HZ)
+/* Keep well under the 25s suspend watchdog some platforms configure. */
+#define ATH10K_RECOVERY_TIMEOUT_HZ			(10 * HZ)
 
 struct ath10k;
 

-- 
2.34.1

