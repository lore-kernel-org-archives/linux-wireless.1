Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038055;
	b=jqTINZO6QTVcweImCS1zoqp1f+JPIFnt942lIc3g7483qvZ6z7YOn0mBZn4vYPMk7p1s
	 56cduPxq9Vh9Ti2gVL37Vvc5shfwOqdacoL2Pdggkxsz5TYcEY6O9bFaWN8xFvoWIQsNr
	 KqN1JLNgjp/23ZvAD/yUedHe5fN3pmvmJrZ7swTBHbZ+fXzwB2PO757Xu7cunzMBRraX4
	 yc9uiPeSU+FQWgYh+Iabk5QOGb74JQ/3Hdh+JRqWUs4CNSV9uDc/9nrJ3iAg2UfSw4Md5
	 Y+AqFL7s2nULq4n9H3Hj2n73hRUVaU4HNf7gCBUyZaGWX9NJsxhCRYf9WHdADLfRdfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038055;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=WCrThGj7EOya7mnB2hWrIBSyTddcYphvI+6OrJRcqOQ=;
	b=B8RZHgoYXboKwEHjLBj5pLjlXEI6TIeOVIif/9E6USuWA/5dtAHuW+DAJlpmtAyZL5iL
	 wjcJBAU/mHdzlfy++L4jvQ0Vx3SGbcaNTz1Dg8IEM0cEJHT+36t1rAt8br/Ae180TjwWy
	 O7X05ChJDIuedkmwO4oLLPUlM8uC1511mNFqE/5UL4o3ig+N7tydBwZFY16YNZhLza/9S
	 fuA4kIpjo3BYQ/Eur14zzU1jpktONOBxmkBZGJ8hSUklnnb02+jXDzrAMTArd21ins0OA
	 V3bmGuZNkGsyYFuhvc9/YBKfJ+G15OX1HGikC9sEPHTAlBnRV82SISsQxw0A0RK/HVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mAeaqwhu;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6387E606A32C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 11:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6387E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mAeaqwhu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796038054; x=1827574054;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=WCrThGj7EOya7mnB2hWrIBSyTddcYphvI+6OrJRcqOQ=;
  b=mAeaqwhu21bAlgi5b7Yf/0vhrAlgAzJQnj8l1kFY7dOaIFS0DaF7Cxj7
   SqxfxziFTVKj/dHOnP9oYQFTa1tDdLYs3K+6beaLivUmzJ64s+FJl5CTd
   dODLRvfcC7Yigv7IVE38IWzqvpmoYt59vwvXvQ63oxKlaA482okSq/yQe
   +DGvOqqDgG19mw+aoFZqJcD9UQLdKGbYy5f/vdDRV5INB1b0cRlxceZ6S
   Rv/4gBnOGn8pZAuTOfdRmdcW3QfR/lnrkZviUzKJbIPpwHGeaY6TvzkXy
   fFQkYWOuVeCGVzNZqfAZNBHrg9njuppoefCrLP95Aauvcega23qeShsjv
   w==;
X-CSE-ConnectionGUID: HTKs8JDQS4eZjrAjkqpwJw==
X-CSE-MsgGUID: BCN5Tjg5TJW8v61J/F2EyA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4768687"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4768687"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 03:27:33 -0800
X-CSE-ConnectionGUID: PUbGk6BrRLS+dtCQ1TsqJA==
X-CSE-MsgGUID: HyOusbFGTgmOeodpWWpDCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="14670446"
Received: from elitpts26.ger.corp.intel.com (HELO 1421a3f665cf.iil.intel.com) ([10.189.180.26])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 03:27:31 -0800
From: Andrei Otcheretianski <andrei.otcheretianski@intel.com>
To: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>,
	johannes@sipsolutions.net
Cc: Andrei Otcheretianski <andrei.otcheretianski@intel.com>,
	linux-wireless@vger.kernel.org,
	kavita.kavita@oss.qualcomm.com,
	vamsin@qti.qualcomm.com,
	vganneva@qti.qualcomm.com
Subject: Re: [PATCH wireless-next v4 17/19] wifi: nl80211/cfg80211: allow extra NAN attributes in offloaded functions
Date: Mon, 30 Nov 2026 13:27:27 +0200
Message-ID: <20261130112729.1811867-1-andrei.otcheretianski@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261118063554.2260397-18-shivani.baranwal@oss.qualcomm.com>
References: <20261118063554.2260397-1-shivani.baranwal@oss.qualcomm.com> <20261118063554.2260397-18-shivani.baranwal@oss.qualcomm.com>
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

On Wed, Nov 18, 2026 at 12:05:52PM +0530, Shivani Baranwal wrote:
> diff --git a/include/uapi/linux/nl80211.h b/include/uapi/linux/nl80211.h
> @@ -7980,6 +7980,15 @@ enum nl80211_nan_func_term_reason {
> + * @NL80211_NAN_FUNC_EXTRA_ATTRS: binary attribute containing additional NAN
> + *	attributes to append to Service Discovery Frames transmitted for this
> + *	function. Each attribute is encoded as a one-octet ID, a two-octet
> + *	little-endian length, and that many body octets. It must not contain
> + *	attributes that the device adds itself, such as the Service Descriptor
> + *	attribute or attributes derived from other function attributes. Typical

How would userspace know which ones those are? Nothing checks it either.

> @@ -9564,6 +9574,10 @@ enum nl80211_s1g_short_beacon_attrs {
> + *	%NL80211_NAN_FUNC_EXTRA_ATTRS for NAN functions when the NAN Discovery
> + *	Engine is offloaded. This capability is not available when
> + *	%NL80211_NAN_CAPA_USERSPACE_DE is set.

The second sentence just repeats the first. Same in the cfg80211.h flag
doc.

Thanks,
Andrei
