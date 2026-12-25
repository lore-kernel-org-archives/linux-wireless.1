Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173450;
	b=Sd9/8fkhHh92VLctpBsDgT36TIFwFBgCi4uLLfbUb0dnUdpZFDw4XkGKj1+FZGrTJF8f
	 5qMoU62aS9FIpldok/fM/8mQauRKHT122fO5EmSkfkhXHc0C/0sdSyLnXJTUVySf53V4o
	 4UhkEf9zzGmjI6x40MFnVJ4C+ud6Bo4bOhMK5SN7y4+mtvw5bAwAWavKIXD8iq2JTr+cw
	 t3T0c89W1ebJqXix1YrSFlvdpgDAcKLJ/eQZUw17Vi8/Enbb5Ftse7/CVk3kqAZZ2pHYT
	 8X1AOCsic7jjWFIG4IeaUhmvsmKdBd2dBa4fIoVmJ75iEbL2PyAK8isjRmPGIi7qT+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173450;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=f+Op3MIQ2U/se9WEx4d0ZSKQ0MbHx3G1gOyHT05A2t8=;
	b=XGoLsDjG8wISV9BNEWRJl88yXT2Dlw4+C8/20woCtQJjtuotX9AAberS4i4RAxQkyqJq
	 q9jyqBbvsfum3FHKmAeo8hnhKvrjooowg8wIV1rLtnZIfbThDr5cHK/+Boy+IyZY8gTVv
	 DhkMOX5QdG5Ac800UgiYkmZBktCn5+HeY+TxHvL2NOgBI8BJ4gOVCBIdk4m3+FSPnq45e
	 TfRlVArE+lmUrL1oaHBxM9mgfANYufhfAMKR8uMW545ZqbM0g0iBXK7DYddwRN2MCjujQ
	 NSkpx800E22aqIQyfAPqxWzkZIoRTvEKp4itT9Y4UKSTZwcFpjN00D6I49n12dh0b+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yr25iEN6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iyCpubBH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD6C5606A338
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 04:37:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD6C5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yr25iEN6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iyCpubBH
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP41L1K2385757
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 04:37:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=f+Op3MIQ2U/
	se9WEx4d0ZSKQ0MbHx3G1gOyHT05A2t8=; b=Yr25iEN6Cjm4/Qeer2AWiixQ5S6
	/qUeFEttteA/oJXRflZNcb4NE2sxRTMO1P84kUI98Rn/i3xyY75KR7twOAzACJHH
	OT9/H/ZAXAgESz1EUVCTrEVaHnqxrJ/iuj/rZuZ9dRM/AMd5UZDg98E3ltf4cVRi
	f01BukyFOuQuIF2Gsfj23rDFtcGfrTcUqaXeYHD8mVA55CAhw9/oCcN9bxge8UjD
	A7PX1mCHMldonmBjknYQ7fqUPsoscQCJlvDvsjmEqWAwBIhdhHnG9PLOP3V/Ugz2
	aNS7qO1KDAdggiyOjz/lw3junxpZ79+BV6lz67/6FQkUCvic8m2Nhpcz3kg==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1rnjdmq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 04:37:28 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce457ef96a1so1760688a12.0
        for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 20:37:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798173448; x=1798778248; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f+Op3MIQ2U/se9WEx4d0ZSKQ0MbHx3G1gOyHT05A2t8=;
        b=iyCpubBHDVqsuA/qois3dLOaeJkE5Qr6wjztzAMaBhFumPcCvqE0YnTrHddlG2KYTA
         VZydwbJZN1vZn7hq5jkimiWXjmeic2FzgvkZ8GADAP3B/ibQmvtptH7RpmdT4ERRbiOM
         Qw3NUb0jPv21t2YXiTU0S6xfVA3YmntZLFe/Nt0TseFYQ0CPicjHF9aBpjikOPjCAgb4
         qCpvYB0PNlI6ipnRwSU77jbHsE6i7EgTwBMRNefHY3blvbcUZFqNQ/VaIdqu7QgTTr+h
         P2DjB54NCJaaS+kyGuuNdrS35A/BByudDYlaVvZ/TNVFwEKYDzRhPViRiR7xant4cbUl
         GedQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173448; x=1798778248;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f+Op3MIQ2U/se9WEx4d0ZSKQ0MbHx3G1gOyHT05A2t8=;
        b=ZUQbRGAWZLID0I8tyBTlXNgM+OjZ77Ue6uvIUpyzg0OQejNpamKu4QrFgyKgVn4uq5
         7tEwdAcFoKMXY+e4+zlijV6eQqS9ltZCfdUU5XmsdxEsGSgnjyMQWdZSw2B0qMX0Yi6A
         j8DFQAe9W0fycq2X5igdfVKywbG9pR/oDCh6stfTCUhqQ8u+bFaglReQdPSI2dxEitms
         A9OSrvKdYlIFUCW0zA5iGagqi7+CmRWx5Q5qXQ4aLoh5F7LYEz9G+A6VaZ+FrcGQiJLn
         07yWChehXV8CSzdN4qyRIp092y1tFYUhICmDq32No4Km+Arh4rwBZjAo0/gH6VHHxutl
         /BXA==
X-Forwarded-Encrypted: i=1; AL+hErF5TTqfGVlar9/ICYAm8yy+w1RHJ4RJ+u4kTnzvCHYSeb4pg9TCcJxUYBb5UujD6WPhaxhO7tEOSyTVrvluXg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHImsLLU1BZKkP+GPBRKs/BJoKFnvJ7WZ6rISAOGtxrDTuHZsDu
	iJgik3HUH9dtXVqe2TAQs9j5wKZPJgHqb/v5NgHrjgYBGPJSzCPMlgNU70/tbv6tREo+PzmuCOm
	CsyV8/1eQQsLbBAGYl0hYeEaUV+oqQvvgJcJFyQkvI2BoQSmbHMLZXiaPWU+N7TeD96q+LQ==
X-Gm-Gg: AZFdTZdkfILCrlwyxjPxk0gJoBKp3LiEwD+jRLf8UJ6+7JMA26dYCyx/EnwRdA5Clid
	SRkOBreZajrk6luBm9yQTf94dlUa0D/BkClG6AgL3UNtqH+J53+uMh5N4dOcB9DhBuef+kADkOm
	njoS7B8MK510p6SW9CJvYYa8DBUunUO9RfcMRR4tePJ0KOLwnq1HQp1fi+5EWg3cVQYv8bkBto0
	lKhAAqiYz1vOkgr+la51kYaT18SP1Gwc/oDwOFpuCpaCCrjm8su7erzX+cfweh+sZBkbh94K65i
	DcvMo8ebXz6kD9kNQWoNr5SNj1h+WZqMfhEjbeouiYsZgNy+fb9wGun0/x8CSMHqDBFqYeGrlyk
	9H8Ig27w29u6nsRDbmhFifM9EC6+4MFsHKdI7F6tOhowFgeW/dMYNWw73ITndpbiBsiu7nU5yMI
	AV1c1flwvc5qsvtv05zTmm9RjMyI4ywRNFLrU4vJypzA==
X-Received: by 2002:a05:6a21:7016:b0:42e:a076:7ae4 with SMTP id adf61e73a8af0-4306c87664emr8801046637.37.1798173447704;
        Thu, 24 Dec 2026 20:37:27 -0800 (PST)
X-Received: by 2002:a05:6a21:7016:b0:42e:a076:7ae4 with SMTP id adf61e73a8af0-4306c87664emr8801028637.37.1798173447100;
        Thu, 24 Dec 2026 20:37:27 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce457d9a571sm4382275a12.24.2026.12.24.20.37.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 20:37:26 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v4 7/7] wifi: ath12k: handle MLO active link updates
Date: Fri, 25 Dec 2026 12:37:04 +0800
Message-Id: <20261225043704.3915154-8-miaoqing.pan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225043704.3915154-1-miaoqing.pan@oss.qualcomm.com>
References: <20261225043704.3915154-1-miaoqing.pan@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfX1PsaqOOYIjD8
 bLxedib0vIfA8dxv+NHv9GhJv1tTKwG/Iw6gvm1eMjTKAq8yzBTPL9JB0zrc8mxP63xmy18dHJx
 3naPIsvvLQwg+zl8/xKNPtWHxdRG7oaWjoV8Ix5mvDReP/6X5zzZ+VzKa/BwDc6tlgdoeszwH/K
 X7KdUvKCG8iW/GlI2TjYCTf0r00x+Btkr3oq0BQvcM2MAGSkWPbK77RaWpGV0nbSi99+vDKb5SP
 ZtzEo+ykjAJGRbvPN1Qm3SPTojldEaC3HpUkKBPGPIYcW1xsULtppudLvp2HY5Ky70C/DZQzNGk
 Pn4iy5vYDoUR3GJGHA+zs+IzHRO8GAN4gwDLSuDhiocpdl2I5m3yP5dx839Ti1JQdin8DpmtDdx
 iY3UzcZ2IL3MrrEDSKXSKMFU0MTU3tUt/nRMW5Fh7Lct6ymY6VIlXCSe+fnHoWw/RkB6QcYMZln
 L1qHGWXvNa53lF9CVoA==
X-Proofpoint-GUID: kRO2Z7onCiSWXvvvglPOM2stSQoi1__I
X-Proofpoint-ORIG-GUID: kRO2Z7onCiSWXvvvglPOM2stSQoi1__I
X-Authority-Analysis: v=2.4 cv=FPiOVOos c=1 sm=1 tr=0 ts=6b2df308 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=83QsU64vMEpatHGK-hsA:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfX4LJPkJNVaWrt
 8yS6ZurTVeW4P2+MlOUdGweXjzr0SM1NQdNT5o9iUSKLjS+hfOq+w2TVp7gHFKyjEyyddI+7xpN
 aB/4Le8ZiH6N8qHu7ld41qFRLze+Gq8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 lowpriorityscore=0 phishscore=0 suspectscore=0 impostorscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612250018

ath12k_mac_op_change_sta_links() handles both valid-link and active-link
changes from mac80211. For an active-link change, old_links and new_links
are the active sets. The callback returned early whenever new_links was
smaller than old_links, and outside connect nothing sends an active-link
command to firmware. So when an associated MLO STA deactivates a link,
e.g. active links 0x5 -> 0x1, firmware keeps link 2 active while
mac80211 has already released its channel context.

Sync the active links to firmware from the callback once the STA is
AUTHORIZED:

- Create link STAs for sta->valid_links instead of new_links. Firmware
  cannot remove a single link sta, so removals are only logged and are
  left to STA removal.
- Take the active set from channel contexts: a link with a link STA and
  a link vif is active if it holds a chanctx, inactive otherwise.
  mac80211 releases the chanctx of a deactivated link and assigns one to
  a newly activated link before it calls the callback.
- Send WMI_MLO_LINK_SET_ACTIVE only when this set differs from the one
  last programmed, cached per vif. Send it to each device that holds
  vdevs of the STA, with that device's links, and wait up to 5 seconds
  for each response. Two active links on the same MAC use
  INACTIVE_LINK_NUM, as at connect, and that command is not waited for.
  Update the cache only if all devices succeed, so a failed sync is
  retried on the next callback.
- Reset the cache on ASSOC -> AUTHORIZED, so the first sync after each
  (re)connect is always sent. This also covers hw restart, where
  mac80211 replays the station state transitions.

If the device crashes while a request is pending, the waiter still holds
the wiphy lock. ath12k_core_pre_reconfigure_recovery() therefore releases
the waiter before it takes the lock, otherwise recovery stalls until the
timeout expires.

Tested-on: QCC2072 hw1.0 PCI WLAN.COL.1.0.c2-00277-QCACOLSWPL_V1_TO_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/core.c |  15 ++
 drivers/net/wireless/ath/ath12k/core.h |  20 ++
 drivers/net/wireless/ath/ath12k/mac.c  | 251 +++++++++++++++++++++++--
 drivers/net/wireless/ath/ath12k/wmi.c  |   9 +-
 drivers/net/wireless/ath/ath12k/wmi.h  |   1 +
 5 files changed, 281 insertions(+), 15 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 65cc8ba2342c..364b37a0242e 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1586,6 +1586,19 @@ void ath12k_core_halt(struct ath12k *ar)
 	idr_init(&ar->txmgmt_idr);
 }
 
+static void ath12k_core_abort_mlo_link_set_active(struct ath12k_base *ab)
+{
+	struct ath12k_mlo_link_set_active_req *req;
+
+	rcu_read_lock();
+	req = rcu_dereference(ab->mlo_link_set_active_req);
+	if (req) {
+		req->status = -ESHUTDOWN;
+		complete(&req->done);
+	}
+	rcu_read_unlock();
+}
+
 static void ath12k_core_pre_reconfigure_recovery(struct ath12k_base *ab)
 {
 	struct ath12k_hw_group *ag = ab->ag;
@@ -1600,6 +1613,8 @@ static void ath12k_core_pre_reconfigure_recovery(struct ath12k_base *ab)
 	if (ab->is_reset)
 		set_bit(ATH12K_FLAG_CRASH_FLUSH, &ab->dev_flags);
 
+	ath12k_core_abort_mlo_link_set_active(ab);
+
 	for (i = 0; i < ag->num_hw; i++) {
 		ah = ath12k_ag_to_ah(ag, i);
 		if (!ah || ah->state == ATH12K_HW_STATE_OFF ||
diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index af12a0ba36da..1897851567a3 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -402,6 +402,12 @@ struct ath12k_vif {
 	struct ath12k_link_vif deflink;
 	struct ath12k_link_vif __rcu *link[ATH12K_NUM_MAX_LINKS];
 	struct ath12k_vif_cache *cache[IEEE80211_MLD_MAX_NUM_LINKS];
+	/*
+	 * Last active/inactive link state programmed to firmware via
+	 * WMI_MLO_LINK_SET_ACTIVE. Zero means unknown: forces a resend.
+	 */
+	u16 fw_active_links;
+	u16 fw_inactive_links;
 	/* indicates bitmap of link vif created in FW */
 	u32 links_map;
 	/* Must be last - ends in a flexible-array member.
@@ -811,6 +817,12 @@ struct ath12k {
 	} incumbent_signal_interference;
 };
 
+struct ath12k_mlo_link_set_active_req {
+	struct completion done;
+	int status;
+	struct rcu_head rcu_head;
+};
+
 struct ath12k_hw {
 	struct ieee80211_hw *hw;
 	struct device *dev;
@@ -1172,6 +1184,14 @@ struct ath12k_base {
 #endif /* CONFIG_ACPI */
 
 	struct ath12k_hw_group *ag;
+
+	/*
+	 * Set-active request in flight to this device, NULL when idle. Freed
+	 * via kfree_rcu(). The links of an MLO STA can be on several devices,
+	 * and each device is programmed separately, so at most one request is
+	 * outstanding per device.
+	 */
+	struct ath12k_mlo_link_set_active_req __rcu *mlo_link_set_active_req;
 	struct ath12k_wsi_info wsi_info;
 	enum ath12k_qmi_firmware_mode fw_mode;
 	struct ath12k_ftm_event_obj ftm_event_obj;
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 9dc80e824f9f..f8d4f24da3c2 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -7813,6 +7813,8 @@ static int ath12k_mac_mlo_sta_update_link_active(struct ath12k_base *ab,
 	u8 num_mlo_vdev = 0;
 	u8 link_id;
 
+	lockdep_assert_wiphy(hw->wiphy);
+
 	for_each_set_bit(link_id, &links, IEEE80211_MLD_MAX_NUM_LINKS) {
 		arvif = wiphy_dereference(hw->wiphy, ahvif->link[link_id]);
 		/* make sure vdev is created on this device */
@@ -8143,6 +8145,14 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 
 	if (ieee80211_vif_is_mld(vif) && vif->type == NL80211_IFTYPE_STATION &&
 	    old_state == IEEE80211_STA_ASSOC && new_state == IEEE80211_STA_AUTHORIZED) {
+		/*
+		 * The cached active link state is only updated while AUTHORIZED,
+		 * so reset it on each ASSOC -> AUTHORIZED. The next active-link
+		 * sync then sends the state to firmware.
+		 */
+		ahvif->fw_active_links = 0;
+		ahvif->fw_inactive_links = 0;
+
 		for_each_ar(ah, ar, i) {
 			ab = ar->ab;
 			if (prev_ab == ab)
@@ -8406,6 +8416,204 @@ static struct ath12k_link_sta *ath12k_mac_alloc_assign_link_sta(struct ath12k_hw
 	return arsta;
 }
 
+static struct ieee80211_chanctx_conf *
+ath12k_mac_link_chanctx(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
+			u8 link_id)
+{
+	struct ieee80211_bss_conf *link_conf;
+
+	link_conf = wiphy_dereference(hw->wiphy, vif->link_conf[link_id]);
+	if (!link_conf)
+		return NULL;
+
+	return wiphy_dereference(hw->wiphy, link_conf->chanctx_conf);
+}
+
+struct ath12k_mlo_dev_links {
+	u8 active_vdev[IEEE80211_MLD_MAX_NUM_LINKS];
+	u8 inactive_vdev[IEEE80211_MLD_MAX_NUM_LINKS];
+	u32 active_freq[IEEE80211_MLD_MAX_NUM_LINKS];
+	unsigned int num_active;
+	unsigned int num_inactive;
+};
+
+static u16 ath12k_mac_mlo_vif_active_links(struct ieee80211_hw *hw,
+					   struct ieee80211_vif *vif,
+					   unsigned long links)
+{
+	u16 active = 0;
+	u8 link_id;
+
+	for_each_set_bit(link_id, &links, IEEE80211_MLD_MAX_NUM_LINKS) {
+		if (ath12k_mac_link_chanctx(hw, vif, link_id))
+			active |= BIT(link_id);
+	}
+
+	return active;
+}
+
+static void ath12k_mac_mlo_sta_collect_dev_links(struct ieee80211_hw *hw,
+						 struct ath12k_vif *ahvif,
+						 struct ath12k_base *ab,
+						 unsigned long links,
+						 struct ath12k_mlo_dev_links *dl)
+{
+	struct ieee80211_chanctx_conf *conf;
+	struct ath12k_link_vif *arvif;
+	u8 link_id;
+
+	dl->num_active = 0;
+	dl->num_inactive = 0;
+
+	for_each_set_bit(link_id, &links, IEEE80211_MLD_MAX_NUM_LINKS) {
+		arvif = wiphy_dereference(hw->wiphy, ahvif->link[link_id]);
+		if (!arvif || !arvif->is_created || arvif->ar->ab != ab)
+			continue;
+
+		conf = ath12k_mac_link_chanctx(hw, ahvif->vif, link_id);
+		if (!conf) {
+			dl->inactive_vdev[dl->num_inactive++] = arvif->vdev_id;
+			continue;
+		}
+
+		dl->active_freq[dl->num_active] = conf->def.chan->center_freq;
+		dl->active_vdev[dl->num_active++] = arvif->vdev_id;
+	}
+}
+
+static bool ath12k_mac_mlo_dev_same_mac(struct ath12k_base *ab,
+					const struct ath12k_mlo_dev_links *dl)
+{
+	return dl->num_active == 2 &&
+	       ath12k_mac_freqs_on_same_mac(ab, dl->active_freq[0],
+					    dl->active_freq[1]);
+}
+
+static int ath12k_mac_mlo_sta_send_inactive_link_num(struct ath12k_base *ab,
+						     struct ath12k_mlo_dev_links *dl)
+{
+	return ath12k_mac_mlo_sta_set_link_active(ab,
+						  WMI_MLO_LINK_FORCE_REASON_NEW_CONNECT,
+						  WMI_MLO_LINK_FORCE_MODE_INACTIVE_LINK_NUM,
+						  NULL, dl->active_vdev, dl->num_active,
+						  NULL, 0);
+}
+
+static int ath12k_mac_mlo_sta_send_set_active(struct ath12k_base *ab,
+					      struct ieee80211_vif *vif,
+					      struct ath12k_mlo_dev_links *dl)
+{
+	struct ath12k_mlo_link_set_active_req *req;
+	enum wmi_mlo_link_force_mode mode;
+	int ret;
+
+	req = kzalloc_obj(*req);
+	if (!req)
+		return -ENOMEM;
+
+	init_completion(&req->done);
+	rcu_assign_pointer(ab->mlo_link_set_active_req, req);
+
+	mode = dl->num_inactive ? WMI_MLO_LINK_FORCE_MODE_ACTIVE_INACTIVE :
+				  WMI_MLO_LINK_FORCE_MODE_ACTIVE;
+
+	ret = ath12k_mac_mlo_sta_set_link_active(ab,
+						 WMI_MLO_LINK_FORCE_REASON_NEW_CONNECT,
+						 mode, vif->cfg.ap_addr,
+						 dl->active_vdev, dl->num_active,
+						 dl->inactive_vdev, dl->num_inactive);
+
+	if (!ret && !wait_for_completion_timeout(&req->done,
+						 ATH12K_MLO_LINK_SET_ACTIVE_TIMEOUT_HZ)) {
+		ath12k_warn(ab, "timeout waiting for mlo set active links resp\n");
+		ret = -ETIMEDOUT;
+	}
+
+	if (!ret && req->status)
+		ret = -EIO;
+
+	rcu_assign_pointer(ab->mlo_link_set_active_req, NULL);
+	kfree_rcu(req, rcu_head);
+
+	return ret;
+}
+
+static int ath12k_mac_mlo_sta_sync_active_links(struct ath12k_hw *ah,
+						struct ath12k_vif *ahvif,
+						struct ath12k_sta *ahsta,
+						struct ieee80211_sta *sta)
+{
+	struct ath12k_base *ab, *prev_ab = NULL;
+	struct ieee80211_hw *hw = ah->hw;
+	struct ath12k_mlo_dev_links dl;
+	unsigned long links;
+	u16 active, inactive;
+	struct ath12k *ar;
+	int ret;
+	int i;
+
+	lockdep_assert_wiphy(hw->wiphy);
+
+	links = ahsta->links_map & ahvif->links_map & ahvif->vif->valid_links;
+
+	/*
+	 * A link holding a channel context is active. The links of an MLO STA
+	 * can be on different devices, so the active set is derived over all
+	 * links and each device is then programmed with the links it holds.
+	 */
+	active = ath12k_mac_mlo_vif_active_links(hw, ahvif->vif, links);
+	inactive = links & ~active;
+
+	if (!active) {
+		ath12k_hw_warn(ah, "no active link for sta %pM\n", sta->addr);
+		return -EINVAL;
+	}
+
+	if (active == ahvif->fw_active_links &&
+	    inactive == ahvif->fw_inactive_links)
+		return 0;
+
+	for_each_ar(ah, ar, i) {
+		ab = ar->ab;
+		if (ab == prev_ab)
+			continue;
+		prev_ab = ab;
+
+		ath12k_mac_mlo_sta_collect_dev_links(hw, ahvif, ab, links, &dl);
+
+		if (!dl.num_active && dl.num_inactive) {
+			ath12k_info(ab,
+				    "cannot deactivate all STA links on a device\n");
+			return 0;
+		}
+	}
+
+	prev_ab = NULL;
+	for_each_ar(ah, ar, i) {
+		ab = ar->ab;
+		if (ab == prev_ab)
+			continue;
+		prev_ab = ab;
+
+		ath12k_mac_mlo_sta_collect_dev_links(hw, ahvif, ab, links, &dl);
+
+		if (!dl.num_active && !dl.num_inactive)
+			continue;
+
+		if (ath12k_mac_mlo_dev_same_mac(ab, &dl))
+			ret = ath12k_mac_mlo_sta_send_inactive_link_num(ab, &dl);
+		else
+			ret = ath12k_mac_mlo_sta_send_set_active(ab, ahvif->vif, &dl);
+		if (ret)
+			return ret;
+	}
+
+	ahvif->fw_active_links = active;
+	ahvif->fw_inactive_links = inactive;
+
+	return 0;
+}
+
 int ath12k_mac_op_change_sta_links(struct ieee80211_hw *hw,
 				   struct ieee80211_vif *vif,
 				   struct ieee80211_sta *sta,
@@ -8413,26 +8621,22 @@ int ath12k_mac_op_change_sta_links(struct ieee80211_hw *hw,
 {
 	struct ath12k_vif *ahvif = ath12k_vif_to_ahvif(vif);
 	struct ath12k_sta *ahsta = ath12k_sta_to_ahsta(sta);
+	unsigned long to_create, to_remove;
 	struct ath12k_hw *ah = hw->priv;
 	struct ath12k_link_vif *arvif;
 	struct ath12k_link_sta *arsta;
-	unsigned long valid_links;
 	struct ath12k *ar;
+	int ret = 0;
 	u8 link_id;
-	int ret;
 
 	lockdep_assert_wiphy(hw->wiphy);
 
+	to_create = sta->valid_links & ~ahsta->links_map;
+	to_remove = ahsta->links_map & ~sta->valid_links;
+
 	if (!sta->valid_links)
 		return -EINVAL;
 
-	/* Firmware does not support removal of one of link stas. All sta
-	 * would be removed during ML STA delete in sta_state(), hence link
-	 * sta removal is not handled here.
-	 */
-	if (new_links < old_links)
-		return 0;
-
 	if (!ahsta->ml_ready) {
 		ath12k_hw_warn(ah, "unable to add link for ml sta %pM", sta->addr);
 		return -EINVAL;
@@ -8442,11 +8646,17 @@ int ath12k_mac_op_change_sta_links(struct ieee80211_hw *hw,
 	if (WARN_ON(ahsta->links_map == 0))
 		return -EINVAL;
 
-	valid_links = new_links;
-	for_each_set_bit(link_id, &valid_links, IEEE80211_MLD_MAX_NUM_LINKS) {
-		if (ahsta->links_map & BIT(link_id))
-			continue;
+	/*
+	 * Firmware does not support removal of one of link stas. All sta
+	 * would be removed during ML STA delete in sta_state(), hence link
+	 * sta removal is not handled here.
+	 */
+	if (to_remove)
+		ath12k_generic_dbg(ATH12K_DBG_MAC,
+				   "ignoring link sta removal 0x%lx for %pM\n",
+				   to_remove, sta->addr);
 
+	for_each_set_bit(link_id, &to_create, IEEE80211_MLD_MAX_NUM_LINKS) {
 		arvif = wiphy_dereference(hw->wiphy, ahvif->link[link_id]);
 		if (!arvif || !arvif->is_created)
 			continue;
@@ -8468,7 +8678,20 @@ int ath12k_mac_op_change_sta_links(struct ieee80211_hw *hw,
 		}
 	}
 
-	return 0;
+	/*
+	 * Active-links are only meaningful once the sta is authorized. Before
+	 * that, the connect path in sta_state() programs firmware.
+	 */
+	if (sta->mlo && vif->type == NL80211_IFTYPE_STATION &&
+	    ahsta->state == IEEE80211_STA_AUTHORIZED) {
+		ret = ath12k_mac_mlo_sta_sync_active_links(ah, ahvif, ahsta, sta);
+		if (ret)
+			ath12k_hw_warn(ah,
+				       "failed to sync mlo active links for sta %pM: %d\n",
+				       sta->addr, ret);
+	}
+
+	return ret;
 }
 EXPORT_SYMBOL(ath12k_mac_op_change_sta_links);
 
diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index 79b58a4fa0b9..9c57af221b2a 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -10059,6 +10059,7 @@ static void ath12k_wmi_event_mlo_link_set_active(struct ath12k_base *ab,
 						 struct sk_buff *skb)
 {
 	const struct wmi_mlo_link_set_active_resp_event *ev;
+	struct ath12k_mlo_link_set_active_req *req;
 	u32 status, use_ieee;
 	const void **tb;
 	int ret;
@@ -10083,7 +10084,13 @@ static void ath12k_wmi_event_mlo_link_set_active(struct ath12k_base *ab,
 		   "mlo link set active resp status %u use_ieee 0x%x\n",
 		   status, use_ieee);
 
-	/* Response delivery to waiters will be wired up in a subsequent patch */
+	rcu_read_lock();
+	req = rcu_dereference(ab->mlo_link_set_active_req);
+	if (req) {
+		req->status = status;
+		complete(&req->done);
+	}
+	rcu_read_unlock();
 }
 
 static void ath12k_wmi_event_mlo_setup_complete(struct ath12k_base *ab,
diff --git a/drivers/net/wireless/ath/ath12k/wmi.h b/drivers/net/wireless/ath/ath12k/wmi.h
index d431d595da8b..81d1b5fb05a5 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.h
+++ b/drivers/net/wireless/ath/ath12k/wmi.h
@@ -3104,6 +3104,7 @@ struct ath12k_wmi_ssid_params {
 } __packed;
 
 #define ATH12K_VDEV_SETUP_TIMEOUT_HZ (5 * HZ)
+#define ATH12K_MLO_LINK_SET_ACTIVE_TIMEOUT_HZ (5 * HZ)
 
 enum wmi_vdev_mbssid_flags {
 	WMI_VDEV_MBSSID_FLAGS_NON_MBSSID_AP	= BIT(0),
-- 
2.34.1

