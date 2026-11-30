Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050538;
	b=ECbGsA21XcBX1CCcDkHbdSY14fuiyhVm2IEI4AwNodsAF+BJEaj5KU5tgP9N1lP02YYz
	 XdXhVye42pbfCDB48sWuK2EChzfrXc6IALGn5C2AIWLqZIye3XxWb+gGminB9Mgt5KcTN
	 ZpDH+7+Vtell8uICJb/08JB9wU6FL60C/jrHlbaK05LVaBLqDS3533Vpmxc448jvsb8uG
	 0XGkJLfxsVTQuHTfEpd4IfM1Z4g1f327kUXmLpsV9f6q5lp5ho9OSLVKC8KEKeLvh/SJ4
	 y8LmoeRIgj0ceZHkLWA7CviBXlcGq4jMIGEC43X9B9ysMuQzu9Pkwj644Jn9Qn7c13Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=rRJdlFNq5LdS7IGnvQ7iMWK0KnSTmvVu16qGtmg4FjA=;
	b=2XogkK0ZbBMEke068fV4ZGMC0W9qli8Fs92kPbyTAItB0uIdZIwsmdpc1iAWtVdO7mhe
	 WNlGdt5+dovb06U7ECJdaW8z0gSkNio6uMqjjp/jmNTVFm1eAxOfXjpXj7wxLbo3RB4tS
	 bqC3s7A0ARtP/O+0by18NWEa82ejTv8pnvG1EANfzqGiH24k+gnA5B1eyd3a4NIRsbvPB
	 LD4nqVrf+P9K3idjoRaE6ZqX459z9awVD1Ga1rUyqoRmUjTcgffYoxzHWB4lHzrLHLiMT
	 6l6hPCbJM5aVxPxf4lQlatyewEYFZhplVX5DlYwabynMYxlzAHNvt9H6esCRSk8O5uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QqxK3FUe;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5DF0606A327
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 14:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5DF0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QqxK3FUe
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so66804f8f.1
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 06:55:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796050536; x=1796655336; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rRJdlFNq5LdS7IGnvQ7iMWK0KnSTmvVu16qGtmg4FjA=;
        b=QqxK3FUeEcjUogbwf8iRJMKcRbfqCkBwtblm7mSATdoOhmgsei+nI9JCMgvqVh1z+u
         A51Xvpv6oX47uPZefnZBzypxi6OMupYmScgWPZ25f1KMKVNdH8ADqdNU62iucjz3zocY
         slJHKST/C4vhycGMX/V31cfl4FtG+6/8r4UEPCGD+rno561VKeoDaUjTlUJY/YObhsFF
         GS4xfJsuyJeiAKMxiG5dZr7+ygv6JCq+JWNi4P0lGEPAWNnq98419D7/nM93A1hG/5XP
         3xwSGE933O4c8IHPcrIaZ+uVzJhDSWSq1+9kZ0wjYAoY8vyXXLvaaLh/4moSfGrd7mOS
         k7jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050536; x=1796655336;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rRJdlFNq5LdS7IGnvQ7iMWK0KnSTmvVu16qGtmg4FjA=;
        b=aopADDO8qYypU4+7u16urh6B0rgmwxjx/4oP0nwpG02tvkxpTH0tBOyaK9WZ31YI4Q
         V64jtNDqW1LBKN9lZDpnZCO9uiuRtI1vOnqupS1NH4P2W1RK91rPSFlHbIRsoKsmmvMd
         9lX1NTM/7BpPaKS6dhGXFg6QJuQVWtsXLskuapELrsjz2bEV3m2WT+6vhsVGu2k5qVJE
         /HR7de/tT9ot7tcLJfMSSQPRw77YoM/cYnGuxw4iboXTrZK1iMrUvi7d7dfGOxQso52r
         Z1IemCj231H0n8Ru98BUoNFTNHX5nYeTGyS0orA2p6CA5S/Iq3HBSYX+37mzdos1AA8G
         w/qw==
X-Gm-Message-State: APuU4Z99PN0yU+FE2QnTB2uxrISJ9Z2Mc6Yb1hd9DrNC1HtMneB9njVa
	AX9LZPkIEUZavPlkYJvvvxhKQwhDFbbm/LwZyDBSvcz1x9iNcTAFohGy
X-Gm-Gg: AZFdTZfZNyJCTeyg6AOdEI+80u68jtDkwqPwIbOPqee4nuBRck113fBcwzCLQzejsdk
	ex0WjK59L00cbfwzEdOjdkbgU2vV7JcX5ShS74YXRKHLOfq5dwEGVV30UAwWeN0up5yCBAsydHL
	aSQSznwuzzekrdhZ0UBry5vUc/pXH1kaKnGCSKZ/gdZPfqpFwxRsvhCPybbNOZRWIUnY3tftHdh
	9Lg4lZvMB/MYjxms05AIFXLTCSfZkIIe+R2RUFGKO48QGGdiRTpyviQyU7owgx+SoxWYo10TO5x
	heOXoPoW2j9ZsUR8g7eCxowIT8EXQBB8fHfzHIt+PtIsdZUcaeTKTkVZJfGWTLJPPKZLjcdG+B4
	nPP2tvEs8E2j/AWSQ8WgTBs/WU9PhtUB+Pzjb9n1NK/yAKZpu3WV4HfWGPk+JbZlOGQ104OVlRd
	03gxnIQDxohNUjgN77E8z0nRiQGC3p+vIuTReZBpjH0ZhZqj/mxmVUtKOZttc9oJX47sBtA6slQ
	jOcTPy4TpusgTS9tGzgBKBjsN5Jhd3rukojRJBOWz5gKGdePnA3wcj0bV6u0TOhdFxWN9rBlR2U
	ti059A2hq8oHVKtwAn1wZKoKL8FKP4vUWD2fWjGFit+pwOgj3recT+aqRQ1h/bIip+LoJHbs/ok
	ju+3e7jDozOVl07U8hT6k7HXpM+AGdzJOyoSf3N74kqkVPNScDWc=
X-Received: by 2002:a05:6000:420b:b0:4a7:518f:bec2 with SMTP id ffacd0b85a97d-4abb2ce47d7mr66885298f8f.28.1796050535743;
        Mon, 30 Nov 2026 06:55:35 -0800 (PST)
Received: from [127.0.1.1] (freebox.vlq16.iliad.fr. [213.36.7.13])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm65091355f8f.42.2026.11.30.06.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:55:35 -0800 (PST)
From: Nicolas Escande <nico.escande@gmail.com>
Subject: [PATCH ath-next 0/2] wifi: ath10k: thermal temp reading
 modifications
Date: Mon, 30 Nov 2026 15:55:03 +0100
Message-Id: <20261130-ath10k-thermal-v1-0-e6c41c772b6c@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QrCMBAEf6Xsswe5gG3xV8SHND2bqxoliVIo/
 XejfRx2Z1ZkSSoZp2ZFko9mfcYKfGjgg4uTkI6VYY1tmbkjVwKbG5Ug6eHuxN2xtbY33gwjqvR
 KctXlHzyjfinKUnDZl/weZvHl18O2fQFwuuhSfAAAAA==
X-Change-ID: 20261117-ath10k-thermal-17562280c0bd
To: ath10k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, effeffe99@gmail.com
X-Mailer: b4 0.15.2

A few things that were discussed on the mailing list following a previous
patch by Filippo Falezza. See [0]

First we disable temperature reading if the firmware fails to read the
temperature the first 3 tries. In that case we return EOPNOTSUPP early.

Second we lower the temperature read timeout to a more sensible value of
100ms (successful read completes in around 200us leaving some margin).

Filippo, if you could try it on your offending hardware that would be great.

Jeff/Loic, the patch subject targets ath-next but the code is based on
ath-current (because it has both the original code from Filippo and the
revert while ath-next does not have the revert)

[0] https://lore.kernel.org/linux-wireless/20261027-ath10k-temperature-v2-1-0793e80d73bc@gmail.com/

Signed-off-by: Nicolas Escande <nico.escande@gmail.com>
---
Nicolas Escande (2):
      wifi: ath10k: disable thermal reads on unresponsive firmware
      wifi: ath10k: lower temperature read timeout value

 drivers/net/wireless/ath/ath10k/thermal.c | 10 ++++++++++
 drivers/net/wireless/ath/ath10k/thermal.h |  4 +++-
 2 files changed, 13 insertions(+), 1 deletion(-)
---
base-commit: 88d371012c3e5154ad091504c70e9453a1a2bf1e
change-id: 20261117-ath10k-thermal-17562280c0bd

Best regards,
--  
Nicolas Escande <nico.escande@gmail.com>

