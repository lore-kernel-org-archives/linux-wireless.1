Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781490;
	b=bFt5tVhUzHTjdisS3idYJDNZFZmWlCmlR+WyhwVrk0Q+C8qW8yiFSa6nHQ9pMnwdueU9
	 /IDC/ZNMrSjPgZw3oD6TryzSoI8N/hup9ZOfU4PxiCbpPCkL9go6FRUBkfonTzyzi7j0U
	 S5kGGJbu9dXD4udJMihEVY5cF14QGyGCyixGfQSYeRe4HK9FAs9ErrorYLx3gzpJr315u
	 KIJ0wkNN2byJHFI5J90B98crTUrSDMqrFKCODbeuRYNq9BZF1daGXle7P8u+LX9MIk4GB
	 7B5sjDOapb4h24o8JYyGVygvU7t7IdezK9ZvbBIDLLRCvUOp/CnpqsvjVwmYqb70wlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781490;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dUHNcXbrCq+RE4p2+vDyZ2kDf2Oiddupm7mq1sKBiLY=;
	b=YNGp3yaRuhDzFRpRgr+aKyT5tRF1Ek+KQWvhEd66nuhnLewzEotzA55yLXInMI7ocNwB
	 31g4/+VBNuFQjPhidISlaSl5Px2AvKohqbQO0MTa/JwCxDLoPhMu03hy8xSxSPywTWfs/
	 gx368rUxDHK10Eho6IYg0sODOSNmXkMixWqmlwnARZ1bsTlcb1qOHTd+kYEnRMtEA5uI8
	 GFDAIU42x0fmNEaaXDjhJuyDsOIZvFzirR8rfIDLZIxdzpmy5SdaS7nWsiI3Y9XQNZWh2
	 xtqQECq/rsWH9VXfJ2Fpcj/DZesF2SjREV+VxC+XaPGOwuGr8YSUfc6u1Wf8JlI2IJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="pWqN/Y12";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gIYpf1Hl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F214606A31D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 01:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F214606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pWqN/Y12;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gIYpf1Hl
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Kjqlv2796151
	for <linux-wireless@vger.kernel.org>; Wed, 9 Dec 2026 01:58:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dUHNcXbrCq+RE4p2+vDyZ2kDf2Oiddupm7mq1sKBiLY=; b=pWqN/Y12SDkVRtA/
	OcRaOb+QdGa1ikJUyWOKWKsj/g/Ml4DMl8S7LZu/QRkOF5PKNvWyzDOP5ScpSqCd
	VK21srDoXjofj9MNDLjHKpk/QrYHyw8VVpr6Ki8I++NmRhJAe5wPZEB8fBLLh3jZ
	SMY03WH5lzaY+XTVctyhZGpVuduRaj+n/Cap7UG/RSo7hYxd7kip2DxJQKqVQsTx
	yBoG6O6ECs7ayqMzzlCUAEgB0I9Oj6HddR/a2qV8HDjtF59jeRWwPnVlxrOUgo0B
	e9H6XV3qI2RbxjdOLJ8/GTWUDAXK0HQitpISRTLnHmrWEC13MIUhZEuyzJ8GhqPj
	Xf11kw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv1dfk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 01:58:09 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f04004edf1so2801625ad.3
        for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 17:58:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796781489; x=1797386289; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dUHNcXbrCq+RE4p2+vDyZ2kDf2Oiddupm7mq1sKBiLY=;
        b=gIYpf1HlRD4MO7MbompI+L3qIHOhC2YsxHomGUAwaTtNIR0OyPScjp3S0y6f3gA0dZ
         fNyKb0xAMcphx+BNF9SADrqpgHl6POzLVJKHTidz78StRgQ/nJ6WdU0ulxkSDeSIQY1N
         RBshIb3YcseZq3HLdjZSPfuvxI5V2LuNOpJJu829FHOY4V+dHgiStQvR5B4hCKm7NIA0
         oIXei8oze0kqFJYkOGt6y/DJ84oiz8f1yMaJ0iVO6fksSX5O/X+OynmEj6cRBPgUeXBl
         qAGX1GWBcKwcNZvAwNrvj8V8ELR+CBeGONa/C1QeaM6cxFEEEeYln42kSJYsNp2yl8Bg
         Y6mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781489; x=1797386289;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dUHNcXbrCq+RE4p2+vDyZ2kDf2Oiddupm7mq1sKBiLY=;
        b=ilqn7GYT4ml8smf7WHJqI5hXAqymoaIQqoPbrEoli+fTGuF7mlv3PzJlbUlotOel9s
         7QZM3Jk9ukhE7s4C+z2kA/f+Iz0LmSaKReX0YOSsg0YjrOssiIOH5Hms1nhhfDnbxZ7K
         ym5TSkAxK8OZwzJqPKlGz+xfv/TlrPlmXD2XNNglLSLetQXnVx8tCP6qgI9HD3XSSHMw
         fXEcnS3T2WFi+T0ShVRaZerzEoZuikosM6i4WF1sULjqoVvEdvuSPWId9zSiK77wLfjd
         34xOxvv7IgCHmnVZGdxxXAR8remy/obee2ky29nDP4y3K9bt8RbqfpJ6VIF+atZibcSE
         7t6A==
X-Gm-Message-State: AB4q+uHTPZNBqOR30A0KErSfN6bqXtbWuyWcbZN7aMeYhF7oDfmmLLgB
	rNMGAdrKsYdzjqCeEbrrqTS8bsXW88sjKP4kiS/yzUbZ4V1sI8swwKZSAa+IzFV5ROU7S57MT30
	dmYkdxoGKBhj8b4Mne7z+VHFicd9BrMG556SY3PaCrx5xkoO4pUBvTpkD5hTQwGAYJb8VTw==
X-Gm-Gg: AZFdTZeVyl0uPgivSRcRNmYqMzNaKWqHS6F64dMpEiPB/77GXifAsCuD8bxY2q9ZpFx
	RDEf+lYOywxq+tmykVJkeLFVn3fQrzpvY5M5ei5EiOQnEvushmsL905p5QtbF2Mo1LqXs2dK2/S
	NZxylO9abKx6RbJZq0lGHZgrNjcI6UwuQdMT7W5u/r4GI5vQQbL5nE4cyMPqeFWlzz+wTvNiQ7b
	H59TU+LHFUxB8TJHylpfoeWoIxsEv3YjGkBCjbt0DnWhsK72djThlUTGSKSEE1JOU01tPwfEifx
	hFgH77M8vulRA//ajuRN/KECI0XXW8JRa+iHilfY35Ju907Ec4dkpE9yjISn+THmbntt0hWvDLv
	kVBeV9DNmojEsPqNfEp2sqt4hSz7iNZ1yQNQ/0Njc14O7BJvicZ/bPjNbY51aGiyMNIjcxEQaM3
	d9xA7y0sp/z2FYeIFsLAGITO+A/p9R
X-Received: by 2002:a17:903:190d:b0:2f0:21d5:7cc0 with SMTP id d9443c01a7336-2f42c434902mr13486235ad.41.1796781488246;
        Tue, 08 Dec 2026 17:58:08 -0800 (PST)
X-Received: by 2002:a17:903:190d:b0:2f0:21d5:7cc0 with SMTP id d9443c01a7336-2f42c434902mr13485995ad.41.1796781487570;
        Tue, 08 Dec 2026 17:58:07 -0800 (PST)
Received: from [127.0.1.1] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c4e59sm5044035ad.30.2026.12.08.17.58.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:58:07 -0800 (PST)
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 09:57:06 +0800
Subject: [PATCH ath-next 3/3] wifi: ath11k: apply regd synchronously and
 send channel list directly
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
Message-Id: <20261209-ath11k-sync-regd-v1-3-c453e7e7bda4@oss.qualcomm.com>
References: <20261209-ath11k-sync-regd-v1-0-c453e7e7bda4@oss.qualcomm.com>
In-Reply-To: <20261209-ath11k-sync-regd-v1-0-c453e7e7bda4@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: -5qmyograVPBeDm9Rby_AtSuZ30GI1Ym
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX/SwtQPvSWWdk
 LPPzkFsm7g8OdRQeGTSkTZjUbdpWrTcPIhuMjayK8iBg81tp3KG8ak2MWKtVUd2Uq2AVyw2rTXk
 p4+gQMA79nbW/75fZ82HTMvej+Kh3YdL0XhtnrZf8iX28MAeTCVDAEsZi4JNCNrcXtWbOSKctAC
 BazRcaKB5usiRTItLU/5m67xrDjjtG+IGhvnfWYul3TlXoM3IKVks10I92Q9BS5z/NLINeNwM37
 bFCiXrhtBUiEdYXaczFnm7icQNlhIomVu2Ker5kbN2v1JDDI6gTlONEcwYO4+5T4Vr0IqJwTPLi
 RlgGJ1DfdEpCVst820krOmQ9kYkmk9wwiooC605kjrUWAH2GhhYGKsKjmruj6/F+n7Vt/Dtgtex
 sGR4JUDzsIFfLOO28rBgKhPG7/2QMYoyI+uAU+YOs3Q4PAe3cAvrzYLOLUORHIInLdb4DMiHRhn
 BS/hf1N2jgTpJYMN/cA==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b18b5b1 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=bTdZZHrvK3r1nMDFuMQA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: -5qmyograVPBeDm9Rby_AtSuZ30GI1Ym
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX9XmIizIfhIc5
 70uwLPXsZX4tep8YoMoZDZ9dBtQyZRAIMNWnMlfayZgCwBf0ypQlXd6CW54s91ojgbjbjdeIFQl
 RCe7D9I5wz2sg7B9D3qxY8KDcmoLayE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090006

When firmware reports new regulatory rules, ath11k today goes through
four asynchronous steps before firmware gets the matching channel list:

  ath11k_reg_chan_list_event()
  -> ath11k_regd_update_work() -> regulatory_set_wiphy_regd()
  -> cfg80211 reg_work -> ath11k_reg_notifier(NL80211_REGDOM_SET_BY_DRIVER)
  -> ath11k_regd_update_chan_list_work() -> WMI_SCAN_CHAN_LIST_CMDID

WIPHY_FLAG_NOTIFY_REGDOM_BY_DRIVER and the NL80211_REGDOM_SET_BY_DRIVER
branch in ath11k_reg_notifier() were added by commit 933ab187e679
("wifi: ath11k: update channel list in reg notifier instead reg worker")
only to learn when cfg80211 has finished updating the wiphy channels.
ath11k::channel_update_work was added by commit 02aae8e2f957 ("wifi:
ath11k: update channel list in worker when wait flag is set") only so
that the wait for a running 11d scan or hw scan is not done with RTNL
held. And the asynchronous regulatory_set_wiphy_regd() is used since
commit f45cb6b29cd3 ("wifi: ath11k: avoid deadlock during regulatory
update in ath11k_regd_update()") because regulatory_set_wiphy_regd_sync()
needed RTNL then, which deadlocked with ath11k_mac_op_stop() cancelling
ath11k::regd_update_work.

With recent commit 8ccf97e5f67b ("wifi: cfg80211: regulatory: stop using
RTNL"), cfg80211 no longer uses RTNL for regulatory processing, and
regulatory_set_wiphy_regd_sync() only needs the wiphy lock. That allows
ath11k to do all of the above synchronously: in ath11k_reg_set_regd(),
first wait for a running 11d scan or hw scan without any lock held, then
take the wiphy lock, apply the regd synchronously and, if the radio is
started, build and send the channel list from the updated wiphy
channels. Holding the wiphy lock across all of this keeps cfg80211 from
changing the channels in between and keeps the radio from being started
or stopped. If the radio is not started, ath11k_mac_op_start() sends the
channel list later, as it does today.

This removes ath11k::channel_update_work, ath11k::channel_update_queue,
ath11k_regd_update_chan_list_work(), the wait argument of
ath11k_reg_update_chan_list(), the NL80211_REGDOM_SET_BY_DRIVER branch
of ath11k_reg_notifier() and WIPHY_FLAG_NOTIFY_REGDOM_BY_DRIVER.

ath11k_regd_update_work() now takes the wiphy lock and then
ath11k::conf_mutex, so ath11k::regd_update_work must no longer be
cancelled synchronously from ath11k_mac_op_stop(), which runs with the
wiphy lock held, or from ath11k_core_halt(), which runs with
ath11k::conf_mutex held. Either would wait for a work that is itself
waiting for that lock. Stop cancelling it in both places.

This is safe for ath11k_mac_op_stop(): ath11k_reg_set_regd() checks
ath11k::state under the wiphy lock, and ath11k_mac_op_start() and
ath11k_mac_op_stop() change it under the same lock, so a work running
after stop sees ATH11K_STATE_OFF and only applies the regd to the wiphy,
without sending a channel list to a stopped radio. The next
ath11k_mac_op_start() sends the channel list built from the updated
wiphy channels.

It is also safe for ath11k_core_halt(): during recovery ath11k::state is
ATH11K_STATE_RESTARTING or ATH11K_STATE_RESTARTED, so a pending work
sends no channel list. ieee80211_restart_work() holds the wiphy lock for
the whole reconfiguration, so the work only runs after it, once
ath11k_mac_op_reconfig_complete() has set ath11k::state back to
ATH11K_STATE_ON, and then sends the channel list to the recovered
firmware.

This also fixes a case where cancelling a pending
ath11k::regd_update_work in ath11k_mac_op_stop() dropped
ath11k_base::new_regd[] for good, leaving cfg80211 on the old regd while
firmware had already switched.

Queue ath11k::regd_update_work on system_dfl_long_wq instead of
ath11k_base::workqueue: the work can now block on the wiphy lock, and
ath11k_base::workqueue is ordered and also runs
ath11k_base::restart_work, which ieee80211_restart_work() (holding the
wiphy lock) waits for through ath11k_mac_wait_reconfigure().

Tested-on: WCN6855 hw2.0 PCI WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.41

Signed-off-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/core.c |   2 -
 drivers/net/wireless/ath/ath11k/core.h |   5 +-
 drivers/net/wireless/ath/ath11k/mac.c  |  15 +---
 drivers/net/wireless/ath/ath11k/reg.c  | 157 +++++++++++++++------------------
 drivers/net/wireless/ath/ath11k/reg.h  |   3 +-
 drivers/net/wireless/ath/ath11k/wmi.h  |   1 -
 drivers/net/wireless/ath/ath12k/reg.c  |   1 -
 7 files changed, 73 insertions(+), 111 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 766ae27306f4..96dd29ae5b19 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2374,8 +2374,6 @@ void ath11k_core_halt(struct ath11k *ar)
 	ath11k_mac_scan_finish(ar);
 	ath11k_mac_peer_cleanup_all(ar);
 	cancel_delayed_work_sync(&ar->scan.timeout);
-	cancel_work_sync(&ar->channel_update_work);
-	cancel_work_sync(&ar->regd_update_work);
 	cancel_work_sync(&ab->update_11d_work);
 
 	rcu_assign_pointer(ab->pdevs_active[ar->pdev_idx], NULL);
diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef2..ab8baba1e5a1 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -705,7 +705,7 @@ struct ath11k {
 	struct mutex conf_mutex;
 	/* protects the radio specific data like debug stats, ppdu_stats_info stats,
 	 * vdev_stop_status info, scan data, ath11k_sta info, ath11k_vif info,
-	 * channel context data, survey info, test mode data, channel_update_queue.
+	 * channel context data, survey info, test mode data.
 	 */
 	spinlock_t data_lock;
 
@@ -763,9 +763,6 @@ struct ath11k {
 	struct completion bss_survey_done;
 
 	struct work_struct regd_update_work;
-	struct work_struct channel_update_work;
-	/* protected with data_lock */
-	struct list_head channel_update_queue;
 
 	struct work_struct wmi_mgmt_tx_work;
 	struct sk_buff_head wmi_mgmt_tx_queue;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 0ffb4a3b75f6..b639bd9eebf5 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6713,7 +6713,7 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 
 	/* TODO: Do we need to enable ANI? */
 
-	ath11k_reg_update_chan_list(ar, false);
+	ath11k_reg_update_chan_list(ar);
 
 	ar->num_started_vdevs = 0;
 	ar->num_created_vdevs = 0;
@@ -6762,7 +6762,6 @@ static void ath11k_mac_op_stop(struct ieee80211_hw *hw, bool suspend)
 {
 	struct ath11k *ar = hw->priv;
 	struct htt_ppdu_stats_info *ppdu_stats, *tmp;
-	struct scan_chan_list_params *params;
 	int ret;
 
 	ath11k_mac_drain_tx(ar);
@@ -6778,8 +6777,6 @@ static void ath11k_mac_op_stop(struct ieee80211_hw *hw, bool suspend)
 	mutex_unlock(&ar->conf_mutex);
 
 	cancel_delayed_work_sync(&ar->scan.timeout);
-	cancel_work_sync(&ar->channel_update_work);
-	cancel_work_sync(&ar->regd_update_work);
 	cancel_work_sync(&ar->ab->update_11d_work);
 
 	if (ar->state_11d == ATH11K_11D_PREPARING) {
@@ -6794,13 +6791,6 @@ static void ath11k_mac_op_stop(struct ieee80211_hw *hw, bool suspend)
 		kfree(ppdu_stats);
 	}
 
-	while ((params = list_first_entry_or_null(&ar->channel_update_queue,
-						  struct scan_chan_list_params,
-						  list))) {
-		list_del(&params->list);
-		kfree(params);
-	}
-
 	spin_unlock_bh(&ar->data_lock);
 
 	rcu_assign_pointer(ar->ab->pdevs_active[ar->pdev_idx], NULL);
@@ -10414,7 +10404,6 @@ static const struct wiphy_iftype_ext_capab ath11k_iftypes_ext_capa[] = {
 
 static void __ath11k_mac_unregister(struct ath11k *ar)
 {
-	cancel_work_sync(&ar->channel_update_work);
 	cancel_work_sync(&ar->regd_update_work);
 
 	ieee80211_unregister_hw(ar->hw);
@@ -10816,8 +10805,6 @@ int ath11k_mac_allocate(struct ath11k_base *ab)
 		init_completion(&ar->thermal.wmi_sync);
 
 		INIT_DELAYED_WORK(&ar->scan.timeout, ath11k_scan_timeout_work);
-		INIT_WORK(&ar->channel_update_work, ath11k_regd_update_chan_list_work);
-		INIT_LIST_HEAD(&ar->channel_update_queue);
 		INIT_WORK(&ar->regd_update_work, ath11k_regd_update_work);
 
 		INIT_WORK(&ar->wmi_mgmt_tx_work, ath11k_mgmt_over_wmi_tx_work);
diff --git a/drivers/net/wireless/ath/ath11k/reg.c b/drivers/net/wireless/ath/ath11k/reg.c
index fc1c0b163a25..ac824c64ee4f 100644
--- a/drivers/net/wireless/ath/ath11k/reg.c
+++ b/drivers/net/wireless/ath/ath11k/reg.c
@@ -57,19 +57,6 @@ ath11k_reg_notifier(struct wiphy *wiphy, struct regulatory_request *request)
 	ath11k_dbg(ar->ab, ATH11K_DBG_REG,
 		   "Regulatory Notification received for %s\n", wiphy_name(wiphy));
 
-	if (request->initiator == NL80211_REGDOM_SET_BY_DRIVER) {
-		ath11k_dbg(ar->ab, ATH11K_DBG_REG,
-			   "driver initiated regd update\n");
-		if (ar->state != ATH11K_STATE_ON)
-			return;
-
-		ret = ath11k_reg_update_chan_list(ar, true);
-		if (ret)
-			ath11k_warn(ar->ab, "failed to update channel list: %d\n", ret);
-
-		return;
-	}
-
 	/* Currently supporting only General User Hints. Cell base user
 	 * hints to be handled later.
 	 * Hints from other sources like Core, Beacons are not expected for
@@ -146,7 +133,7 @@ static void ath11k_reg_fill_chan_param(struct channel_param *ch,
 		ch->psc_channel = true;
 }
 
-int ath11k_reg_update_chan_list(struct ath11k *ar, bool wait)
+int ath11k_reg_update_chan_list(struct ath11k *ar)
 {
 	struct ieee80211_supported_band **bands;
 	struct scan_chan_list_params *params;
@@ -157,8 +144,7 @@ int ath11k_reg_update_chan_list(struct ath11k *ar, bool wait)
 	int num_channels = 0;
 	int i, ret = 0;
 
-	if (ar->state == ATH11K_STATE_RESTARTING)
-		return 0;
+	lockdep_assert_wiphy(hw->wiphy);
 
 	bands = hw->wiphy->bands;
 	for (band = 0; band < NUM_NL80211_BANDS; band++) {
@@ -211,20 +197,40 @@ int ath11k_reg_update_chan_list(struct ath11k *ar, bool wait)
 		}
 	}
 
-	if (wait) {
-		spin_lock_bh(&ar->data_lock);
-		list_add_tail(&params->list, &ar->channel_update_queue);
-		spin_unlock_bh(&ar->data_lock);
+	ret = ath11k_wmi_send_scan_chan_list_cmd(ar, params);
+	kfree(params);
 
-		queue_work(ar->ab->workqueue, &ar->channel_update_work);
+	return ret;
+}
 
-		return 0;
+static void ath11k_reg_wait_scan_done(struct ath11k *ar)
+{
+	int left;
+
+	if (ar->state_11d != ATH11K_11D_IDLE) {
+		left = wait_for_completion_timeout(&ar->completed_11d_scan,
+						   ATH11K_SCAN_TIMEOUT_HZ);
+		if (!left) {
+			ath11k_dbg(ar->ab, ATH11K_DBG_REG,
+				   "failed to receive 11d scan complete: timed out\n");
+			ar->state_11d = ATH11K_11D_IDLE;
+		}
+
+		ath11k_dbg(ar->ab, ATH11K_DBG_REG,
+			   "reg 11d scan wait left time %d\n", left);
 	}
 
-	ret = ath11k_wmi_send_scan_chan_list_cmd(ar, params);
-	kfree(params);
+	if ((ar->scan.state == ATH11K_SCAN_STARTING ||
+	     ar->scan.state == ATH11K_SCAN_RUNNING)) {
+		left = wait_for_completion_timeout(&ar->scan.completed,
+						   ATH11K_SCAN_TIMEOUT_HZ);
+		if (!left)
+			ath11k_dbg(ar->ab, ATH11K_DBG_REG,
+				   "failed to receive hw scan complete: timed out\n");
 
-	return ret;
+		ath11k_dbg(ar->ab, ATH11K_DBG_REG,
+			   "reg hw scan wait left time %d\n", left);
+	}
 }
 
 static struct ieee80211_regdomain *ath11k_reg_dup_regd(struct ath11k *ar)
@@ -251,26 +257,50 @@ static struct ieee80211_regdomain *ath11k_reg_dup_regd(struct ath11k *ar)
 int ath11k_reg_set_regd(struct ath11k *ar)
 {
 	struct ieee80211_regdomain *regd;
+	struct wiphy *wiphy = ar->hw->wiphy;
 	struct ath11k_base *ab = ar->ab;
 	int ret;
 
 	regd = ath11k_reg_dup_regd(ar);
-	if (!regd) {
-		ret = -ENOMEM;
-		goto err;
-	}
-
-	ret = regulatory_set_wiphy_regd(ar->hw->wiphy, regd);
+	if (!regd)
+		return -ENOMEM;
 
-	kfree(regd);
+	/*
+	 * Firmware cancels a running scan when it gets a new channel list,
+	 * so wait for it to finish before sending the command (see commit
+	 * 1f682dc9fb37).
+	 *
+	 * Besides, the scan state is driven by mac80211 ops, which run with
+	 * the wiphy lock held, so wait outside to reduce risk.
+	 */
+	ath11k_reg_wait_scan_done(ar);
 
-	if (ret)
-		goto err;
+	/*
+	 * Hold the wiphy lock from applying the regd to sending the channel
+	 * list, so cfg80211 can not change the channels in between and the
+	 * radio can not be started or stopped. If the radio is not started,
+	 * ath11k_mac_op_start() can still do the update once the radio is up.
+	 */
+	scoped_guard(wiphy, wiphy) {
+		ret = regulatory_set_wiphy_regd_sync(wiphy, regd);
+		kfree(regd);
+		if (ret)
+			return ret;
+
+		mutex_lock(&ar->conf_mutex);
+		if (ar->state == ATH11K_STATE_ON) {
+			ret = ath11k_reg_update_chan_list(ar);
+			if (ret) {
+				ath11k_warn(ab, "failed to update channel list: %d\n",
+					    ret);
+				mutex_unlock(&ar->conf_mutex);
+				return ret;
+			}
+		}
+		mutex_unlock(&ar->conf_mutex);
+	}
 
 	return 0;
-err:
-	ath11k_warn(ab, "failed to perform regd update : %d\n", ret);
-	return ret;
 }
 
 static enum nl80211_dfs_regions
@@ -772,54 +802,6 @@ ath11k_reg_build_regd(struct ath11k_base *ab,
 	return new_regd;
 }
 
-void ath11k_regd_update_chan_list_work(struct work_struct *work)
-{
-	struct ath11k *ar = container_of(work, struct ath11k,
-					 channel_update_work);
-	struct scan_chan_list_params *params;
-	struct list_head local_update_list;
-	int left;
-
-	INIT_LIST_HEAD(&local_update_list);
-
-	spin_lock_bh(&ar->data_lock);
-	list_splice_tail_init(&ar->channel_update_queue, &local_update_list);
-	spin_unlock_bh(&ar->data_lock);
-
-	while ((params = list_first_entry_or_null(&local_update_list,
-						  struct scan_chan_list_params,
-						  list))) {
-		if (ar->state_11d != ATH11K_11D_IDLE) {
-			left = wait_for_completion_timeout(&ar->completed_11d_scan,
-							   ATH11K_SCAN_TIMEOUT_HZ);
-			if (!left) {
-				ath11k_dbg(ar->ab, ATH11K_DBG_REG,
-					   "failed to receive 11d scan complete: timed out\n");
-				ar->state_11d = ATH11K_11D_IDLE;
-			}
-
-			ath11k_dbg(ar->ab, ATH11K_DBG_REG,
-				   "reg 11d scan wait left time %d\n", left);
-		}
-
-		if ((ar->scan.state == ATH11K_SCAN_STARTING ||
-		     ar->scan.state == ATH11K_SCAN_RUNNING)) {
-			left = wait_for_completion_timeout(&ar->scan.completed,
-							   ATH11K_SCAN_TIMEOUT_HZ);
-			if (!left)
-				ath11k_dbg(ar->ab, ATH11K_DBG_REG,
-					   "failed to receive hw scan complete: timed out\n");
-
-			ath11k_dbg(ar->ab, ATH11K_DBG_REG,
-				   "reg hw scan wait left time %d\n", left);
-		}
-
-		ath11k_wmi_send_scan_chan_list_cmd(ar, params);
-		list_del(&params->list);
-		kfree(params);
-	}
-}
-
 static bool ath11k_reg_is_world_alpha(char *alpha)
 {
 	if (alpha[0] == '0' && alpha[1] == '0')
@@ -948,7 +930,7 @@ int ath11k_reg_handle_chan_list(struct ath11k_base *ab,
 		ar = ab->pdevs[pdev_idx].ar;
 		kfree(ab->new_regd[pdev_idx]);
 		ab->new_regd[pdev_idx] = regd;
-		queue_work(ab->workqueue, &ar->regd_update_work);
+		queue_work(system_dfl_long_wq, &ar->regd_update_work);
 	} else {
 		/* This regd would be applied during mac registration and is
 		 * held constant throughout for regd intersection purpose
@@ -984,6 +966,8 @@ void ath11k_regd_update_work(struct work_struct *work)
 
 	ret = ath11k_reg_set_regd(ar);
 	if (ret) {
+		ath11k_warn(ar->ab, "failed to set regd: %d\n", ret);
+
 		/* Firmware has already moved to the new regd. We need
 		 * to maintain channel consistency across FW, Host driver
 		 * and userspace. Hence as a fallback mechanism we can set
@@ -996,7 +980,6 @@ void ath11k_regd_update_work(struct work_struct *work)
 void ath11k_reg_init(struct ath11k *ar)
 {
 	ar->hw->wiphy->regulatory_flags = REGULATORY_WIPHY_SELF_MANAGED;
-	ar->hw->wiphy->flags |= WIPHY_FLAG_NOTIFY_REGDOM_BY_DRIVER;
 	ar->hw->wiphy->reg_notifier = ath11k_reg_notifier;
 }
 
diff --git a/drivers/net/wireless/ath/ath11k/reg.h b/drivers/net/wireless/ath/ath11k/reg.h
index e3c8d3824130..a057bd7442e0 100644
--- a/drivers/net/wireless/ath/ath11k/reg.h
+++ b/drivers/net/wireless/ath/ath11k/reg.h
@@ -33,14 +33,13 @@ void ath11k_reg_init(struct ath11k *ar);
 void ath11k_reg_reset_info(struct cur_regulatory_info *reg_info);
 void ath11k_reg_free(struct ath11k_base *ab);
 void ath11k_regd_update_work(struct work_struct *work);
-void ath11k_regd_update_chan_list_work(struct work_struct *work);
 struct ieee80211_regdomain *
 ath11k_reg_build_regd(struct ath11k_base *ab,
 		      struct cur_regulatory_info *reg_info, bool intersect,
 		      enum wmi_vdev_type vdev_type,
 		      enum ieee80211_ap_reg_power power_type);
 int ath11k_reg_set_regd(struct ath11k *ar);
-int ath11k_reg_update_chan_list(struct ath11k *ar, bool wait);
+int ath11k_reg_update_chan_list(struct ath11k *ar);
 enum wmi_reg_6ghz_ap_type
 ath11k_reg_ap_pwr_convert(enum ieee80211_ap_reg_power power_type);
 int ath11k_reg_handle_chan_list(struct ath11k_base *ab,
diff --git a/drivers/net/wireless/ath/ath11k/wmi.h b/drivers/net/wireless/ath/ath11k/wmi.h
index b2dade0516ac..af89bc83efde 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.h
+++ b/drivers/net/wireless/ath/ath11k/wmi.h
@@ -3810,7 +3810,6 @@ struct wmi_stop_scan_cmd {
 };
 
 struct scan_chan_list_params {
-	struct list_head list;
 	u32 pdev_id;
 	u16 nallchans;
 	struct channel_param ch_param[];
diff --git a/drivers/net/wireless/ath/ath12k/reg.c b/drivers/net/wireless/ath/ath12k/reg.c
index ac6051549268..0667fad4bb54 100644
--- a/drivers/net/wireless/ath/ath12k/reg.c
+++ b/drivers/net/wireless/ath/ath12k/reg.c
@@ -3,7 +3,6 @@
  * Copyright (c) 2018-2021 The Linux Foundation. All rights reserved.
  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
-#include <linux/rtnetlink.h>
 #include "core.h"
 #include "debug.h"
 #include "mac.h"

-- 
2.25.1

