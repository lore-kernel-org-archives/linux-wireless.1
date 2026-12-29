Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583550;
	b=Kh6LjughGkMQhrBZv0qRtcqsqXxiTYM591XGDdPS1BhRCyHfeSyqa8q5WXPFjhCX50H/
	 GDckflhbHSQYSDlYc2YyuCbcSclBA+ETAaIy1GA4J6CZtnjpHW3u8lOyplMc3gNbDpQSQ
	 6ls2bYMgGlkJtDFWSghjY9tGKrozo0MpURT9RJW5EDjFpd46dRb/Q9KUNaPo/HnoNYv/Q
	 QfiHilX9DcvlEMES5ARCeb4MwCuABj+W6M9b2iB0mpAPDjSgbqsbWVPuTXJqFPNby9rC/
	 ZYr0rDzJt8AwqdW+5C9dxQGu6CCiUHHFRCxnJeTSohQpVnJw9cT9LZx9OsXv0pzDzSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583550;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=bSAlBlX/LVCE8rNJEbnv1dZcrL7GHCKErLDgT06Bd1w=;
	b=jqmYyYmj925Js6ZiiF6LiN7s3mDbKP+DKkHvrt4RlGLV/ysRAGvPEGl6C0VRglRAOf2u
	 4Ev+aTu6CybF4Z4H0nIj2jool49n7YTWKEfs7HdFCCFwQ8OEeIBGJNG/zSch07AyvEY9J
	 4v8RDXMmfQEo+IohzvNZjhtIPwrsh3iH3Hxff7uctkxLfG/QWbx66r+2xDyx5p4xXtTa/
	 HvQ9Q6m31p217eseFlLaWTmREfwHOnyOXkR4Ow1JmBlLfCz8ns4i99FVvdehDvSmpXKUA
	 eBlg66ONlUnP431KDaSL2ZwxvL1b4zagJpV7nKp6Y1cWFblLvWGJqk1uj+tXmCPwZ0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ObAYnvfe;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B34606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 22:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24B34606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ObAYnvfe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798583549; x=1830119549;
  h=date:from:to:cc:subject:message-id;
  bh=bSAlBlX/LVCE8rNJEbnv1dZcrL7GHCKErLDgT06Bd1w=;
  b=ObAYnvfeCYxdpFr7hGgA6/HD6UcPwXwgRTE+IxSVnM6l5DQpPX5nFcRo
   7IQuwf9X35jsAY3iYjlY/dW6R4sd3aaHierGr9nK954sHCtqcXQ5jxBw5
   7Xl+4UBgGizRFeNbVPTJpuS1cmgoNQiXRYBSLkUhY6n1K8clk+9Mbu7bq
   sjnO7REaeYzvq+e8DkD0TTYqSXpmowz/omH3SF8o3omw/LOtrvaOqHGIL
   NTXxIJIAYpgStJLMTa2db8iT4N5ZgCCTenmm0phWCUUyp+5ugkMEGuA5s
   FR75qU3FJnNGllCPz6KZY74/pq2w0X31WeFmJAxhCMPRi+qTYDIjCx6gV
   w==;
X-CSE-ConnectionGUID: /5lZR+faSIGsQh1iLxVMHA==
X-CSE-MsgGUID: bEx317XzS+2FCs9B/Q2mXw==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7448613"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7448613"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 14:32:29 -0800
X-CSE-ConnectionGUID: V7klY6QDQY6B92I8bpmYmw==
X-CSE-MsgGUID: kkn3WNMDQ061s98PxtsUkQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="22504447"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by fmviesa013.fm.intel.com with ESMTP; 29 Dec 2026 14:32:27 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xifk0-00000000IRa-3BBA;
	Tue, 29 Dec 2026 22:32:24 +0000
Date: Wed, 30 Dec 2026 06:31:33 +0800
From: kernel test robot <lkp@intel.com>
To: Johannes Berg <johannes.berg@intel.com>
Cc: linux-wireless@vger.kernel.org
Subject: [wireless-next:main] BUILD SUCCESS WITH UNVERIFIED WARNING
 ce5f3ec3f7a011efd8c840e40d880b1cb47cda6a
Message-ID: <20261230063133.A4mmK5hn-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless-next.git main
branch HEAD: ce5f3ec3f7a011efd8c840e40d880b1cb47cda6a  wifi: mac80211: apply ap_isolate to AP_VLAN stations

Unverified Warning (likely false positive, kindly check if interested):

    https://lore.kernel.org/oe-kbuild/20261229052642.HwwwAVSM-lkp@intel.com
    https://lore.kernel.org/oe-kbuild/20261229070225.LMj4lEng-lkp@intel.com

    net/mac80211/iface.c:1490 ieee80211_do_open() warn: missing unwind goto?
    net/mac80211/tx.c:7179 ieee80211_tx_control_port() error: testing array offset 'link_id' after use.

Warning ids grouped by kconfigs:

recent_errors
`-- sparc64-randconfig-2200-20261229
    |-- net-mac80211-iface.c-ieee80211_do_open()-warn:missing-unwind-goto
    `-- net-mac80211-tx.c-ieee80211_tx_control_port()-error:testing-array-offset-link_id-after-use.

elapsed time: 1468m

configs tested: 451
configs skipped: 156

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                    allyesconfig    gcc-14
alpha                       defconfig    clang-22
alpha        randconfig-2200-20261229    gcc-11.5.0 smatch
alpha       randconfig-r2102-20261229    clang-20   cocci
alpha       randconfig-r2107-20261229    gcc-8.5.0  cocci
alpha       randconfig-r2108-20261229    clang-24   cocci
alpha       randconfig-r2110-20261229    gcc-11.5.0 cocci
alpha       randconfig-r2110-20261229    gcc-8.5.0  cocci
arc                       allnoconfig    gcc-16.2.0
arc                      allyesconfig    clang-24
arc                  axs101_defconfig    gcc-16.2.0
arc                         defconfig    clang-22
arc             haps_hs_smp_defconfig    gcc-16.2.0
arc          randconfig-2006-20261229    gcc-8.5.0
arc          randconfig-2007-20261229    gcc-8.5.0
arc         randconfig-r2100-20261229    clang-19   cocci
arc         randconfig-r2102-20261229    gcc-14.4.0 cocci
arc         randconfig-r2104-20261229    gcc-8.5.0  cocci
arc         randconfig-r2110-20261229    clang-24   cocci
arc         randconfig-r2110-20261229    gcc-8.5.0  cocci
arc         randconfig-r2304-20261229    gcc-8.5.0  sparse
arm                       allnoconfig    gcc-16.2.0
arm                         defconfig    clang-20
arm                         defconfig    clang-22
arm                  ep93xx_defconfig    gcc-16.2.0
arm                  exynos_defconfig    gcc-16.2.0
arm                  gemini_defconfig    clang-19
arm                    hisi_defconfig    gcc-16.2.0
arm               imx_v4_v5_defconfig    gcc-16.2.0
arm                    mmp2_defconfig    gcc-16.2.0
arm                  moxart_defconfig    gcc-16.2.0
arm                     mxs_defconfig    clang-19
arm                     mxs_defconfig    gcc-16.2.0
arm                  pxa168_defconfig    gcc-16.2.0
arm          randconfig-2000-20261229    clang-17
arm          randconfig-2000-20261229    gcc-11.5.0
arm          randconfig-2001-20261229    clang-17
arm          randconfig-2001-20261229    gcc-10.5.0
arm          randconfig-2002-20261229    clang-17
arm          randconfig-2002-20261229    clang-24
arm          randconfig-2003-20261229    clang-24
arm          randconfig-2003-20261229    gcc-8.5.0
arm          randconfig-2004-20261229    clang-17
arm          randconfig-2004-20261229    gcc-8.5.0
arm          randconfig-2005-20261229    gcc-13.5.0
arm          randconfig-2005-20261229    gcc-8.5.0
arm          randconfig-2006-20261229    gcc-8.5.0
arm          randconfig-2200-20261229    gcc-8.5.0  smatch
arm         randconfig-r2104-20261229    gcc-8.5.0  cocci
arm         randconfig-r2107-20261229    gcc-11.5.0 cocci
arm         randconfig-r2109-20261229    clang-19   cocci
arm         randconfig-r2303-20261229    gcc-14     sparse
arm         randconfig-r2303-20261229    gcc-8.5.0  sparse
arm         randconfig-r2304-20261229    gcc-12.5.0 sparse
arm         randconfig-r2308-20261229    gcc-14     sparse
arm         randconfig-r2308-20261229    gcc-8.5.0  sparse
arm         randconfig-r2310-20261229    clang-23   sparse
arm         randconfig-r2310-20261229    gcc-8.5.0  sparse
arm         randconfig-r2311-20261229    clang-23   sparse
arm         randconfig-r2311-20261229    gcc-13.5.0 sparse
arm                realview_defconfig    clang-24
arm                 s5pv210_defconfig    gcc-16.2.0
arm                   sama7_defconfig    clang-19
arm            vt8500_v6_v7_defconfig    clang-24
arm64                    allmodconfig    clang-24
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    clang-22
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261229    clang-17
arm64        randconfig-2000-20261229    clang-21
arm64        randconfig-2001-20261229    clang-17
arm64        randconfig-2001-20261229    clang-19
arm64        randconfig-2002-20261229    clang-17
arm64        randconfig-2003-20261229    gcc-15.3.0
arm64        randconfig-2003-20261229    gcc-16.2.0
arm64        randconfig-2004-20261229    gcc-15.3.0
arm64        randconfig-2004-20261229    gcc-8.5.0
arm64        randconfig-2005-20261229    clang-24
arm64        randconfig-2005-20261229    gcc-15.3.0
arm64        randconfig-2006-20261229    clang-24
arm64        randconfig-2006-20261229    gcc-15.3.0
arm64        randconfig-2200-20261229    clang-23   smatch
arm64       randconfig-r2101-20261229    gcc-8.5.0  cocci
arm64       randconfig-r2103-20261229    gcc-12.5.0 cocci
arm64       randconfig-r2104-20261229    clang-24   cocci
arm64       randconfig-r2105-20261229    clang-20   cocci
arm64       randconfig-r2105-20261229    gcc-8.5.0  cocci
arm64       randconfig-r2108-20261229    gcc-8.5.0  cocci
arm64       randconfig-r2110-20261229    gcc-13.5.0 cocci
arm64       randconfig-r2301-20261229    gcc-8.5.0  sparse
arm64       randconfig-r2302-20261229    clang-17   sparse
arm64       randconfig-r2305-20261229    gcc-12.5.0 sparse
csky                     allmodconfig    gcc-16.2.0
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    clang-22
csky         randconfig-2002-20261229    gcc-15.3.0
csky         randconfig-2003-20261229    gcc-15.3.0
csky         randconfig-2200-20261229    gcc-15.3.0 smatch
csky        randconfig-r2100-20261229    gcc-8.5.0  cocci
csky        randconfig-r2101-20261229    gcc-8.5.0  cocci
csky        randconfig-r2102-20261229    gcc-8.5.0  cocci
csky        randconfig-r2104-20261229    gcc-12.5.0 cocci
csky        randconfig-r2106-20261229    gcc-8.5.0  cocci
csky        randconfig-r2107-20261229    clang-24   cocci
csky        randconfig-r2302-20261229    clang-24   sparse
csky        randconfig-r2307-20261229    gcc-15.3.0 sparse
csky        randconfig-r2309-20261229    gcc-8.5.0  sparse
hexagon                  alldefconfig    gcc-16.2.0
hexagon                  allmodconfig    gcc-14
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2200-20261229    clang-17   smatch
hexagon     randconfig-r2100-20261229    gcc-8.5.0  cocci
hexagon     randconfig-r2102-20261229    clang-24   cocci
hexagon     randconfig-r2107-20261229    clang-24   cocci
hexagon     randconfig-r2111-20261229    gcc-8.5.0  cocci
hexagon     randconfig-r2306-20261229    gcc-8.5.0  sparse
hexagon     randconfig-r2307-20261229    gcc-8.5.0  sparse
hexagon     randconfig-r2309-20261229    clang-23   sparse
i386                     allmodconfig    gcc-14
i386                      allnoconfig    gcc-16.2.0
i386                     allyesconfig    gcc-14
i386                        defconfig    clang-22
i386                        defconfig    clang-23
i386         randconfig-2000-20261229    clang-23
i386         randconfig-2001-20261229    clang-23
i386         randconfig-2002-20261229    clang-23
i386         randconfig-2003-20261229    clang-23
i386         randconfig-2003-20261229    gcc-14
i386         randconfig-2004-20261229    clang-23
i386         randconfig-2005-20261229    clang-23
i386         randconfig-2006-20261229    clang-23
i386         randconfig-2006-20261229    gcc-13
i386         randconfig-2007-20261229    clang-23
i386         randconfig-2008-20261229    clang-23
i386         randconfig-2009-20261229    clang-23
i386         randconfig-2010-20261229    clang-23
i386         randconfig-2010-20261229    gcc-14
i386         randconfig-2011-20261229    clang-23
i386         randconfig-2012-20261229    clang-23
i386         randconfig-2100-20261229    clang-23   cocci
i386         randconfig-2101-20261229    clang-23   cocci
i386         randconfig-2101-20261229    gcc-14     cocci
i386         randconfig-2102-20261229    clang-23   cocci
i386         randconfig-2102-20261229    gcc-14     cocci
i386         randconfig-2103-20261229    clang-23   cocci
i386         randconfig-2103-20261229    gcc-14     cocci
i386         randconfig-2104-20261229    clang-23   cocci
i386         randconfig-2104-20261229    gcc-14     cocci
i386         randconfig-2105-20261229    clang-23   cocci
i386         randconfig-2200-20261229    clang-23   smatch
i386         randconfig-2300-20261229    gcc-12     sparse
i386         randconfig-2300-20261229    gcc-14     sparse
i386         randconfig-2301-20261229    clang-23   sparse
i386         randconfig-2301-20261229    gcc-12     sparse
i386         randconfig-2302-20261229    gcc-12     sparse
i386        randconfig-r2104-20261229    clang-24   cocci
i386        randconfig-r2105-20261229    clang-24   cocci
i386        randconfig-r2108-20261229    gcc-8.5.0  cocci
i386        randconfig-r2300-20261229    gcc-8.5.0  sparse
i386        randconfig-r2302-20261229    gcc-12.5.0 sparse
i386        randconfig-r2305-20261229    gcc-8.5.0  sparse
i386        randconfig-r2307-20261229    gcc-8.5.0  sparse
i386        randconfig-r2309-20261229    gcc-8.5.0  sparse
i386        randconfig-r2309-20261229    gcc-9.5.0  sparse
i386        randconfig-r2310-20261229    gcc-16.2.0 sparse
i386        randconfig-r2311-20261229    gcc-16.2.0 sparse
loongarch                allmodconfig    clang-24
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    gcc-16.2.0
loongarch    randconfig-2200-20261229    clang-19   smatch
loongarch   randconfig-r2100-20261229    gcc-12.5.0 cocci
loongarch   randconfig-r2109-20261229    clang-24   cocci
loongarch   randconfig-r2109-20261229    gcc-8.5.0  cocci
loongarch   randconfig-r2304-20261229    gcc-8.5.0  sparse
loongarch   randconfig-r2305-20261229    gcc-8.5.0  sparse
loongarch   randconfig-r2306-20261229    gcc-16.2.0 sparse
m68k                     allmodconfig    gcc-16.2.0
m68k                      allnoconfig    gcc-16.2.0
m68k               bvme6000_defconfig    gcc-16.2.0
m68k                        defconfig    gcc-16.2.0
m68k               m5275evb_defconfig    gcc-16.2.0
m68k                m5307c3_defconfig    gcc-16.2.0
m68k               m5329evb_defconfig    gcc-16.2.0
m68k                mvme16x_defconfig    gcc-16.2.0
m68k        randconfig-r2103-20261229    clang-20   cocci
m68k        randconfig-r2107-20261229    gcc-8.5.0  cocci
m68k        randconfig-r2109-20261229    gcc-8.5.0  cocci
m68k        randconfig-r2111-20261229    gcc-8.5.0  cocci
m68k        randconfig-r2300-20261229    gcc-8.5.0  sparse
m68k        randconfig-r2311-20261229    gcc-8.5.0  sparse
microblaze                allnoconfig    gcc-16.2.0
microblaze               allyesconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze              mmu_defconfig    gcc-16.2.0
microblaze   randconfig-2200-20261229    gcc-15.3.0 smatch
microblaze  randconfig-r2102-20261229    gcc-12.5.0 cocci
microblaze  randconfig-r2105-20261229    clang-19   cocci
microblaze  randconfig-r2302-20261229    gcc-12.5.0 sparse
microblaze  randconfig-r2309-20261229    gcc-14     sparse
microblaze  randconfig-r2310-20261229    gcc-9.5.0  sparse
mips                     allmodconfig    gcc-16.2.0
mips                      allnoconfig    gcc-16.2.0
mips                     allyesconfig    gcc-16.2.0
mips                  ath25_defconfig    gcc-16.2.0
mips          cavium_octeon_defconfig    gcc-16.2.0
mips          decstation_64_defconfig    clang-24
mips                   ip27_defconfig    clang-24
mips               lemote2f_defconfig    gcc-16.2.0
mips                maltaup_defconfig    gcc-16.2.0
mips              pic32mzda_defconfig    gcc-16.2.0
mips                qi_lb60_defconfig    gcc-16.2.0
mips         randconfig-2000-20261229    gcc-13.5.0
mips         randconfig-2001-20261229    gcc-13.5.0
mips         randconfig-2002-20261229    gcc-13.5.0
mips         randconfig-2200-20261229    gcc-9.5.0  smatch
mips        randconfig-r2100-20261229    clang-24   cocci
mips        randconfig-r2101-20261229    gcc-12.5.0 cocci
mips        randconfig-r2107-20261229    gcc-8.5.0  cocci
mips        randconfig-r2109-20261229    gcc-11.5.0 cocci
mips        randconfig-r2301-20261229    gcc-12.5.0 sparse
mips        randconfig-r2305-20261229    clang-24   sparse
mips        randconfig-r2308-20261229    clang-23   sparse
mips        randconfig-r2310-20261229    gcc-14     sparse
nios2                 3c120_defconfig    clang-19
nios2                    allmodconfig    gcc-16.2.0
nios2                     allnoconfig    gcc-16.2.0
nios2                       defconfig    gcc-16.2.0
nios2        randconfig-2200-20261229    gcc-11.5.0 smatch
nios2       randconfig-r2108-20261229    gcc-8.5.0  cocci
nios2       randconfig-r2111-20261229    gcc-11.5.0 cocci
nios2       randconfig-r2302-20261229    gcc-8.5.0  sparse
nios2       randconfig-r2308-20261229    gcc-9.5.0  sparse
nios2       randconfig-r2311-20261229    gcc-14     sparse
openrisc                 allmodconfig    gcc-16.2.0
openrisc                  allnoconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc            or1ksim_defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261229    gcc-13.5.0
openrisc     randconfig-2001-20261229    gcc-13.5.0
openrisc     randconfig-2002-20261229    gcc-13.5.0
openrisc     randconfig-2200-20261229    gcc-16.2.0 smatch
openrisc    randconfig-r2101-20261229    clang-19   cocci
openrisc    randconfig-r2103-20261229    gcc-14.4.0 cocci
openrisc    randconfig-r2104-20261229    clang-20   cocci
openrisc    randconfig-r2105-20261229    gcc-12.5.0 cocci
openrisc    randconfig-r2106-20261229    clang-24   cocci
openrisc    randconfig-r2108-20261229    clang-24   cocci
openrisc    randconfig-r2301-20261229    gcc-14     sparse
openrisc    randconfig-r2306-20261229    gcc-14     sparse
openrisc    randconfig-r2306-20261229    gcc-9.5.0  sparse
openrisc    randconfig-r2308-20261229    gcc-16.2.0 sparse
openrisc    randconfig-r2311-20261229    gcc-9.5.0  sparse
openrisc               virt_defconfig    gcc-16.2.0
parisc                   allmodconfig    gcc-16.2.0
parisc                    allnoconfig    gcc-16.2.0
parisc                   allyesconfig    clang-24
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2200-20261229    gcc-9.5.0  smatch
parisc      randconfig-r2105-20261229    gcc-14.4.0 cocci
parisc      randconfig-r2106-20261229    gcc-8.5.0  cocci
parisc      randconfig-r2109-20261229    gcc-8.5.0  cocci
parisc      randconfig-r2300-20261229    gcc-14     sparse
parisc      randconfig-r2303-20261229    gcc-12.5.0 sparse
parisc      randconfig-r2306-20261229    gcc-15.3.0 sparse
parisc      randconfig-r2307-20261229    gcc-16.2.0 sparse
parisc      randconfig-r2309-20261229    gcc-16.2.0 sparse
parisc64                    defconfig    gcc-16.2.0
powerpc                  allmodconfig    gcc-16.2.0
powerpc                   allnoconfig    gcc-16.2.0
powerpc             asp8347_defconfig    gcc-16.2.0
powerpc              chrp32_defconfig    gcc-16.2.0
powerpc               ebony_defconfig    gcc-16.2.0
powerpc               eiger_defconfig    gcc-16.2.0
powerpc            ge_imp3a_defconfig    clang-24
powerpc          iss476-smp_defconfig    clang-24
powerpc              katmai_defconfig    clang-24
powerpc              katmai_defconfig    gcc-16.2.0
powerpc             mpc512x_defconfig    gcc-16.2.0
powerpc         mpc832x_rdb_defconfig    clang-19
powerpc             ppa8548_defconfig    clang-19
powerpc             rainier_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261229    gcc-8.5.0
powerpc      randconfig-2001-20261229    gcc-8.5.0
powerpc      randconfig-2002-20261229    gcc-8.5.0
powerpc     randconfig-r2102-20261229    clang-19   cocci
powerpc     randconfig-r2103-20261229    gcc-8.5.0  cocci
powerpc     randconfig-r2104-20261229    clang-19   cocci
powerpc     randconfig-r2106-20261229    gcc-8.5.0  cocci
powerpc     randconfig-r2111-20261229    clang-24   cocci
powerpc     randconfig-r2301-20261229    clang-24   sparse
powerpc             redwood_defconfig    gcc-16.2.0
powerpc             sequoia_defconfig    clang-24
powerpc             taishan_defconfig    clang-24
powerpc             tqm8555_defconfig    clang-19
powerpc64    randconfig-2000-20261229    gcc-8.5.0
powerpc64    randconfig-2001-20261229    gcc-8.5.0
powerpc64    randconfig-2002-20261229    gcc-8.5.0
powerpc64    randconfig-2200-20261229    clang-24   smatch
powerpc64   randconfig-r2100-20261229    gcc-14.4.0 cocci
powerpc64   randconfig-r2101-20261229    clang-24   cocci
riscv                    allmodconfig    clang-24
riscv                     allnoconfig    gcc-16.2.0
riscv                       defconfig    clang-19
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2006-20261229    gcc-11.5.0
riscv        randconfig-2007-20261229    gcc-11.5.0
riscv        randconfig-2200-20261229    clang-24   smatch
riscv       randconfig-r2103-20261229    clang-19   cocci
riscv       randconfig-r2106-20261229    clang-24   cocci
riscv       randconfig-r2109-20261229    clang-24   cocci
riscv       randconfig-r2305-20261229    gcc-12.5.0 sparse
riscv       randconfig-r2306-20261229    clang-23   sparse
riscv       randconfig-r2308-20261229    gcc-8.5.0  sparse
riscv       randconfig-r2309-20261229    gcc-15.3.0 sparse
riscv       randconfig-r2310-20261229    gcc-8.5.0  sparse
riscv       randconfig-r2311-20261229    gcc-15.3.0 sparse
s390                     allmodconfig    clang-24
s390                      allnoconfig    gcc-16.2.0
s390                     allyesconfig    gcc-16.2.0
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261229    gcc-10.5.0
s390         randconfig-2001-20261229    gcc-10.5.0
s390         randconfig-2002-20261229    gcc-10.5.0
s390         randconfig-2003-20261229    gcc-10.5.0
s390         randconfig-2004-20261229    gcc-10.5.0
s390         randconfig-2005-20261229    gcc-10.5.0
s390         randconfig-2006-20261229    gcc-11.5.0
s390         randconfig-2007-20261229    gcc-11.5.0
s390         randconfig-2200-20261229    gcc-8.5.0  smatch
s390        randconfig-r2103-20261229    clang-24   cocci
s390        randconfig-r2111-20261229    gcc-8.5.0  cocci
s390        randconfig-r2303-20261229    clang-24   sparse
s390        randconfig-r2305-20261229    gcc-14     sparse
s390        randconfig-r2307-20261229    clang-23   sparse
sh                       alldefconfig    gcc-16.2.0
sh                       allmodconfig    gcc-14
sh                        allnoconfig    gcc-16.2.0
sh                       allyesconfig    clang-24
sh                          defconfig    clang-24
sh                     espt_defconfig    gcc-16.2.0
sh                  kfr2r09_defconfig    gcc-16.2.0
sh                  polaris_defconfig    gcc-16.2.0
sh           randconfig-2000-20261229    gcc-15.3.0
sh           randconfig-2001-20261229    gcc-15.3.0
sh           randconfig-2002-20261229    gcc-15.3.0
sh           randconfig-2003-20261229    gcc-15.3.0
sh           randconfig-2004-20261229    gcc-15.3.0
sh           randconfig-2005-20261229    gcc-15.3.0
sh           randconfig-2006-20261229    gcc-11.5.0
sh           randconfig-2007-20261229    gcc-11.5.0
sh           randconfig-2200-20261229    gcc-11.5.0 smatch
sh          randconfig-r2307-20261229    gcc-9.5.0  sparse
sh                  sdk7780_defconfig    gcc-16.2.0
sh           secureedge5410_defconfig    gcc-16.2.0
sh           sh7724_generic_defconfig    gcc-16.2.0
sparc                     allnoconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc       randconfig-r2103-20261229    gcc-8.5.0  cocci
sparc       randconfig-r2106-20261229    gcc-8.5.0  cocci
sparc       randconfig-r2301-20261229    gcc-12.5.0 sparse
sparc       randconfig-r2301-20261229    gcc-8.5.0  sparse
sparc       randconfig-r2304-20261229    clang-24   sparse
sparc       randconfig-r2306-20261229    gcc-8.5.0  sparse
sparc       randconfig-r2308-20261229    gcc-15.3.0 sparse
sparc64                  allmodconfig    gcc-16.2.0
sparc64                     defconfig    clang-24
sparc64      randconfig-2200-20261229    gcc-14.4.0 smatch
sparc64     randconfig-r2100-20261229    clang-20   cocci
sparc64     randconfig-r2101-20261229    clang-20   cocci
sparc64     randconfig-r2101-20261229    gcc-14.4.0 cocci
sparc64     randconfig-r2107-20261229    gcc-8.5.0  cocci
sparc64     randconfig-r2108-20261229    gcc-8.5.0  cocci
sparc64     randconfig-r2110-20261229    gcc-8.5.0  cocci
sparc64     randconfig-r2300-20261229    clang-24   sparse
sparc64     randconfig-r2303-20261229    gcc-12.5.0 sparse
sparc64     randconfig-r2311-20261229    gcc-8.5.0  sparse
um                       allmodconfig    clang-24
um                        allnoconfig    gcc-16.2.0
um                       allyesconfig    gcc-14
um                          defconfig    clang-24
um                     i386_defconfig    clang-24
um           randconfig-2200-20261229    gcc-14     smatch
um          randconfig-r2111-20261229    clang-24   cocci
um          randconfig-r2304-20261229    gcc-14     sparse
um          randconfig-r2307-20261229    gcc-14     sparse
um                   x86_64_defconfig    clang-24
x86_64                   allmodconfig    gcc-14
x86_64                    allnoconfig    gcc-16.2.0
x86_64                   allyesconfig    gcc-14
x86_64                      defconfig    clang-24
x86_64                      defconfig    gcc-14
x86_64                          kexec    gcc-14
x86_64       randconfig-2000-20261229    clang-23
x86_64       randconfig-2000-20261229    gcc-13
x86_64       randconfig-2001-20261229    clang-23
x86_64       randconfig-2001-20261229    gcc-14
x86_64       randconfig-2002-20261229    clang-23
x86_64       randconfig-2003-20261229    clang-23
x86_64       randconfig-2004-20261229    clang-23
x86_64       randconfig-2005-20261229    clang-23
x86_64       randconfig-2006-20261229    clang-23
x86_64       randconfig-2006-20261229    gcc-14
x86_64       randconfig-2007-20261229    clang-23
x86_64       randconfig-2007-20261229    gcc-14
x86_64       randconfig-2008-20261229    clang-23
x86_64       randconfig-2008-20261229    gcc-14
x86_64       randconfig-2009-20261229    clang-23
x86_64       randconfig-2009-20261229    gcc-14
x86_64       randconfig-2010-20261229    clang-23
x86_64       randconfig-2010-20261229    gcc-14
x86_64       randconfig-2011-20261229    gcc-14
x86_64       randconfig-2100-20261229    gcc-14     cocci
x86_64       randconfig-2101-20261229    gcc-12     cocci
x86_64       randconfig-2101-20261229    gcc-14     cocci
x86_64       randconfig-2102-20261229    clang-23   cocci
x86_64       randconfig-2102-20261229    gcc-14     cocci
x86_64       randconfig-2103-20261229    gcc-14     cocci
x86_64       randconfig-2104-20261229    gcc-14     cocci
x86_64       randconfig-2105-20261229    gcc-14     cocci
x86_64       randconfig-2200-20261229    gcc-14     smatch
x86_64       randconfig-2300-20261229    clang-23   sparse
x86_64       randconfig-2300-20261229    gcc-12     sparse
x86_64       randconfig-2301-20261229    clang-23   sparse
x86_64       randconfig-2301-20261229    gcc-12     sparse
x86_64       randconfig-2302-20261229    gcc-12     sparse
x86_64       randconfig-2302-20261229    gcc-14     sparse
x86_64      randconfig-r2105-20261229    gcc-8.5.0  cocci
x86_64      randconfig-r2106-20261229    gcc-11.5.0 cocci
x86_64      randconfig-r2108-20261229    gcc-11.5.0 cocci
x86_64      randconfig-r2108-20261229    gcc-14     cocci
x86_64      randconfig-r2110-20261229    gcc-8.5.0  cocci
x86_64      randconfig-r2300-20261229    gcc-12.5.0 sparse
x86_64      randconfig-r2302-20261229    gcc-14     sparse
x86_64      randconfig-r2310-20261229    gcc-15.3.0 sparse
x86_64                       rhel-9.9    gcc-14
x86_64                   rhel-9.9-bpf    clang-23
x86_64                  rhel-9.9-func    gcc-14
x86_64            rhel-9.9-kselftests    gcc-14
x86_64                 rhel-9.9-kunit    clang-23
x86_64                   rhel-9.9-ltp    clang-23
x86_64                  rhel-9.9-rust    clang-23
xtensa                    allnoconfig    gcc-16.2.0
xtensa                   allyesconfig    gcc-16.2.0
xtensa       randconfig-2200-20261229    gcc-13.5.0 smatch
xtensa      randconfig-r2104-20261229    gcc-14.4.0 cocci
xtensa      randconfig-r2111-20261229    gcc-8.5.0  cocci
xtensa      randconfig-r2300-20261229    gcc-12.5.0 sparse
xtensa      randconfig-r2302-20261229    gcc-8.5.0  sparse
xtensa      randconfig-r2304-20261229    gcc-12.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
