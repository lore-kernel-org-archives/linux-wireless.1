Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369369;
	b=0Q7f/wK/R9zjumkFXa3oXtGuS4WWdAL4o0ZyvqAPYipl48MFQyAPcrkWynqd0eRsOxFu
	 UTAFwE9B8MqRu3JOw4u2/M76oeHbW5UFNVixPj5TBeZGA+4//yJDgTEMWZMagkZh8acCg
	 TL7X54nEphHf/cxd+VMQJ3KueNZXdfA6RelciSWi6p/UN2EAZD5b0/nbcE4tFdALviuTj
	 p3TanyAoJrHVQH8IlKQapiPr+TZTUwVuCKKrwa7RC1iDbd5ehgBPkVhNbi9p0pcINrxCD
	 Kduhz2f5hWvU6xeiU+cKZKDSuSMLNyA6NTnEOYDig2usNQL1TGWtlmnMdg4HLVozUDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369369;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=/pGjHXRwqTudxA0JPt2oVyxhPa7QdPQM9DbKtE24MLA=;
	b=1HPljz5poypS0RVLbrdfFDSOVtHeBCvhGOgK++CtKB7QrSixXZwJJQnfRySDxBwm/95C
	 p5G7iywBP/m4/+wqTVS4IK6uHw00ABI4ui6Axwwq0holX2ITUTe48YZDs6S/Qrbw/v8Qt
	 SrAUNwAqkv1F+BfcfZs98MFZ9rnrenzlj6ioUAKKSNcpXXVFclIikRNHTZsINjEY3ckv2
	 X1uNrn78u+ChOg0H0KKSWVlMoVd55Ij86SRaLD3HEwZVxRtuXmwtQ9T6+AiERLU8KENAn
	 vFs/+DHpFA5YHEnp9xkET2G6sVal+dDdNdjrm/zdNDWo+b69NH0qlc2k6NZpd5iSPBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=hUuc2vZf;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB60606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 07:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AB60606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=hUuc2vZf
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B47TQqsC2626861, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796369366; bh=/pGjHXRwqTudxA0JPt2oVyxhPa7QdPQM9DbKtE24MLA=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=hUuc2vZfKyJQLwX2gmdeQTdN2twjA9LnaFZ6wPflN5BF+FnbA96ysW2IAwMy+Fw0o
	 udauvTQHyL1O2d6+Ka7ON2wqAnt4dIeZvQxKjGd4aVJNAtHolSA3pRRIQmgvXLBMsS
	 J+ao3QeRC7c5tGN9K2WC1ldHbhHhdGy6Jrb1r23auSMq+DBx5cbzNVpnAzEWiW8oBo
	 pZd5iT0EWcwKxH2XeTvcQtc5r++p7y85aTNN0VHHpnbkpr12BATIODV8kLEbz84E++
	 onFZRWI5H+bNOOtZtsomqpB6rwHn8JZPx/bHCAhd4piLn0/YWzksd0sYl7PtPRU469
	 lhq+qKp1Y/1uA==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B47TQqsC2626861
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL)
	for <linux-wireless@vger.kernel.org>; Fri, 4 Dec 2026 15:29:26 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 15:29:25 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS05.realtek.com.tw
 (10.21.1.55) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Fri, 4 Dec 2026 15:29:25 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: <linux-wireless@vger.kernel.org>
CC: <gary.chang@realtek.com>, <timlee@realtek.com>
Subject: [PATCH rtw-next 0/2] wifi: rtw89: recover RFK flaw and protect TXQ with RCU
Date: Fri, 4 Dec 2026 15:28:56 +0800
Message-ID: <20261204072858.56688-1-pkshih@realtek.com>
X-Mailer: git-send-email 2.53.0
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
Content-Type: text/plain

The RF calibration of RTL8852B/RTL8852BT can fall into unexpected state,
fix it by checking beacon loss event and redoing calibration.

The TXQ scheduling should be protected by RCU, enlarge the range to avoid
the racing.

Chih-Kang Chang (1):
  wifi: rtw89: recover from RFK overflow on RTL8852B/RTL8852BT

Chin-Yen Lee (1):
  wifi: rtw89: protect TXQ scheduling with RCU

 drivers/net/wireless/realtek/rtw89/core.c          | 7 +++----
 drivers/net/wireless/realtek/rtw89/core.h          | 9 +++++++++
 drivers/net/wireless/realtek/rtw89/mac.c           | 3 +++
 drivers/net/wireless/realtek/rtw89/rtw8851b.c      | 1 +
 drivers/net/wireless/realtek/rtw89/rtw8852a.c      | 1 +
 drivers/net/wireless/realtek/rtw89/rtw8852b.c      | 1 +
 drivers/net/wireless/realtek/rtw89/rtw8852b_rfk.c  | 4 ++--
 drivers/net/wireless/realtek/rtw89/rtw8852b_rfk.h  | 1 +
 drivers/net/wireless/realtek/rtw89/rtw8852bt.c     | 1 +
 drivers/net/wireless/realtek/rtw89/rtw8852bt_rfk.c | 4 ++--
 drivers/net/wireless/realtek/rtw89/rtw8852bt_rfk.h | 1 +
 drivers/net/wireless/realtek/rtw89/rtw8852c.c      | 1 +
 drivers/net/wireless/realtek/rtw89/rtw8922a.c      | 1 +
 drivers/net/wireless/realtek/rtw89/rtw8922d.c      | 1 +
 14 files changed, 28 insertions(+), 8 deletions(-)


base-commit: 51e4ff5efba072815c0a4c387d329751813aa2d6
-- 
2.53.0

