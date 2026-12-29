Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798582288;
	b=mXFbsh80IRPQ4bWsKzCYe/bQQVQRCgJi3i13I5DsV0Vt3wZs9t1yybrCbRz9JDuOtBzf
	 8pzadCtXfWCeNNqvSlnkW6amjIRDHAoFSifizKoC2MXLNUUjImPLLhR55fwDQjHmvPlL0
	 9hXG68ubvWjkF/wL2eZEwF8y9DJza0oId0JPBZ3IFtU7D5WaMrbqV+4oL1oI5ma5t7yU8
	 TMfnLaqCJYIdseA3XKigyl1zMzWYF3UKq5Usm3ywrqEEkLXYsCYz1ZWTtDZFZkReMxq6l
	 MdTKn/brAiqhCUatEk5W3WKwG1zzW5EtGE7+wRUeZJtq8A1SQJtdWoQqXUB+77S+/Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798582288;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=kWwWKHUUv5Hq5ZDlRiGvwXWl+g8CHEBvjoGzsbyBWws=;
	b=n9dSTwfcfI1UtBamJa/4nOefydRnU2i+V3R4C3Z+c3vspFjdfdubzzBYDElcMF1OGi9N
	 qAKGFLMnd+0Cpe5hwiAxBrYlGfa6n+LKaqG868TbP1rv9taDeGGTQuI4qHauftAEbvobF
	 ndnOze1lPpjnMktEi+pFGfHBPXur+77Jz5A7/uWBZM0BjvEdbyz0udmovB8g8oLY49nlM
	 Ql/sTzjHjt7vY+At/6Xahl+xOYBd2yn6OYsu34r51bun6PRL8doG+/hszpywjgMkPpw4+
	 wmYyxqGZMG6z9ApMDome7w317cOZMGLCTezXOJq0Cb3exOsD6hXG32dVu89riLBz5Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lZlfiJiW;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EFD0606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 22:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EFD0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lZlfiJiW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798582288; x=1830118288;
  h=date:from:to:cc:subject:message-id;
  bh=GYigZZUBSz2TRubb8OJ0MSWEKvbfV2RBCHcvrPby/bw=;
  b=lZlfiJiWF4iqr+CMSgg+sDLW0Hx0fEL/KuwkAM0aOvG5Ygm142Owy6nh
   QN0RiY5Pyg6BsSC7iWI3GNVJYCn+oRshCDThthnW7lK8iVwWyULK0+X5v
   ov3Q3809RkaEEGWWupYjykqINwzzbvapvcLOaOOpS+t9tK+7YIL9ldCG8
   MtYT9NJBRyofJTflDoX+wOg/eSphu13JUfTCWsfZ88OpfxDRRWyI5D5pe
   ZUOHlap1REBTta6K7QdNDX23UVbu2dOk5D6CX8F7gmdhi0TO8zY4e66TU
   ySYATqrZcWLVLa9z1iwnYt6IWdokxK90iD89po5g9dz6aibIpAC0QNw5X
   w==;
X-CSE-ConnectionGUID: h6gJbhBbTL2N85MLDMTTtw==
X-CSE-MsgGUID: CkAUoSvzT5eL5J/s7yC/yg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="398722"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="398722"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 14:11:27 -0800
X-CSE-ConnectionGUID: KaZWbdyNS321OONMiZBEzA==
X-CSE-MsgGUID: h98y8jSIRpawCT+FR1puAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="22198390"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by fmviesa012.fm.intel.com with ESMTP; 29 Dec 2026 14:11:25 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xifPf-00000000IPC-1jph;
	Tue, 29 Dec 2026 22:11:23 +0000
Date: Wed, 30 Dec 2026 06:10:26 +0800
From: kernel test robot <lkp@intel.com>
To: Johannes Berg <johannes.berg@intel.com>
Cc: linux-wireless@vger.kernel.org
Subject: [wireless:main] BUILD SUCCESS WITH UNVERIFIED WARNING
 8a4df7805a923c5064cfbd342a3a37816f262368
Message-ID: <20261230061026.SCD1CyNT-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless.git main
branch HEAD: 8a4df7805a923c5064cfbd342a3a37816f262368  wifi: mac80211: free add_links_data when ML reconf rejects all links

Unverified Warning (likely false positive, kindly check if interested):

    https://lore.kernel.org/oe-kbuild/20261229101755.k17cXcIB-lkp@intel.com

    drivers/net/wireless/st/cw1200/sta.c:1385:1-20: __cw1200_do_unjoin() asserts &priv->conf_mutex is held but lacks __must_hold(&priv->conf_mutex) or __must_hold_shared(&priv->conf_mutex)

Warning ids grouped by kconfigs:

recent_errors
`-- x86_64-randconfig-2102-20261229
    `-- drivers-net-wireless-st-cw1200-sta.c:__cw1200_do_unjoin()-asserts-priv-conf_mutex-is-held-but-lacks-__must_hold(-priv-conf_mutex)-or-__must_hold_shared(-priv-conf_mutex)

elapsed time: 1537m

configs tested: 394
configs skipped: 2

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                    allyesconfig    gcc-14
alpha                       defconfig    clang-22
alpha        randconfig-2000-20261229    gcc-8.5.0
alpha        randconfig-2001-20261229    gcc-11.5.0
alpha        randconfig-2200-20261229    gcc-11.5.0 smatch
alpha       randconfig-r2100-20261229    gcc-9.5.0  cocci
alpha       randconfig-r2107-20261229    gcc-8.5.0  cocci
alpha       randconfig-r2110-20261229    gcc-11.5.0 cocci
alpha       randconfig-r2110-20261229    gcc-8.5.0  cocci
arc                       allnoconfig    gcc-16.2.0
arc                         defconfig    clang-22
arc          randconfig-2000-20261229    gcc-9.5.0
arc          randconfig-2001-20261229    gcc-11.5.0
arc          randconfig-2002-20261229    gcc-8.5.0
arc          randconfig-2003-20261229    gcc-8.5.0
arc          randconfig-2004-20261229    gcc-8.5.0
arc          randconfig-2005-20261229    gcc-11.5.0
arc          randconfig-2006-20261229    gcc-8.5.0
arc          randconfig-2007-20261229    gcc-8.5.0
arc          randconfig-2200-20261229    gcc-11.5.0 smatch
arc         randconfig-r2100-20261229    clang-19   cocci
arc         randconfig-r2101-20261229    gcc-12.5.0 cocci
arc         randconfig-r2102-20261229    gcc-14.4.0 cocci
arc         randconfig-r2110-20261229    gcc-8.5.0  cocci
arc         randconfig-r2304-20261229    gcc-8.5.0  sparse
arm                       allnoconfig    gcc-16.2.0
arm                         defconfig    clang-22
arm                  exynos_defconfig    gcc-16.2.0
arm                  gemini_defconfig    clang-19
arm                     mxs_defconfig    clang-19
arm                     mxs_defconfig    gcc-16.2.0
arm                  pxa168_defconfig    gcc-16.2.0
arm          randconfig-2000-20261229    gcc-11.5.0
arm          randconfig-2001-20261229    gcc-10.5.0
arm          randconfig-2002-20261229    clang-24
arm          randconfig-2003-20261229    gcc-8.5.0
arm          randconfig-2004-20261229    gcc-8.5.0
arm          randconfig-2005-20261229    gcc-8.5.0
arm          randconfig-2006-20261229    gcc-8.5.0
arm          randconfig-2200-20261229    gcc-8.5.0  smatch
arm         randconfig-r2104-20261229    gcc-8.5.0  cocci
arm         randconfig-r2107-20261229    gcc-11.5.0 cocci
arm         randconfig-r2303-20261229    gcc-14     sparse
arm         randconfig-r2303-20261229    gcc-8.5.0  sparse
arm         randconfig-r2308-20261229    gcc-14     sparse
arm         randconfig-r2310-20261229    gcc-8.5.0  sparse
arm                   sama7_defconfig    clang-19
arm            vt8500_v6_v7_defconfig    clang-24
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    clang-22
arm64        randconfig-2000-20261229    clang-21
arm64        randconfig-2001-20261229    clang-19
arm64        randconfig-2002-20261229    clang-17
arm64        randconfig-2003-20261229    gcc-16.2.0
arm64        randconfig-2004-20261229    gcc-8.5.0
arm64        randconfig-2005-20261229    clang-24
arm64        randconfig-2006-20261229    clang-24
arm64        randconfig-2200-20261229    clang-23   smatch
arm64       randconfig-r2101-20261229    gcc-8.5.0  cocci
arm64       randconfig-r2103-20261229    gcc-12.5.0 cocci
arm64       randconfig-r2105-20261229    gcc-8.5.0  cocci
arm64       randconfig-r2108-20261229    gcc-8.5.0  cocci
arm64       randconfig-r2110-20261229    gcc-13.5.0 cocci
arm64       randconfig-r2305-20261229    gcc-12.5.0 sparse
csky                     allmodconfig    gcc-16.2.0
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    clang-22
csky         randconfig-2000-20261229    gcc-9.5.0
csky         randconfig-2001-20261229    gcc-11.5.0
csky         randconfig-2002-20261229    gcc-9.5.0
csky         randconfig-2003-20261229    gcc-15.3.0
csky         randconfig-2200-20261229    gcc-15.3.0 smatch
csky        randconfig-r2100-20261229    gcc-8.5.0  cocci
csky        randconfig-r2102-20261229    gcc-8.5.0  cocci
csky        randconfig-r2104-20261229    gcc-12.5.0 cocci
csky        randconfig-r2106-20261229    gcc-8.5.0  cocci
csky        randconfig-r2303-20261229    gcc-16.2.0 sparse
csky        randconfig-r2307-20261229    gcc-15.3.0 sparse
csky        randconfig-r2309-20261229    gcc-8.5.0  sparse
hexagon                  alldefconfig    gcc-16.2.0
hexagon                  allmodconfig    gcc-14
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261229    clang-24
hexagon      randconfig-2001-20261229    clang-21
hexagon      randconfig-2002-20261229    clang-24
hexagon      randconfig-2003-20261229    clang-17
hexagon      randconfig-2200-20261229    clang-17   smatch
hexagon     randconfig-r2307-20261229    gcc-8.5.0  sparse
i386                     allmodconfig    gcc-14
i386                      allnoconfig    gcc-16.2.0
i386                     allyesconfig    gcc-14
i386                        defconfig    clang-22
i386         randconfig-2000-20261229    clang-23
i386         randconfig-2001-20261229    clang-23
i386         randconfig-2002-20261229    clang-23
i386         randconfig-2003-20261229    gcc-14
i386         randconfig-2004-20261229    clang-23
i386         randconfig-2005-20261229    clang-23
i386         randconfig-2006-20261229    gcc-13
i386         randconfig-2007-20261229    clang-23
i386         randconfig-2008-20261229    clang-23
i386         randconfig-2009-20261229    clang-23
i386         randconfig-2010-20261229    gcc-14
i386         randconfig-2011-20261229    clang-23
i386         randconfig-2012-20261229    clang-23
i386         randconfig-2100-20261229    clang-23   cocci
i386         randconfig-2101-20261229    gcc-14     cocci
i386         randconfig-2102-20261229    gcc-14     cocci
i386         randconfig-2103-20261229    gcc-14     cocci
i386         randconfig-2104-20261229    gcc-14     cocci
i386         randconfig-2105-20261229    clang-23   cocci
i386         randconfig-2200-20261229    clang-23   smatch
i386         randconfig-2300-20261229    gcc-14     sparse
i386         randconfig-2301-20261229    clang-23   sparse
i386         randconfig-2302-20261229    gcc-12     sparse
i386        randconfig-r2103-20261229    clang-23   cocci
i386        randconfig-r2300-20261229    gcc-8.5.0  sparse
i386        randconfig-r2309-20261229    gcc-9.5.0  sparse
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261229    clang-18
loongarch    randconfig-2001-20261229    clang-23
loongarch    randconfig-2002-20261229    gcc-16.2.0
loongarch    randconfig-2003-20261229    clang-19
loongarch    randconfig-2200-20261229    clang-19   smatch
loongarch   randconfig-r2100-20261229    gcc-12.5.0 cocci
loongarch   randconfig-r2302-20261229    clang-18   sparse
loongarch   randconfig-r2305-20261229    gcc-8.5.0  sparse
m68k                     allmodconfig    gcc-16.2.0
m68k                      allnoconfig    gcc-16.2.0
m68k               bvme6000_defconfig    gcc-16.2.0
m68k                        defconfig    gcc-16.2.0
m68k                m5307c3_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261229    gcc-16.2.0
m68k         randconfig-2001-20261229    gcc-10.5.0
m68k         randconfig-2200-20261229    gcc-14.4.0 smatch
m68k        randconfig-r2102-20261229    gcc-13.5.0 cocci
m68k        randconfig-r2107-20261229    gcc-8.5.0  cocci
m68k        randconfig-r2109-20261229    gcc-8.5.0  cocci
m68k        randconfig-r2111-20261229    gcc-8.5.0  cocci
m68k        randconfig-r2309-20261229    gcc-8.5.0  sparse
m68k        randconfig-r2311-20261229    gcc-8.5.0  sparse
microblaze                allnoconfig    gcc-16.2.0
microblaze               allyesconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261229    gcc-13.5.0
microblaze   randconfig-2001-20261229    gcc-11.5.0
microblaze   randconfig-2200-20261229    gcc-15.3.0 smatch
microblaze  randconfig-r2102-20261229    gcc-12.5.0 cocci
microblaze  randconfig-r2105-20261229    clang-19   cocci
microblaze  randconfig-r2302-20261229    gcc-12.5.0 sparse
microblaze  randconfig-r2304-20261229    gcc-11.5.0 sparse
microblaze  randconfig-r2309-20261229    gcc-14     sparse
microblaze  randconfig-r2310-20261229    gcc-9.5.0  sparse
microblaze  randconfig-r2311-20261229    gcc-10.5.0 sparse
mips                     allmodconfig    gcc-16.2.0
mips                      allnoconfig    gcc-16.2.0
mips                     allyesconfig    gcc-16.2.0
mips          cavium_octeon_defconfig    gcc-16.2.0
mips          decstation_64_defconfig    clang-24
mips                   ip27_defconfig    clang-24
mips               lemote2f_defconfig    gcc-16.2.0
mips             loongson2k_defconfig    gcc-16.2.0
mips                  malta_defconfig    gcc-16.2.0
mips                maltaup_defconfig    gcc-16.2.0
mips                qi_lb60_defconfig    gcc-16.2.0
mips         randconfig-2000-20261229    clang-24
mips         randconfig-2001-20261229    clang-24
mips         randconfig-2002-20261229    gcc-15.3.0
mips         randconfig-2200-20261229    gcc-9.5.0  smatch
mips        randconfig-r2101-20261229    gcc-12.5.0 cocci
mips        randconfig-r2107-20261229    clang-23   cocci
mips        randconfig-r2109-20261229    gcc-11.5.0 cocci
mips        randconfig-r2310-20261229    gcc-14     sparse
nios2                 3c120_defconfig    clang-19
nios2                     allnoconfig    gcc-16.2.0
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261229    gcc-8.5.0
nios2        randconfig-2001-20261229    gcc-11.5.0
nios2        randconfig-2002-20261229    gcc-9.5.0
nios2        randconfig-2003-20261229    gcc-11.5.0
nios2        randconfig-2200-20261229    gcc-11.5.0 smatch
nios2       randconfig-r2108-20261229    gcc-8.5.0  cocci
nios2       randconfig-r2109-20261229    gcc-11.5.0 cocci
nios2       randconfig-r2111-20261229    gcc-11.5.0 cocci
nios2       randconfig-r2302-20261229    gcc-8.5.0  sparse
nios2       randconfig-r2308-20261229    gcc-9.5.0  sparse
nios2       randconfig-r2311-20261229    gcc-14     sparse
openrisc                  allnoconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc            or1ksim_defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261229    gcc-13.5.0
openrisc     randconfig-2001-20261229    gcc-11.5.0
openrisc     randconfig-2002-20261229    gcc-13.5.0
openrisc     randconfig-2200-20261229    gcc-16.2.0 smatch
openrisc    randconfig-r2101-20261229    clang-19   cocci
openrisc    randconfig-r2103-20261229    gcc-14.4.0 cocci
openrisc    randconfig-r2105-20261229    gcc-12.5.0 cocci
openrisc    randconfig-r2301-20261229    gcc-14     sparse
openrisc    randconfig-r2306-20261229    gcc-14     sparse
openrisc    randconfig-r2306-20261229    gcc-9.5.0  sparse
openrisc    randconfig-r2311-20261229    gcc-9.5.0  sparse
openrisc               virt_defconfig    gcc-16.2.0
parisc                   allmodconfig    gcc-16.2.0
parisc                    allnoconfig    gcc-16.2.0
parisc                   allyesconfig    clang-24
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261229    gcc-15.3.0
parisc       randconfig-2001-20261229    gcc-8.5.0
parisc       randconfig-2002-20261229    gcc-11.5.0
parisc       randconfig-2003-20261229    gcc-8.5.0
parisc       randconfig-2200-20261229    gcc-9.5.0  smatch
parisc      randconfig-r2105-20261229    gcc-14.4.0 cocci
parisc      randconfig-r2109-20261229    gcc-8.5.0  cocci
parisc      randconfig-r2300-20261229    gcc-14     sparse
parisc      randconfig-r2306-20261229    gcc-15.3.0 sparse
parisc64                    defconfig    gcc-16.2.0
powerpc                  allmodconfig    gcc-16.2.0
powerpc                   allnoconfig    gcc-16.2.0
powerpc             asp8347_defconfig    clang-17
powerpc            ge_imp3a_defconfig    clang-24
powerpc          iss476-smp_defconfig    clang-24
powerpc              katmai_defconfig    clang-24
powerpc              katmai_defconfig    gcc-16.2.0
powerpc           motionpro_defconfig    clang-21
powerpc         mpc832x_rdb_defconfig    clang-19
powerpc             ppa8548_defconfig    clang-19
powerpc             rainier_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261229    clang-19
powerpc      randconfig-2001-20261229    clang-21
powerpc      randconfig-2002-20261229    clang-23
powerpc      randconfig-2003-20261229    gcc-10.5.0
powerpc      randconfig-2004-20261229    clang-24
powerpc      randconfig-2200-20261229    clang-24   smatch
powerpc     randconfig-r2102-20261229    clang-19   cocci
powerpc     randconfig-r2103-20261229    gcc-8.5.0  cocci
powerpc     randconfig-r2104-20261229    clang-19   cocci
powerpc     randconfig-r2106-20261229    gcc-8.5.0  cocci
powerpc             redwood_defconfig    gcc-16.2.0
powerpc             sequoia_defconfig    clang-24
powerpc             taishan_defconfig    clang-24
powerpc             tqm8555_defconfig    clang-19
powerpc64    randconfig-2000-20261229    gcc-8.5.0
powerpc64    randconfig-2001-20261229    clang-17
powerpc64    randconfig-2002-20261229    gcc-8.5.0
powerpc64    randconfig-2003-20261229    gcc-12.5.0
powerpc64    randconfig-2004-20261229    clang-17
powerpc64    randconfig-2200-20261229    clang-24   smatch
powerpc64   randconfig-r2100-20261229    gcc-14.4.0 cocci
riscv                     allnoconfig    gcc-16.2.0
riscv                       defconfig    clang-19
riscv                       defconfig    clang-19
riscv        randconfig-2000-20261229    clang-24
riscv        randconfig-2001-20261229    gcc-10.5.0
riscv        randconfig-2002-20261229    gcc-16.2.0
riscv        randconfig-2003-20261229    gcc-8.5.0
riscv        randconfig-2004-20261229    gcc-16.2.0
riscv        randconfig-2005-20261229    gcc-10.5.0
riscv        randconfig-2006-20261229    clang-24
riscv        randconfig-2007-20261229    clang-17
riscv        randconfig-2200-20261229    clang-24   smatch
riscv       randconfig-r2103-20261229    clang-19   cocci
riscv       randconfig-r2308-20261229    gcc-8.5.0  sparse
riscv       randconfig-r2309-20261229    gcc-15.3.0 sparse
riscv       randconfig-r2311-20261229    gcc-15.3.0 sparse
s390                     allmodconfig    clang-24
s390                      allnoconfig    gcc-16.2.0
s390                     allyesconfig    gcc-16.2.0
s390                        defconfig    clang-23
s390         randconfig-2000-20261229    gcc-8.5.0
s390         randconfig-2001-20261229    gcc-14.4.0
s390         randconfig-2002-20261229    gcc-8.5.0
s390         randconfig-2003-20261229    gcc-14.4.0
s390         randconfig-2004-20261229    clang-24
s390         randconfig-2005-20261229    gcc-10.5.0
s390         randconfig-2006-20261229    clang-17
s390         randconfig-2007-20261229    clang-24
s390         randconfig-2200-20261229    gcc-8.5.0  smatch
s390        randconfig-r2111-20261229    gcc-8.5.0  cocci
s390        randconfig-r2305-20261229    clang-24   sparse
s390        randconfig-r2305-20261229    gcc-14     sparse
sh                       alldefconfig    gcc-16.2.0
sh                       allmodconfig    gcc-14
sh                        allnoconfig    gcc-16.2.0
sh                       allyesconfig    clang-24
sh                          defconfig    gcc-16.2.0
sh                  r7780mp_defconfig    gcc-16.2.0
sh           randconfig-2000-20261229    gcc-16.2.0
sh           randconfig-2001-20261229    gcc-15.3.0
sh           randconfig-2002-20261229    gcc-16.2.0
sh           randconfig-2003-20261229    gcc-15.3.0
sh           randconfig-2004-20261229    gcc-13.5.0
sh           randconfig-2005-20261229    gcc-15.3.0
sh           randconfig-2006-20261229    gcc-16.2.0
sh           randconfig-2007-20261229    gcc-11.5.0
sh           randconfig-2200-20261229    gcc-11.5.0 smatch
sh          randconfig-r2105-20261229    gcc-11.5.0 cocci
sh          randconfig-r2106-20261229    gcc-13.5.0 cocci
sh          randconfig-r2307-20261229    gcc-9.5.0  sparse
sh           rts7751r2dplus_defconfig    gcc-16.2.0
sh           sh7724_generic_defconfig    gcc-16.2.0
sh                  urquell_defconfig    gcc-16.2.0
sparc                     allnoconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261229    gcc-13.5.0
sparc        randconfig-2001-20261229    gcc-15.3.0
sparc        randconfig-2002-20261229    gcc-16.2.0
sparc        randconfig-2003-20261229    gcc-11.5.0
sparc        randconfig-2200-20261229    gcc-11.5.0 smatch
sparc       randconfig-r2104-20261229    gcc-16.2.0 cocci
sparc       randconfig-r2106-20261229    gcc-8.5.0  cocci
sparc       randconfig-r2301-20261229    gcc-12.5.0 sparse
sparc       randconfig-r2301-20261229    gcc-8.5.0  sparse
sparc       randconfig-r2306-20261229    gcc-8.5.0  sparse
sparc       randconfig-r2307-20261229    gcc-8.5.0  sparse
sparc       randconfig-r2308-20261229    gcc-15.3.0 sparse
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261229    clang-20
sparc64      randconfig-2001-20261229    clang-20
sparc64      randconfig-2002-20261229    clang-24
sparc64      randconfig-2003-20261229    clang-20
sparc64      randconfig-2200-20261229    gcc-14.4.0 smatch
sparc64     randconfig-r2101-20261229    gcc-14.4.0 cocci
sparc64     randconfig-r2107-20261229    gcc-8.5.0  cocci
sparc64     randconfig-r2108-20261229    gcc-8.5.0  cocci
sparc64     randconfig-r2303-20261229    gcc-12.5.0 sparse
um                       allmodconfig    clang-24
um                        allnoconfig    gcc-16.2.0
um                       allyesconfig    gcc-14
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261229    gcc-14
um           randconfig-2001-20261229    clang-17
um           randconfig-2002-20261229    gcc-14
um           randconfig-2003-20261229    clang-24
um           randconfig-2200-20261229    gcc-14     smatch
um          randconfig-r2304-20261229    gcc-14     sparse
um          randconfig-r2307-20261229    gcc-14     sparse
um                   x86_64_defconfig    clang-24
x86_64                   allmodconfig    gcc-14
x86_64                    allnoconfig    gcc-16.2.0
x86_64                   allyesconfig    gcc-14
x86_64                      defconfig    gcc-14
x86_64                          kexec    gcc-14
x86_64       randconfig-2000-20261229    gcc-13
x86_64       randconfig-2001-20261229    gcc-14
x86_64       randconfig-2002-20261229    clang-23
x86_64       randconfig-2003-20261229    clang-23
x86_64       randconfig-2004-20261229    clang-23
x86_64       randconfig-2005-20261229    clang-23
x86_64       randconfig-2006-20261229    clang-23
x86_64       randconfig-2007-20261229    clang-23
x86_64       randconfig-2008-20261229    clang-23
x86_64       randconfig-2009-20261229    clang-23
x86_64       randconfig-2010-20261229    clang-23
x86_64       randconfig-2011-20261229    gcc-14
x86_64       randconfig-2100-20261229    gcc-14     cocci
x86_64       randconfig-2101-20261229    gcc-12     cocci
x86_64       randconfig-2102-20261229    clang-23   cocci
x86_64       randconfig-2103-20261229    gcc-14     cocci
x86_64       randconfig-2104-20261229    gcc-14     cocci
x86_64       randconfig-2105-20261229    gcc-14     cocci
x86_64       randconfig-2200-20261229    gcc-14     smatch
x86_64       randconfig-2300-20261229    clang-23   sparse
x86_64       randconfig-2301-20261229    clang-23   sparse
x86_64       randconfig-2302-20261229    gcc-14     sparse
x86_64      randconfig-r2106-20261229    gcc-11.5.0 cocci
x86_64      randconfig-r2108-20261229    gcc-11.5.0 cocci
x86_64      randconfig-r2110-20261229    gcc-8.5.0  cocci
x86_64      randconfig-r2300-20261229    gcc-12.5.0 sparse
x86_64      randconfig-r2302-20261229    gcc-14     sparse
x86_64      randconfig-r2306-20261229    clang-23   sparse
x86_64      randconfig-r2310-20261229    gcc-14     sparse
x86_64      randconfig-r2310-20261229    gcc-15.3.0 sparse
x86_64                       rhel-9.9    gcc-14
x86_64                   rhel-9.9-bpf    clang-23
x86_64                  rhel-9.9-func    gcc-14
x86_64            rhel-9.9-kselftests    gcc-14
x86_64                 rhel-9.9-kunit    clang-23
x86_64                   rhel-9.9-ltp    clang-23
x86_64                  rhel-9.9-rust    clang-23
xtensa                    allnoconfig    gcc-16.2.0
xtensa       randconfig-2000-20261229    gcc-11.5.0
xtensa       randconfig-2001-20261229    gcc-9.5.0
xtensa       randconfig-2002-20261229    gcc-8.5.0
xtensa       randconfig-2003-20261229    gcc-8.5.0
xtensa       randconfig-2200-20261229    gcc-13.5.0 smatch
xtensa      randconfig-r2104-20261229    gcc-14.4.0 cocci
xtensa      randconfig-r2108-20261229    gcc-10.5.0 cocci
xtensa      randconfig-r2111-20261229    gcc-8.5.0  cocci
xtensa      randconfig-r2300-20261229    gcc-12.5.0 sparse
xtensa      randconfig-r2304-20261229    gcc-12.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
