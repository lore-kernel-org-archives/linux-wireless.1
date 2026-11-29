Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795987061;
	b=d6sCaTOkEChMxZaPxr4FrEHYgjezlD9PhHfFCI15EPGEdY80h/a5Td2h/U50DLq85dOO
	 boCZha67pq1XvocU/Hl2PTQK2ckcljhl9EEvM3saPfKzF0O9IsqEdTUn5Y7TTMBoJudEo
	 Lo/qyjnCR9erME1e6xZtI4/BDL3lH47aDSl8dPimgeEgxY/Jt8tsQ9L4XuZRaDTIN1Ycb
	 kzj4zMn1MwKs7TZdNpQXvtIhdIOnPzKD5soD6UPnMnfC/NHZPtjhwomXQyV7IXJY0D3MX
	 d6DnXNuCUZpgcTY9Amm9Sv4iVacdvshqF3HJYke5XD9AXNtwVQSf7vY1cjMP4yq1fcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9aCZUGHg24Yom94hlnszRW9QVWqZSS0CHruNfoZybR0=;
	b=0CV9Bv95R9+bbp6TAI1dVk2a7qCf9dgRY9jpJH9THUP1r1Mks5xbmWo4BvTEQaAQvI+t
	 VxOrGhaw2I72QGzwkdBlBZo9NOi7KOwGIrQ2r8PATr4yACYKxWrCC9MzCwpUHjfQG5w9Y
	 P7y7Zvb8EFCnYz5jlG30w8wq+w/8pWeFuHuYDdOyD6OOibabb8JznrEMjcq1seAzd6At1
	 uuVcjMXipF5ay6dnI7q5BfuZGnaPg7eeYfJkuW9OnXpqvw9smNnY5H7VvwCG0kS33Fuql
	 KSC8CkdrAeiqMO0/R77k5u9fmJIucjOkkFJ0E6NJd6vDjylnTGFFuHZPqhb2Am46oKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QI9jeM5v;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E9F606A329
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 21:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86E9F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QI9jeM5v
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so1564850266b.2
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 13:17:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795987060; x=1796591860; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9aCZUGHg24Yom94hlnszRW9QVWqZSS0CHruNfoZybR0=;
        b=QI9jeM5v9Xx4YGUkESmjsv2K7oJaQPHH451DOH/TZu/XYgLzFfMw+LN5/FeozUIcPE
         h/8EnAOO2j6sJxFEKW9CamKk3+MYWKMKa3dgyyb+iCJBJ2/lefT8wA4AiQwebSn3gGiU
         napaX7czDKhIMjtP4xdfZp6ifFe3zuu5D4xq+7JIgSBcmyab+Oo+NKWPCKutc+hDMzzR
         3UCjY0cLyIthquu1LPQ9lM9JNtr1k8/yRRAcgqg2yTAKYzfm5yBQOnyQaFU9RYD41f6q
         PSK2MgfoZVEa9hIMgKrFWwjkMbDifGp3nV4s10Z1u78GhcC8nLHWBIxOlmbMl7ROxStU
         GOww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987060; x=1796591860;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9aCZUGHg24Yom94hlnszRW9QVWqZSS0CHruNfoZybR0=;
        b=labIYrdhMKuYr1BEPQQ9WkP0/3FQzgs+0nlod6lS52+ZY/KjOtFad3mju3N3GOzX2Q
         +4ppumqcygUcM5UvtBZeH5DcuosL+GTDO+jq1edm2npYIvRqYY/LkNwJgUHhcXIGiX+R
         6xZZfa1XuNOkPdsiiliI1OJpNRRFJvGXaIRgxBdOJkuoMjTEQz58HCiiN8cKo3w1+isf
         GyGTr+HmSmItMftjj6XWpO6eDC+toBKwuqfruPazqx/Lr/AYwK4oLxBhzWTX5TZUOpRR
         AEYHcOvMgcfSiN6DvXHn9EKcVLm7R8zc35zTveiVOIZekFh7Ga7SM8+Ee3MHoeMRjZlP
         zTxA==
X-Forwarded-Encrypted: i=1; AL+hErGvb3+GYsv8maOhM+LzDRB8pKBMdQKD84gLrZ3OKrZZ4GiCFA8R6ZysVSnQ08lAZJgVtdIKg5Ksjkdl5Njc7w==@vger.kernel.org
X-Gm-Message-State: APuU4Z/5lrewMlIWpFbc5LsZ+8diKK7D1hfnj5atrSlTLE3EN7tLJkz8
	8j9ipBg9hdo/kwzZoLO/tYnWpUl+bKUqelDOLzBoQAizPHfBQQ3Iu1ItSZFw8pMK3g==
X-Gm-Gg: AZFdTZdKASoXBQ3WDa3FiVmCEAgMFcY0+lWuVXSHiloINrIzWJepQm2RsYf9n3oq+oW
	vR+OTMLyi/bXDQxbXUaHJz0riDTOwK2WEdU12q3oo4QAGKqH67vJjs8v3OsFEREaJUJnMqYSHnL
	6XNtF7AFW6Wl4fkb0Hw7N71h7deu7C25y3LAws2BB9u1HRGJV1QVLuw/D3bIwE/aGUx0Wn4ijW7
	6HqCdiT4QMmJh8rNx0thhe5WC1+wdcjX/qnaxPtZB52yaDdz1sonZnqr5d5CjnUIIMC0VXUYO8X
	BaruAMdxwt5U53yhapKqf9Lu5Rdk1E48j5q7FudbgtVd45yDF9O/tyvi+D9CpJ9dAy7FB1UoloH
	5RwdZlzyW2TLogYlS9z0NjFterWV9geLW7XQXt4/8gScrdFNcRoShgrD9qZh2vs1+5PdWY1AXiC
	tUW42c9PBwf60iqVCYU3jwLC/Xwg0GuM8qrkCAWaGmJ2Thm6SYLZI3v1JTNc5mJgl27tqOhIGWH
	k8lfyvuQuTHsf2l7fr5Q2U6qrQ4g5QNyZXFhJ9i5B4qePZKUkCzFJiaTw6cJ5wkokLXRV0HAmhv
	uljSwCQCbn1ALrPRRlL12WUdweZo6bxL18DE3f8ZNTbG8ByUBXHeJNghN4zeMv9Ma0QaGIHluJZ
	iwUvhVv8DVTyikVDh6epdLMDVEmDaLMoeI2rUHHHXmvmfY6kfi+V3cm2jh7UrnNd6fWBtbWbdjJ
	Jr1nJS89sKVyV+CPlBlm1bXWx6bf4U1IS8BZp7tmzEPdjvXwXg8losyYoZfiVCsHVZfwltPFuiA
	a4TsstAemVPqYaGzaNU4bj5DikW1f+QUQ7DgqHk3lV+WBbNHHFS31nLTG1gVjHPNZYab34VU190
	816d8d1hURnD
X-Received: by 2002:a17:907:ea94:b0:c29:f5d8:9c73 with SMTP id a640c23a62f3a-c513a9aa815mr2571198466b.34.1795987059515;
        Sun, 29 Nov 2026 13:17:39 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b003eacsm1070869266b.81.2026.11.29.13.17.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 13:17:38 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: george.moussalem@outlook.com
Cc: johannes@sipsolutions.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	jjohnson@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	linux-wireless@vger.kernel.org,
	devicetree@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	vignesh.viswanathan@oss.qualcomm.com,
	varadarajan.narayanan@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH ath-next 15/16] wifi: ath11k: define userPDs for QCN6122
Date: Sun, 29 Nov 2026 22:17:37 +0100
Message-ID: <20261129211737.3072047-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260923-ipq5018-qcn6122-mpd-v1-15-86729521a75c@outlook.com>
References: <20260923-ipq5018-qcn6122-mpd-v1-0-86729521a75c@outlook.com> <20260923-ipq5018-qcn6122-mpd-v1-15-86729521a75c@outlook.com>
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

On Wed, Sep 23, 2026 at 04:05:21PM +0400, George Moussalem wrote:
> On IPQ5018/QCN6122 boards, the default mapping is as follows:
[ ... ]
> Root PD +---> User PD 2 ----> QCN6122 5G/6G Radio on PCIe rail 1
[ ... ]
>           +-> User PD 3 ----> QCN6122 5G/6G Radio on PCIe rail 0

This is only the firmware's fallback, with reset GPIO 18 for userPD 2
and GPIO 15 for userPD 3, used when the host writes no userPD boot info
(SMEM item 507) before the rootPD starts. Nothing in this series writes
it, so a QCN6122 wired differently cannot be described by any userPD
choice. In OpenWrt's qualcommax DTS, CMCC RAX3000Q, Mercusys MR80X v2
and TP-Link RE700X have it on PCIe rail 1 with reset GPIO 27, and the
RE700X DTS notes that without the record its QCN6122 userPD stalls in
the firmware watchdog.

> +	case ATH11K_HW_QCN6122_HW10:
> +		if (userpd_id != ATH11K_AHB_USERPD_ID_2 &&
> +		    userpd_id != ATH11K_AHB_USERPD_ID_3)
> +			return -EINVAL;

OpenWrt writes the version 1 record from qcom_q6v5_mpd's ->load() op
out of a boot-args array (your "remoteproc: qcom_q6v5_mpd: add support
for passing v1 bootargs"). Here the rootPD is booted on the first wifi
probe (ath11k_ahb_configure_rproc(), patch 3) and the record covers all
userPDs, so a fix needs each QCN6122's PCIe rail and reset GPIO in the
binding and one writer of the record before that rproc_boot().

Julius
