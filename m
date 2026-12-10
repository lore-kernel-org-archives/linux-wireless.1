Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796879639;
	b=xqGYTSWzQnJqKTIOqLN/aIOkRUBzh/xG6N7tpDnurQN3eAopfBZM/EZN+1+Z4oEpRQx6
	 6sQrp06+a5/QooCtBafSkYsJc99eA8cXl2dlgjIpPwv4L+/7J0/FDtPGQaN1KVRflcQY6
	 JYGzBjvFgAn26vKjb1bnoAQ6dVW3l8P5F3HR1zO+VRnfXGJFmEzIwqVsq7vH0mG696hd5
	 RIbQE5Rb5ZBovyg187jzGLpyKqZQA6T4Eq/ZgkTJjyfjLexm6Lut/P/U5BbSnaXOQ0VfO
	 nTgNO8LjFKX3ji5NAZ3CZpWrllGatqFAhq9CAYQNOlstM4p1z3m9gHdN/MFMnCJChLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796879639;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=WmdBer4RxJ8qrO55jCPZwzClREGj6Sx/UF5Et19m0Hs=;
	b=ZaAeqS6t26H9Dt0m34YxGHNoatmIiXYp0pgiYTfbwisan14Rk2MelH9QwiucL4+CwRfc
	 FLaNX6jMbYSAFp+XGrooe46iqBpSr5DMXu0JNvvZK+YQPnKn3m0W1oDKrbjWu+Vtken9F
	 DV+cdHjZsxlzoRrYaMihobDP4reQsAOBC90Aa4wrcYRe/uab2V9Txnys3Zx3cpSErRu6u
	 vpSCjZeu2znl1O/adn2NLx2Vykc7Lf3rAm+V/WF2Kd4rsUtPjf6OhadpGgd3Ck1MYPvd6
	 r6o+DYiS45UJTxITn0PKkP/CjhqUYXz1ViB3YZohgWSGwfnpp1Q8dH//a+ksDPkiWww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=KdkY+sxt;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9EEA606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 05:13:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9EEA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=KdkY+sxt
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BA5DttQ63371243, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796879635; bh=WmdBer4RxJ8qrO55jCPZwzClREGj6Sx/UF5Et19m0Hs=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=KdkY+sxtDtg169WMpTKFc+Ks/i1a1fpi+Zp6Ko2ukvJafbhmsoPQYnJH0hwoC3iNL
	 +LRGrXdbQJdq50nK42B8Eds77jrXrLDuAjjPNps79zhgTWagb53ClQHiXJKTeAh+AS
	 zUJjW8OIO0W316FYmHFHuXVlmQZ3yRUevIEOr6Ce/ZsZDkpCCHlhwrilgA/FC+4e21
	 ls7YYTjLeCn4DKWTvASeJXjkXGygUy8TUEGTnMeCpINJVFL1JSdo8gUqnxrwxk6b70
	 poXJIr16QryQx3UlwaGoYmlL6U3VMQnpLY0VwRQDno90CJxTL6zwGOcIWkM38XjnMT
	 0FMBfuSZMUTPg==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BA5DttQ63371243
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 13:13:55 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 13:13:55 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 13:13:53 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Thu, 10 Dec 2026 13:13:53 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Zong-Zhe Yang <kevin_yang@realtek.com>, Josef Schlehofer
	<pepe.schlehofer@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next v4 3/3] wifi: rtw89: allow AP mode on 6 GHz
Thread-Topic: [PATCH rtw-next v4 3/3] wifi: rtw89: allow AP mode on 6 GHz
Thread-Index: AQHdh/HxPAZovp7z0U+Xqz2Tp5kjWbdVHd2AgACconA=
Date: Thu, 10 Dec 2026 05:13:53 +0000
Message-ID: <041b21999adb4752acb76853a9b78acf@realtek.com>
References: <20261209152812.61713-1-pepe.schlehofer@gmail.com>
 <20261209152812.61713-4-pepe.schlehofer@gmail.com>
 <e1f2fc85132e4d94b86b88993ca94e40@realtek.com>
In-Reply-To: <e1f2fc85132e4d94b86b88993ca94e40@realtek.com>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Zong-Zhe Yang <kevin_yang@realtek.com> wrote:
> Looks good to me.

For patchwork:

Reviewed-by: Zong-Zhe Yang <kevin_yang@realtek.com>

