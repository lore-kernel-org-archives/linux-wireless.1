Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796034803;
	b=XJqm4c5LjLEySeCxF43L1y6xOR47h6LTKo2o9SFR3fc5kypbRk7fm1zPuObFPKKKnnfE
	 /eqxkxO+JWkFp1TT62bRw94EjPXmZ6drNnuqCxxI49VuUhP+QfVSZO9HN0rbpEzYyA+H9
	 ewDMbKWhk3AUrUBueZ/I/hE8NGuSg+GaFffs9U+8Z6kREH648FeJBBU1chioc3fpAs7AV
	 RJ0TSIFNc/FFqOLf6dMUCCwA2qtINJjcEXitCLNWYCI1mlYPXL5LOxlNlLhbpkdRgvO+E
	 gRhRnUaZtrBJRIsRZFOi5JSqo3dV5unMaVOzeLzjx1LWWPFL3DIy3pKX2PLyHCAylbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034803;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Sbdc6oZ5cBjNJeKjzxF7mz8biXh+zoLjR41MPx2mBYk=;
	b=Ywo65xMNJfcZNN1Y+45Azhm59VpUmK1DhXTetZlc5dPzTeMdBQvjAYPov7FjzwdHkLkj
	 YFD54sPslVwxbPCCZuV1r3GRAU4oj6Wpke/h2Ej1BYAp7dn8yxgTtozgkmbMnCnR9/eMK
	 A/WWQxcgcfaUVAJygrUpA3jlqP0guni43GIbj/mfxACUpcxG9IbhiZktZMPDydXQFbp1N
	 B5ILrmHgspIoivEIEkPfKEwHG39bOff3cKDNpn2fFne5Q/YI2Y+eGA3meusGKJH1CRF+j
	 g0lcrzFyUggALM3Ntwqqd8w3LRKomvDhpzL++V8uxoJbYUD9ROHTdjC6tJBnh94W+nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fZqQKkuO;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B23606A31C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 10:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9B23606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fZqQKkuO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796034803; x=1827570803;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Sbdc6oZ5cBjNJeKjzxF7mz8biXh+zoLjR41MPx2mBYk=;
  b=fZqQKkuOsHQPETSeUPKevzNiofNmuT1cINFUKCgMjnbZ0vnp1NGb8g6S
   MSr+pSGW90j0Cj8oRjeLNqu3mS25NTKP9rDEsJWbMRn7AGJBUdeX4eP6H
   7UU0LxzmMMpafFUuvhLEZFz8ekJEdV05MBEob/JWTbpT0XEksD3dYNeDV
   k0bOiUa/w5m96kwkqPqdWMkovaohBBNA+bVr8LEkAvp0/t08DJWkCZ0+4
   z1xaSPryN2Pz+kcTOhgPC34kypmh9wB1NpZp9wrUx4sawtKZJ4tI1L7aF
   14NqsRWw55M0jIpLfOu2Y2EFVcOL+rgX9hdNc5OwfrYVZgOpjssr4WbaD
   g==;
X-CSE-ConnectionGUID: CiKLbORXTeKJHMaHmddaPg==
X-CSE-MsgGUID: /JBIT64KQ5ivIdE1SlojcA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4763616"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4763616"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 02:33:22 -0800
X-CSE-ConnectionGUID: UEsMBWROSf2u/D3xApYYCw==
X-CSE-MsgGUID: pM2eLBp2S6CYqAr1H9qfhw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="14905244"
Received: from elitpts26.ger.corp.intel.com (HELO 1421a3f665cf.iil.intel.com) ([10.189.180.26])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 02:33:21 -0800
From: Andrei Otcheretianski <andrei.otcheretianski@intel.com>
To: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>,
	johannes@sipsolutions.net
Cc: Andrei Otcheretianski <andrei.otcheretianski@intel.com>,
	linux-wireless@vger.kernel.org,
	kavita.kavita@oss.qualcomm.com,
	vamsin@qti.qualcomm.com,
	vganneva@qti.qualcomm.com
Subject: Re: [PATCH wireless-next v4 16/19] wifi: nl80211/cfg80211: support updating an offloaded NAN publish function
Date: Mon, 30 Nov 2026 12:33:12 +0200
Message-ID: <20261130103318.1790305-1-andrei.otcheretianski@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261118063554.2260397-17-shivani.baranwal@oss.qualcomm.com>
References: <20261118063554.2260397-1-shivani.baranwal@oss.qualcomm.com> <20261118063554.2260397-17-shivani.baranwal@oss.qualcomm.com>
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

On Wed, Nov 18, 2026 at 12:05:51PM +0530, Shivani Baranwal wrote:
> diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
> @@ -4735,6 +4735,21 @@ struct cfg80211_nan_func {
> + * @serv_spec_info: replacement service-specific information. The pointer is
> + *	valid only for the duration of the callback and must not be retained.

That's true for any cfg80211_ops argument, no need to spell it out (and
it's repeated in @nan_update_publish too).

Thanks,
Andrei
