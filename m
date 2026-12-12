Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797104636;
	b=zYEIFTwb3uZw7hQ30uft5lbGlxpD4kb+/MnJwRXf83snr0X1mTy6l0ageWvMc/rIGCsH
	 a10h+UiMxWcZsZsFPjQn4axVLaDdghxhvPVDsCDddDioLkCRot1qLNKXYt4N8df6ZRE0N
	 K/o+dVpYbnBZykbQlEoZh4mnGBiQ8cG/kCBVSCiW6cWj4k9XniFXH8TWTNJn2RCaBc8Y3
	 aXKjtIfwz4RKpIykXMNSQiGfI23fegAXFqnwfRvGI7INRSzXaQdz7A5zFHoqVRQos16eJ
	 hgglaVXrGaz7T43GAO0lDxNaQg9lIdhtgtRcc2haqJwB4acRevkoxCnaFtABZi1p4zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797104636;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=bz5tRCUdWSIp6FIfsl3aaCzc9x1TqQss1Nqz27YxXJ4=;
	b=yH/N0gh8nkLMU3LUCi6SC9kNh2linsW1yiZrad/dinxtR3SEUGj4trsVLPH9ckNGm3qs
	 R1oe3K7yYv+R0uzBw+veXzRHyVDy35l7giY1uDtRrwET62SCiyxgePPfUu71vpUeXslT5
	 FZqaN+CFbr8f6zQrAtOZr8DCMs0IX6r8lN2hpqroAqPIZefwAk14mRkPmSnPt9//KQfMK
	 IcnAvjWERAn1bwA+Nghtf167kgCHIPV7k3dCFZMxY6f18iqmBvKppfhxTWtma5Gp6QCMy
	 8LhgRB0KOU9+d4EUK65d1i9b7OQlN9nAzMo2dxT0R53TNSSMiAfjSNijBouI5ahoScA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jyzoNUcd;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F30606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 19:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5F30606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jyzoNUcd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797104635; x=1828640635;
  h=date:from:to:cc:subject:message-id;
  bh=bz5tRCUdWSIp6FIfsl3aaCzc9x1TqQss1Nqz27YxXJ4=;
  b=jyzoNUcdTDPrQjxBra9tyXc8WCCCNIz0U6RFbXjkBX4dRth5kkhnS1D6
   tZ9SAgo4FX2R5cZDwUbVQqrpb1rkvCkEJOZo6umweA9NPQJtc/zHMRO33
   6eMNq+D07nOuRaPXWqvJUOnESbv5rUwh3NfBoPXUV7np0a8xZx9YKOQQj
   bxyOjxNrIXJBrtjjeN4hVNqCBdU6Erj6PCJpdv9KktfOsw6618iRFjAE+
   TlFuXjGJi4suitgqZ1B9hRB8ayeNbyxoofXKawUD8k2qY8jKTCFBKqVG6
   4qiQH9fTeMxitX+jT5y5DP5f7Sgq1s+tnqBtOw7MoP9QtyC49afi136AA
   Q==;
X-CSE-ConnectionGUID: Jgv9md4nTH+Qwpaga3bGeA==
X-CSE-MsgGUID: rjVXe4k/TK+zSdv1akkDzA==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6150388"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6150388"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:43:54 -0800
X-CSE-ConnectionGUID: 5vFPXrk0SkKRfVRO2mEVKA==
X-CSE-MsgGUID: RXFJ/eA5QW2AxAUlDVubmQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16089884"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa004.fm.intel.com with ESMTP; 12 Dec 2026 11:43:52 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcT0X-00000000DY1-2qoK;
	Sat, 12 Dec 2026 19:43:49 +0000
Date: Sun, 13 Dec 2026 03:42:53 +0800
From: kernel test robot <lkp@intel.com>
To: Paolo Abeni <pabeni@redhat.com>
Cc: Johannes Berg <johannes@sipsolutions.net>,
 linux-wireless@vger.kernel.org
Subject: [wireless-next:main] BUILD SUCCESS
 cf8d283d5db69d013f68d308a08494e48075f6a6
Message-ID: <20261213034253.95csPg5V-lkp@intel.com>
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
branch HEAD: cf8d283d5db69d013f68d308a08494e48075f6a6  Merge tag 'wireless-next-2026-12-03' of https://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless-next

elapsed time: 2949m

configs tested: 66
configs skipped: 132

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
arm                     defconfig    clang-24
arm      randconfig-2000-20261211    clang-19
arm      randconfig-2001-20261211    clang-17
arm      randconfig-2002-20261211    gcc-8.5.0
arm      randconfig-2200-20261211    gcc-8.5.0  smatch
arm     randconfig-r2104-20261211    gcc-12.5.0 cocci
arm64                   defconfig    gcc-16.2.0
arm64    randconfig-2000-20261211    gcc-8.5.0
arm64    randconfig-2001-20261211    clang-24
arm64    randconfig-2002-20261211    clang-17
arm64    randconfig-2003-20261211    gcc-8.5.0
arm64    randconfig-2004-20261211    clang-19
arm64    randconfig-2005-20261211    clang-24
arm64    randconfig-2006-20261211    gcc-12.5.0
arm64    randconfig-2200-20261211    clang-24   smatch
arm64   randconfig-r2301-20261211    clang-24   sparse
i386                    defconfig    clang-22
i386     randconfig-2000-20261211    clang-22
i386     randconfig-2001-20261211    gcc-14
i386     randconfig-2002-20261211    clang-22
i386     randconfig-2003-20261211    gcc-14
i386     randconfig-2004-20261211    gcc-14
i386     randconfig-2005-20261211    clang-22
i386     randconfig-2006-20261211    clang-22
i386     randconfig-2007-20261211    clang-22
i386     randconfig-2008-20261211    clang-22
i386     randconfig-2009-20261211    gcc-14
i386     randconfig-2010-20261211    gcc-14
i386     randconfig-2011-20261211    gcc-14
i386     randconfig-2012-20261211    gcc-14
i386     randconfig-2100-20261211    gcc-14     cocci
i386     randconfig-2101-20261211    clang-22   cocci
i386     randconfig-2102-20261211    clang-22   cocci
i386     randconfig-2103-20261211    clang-22   cocci
i386     randconfig-2104-20261211    gcc-14     cocci
i386     randconfig-2105-20261211    clang-22   cocci
i386     randconfig-2200-20261211    clang-22   smatch
i386     randconfig-2300-20261211    clang-22   sparse
i386     randconfig-2301-20261211    clang-22   sparse
i386     randconfig-2302-20261211    gcc-14     sparse
x86_64                  defconfig    gcc-14
x86_64   randconfig-2000-20261211    clang-22
x86_64   randconfig-2001-20261211    gcc-14
x86_64   randconfig-2002-20261211    clang-22
x86_64   randconfig-2003-20261211    clang-22
x86_64   randconfig-2004-20261211    gcc-13
x86_64   randconfig-2005-20261211    gcc-14
x86_64   randconfig-2006-20261211    clang-23
x86_64   randconfig-2007-20261211    clang-23
x86_64   randconfig-2008-20261211    gcc-14
x86_64   randconfig-2009-20261211    clang-23
x86_64   randconfig-2010-20261211    clang-23
x86_64   randconfig-2011-20261211    gcc-12
x86_64   randconfig-2100-20261211    gcc-14     cocci
x86_64   randconfig-2101-20261211    gcc-14     cocci
x86_64   randconfig-2102-20261211    gcc-14     cocci
x86_64   randconfig-2103-20261211    clang-22   cocci
x86_64   randconfig-2104-20261211    gcc-14     cocci
x86_64   randconfig-2105-20261211    clang-22   cocci
x86_64   randconfig-2200-20261211    gcc-14     smatch
x86_64   randconfig-2300-20261211    gcc-14     sparse
x86_64   randconfig-2301-20261211    clang-22   sparse
x86_64   randconfig-2302-20261211    gcc-14     sparse
x86_64  randconfig-r2103-20261211    gcc-14     cocci
x86_64  randconfig-r2304-20261211    gcc-14     sparse
x86_64  randconfig-r2305-20261211    gcc-14     sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
