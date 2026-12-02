Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198343;
	b=B/WqIUGzhOvEx9AulNUeykeicXYAFulRd6dNIRlLt4uwcrCCn3XM/Q2D49Lu3EPNejqa
	 l8IaFAqbfFbPk0UFJsxQ+NNbjMau0EK+tVEgO62StzHgHxPCxfuvM52s2yX0FTK5jf5eN
	 ACSPRpzVgEJJgAkOrOc0ACmiwwbmPOzpCQclBYqyII2d4Ml8xDOIHF9XfM0gGYJ4zBtRc
	 oN08gfjkH5haxWFCNN2AqCfnQyS1D55jW8SrXaSQxv8K9aTuq2s012cEntyDBTtV2Hvo0
	 T4hEfT8XCn8xC4hlyvgv3SCw/9SjWKOfyO9UQ1LRAVEVXBHpzO/MWaJbROuvvY3q0Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198343;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bZa0CiG9gTr0wJAy14yef9q2+qqh3/NRE/JOfgYCcK8=;
	b=4T8sBtubMyv56162OG3hkVvTj3K30iGAwYM6a+AcSM8cKicei3w23Dq0agsgQVOj/JZH
	 FLmPtdr0GMqU8M7Bx1G1jFxt1YPTWfU2Js+lHMpJpiel8Lp6r4OCy77H5qmgnLDs5hIjK
	 jtEXwPZejeis/HEWMFIa85QGX8M2t0vHtUEgecguUEsSporduIYGY4w8cN/3O1ic3LfLq
	 l3VV1dp6uGsL3aNnqu+9+7QNMusyrOsDWEaXX34xVLcf0n1+Lfc6wDZIrmNe5270aO+Zf
	 tk7kII4FMSbpTJl9TvK2JUN4n8CgtAZN1UcgXon9EprqWPRPlOX3cBGKeO2ZyIuPsUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EyotP73A;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hf74pgEd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84410606A325
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 07:59:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84410606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EyotP73A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hf74pgEd
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pJK1672436
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 07:59:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=bZa0CiG9gTr0wJAy14yef9q2+qqh3/NRE/J
	OfgYCcK8=; b=EyotP73AlI4WBrKE9hZ9QmGmTuXzh4zYIVcFozOtz43KTBH51l7
	5Sd7IhpHlYmLUbTV8wNfmVa8P7NFRKmcgO0fSI+pafl2RY0Qtne363Qox8Ttg276
	m7fpS3VbeoeRUXMuZI5LFlElRuNtG36xPMK+Jm9N76sXvWmoDFWRom5udrlp4/fa
	av/VR2bRm3RglghBtObvk2bPaG1IWk4h3vOD+r21VurSW3m8El8qxKqpu08WSjLt
	68PRjHFEeXIInC87ELUiqdceaCz+GFNlrWHfI546Pz2+9Jgh2MlEBK1ptKPgmzZk
	bqcRvDZVSWo8NvQNBCTK3bMmQhoLbjiki1w==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm2ehc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 07:59:01 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b69b8c6dd5so12679929b3a.3
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 23:59:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796198340; x=1796803140; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bZa0CiG9gTr0wJAy14yef9q2+qqh3/NRE/JOfgYCcK8=;
        b=Hf74pgEd5WsYW1FhJm1SS+M1ZqFeU+6D8FKGdfi0irUnsxYGYPHT5M51nk/cktXBfw
         VXNNfgVWq8V8QEK4psgXeVGWFwh5QmGXvMQ5GMih2benlKpnjXkQes+DALyPUvm0NVDA
         JshpUunxNKVt8dxATfyesFkV62qo3pbYC+djalgFRRcVL893lAZT3W7VYQWqjdP33aq0
         oD0XfRR3yCM7aJuZAPCFWSPGdWB9/WgMBbi+eHRfFZH6f4nBorexrCbBPfjS1KoGtMIU
         ivGbsZBYuG+dImrsAtVY1h1XEJNq8IADjaRNHLpyipHI4UzAQlQgRCtW/qrnqgBlbPw4
         zLCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198340; x=1796803140;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bZa0CiG9gTr0wJAy14yef9q2+qqh3/NRE/JOfgYCcK8=;
        b=TR9BO4OB3ChCAppGB8Invt1a2TwTbbvzvajTYCCRh9KAY3itgPTfYhgVhYwiX7ML+3
         Ltn0My6J8tb62w0fKMZUx/HQorbM2E//cp7CCDoFGw0XYOseC1s9dUX+f/QxcKiOYJaU
         JA7o9nLHGcO/HM88I7bp6yRj0BiBooc7poP2XRriq92yXiLh0Ht3danR+mh6BuWKT5Cn
         Kh1Is2nqcLO1nfPgdgrbIgVG9Xi9rn3axOyImItsbIW+YRjnZ5AB48s338JSJbI3L2fs
         xLdkkxo+IR9kZWAQT6AD7Z9+w+LEYX3KgNwxrWnkHSzWu06utlKxM3NsrReTHBD54q9H
         y13A==
X-Forwarded-Encrypted: i=1; AL+hErH+xuAYKEbWhu6Ifzkzl2L2IgkVqkMXKcG0xN/m0iv8RJTh26Op7fAXEM9LOuGa50IsjfYx0a/52Uvgigu9KQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9b/gPlyLn5wdwi99z+KruLUFRQYSy/ZWRsqeAZGmmBeg6F34nv
	oOduzTJjsviF/DKDH0UL5dwm4drVPxGaXAVAzc1f8zrXCKKP0RMNuyuKoeSQiNZYMjbrtMt/02+
	hNVE4R9FT/v7p9ItYvD0vIYZGFkfvtnrQvUDl/h8ZVyKy4XZCIpasHtPGL2Z8fCCqERkqH7SJqK
	7ArQnh
X-Gm-Gg: AZFdTZfEE6JXPJ6G0PiAOEfQQBQa4S2ELTCL8A+GOw36y20XdW8f7CKnjIH0aH5jHxM
	eIcBElyyxNWCMC5B892k3cikrHgalnS7MTKusKdZBGku8gNNb99aAxfX12aMlFkpXG8+7xiHbxY
	n4qxEkfF44bmvinFpjiZLQW3z0BGbpyPyHLFFK5spv9rQ+TPnT5n5rafAwmOZKwaZ4OlVAFZPKr
	qVNleI687L1ixLeoe+YDUTkjPDH4g4LgnrNqh0SLTQIHeet5MSTZGE7IxyHi792zPsl6eFq3xc9
	3B3rT2oUDhJ3Au3FuPEnR3qgGGUFCtYQF96cYTZ3PtyoSDD8q2PobusxVX+PCzyCd9qu7kYyna6
	qBu9kAWrHpTFWRBJTOO0KpY0nPs6r+F9yO+0JI3OgxYFw11wOiXjUO0wiT9/wTfmbiQ/skVwlNV
	2Y1gXT/IOktiq1IPQ7fLJhojg3K4pPO9U=
X-Received: by 2002:a05:6a21:170f:b0:3e2:5624:6938 with SMTP id adf61e73a8af0-4014c34f664mr45038142637.42.1796198340071;
        Tue, 01 Dec 2026 23:59:00 -0800 (PST)
X-Received: by 2002:a05:6a21:170f:b0:3e2:5624:6938 with SMTP id adf61e73a8af0-4014c34f664mr45038126637.42.1796198339606;
        Tue, 01 Dec 2026 23:58:59 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde9bb05981sm15810382a12.26.2026.12.01.23.58.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:58:59 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v3 0/7] wifi: ath12k: fix MLO active-links handling
Date: Wed,  2 Dec 2026 15:58:47 +0800
Message-Id: <20261202075854.709417-1-miaoqing.pan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfX5vjvqS+5NPbq
 pq1Tgoh24bf3GJ8wIMw1qXM5H4cZfe9xBos8LQGrkl5dXQ0bRQqoUdfbnLMWy3IgtjuoGaVo0WO
 EbE+Vc828sjGI0zVNxVueHALcrNlg34=
X-Proofpoint-ORIG-GUID: NhxiOi6DexVFoPNmSofxlZ3m1nvFsTpi
X-Proofpoint-GUID: NhxiOi6DexVFoPNmSofxlZ3m1nvFsTpi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfX5/U/3pj9/tUo
 L7tqdFt+i11dv8HdZ+IPonwb7Ntk7v7N61IRPFfjweRViuCUf2z7Lvybo2lAJS9fot7tLEJe4AA
 h4hCzQo6r2f9wo9HMH+RToyE/lolc4GLWr6/wATGHlZpcxy/BIWy6ZClxlbmmCwJGcuCxSMkxUu
 UBbPTLwCPbdxNAihyaCaS9K3QT10Zd/Cyn2oa/lr64YchSzWD0rI9XNJUxQ/7V9K+RBMiEGM6jM
 xorfp3mYeNuCidsSUUgjqEs/TewcwJv1ipXsvsL7n874KTJkMteR+1vMc7gfl1LRaDdVNFE3DKS
 Ja6lIprHsLeXNj4VLkkO4n4Krew83980cIDn0y3XxHvu033UCwATrvVjtgnifkdEoD552K2DFCG
 vmd7XxuOG08kOy8kgKfG19PapDKj/SK5rxjTpMx/ANE/ijcGyoT4XB1sH2Vjw79HyWDBwq1Y0gy
 ZpIY7k6IjVuj633kqRQ==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0fcfc5 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=5UYtzITceXm5FbEoGMEA:9
 a=e532BspN-N3sN62R:21 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020031

mac80211 calls drv_change_vif_links() and drv_change_sta_links() for
both valid-links and active-links changes. ath12k does not distinguish
between the two, causing WARN_ON/incorrect teardown in change_vif_links(),
inconsistent vdev state in the chanctx callbacks, and silent
firmware miss in change_sta_links().

This series derives link object lifetime from vif->valid_links and
sta->valid_links, which mac80211 updates before calling the driver,
instead of from the active-links sets. A STA link vdev keeps running when
its link is deactivated. A STA also keeps the link vif of a link removed
by ML reconfiguration until disconnect, as firmware does not support
deleting the vdev of a single link while the ML association is up. The
active/inactive link state is programmed to firmware with
WMI_MLO_LINK_SET_ACTIVE_CMDID, sent to each device that holds vdevs of
the STA, and only when it differs from the state last programmed.

Patch 1 adds WMI infrastructure: the response event struct,
WMI_TAG_MLO_LINK_SET_ACTIVE_RESP_EVENT tag, and the event handler
registered in ath12k_wmi_op_rx(). The handler only parses and logs
the event at this point; delivery to the waiter is wired up in patch 7.

Patch 2 sets CTRL_F_OVERWRITE_FORCE_ACTIVE_BITMAP and
CTRL_F_OVERWRITE_FORCE_INACTIVE_BITMAP for FORCE_ACTIVE_INACTIVE, so that
firmware replaces the force bitmaps instead of accumulating them. It also
copies the AP MLD address into the command, and fixes the
CRTL_F_DYNC_FORCE_LINK_NUM typo.

Patch 3 fixes ath12k_mac_op_change_vif_links() so that link vif lifetime
follows vif->valid_links. A link that is only deactivated keeps its link
vif. For a STA, a link removed from valid_links keeps its link vif as
well: ML reconfiguration deactivates the link first, so the removal is
not reported to the driver. A disconnect (valid_links == 0) removes all
remaining link vifs. Links that are not in vif->valid_links have no
bss_conf and are skipped in the change_chanctx iterators.

Patch 4 makes ath12k_mac_get_vif_up() skip links without a channel
context. A deactivated link keeps its vdev up in firmware but has
released its channel context, so it must not be used to derive the
target pdev. The WARN_ON() in ath12k_mac_get_target_pdev_id_from_vif()
is kept.

Patch 5 stops clearing is_started for a STA vdev in
unassign_vif_chanctx(). The vdev is not stopped there, so the flag now
keeps matching the firmware state. assign_vif_chanctx() then compares the
new channel with started_chandef: if it is unchanged nothing is done.
Otherwise the vdev is restarted on the new channel, or stopped and started
if it is not up. Station removal clears is_started once the STA vdev has
been stopped, so that a reconnect on targets with vdev_start_delay starts
the vdev again.

Patch 6 fixes the bounds checks in ath12k_mac_mlo_sta_set_link_active().
The vdev_bitmap and inactive_vdev_bitmap arrays are sized by
WMI_MLO_VDEV_BITMAP_SZ, but the checks compared against
WMI_MLO_LINK_NUM_SZ. Both are 2 today, so there is no functional change.
The checks now use the constant of the array they guard.

Patch 7 makes ath12k_mac_op_change_sta_links() create link STAs for
sta->valid_links that are not yet in links_map. Link STA removal is
still left to STA removal, as firmware does not support it. Once the STA
is authorized, a link holding a channel context is active, and a link
with a link STA and link vif but no channel context is inactive. Links
that are no longer in vif->valid_links are left out. The result is
compared with ahvif->fw_active_links and ahvif->fw_inactive_links, and
WMI_MLO_LINK_SET_ACTIVE_CMDID is sent only when it differs. It is sent
to each device that holds vdevs of the STA, with that device's links,
and the driver waits for each device's response, except in the
INACTIVE_LINK_NUM case, which is sent without waiting. Before anything
is sent, all devices are checked. If a device holds some of the STA's
links but none of them is active, firmware cannot deactivate all links
of a device, so the update is skipped without sending any command to
any device, and the cached state is left unchanged. If the device
crashes while a request is pending,
ath12k_core_pre_reconfigure_recovery() releases the waiter before it
takes the wiphy lock.

Patch 7 depends on patches 1, 2, 3 and 5: it needs the response event
from patch 1, the ap_mld_addr argument from patch 2, link vifs that
survive deactivation from patch 3, and a STA link vdev that stays
started across deactivation from patch 5. Patches 1-6 each apply to the
base on their own, and the whole series applies in order.

Changes in v3:
 - Patch 3: for a STA, keep the link vifs of links removed from
   vif->valid_links until disconnect. ML reconfiguration deactivates a
   link before it removes it from valid_links, so the removal is not
   reported through change_vif_links(). v2 removed the stale link vif
   on a later, unrelated active-link change, deleting the vdev of a
   single link while the ML association was up. Also skip links not in
   vif->valid_links in the change_chanctx iterators, and correct the
   commit message: old_links/new_links are the active links also for a
   valid-links change.
 - Patch 7: leave links that are not in vif->valid_links out of
   ath12k_mac_mlo_sta_sync_active_links(). A removed link has no
   channel context and was counted as inactive, which could make the
   sync skip the update.
 - Patches 1, 2, 4-6: no changes, rebased onto the latest ath-next.

Changes in v2:
 - Patch 7: in ath12k_mac_mlo_sta_sync_active_links(), check all devices
   before sending any command. If a device would be left with no active
   link, skip the whole update, log it, and return 0 instead of failing
   with -EOPNOTSUPP. v1 checked each device while sending, so devices
   handled before the failing one had already been programmed, but the
   cached state was not updated.
 - Patches 1-6: no code changes, rebased onto the latest ath-next.

Miaoqing Pan (7):
  wifi: ath12k: add WMI response handling for MLO link set active
    command
  wifi: ath12k: send overwrite flags and AP MLD addr in MLO link set
    active
  wifi: ath12k: fix ath12k_mac_op_change_vif_links() for active-link
    updates
  wifi: ath12k: skip links without channel context in
    ath12k_mac_get_vif_up()
  wifi: ath12k: restart STA link vdev on chanctx assign if channel
    changed
  wifi: ath12k: use WMI_MLO_VDEV_BITMAP_SZ for vdev bitmap bounds check
  wifi: ath12k: handle MLO active link updates

 drivers/net/wireless/ath/ath12k/core.c |  15 +
 drivers/net/wireless/ath/ath12k/core.h |  25 ++
 drivers/net/wireless/ath/ath12k/mac.c  | 362 ++++++++++++++++++++++---
 drivers/net/wireless/ath/ath12k/wmi.c  |  54 +++-
 drivers/net/wireless/ath/ath12k/wmi.h  |  11 +-
 5 files changed, 432 insertions(+), 35 deletions(-)


base-commit: 92adc530e9b0c1f680a3b78326e069b55ccf2029
-- 
2.34.1

