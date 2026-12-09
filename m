Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796918;
	b=d3OvsnH1dnQU+yctyUp99h7Xf8UXf8ICAEkfPVXAvG16I9JfFJBTVHGtwrPQ/dm5FjUF
	 7iqWwDASFOXV7IrUqMiJ5yYxvYdHoFN+0Lvo2fbGlFMhqtHj022/gDl9kX2gtNsuPfp2k
	 6Zq+9aPBrZn/2iZ8aCcMaEgaED2M6P2aIHPIgEo6Ia7h6ACh556VqNQYGZYPuHpH6noeU
	 hf/3Gv+X2XWjP3R7X0X040YD4Ta6rwjTnU/vbSbjLSe9wXWYaBJcxsqtcw0Nvz8g/k0Ye
	 mdam/BbfUpjUsu8s78fschZRrQ4sWKQIDEyN9EGTtTjKwz6oZMuZe099DFRLjPuOWQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796918;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	bh=MQa6d0DDh+03xzNeq21r3nhvGxD0dEQ3BUEozI4bJ3g=;
	b=droHlidjAS+JL7BODYaluqMH7XbC9zLO46HewiIxJnb/IDF/GrdkwgCKvuCS5YvCb3+I
	 7aW/Oevp61MiDp+YDVlIVIuDRs6AlFatlA67mCsCRdW+hyqbrW64ps9MaLCsi3Jeu/Wgm
	 xnsqeKDMcGaDkMS2kaoxpJ1XDh/QpKix2Gw1sA8lsTclRQsm2s1zFltxPUlqcmvMU8YIo
	 AWhw7QclBqEvb4m0FupQB+Cl1QpVmHbFIRox9AyYpL+YKj8KeMj9KcN6tPJpHsGMEq61r
	 OwUR4LRON8zsppiB/fPThiD2ylBd/+U8JAeRpvkAY9CTpHw5+d9l9EtltggUInrHeag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=E6KHKfvA;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AABDC606A339
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 06:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AABDC606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=E6KHKfvA
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B96F71B02529059, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796796907; bh=MQa6d0DDh+03xzNeq21r3nhvGxD0dEQ3BUEozI4bJ3g=;
	h=From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	b=E6KHKfvAI88RiJTpY78y5I+NqxaivPFWp1kkw0hyvEIP3RaUDgOF4tt3ycm1CXH/J
	 01Bp5tQktNb9yVkpk1uM/OdVfXBWVw/UNlUG+IAH70lE4YUbmnGmMIAhpgf7G19a6k
	 uioKh6CxMIfbtCOixeaXIhOsMkZ099IdiHl4vHDO+gpy4Di/VW2DSdOtguKBhMgMpP
	 AhoeswX1dzbPWAYomFQJmN5RW2wUSlgBhwQu0lZ6t093nDpYF21CPFjBqXDmHP4SPE
	 N6fG2W45gHl7W5WP/eKA+V9t1I2h04FbpsbC29RfjbQd3n1s2EkmjvsNXi6SYIZr8h
	 deF6mlYy+9Q+A==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B96F71B02529059
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 9 Dec 2026 14:15:07 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 14:15:07 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS05.realtek.com.tw
 (10.21.1.55) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Wed, 9 Dec 2026 14:15:07 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Ping-Ke Shih <pkshih@realtek.com>, <linux-wireless@vger.kernel.org>
CC: <iacobcatalin@gmail.com>
Subject: Re: [PATCH rtw] wifi: rtw89: correct reported RX freq to prevent dropping by mac80211
In-Reply-To: <20261207071006.45778-1-pkshih@realtek.com>
References: <20261207071006.45778-1-pkshih@realtek.com>
Message-ID: <c674198f-a7ce-481c-852d-e53c6b1b6acd@RTKEXHMBS05.realtek.com.tw>
Date: Wed, 9 Dec 2026 14:15:07 +0800
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Ping-Ke Shih <pkshih@realtek.com> wrote:

> The commit 6d531b9af16e ("wifi: mac80211: rework RX packet handling")
> validates rx_status->freq as frequency of primary channel, or RX packets
> are dropped. However, the firmware of RTL8922A and RTL8922D report center
> channel instead of primary channel once firmware enter power save mode.
> 
> The firmware will change to report primary channel as other chips do, but
> we need a workaround to correct the frequency before that. Save the
> code (encoded channel index) of primary and center channels, and recover
> to the code of primary channel if center channel is reported. More, for
> the MCC case, we can't simply recover it, so leave frequency to 0 and
> let mac80211 to check the information.
> 
> Fixes: 6d531b9af16e ("wifi: mac80211: rework RX packet handling")
> Reported-by: Catalin Iacob <iacobcatalin@gmail.com>
> Closes: https://lore.kernel.org/linux-wireless/20261203-wifi-breakage-7-4-rc1-v1-1-c11ca35ceb89@gmail.com/
> Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
> Tested-by: Catalin Iacob <iacobcatalin@gmail.com>

1 patch(es) applied to rtw branch of rtw.git, thanks.

2e57a53c00d8 wifi: rtw89: correct reported RX freq to prevent dropping by mac80211

---
https://github.com/pkshih/rtw.git

