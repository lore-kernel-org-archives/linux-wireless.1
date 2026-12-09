Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799103;
	b=BvFP9bbhfxArx/yfDBoTqdllipjR3uX60qwyIKb0dLmIdOD3suzMX1I/nID7F7tSagnZ
	 5LkNxD3nzCPTIIqJpttxYdGDbxwi3aGHwgF/mXMKwo8UuXtg+X7n2BPGmAt6YUl1R596m
	 IryQQFzP6VoGrRav18Hu4sZ2wXQDATGY7V4Zc6WRd9g5FhpMq4kNyfS81BEaGiUlsP3GJ
	 JcXg3jqntqH0o10f6z/MWW3R4POmN9eDTCv3gi3E/WqekU+VDVtnSNLJkzocdzPVYlzNN
	 7ECK7UWrOF/TbHgcXEAu1ie8gZZ9CYn3p5ugfNQB8EolbMUsfMF5BOdAK4wo2GDxWXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799103;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:Subject:Message-ID:Date:MIME-Version:Content-Type;
	bh=J/QCatcHruu9aiuRZpysUQ1yO13+vRO30ciO5gMmepo=;
	b=x+xF0N+9Rus5RapzLW4DknCr7nJCIZ0DZAruATU4BrXXV/z1r1T699Q1Foa/FNqJ9FSr
	 NWLi7HGzshB2fUWnq/Buk8R2JBkIxvPWa01Q4udiay1NvU7gRQYX6i7Zgo2diPlsXmsIN
	 S7noIyrRt9CInFsZ4mizcnUs+LpW7YOjL7iQSwjDrTTSNw64Y/i6X6PEqg/wc01vIL2r0
	 9zbg66nX9A5784h6RPis4QKvWgYJQ594w6uElFCKI4k/PiqPHO9lxdG7+xR0hLgg0q/Xj
	 RdPrVw6VX1lkp3RNvLO7fPm4M4fx8bU+4O5fDuGvtHegOXAXRtYFCenkO9bESuIVlCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=FZxGAwmB;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD379606A31D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 06:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD379606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=FZxGAwmB
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B96pdIB32542795, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796799099; bh=J/QCatcHruu9aiuRZpysUQ1yO13+vRO30ciO5gMmepo=;
	h=From:To:Subject:Message-ID:Date:MIME-Version:Content-Type;
	b=FZxGAwmBUaEl/gz9kovMEWfvEuQ6N0zkBK4UUaO75BEFF7Y1yBOEQs5ZtsaXi+5Dj
	 oB6RZsPu1bgA7SOyQXM33J6NVAvk5y7KwDEAvCZwoiS/00Nil5B55QKSYRLCm1C9UQ
	 T83WXw/GGif5HwYM0eAQv6jdZp1LlQaXWFwyexuEr2eCmfbeJhweRW1bMpa6eraX+T
	 ijuSkSHUZgjGSPBneXEDZf46zaSUZIIrAwlUDNcH/gfeSd/zeFFz4Jal1y+hdCCwqX
	 Yo2moe3Km8ihX5QXmthIHSmGzVdojNPdxhSmLQTxhaL4BXVivf89FV9mzf5L/POrND
	 CF8D6jro05mWA==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B96pdIB32542795
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL)
	for <linux-wireless@vger.kernel.org>; Wed, 9 Dec 2026 14:51:39 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 14:51:40 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS05.realtek.com.tw
 (10.21.1.55) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Wed, 9 Dec 2026 14:51:40 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: <linux-wireless@vger.kernel.org>
Subject: pull-request: rtw-2026-12-09 (for -rc)
Message-ID: <ecac4a1c-9000-4daa-8a61-371795c1d11c@RTKEXHMBS05.realtek.com.tw>
Date: Wed, 9 Dec 2026 14:51:40 +0800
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

Hi,

A pull-request of rtw to wireless tree. When getting merged into
wireles-next, there are conflicts in 

   drivers/net/wireless/realtek/rtw89/core.h

Because two struct rtw89_dtp_info and rtw89_chan_idx_code at the same
places. I made a resolved branch for reference

   https://github.com/pkshih/rtw/tree/rtw-test_2026-12-09

Please let me know if any problems.

Thanks
Ping-Ke

---

The following changes since commit 2dcd468aff400f859d8e520e41814e7fd35e35aa:

  Merge tag 'nxpwifi-fixes-2026-12-02' of https://github.com/nxp-upstream/nxpwifi-next (2026-12-02 10:55:58 -0800)

are available in the Git repository at:

  https://github.com/pkshih/rtw.git tags/rtw-2026-12-09

for you to fetch changes up to 2e57a53c00d87ecfda5bb6ba4e7e62a5ac5052d0:

  wifi: rtw89: correct reported RX freq to prevent dropping by mac80211 (2026-12-09 13:57:26 +0800)

----------------------------------------------------------------
rtw patches for 7.4

Only one commit to correct reported RX freq along primary channel to
prevent dropping for RTL8922A and RTL8922D.

----------------------------------------------------------------
Ping-Ke Shih (1):
      wifi: rtw89: correct reported RX freq to prevent dropping by mac80211

 drivers/net/wireless/realtek/rtw89/core.h     |  6 ++++++
 drivers/net/wireless/realtek/rtw89/rtw8922a.c | 14 +++++++++++++-
 drivers/net/wireless/realtek/rtw89/rtw8922d.c | 14 +++++++++++++-
 3 files changed, 32 insertions(+), 2 deletions(-)
