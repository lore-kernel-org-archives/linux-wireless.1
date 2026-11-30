Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796034115;
	b=hXPclJg30Uv8nHQGToN1kM70hHAs4bni8yvvKtrj6/zQqJKIHjurMQP39xC290Wg0Giv
	 4FxaOW8FjfkT41zj4foSa9jWrXlhI3qWIC5hACHGvvka0hcPoG2V6JnEhJoPf6FwEIgfH
	 jp5qT2Pwhpxln5B7pVvxUAj4cysxgBbunQVVdqBrse0qcPR0P49af9ZogdKQAgfLVBDaZ
	 Rysarmv0V0+53UagVsdhuvr0qJOGZNZps56Hsv7V3Z3+qIxNDTdykjxstXBR3dumaNUgB
	 YosmR6wnMhk5/uMzsHqS7GzlP9Hvy23/6HnTz8KWdHQ6NteG5ajNbYeC3WtSlphW2EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034115;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=vL9hBOMW/hJIGBq7pkP3PFq0Ug0SyAj3T9FONuxEu6U=;
	b=Y/oAN+ECSs/JHCv/wZNzMQx0FfMxpnsz1vDE76RUXKchG1H8TFtTtU1UfYy7+3z8pM31
	 BsbuGs9yujOCQMNhbTteKe3tTYX2cxbA00LYrvi8jAM4v4X0uZKQ3djGEfwmGqbI96nUf
	 SqU4wcPeJjihrECTyQTVDTQvwg8R1XCxnRiF3CmanpBtG/L8vU8dXQhkcCA6JaJBbiSEv
	 mWSrdIEAgwPwaRbiyijImbuGVs2ild0Y+oWNL83lLHAggRbU7XHg4sW3NRMDi2YE/QmUh
	 hIbPFmYpooMcjxIAkXQzrS2EfM5KnhNLyrzk7AqBJ01pYOxWngfDMi2Kur1JnU+fEZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QSkHtjSA;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D886A606A327
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 10:21:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D886A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QSkHtjSA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796034114; x=1827570114;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=vL9hBOMW/hJIGBq7pkP3PFq0Ug0SyAj3T9FONuxEu6U=;
  b=QSkHtjSAnGUdlmrPySzTfFTcxkwxAGNzVQVimog/VTq+ogjZar8bUdXi
   sseuQf0zsEwDnSWfp8n2zkRzKZM0D6zSwA9k6kw0TES0zrx/zglSd1qGj
   tFdsGAYtw5Gi9S8k5qpJErsgok7E5/68Ujs1VsA+P3kEOfdo7krAmyluF
   TZ0ztticOkVwjZvpOV8OJWQ1smtiw3TUhf8VOjBdynRoZj/DO1lHMtlPC
   erEuY/vDxax4CUEmAQNjNS9abJpH5SHcVrPQa99Ea+p6WoO7zQEqJEBSb
   mz9yJ4ooAKXcfkLamTXz64oQac1J0DG0r9QyNLC2jXFQFIn5q0XqlMUV+
   g==;
X-CSE-ConnectionGUID: CbBoV/c6Sf2E17QiGhCKyg==
X-CSE-MsgGUID: RoD0Yx4XTz2JNbIPB04Bgg==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4790105"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4790105"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 02:21:53 -0800
X-CSE-ConnectionGUID: Q5pZy+vNR9eQTslOQ3ZtEA==
X-CSE-MsgGUID: pakxuBsBQ3qtTldBBpJEEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="13066795"
Received: from elitpts26.ger.corp.intel.com (HELO 1421a3f665cf.iil.intel.com) ([10.189.180.26])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 02:21:51 -0800
From: Andrei Otcheretianski <andrei.otcheretianski@intel.com>
To: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>,
	johannes@sipsolutions.net
Cc: Andrei Otcheretianski <andrei.otcheretianski@intel.com>,
	linux-wireless@vger.kernel.org,
	kavita.kavita@oss.qualcomm.com,
	vamsin@qti.qualcomm.com,
	vganneva@qti.qualcomm.com
Subject: Re: [PATCH wireless-next v4 14/19] wifi: nl80211/cfg80211: add support for NDP status indication
Date: Mon, 30 Nov 2026 12:21:45 +0200
Message-ID: <20261130102148.1790037-1-andrei.otcheretianski@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261118063554.2260397-15-shivani.baranwal@oss.qualcomm.com>
References: <20261118063554.2260397-1-shivani.baranwal@oss.qualcomm.com> <20261118063554.2260397-15-shivani.baranwal@oss.qualcomm.com>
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

On Wed, Nov 18, 2026 at 12:05:49PM +0530, Shivani Baranwal wrote:
> diff --git a/include/uapi/linux/nl80211.h b/include/uapi/linux/nl80211.h
> @@ -1617,6 +1617,17 @@
> + * @NL80211_CMD_NAN_NDP_STATUS: Notification-only event sent to userspace on
> + *	the initiator and responder sides when NDP setup finishes, successfully or
> + *	not. If %NL80211_NAN_NDP_ATTR_ACCEPT is present, setup succeeded and
> + *	%NL80211_NAN_NDP_ATTR_RESP_NDI is present; otherwise the notification
> + *	carries %NL80211_NAN_NDP_ATTR_REASON. Also carries %NL80211_ATTR_MAC and
> + *	%NL80211_ATTR_NAN_NDP. Exactly one status notification is sent for each
> + *	setup attempt, whether initiated locally or from an indicated peer request.
> + *	It is sent after success, failure, or timeout, including when the peer does
> + *	not respond.
> + *	%NL80211_ATTR_NAN_NDP, including transport information when it was
> + *	included by the peer.

Leftover? This last sentence doesn't connect to anything.

Thanks,
Andrei
