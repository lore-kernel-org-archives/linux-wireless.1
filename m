Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.126
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140334;
	b=4escDdhFwyvtcn6qjZSgP85dymTalSEmK3BJCe21iZAu9I1EVHH/VZkZlMSKxVFJRagM
	 9XJeciHT2iU5oXbDXpiGtQ86ezHZ7Bo+YSWj0OYVqMptAp+PbB3t9rhvJ/+/dZGDlhl/z
	 Wroxo63O3vq3DQagqDXRm4OsOq2X1RyUr45bbsBtR7NT9urTSsI3+SCfdad2LhtXH+7VY
	 sQohZA6nxc02WnubWy7ad/SSgPGKxcfepCv9XA4FBtbc/LbGJHr7Tph7A/rOfE6tqI/Ix
	 XCWyeNl8tOSt+ylmckz65ZLozMdjpMCvkguPz5pih+hMXTXkng6R0GGClToBwrFSlrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140334;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oVmajTje4c7jelyS5hWJFfvNcyr2zv1QkqdYS41/9p8=;
	b=B10dVqkMyxLDIO4AU8U80ZbnOlIhreAdUrbDwkr47kMzGxgFGe5VLqTC1C+KnvMOiSdM
	 zVTQQfQRnHQz9/Vq+etVYPmjDxRPnsCEtAss571akOvwu6dMWFZi23EeXwdfjcjlZuPWX
	 Fy7J3/vIXgPudj3myfsnAdAmwAJtcAW84FoHz+BeYIT3ba+jXh32h4+hf56YDdqaLKceY
	 mHF2tEV1o3yMbhxjAD2JvyArKn67KbsQSE+59shmoKanalV22S6sc3ZbjAcZpbHPGOhDU
	 8WZiSTncdWvMjzp3q7GsVhwCdLG3CBA7qCK1DHnJeKtHG8qXQvOP8TfZnbfa1JyoEfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="imq6/40H";
	arc=none smtp.remote-ip=95.215.58.126
Received: from mta1.migadu.com (out-126.mta1.migadu.com [95.215.58.126])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19F81606A31A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 15:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19F81606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=imq6/40H
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=oVmajTje4c7jelyS5hWJFfvNcyr2zv1QkqdYS41/9p8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796140331; v=1; x=1796745131;
 b=imq6/40H9WPtLkB+VdlUprAlLk7kReOJqxZb+O3LQ9BCSGUSSlY+gq21S+Veh5RflwFOGHgT
 e8bl2OuJnHw0UxNVcCVQ1J2AM0P2ybzfleH+cI1Fau7bymAmobFYL8FPZ5rBlDuMir3Xva18c2e
 b06kCCJnDTYQKhZB8otrKMlk=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b0c2709493f47483;
	Tue, 01 Dec 2026 15:52:11 +0000
X-Mizu-Trace-ID: b0c2709493f47483
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Ahmet Zeren <niko3x@proton.me>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Martin <martin@rfdeck.de>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT rtw-next v3 1/2] wifi: rtw88: use the rate, bandwidth and GI of injected frames
Date: Tue,  1 Dec 2026 16:52:06 +0100
Message-ID: <179614018753.510251.8580890911440773532.rtw88-v3-patch-1-followup@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <_-jqafj9upA_HGgDB7W69DAhBDhHL5LZsPmEyBUIiKcAj8ZjOz87zHROwhuzaO_fpMHK5F3n2Cs4fjwYGhOtvv3yPm0WDbx4mtyCKFuTUF8=@proton.me>
References: <20261130-b4-rtw88-inject-v3-0-d79a5bd7f7b5@proton.me> <20261130-b4-rtw88-inject-v3-1-d79a5bd7f7b5@proton.me> <179610495595.388673.1196096326230618192.rtw88-v3-reply-1@linux.dev> <_-jqafj9upA_HGgDB7W69DAhBDhHL5LZsPmEyBUIiKcAj8ZjOz87zHROwhuzaO_fpMHK5F3n2Cs4fjwYGhOtvv3yPm0WDbx4mtyCKFuTUF8=@proton.me>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Ahmet,

On December 1, 2026 3:12:41 PM GMT+00:00, Ahmet Zeren
<niko3x@proton.me> wrote:

[ ... ]

> Yes. I'll send a separate mac80211 patch so that
> ieee80211_parse_tx_radiotap() also rejects the MCS, NSS and bandwidth
> combinations that 802.11ac doesn't allow, like
> minstrel_get_valid_vht_rates() does.

Ok thanks, one note: the radiotap parser can also accept 160 MHz VHT
requests. Minstrel's groups stop at 80 MHz, so I think the common check
should cover the 160 MHz combinations too.

Best regards,
Luka Gejak
