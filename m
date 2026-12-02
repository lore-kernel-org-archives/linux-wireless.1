Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202315;
	b=ukhEZbqisj3QH25HonbsqyrTKAmpOBidf2TBd609t2N7tjpAX7kZ8T0S8A+5g7WhX7bv
	 NlLCmrjUO03faEWyHQNjmFG+BP7uAWvEXM9ml/u0v4auMwvB9o4Qf4HUwIkn5U9CkH6ET
	 MPoimu2gipsaxwYDbXmlQEPyFktyvtH7Dx/m/YtKXCHk1FXEQuhlXkMHcOzi67qnr9P03
	 N69iQE6lDt4Ja9oBo46vHxCFR/ADmEFj9Uq6n7espUzxsd7YwNgvOeAn+7q6BJt/JxR2j
	 XYCQ52rX+gmJk3TCoRkJdxzZZrNspr8j86k0Hv6aNTuzRm5DSlvSa0dHCNbL/1xCbeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cZA8cQRr+bnxuBJUeQkp5ydn6jPNoS/CoYmjGhs49Ac=;
	b=Z7yaRYr9FnpE8t+PQ9e2wCQYVKfSgkfeLe6oERSNAnM7ahpTWUN6Sly1/nmrvG+4meZQ
	 YcyM48ELbqIAc1jkoyuNay3Tr3h6KY1Xjtatsi7UFQ4qvQqOXNgEhj+drgx6Ldq+2pPyl
	 WVs9OmcVa1/iXE40LG57Z2T8exL0ahZmXcbmp4R1PQ6EzLgHKOolEJmh+s9NsS7JRTtMK
	 YMnZqUYlIAuwu5NqyDglYMb/yLhxb6R3ihcx7NNoZbR7TKvYwA2eHnVrZqin/F+ZUBOUq
	 yzepAhAbvVv0E5uncJD5KWiRYnDbIWChetRJnc2qLPG1Gb4vTql4h2RXLlYzEFYcoMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZpDqs16M;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 096B8606A322
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 09:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 096B8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZpDqs16M
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38692f62b22so2329779eec.0
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 01:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796202314; x=1796807114; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cZA8cQRr+bnxuBJUeQkp5ydn6jPNoS/CoYmjGhs49Ac=;
        b=ZpDqs16MMD0PAkSjWtMVcZq2gWIHNxPArevvCyVskrAdyh0mHBH5wjls/uMX1/r2x0
         V5QSUe3s2eJdVjT1aoAW4sPMjHaTu1WsYHwErVyJVmY7vYOMSQsEDZn4sL+GXAzDuRNt
         THhX2sNokwihkIpFBZy7d992kdFlAO2gvSUuD4NN/Pzbl2IhRm74LgA+GgV9cMTEb7lW
         1bmp4+SAUrY1q84eI56DEoPFpjeUmZtdYxs5L0jSebE7+nXS6MAEyIDK3ROz07Zu68gv
         zFgq76GZZWVoyRbnt9Li4eAmZtOP3cfEsRsprSSFJLTwU1bJcJ7Z0JTa8RPU4Iepaf5p
         pjLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202314; x=1796807114;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cZA8cQRr+bnxuBJUeQkp5ydn6jPNoS/CoYmjGhs49Ac=;
        b=PT+oAgB0eTp1mKhRcZ0DNQkUUC4RRv9jb4mZNZobD2WcaiT2W8yb93bKfqmqt1SZgz
         tbBDO/QTflWi13cyaipnHYeGkmyCFR3tbRngapwgMKfhZM4EhELmKBl30QoPttJJeJK3
         Xl2aFZWdJqPt6MHrJJQU7FuW0pBbgJgReIGl0tyLp0SGvj9yl0y28VE0qlBFQ3jN+1gm
         5L+gI7G9SABuxv7VzEd9sCD20Rq0syAMw/E4kKMBib0vhoB2qXlADvrp7UXh0Ejo5jDa
         VLwme05fmpKK/O+bM30nfRCnRTHDO4lDhcQ/KExuknlI+HO/9A4cvplYoCUMbHizJPrr
         fD/Q==
X-Gm-Message-State: APuU4Z/Jp4aiLI9XM2Ia+wa2AP4/Sko9fkgMuW8pvZgLY8SBZ40AxMto
	0AB1Xk9iysY9x1Ba/EJv4AZwSJ4bLcwRefKc+0k55FR/iIlTNdDaru6sjBv40A==
X-Gm-Gg: AZFdTZfQxlTbaRLv/m/9SY1XYMpiJ80yJKEsZ/YGBvJuJeLCfHYHFCqj0l+QrFzW7DX
	Btwo8tWi9QGlESkl9sTQMxPJ4t00T39m4s0WyiJDb6SUX6ZaWgiM0M8MRY9oZklOwItQKz7SAvf
	w61Vpj7ZnNXIHJYhIGCpDA5d9fs4vNozdzzbvj9kjju4pnnhOZrQsRDt4x4sAVSSnM2b/4szTl2
	c5/b1WovG7qst3j2+kMHlfP4FaRgH1YQuFLoNHJ9vk/AW2YZg5CyL3umluB38k9idi1Z4btWOPy
	yK0Ej10THuIBKfKiTWKxwMSF+E4nuXrFoNTzzlz5pJhgMQkdKKPD/BBU+JLX72G91VQpt0W5rMm
	faxzntMT7+N5q96JQCL0C00aJkJ7fT+3HjRG+wJcUfLpOyw2ShR26Z+LO+hnRU2UERbI8ZJSL36
	uy/77Lcd3Oj4mqe58LP7b7cChlpz0Ijitb5pq60hXPV3heYjk8I2U7Hb75lj9+2TWpIyvrcZ5Qe
	IOjztsnP1fk22vUWIu+FGCXgU7YREwk+MZH8EbqE0e6v6JmkvCHD5OEQ7KTg9Ii0AxncjfO1j7v
	ALKMJJGEhpvnP1zEmAGwdynOiLR32AL2m0PBnU9WzSR0elDEBnXZnA==
X-Received: by 2002:a05:7301:700a:b0:384:988d:6ec2 with SMTP id 5a478bee46e88-3856f6524acmr41424974eec.33.1796202313816;
        Wed, 02 Dec 2026 01:05:13 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm116526757eec.23.2026.12.02.01.05.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:05:13 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next v2 2/4] wifi: rtw89: pci: validate hardware index of BD ring
Date: Wed,  2 Dec 2026 17:05:05 +0800
Message-Id: <20261202090507.1613331-3-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202090507.1613331-1-maoyixie.tju@gmail.com>
References: <20261202090507.1613331-1-maoyixie.tju@gmail.com>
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

The hardware index of a BD ring has 12 bits, but a ring has 256
entries. With an index of 512 or more (4095 for a read of 0xffffffff),
a failed release can leave the RX write pointer outside the ring. On
chips without rx_ring_eq_is_full, the next poll reads rx_ring->buf[]
out of bounds.

Ignore an index outside the ring.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: e3ec7017f6a2 ("rtw89: add Realtek 802.11ax driver")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
---
I used an LLM to help write the harness and this patch.

v2: Add Acked-by.

 drivers/net/wireless/realtek/rtw89/pci.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/pci.c b/drivers/net/wireless/realtek/rtw89/pci.c
index c47d1a0ce18c..54cbaf817288 100644
--- a/drivers/net/wireless/realtek/rtw89/pci.c
+++ b/drivers/net/wireless/realtek/rtw89/pci.c
@@ -70,6 +70,12 @@ static u32 rtw89_pci_dma_recalc(struct rtw89_dev *rtwdev,
 	len = bd_ring->len;
 
 	cur_rp = FIELD_GET(TXBD_HW_IDX_MASK, cur_idx);
+	if (unlikely(cur_rp >= len)) {
+		rtw89_debug(rtwdev, RTW89_DBG_UNEXP,
+			    "invalid BD ring idx=0x%08x, len=%u\n", cur_idx, len);
+		return 0;
+	}
+
 	if (tx) {
 		cnt = cur_rp >= rp ? cur_rp - rp : len - (rp - cur_rp);
 	} else {
-- 
2.34.1

