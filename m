Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033669;
	b=WHQMG8bBWT3n2HMQKrcpGXSNvPLKOI9L2t8AbT21FVJWs4uK8A6jiF8izLrsyj4otzhG
	 JOV98TeK1t3+bQRcwJTM2HgTBvjPD75jZzMcvYr/e5Yxj1UkEVwSSJmeAeZnq8Pt1JCze
	 thmd4JDYZYNXe8nHCUHjsHm6d3X5Ub7UTgOEuvjvkyRJJonsFo0xp34z9iN7IX275ZRim
	 z1UkPjFjGh7woHQZ1AIYO8KSM7hr71/mf7W8+CTfXEsLY/JusWn3qCjTWG9oXuoPR3xJa
	 Ax2+aP6Xk8HyuRn0v/N9rliWYCiPQOpnj5W5J7++1J7dVI2aH+aVdrjMFA0t5INmluw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033669;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=4fiPnYbK80dD9gECHcPIQ2qX1BgLzWUOzN8r87jYEmQ=;
	b=HGE12TLxm+Ym31oPt4W0orWdU8jMXlLzYQPc1tdPXYEVI319hoxKsOierGE6Y37ELRn/
	 ICvVk89A9WfFv1NE0hDbWH+67reVPZCa8w55xK9C+VvJXb7W2r3suvvxBYt1at9uvlwnZ
	 um4nYg4LZdw61Al0bLBA4CnPTjkN/kKwaMI5Kom0cByzImptuq7mUTr6Ez5UrISwaSzbd
	 PrgkX4vebjqavKDta5tR3XcYqJwbAVxXjiFua/ZUFW6tTT7N/LiDacpISfeKs0T+nLkXr
	 P1GdyNGSFsDfbCsNSmslXqPciLUhjeXrWcizaArthiYyVw7EqDcYZkoISsqCsamX4gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jdBJVK5I;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 000FD606A335
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 10:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 000FD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jdBJVK5I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796033669; x=1827569669;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=4fiPnYbK80dD9gECHcPIQ2qX1BgLzWUOzN8r87jYEmQ=;
  b=jdBJVK5IQThX9j5SmkHpsMpSs5dhUO7ieRrarJAwmW+lelx++ruRM+Nx
   cl9Jnuy00N6ZL32QtDSUfxAwP2rwIFdnJdZSakyMLj19OAgGq7cJ502Fm
   lla2WGv5ao+orhglpIaitt55fHgZgQehgZj9FPtw+FTrBtZy7Wy9+iO7m
   36UzKj9v3tYXSqR8BwndNNNRCKp1yHHXhrlkFkP3CrEAd24vKKEe3Qm44
   Sw7oWMFxekFgaOIjRkZgixRhk1iOjEcKaXR3wySB9NnMy/leP60Rv+rbE
   E7+BB+ZSZpflPXFgcatCKlZ7wIlxs7PqkI0aPS1AWcm10/gzT5ftWvmzD
   w==;
X-CSE-ConnectionGUID: tYzqW5MORPi6rddHM8HZXw==
X-CSE-MsgGUID: JDQskIToTq+q6mhtPYxzQA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4789354"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4789354"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 02:14:28 -0800
X-CSE-ConnectionGUID: H86zsaPdSASjkyP5x+PRqg==
X-CSE-MsgGUID: QmoFS9O5RQKruZuQnQPa1w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="14656590"
Received: from elitpts26.ger.corp.intel.com (HELO 1421a3f665cf.iil.intel.com) ([10.189.180.26])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 02:14:27 -0800
From: Andrei Otcheretianski <andrei.otcheretianski@intel.com>
To: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>,
	johannes@sipsolutions.net
Cc: Andrei Otcheretianski <andrei.otcheretianski@intel.com>,
	linux-wireless@vger.kernel.org,
	kavita.kavita@oss.qualcomm.com,
	vamsin@qti.qualcomm.com,
	vganneva@qti.qualcomm.com
Subject: Re: [PATCH wireless-next v4 09/19] wifi: nl80211: add NDP offload
 capability advertisement
Date: Mon, 30 Nov 2026 12:14:12 +0200
Message-ID: <20261130101423.1784430-1-andrei.otcheretianski@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261118063554.2260397-10-shivani.baranwal@oss.qualcomm.com>
References: <20261118063554.2260397-1-shivani.baranwal@oss.qualcomm.com>
 <20261118063554.2260397-10-shivani.baranwal@oss.qualcomm.com>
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
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 18, 2026 at 12:05:44PM +0530, Shivani Baranwal wrote:=0D
> diff --git a/include/uapi/linux/nl80211.h b/include/uapi/linux/nl80211.h=
=0D
> @@ -488,7 +490,9 @@=0D
>   * @NL80211_CMD_NEW_STATION: Add a station with given attributes to the=
=0D
> - *	interface identified by %NL80211_ATTR_IFINDEX.=0D
> + *	interface identified by %NL80211_ATTR_IFINDEX. For an offloaded NDP,=
=0D
> + *	the device creates and removes the NDI peer station; userspace must n=
ot=0D
> + *	add a duplicate station.=0D
=0D
This isn't enforced anywhere, and it's now said in four places=0D
(NEW_STATION, NAN_NMI_MAC and both OFFLOAD_NDP docs). I'd keep it only in=0D
the capability doc.=0D
=0D
> + *	%NL80211_CMD_NAN_NDP_INITIATE,=0D
> + *	%NL80211_CMD_NAN_NDP_RESPOND, and=0D
> + *	%NL80211_CMD_NAN_NDP_TERMINATE, and reports peer requests, setup stat=
us,=0D
> + *	and termination with %NL80211_CMD_NAN_NDP_INITIATE,=0D
=0D
nit: please rewrap this paragraph, some lines here are over 80 cols and=0D
others are cut short. The over-80 thing shows up across the whole series=0D
(09-11 the most).=0D
=0D
Thanks,=0D
Andrei=0D
