Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798756803;
	b=ZfxqVwaOHb3KCV14fUWPIjPb8+AbSdPOCXY3mY19Ql/U27Q4DYgYhx0i6VDwlTleC+YA
	 T+WASOHHFlEb9qYSAk/X+iXhX8cnYO4AT8Y5dAELg96hRz0/IyZfW0/kCDyva5+4wQloo
	 zbRmhrK1K4sghmjPVf2lc3C1fF/nE1oTtVRIWnSMcIgCQxiQOsRK4ZtMmj7Ss/NuC1zpD
	 D7RcKoPnAZ2QhvVxM7ypw1oJyerFSOrJCWx2aBk8IZ7V/uHfaADKUvj73+aW+bcyW7cFo
	 XewX5wxoJmJJXzzc+MvezulWb4CcfN7HEjkt54sHqc8ca7437bUKgDljS8bv2iSNafQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798756803;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bEQfGhgNRynNxYVtkbdiPhkfWCIIw+0iVXkc+nUGtg8=;
	b=Uwyk8LkpxkvZGuMu5JJJULXvsN92MScn/Yize3dFEIQ+w7bNbTMhp+hZfz0/f8C1v0V3
	 diGt2OvtWApTEk90/ftSIkUyvEhw8yywhAeAbm9jEXk9rVusvBrTz+4v6wwtBg/XRQlKr
	 k+j7eh7w5TJs3z6JirDC2AzLK3Hf4tAsy5iRyeXFKCHdschgtMAGuLNZyKvaCXkHBNLy3
	 rnpmIyZmIPhgHPIw6J7ZwVFSa5AuM0yr+oVTSNMmoVndN++ZoaT9L+LE2EkExjClEAhh3
	 Qxk+n1IfygbNQMlr+pt9BZW6W4OBlI1wx1LC034nYsq6reKNL9ggIveP+TzxMIjT43A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=justthetip.ca;
	spf=pass smtp.mailfrom=justthetip.ca;
	dkim=pass header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=isVbmgrS;
	arc=none smtp.remote-ip=91.218.175.178
Received: from out-178.mta0.migadu.com (out-178.mta0.migadu.com [91.218.175.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC9D5606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 22:40:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC9D5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=isVbmgrS
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jdKjpbZkTxq97SdUvJqoT+agdPfz9PmK3W9xuPl7ECA=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798756800; v=1; x=1799361600;
 b=isVbmgrSaL2jJMqifeqC/ICOtmgl4jBTOtWwBr7np9BPZ2dktSpEifr18VySusV2tLPqATSL
 /bCl3emetuPp0eDD4PQJgOEL7N4WkPaClzxEcN8+Q8HKZfMzkBu47LzvhMZElDJW0F5Cn34nG/e
 8GVWsGb/AlM6vlcGoeq0LV3gX0WuUvC9mJTi5I3CKBnNrvUT8ZqGtnab2ThewMDO7P96QOoHgcU
 ibyOR6pCeMT/HRW0jxk4/+Bs8PI7W607hGr1ew3Ws5mPNW49DFNh25wRka/Atlo5afCHQeqIYZX
 7JSfp9Udtly+iaE8Ft3vhcuRWAeXlXX/lf5Kpw9TvnicQ==
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 65ddea2c024b3fe8;
	Thu, 31 Dec 2026 22:39:59 +0000
X-Mizu-Trace-ID: 65ddea2c024b3fe8
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: patrik.hrzic.sk@gmail.com
Cc: linux-wireless@vger.kernel.org,
	linux-firmware@kernel.org
Subject: Re: [REGRESSION] mt7925e: Wi-Fi throughput collapses to ~20 Mbps with linux-firmware 20261224 (MT7925 build 20261126113102), fine with 20261124
Date: Thu, 31 Dec 2026 15:39:51 -0700
Message-ID: <20261231223951.34919-1-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAGJg5VckVQLYL36770Vf1ZT_NnP_pJ2Hy6c0UEfGAvgYaG3r7Q@mail.gmail.com>
References: <CAGJg5VckVQLYL36770Vf1ZT_NnP_pJ2Hy6c0UEfGAvgYaG3r7Q@mail.gmail.com>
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

On Thu, 31 Dec 2026, Patrik Hržič wrote:
> i.e. firmware is the variable; kernel is not (fast on both kernels
> with the old firmware, slow on both with the new one).

Hi Patrik,

Thanks for the detailed report. This looks a lot like a problem I sent a
driver fix for last night:

https://lore.kernel.org/linux-wireless/20261230221158.76251-1-lucid_duck@justthetip.ca/

I saw the same slowdown with this firmware on one of my routers, and the
fix brought the speed back. Someone else with a slow MT7925 reported today
that it fixed theirs too.

To see if yours is the same, run this while connected (any firmware is
fine, and use your own interface name):

  iw dev wlan0 station dump | grep MFP

If it says "no", the patch is worth a try. It applies to both of your
kernels. If it says "yes", it's a different problem and this won't help.

Devin
