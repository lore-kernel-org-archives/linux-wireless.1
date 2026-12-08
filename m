Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716032;
	b=hb1l4n+MOPE/3LkTrUDBqXVsn1dqPjEfP8uUyjj32iFMcie7Irjjr9ZRd9iGsIb/aA1y
	 hrm0y+L/uAgXn/OLQRylnJKFKBBufgehDzlGOFIHExV4gp7LZpyRtB9hV4xFKp19VMslL
	 zj33mn5Q+0K5DSvKlmgA+OgyEYHlheX2Djc6yz/0F502Qq04DDNT782bpoTQM2DbsWUKg
	 7Iha789V4+mAzH8hxZB6fY/5ruJwnF882/Bz1YondAwf/xy2c4GyLYuWVCsFuX2LnMxE4
	 xCShckmpxApu2Vg6miZJ2uEINiGGhMObg8e3vkNy03pUsd0TYERUtBvEAdN2DW3FaKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716032;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=0jBxz2DMcnvPAoba/wP6mq8+JJEaYinptpSlkQj5mWQ=;
	b=mT7wqaZTzxfDJGj+tXCPDoKAEKSszJRN//+N9FTzqtYRX0dl5ZtYsHlDKeDZOYe9xzlx
	 ++LzC06Ef8Vt8FcEGAN2Aob1obc7aJphprLpkfif3Zyt2ZA7f2LRJ2hCSago+arn5c4s6
	 AXlXLEd9AjPBjVJ/CpeHbyUQwe1h1mVMSoS8umOHJu0UpVvnkFulMhOtrNywJdFLKnhJV
	 e8duQfGQxuN3cDZAFaa45dGlGqvf2TApfMT81+9wIZaGMga2ZJRYo6JQPFgrZyw9ZXxYZ
	 3CGVZMTcWsr6SBMIJ4YaJejnFiaB2CSXZXzm5aTeef32UZ4CEU0leahlpTzdEfUhepg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="N9hY/1VY";
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 884E3606A330
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 07:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 884E3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N9hY/1VY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796716031; x=1828252031;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=bYOtJ25vHPIHNZQtfAxBW/527etnhwBhbrrAovM5M7o=;
  b=N9hY/1VYMwXGAdcqgfS8kjXMsGSay9VFA7fpk2u/xwxVxGm2Aky2lofQ
   6um4wH9EPOt9lLl4DjBqqdXMHJ4HI5P6/t/7OUzI5XWn6H/t9lCOnfBGM
   uSMXNh55WpxZJFmmvZdUvAMvCWkabuqrAB7cwrVDeQkgA2QXr7HTfUKUM
   lyRmz7xBG7SqtvHQer0QcH6l9COyfwZC1Lgl72x7XkxccbZO0srQ5MZfQ
   Mt8yAYcMsoBwHiBTzu3rMmDBXYBeAMQbCgzRDtTHcRQr7YJNIXZAcMM9R
   mvH/lmbn8MXyggAywAhHNeI0KhHRPHftgL8jUkho0wyR8VDslwOEU/6PY
   Q==;
X-CSE-ConnectionGUID: 4+r5CyVEQHComyg+/vw0EQ==
X-CSE-MsgGUID: OPNJUD6lSdytzE2+I3jh7g==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="232285"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="232285"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:11 -0800
X-CSE-ConnectionGUID: UtJlfgsIQTWgX/wC2NtGGg==
X-CSE-MsgGUID: WlDYDKqqTEmrDlNE12nzBQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14716240"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:10 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 07/15] wifi: iwlwifi: mld: don't buffer wiphy-locked debugfs reads
Date: Tue,  8 Dec 2026 09:48:44 +0200
Message-Id: <20261208094658.9e68d007a3d1.I8d2f0c47a6b1e39f5c7d8e0a1b2c3d4e5f6a7b8c@changeid>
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

The mld instance debugfs reads are buffered, but that code
doesn't really work since wiphy_locked_debugfs_read() will
copy into the userspace buffer and return what's written,
it's used as "return wiphy_locked_debugfs_read(...);". Do
that in this code, which requires a temporary allocation
as some file contents is big.

Had the old code been correct this could have regressed a
tool that tried to read very small chunks, but as the old
code didn't really work anyway, that must not be something
we actually have tools doing.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../net/wireless/intel/iwlwifi/mld/debugfs.h  | 29 +++++++------------
 1 file changed, 11 insertions(+), 18 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/debugfs.h b/drivers/net/wireless/intel/iwlwifi/mld/debugfs.h
index e11c0556debb..3718ae1b68a6 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/debugfs.h
+++ b/drivers/net/wireless/intel/iwlwifi/mld/debugfs.h
@@ -8,8 +8,6 @@
 #define MLD_DEBUGFS_OPEN_WRAPPER(name, buflen, argtype)			\
 struct dbgfs_##name##_data {						\
 	argtype *arg;							\
-	bool read_done;							\
-	ssize_t rlen;							\
 	char buf[buflen];						\
 };									\
 static int _iwl_dbgfs_##name##_open(struct inode *inode,		\
@@ -24,7 +22,6 @@ static int _iwl_dbgfs_##name##_open(struct inode *inode,		\
 	if (!data)							\
 		return -ENOMEM;						\
 									\
-	data->read_done = false;					\
 	data->arg = inode->i_private;					\
 	file->private_data = data;					\
 									\
@@ -127,7 +124,7 @@ static ssize_t __iwl_dbgfs_##name##_write(struct file *file,		\
 				NULL);					\
 }
 
-#define WIPHY_DEBUGFS_READ_WRAPPER_MLD(name)				\
+#define WIPHY_DEBUGFS_READ_WRAPPER_MLD(name, bufsz)			\
 WIPHY_DEBUGFS_READ_HANDLER_WRAPPER_MLD(name)				\
 static ssize_t __iwl_dbgfs_##name##_read(struct file *file,		\
 					char __user *user_buf,		\
@@ -135,25 +132,21 @@ static ssize_t __iwl_dbgfs_##name##_read(struct file *file,		\
 {									\
 	struct dbgfs_##name##_data *data = file->private_data;		\
 	struct iwl_mld *mld = data->arg;				\
+	char *buf __free(kfree) = kzalloc(bufsz, GFP_KERNEL);		\
 									\
-	if (!data->read_done) {						\
-		data->read_done = true;					\
-		data->rlen = wiphy_locked_debugfs_read(mld->wiphy,	\
-				file, data->buf, sizeof(data->buf),	\
-				user_buf, count, ppos,			\
-				iwl_dbgfs_##name##_read_handler, NULL);	\
-		return data->rlen;					\
-	}								\
+	if (!buf)							\
+		return -ENOMEM;						\
 									\
-	if (data->rlen < 0)						\
-		return data->rlen;					\
-	return simple_read_from_buffer(user_buf, count, ppos,		\
-				       data->buf, data->rlen);		\
+	return wiphy_locked_debugfs_read(mld->wiphy, file,		\
+				buf, bufsz,				\
+				user_buf, count, ppos,			\
+				iwl_dbgfs_##name##_read_handler,	\
+				NULL);					\
 }
 
 #define WIPHY_DEBUGFS_READ_FILE_OPS_MLD(name, bufsz)			\
 	MLD_DEBUGFS_OPEN_WRAPPER(name, bufsz, struct iwl_mld)		\
-	WIPHY_DEBUGFS_READ_WRAPPER_MLD(name)				\
+	WIPHY_DEBUGFS_READ_WRAPPER_MLD(name, bufsz)			\
 	static const struct file_operations iwl_dbgfs_##name##_ops = {	\
 		.read = __iwl_dbgfs_##name##_read,			\
 		.open = _iwl_dbgfs_##name##_open,			\
@@ -174,7 +167,7 @@ static ssize_t __iwl_dbgfs_##name##_read(struct file *file,		\
 #define WIPHY_DEBUGFS_READ_WRITE_FILE_OPS_MLD(name, bufsz)		\
 	MLD_DEBUGFS_OPEN_WRAPPER(name, bufsz, struct iwl_mld)		\
 	WIPHY_DEBUGFS_WRITE_WRAPPER_MLD(name)				\
-	WIPHY_DEBUGFS_READ_WRAPPER_MLD(name)				\
+	WIPHY_DEBUGFS_READ_WRAPPER_MLD(name, bufsz)			\
 	static const struct file_operations iwl_dbgfs_##name##_ops = {	\
 		.write = __iwl_dbgfs_##name##_write,			\
 		.read = __iwl_dbgfs_##name##_read,			\
-- 
2.34.1

