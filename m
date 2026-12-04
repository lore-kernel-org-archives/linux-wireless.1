Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363738;
	b=lgi+xHi0yqXzsLzTZz56Cp+vtZAKskRTdt+Vh6rgJL01UjCL9ilxBVQT89y279UbRfM8
	 u6FjKu0Yj+tnQvSV45mCWfHp1YzGtWu/eGGH/cI4WsqQ8TzPveFB8BxjadPhQh2yY7Kq+
	 dr+jfErDo/uKZR+t1ru9SZ/3Pj98spBIcUqelI8qG2rAXTAWTNAWfmVK+hrYBo/QZDTHz
	 57zWzeRSbRj+D9M354jHCqtzeWWij2EKRRlEPf/RjjB4gM61VQ1oGAnKmfHrrPlwTL8rm
	 ZnaHFxlulW7ILHnEU6A4iFAcQy0l97lbtYjDipKkGPGrIEd8IXlrz2oLLPljQjrEEXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363738;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:In-Reply-To:References:
	 Message-ID:Date:MIME-Version:Content-Type;
	bh=f5MbJoisU+RQsdsGew+TeeEZKFVGGMYrTQnH/q4gLmI=;
	b=IRM1YzGScfnkBtJ08kyZYyAwlSJ80J56Z6PZUnaHHTWguDAX58PChD4D6CTRlo/ryyJq
	 +mquabequjKzNr5huxf3yGnHixLw8VgW1vF8mh82UuaGk1+ecUnt3qI3kzJhws70Ep79g
	 0hRkMmGTKREj//Ffl29fwEjwnlG0p4EJojhzwKbjqLXn/uuN2RPXZP6pQ3teK7NoC0IKJ
	 q+aZTXs4r5odiDgSz7gYWj+4EzFchaNt2uhHx8DIZgIQjF3kb6DQPmcFPpdmaeyxLo+Kp
	 Te2HexhZdSI8HLylk0A7flVhgxYG6Dn9opOPKqMlSyH5Ev+sZVjTnI5ocoMKRCsX2xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=lx7vRpS2;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B98B9606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 05:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B98B9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=lx7vRpS2
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B45tCNF12570051, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796363712; bh=f5MbJoisU+RQsdsGew+TeeEZKFVGGMYrTQnH/q4gLmI=;
	h=From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	b=lx7vRpS2bDa60oq2YeCikL6kHovrkgQEi4taFhI+3QWhzOaDMxky5Cm1TN+UxgNqB
	 RId2NZ+VD7G5I4ABVNacY+rCy/hkf2s0vd2CkLWaNKT4Sfjie3L+ZMKWypRarn/90k
	 C44uVVFY86DssHDsQ7PdBGh23dI/hU0ymd577jd4niaFAuFHSMFDPx4TZIeTlZFmDL
	 nL4pTWqRtHjL9F+gL1wL4H9ha8uuuiN3GGX61dJjjU3A2wvSu8EXzJYNrwFBvOhh2w
	 9tbrzNtelMhbvtkcmCB54hj7YfPUJtIaYEW99Z5XXw/wnCV6BHO6nkwfmWy8hDyJ4d
	 e7ffFszqb716Q==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B45tCNF12570051
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 4 Dec 2026 13:55:12 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 13:55:12 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 13:55:11 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS06.realtek.com.tw
 (10.21.1.56) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Fri, 4 Dec 2026 13:55:06 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Lucas Zampieri <lcasmz54@gmail.com>, Ping-Ke Shih <pkshih@realtek.com>,
	<linux-wireless@vger.kernel.org>
CC: Lucas Zampieri <lcasmz54@gmail.com>, Devin Wittmayer
	<lucid_duck@justthetip.ca>, =?utf-8?b?TsOtY29sYXMgRi4gUi4g?=
 =?utf-8?b?QS4gUHJhZG8=?= <nfraprado@collabora.com>
Subject: Re: [PATCH rtw-next] wifi: rtw89: usb: shorten the RX aggregation hold on RTL8852CU over USB 3
In-Reply-To: <20261130220752.596129-1-lcasmz54@gmail.com>
References: <20261130220752.596129-1-lcasmz54@gmail.com>
Message-ID: <4513976e-168b-45a9-8734-e9dede446c58@RTKEXHMBS06.realtek.com.tw>
Date: Fri, 4 Dec 2026 13:55:06 +0800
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

Lucas Zampieri <lcasmz54@gmail.com> wrote:

> The RTL8852CU holds received frames for up to a millisecond before
> handing them to the host. On USB 3 that adds up to a millisecond to
> every round trip. Commit 83de3a16c7b3 ("wifi: rtw89: usb: shorten the
> RX aggregation hold on RTL8922AU over USB 3") fixed the same value for
> the RTL8922AU and notes that it was carried over from the RTL8852CU.
> 
> Shorten the hold on USB 3 only, as that commit does. USB 2 keeps the
> long hold.
> 
> Tested with a Valve Steam Frame. Its wireless adapter (28de:2432,
> RTL8852CU) is on USB 3 as a client of the headset's access point,
> 6 GHz 160 MHz, power save off:
> 
>                               before   after
>   round trip, median            3.65    2.60   ms
>   USB interrupts, UDP 200M      2070    4880   /s
>   irq+softirq, UDP 200M         15.0    15.9   % of one core
> 
> The round trip is the median of 400 pings at 10 ms intervals, repeated
> with the module swapped between runs. TCP download throughput is
> unchanged within run-to-run noise, 1.1 to 1.4 Gbit/s with either
> value, and UDP download at 200 Mbit/s shows no added loss.
> 
> Signed-off-by: Lucas Zampieri <lcasmz54@gmail.com>
> Acked-by: Ping-Ke Shih <pkshih@realtek.com>

1 patch(es) applied to rtw-next branch of rtw.git, thanks.

c1611d868d00 wifi: rtw89: usb: shorten the RX aggregation hold on RTL8852CU over USB 3

---
https://github.com/pkshih/rtw.git

