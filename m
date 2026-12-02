Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191773;
	b=WjIzqfMk/3TtMRSHZ6h19k47txNC+iCp3VyTQKd/+SnbB/SP6w0zyPL3NKp4eGHmHNfs
	 MDNb8Cy0XEEyD4UwMpPmryGNW+yqEapRRbPlDXyAgp9sTX95U8HMvUK/hDxgs3qR0vX5f
	 NjwhyMwLknYgD3S4mHKT4PFed0JGQvDmOps61sm1AgCMQsagfC3fGFE0SOu/KwAf3qYyE
	 cdOUvvF/A63ADBoh+x+WpHbnWzi47Jprht1tR4GtPiAUYbJWxgdhRabDw7Sd1qOTNl9im
	 /nWPwiCcPoofcCDHBW6eG3PehRaDHOzhBHDE0bg9HcR6b8QSJuchNmyA50mSuj2gOwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191773;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lVc3nyJhmQnyy7pDuMxTtwYNA6G0oO/Ayarl+guJn5o=;
	b=BULBSkKGmXr0m8UZDmn9c4M3vbB3Jxu7MIM8eT4JY4SoNG7aeKOr/w8xxyUv837+Ly72
	 H1Cz1qcRagqQBPzP6LfBAkx082NsjpPCKjaGoJXFLF6kSnFBKHqRf8i5U0MZt30g+hIq9
	 ys6eMB+lFmLgyhuOKWRZdxueKRqz8CH+cLZMX3g0Qc5/L0rZLh5Sd4R9WtA4F6/Bn5Pwg
	 SNo9EH2kn+u6ncFj70f2lvcWN3mT8q76x0+N4ax24W6CGR6GKecdvuB7lhw1nSKql5pus
	 h4xg1/R6TMbKpC7h3cC8nuDK/9/+OncJ96+XQszdWOQLpYBISHGjqR2vn/b1m0rLnsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="f/vQsJiB";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="CYeAM/ki";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2156606A329
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 06:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2156606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f/vQsJiB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CYeAM/ki
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22u4bD3583928
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 06:09:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lVc3nyJhmQnyy7pDuMxTtwYNA6G0oO/Ayarl+guJn5o=; b=f/vQsJiBaZijUg9x
	OcDwTPNxkgQlgWxfDVNtEpyKhsLNOMGlQ8NcL1ouW8N6VLGA9gdK5OiESIqmxl11
	vN1ynn3aoaRhY6TmZMFKE+qDwscIcBtBR5SpkNgQ0+fatQzbmegofLw0KaU0pned
	YcpHvzHc7ku5FNJHLTrcOQSJknCO6MQIcngYWbGXq4iD0vYzlym0hKu0bhyyE2K5
	YymVLAUtkeMrCdgotaJ5XC2CSxMXrlDqk/Zz65WWJRzFzo2KDc0aQ9vj0pl/qWzw
	BJCXPyBAeNSttNjAmtVw78BpfXDVwQF3/JEk8/pfh2nuC86fF9H+clMJFNpG3Cv6
	PNf9eg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vjrna-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 06:09:32 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386b8624cf7so659495eec.1
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 22:09:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191771; x=1796796571; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lVc3nyJhmQnyy7pDuMxTtwYNA6G0oO/Ayarl+guJn5o=;
        b=CYeAM/kid0Bk+ZocZeXxy4CKnq3VQ3WSW6ElIryCmfBezwpCb2rjcpbi1+RqxDpshZ
         lgkVqp/nnD4NRrpM5XCY1XSGIX9P4jpf/DLmbSXdqzluFLxOjsgGOeth6olwi9DYttno
         24XR5u+9ghYO7ObezOhNfgctvT+8fZXZaVLGGs8xEYq6AAz4bHG3iiq1qvlBNyTOasH9
         KiF2/YEZJhcMGBy85MyJQiISriGI/0Z9YzAMZ/1aK7756wJol8QFZBwaHw6fZGnT+kFa
         /oVh4v5d4jrpSoUw3iKVap17jQIzekXsZmrjcH8boc2dKa/nTbeMO5dw6lh59syj3Ozk
         e4zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191771; x=1796796571;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lVc3nyJhmQnyy7pDuMxTtwYNA6G0oO/Ayarl+guJn5o=;
        b=ezNLa0ttaMhbduwtd8QfMl9gv86gcm6/rb7Ag7SQulniVBD+qV2pGS6LxD7GqmfNov
         Jr2mI707yhDwgUtUs5EbkQsCImnuSAorHIbuesGWs6MjXC2IlrZKyj17quHE3ZodlLxn
         u5bbZ30fMIjaLKJC2ZTL5IhF5i1VQM/+KQM+Wtd8EfBaBGogDMxc4VIHgR9PzoN7rUnL
         clNhzQqgpM0250tkQ8RyVHTbBSPfGr97+HmXE4OvRZGuP8o+mEWcjx4VIzU6/IBW0wTa
         htuxQA4s426ObeLKkGAg7WKCryHmT4xgpUmsHjr0aM0K9901lNB3NDRs8C+Poy3xOl36
         4E9Q==
X-Forwarded-Encrypted: i=1; AL+hErHe3AE4nzOgv9PVSYvjRDKSvCmIukEcDnLEdgpYeOabfMSWzswQeJ06PGosFwROO8EO0S99pT7atxrKwTvvXg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+sJL1UVoTDNksEbb4BYc8rxWA9Cwgvzzl5JyPQqoG3xw9jBdJX
	QMTdaKaS4DF601Rzp7mpO+DmHmyuR9qZ5D1M6SYitwIZfA2Fd16yFIHchUCxKbF5gUJ9kI3A4WD
	x+UguZWXwCVIWSldI1E0QlmUOMWpMqY9sISGUSRgvXIy69sGGcGydm7MjzmssPH1faxDz9yuo8D
	3fQPhV
X-Gm-Gg: AZFdTZdZku4zEP6zuUNmfvaRC/cLBKL3WkwnRZISGqVgGi3LYNkKtgTr3dhxIeDEfS+
	82+4w5PQM/H3JpsBQbPPI98Kw9l15x8ClysaFSEH5lAfr0IUDc1ztDCyNyBJODmh+wQ1+cSnvFh
	Yb2S5ZjRII+ZCg9x1a/8I+cvByO7eO1L6pTJdFulrVBRZ58aCagWSWRYRNg9JRGHpgJJdjBZSSv
	Xp4DOTcR9pDTqUUBz9Z/V12nGC5Xy3aPEcVAna0d7MJoqEjk/OLkda4SlHD2DLtZQ/JtlYKqQQx
	4fjijupt3Hrln5nWNxtWqL80qT+bueN0j86vYRB2aKyD/Z4qpRJBsxq1BzQsWn6h8Su8MLWSlS4
	QnmvEFciK85njNJ4WOfpXeuQDP/M/xVjgFQn+cQ/IAMxQK9rCUE+Vip93CynpjhQ4hxY5XyQKHf
	5Nclwi35gqYthK+Q7fr7I236Te
X-Received: by 2002:a05:7300:f68e:b0:369:21a:dcca with SMTP id 5a478bee46e88-3856e9472e8mr37323717eec.10.1796191771306;
        Tue, 01 Dec 2026 22:09:31 -0800 (PST)
X-Received: by 2002:a05:7300:f68e:b0:369:21a:dcca with SMTP id 5a478bee46e88-3856e9472e8mr37323688eec.10.1796191770827;
        Tue, 01 Dec 2026 22:09:30 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:30 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:15 -0800
Subject: [PATCH ath-next v5 06/12] wifi: ath10k: hard-block the radio when
 entering WEDGED state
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
Message-Id: <20261201-recovery-v4-v5-6-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=1449;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=6sBBbCxhXvDEwNCvS/OMJ3287qMoLb9h2Ljyq5awZ4E=;
 b=Lp3GImjyw2xKmpSFJq2aAXf7Z1g/h3UGdii+ED+gREgnfqRUy1n/2Sbc+H2aKfLwYQ/YAuWjF
 OZz/Hfm+B7qAMkIj4LjCntFfhcHMHpVN33RyYxLu7KVaWmHa+hIp50x
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX9uLjETrE3SHv
 7/1jQQcJgf88bagrsckakX8suavadcjh7mybG+2MYfx/hjzH2EM6kOoYGTKJGMzIZg56KpQqO5u
 t4Eap9mlIIMroxQZFUXS23p+sODDMZvCVXwncw9SoSSY3FIfC29FzegaSnrhbWt2TNtRHZ0upDl
 p6yLkYYgdBeUfxkcniUd6gQHgpWyH81YvoEcrWU1QTuaffwioMd6/z4uCVz9m7FiR8vASwn0uI6
 /WtT3vyQsD6ITSPr3r6T0Bxqv21GpFHsd496qMGP7WH6v2JSrAXKV+k6dSkHQymFpvMqhg0agMS
 iF/F8PrX4+YMDg06McHzUy9fW1f0sA3JV2zAOAZwRvWZWvKZiHSVgTP3RAGoNqNRbPhSK8vgKeq
 eUd+s0nC3Ld5dvAP+AZAY19qQOOe7NQJTQEGa8GnPzawzhkLZ1skQXUCN4FUEcZZZuZj6yIeXbA
 7LbVlXtJwe7ScWNtQMw==
X-Proofpoint-ORIG-GUID: Ou_QL8LD-jlAhMNw4XPLVHT0Ara24WhC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfXw+xTNXwOJwEW
 xpoO/R96tAYZLAS9i40OGUCLxiaywri8U5qDM0towgvKMytr4az3Mw6ywsJDWVx0R4kVEtW3xxn
 1T4+YDBjHi/NmSfmOHdC07ehwhH3RHo=
X-Proofpoint-GUID: Ou_QL8LD-jlAhMNw4XPLVHT0Ara24WhC
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0fb61c cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=F3v9Kh8TxewD1bH5_NUA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

Once ath10k reaches ATH10K_STATE_WEDGED, the device can no
longer recover and remains unusable until the driver is
reloaded or the system is rebooted.

Userspace daemons may continue issuing scan and connect
requests, which the driver can only reject individually.

Mark the radio as hardware-blocked through rfkill when
entering the WEDGED state so userspace stops retrying
operations against a device that can no longer operate.

Both WEDGED transitions already route through
ath10k_core_enter_wedged(), so adding the call there is
enough to cover them consistently.

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireless/ath/ath10k/core.c
index f47727d461e3..c3d1765e852c 100644
--- a/drivers/net/wireless/ath/ath10k/core.c
+++ b/drivers/net/wireless/ath/ath10k/core.c
@@ -2562,6 +2562,9 @@ static void ath10k_core_enter_wedged(struct ath10k *ar)
 
 	ieee80211_stop_queues(ar->hw);
 	ath10k_core_wake_all_waiters(ar);
+
+	/* Hard-block so userspace stops retrying; cleared on driver reload. */
+	wiphy_rfkill_set_hw_state(ar->hw->wiphy, true);
 }
 
 static void ath10k_core_recovery_check_work(struct work_struct *work)

-- 
2.34.1

