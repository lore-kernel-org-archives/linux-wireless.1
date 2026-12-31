Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798724888;
	b=3pHB6DXkqr3Pm64Kma5ek1AioMD3N6uuRWk1cWG7VGv9OQN2YVaASX+sExBuzlUQ75dG
	 rC5Kyvpo44/HNJaHJpUSMRxCbCZWwjkBm6vesG4EJIqOVc4wmYY6YvIDcQSlaXViO+JE9
	 k4mbyOmek1Hw4yDv5v6TV+gXALnYO8CzE6bbG3AaGLePyfT9TPwws4/O4Wo4ElcpNNq2a
	 G0x2V5UOqB7GKL64vUPHhzw7GJAtACaOwC7ylI/bcSFCEn9b0YfVy/wbwO4vXxL4gjXMG
	 1VzwZXFwWpOE31P134JJYUmICFQFCJJcgOklMRLSC2WV7hayigwtuEj+0LfyS8Esl4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798724888;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Organization:
	 Content-Transfer-Encoding;
	bh=bGiM2KuExDDWj1hprZledi5B8d8hHmdKHCvb61qRLY0=;
	b=zFSCiNyECoYaAP/DZ+f7CZuCtUmox6LK4XwLAIIBmadBSPhtS24RXCLCPhLXUJLYWqnJ
	 WgyId1ULHEJwdr2VGH4D4of0ClyVMHgXS8KVgkW4b+GUDbrD+in4mF+ov5olyG213D34u
	 BkyGhE0T9Tz9M74mldV0zNoZFnCBoK7yl0VaU6uLNJGsXxieCC3i3VYG+TrJfV7wmKc/5
	 vATEgXSwKchyPOTeuklufZNvv8iijbZDA9esOb+Mm+4kTRlbyxDHwg90E4vTNb3x3/mSX
	 hchobChUZMfE7cRm9uY0DdGRKWT3pVADqbK9Mx2qis3QNHdGcPJY+P/DI5tCnPtcYkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PXt7uMkT;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E88BE606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 13:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E88BE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PXt7uMkT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798724888; x=1830260888;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=/CNKytk7f5l8XcgLs5oRxql5cFmMs3Y7tMxRUN2fUpg=;
  b=PXt7uMkTxC3EmD/XRcFSN0aGnu/wf1lWoALYDKQMVppJUosNmzhFSlfX
   im6Gz4bVkKbSn3qU+OzMJdj8sXq3R7vPpzp+/iKIqphewSaSDGsSdxsPm
   WIV4Z8GXycrwR0igTPcpD99Re+PDzQO1jbEs8UwZnOdX1o0Tri7/hBIEx
   8V/pdciQn6edbKnJK/HB9S2us66+3IWqVda1uvzj4YvrV7mS/puIz5Asr
   v6odVjT9GuTWTraqkWOSG94jrzD6YY2IRnQfhGlrAfRF6i2usxtgzVIXz
   FCmio604LDiXsQMBjdKYnytbckeGQang3UU5L88WNNwbvKkVRWYNhE/Cy
   Q==;
X-CSE-ConnectionGUID: kjNpju6CSMW1iQbexmiDFQ==
X-CSE-MsgGUID: FOvrMLEvSCy0Pp6vkHnjng==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="416009"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="416009"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 05:48:07 -0800
X-CSE-ConnectionGUID: uvc4YmCZTCaMYmq1MrggVw==
X-CSE-MsgGUID: xcLevFsKSyqugReAub27/g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="17704688"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 05:48:06 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Nathan Errera <nathan.errera@intel.com>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH wireless-next] wifi: cfg80211: nan: add high priority slots to the local schedule
Date: Thu, 31 Dec 2026 15:49:51 +0200
Message-Id: <20261231154925.d4de6227fa4f.If2bb9b70faa04b41c098a7d13a9c868fc0d19b7b@changeid>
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
Organization: Intel Israel (74) Limited
Content-Transfer-Encoding: 8bit

From: Nathan Errera <nathan.errera@intel.com>

The NAN local schedule is set by user space, but the device may still
take some of its slots for other activities (e.g. scan or remain on
channel), and announce it to the peers with an Unaligned Schedule
attribute (ULW).
When a concurrent BSS is operating along with NAN, user space will
need to reduce the number of slots allocated for NAN to make room for
BSS. The user space may decide to keep specific slots for NAN to
guarantee a minimum service for NAN. Those slots could still be
overridden by the device using ULW.
Add an attribute to let the device know about those specific slots. This
allows the device to know that those slots must have a higher
priority than others and must not be overridden by a scan, a remain on
channel or any other activity that can be delayed. This new attribute
aligns the device's behavior with the user space's policy.
Note that this attribute is optional and is optionally supported by the
device so that the user space cannot be sure that its policy will be
followed.

Since devices supporting this new attribute will need to honor a new
constraint, it can't include too many slots (or the device will not
be able to schedule any activity). The minimum is 4 slots, the max is 8
slots and they must be contiguous to be effective.

There are activities that are time sensitive and cannot be delayed e.g.
the BSS's TBTT/DTIM. Whether to stay on the NAN's slots or to go to the
BSS's TBTT is left to the device to decide.

Signed-off-by: Nathan Errera <nathan.errera@intel.com>
Reviewed-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 include/net/cfg80211.h       |  4 +++
 include/uapi/linux/nl80211.h | 27 ++++++++++++++++++
 net/wireless/nl80211.c       | 55 ++++++++++++++++++++++++++++++++++++
 net/wireless/trace.h         |  8 ++++--
 4 files changed, 92 insertions(+), 2 deletions(-)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index 7ab99507724a..dd87f45c2e69 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -4312,6 +4312,9 @@ struct cfg80211_nan_channel {
  *	after the slot in which the updated NAN Availability was sent).
  *	See %NL80211_ATTR_NAN_SCHED_DEFERRED for more details.
  *	If false, the schedule is applied immediately.
+ * @high_prio_slots: bitmap of the scheduled time slots that the device should
+ *	not take for one-time activities, bit N corresponds to @schedule[N].
+ *	See %NL80211_ATTR_NAN_HIGH_PRIO_SLOT for more details.
  * @nan_channels: array of NAN channel definitions that can be scheduled.
  */
 struct cfg80211_nan_local_sched {
@@ -4320,6 +4323,7 @@ struct cfg80211_nan_local_sched {
 	const u8 *nan_avail_blob;
 	u16 nan_avail_blob_len;
 	bool deferred;
+	u32 high_prio_slots;
 	struct cfg80211_nan_channel nan_channels[] __counted_by(n_channels);
 };
 
diff --git a/include/uapi/linux/nl80211.h b/include/uapi/linux/nl80211.h
index 4f2e19b25169..4efe876a563d 100644
--- a/include/uapi/linux/nl80211.h
+++ b/include/uapi/linux/nl80211.h
@@ -1441,6 +1441,8 @@
  *	from the device to perform an announced schedule update. See
  *	%NL80211_ATTR_NAN_SCHED_DEFERRED for more details.
  *	If not set, the schedule should be applied immediately.
+ *	%NL80211_ATTR_NAN_HIGH_PRIO_SLOT is optional and marks some of the
+ *	scheduled time slots as high priority.
  *	Setting a new schedule is always allowed and is never treated as an
  *	evacuation, even if it removes channels that were previously marked as
  *	non-evacuable with %NL80211_CMD_NAN_SET_NON_EVAC_CHANNELS. The
@@ -3351,6 +3353,29 @@ enum nl80211_commands {
  * @NL80211_ATTR_ASSOC_PROTECTED_TWT: Enable protected TWT for the association,
  *	requires protected TWT support (flag attribute)
  *
+ * @NL80211_ATTR_NAN_HIGH_PRIO_SLOT: (u16) Index of a local NAN schedule
+ *	time slot that the device should not take for one-time activities such
+ *	as scans, remain-on-channel, or other non-periodic activities.
+ *	There can be multiple attributes of this type, one per high priority
+ *	slot. Each slot may be given only once.
+ *	The purpose is to allow a minimum contiguous service for NAN. Since
+ *	setting this attribute adds a constraint on the device, it has
+ *	limitations: it cannot include less than 4 slots, and not more than 8
+ *	and the slots must be contiguous.
+ *	The device will use this information to schedule scans,
+ *	remain-on-channel and other activities on slots that are not marked
+ *	as high priority.
+ *	Periodic activities such as the TBTT of the BSS/GO cannot be
+ *	synchronized with the NAN slots and the device may still have to be
+ *	away from the NAN schedule for those activities even if they fall on
+ *	high priority slots. This is implementation dependent.
+ *	The index refers to a time slot of %NL80211_ATTR_NAN_TIME_SLOTS and
+ *	must point at a scheduled time slot. Optional with
+ *	%NL80211_CMD_NAN_SET_LOCAL_SCHED; if not present, no slot is high
+ *	priority.
+ *	If the device does not support high priority slots, this attribute will
+ *	be ignored.
+ *
  * @NUM_NL80211_ATTR: total number of nl80211_attrs available
  * @NL80211_ATTR_MAX: highest attribute number currently defined
  * @__NL80211_ATTR_AFTER_LAST: internal use
@@ -3958,6 +3983,8 @@ enum nl80211_attrs {
 
 	NL80211_ATTR_ASSOC_PROTECTED_TWT,
 
+	NL80211_ATTR_NAN_HIGH_PRIO_SLOT,
+
 	/* add attributes here, update the policy in nl80211.c */
 
 	__NL80211_ATTR_AFTER_LAST,
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index fce13185646f..29fe37a234fa 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -1223,6 +1223,8 @@ static const struct nla_policy nl80211_policy[NUM_NL80211_ATTR] = {
 	[NL80211_ATTR_ASSOC_CIP] = { .type = NLA_FLAG },
 	[NL80211_ATTR_CIP_CAPABILITIES] = { .type = NLA_U8 },
 	[NL80211_ATTR_ASSOC_PROTECTED_TWT] = { .type = NLA_FLAG },
+	[NL80211_ATTR_NAN_HIGH_PRIO_SLOT] =
+		NLA_POLICY_MAX(NLA_U16, CFG80211_NAN_SCHED_NUM_TIME_SLOTS - 1),
 };
 
 /* policy for the key attributes */
@@ -18268,6 +18270,55 @@ static bool nl80211_nan_is_sched_empty(struct cfg80211_nan_local_sched *sched)
 	return true;
 }
 
+static int
+nl80211_parse_nan_high_prio_slots(struct genl_info *info,
+				  struct cfg80211_nan_local_sched *sched)
+{
+	struct nlattr *attr;
+	u32 slots = 0;
+	int rem;
+
+	BUILD_BUG_ON(CFG80211_NAN_SCHED_NUM_TIME_SLOTS != BITS_PER_TYPE(slots));
+
+	nlmsg_for_each_attr_type(attr, NL80211_ATTR_NAN_HIGH_PRIO_SLOT,
+				 info->nlhdr, GENL_HDRLEN, rem) {
+		u16 slot = nla_get_u16(attr);
+
+		if (sched->schedule[slot] == NL80211_NAN_SCHED_NOT_AVAIL_SLOT) {
+			NL_SET_ERR_MSG_FMT(info->extack,
+					   "High priority slot %u is not scheduled",
+					   slot);
+			return -EINVAL;
+		}
+
+		if (slots & BIT(slot)) {
+			NL_SET_ERR_MSG_FMT(info->extack,
+					   "High priority slot %u is duplicated",
+					   slot);
+			return -EINVAL;
+		}
+
+		slots |= BIT(slot);
+	}
+
+	if (!slots)
+		return 0;
+
+	if (hweight32(slots) < 4 || hweight32(slots) > 8) {
+		NL_SET_ERR_MSG(info->extack, "High priority slots must number between 4 and 8");
+		return -EINVAL;
+	}
+
+	if (hweight32(slots & ~ror32(slots, 1)) != 1) {
+		NL_SET_ERR_MSG(info->extack, "High priority slots must be contiguous");
+		return -EINVAL;
+	}
+
+	sched->high_prio_slots = slots;
+
+	return 0;
+}
+
 static int nl80211_nan_set_local_sched(struct sk_buff *skb,
 				       struct genl_info *info)
 {
@@ -18315,6 +18366,10 @@ static int nl80211_nan_set_local_sched(struct sk_buff *skb,
 	if (ret)
 		return ret;
 
+	ret = nl80211_parse_nan_high_prio_slots(info, sched);
+	if (ret)
+		return ret;
+
 	sched_empty = nl80211_nan_is_sched_empty(sched);
 
 	sched->deferred =
diff --git a/net/wireless/trace.h b/net/wireless/trace.h
index b0ff3cc4176d..0cba3f8d610c 100644
--- a/net/wireless/trace.h
+++ b/net/wireless/trace.h
@@ -2486,17 +2486,21 @@ TRACE_EVENT(rdev_nan_set_local_sched,
 		WIPHY_ENTRY
 		WDEV_ENTRY
 		__array(u8, schedule, CFG80211_NAN_SCHED_NUM_TIME_SLOTS)
+		__field(u32, high_prio_slots)
 	),
 	TP_fast_assign(
 		WIPHY_ASSIGN;
 		WDEV_ASSIGN;
 		memcpy(__entry->schedule, sched->schedule,
 		       CFG80211_NAN_SCHED_NUM_TIME_SLOTS);
+		__entry->high_prio_slots = sched->high_prio_slots;
 	),
-	TP_printk(WIPHY_PR_FMT ", " WDEV_PR_FMT ", schedule: %s",
+	TP_printk(WIPHY_PR_FMT ", " WDEV_PR_FMT
+		  ", schedule: %s, high prio: 0x%08x",
 		  WIPHY_PR_ARG, WDEV_PR_ARG,
 		  __print_array(__entry->schedule,
-				CFG80211_NAN_SCHED_NUM_TIME_SLOTS, 1))
+				CFG80211_NAN_SCHED_NUM_TIME_SLOTS, 1),
+		  __entry->high_prio_slots)
 );
 
 TRACE_EVENT(rdev_nan_set_peer_sched,
-- 
2.34.1

