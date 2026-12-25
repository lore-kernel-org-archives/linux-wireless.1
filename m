Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173433;
	b=OVPzytnqoRZej5ccxzOGMv3H5e8vTZJ0mZADQVCRYmL6/iTl6+AZi3bxsjcd49CqbSvc
	 mz2TafvX1Mlsw75q1esf+r1qBMVq1Op4F76Nr0v8Az0XMW5i1sIMsbn4AdxpiDiCdN20e
	 tywvSffGZHRWFmpA4YtDuuSd1yFIJK1H97MPiNja30uqrqG3E5ZePo+XDTOfMEu7zlpV7
	 YuWQJADYW/WT7MA9e14144tdvOlpmkqp2WkJ1xgUYkjrqlrAXcZ9x3SZcatyhR8DmsV26
	 0MELPEbiLHdkIBhGczHUPwGFvk+bBc8ubFnLEqfgpggA9ecV42NgGjqIX56fYzVDhGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173433;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=G2D0imelfjgjj9j6dGNqhUpVYaF4w+Z1EomJr5E/QYo=;
	b=09vzq+bUbHV/Ls2foEFyzMZlfoymoIZikueZrtKRF4WmEGWM2cADCqEPsHFrN5lpB56W
	 wMRD2XEQol/KyqgfhjQVQwcUCtFxnCHUqk/HQhCy3adxxPAtzzo5ifvrRR2bP6njPgk+k
	 3KbTjDIjvvj+7irnu5hgwtYHIc/pufPQMr+q+M2gJU19dEMl205B+1rsxCHZgZKhfcFSC
	 YnoBll5nFXstv3u6z+uwpcOYM0yTtAOGonUcD5kmeuGXZ2Kla+D+kPsDvGie/YD5UQoDv
	 wn2+0wCGYjD8yQXr57qgVCD6SfMiP4LAPfCHgYUpCHB2916FM3XzvCW/mRbfz8kNXtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e0tfrRb0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VSl7TB07;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3106D606A31F
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 04:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3106D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e0tfrRb0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VSl7TB07
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP41IOK2589048
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 04:37:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=G2D0imelfjgjj9j6dGNqhUpVYaF4w+Z1Eom
	Jr5E/QYo=; b=e0tfrRb05/NSD+/tjfpg+BLVQ7S09VLQT1InqKduVZkDCE677CP
	6VHlG1NgFvEsmMr0zMLmt4EHw3ZekyOclUWHpfGAe2P9B/AqWorm8RIByhTFyZd3
	A+JJDiAth5nJfx9yIcPkDjZ08v/QvIlSQD3s6CI4z5UKs80Tegyin+eVxUqFn3h1
	kzDONWuUbAtUeRkeG5NI7eXRi28Jn42t8EZU9e+cBKbCxuv6+Ya1Y8+HqDl5dH/m
	ZHxGTKfSi79w9icrquWxyA3L1Ttxs4vWfEyLOHA12XwHCt4mtYMjAV/5qAd+zoTc
	BkwMB++0XaROKiQOGuFAru3JgTmgkDFvUyQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsbug8mmt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 04:37:11 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb8e8bccdeso2095806a12.0
        for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 20:37:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798173431; x=1798778231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G2D0imelfjgjj9j6dGNqhUpVYaF4w+Z1EomJr5E/QYo=;
        b=VSl7TB07smTd61Wrk+vTbXdxCPGMBegqe4ZnSOE23X8yHUCPNbhc8Ajxqxs85AF+DI
         ADTNugc3J4E7F6NA2XTFpuz5BSJs3vzycL2BeleXMzh1txdHhIItsgBNgtnbXrOtAOeU
         vGfJKy+y6meSPzKpILUOIRMW7X9Vj9WH4tRanpcTLzB08488PItFPgW8BXMKb0XpgOO4
         R5f5VrPFaVOJ9VyWwJbVCsIIBbBY0qz+UIq2ikBeGQ446F3uZ4qw3zuAKUytg8K0MaXf
         pcOsU8nZ8fXT3S9/+4iyVpBf0F+EpqHLhV+pNOnRB2+ipl58HPYSx0Q47j23Vk5hjxz+
         MISA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173431; x=1798778231;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G2D0imelfjgjj9j6dGNqhUpVYaF4w+Z1EomJr5E/QYo=;
        b=Ab3+2ZM2E0Txvr+NAPl9XF7I01+bAOE1wdT0qbZtApNXibseRZH7bAKT1FGG7l6Qk+
         oNv1KtClOCz7M3bDhSRIqU7RCErKISpBGzP3RfgwRPtgJbIrIARFAp47Xd7qfnJNcoK/
         hNkNWJYF5WDpuFBAz5FuUoA5rm1v2gHz7qOQibIzTaJWLAb4f9ccTWWH1e668IEx6nNJ
         NZoCK5vM1GweMCCCQbyW+6i+xSovTNRwNgQWaDQSVaK6oQRoaHhBBngQIze3FQAi4ZJb
         AVz2fvyoNxrbMuLKlKun+o8SFmIAoHzn7vBBGs355N+Bll+/1F90GsNbOiWdRPiK6A7j
         VJlQ==
X-Forwarded-Encrypted: i=1; AL+hErFLjV/c0EyQoRcIpu230VcVzdjYhRsIEcQuz2nGjBAGp+2HjeIduf5ESGQQjT6guN3WoL08Qq0UJplF3/8LMA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGB7FEQM3k+sV6dNkW1DZgFBZIA0hUuQ9wTb3K5K+WhbengwL4h
	vOf5jTEb2ENinCEoR01JTKcue7KTNkFTqBYSsa5Ab7ivHcWeDa0cssSKh0dLT7eqdlxl4VEOYfK
	RPR9VEYP6cNsf5ApC3lhxXzSmDyaEEn2BwSrrG0rcz39fBmVhRR+aixluH5R7wcMnoKhfwg==
X-Gm-Gg: AZFdTZdR7YC/LSbx0mIvL+tM6w7ewOoMPs973gVFxDz+IOOG74W8sH/ENBuJMOB66sU
	L3YHUHrVG6440R1ZZl3AAzL+Is8ctr0ObHufShhmDYLFFOnwi1xva+CElevkVvvu+iYo+/9zCNh
	/iFZ+2CnpZ1gfAqQV/sjTH1ZaF5qHI/BXdgFW0LSOexgBpC8ZrpxoBWjIbOZeZrqc2K/+THbu1z
	V+aMc/d8H0vcFjjvVpPwPoXJrMqHErmTDzXCYTWZ/9ebiQwvDHqsvh/ihspyy7r+yM94ljNn7gp
	wD+6pFJoChJBu8lVPfuKcoGiS+B9j2OOhIlXBlkfj6NErUX+e0oci6h9qsDb8mrobJMNx1FHBXS
	9VYfup6tXgiAKhbE/YaM2XwREBgvhvJ2z04m3oLgaHckppA+q3rjIIJaeGH0u+lnjJVHFidoC+c
	t6w0YxmGsdIFnybgtgBuIYYzyVb7RYXzui4pe1LM89Aw==
X-Received: by 2002:a05:6a21:32a0:b0:42f:cdd0:a000 with SMTP id adf61e73a8af0-430dc83fc61mr11059159637.19.1798173430724;
        Thu, 24 Dec 2026 20:37:10 -0800 (PST)
X-Received: by 2002:a05:6a21:32a0:b0:42f:cdd0:a000 with SMTP id adf61e73a8af0-430dc83fc61mr11059141637.19.1798173430177;
        Thu, 24 Dec 2026 20:37:10 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce457d9a571sm4382275a12.24.2026.12.24.20.37.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 20:37:09 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v4 0/7] wifi: ath12k: fix MLO active-links handling
Date: Fri, 25 Dec 2026 12:36:57 +0800
Message-Id: <20261225043704.3915154-1-miaoqing.pan@oss.qualcomm.com>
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
X-Proofpoint-GUID: 6Bqaps7c0Swt4pLoNWDcgROm_-GmNr-x
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfXymoTEjutb2Ca
 P/4knaFI72z7KRcFzWeTaBlQoWjHm/vcRKKyR88od3tW3mhQQPwNWrd7f6RIlrUBomkBRwGN//u
 aA3RQLj/YVqIerz8ibOcGL0ae2tak1lcCYo746aWYYjSHqR6UcymTdEAuFmHV09hltrL3i9Vl8u
 i8AyGVuWtuI0NUxB98vdVdwNZ1HJiB4iSZTFlJYBPQQphQ3KZDK0ZJ3K07lxcmqRKyrPjI7JBKv
 fVLxpQzePqWvQ61Xv5ojOjkRkKFlV+mTl/BBlaQK51hQ4x1y9d6FF6EBaw1LqwMqlzsVbRZ581r
 wup6ajGhjicQttSb4vjyIaw6/h0KlnwfgkpsjT55pNbtusk9vDd+NE0EnYSD0FvoAQ3QSkexNAd
 MfNKSelxbaFNIXMereEhzIz5LJCKiI8kN1e+GEMGQh55Pcg5HcW5j49U8brt+3qqRBSnizoAs8P
 OYWB2NMgpJo+2MNPcQw==
X-Authority-Analysis: v=2.4 cv=Yq+a1IYX c=1 sm=1 tr=0 ts=6b2df2f7 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=fkgzQuIk9O01Wrf_ePYA:9
 a=e532BspN-N3sN62R:21 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfXxzXozG89y3Ph
 vu4AnQiEmYgxJErHeASl6xVrqi0RubIra1SrrWoM6crq35sOFID65eNoZISsakRme+8boQz2QJs
 N1Ak1w/5Kee8NkV/DACrnq2gBFzOD9I=
X-Proofpoint-ORIG-GUID: 6Bqaps7c0Swt4pLoNWDcgROm_-GmNr-x
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 clxscore=1015 priorityscore=1501 impostorscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250018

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

Changes in v4:
 - Patch 5: rebased onto the latest ath-next, resolving a conflict with
   "wifi: ath12k: don't count a vdev restart as a started vdev". That
   commit makes ath12k_mac_vdev_start_restart() skip num_started_vdevs++
   on a restart, so the context of the is_started change was adjusted.
   No functional change.
 - Patch 7: rebased onto the latest ath-next, resolving a conflict with
   "wifi: ath12k: Introduce ml_ready flag for ML peer ID registration
   tracking". ath12k_mac_op_change_sta_links() now checks
   !ahsta->ml_ready instead of ahsta->ml_peer_id ==
   ATH12K_MLO_PEER_ID_INVALID. No functional change.
 - Patches 1-4, 6: no changes, rebased onto the latest ath-next.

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


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.34.1

