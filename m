Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716024;
	b=n887tHvj43P9FqDXO10QsJG0+XA1sjf13T0T6zTbEVcltJDwH2zv/5t86Xxf3oMQmX2p
	 iEd685CPy0TbswjUePIdO4QjjSTAb1i51EoS3RKcatuCwxDBJP/kAVexF+GkTdJI2PBXc
	 juz7Cx2nN+1hKqTHN+XIGfRztvLHEJl6QVKWAPrg2Q6Qd0FriRs1E/mIRF28/dMCfmkTl
	 3Z5uCim5Hgl6ymmuAO6bXHAAL1iNEJjS+692mOFbJAF2n5S1pprBp9SzHM2/1eanDDaOL
	 PgBnvhNafVyNxiDVVmeza4AaGCXwbs8vIvMKJ+VdD9HB6YnVso6ENi8BTSGC9ZiA/xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716024;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=IzFwi2OEJeCxzYXairhhugZlCRs3KkNYRrme1Q+J0cA=;
	b=HAxSGZyw7h1wNe/rb1KAHgBJSewQCfknDpfGz4tUaboLaleGZXfeW/gVnin17f8YVOyg
	 MystWVO1EELlBcuVMC5+6wGNWtGXWqqKr36a/5zblBtE7b7tuGZaq5KYdpuBxS0bxD2SN
	 zwAMPPaQIqdzv4fydnf5CC4dzsRDNvXOW7OPQIJzZoiqB0itODkMIme7oQ1FLKGslOjc8
	 A1kJwsz3zM9t2r+4EdeOPTduygXXOg+jqohxbgBkjwPz8lAbFxwZSu4OHyvCzRnrHwAhW
	 ixPjN+zeI8XZiAPk1KQ1e1KZBfwf+0QosLst07I/N1mDqnpRQR/+u+L8puDczFXvVIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jcJ4jgZz;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 628F4606A31D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 07:47:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 628F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jcJ4jgZz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796716024; x=1828252024;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=nuWdTKOud43dX5jXcebonVNQs2lNMmQtLMeF8557cLw=;
  b=jcJ4jgZzDjcubDi6BgPKGKN2Z6+AWPQNmNrtwiVv3xtqExiYtNAokGWY
   e1UazZQD9vVWfi/SGXq65CBOBJcOx7LkduTaU7w4+vJ86AkKiqEXjsZuz
   0nlnXezjs2hDpwzk+6KY8NX1V2sUCilcL1eS7MBl4CNmoAILexSfHIZoW
   Q4JdbQHj/ZhkY8rv57cENS/bbQpJecc8ranDUbxBn9UnnzIkjTy5G4nct
   WQxCqf6PYM/3bFq/1FZLHxooEfTkMAIaD1v3YVWcwo4pDO0dwZOqNVwz9
   Lu3piIMMFdjf1h8Odm5BuedstCmBuK0jB5arSXJw/ch9ML6Uvp5GIHb+R
   w==;
X-CSE-ConnectionGUID: v27f/D+1StSsWtFK8KqVgQ==
X-CSE-MsgGUID: zcaiXQubQryUlicZ+A0BkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="232279"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="232279"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:04 -0800
X-CSE-ConnectionGUID: N2zpc8v6R+eDYkTvfHqmDg==
X-CSE-MsgGUID: byvjWU0qRTW1CrwJbwdLUA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14716224"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:03 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 02/15] wifi: iwlwifi: mld: use wiphy-locked debugfs for reads
Date: Tue,  8 Dec 2026 09:48:39 +0200
Message-Id: <20261208094658.d2ee241bd806.I3c1b6a0e5d7f4a2b8c9d0e1f2a3b4c5d6e7f8a9b@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208074852.2769512-1-miriam.rachel.korenblit@intel.com>
References: <20261208074852.2769512-1-miriam.rachel.korenblit@intel.com>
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

From: Johannes Berg <johannes.berg@intel.com>

We have a number of debugfs files using RCU for reads, but
it's really much easier to reason about if they also use
wiphy-locked debugfs. Convert everything to that.

The write side can now use WIPHY_DEBUGFS_WRITE_WRAPPER().

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../net/wireless/intel/iwlwifi/mld/debugfs.c  | 28 ++----
 .../net/wireless/intel/iwlwifi/mld/debugfs.h  | 86 ++++++++-----------
 2 files changed, 41 insertions(+), 73 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/debugfs.c b/drivers/net/wireless/intel/iwlwifi/mld/debugfs.c
index f92a23f312ba..e8ff2d531c22 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/debugfs.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/debugfs.c
@@ -26,9 +26,6 @@
 #include <linux/dmi.h>
 #include <linux/hex.h>
 
-#define MLD_DEBUGFS_READ_FILE_OPS(name, bufsz)				\
-	_MLD_DEBUGFS_READ_FILE_OPS(name, bufsz, struct iwl_mld)
-
 #define MLD_DEBUGFS_ADD_FILE_ALIAS(alias, name, parent, mode)		\
 	debugfs_create_file(alias, mode, parent, mld,			\
 			    &iwl_dbgfs_##name##_ops)
@@ -446,7 +443,7 @@ WIPHY_DEBUGFS_WRITE_FILE_OPS_MLD(send_echo_cmd, 8);
 WIPHY_DEBUGFS_READ_FILE_OPS_MLD(tas_get_status, 2048);
 
 static ssize_t iwl_dbgfs_wifi_6e_enable_read(struct iwl_mld *mld,
-					     size_t count, u8 *buf)
+					     char *buf, size_t count)
 {
 	int err;
 	u32 value;
@@ -458,7 +455,7 @@ static ssize_t iwl_dbgfs_wifi_6e_enable_read(struct iwl_mld *mld,
 	return scnprintf(buf, count, "0x%08x\n", value);
 }
 
-MLD_DEBUGFS_READ_FILE_OPS(wifi_6e_enable, 64);
+WIPHY_DEBUGFS_READ_FILE_OPS_MLD(wifi_6e_enable, 64);
 
 static ssize_t iwl_dbgfs_inject_packet_write(struct iwl_mld *mld,
 					     char *buf, size_t count)
@@ -573,7 +570,7 @@ iwl_mld_add_debugfs_files(struct iwl_mld *mld, struct dentry *debugfs_dir)
 	WIPHY_DEBUGFS_WRITE_FILE_OPS(vif_##name, bufsz, vif)
 
 #define VIF_DEBUGFS_READ_WRITE_FILE_OPS(name, bufsz)			    \
-	IEEE80211_WIPHY_DEBUGFS_READ_WRITE_FILE_OPS(vif_##name, bufsz, vif) \
+	WIPHY_DEBUGFS_READ_WRITE_FILE_OPS(vif_##name, bufsz, vif) \
 
 #define VIF_DEBUGFS_ADD_FILE_ALIAS(alias, name, parent, mode)	\
 	debugfs_create_file(alias, mode, parent, vif,		\
@@ -985,12 +982,8 @@ void iwl_mld_add_vif_debugfs(struct ieee80211_hw *hw,
 #define LINK_DEBUGFS_WIPHY_WRITE_FILE_OPS(name, bufsz)			\
 	WIPHY_DEBUGFS_WRITE_FILE_OPS(link_##name, bufsz, bss_conf)
 
-/*
- * Note: no locking is provided, so the function must have its own,
- * but it cannot acquire the wiphy mutex.
- */
-#define LINK_DEBUGFS_READ_FILE_OPS(name, bufsz)			\
-	_MLD_DEBUGFS_READ_FILE_OPS(link_##name, bufsz, struct ieee80211_bss_conf)
+#define LINK_DEBUGFS_READ_FILE_OPS(name, bufsz)				\
+	WIPHY_DEBUGFS_READ_FILE_OPS(link_##name, bufsz, bss_conf)
 
 #define LINK_DEBUGFS_ADD_FILE_ALIAS(alias, name, parent, mode)		\
 	debugfs_create_file(alias, mode, parent, link_conf,		\
@@ -1003,8 +996,6 @@ static ssize_t iwl_dbgfs_link_fw_id_read(struct ieee80211_bss_conf *link_conf,
 {
 	struct iwl_mld_link *mld_link;
 
-	guard(rcu)();
-
 	mld_link = iwl_mld_link_from_mac80211(link_conf);
 	if (!mld_link)
 		return -EINVAL;
@@ -1125,8 +1116,6 @@ iwl_dbgfs_link_sta_fw_id_read(struct ieee80211_link_sta *link_sta,
 {
 	struct iwl_mld_link_sta *mld_link_sta;
 
-	guard(rcu)();
-
 	mld_link_sta = iwl_mld_link_sta_from_mac80211(link_sta);
 	if (!mld_link_sta)
 		return -EINVAL;
@@ -1143,13 +1132,8 @@ iwl_dbgfs_link_sta_fw_id_read(struct ieee80211_link_sta *link_sta,
 #define LINK_STA_WIPHY_DEBUGFS_WRITE_OPS(name, bufsz)			\
 	WIPHY_DEBUGFS_WRITE_FILE_OPS(link_sta_##name, bufsz, link_sta)
 
-/*
- * Note: no locking is provided, so the function must have its own,
- * but it cannot acquire the wiphy mutex.
- */
 #define LINK_STA_DEBUGFS_READ_OPS(name, bufsz)				\
-	_MLD_DEBUGFS_READ_FILE_OPS(link_sta_##name, bufsz,		\
-				   struct ieee80211_link_sta)
+	WIPHY_DEBUGFS_READ_FILE_OPS(link_sta_##name, bufsz, link_sta)
 
 LINK_STA_WIPHY_DEBUGFS_WRITE_OPS(tlc_dhc, 64);
 LINK_STA_WIPHY_DEBUGFS_WRITE_OPS(fixed_rate, 64);
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/debugfs.h b/drivers/net/wireless/intel/iwlwifi/mld/debugfs.h
index eeba35342ba1..e11c0556debb 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/debugfs.h
+++ b/drivers/net/wireless/intel/iwlwifi/mld/debugfs.h
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0 OR BSD-3-Clause */
 /*
- * Copyright (C) 2024-2025 Intel Corporation
+ * Copyright (C) 2024-2026 Intel Corporation
  */
 #include "iface.h"
 #include "sta.h"
@@ -31,42 +31,12 @@ static int _iwl_dbgfs_##name##_open(struct inode *inode,		\
 	return 0;							\
 }
 
-#define MLD_DEBUGFS_READ_WRAPPER(name)					\
-static ssize_t _iwl_dbgfs_##name##_read(struct file *file,		\
-					char __user *user_buf,		\
-					size_t count, loff_t *ppos)	\
-{									\
-	struct dbgfs_##name##_data *data = file->private_data;		\
-									\
-	if (!data->read_done) {						\
-		data->read_done = true;					\
-		data->rlen = iwl_dbgfs_##name##_read(data->arg,		\
-						     sizeof(data->buf),\
-						     data->buf);	\
-	}								\
-									\
-	if (data->rlen < 0)						\
-		return data->rlen;					\
-	return simple_read_from_buffer(user_buf, count, ppos,		\
-				       data->buf, data->rlen);		\
-}
-
 static int _iwl_dbgfs_release(struct inode *inode, struct file *file)
 {
 	kfree(file->private_data);
 	return 0;
 }
 
-#define _MLD_DEBUGFS_READ_FILE_OPS(name, buflen, argtype)		\
-MLD_DEBUGFS_OPEN_WRAPPER(name, buflen, argtype)				\
-MLD_DEBUGFS_READ_WRAPPER(name)						\
-static const struct file_operations iwl_dbgfs_##name##_ops = {		\
-	.read = _iwl_dbgfs_##name##_read,				\
-	.open = _iwl_dbgfs_##name##_open,				\
-	.llseek = generic_file_llseek,					\
-	.release = _iwl_dbgfs_release,					\
-}
-
 #define WIPHY_DEBUGFS_WRITE_HANDLER_WRAPPER(name)			\
 static ssize_t iwl_dbgfs_##name##_write_handler(struct wiphy *wiphy,	\
 				       struct file *file, char *buf,	\
@@ -213,32 +183,46 @@ static ssize_t __iwl_dbgfs_##name##_read(struct file *file,		\
 		.release = _iwl_dbgfs_release,				\
 	}
 
-#define WIPHY_DEBUGFS_WRITE_WRAPPER_IEEE80211(name, bufsz, objtype)	\
-WIPHY_DEBUGFS_WRITE_HANDLER_WRAPPER(name)				\
-static ssize_t _iwl_dbgfs_##name##_write(struct file *file,		\
-					  const char __user *user_buf,	\
-					  size_t count, loff_t *ppos)	\
+#define WIPHY_DEBUGFS_READ_HANDLER_WRAPPER(name, objtype)		\
+static ssize_t iwl_dbgfs_##name##_read_handler(struct wiphy *wiphy,	\
+				       struct file *file, char *buf,	\
+				       size_t count, void *data)	\
 {									\
-	struct dbgfs_##name##_data *data = file->private_data;		\
-	struct ieee80211_##objtype *arg = data->arg;			\
+	struct ieee80211_##objtype *arg = data;				\
+	return iwl_dbgfs_##name##_read(arg, count, buf);		\
+}
+
+#define WIPHY_DEBUGFS_READ_WRAPPER(name, bufsz, objtype)		\
+WIPHY_DEBUGFS_READ_HANDLER_WRAPPER(name, objtype)			\
+static ssize_t __iwl_dbgfs_##name##_read(struct file *file,		\
+					 char __user *user_buf,		\
+					 size_t count, loff_t *ppos)	\
+{									\
+	struct ieee80211_##objtype *arg = file->private_data;		\
 	struct iwl_mld *mld = iwl_mld_from_##objtype(arg);		\
 	char buf[bufsz] = {};						\
 									\
-	return wiphy_locked_debugfs_write(mld->wiphy, file,		\
+	return wiphy_locked_debugfs_read(mld->wiphy, file,		\
 				buf, sizeof(buf),			\
-				user_buf, count,			\
-				iwl_dbgfs_##name##_write_handler,	\
+				user_buf, count, ppos,			\
+				iwl_dbgfs_##name##_read_handler,	\
 				arg);					\
 }
 
-#define IEEE80211_WIPHY_DEBUGFS_READ_WRITE_FILE_OPS(name, bufsz, objtype) \
-	MLD_DEBUGFS_OPEN_WRAPPER(name, bufsz, struct ieee80211_##objtype) \
-	WIPHY_DEBUGFS_WRITE_WRAPPER_IEEE80211(name, bufsz, objtype)	  \
-	MLD_DEBUGFS_READ_WRAPPER(name)					  \
-	static const struct file_operations iwl_dbgfs_##name##_ops = {	  \
-		.write = _iwl_dbgfs_##name##_write,			  \
-		.read = _iwl_dbgfs_##name##_read,			  \
-		.open = _iwl_dbgfs_##name##_open,			  \
-		.llseek = generic_file_llseek,				  \
-		.release = _iwl_dbgfs_release,				  \
+#define WIPHY_DEBUGFS_READ_FILE_OPS(name, bufsz, objtype)		\
+	WIPHY_DEBUGFS_READ_WRAPPER(name, bufsz, objtype)		\
+	static const struct file_operations iwl_dbgfs_##name##_ops = {	\
+		.read = __iwl_dbgfs_##name##_read,			\
+		.open = simple_open,					\
+		.llseek = generic_file_llseek,				\
+	}
+
+#define WIPHY_DEBUGFS_READ_WRITE_FILE_OPS(name, bufsz, objtype)		\
+	WIPHY_DEBUGFS_WRITE_WRAPPER(name, bufsz, objtype)		\
+	WIPHY_DEBUGFS_READ_WRAPPER(name, bufsz, objtype)		\
+	static const struct file_operations iwl_dbgfs_##name##_ops = {	\
+		.write = __iwl_dbgfs_##name##_write,			\
+		.read = __iwl_dbgfs_##name##_read,			\
+		.open = simple_open,					\
+		.llseek = generic_file_llseek,				\
 	}
-- 
2.34.1

