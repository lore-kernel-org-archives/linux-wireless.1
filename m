Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951057;
	b=Qevn39Yw7WsUiEYNCFzdIe49hiwZB54ULxM+XWjdz0/iAcn5AKyjJ8uCq7BEfMgQ+SYX
	 3n2Hlboqgh51FdFVPWHnS1X3sBNCyHFhZ31SCXm5VopChu80+Lj6UZL8WehysUVeT7bTj
	 XpPmSiyRJiFumWgFs3FJa16pEPjsmAcsKOB03goRaYu4s2o3jTdTL3qkpScRCDp2KF+It
	 f0eWUaTMSW0t237oeFbFQGTYCkOUX8BestYRhztdQ0qR3/6Sk4Fl5evmpKTVV8P9AOz37
	 xBP5McrwuD9Cvdskxo8GUvvgD+svvDU2AdFrOgIxuW78rbmOfwvFa0L5PkVjGJRWKtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951057;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=O4D9aCfp65GsNutIbkOGjto+LynLsoY3IQ/tM+IEDe0=;
	b=0u1T1DZeB+YNmxDuDfGFWq9HsmJpFbM3MIuaP7UaQU/Iy9hS2d2UdELU2wv1+Z5xoOdl
	 suayiobwQ0QhhjJdUSj/gD9UYhsJut/PdvVFnkZ6deJAJakkDHXxJJtNlDZS4LTqS7m2D
	 i+Ym0+2Asa5VPpInyoAycixjm/QJhWqbHdJijv3GtAyG/2NYxNY/NU5A4ZTY+5/Y5iT36
	 31ULobQj1Vhyd+7E9lnPG76E5OvWEHOtXokSiZz7otW3lDhQHhgvXEfE03wTrCVwQw1rw
	 a3F3FhjyEZP4O0b8JUuQy2awH8f44jPDtzom2iJXcuK6IOfpvDJFTSD32sGNZ/4qkFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fLFq3ueF;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700BD606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:04:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 700BD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fLFq3ueF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796951056; x=1828487056;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=O4D9aCfp65GsNutIbkOGjto+LynLsoY3IQ/tM+IEDe0=;
  b=fLFq3ueFXCFnzxW/2oEpBQ1F/d5ZbBbk7LZmOju7ujelf/7LzBuFY2/l
   VevIldqZ9sitG0eUdlhkgkM6zTnxmAEMYLcT7ePEEmpc7Lk3MKGyvvxEN
   pxlADZ1Ul21neXhjz+BC3CGZRyRXfqDcCO7x17OuhoLXYzmS8dZ7xVuFQ
   ouUdAEZH8ymHYvQRyrSh75y2ay+E2QGkG6g0hKLXDeR9xr4xCe+bxrEVn
   y4Zr9lET2qkFX9H2pJV/XwALSa6hXpyYl0C8zQEj5YFeudtBzmTdCBSnC
   CtfEByBeMlGhhKCjuKhHOsnfVJUAPA3/RiBNQ7thKdm79WK3i1i16B1D2
   A==;
X-CSE-ConnectionGUID: 9HPP9SSvQ2qa/if4WwP71A==
X-CSE-MsgGUID: AxlvrdcvT+m0to1RS/KI3g==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5975339"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5975339"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 17:04:16 -0800
X-CSE-ConnectionGUID: srpuOm9wQy+yB3I2wGt0Cg==
X-CSE-MsgGUID: WIbB3QNiQPyVQQysgFOwIg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15506799"
Received: from emr-371.sh.intel.com ([10.112.106.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 17:04:15 -0800
From: Baoli Zhang <baoli.zhang@linux.intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: johannes.berg@intel.com,
	ilan.peer@intel.com,
	linux-wireless@vger.kernel.org,
	Baoli Zhang <baoli.zhang@linux.intel.com>
Subject: [PATCH backport-iwlwifi v2] backports: look for kernel headers in source dir too
Date: Fri, 11 Dec 2026 09:04:09 +0800
Message-ID: <20261211010409.3941299-1-baoli.zhang@linux.intel.com>
X-Mailer: git-send-email 2.43.0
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

Debian splits the kernel headers: /lib/modules/<ver>/build only has
.config, Module.symvers and the generated headers, include/linux is
under /lib/modules/<ver>/source. The grep checks in compat/Kconfig
then can't find the headers and all evaluate to n, so on 7.3 we
redefine the spinlock_bh guards and fail to build.

Add KLIB_SRC for these checks. Use the build dir if it has
include/linux, otherwise its source symlink (O= builds), and only then
$(KLIB)/source, so that a custom KLIB_BUILD doesn't pick up the headers
of the running kernel. Warn if no headers are found at all, instead of
silently disabling the checks.

Fixes: e0449c805011 ("backports: auto-detect spinlock_bh guard()")
Fixes: e9e903010322 ("[BUGFIX] backports: Auto detect genlmsg_multicast_allns()")
Fixes: 6bd0558a1593 ("[FROMGIT] netfilter: flowtable: restore ieee80211 forward path")
Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>
---
v2:
  - Add the backport-iwlwifi subject prefix; v1 had none and was
    marked Not Applicable in linux-wireless patchwork
  - Rebase on current master, no code change
v1: https://lore.kernel.org/all/20261126004200.626863-1-baoli.zhang@linux.intel.com/

 Makefile       | 14 +++++++++++++-
 compat/Kconfig |  6 +++---
 2 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/Makefile b/Makefile
index 2b33a80c3..daba7181e 100644
--- a/Makefile
+++ b/Makefile
@@ -19,8 +19,13 @@ KLIB_BUILD ?= $(KLIB)/build/
 KERNEL_CONFIG := $(KLIB_BUILD)/.config
 KERNEL_MAKEFILE := $(KLIB_BUILD)/Makefile
 CONFIG_MD5 := $(shell md5sum $(KERNEL_CONFIG) 2>/dev/null | sed 's/\s.*//')
+# Debian splits the headers, its build dir has no include/linux
+KLIB_SRC ?= $(patsubst %/include/linux,%,$(firstword $(wildcard	\
+	$(KLIB_BUILD)/include/linux					\
+	$(KLIB_BUILD)/source/include/linux				\
+	$(KLIB)/source/include/linux)))
 
-export KLIB KLIB_BUILD BACKPORT_DIR KMODDIR KMODPATH_ARG
+export KLIB KLIB_BUILD KLIB_SRC BACKPORT_DIR KMODDIR KMODPATH_ARG
 
 # disable built-in rules for this file
 .SUFFIXES:
@@ -60,6 +65,13 @@ mrproper:
 	echo "| (that isn't currently running.)"					;\
 	echo "\\--"									;\
 	false)
+	@test -n "$(KLIB_SRC)" || (							\
+	echo "/--------------"								;\
+	echo "| WARNING: kernel headers (include/linux) not found in"		;\
+	echo "| $(KLIB_BUILD) or its source dir, kernel feature"			;\
+	echo "| detection will not work. Set KLIB_SRC to the kernel"		;\
+	echo "| source tree to fix this."						;\
+	echo "\\--")
 	@set -e ; if [ "$$(cat .kernel_config_md5 2>/dev/null)" != "$(CONFIG_MD5)" ]	;\
 	then 										\
 		echo -n "Generating local configuration database from kernel ..."	;\
diff --git a/compat/Kconfig b/compat/Kconfig
index 09663a8bc..e1db4dd71 100644
--- a/compat/Kconfig
+++ b/compat/Kconfig
@@ -74,13 +74,13 @@ config BP_MODULES
 	for the "modules" directive to control the 'm' state.
 
 config KERNEL_HAS_SPINLOCK_BH_GUARD
-	def_bool $(success,grep -q DEFINE_LOCK_GUARD_1\$(left_paren)spinlock_bh$(comma) $(KLIB_BUILD)/include/linux/spinlock.h)
+	def_bool $(success,grep -q DEFINE_LOCK_GUARD_1\$(left_paren)spinlock_bh$(comma) $(KLIB_SRC)/include/linux/spinlock.h)
 
 config KERNEL_HAS_GENLMSG_MULTICAST_ALLNS_GFP
-	def_bool $(success,grep -A5 'int genlmsg_multicast_allns' $(KLIB_BUILD)/include/net/genetlink.h | grep -q gfp_t)
+	def_bool $(success,grep -A5 'int genlmsg_multicast_allns' $(KLIB_SRC)/include/net/genetlink.h | grep -q gfp_t)
 
 config KERNEL_HAS_DEV_PATH_IEEE80211
-	def_bool $(success,grep -q DEV_PATH_IEEE80211 $(KLIB_BUILD)/include/linux/netdevice.h)
+	def_bool $(success,grep -q DEV_PATH_IEEE80211 $(KLIB_SRC)/include/linux/netdevice.h)
 
 config BPAUTO_BUILD_NLATTR
 	def_bool y
-- 
2.43.0

