Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800916;
	b=GU5t4ktIhBsimSEyhstfKmBt8g1mGYYiiq2Jqw4HDI5I6YdQz1IboHo8qnF7PJsQze6w
	 hCnFuc4ZLE//t8q6iKkqP5YvGmjx2rPWZHXWIeEqafZ8Ccb4w1AtUsD+XeLescmlSu3qU
	 fwHu11SditS7oJgiYqGO9K3YsSbceowBgbVRf9mvIrfnigPYT0IKMsQZOnJtOBzb+zsEe
	 xqNSASA2WItlFyMNKNEmslomMOXvBYB8ro77Z9iNrpOiuh0o39KBQSW3W76qKSXyLBtBB
	 klg21ikRu6zt+AhKFsidg5phdF5iV45281wOlflaTdRPazSH53Ai6fiXWuQR6GS37wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800916;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	bh=XjHjuHu1u1T+nwRWvs/V46Kzyucq5jhkOb3UfUAZObc=;
	b=o00uAWiDtkG+GiOw5cPs/4jBt7GZxzL/5Ot5oPMDuvHQoduMKBSGppyeU+Zdm7xmnFid
	 r0/78rtCg+Csp5exLQ/QWAJF/7xlW0Xjz+VVJohBZ7SkY9kZR4ExNVRSvDIChazIjz9J/
	 PuGv1GF1MSgS5qlmDc4Kgw+YobL/ElsFwLTHk1mD2Yj+CtexbvDo09Aj/cWSKNQAeJjG7
	 5uwVPTTMdYpzQFcCrKObU2JdIn6y0OvtNZwbRVtZQ/fNrGUKDcTt4O0AA/OsXKiNcI6CI
	 d40D1XchNk0IQEBfoeomcSr0SpdsidAsPBkeLmyYs0j6QwNwhWF26DI9niMTd6i0bwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=v0bgZ969;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86413606A32D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 07:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86413606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=v0bgZ969
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B97LpefE2560033, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796800911; bh=XjHjuHu1u1T+nwRWvs/V46Kzyucq5jhkOb3UfUAZObc=;
	h=From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	b=v0bgZ969FLeCAr+8xhqu/nLM+2iYqU9txQNnz6g+u86fjgeQhJmp6bsgRt3ZfinVB
	 t45FtLoloHYSuLUH+X7mz0ztl3hyhYX1PCQ1d8ntLi23e7a4Neh3sbs21v9Kynbn3u
	 TO+p5vmBuIV6CmEZeXVPrM+WoCZ/ivQ37aRxNNJ/HYZPLVJRzISzkhVt05omKaO4cp
	 XUL4sIzvBPYgpq7rIZ8nHNR2M+Uq5h/2QVE2pErdIfM4ilBcZRzO/vsjgV+486AQ9v
	 go5wzxFhcNA+gBU6kV7vrK4HlP3myfuKMWjNXGY+HkME53bF1tBR3k+kI5KFvme5TC
	 Df2jl81BjPK8w==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B97LpefE2560033
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 9 Dec 2026 15:21:51 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 15:21:50 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS06.realtek.com.tw
 (10.21.1.56) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Wed, 9 Dec 2026 15:21:45 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Ho Jie Feng <hjf3108@gmail.com>, <pkshih@realtek.com>
CC: Ho Jie Feng <hjf3108@gmail.com>, Jes Sorensen <Jes.Sorensen@gmail.com>,
	<linux-wireless@vger.kernel.org>
Subject: Re: [PATCH rtw-next] wifi: rtl8xxxu: Advertise RX STBC
In-Reply-To: <20261207043311.618844-1-hjf3108@gmail.com>
References: <20261207043311.618844-1-hjf3108@gmail.com>
Message-ID: <7294560e-aabc-496f-bea1-d40dc01b6ecf@RTKEXHMBS06.realtek.com.tw>
Date: Wed, 9 Dec 2026 15:21:45 +0800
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

Ho Jie Feng <hjf3108@gmail.com> wrote:

> The vendor drivers support RX STBC for all the chips.
> 
> Add support for RX STBC for rtl8xxxu.
> 
> Tested on RTL8188FU
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> Reviewed-by: Ping-Ke Shih <pkshih@realtek.com>

1 patch(es) applied to rtw-next branch of rtw.git, thanks.

c5ba208091d4 wifi: rtl8xxxu: Advertise RX STBC

---
https://github.com/pkshih/rtw.git

