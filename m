Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038313;
	b=gNrWBdjhHylg8yqHYYRcZhwheKsfDuIyVgATfDf9NoXOuLgQg97rUNzWX70RQ0evK3vO
	 +T2M9uQ2zucN3h5aa7gU2rPcG1GbvO40jGen6Aw3E+L+oDjYruJyxivj5NgO/EtQL5F8l
	 5UiDA9/aA3qq8ZjuuHmx8vo+njTL3TUOJgzNUZecbi9yo59nt8W3jhu+8EbK4LZifVTcA
	 RDlHwuuScUn2gLgs6QfHAYZN1EARCwSclsAotpEA3NmdXNErdroiOZPpauZdJGSD8Hlxz
	 /xNR9czXsD7UBVF2iPpI41IdqqXrtwYFe4X+hLNLXZdlWgZ6LjNnoyXxaHCq6FCLVPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038313;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=MOXE/XcikRYklXFs6blu+F+/aSicNPIh5rtq1h5zN0c=;
	b=2KSYOpRyQFzIQIYdtwCUxQERCZX+FtMyTTGt9FkzsWkBxRL3KE2wEhjPBQyC83+NW1Fz
	 rBUsM+iLWvVUsKIxPMnGk3MHmUhaNMBZnJIFZC1YEv0hlvdkP/DyWX2/dDpaPIF2r0wFL
	 eJcY4qy9GjfmMYEGow2wUimX8MO2HdU8IIuHbE3PavLiiS3QgWfu4whONBogVf9ikFibD
	 nfVj/U/cbjrZpKwKOcTEykDRnWaa+wIQeZrbPqtEYNl0b8LoO9j10Eufr8KR9PnOOMG/+
	 jENMCuK2zpKJFdkVQLp04DbXV/xhdZoJtvufhi91eCWpAIH4PbFroWR9EbDXb2EjWKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=afWeE43e;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A883606A31C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 11:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A883606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=afWeE43e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796038313; x=1827574313;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=MOXE/XcikRYklXFs6blu+F+/aSicNPIh5rtq1h5zN0c=;
  b=afWeE43eHdDhfqJfm77+gzdb0eoT02R0++BV1fGinHOcymdFRVmDRN1i
   EPyokLEXPsUyB8MRfMVOkAZnm4m6vrMwTxoL3gXOTNyybYJvV01ySsFJr
   k/yq43t+wLAE3L71ByRrupDzuj/22X46n0ZF76JnJQ95Tai59Urk9MEwr
   2Lk6gHHCGwxGgjvT/vQx720EFdpXox7XHlskLS/X1a/Ol4Lgy3etOJjeA
   uAsIplLpxDoU4pZIp3wLqw3E+KZcyzNAK6DZB6RIYOoqjeh9hQhRZhdWm
   HADuIoVvYlgRjpZHd7UQ31XE+G4AVoUgyQf31I71OakkovF2PKmQ/3brw
   w==;
X-CSE-ConnectionGUID: Ly98iSYaQKuRfEBw7k9hWA==
X-CSE-MsgGUID: 03c/cQWBTp6l50WZ4AblMg==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4869078"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4869078"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 03:31:52 -0800
X-CSE-ConnectionGUID: hzabQOJ+TSeDCwHY8KzSCw==
X-CSE-MsgGUID: z/ht8QAHQ/yQK+uBNa87Hg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12900436"
Received: from elitpts26.ger.corp.intel.com (HELO 1421a3f665cf.iil.intel.com) ([10.189.180.26])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 03:31:50 -0800
From: Andrei Otcheretianski <andrei.otcheretianski@intel.com>
To: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>,
	johannes@sipsolutions.net
Cc: Andrei Otcheretianski <andrei.otcheretianski@intel.com>,
	linux-wireless@vger.kernel.org,
	kavita.kavita@oss.qualcomm.com,
	vamsin@qti.qualcomm.com,
	vganneva@qti.qualcomm.com
Subject: Re: [PATCH wireless-next v4 18/19] wifi: nl80211/cfg80211: add NAN group key capabilities to NAN functions
Date: Mon, 30 Nov 2026 13:31:46 +0200
Message-ID: <20261130113148.1811955-1-andrei.otcheretianski@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261118063554.2260397-19-shivani.baranwal@oss.qualcomm.com>
References: <20261118063554.2260397-1-shivani.baranwal@oss.qualcomm.com> <20261118063554.2260397-19-shivani.baranwal@oss.qualcomm.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Nov 18, 2026 at 12:05:53PM +0530, Shivani Baranwal wrote:
> diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
> @@ -6781,15 +6800,15 @@ struct wiphy_radio {
>   *	regulatory information in the frames it builds. The driver implements
> - *	@nan_ndp_initiate,
> - *	@nan_ndp_respond, and
> + *	@nan_ndp_initiate, @nan_ndp_respond, and
>   *	@nan_ndp_terminate callbacks. It supports
>   *	%NL80211_CMD_NAN_NDP_INITIATE, %NL80211_CMD_NAN_NDP_RESPOND, and
>   *	%NL80211_CMD_NAN_NDP_TERMINATE, and

@ only refers to members of this enum, these should be
&cfg80211_ops.nan_ndp_initiate etc. Also needs a rewrap.

Thanks,
Andrei
