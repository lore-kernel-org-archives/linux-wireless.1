Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240777;
	b=h7dvAOjmNX8HmXCkKMM5Fppt+BXjyMlKq1Zd5cw8vmRSRdaiAHuS6PYwInTWukPsqgbE
	 6h7hBG8Yuh5qlkJtHcDwV9LGGYKCyT00w31HemidtcKucBkYpgO/WW8dvbddAooU2Kw7T
	 sCfBmFQ+bblzxmqIX2YzB6lddHtrvP6/bLN0UeIZ/p1KUPqDh3rDZ+iyJWfcbVd8PW4Hd
	 FXaU/81mYwhi+m34iw/u+7vURf94RTmH5+97TOU2/HEpF5C9/hZS9ph3d4IDazBf9l1cT
	 vp+tx+BnDrcoZJj0skunHLkKyklPqDr0A0OYRb07+5Ff4ziRgqBds1jNO11jQw3NtEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240777;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=g3GSqJ8CZLBahhBwUI9HVCBEC34l6Gw0YVRZz3jYyJg=;
	b=YuSRVDWpEJStW1imI+mI2m+iKxyAdlaCFA/UbhBS5oCqjJnbIlmRcn0N0v3hzWuCh64k
	 BmHVzE3XUMgqSDJ9x5PKpsU2R4PnGJVKrRlZCetrpyR20zzK2UmRRGvSHoM7jyTgT5fLY
	 ntbHy1nuKrbxC5VpT7RU1e2yF6AVO6g6UKSt6yXOD0Tl0vljUxScdIhy04reA9nTorCLk
	 Q3BhYIFEyeQF8gDx5rTTTOcLB73ife0/fgbnO2OL4OGb8Lxirp4Y6pcKlbsXKlab+6/KH
	 YuXFalbY+ZJ+biP4szfyv9NHkyu55yUnmz2evKOdLANTs0QbRTc+qOXHnDGbUIU5Nqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l3VvnPYH;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A94606A697
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 19:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5A94606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l3VvnPYH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796240777; x=1827776777;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=g3GSqJ8CZLBahhBwUI9HVCBEC34l6Gw0YVRZz3jYyJg=;
  b=l3VvnPYHCngDM+t/pM36DotW54dLsFynsThHyN2dvEJ5OTMTiayHdd8S
   RrzLVIIqM95eFNthgVdIaxbVtqV0ONFsBgiuTwbLYx9U5PU8yZp661wkK
   QqUVUlPdkqB+iCHv6pC1b/CS3EaSd2RwTD1/Vn0P195HKT+mjjx07JfqE
   TDDsiovXAwVPSVgf7zZpB4YaQQ92YhgrSO95d0r0VneT3Gr/+PntFsLwf
   CnbxM1P2B8voqhSLgVZ1aqRE5Yg2bjQfmCoJQbbxYQETAPnSWaJ2mRFGV
   NAvG66ygHGDJHtscEXqcPI9ZZXMn6kZhoSUW60Hd7NY6ATiUAReg3Hye0
   A==;
X-CSE-ConnectionGUID: ihD4V7FnRoqoSR3vfhT1qQ==
X-CSE-MsgGUID: a4pbB11MT1659SM7fq/+hw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5182867"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5182867"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:12:13 -0800
X-CSE-ConnectionGUID: THlWesq1SPmGvC31MCGlUQ==
X-CSE-MsgGUID: i5zlT6qQQaCue5h5xFtTrw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13396225"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:12:13 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v3 iwlwifi-next 11/15] wifi: iwlwifi: dbg: rename the time point sync argument
Date: Wed,  2 Dec 2026 21:13:45 +0200
Message-Id: <20261202211131.151a7aa9bed1.I3ee72c836f8d514c527335a3e59389a03280eddc@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202191349.1163340-1-miriam.rachel.korenblit@intel.com>
References: <20261202191349.1163340-1-miriam.rachel.korenblit@intel.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Organization: Intel Israel (74) Limited
Content-Transfer-Encoding: 8bit

The sync argument of _iwl_dbg_tlv_time_point() was added to collect the
debug data inline rather than from a worker, for flows in which the device
is about to be turned off right after the time point. It doesn't say
anything else about the time point.

Rename it to sync_dump to make this clear, before adding another argument
that describes the calling context.

Assisted-by: LLM
Reviewed-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../net/wireless/intel/iwlwifi/iwl-dbg-tlv.c  | 21 ++++++++++++-------
 .../net/wireless/intel/iwlwifi/iwl-dbg-tlv.h  |  2 +-
 2 files changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.c b/drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.c
index cc6044222b5c..a64f958bbe5f 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.c
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.c
@@ -1242,7 +1242,7 @@ static bool iwl_dbg_tlv_check_fw_pkt(struct iwl_fw_runtime *fwrt,
 }
 
 static int
-iwl_dbg_tlv_tp_trigger(struct iwl_fw_runtime *fwrt, bool sync,
+iwl_dbg_tlv_tp_trigger(struct iwl_fw_runtime *fwrt, bool sync_dump,
 		       struct list_head *active_trig_list,
 		       union iwl_dbg_tlv_tp_data *tp_data,
 		       bool (*data_check)(struct iwl_fw_runtime *fwrt,
@@ -1263,7 +1263,8 @@ iwl_dbg_tlv_tp_trigger(struct iwl_fw_runtime *fwrt, bool sync,
 
 
 		if (!num_data) {
-			ret = iwl_fw_dbg_ini_collect(fwrt, &dump_data, sync);
+			ret = iwl_fw_dbg_ini_collect(fwrt, &dump_data,
+						     sync_dump);
 			if (ret)
 				return ret;
 		}
@@ -1272,7 +1273,8 @@ iwl_dbg_tlv_tp_trigger(struct iwl_fw_runtime *fwrt, bool sync,
 			if (!data_check ||
 			    data_check(fwrt, &dump_data, tp_data,
 				       le32_to_cpu(dump_data.trig->data[i]))) {
-				ret = iwl_fw_dbg_ini_collect(fwrt, &dump_data, sync);
+				ret = iwl_fw_dbg_ini_collect(fwrt, &dump_data,
+							     sync_dump);
 				if (ret)
 					return ret;
 
@@ -1397,7 +1399,7 @@ void iwl_dbg_tlv_init_cfg(struct iwl_fw_runtime *fwrt)
 void _iwl_dbg_tlv_time_point(struct iwl_fw_runtime *fwrt,
 			     enum iwl_fw_ini_time_point tp_id,
 			     union iwl_dbg_tlv_tp_data *tp_data,
-			     bool sync)
+			     bool sync_dump)
 {
 	struct list_head *hcmd_list, *trig_list, *conf_list;
 
@@ -1414,13 +1416,15 @@ void _iwl_dbg_tlv_time_point(struct iwl_fw_runtime *fwrt,
 	case IWL_FW_INI_TIME_POINT_EARLY:
 		iwl_dbg_tlv_init_cfg(fwrt);
 		iwl_dbg_tlv_update_drams(fwrt);
-		iwl_dbg_tlv_tp_trigger(fwrt, sync, trig_list, tp_data, NULL);
+		iwl_dbg_tlv_tp_trigger(fwrt, sync_dump, trig_list, tp_data,
+				       NULL);
 		iwl_dbg_tlv_apply_config(fwrt, conf_list);
 		break;
 	case IWL_FW_INI_TIME_POINT_AFTER_ALIVE:
 		iwl_dbg_tlv_apply_buffers(fwrt);
 		iwl_dbg_tlv_send_hcmds(fwrt, hcmd_list);
-		iwl_dbg_tlv_tp_trigger(fwrt, sync, trig_list, tp_data, NULL);
+		iwl_dbg_tlv_tp_trigger(fwrt, sync_dump, trig_list, tp_data,
+				       NULL);
 		iwl_dbg_tlv_apply_config(fwrt, conf_list);
 		break;
 	case IWL_FW_INI_TIME_POINT_PERIODIC:
@@ -1431,13 +1435,14 @@ void _iwl_dbg_tlv_time_point(struct iwl_fw_runtime *fwrt,
 	case IWL_FW_INI_TIME_POINT_MISSED_BEACONS:
 	case IWL_FW_INI_TIME_POINT_FW_DHC_NOTIFICATION:
 		iwl_dbg_tlv_send_hcmds(fwrt, hcmd_list);
-		iwl_dbg_tlv_tp_trigger(fwrt, sync, trig_list, tp_data,
+		iwl_dbg_tlv_tp_trigger(fwrt, sync_dump, trig_list, tp_data,
 				       iwl_dbg_tlv_check_fw_pkt);
 		iwl_dbg_tlv_apply_config(fwrt, conf_list);
 		break;
 	default:
 		iwl_dbg_tlv_send_hcmds(fwrt, hcmd_list);
-		iwl_dbg_tlv_tp_trigger(fwrt, sync, trig_list, tp_data, NULL);
+		iwl_dbg_tlv_tp_trigger(fwrt, sync_dump, trig_list, tp_data,
+				       NULL);
 		iwl_dbg_tlv_apply_config(fwrt, conf_list);
 		break;
 	}
diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.h b/drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.h
index fe4e46a0edbd..886d21ab6a53 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.h
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.h
@@ -56,7 +56,7 @@ void iwl_dbg_tlv_init(struct iwl_trans *trans);
 void _iwl_dbg_tlv_time_point(struct iwl_fw_runtime *fwrt,
 			     enum iwl_fw_ini_time_point tp_id,
 			     union iwl_dbg_tlv_tp_data *tp_data,
-			     bool sync);
+			     bool sync_dump);
 void iwl_dbg_tlv_init_cfg(struct iwl_fw_runtime *fwrt);
 
 static inline void iwl_dbg_tlv_time_point(struct iwl_fw_runtime *fwrt,
-- 
2.34.1

