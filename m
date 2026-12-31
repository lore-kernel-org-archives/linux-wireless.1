Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798747867;
	b=lMakBGra+LRB0+LLviKaGaoFItPU58VKPg2S9TTBuaBHH7SKnDxTPeTaAZA81a0RT8Av
	 O+R0igRL3jEKtENMaZMItB1YY1Llxv/WcJ9nNn4utFOmbaDO7d17FdbI9dPE6IB0PYMg0
	 f5xE2oFVbGXz45e4is7gD8EYZ8jTR/vNgEATOrzNhtQQZE3CNNWRR5IgbxDLgKy9euSk0
	 ArEQkcZ30Ne5qie+hwAiyM4vY/g4be8tmj7JL0SH3VgVagce67W6eQdmpZUkaj5uGNj3c
	 svpOZlyrNN8Y2KUvBoI5oaIi0SVYIQ5YeF7/O7aYbuGM7VhM/v4f/egokULk/aZNzEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798747867;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=bJ/4xsIvx8/AuqAvA6GZkjJLJIfNjGXXo521kXqIAdc=;
	b=1+ULe6K2NdQ5aZXUT5f/Aslu/xVry01hiJTf0P5r4VG0nLJM3P8Ubis7LsLzVlnRIAE2
	 RrmjN/eqqrB194tayjQ3fof+Dr97Du9doA9qYR9/ptbQ8YN5tJCc8faq9fRt8oVI9Nmlg
	 90srJRibl/1/IDYIEHWaTKwhm4pxDI8xQWzq2QUwSMAIBCyZ+HsFa1jVxxWf+dH7Da2m9
	 FwQ8WesDITlea3w0PvtG+/QH3Y3cSzmtyXaYGIT7551Bq6aznwFZBvYFQDKRuMtoTt6Pn
	 BaSU73ers5PLGpmUyookbtxp5cdkE37q3MQAfxuQY0+RxkMwYK5N0/434qmbIf0Evlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bhpZRBF0;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A10BD606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 20:11:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A10BD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bhpZRBF0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798747867; x=1830283867;
  h=date:from:to:cc:subject:message-id;
  bh=bJ/4xsIvx8/AuqAvA6GZkjJLJIfNjGXXo521kXqIAdc=;
  b=bhpZRBF0zkN/Mh8NoXxQnq9ZyPJKvzG6bpk8KPpnxXfm4GVZkHPqGpy1
   AN9Y4TSsJft1m0wpSTaR91HBexALHz5R3QPT5c675TjoIwX+s7g9IdtiK
   p0x/xQ9VBwbO0eXI/eMBWiJGYhD5lmAZItXoCGiELn+VA+q/lYSLIpOAn
   KR9SfJKmUx091uTZfbuH7AqFp67mAUQO7Jcv049RLgfVOxBoOrCiRt99W
   O3ajDPit6ddKv1EDUZVJQ42dTnSizfJ4Izz7FGSbE7LPAtJf4otlG1K+v
   DCiNY5LGnZ9fSBSxJrn6/7T89SYU47s3fBYrbZtQk96OWFndqj1Og53HA
   w==;
X-CSE-ConnectionGUID: 5411zql3T123LhHKk+ZYEA==
X-CSE-MsgGUID: jQzkSbVHTH+2cPDrchzLoA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7586213"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7586213"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 12:11:05 -0800
X-CSE-ConnectionGUID: 9kPizvHcRfa9wSHVl38pYg==
X-CSE-MsgGUID: rvSZjnJNTluZrhnjlfY0WA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="18137228"
Received: from lkp-server01.sh.intel.com (HELO 037ba506300c) ([10.239.97.150])
  by fmviesa001.fm.intel.com with ESMTP; 31 Dec 2026 12:11:03 -0800
Received: from kbuild by 037ba506300c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjMUG-000000002Nw-3jvQ;
	Thu, 31 Dec 2026 20:11:00 +0000
Date: Fri, 01 Jan 2027 04:10:35 +0800
From: kernel test robot <lkp@intel.com>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Johannes Berg <johannes@sipsolutions.net>,
 linux-wireless@vger.kernel.org
Subject: [wireless:main] BUILD SUCCESS
 82d24687e952478cfa364386f16db49a3e55ade9
Message-ID: <20270101041027.uhhSwudN-lkp@intel.com>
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
branch HEAD: 82d24687e952478cfa364386f16db49a3e55ade9  Merge tag 'wireless-2026-12-30' of https://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless

elapsed time: 1705m

configs tested: 480
configs skipped: 5

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                    allyesconfig    gcc-14
alpha                       defconfig    clang-22
alpha        randconfig-2000-20261230    gcc-8.5.0
alpha        randconfig-2000-20261231    gcc-8.5.0
alpha        randconfig-2001-20261230    gcc-15.3.0
alpha        randconfig-2001-20261231    gcc-8.5.0
alpha        randconfig-2200-20261231    gcc-10.5.0 smatch
alpha       randconfig-r2102-20261231    gcc-15.3.0 cocci
alpha       randconfig-r2104-20261231    gcc-15.3.0 cocci
alpha       randconfig-r2107-20261231    clang-24   cocci
alpha       randconfig-r2107-20261231    gcc-9.5.0  cocci
alpha       randconfig-r2108-20261231    gcc-15.3.0 cocci
alpha       randconfig-r2303-20261231    gcc-12     sparse
alpha       randconfig-r2306-20261231    gcc-10.5.0 sparse
alpha       randconfig-r2308-20261231    gcc-8.5.0  sparse
alpha       randconfig-r2310-20261231    gcc-12     sparse
arc                      allmodconfig    clang-24
arc                       allnoconfig    gcc-16.2.0
arc                      allyesconfig    clang-24
arc                         defconfig    clang-22
arc                 haps_hs_defconfig    gcc-16.2.0
arc                    hsdk_defconfig    gcc-16.2.0
arc                nsim_700_defconfig    gcc-16.2.0
arc             nsimosci_hs_defconfig    gcc-16.2.0
arc          randconfig-2000-20261230    gcc-8.5.0
arc          randconfig-2000-20261231    gcc-14.4.0
arc          randconfig-2001-20261230    gcc-8.5.0
arc          randconfig-2001-20261231    gcc-14.4.0
arc          randconfig-2002-20261230    gcc-8.5.0
arc          randconfig-2002-20261231    gcc-14.4.0
arc          randconfig-2003-20261230    gcc-15.3.0
arc          randconfig-2003-20261231    gcc-14.4.0
arc          randconfig-2004-20261230    gcc-13.5.0
arc          randconfig-2004-20261231    gcc-14.4.0
arc          randconfig-2005-20261230    gcc-15.3.0
arc          randconfig-2005-20261231    gcc-14.4.0
arc          randconfig-2006-20261231    clang-21
arc          randconfig-2007-20261231    clang-21
arc          randconfig-2200-20261231    gcc-10.5.0 smatch
arc         randconfig-r2100-20261231    gcc-14     cocci
arc         randconfig-r2105-20261231    clang-24   cocci
arc         randconfig-r2108-20261231    clang-24   cocci
arc         randconfig-r2306-20261231    gcc-12.5.0 sparse
arc                vdk_hs38_defconfig    gcc-16.2.0
arc            vdk_hs38_smp_defconfig    gcc-16.2.0
arm                       allnoconfig    gcc-16.2.0
arm                      allyesconfig    clang-24
arm                clps711x_defconfig    gcc-16.2.0
arm                         defconfig    clang-22
arm                  ixp4xx_defconfig    gcc-16.2.0
arm                    mmp2_defconfig    gcc-16.2.0
arm               multi_v4t_defconfig    gcc-16.2.0
arm                   omap1_defconfig    gcc-16.2.0
arm                  pxa3xx_defconfig    gcc-16.2.0
arm          randconfig-2000-20261231    clang-24
arm          randconfig-2001-20261231    gcc-16.2.0
arm          randconfig-2002-20261231    clang-21
arm          randconfig-2003-20261231    clang-21
arm          randconfig-2004-20261231    clang-21
arm          randconfig-2005-20261231    clang-21
arm          randconfig-2006-20261231    clang-21
arm          randconfig-2200-20261231    clang-24   smatch
arm         randconfig-r2101-20261231    clang-24   cocci
arm         randconfig-r2103-20261231    clang-24   cocci
arm         randconfig-r2104-20261231    clang-24   cocci
arm         randconfig-r2309-20261231    gcc-8.5.0  sparse
arm                 s3c6400_defconfig    gcc-16.2.0
arm                   sama5_defconfig    gcc-16.2.0
arm                   sama7_defconfig    gcc-16.2.0
arm               spear13xx_defconfig    gcc-16.2.0
arm                spear6xx_defconfig    gcc-16.2.0
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    clang-22
arm64        randconfig-2000-20261231    gcc-15.3.0
arm64        randconfig-2001-20261231    gcc-8.5.0
arm64        randconfig-2002-20261231    gcc-15.3.0
arm64        randconfig-2003-20261231    gcc-16.2.0
arm64        randconfig-2004-20261231    gcc-16.2.0
arm64        randconfig-2005-20261231    gcc-16.2.0
arm64        randconfig-2006-20261231    gcc-16.2.0
arm64        randconfig-2200-20261231    clang-17   smatch
arm64       randconfig-r2107-20261231    clang-19   cocci
arm64       randconfig-r2109-20261231    clang-17   cocci
arm64       randconfig-r2303-20261231    clang-18   sparse
csky                     allmodconfig    gcc-16.2.0
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    clang-22
csky         randconfig-2000-20261231    gcc-8.5.0
csky         randconfig-2001-20261231    gcc-8.5.0
csky         randconfig-2002-20261231    gcc-16.2.0
csky         randconfig-2003-20261231    gcc-16.2.0
csky         randconfig-2200-20261230    gcc-15.3.0 smatch
csky         randconfig-2200-20261231    gcc-10.5.0 smatch
csky        randconfig-r2107-20261231    gcc-15.3.0 cocci
csky        randconfig-r2111-20261231    gcc-9.5.0  cocci
csky        randconfig-r2306-20261231    gcc-12     sparse
csky        randconfig-r2308-20261231    gcc-12.5.0 sparse
csky        randconfig-r2309-20261231    gcc-12.5.0 sparse
csky        randconfig-r2311-20261231    gcc-13.5.0 sparse
hexagon                  alldefconfig    gcc-16.2.0
hexagon                  allmodconfig    gcc-14
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261231    gcc-8.5.0
hexagon      randconfig-2001-20261231    gcc-8.5.0
hexagon      randconfig-2002-20261230    clang-17
hexagon      randconfig-2002-20261231    gcc-8.5.0
hexagon      randconfig-2003-20261230    clang-24
hexagon      randconfig-2003-20261231    gcc-8.5.0
hexagon      randconfig-2200-20261231    clang-24   smatch
hexagon     randconfig-r2105-20261231    gcc-14     cocci
hexagon     randconfig-r2106-20261231    clang-19   cocci
hexagon     randconfig-r2111-20261231    gcc-15.3.0 cocci
hexagon     randconfig-r2301-20261231    clang-18   sparse
hexagon     randconfig-r2304-20261231    clang-18   sparse
hexagon     randconfig-r2304-20261231    gcc-15.3.0 sparse
hexagon     randconfig-r2307-20261231    gcc-10.5.0 sparse
hexagon     randconfig-r2307-20261231    gcc-13.5.0 sparse
hexagon     randconfig-r2310-20261231    gcc-12.5.0 sparse
i386                     allmodconfig    gcc-14
i386                      allnoconfig    gcc-16.2.0
i386                     allyesconfig    gcc-14
i386                        defconfig    clang-22
i386         randconfig-2000-20261231    clang-23
i386         randconfig-2001-20261231    clang-23
i386         randconfig-2002-20261231    clang-23
i386         randconfig-2003-20261231    clang-23
i386         randconfig-2004-20261231    clang-23
i386         randconfig-2005-20261231    clang-23
i386         randconfig-2006-20261231    clang-23
i386         randconfig-2007-20261231    clang-23
i386         randconfig-2008-20261231    clang-23
i386         randconfig-2009-20261231    clang-23
i386         randconfig-2010-20261231    clang-23
i386         randconfig-2011-20261231    clang-23
i386         randconfig-2012-20261231    clang-23
i386         randconfig-2100-20261231    clang-23   cocci
i386         randconfig-2101-20261231    clang-23   cocci
i386         randconfig-2102-20261231    clang-23   cocci
i386         randconfig-2103-20261231    clang-23   cocci
i386         randconfig-2104-20261231    clang-23   cocci
i386         randconfig-2105-20261231    clang-23   cocci
i386         randconfig-2200-20261231    clang-23   smatch
i386         randconfig-2300-20261231    gcc-14     sparse
i386         randconfig-2301-20261231    gcc-14     sparse
i386         randconfig-2302-20261231    gcc-14     sparse
i386        randconfig-r2104-20261231    clang-24   cocci
i386        randconfig-r2106-20261231    clang-24   cocci
i386        randconfig-r2109-20261231    gcc-8.5.0  cocci
i386        randconfig-r2311-20261231    gcc-12     sparse
loongarch                allmodconfig    clang-24
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    clang-22
loongarch        loongson32_defconfig    gcc-16.2.0
loongarch    randconfig-2000-20261231    gcc-16.2.0
loongarch    randconfig-2001-20261231    gcc-16.2.0
loongarch    randconfig-2002-20261230    gcc-16.2.0
loongarch    randconfig-2002-20261231    gcc-8.5.0
loongarch    randconfig-2003-20261230    clang-24
loongarch    randconfig-2003-20261231    gcc-8.5.0
loongarch    randconfig-2200-20261231    gcc-16.2.0 smatch
loongarch   randconfig-r2101-20261231    clang-24   cocci
loongarch   randconfig-r2106-20261231    gcc-8.5.0  cocci
loongarch   randconfig-r2109-20261231    gcc-16.2.0 cocci
loongarch   randconfig-r2109-20261231    gcc-8.5.0  cocci
loongarch   randconfig-r2110-20261231    clang-24   cocci
loongarch   randconfig-r2305-20261231    clang-18   sparse
loongarch   randconfig-r2306-20261231    gcc-13.5.0 sparse
m68k                     alldefconfig    gcc-16.2.0
m68k                     allmodconfig    gcc-16.2.0
m68k                      allnoconfig    gcc-16.2.0
m68k                     allyesconfig    clang-24
m68k                        defconfig    gcc-16.2.0
m68k               m5208evb_defconfig    gcc-16.2.0
m68k               m5235evb_defconfig    gcc-16.2.0
m68k               m5249evb_defconfig    gcc-16.2.0
m68k               m5329evb_defconfig    gcc-16.2.0
m68k               m5475evb_defconfig    gcc-16.2.0
m68k                mvme147_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261230    gcc-8.5.0
m68k         randconfig-2000-20261231    gcc-8.5.0
m68k         randconfig-2001-20261230    gcc-10.5.0
m68k         randconfig-2001-20261231    gcc-8.5.0
m68k         randconfig-2200-20261231    gcc-15.3.0 smatch
m68k        randconfig-r2100-20261231    clang-24   cocci
m68k        randconfig-r2103-20261231    clang-24   cocci
m68k        randconfig-r2106-20261231    clang-17   cocci
m68k        randconfig-r2106-20261231    gcc-16.2.0 cocci
m68k        randconfig-r2108-20261231    gcc-16.2.0 cocci
m68k        randconfig-r2110-20261231    gcc-15.3.0 cocci
m68k                stmark2_defconfig    gcc-16.2.0
m68k                  sun3x_defconfig    gcc-16.2.0
microblaze                allnoconfig    gcc-16.2.0
microblaze               allyesconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze              mmu_defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261230    gcc-9.5.0
microblaze   randconfig-2000-20261231    gcc-8.5.0
microblaze   randconfig-2001-20261230    gcc-11.5.0
microblaze   randconfig-2001-20261231    gcc-8.5.0
microblaze   randconfig-2200-20261231    gcc-10.5.0 smatch
microblaze  randconfig-r2100-20261231    clang-24   cocci
microblaze  randconfig-r2107-20261231    clang-17   cocci
microblaze  randconfig-r2109-20261231    clang-19   cocci
microblaze  randconfig-r2109-20261231    gcc-15.3.0 cocci
microblaze  randconfig-r2304-20261231    gcc-12     sparse
mips                     allmodconfig    gcc-16.2.0
mips                      allnoconfig    gcc-16.2.0
mips                     allyesconfig    gcc-16.2.0
mips                bcm63xx_defconfig    gcc-16.2.0
mips          cavium_octeon_defconfig    gcc-16.2.0
mips                   ci20_defconfig    clang-23
mips                   ip22_defconfig    gcc-16.2.0
mips             loongson2k_defconfig    gcc-16.2.0
mips                  malta_defconfig    gcc-16.2.0
mips              pic32mzda_defconfig    gcc-16.2.0
mips         randconfig-2000-20261231    gcc-16.2.0
mips         randconfig-2001-20261231    gcc-16.2.0
mips         randconfig-2002-20261231    gcc-16.2.0
mips         randconfig-2200-20261231    clang-24   smatch
mips        randconfig-r2100-20261231    gcc-15.3.0 cocci
mips        randconfig-r2111-20261231    gcc-8.5.0  cocci
mips        randconfig-r2302-20261231    gcc-15.3.0 sparse
mips               rbtx49xx_defconfig    gcc-16.2.0
nios2                    allmodconfig    gcc-16.2.0
nios2                     allnoconfig    gcc-16.2.0
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261231    gcc-16.2.0
nios2        randconfig-2001-20261231    gcc-16.2.0
nios2        randconfig-2002-20261230    gcc-8.5.0
nios2        randconfig-2002-20261231    gcc-8.5.0
nios2        randconfig-2003-20261230    gcc-8.5.0
nios2        randconfig-2003-20261231    gcc-8.5.0
nios2        randconfig-2200-20261230    gcc-11.5.0 smatch
nios2        randconfig-2200-20261231    gcc-10.5.0 smatch
nios2       randconfig-r2103-20261231    gcc-15.3.0 cocci
nios2       randconfig-r2110-20261231    gcc-16.2.0 cocci
nios2       randconfig-r2111-20261231    gcc-8.5.0  cocci
nios2       randconfig-r2309-20261231    gcc-13.5.0 sparse
openrisc                 allmodconfig    gcc-16.2.0
openrisc                  allnoconfig    gcc-16.2.0
openrisc           de0_nano_defconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc          or1klitex_defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261231    gcc-16.2.0
openrisc     randconfig-2001-20261231    gcc-16.2.0
openrisc     randconfig-2002-20261231    gcc-16.2.0
openrisc     randconfig-2200-20261230    gcc-15.3.0 smatch
openrisc     randconfig-2200-20261231    gcc-10.5.0 smatch
openrisc    randconfig-r2101-20261231    gcc-14     cocci
openrisc    randconfig-r2104-20261231    clang-24   cocci
openrisc    randconfig-r2105-20261231    clang-24   cocci
openrisc    randconfig-r2110-20261231    clang-19   cocci
openrisc    randconfig-r2111-20261231    clang-24   cocci
openrisc    randconfig-r2301-20261231    gcc-12     sparse
openrisc    randconfig-r2309-20261231    gcc-10.5.0 sparse
openrisc    randconfig-r2311-20261231    gcc-12.5.0 sparse
openrisc               virt_defconfig    gcc-16.2.0
parisc                   allmodconfig    gcc-16.2.0
parisc                    allnoconfig    gcc-16.2.0
parisc                   allyesconfig    clang-24
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261231    gcc-16.2.0
parisc       randconfig-2001-20261231    gcc-16.2.0
parisc       randconfig-2002-20261231    clang-17
parisc       randconfig-2003-20261231    clang-17
parisc       randconfig-2200-20261231    gcc-16.2.0 smatch
parisc      randconfig-r2101-20261231    clang-24   cocci
parisc      randconfig-r2102-20261231    clang-24   cocci
parisc      randconfig-r2106-20261231    gcc-8.5.0  cocci
parisc      randconfig-r2107-20261231    gcc-16.2.0 cocci
parisc      randconfig-r2108-20261231    gcc-8.5.0  cocci
parisc      randconfig-r2110-20261231    gcc-9.5.0  cocci
parisc      randconfig-r2111-20261231    clang-17   cocci
parisc      randconfig-r2307-20261231    gcc-12     sparse
parisc      randconfig-r2311-20261231    gcc-8.5.0  sparse
parisc64                    defconfig    gcc-16.2.0
powerpc                  allmodconfig    gcc-16.2.0
powerpc                   allnoconfig    gcc-16.2.0
powerpc             ep8248e_defconfig    gcc-16.2.0
powerpc                  g5_defconfig    gcc-16.2.0
powerpc            ge_imp3a_defconfig    gcc-16.2.0
powerpc                icon_defconfig    gcc-16.2.0
powerpc             ksi8560_defconfig    gcc-16.2.0
powerpc         mpc8315_rdb_defconfig    gcc-16.2.0
powerpc             mpc83xx_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261231    clang-24
powerpc      randconfig-2001-20261231    clang-24
powerpc      randconfig-2002-20261231    clang-24
powerpc      randconfig-2003-20261231    clang-17
powerpc      randconfig-2004-20261231    clang-17
powerpc      randconfig-2200-20261230    clang-24   smatch
powerpc      randconfig-2200-20261231    gcc-8.5.0  smatch
powerpc     randconfig-r2100-20261231    clang-24   cocci
powerpc     randconfig-r2107-20261231    gcc-8.5.0  cocci
powerpc     randconfig-r2108-20261231    clang-17   cocci
powerpc     randconfig-r2110-20261231    gcc-8.5.0  cocci
powerpc     randconfig-r2305-20261231    gcc-12     sparse
powerpc            socrates_defconfig    gcc-16.2.0
powerpc             stx_gp3_defconfig    gcc-16.2.0
powerpc                 wii_defconfig    gcc-16.2.0
powerpc         xes_mpc85xx_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261231    clang-24
powerpc64    randconfig-2001-20261231    clang-24
powerpc64    randconfig-2002-20261231    clang-24
powerpc64    randconfig-2003-20261231    clang-17
powerpc64    randconfig-2004-20261231    clang-17
powerpc64    randconfig-2200-20261231    gcc-10.5.0 smatch
powerpc64   randconfig-r2101-20261231    gcc-15.3.0 cocci
riscv                    alldefconfig    gcc-16.2.0
riscv                     allnoconfig    gcc-16.2.0
riscv                    allyesconfig    clang-24
riscv                       defconfig    gcc-16.2.0
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261231    gcc-11.5.0
riscv        randconfig-2001-20261231    gcc-11.5.0
riscv        randconfig-2002-20261231    gcc-11.5.0
riscv        randconfig-2003-20261231    gcc-11.5.0
riscv        randconfig-2004-20261231    gcc-11.5.0
riscv        randconfig-2005-20261231    gcc-11.5.0
riscv        randconfig-2006-20261231    gcc-9.5.0
riscv        randconfig-2007-20261231    gcc-11.5.0
riscv        randconfig-2200-20261231    clang-17   smatch
riscv       randconfig-r2102-20261231    clang-24   cocci
riscv       randconfig-r2103-20261231    gcc-14     cocci
riscv       randconfig-r2107-20261231    gcc-8.5.0  cocci
riscv       randconfig-r2306-20261231    gcc-8.5.0  sparse
riscv       randconfig-r2310-20261231    gcc-13.5.0 sparse
s390                     allmodconfig    clang-24
s390                      allnoconfig    gcc-16.2.0
s390                     allyesconfig    gcc-16.2.0
s390                        defconfig    gcc-16.2.0
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261231    gcc-8.5.0
s390         randconfig-2001-20261231    clang-24
s390         randconfig-2002-20261231    clang-24
s390         randconfig-2003-20261231    clang-17
s390         randconfig-2004-20261231    clang-20
s390         randconfig-2005-20261231    gcc-8.5.0
s390         randconfig-2006-20261231    clang-17
s390         randconfig-2007-20261231    gcc-11.5.0
s390         randconfig-2200-20261231    gcc-15.3.0 smatch
s390        randconfig-r2103-20261231    clang-24   cocci
s390        randconfig-r2105-20261231    clang-24   cocci
s390        randconfig-r2108-20261231    gcc-9.5.0  cocci
s390        randconfig-r2109-20261231    clang-24   cocci
s390        randconfig-r2111-20261231    clang-19   cocci
s390        randconfig-r2300-20261231    clang-18   sparse
s390        randconfig-r2303-20261231    clang-18   sparse
sh                       allmodconfig    gcc-14
sh                        allnoconfig    gcc-16.2.0
sh                       allyesconfig    clang-24
sh                 apsh4a3a_defconfig    gcc-16.2.0
sh                          defconfig    clang-24
sh                dreamcast_defconfig    gcc-16.2.0
sh                  lboxre2_defconfig    gcc-16.2.0
sh                  polaris_defconfig    gcc-16.2.0
sh           randconfig-2000-20261231    gcc-16.2.0
sh           randconfig-2001-20261231    gcc-16.2.0
sh           randconfig-2002-20261231    gcc-16.2.0
sh           randconfig-2003-20261231    gcc-16.2.0
sh           randconfig-2004-20261231    gcc-16.2.0
sh           randconfig-2005-20261231    gcc-16.2.0
sh           randconfig-2006-20261231    gcc-16.2.0
sh           randconfig-2007-20261231    gcc-14.4.0
sh           randconfig-2200-20261231    gcc-10.5.0 smatch
sh          randconfig-r2109-20261231    gcc-9.5.0  cocci
sh          randconfig-r2111-20261231    gcc-16.2.0 cocci
sh          randconfig-r2300-20261231    gcc-15.3.0 sparse
sh          randconfig-r2304-20261231    clang-18   sparse
sh          randconfig-r2305-20261231    gcc-15.3.0 sparse
sh          randconfig-r2307-20261231    gcc-12.5.0 sparse
sh          randconfig-r2310-20261231    gcc-8.5.0  sparse
sh                  sdk7780_defconfig    gcc-16.2.0
sh                   se7343_defconfig    gcc-16.2.0
sh                   se7750_defconfig    gcc-16.2.0
sh                   se7780_defconfig    gcc-16.2.0
sh           secureedge5410_defconfig    gcc-16.2.0
sh          sh7785lcr_32bit_defconfig    gcc-16.2.0
sh                sh7785lcr_defconfig    gcc-16.2.0
sh                  urquell_defconfig    gcc-16.2.0
sparc                    alldefconfig    gcc-16.2.0
sparc                     allnoconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261231    clang-17
sparc        randconfig-2001-20261231    clang-17
sparc        randconfig-2002-20261231    gcc-12.5.0
sparc        randconfig-2003-20261231    gcc-12.5.0
sparc        randconfig-2200-20261231    gcc-16.2.0 smatch
sparc       randconfig-r2305-20261231    clang-18   sparse
sparc       randconfig-r2307-20261231    gcc-8.5.0  sparse
sparc64                  allmodconfig    gcc-16.2.0
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261231    clang-17
sparc64      randconfig-2001-20261231    clang-17
sparc64      randconfig-2002-20261231    gcc-12.5.0
sparc64      randconfig-2003-20261231    gcc-12.5.0
sparc64      randconfig-2200-20261231    gcc-11.5.0 smatch
sparc64     randconfig-r2102-20261231    clang-24   cocci
sparc64     randconfig-r2105-20261231    gcc-15.3.0 cocci
sparc64     randconfig-r2106-20261231    gcc-9.5.0  cocci
sparc64     randconfig-r2108-20261231    gcc-8.5.0  cocci
sparc64     randconfig-r2302-20261231    gcc-12     sparse
sparc64     randconfig-r2311-20261231    gcc-10.5.0 sparse
um                       allmodconfig    clang-24
um                        allnoconfig    gcc-16.2.0
um                       allyesconfig    gcc-14
um                          defconfig    clang-24
um                     i386_defconfig    clang-24
um           randconfig-2000-20261231    clang-17
um           randconfig-2001-20261231    clang-17
um           randconfig-2002-20261231    gcc-12.5.0
um           randconfig-2003-20261231    gcc-12.5.0
um           randconfig-2200-20261230    clang-20   smatch
um           randconfig-2200-20261231    gcc-14     smatch
um          randconfig-r2104-20261231    gcc-14     cocci
um          randconfig-r2300-20261231    gcc-12     sparse
um          randconfig-r2302-20261231    clang-18   sparse
um          randconfig-r2309-20261231    gcc-12     sparse
um                   x86_64_defconfig    clang-24
x86_64                   allmodconfig    gcc-14
x86_64                    allnoconfig    gcc-16.2.0
x86_64                   allyesconfig    gcc-14
x86_64                      defconfig    clang-24
x86_64                          kexec    gcc-14
x86_64       randconfig-1000-20261231    clang-23
x86_64       randconfig-1001-20261231    clang-23
x86_64       randconfig-1002-20261231    clang-23
x86_64       randconfig-1003-20261231    clang-23
x86_64       randconfig-2000-20261231    gcc-14
x86_64       randconfig-2001-20261231    gcc-14
x86_64       randconfig-2002-20261231    gcc-14
x86_64       randconfig-2003-20261231    gcc-14
x86_64       randconfig-2004-20261231    gcc-14
x86_64       randconfig-2005-20261231    gcc-14
x86_64       randconfig-2006-20261231    gcc-14
x86_64       randconfig-2007-20261231    gcc-14
x86_64       randconfig-2008-20261231    gcc-14
x86_64       randconfig-2009-20261231    gcc-14
x86_64       randconfig-2010-20261231    gcc-14
x86_64       randconfig-2011-20261231    gcc-14
x86_64       randconfig-2100-20261231    clang-23   cocci
x86_64       randconfig-2101-20261231    clang-23   cocci
x86_64       randconfig-2102-20261231    clang-23   cocci
x86_64       randconfig-2103-20261231    clang-23   cocci
x86_64       randconfig-2104-20261231    clang-23   cocci
x86_64       randconfig-2105-20261231    clang-23   cocci
x86_64       randconfig-2200-20261231    clang-23   smatch
x86_64       randconfig-2300-20261231    gcc-14     sparse
x86_64       randconfig-2301-20261231    gcc-14     sparse
x86_64       randconfig-2302-20261231    gcc-14     sparse
x86_64      randconfig-r2102-20261231    gcc-14     cocci
x86_64      randconfig-r2108-20261231    clang-19   cocci
x86_64      randconfig-r2110-20261231    clang-17   cocci
x86_64      randconfig-r2300-20261231    clang-18   sparse
x86_64      randconfig-r2301-20261231    clang-18   sparse
x86_64      randconfig-r2301-20261231    gcc-15.3.0 sparse
x86_64      randconfig-r2308-20261231    gcc-12     sparse
x86_64                      rhel-10.3    gcc-14
x86_64                  rhel-10.3-bpf    clang-23
x86_64                 rhel-10.3-func    gcc-14
x86_64           rhel-10.3-kselftests    gcc-14
x86_64                rhel-10.3-kunit    clang-23
x86_64                  rhel-10.3-ltp    clang-23
x86_64                 rhel-10.3-rust    clang-23
xtensa                    allnoconfig    gcc-16.2.0
xtensa                   allyesconfig    gcc-16.2.0
xtensa       randconfig-2000-20261231    gcc-8.5.0
xtensa       randconfig-2001-20261231    gcc-8.5.0
xtensa       randconfig-2002-20261231    gcc-12.5.0
xtensa       randconfig-2003-20261231    gcc-12.5.0
xtensa       randconfig-2200-20261231    gcc-8.5.0  smatch
xtensa      randconfig-r2106-20261231    gcc-15.3.0 cocci
xtensa      randconfig-r2110-20261231    gcc-8.5.0  cocci
xtensa      randconfig-r2303-20261231    gcc-15.3.0 sparse
xtensa      randconfig-r2308-20261231    gcc-10.5.0 sparse
xtensa      randconfig-r2308-20261231    gcc-13.5.0 sparse
xtensa      randconfig-r2310-20261231    gcc-10.5.0 sparse
xtensa            xip_kc705_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
