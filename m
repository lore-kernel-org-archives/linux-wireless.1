Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354075;
	b=Ow8YHh+KdefOpPW9gFCXHC9zBZnsrwefVW34/vBKjI2AdtCpueV+3b4yXLCGH8iPCJnH
	 AOdN6I4YIlFpoOfXlfhzQdy7dLE6Rj1ldsQt/AGbxmyLKU+/kXcqFWGYpCesucXH2wH19
	 +V7nH1jEGore9fod2c0lnub9HY4u6XtRWFlfZvoO9ijKRfEkSTmEloJVP/LlQd1GcoeiK
	 JfLg+hPquPqqUc/mwTcK4rfoEbx8mieWBXuUOG0nTw0N0S8qz36KSQt33MN3pMt7U66NC
	 sgOM8W9O6a2b3XnNo9GAr3fIb/XldKPPzPipR7xtwPfPBl4X763Uoz10P48HnX906/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354075;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=8kPeGH7oA5aCeWtU2UrujJWQqhtJ3ipyMPvOlXn7CdY=;
	b=gR/64aliqS+BiArK5TKSpf1gTkqLQ6+pfrnx5391sEMN7wSN16FEZyl0S9xxsGu/PRXy
	 2vfoiugjH3jLJY1xBVvys4CVGx+DI3372OCFHcGNIpu3xEgibpBnWs1qTttLUUogbfU9e
	 Yzq66sIQcodzewh1vmYtMQQXzPrXfMSwEYrJz4l2Acydw9XbLRx5VxK3IVNTnsmItd2D+
	 +3fF9ysv1dwlYPvjs8mjbLCKH8RTrQ4QGlAbkNdE0ifSLo+WBDD99y2akj3S4idMBvL+t
	 S8v3HR9nUf1b83OisjVlJiyQVKhHOHZhcpO8cp2ZaYdBHlKf2JXLGY8dejrxaUayBWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xo8k8YkY;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F97606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 03:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76F97606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xo8k8YkY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796354074; x=1827890074;
  h=date:from:to:cc:subject:message-id;
  bh=8kPeGH7oA5aCeWtU2UrujJWQqhtJ3ipyMPvOlXn7CdY=;
  b=Xo8k8YkYCngq/zSLcGV/iL5526M78EXUJRpfzd8kbLKW0gMswNZM1vKa
   tYFoTy6xjxhp5s6CH+ghWwYEV4pmzjGWtWdMPs3r7nVEtJRS5t8ExZpcS
   MvodCO/2YjD4eBL/PNpjW3rNvRcKBBdl2tUNp21SWfYxl8im/EF5kpxL7
   I4T7rK20evBmJW2Rdaye9A/4xmDtbZeVFMH3ZNwIfEmGfF522z0ey93tx
   P8i5IsEu/sccz+FjRWlmhTDN5Xqxov3OuQmr5XuFR9XAtFzP97i5xlROz
   PHz65OmFCmc1XuQSgLaykPbPbNsRuq+ilpmSnYlmZMmw+xO84msMsx7PU
   w==;
X-CSE-ConnectionGUID: lVMhIDkvSBmCZsbXkI/JLw==
X-CSE-MsgGUID: FW/TqCRdSc68EGFtyfh6kQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5246797"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5246797"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 19:14:34 -0800
X-CSE-ConnectionGUID: 0mJtkNOKSBCq5t9fpWsoSA==
X-CSE-MsgGUID: P1AML2lLQTOjVR+7B6O9Ww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14039138"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa005.fm.intel.com with ESMTP; 03 Dec 2026 19:14:31 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZJki-00000001iv1-40Js;
	Fri, 04 Dec 2026 03:14:28 +0000
Date: Fri, 04 Dec 2026 11:13:42 +0800
From: kernel test robot <lkp@intel.com>
To: Johannes Berg <johannes.berg@intel.com>
Cc: linux-wireless@vger.kernel.org
Subject: [wireless-next:for-next] BUILD SUCCESS WITH WARNING
 59b2054f5e1d7f845a07df1504977a05a0c34e8a
Message-ID: <20261204111342.RRPSemD4-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless-next.git for-next
branch HEAD: 59b2054f5e1d7f845a07df1504977a05a0c34e8a  wifi: brcmsmac: embed brcms_bss_cfg in brcms_c_info

Warning (recently discovered and may have been fixed):

    https://lore.kernel.org/oe-kbuild-all/202611050454.85FsLtIo-lkp@intel.com

    arch/arm/boot/dts/nuvoton/nuvoton-npcm730-gsj.dtb: pwm-fan-controller@103000 (nuvoton,npcm750-pwm-fan): fan@1:cooling-levels:0: size is 8, expected 32
    arch/arm/boot/dts/nuvoton/nuvoton-npcm750-evb.dtb: pwm-fan-controller@103000 (nuvoton,npcm750-pwm-fan): fan@1:cooling-levels:0: size is 8, expected 32
    arch/arm/boot/dts/nuvoton/nuvoton-npcm750-runbmc-olympus.dtb: pwm-fan-controller@103000 (nuvoton,npcm750-pwm-fan): fan@1:cooling-levels:0: size is 8, expected 32
    arch/arm/boot/dts/qcom/qcom-msm8960-samsung-expressatt.dtb: i2c-gpio-touchkey (i2c-gpio): $nodename:0: 'i2c-gpio-touchkey' does not match '^i2c(@.+|-[a-z0-9]+)?$'
    arch/arm/boot/dts/qcom/qcom-msm8960-samsung-expressatt.dtb: i2c-gpio-touchkey (i2c-gpio): Unevaluated properties are not allowed ('#address-cells', '#size-cells', 'touchkey@20' were unexpected)
    drivers/dax/kmem.c:574:10: sparse: sparse: Initializer entry defined twice

Unverified Warning (likely false positive, kindly check if interested):

    drivers/clocksource/timer-realtek.c:118:10: sparse: sparse: Initializer entry defined twice

Warning ids grouped by kconfigs:

recent_errors
|-- arm64-randconfig-r2300-20261203
|   `-- drivers-clocksource-timer-realtek.c:sparse:sparse:Initializer-entry-defined-twice
|-- arm-allnoconfig
|   |-- arch-arm-boot-dts-nuvoton-nuvoton-npcm730-gsj.dtb:pwm-fan-controller-(nuvoton-npcm750-pwm-fan):fan:cooling-levels:size-is-expected
|   |-- arch-arm-boot-dts-nuvoton-nuvoton-npcm750-evb.dtb:pwm-fan-controller-(nuvoton-npcm750-pwm-fan):fan:cooling-levels:size-is-expected
|   |-- arch-arm-boot-dts-nuvoton-nuvoton-npcm750-runbmc-olympus.dtb:pwm-fan-controller-(nuvoton-npcm750-pwm-fan):fan:cooling-levels:size-is-expected
|   |-- arch-arm-boot-dts-qcom-qcom-msm8960-samsung-expressatt.dtb:i2c-gpio-touchkey-(i2c-gpio):nodename:i2c-gpio-touchkey-does-not-match-i2c(-.-a-z0-)
|   |-- arch-arm-boot-dts-qcom-qcom-msm8960-samsung-expressatt.dtb:i2c-gpio-touchkey-(i2c-gpio):Unevaluated-properties-are-not-allowed-(-address-cells-size-cells-touchkey-were-unexpected)
|   |-- arch-arm-boot-dts-ti-omap-am335x-boneblack-wireless.dtb:lcdc-(ti-am33xx-tilcdc):port:endpoint:reg-is-a-required-property
|   |-- arch-arm-boot-dts-ti-omap-am335x-myirtech-myd.dtb:lcdc-(ti-am33xx-tilcdc):port:endpoint:reg-is-a-required-property
|   `-- arch-arm-boot-dts-ti-omap-am335x-sl50.dtb:lcdc-(ti-am33xx-tilcdc):port-is-a-required-property
`-- x86_64-randconfig-r2302-20261203
    `-- drivers-dax-kmem.c:sparse:sparse:Initializer-entry-defined-twice

elapsed time: 1584m

configs tested: 329
configs skipped: 105

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261202    gcc-11.5.0
alpha                 randconfig-2001-20261202    gcc-11.5.0
alpha                 randconfig-2200-20261202    gcc-8.5.0  smatch
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261203    gcc-8.5.0
arc                   randconfig-1001-20261203    gcc-8.5.0
arc                   randconfig-2000-20261202    gcc-8.5.0
arc                   randconfig-2001-20261202    gcc-8.5.0
arc                   randconfig-2002-20261202    gcc-8.5.0
arc                   randconfig-2003-20261202    gcc-8.5.0
arc                   randconfig-2004-20261202    gcc-8.5.0
arc                   randconfig-2005-20261202    gcc-8.5.0
arc                   randconfig-2200-20261202    gcc-8.5.0  smatch
arc                  randconfig-r2106-20261202    gcc-15.3.0 cocci
arc                  randconfig-r2106-20261202    gcc-8.5.0  cocci
arc                  randconfig-r2109-20261202    gcc-15.3.0 cocci
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                   randconfig-1000-20261203    gcc-8.5.0
arm                   randconfig-1001-20261203    gcc-8.5.0
arm                   randconfig-1002-20261203    gcc-8.5.0
arm                   randconfig-1003-20261203    gcc-8.5.0
arm                   randconfig-2000-20261202    gcc-13.5.0
arm                   randconfig-2000-20261203    gcc-10.5.0
arm                   randconfig-2001-20261202    gcc-13.5.0
arm                   randconfig-2001-20261203    clang-24
arm                   randconfig-2002-20261202    gcc-13.5.0
arm                   randconfig-2002-20261203    gcc-14.4.0
arm                   randconfig-2200-20261202    gcc-8.5.0  smatch
arm                   randconfig-2200-20261203    clang-24   smatch
arm                  randconfig-r2107-20261202    gcc-15.3.0 cocci
arm                  randconfig-r2111-20261202    gcc-15.3.0 cocci
arm                  randconfig-r2300-20261202    clang-24   sparse
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261202    gcc-13.5.0
arm64                 randconfig-2000-20261203    gcc-8.5.0
arm64                 randconfig-2001-20261202    gcc-13.5.0
arm64                 randconfig-2001-20261203    gcc-13.5.0
arm64                 randconfig-2002-20261202    gcc-13.5.0
arm64                 randconfig-2002-20261203    clang-24
arm64                 randconfig-2200-20261202    clang-19   smatch
arm64                 randconfig-2200-20261203    clang-21   smatch
arm64                randconfig-r2109-20261202    gcc-8.5.0  cocci
arm64                randconfig-r2300-20261203    clang-20   sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261202    clang-24
csky                  randconfig-2001-20261202    clang-24
csky                  randconfig-2200-20261202    gcc-16.2.0 smatch
csky                 randconfig-r2110-20261202    gcc-15.3.0 cocci
csky                 randconfig-r2310-20261202    gcc-9.5.0  sparse
csky                 randconfig-r2311-20261202    clang-18   sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261202    clang-24
hexagon               randconfig-2001-20261202    clang-24
hexagon               randconfig-2200-20261202    clang-17   smatch
hexagon              randconfig-r2309-20261202    gcc-9.5.0  sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261203    clang-22
i386        buildonly-randconfig-1001-20261203    clang-22
i386        buildonly-randconfig-1002-20261203    clang-22
i386        buildonly-randconfig-1003-20261203    clang-22
i386        buildonly-randconfig-1004-20261203    clang-22
i386        buildonly-randconfig-1005-20261203    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261204    gcc-14
i386                  randconfig-1001-20261204    gcc-14
i386                  randconfig-1002-20261204    gcc-14
i386                  randconfig-1003-20261204    gcc-14
i386                  randconfig-1004-20261204    gcc-14
i386                  randconfig-1005-20261204    gcc-14
i386                  randconfig-1006-20261204    gcc-14
i386                  randconfig-2000-20261202    gcc-14
i386                  randconfig-2000-20261203    clang-22
i386                  randconfig-2001-20261202    gcc-14
i386                  randconfig-2001-20261203    gcc-14
i386                  randconfig-2002-20261202    gcc-14
i386                  randconfig-2002-20261203    gcc-12
i386                  randconfig-2003-20261202    gcc-14
i386                  randconfig-2003-20261203    gcc-14
i386                  randconfig-2004-20261202    gcc-14
i386                  randconfig-2004-20261203    gcc-14
i386                  randconfig-2005-20261202    gcc-14
i386                  randconfig-2005-20261203    clang-22
i386                  randconfig-2100-20261202    clang-22   cocci
i386                  randconfig-2100-20261203    clang-22   cocci
i386                  randconfig-2101-20261202    clang-22   cocci
i386                  randconfig-2101-20261203    gcc-14     cocci
i386                  randconfig-2102-20261202    clang-22   cocci
i386                  randconfig-2102-20261203    gcc-14     cocci
i386                  randconfig-2103-20261202    clang-22   cocci
i386                  randconfig-2103-20261203    clang-22   cocci
i386                  randconfig-2104-20261202    clang-22   cocci
i386                  randconfig-2104-20261203    clang-22   cocci
i386                  randconfig-2105-20261202    clang-22   cocci
i386                  randconfig-2105-20261203    gcc-14     cocci
i386                  randconfig-2200-20261202    clang-22   smatch
i386                  randconfig-2200-20261203    gcc-14     smatch
i386                 randconfig-r2102-20261203    clang-22   cocci
i386                 randconfig-r2104-20261203    clang-22   cocci
i386                 randconfig-r2105-20261203    gcc-12     cocci
i386                 randconfig-r2301-20261202    clang-24   sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-2000-20261202    clang-24
loongarch             randconfig-2001-20261202    clang-24
loongarch             randconfig-2200-20261202    clang-18   smatch
loongarch            randconfig-r2300-20261202    clang-24   sparse
loongarch            randconfig-r2305-20261202    clang-24   sparse
loongarch            randconfig-r2309-20261202    clang-18   sparse
loongarch            randconfig-r2310-20261202    clang-18   sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                        m5249evb_defconfig    gcc-11.5.0
m68k                  randconfig-2000-20261202    gcc-11.5.0
m68k                  randconfig-2001-20261202    gcc-11.5.0
m68k                  randconfig-2200-20261202    gcc-8.5.0  smatch
m68k                 randconfig-r2103-20261202    gcc-8.5.0  cocci
m68k                 randconfig-r2304-20261202    clang-24   sparse
m68k                 randconfig-r2308-20261202    clang-18   sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261202    gcc-11.5.0
microblaze            randconfig-2001-20261202    gcc-11.5.0
microblaze           randconfig-r2108-20261202    gcc-15.3.0 cocci
microblaze           randconfig-r2306-20261202    gcc-9.5.0  sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                         bcm47xx_defconfig    gcc-11.5.0
mips                         bcm63xx_defconfig    gcc-11.5.0
mips                            ip30_defconfig    gcc-11.5.0
mips                  randconfig-2000-20261202    gcc-13.5.0
mips                  randconfig-2001-20261202    gcc-13.5.0
mips                  randconfig-2002-20261202    gcc-13.5.0
mips                  randconfig-2200-20261202    gcc-8.5.0  smatch
mips                 randconfig-r2102-20261202    gcc-8.5.0  cocci
mips                 randconfig-r2303-20261202    clang-24   sparse
mips                 randconfig-r2304-20261202    clang-24   sparse
nios2                             alldefconfig    gcc-11.5.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261202    clang-24
nios2                 randconfig-2001-20261202    clang-24
nios2                 randconfig-2200-20261202    gcc-11.5.0 smatch
nios2                randconfig-r2301-20261202    clang-24   sparse
nios2                randconfig-r2305-20261202    clang-24   sparse
nios2                randconfig-r2307-20261202    clang-18   sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261202    gcc-13.5.0
openrisc              randconfig-2001-20261202    gcc-13.5.0
openrisc              randconfig-2002-20261202    gcc-13.5.0
openrisc              randconfig-2200-20261203    gcc-16.2.0 smatch
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261203    gcc-8.5.0
parisc                randconfig-1000-20261204    gcc-9.5.0
parisc                randconfig-1001-20261203    gcc-8.5.0
parisc                randconfig-1001-20261204    gcc-9.5.0
parisc                randconfig-2000-20261202    clang-24
parisc                randconfig-2001-20261202    clang-24
parisc                randconfig-2200-20261202    gcc-9.5.0  smatch
parisc               randconfig-r2105-20261202    gcc-14     cocci
parisc               randconfig-r2108-20261202    gcc-8.5.0  cocci
parisc               randconfig-r2307-20261202    gcc-9.5.0  sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                  linkstation_defconfig    gcc-11.5.0
powerpc                  mpc8313_rdb_defconfig    gcc-11.5.0
powerpc               randconfig-1000-20261203    gcc-8.5.0
powerpc               randconfig-1000-20261204    gcc-9.5.0
powerpc               randconfig-1001-20261203    gcc-8.5.0
powerpc               randconfig-1001-20261204    gcc-9.5.0
powerpc               randconfig-2000-20261202    gcc-8.5.0
powerpc               randconfig-2001-20261202    gcc-8.5.0
powerpc               randconfig-2002-20261202    gcc-8.5.0
powerpc               randconfig-2200-20261202    clang-18   smatch
powerpc64             randconfig-1000-20261203    gcc-8.5.0
powerpc64             randconfig-1000-20261204    gcc-9.5.0
powerpc64             randconfig-1001-20261203    gcc-8.5.0
powerpc64             randconfig-1001-20261204    gcc-9.5.0
powerpc64             randconfig-2000-20261202    gcc-8.5.0
powerpc64             randconfig-2001-20261202    gcc-8.5.0
powerpc64             randconfig-2002-20261202    gcc-8.5.0
powerpc64             randconfig-2200-20261202    clang-17   smatch
powerpc64            randconfig-r2302-20261202    clang-24   sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-2000-20261202    clang-24
riscv                 randconfig-2001-20261202    clang-24
riscv                 randconfig-2002-20261202    clang-24
riscv                 randconfig-2003-20261202    clang-24
riscv                 randconfig-2004-20261202    clang-24
riscv                 randconfig-2005-20261202    clang-24
riscv                 randconfig-2200-20261202    gcc-14.4.0 smatch
riscv                randconfig-r2100-20261202    gcc-8.5.0  cocci
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261202    clang-21
s390                  randconfig-2001-20261202    clang-21
s390                  randconfig-2002-20261202    clang-21
s390                  randconfig-2003-20261202    clang-21
s390                  randconfig-2004-20261202    clang-21
s390                  randconfig-2005-20261202    clang-21
s390                  randconfig-2200-20261202    gcc-10.5.0 smatch
s390                 randconfig-r2101-20261202    gcc-8.5.0  cocci
s390                 randconfig-r2303-20261202    clang-24   sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                    randconfig-2000-20261202    gcc-16.2.0
sh                    randconfig-2001-20261202    gcc-16.2.0
sh                    randconfig-2002-20261202    gcc-16.2.0
sh                    randconfig-2003-20261202    gcc-16.2.0
sh                    randconfig-2004-20261202    gcc-16.2.0
sh                    randconfig-2005-20261202    gcc-16.2.0
sh                    randconfig-2200-20261202    gcc-15.3.0 smatch
sh                   randconfig-r2111-20261202    gcc-8.5.0  cocci
sh                            se7206_defconfig    gcc-11.5.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261202    gcc-14
sparc                 randconfig-2001-20261202    gcc-14
sparc                 randconfig-2200-20261202    gcc-11.5.0 smatch
sparc                randconfig-r2102-20261202    gcc-14     cocci
sparc                randconfig-r2104-20261202    gcc-8.5.0  cocci
sparc                randconfig-r2105-20261202    gcc-8.5.0  cocci
sparc                randconfig-r2110-20261202    gcc-8.5.0  cocci
sparc                randconfig-r2302-20261202    clang-24   sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261202    gcc-14
sparc64               randconfig-2001-20261202    gcc-14
sparc64               randconfig-2200-20261202    gcc-8.5.0  smatch
sparc64              randconfig-r2107-20261202    gcc-8.5.0  cocci
sparc64              randconfig-r2306-20261202    clang-18   sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261202    gcc-14
um                    randconfig-2001-20261202    gcc-14
um                    randconfig-2200-20261202    gcc-12     smatch
um                   randconfig-r2100-20261202    gcc-14     cocci
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-2000-20261202    clang-22
x86_64                randconfig-2000-20261203    clang-22
x86_64                randconfig-2001-20261202    clang-22
x86_64                randconfig-2001-20261203    gcc-14
x86_64                randconfig-2002-20261202    clang-22
x86_64                randconfig-2002-20261203    gcc-14
x86_64                randconfig-2003-20261202    clang-22
x86_64                randconfig-2003-20261203    clang-22
x86_64                randconfig-2004-20261202    clang-22
x86_64                randconfig-2004-20261203    clang-22
x86_64                randconfig-2005-20261202    clang-22
x86_64                randconfig-2005-20261203    gcc-12
x86_64                randconfig-2100-20261202    clang-22   cocci
x86_64                randconfig-2100-20261203    clang-22   cocci
x86_64                randconfig-2101-20261202    clang-22   cocci
x86_64                randconfig-2101-20261203    gcc-14     cocci
x86_64                randconfig-2102-20261202    clang-22   cocci
x86_64                randconfig-2102-20261203    clang-22   cocci
x86_64                randconfig-2103-20261202    clang-22   cocci
x86_64                randconfig-2103-20261203    clang-22   cocci
x86_64                randconfig-2104-20261202    clang-22   cocci
x86_64                randconfig-2104-20261203    clang-22   cocci
x86_64                randconfig-2105-20261202    clang-22   cocci
x86_64                randconfig-2105-20261203    gcc-14     cocci
x86_64                randconfig-2200-20261202    clang-22   smatch
x86_64                randconfig-2200-20261203    gcc-14     smatch
x86_64               randconfig-r2104-20261202    gcc-14     cocci
x86_64               randconfig-r2302-20261203    gcc-12     sparse
x86_64               randconfig-r2308-20261202    gcc-9.5.0  sparse
x86_64               randconfig-r2310-20261203    gcc-14     sparse
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                randconfig-2000-20261202    clang-24
xtensa                randconfig-2001-20261202    clang-24
xtensa                randconfig-2200-20261202    gcc-9.5.0  smatch
xtensa               randconfig-r2101-20261202    gcc-14     cocci
xtensa               randconfig-r2103-20261202    gcc-14     cocci
xtensa               randconfig-r2311-20261202    gcc-9.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
