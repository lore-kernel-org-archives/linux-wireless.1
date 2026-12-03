Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796259050;
	b=B9AVBd1kCLdiBREiDUgp4+XHI8CJIVXhRzAZ3oNtWZNZ/74EbU0rS86eGHO5EezGg0C/
	 TZ0w27CCIdmI8xWp/XVAavS5fRri0Sw3xx5DOlnJEEJR1V0sk7MIzerQWee2+5L6BtP7E
	 2zkKqKfzC4oLI3XnrJaO/tF+SBxv424Sr9s1cF0gE45j/fw72fUFv0Q18stwYWiNmkVeN
	 /cM5C6a1V5jNuc/XKNaopJqFgmsDbGHyYgci+767bc+limUNpENMbx8sKR9fd/5zQkIOj
	 TDlVC2HgZQPk9kxFAtPyFIi6Gx3zj0yYGOkhoYhIBzVIfnSvBbuzOJLXHph9l8YBU3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259050;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=wGprlpepY2U7zcfX116mYS8JhLP3n5rl8psgH5vBU40=;
	b=hg9yaVpqv9HVXqqgcPFXzESbxYmVSAKfPlBuTJD7PWsGUGRP7eL2pCf7tQGQ0f+rrWBE
	 WZGER7rHCLdXQxrjpOZB29Gw0TZm3CjPlPoYKkEJmWkwkMlsowQnfxsY6k/dpsUlhSB5O
	 ktF9AugqicAPWbmvW8P7iSd9PgnD08bOXRpHINqxmJ9inBSoRUt2l4j8ZEfiAJO8cG3V6
	 t0h6FdmyqAk3svBaHb5rZkrmRL70LXHTO2CRaY9bE/xUQ4iWcxJXhpOGSPtRb/3aD6jgB
	 gUL5MY+DOorWy9gnd3rh/0F4NdZljog92bM/4IKPZtpDl+wlQUi9fDKEeCbPF+Slflw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b="I1ZjR/jq";
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30943606A32C
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 00:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30943606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=I1ZjR/jq
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B30oZB111492033, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796259035; bh=wGprlpepY2U7zcfX116mYS8JhLP3n5rl8psgH5vBU40=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=I1ZjR/jq9n6kJf7lUuxIC/bf9LJr6q8Y0Tpe6PRZ0BOOlpMP69hwDqa+woqEMe5YM
	 C8ZtRPg1A2C3ZY2JL0QO+YfikKmqg69stkpihz0gdNFSsT6bejoJUDRdX29Le88dp2
	 vUfrJt1Thwj5B8oqmy2uJ23Ylt5zNh4yA4JT3DEgwOsozyMIp2saM5SzoFVO8gs7wb
	 d1M4tCBmnqT2zEX9RmLZEqupunRZf6JYelNZ9IHsYhgJteJDZC+ufWiWLl1Icsab6I
	 PJgqkVYQFCjOCx+tI8u5OeKvPOwxGkmqx00lEwlTuhH1VbcwzkZLzVQOto1rEPLa7L
	 LHbSr7kI75ODA==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B30oZB111492033
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 3 Dec 2026 08:50:35 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 08:50:36 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 08:50:35 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Thu, 3 Dec 2026 08:50:35 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Ho Jie Feng <hjf3108@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>, Luka Gejak <luka.gejak@linux.dev>
Subject: RE: [PATCH rtw-next v7 7/7] wifi: rtw88: 8812a, 8821a: respect peer
 A-MPDU size limits
Thread-Topic: [PATCH rtw-next v7 7/7] wifi: rtw88: 8812a, 8821a: respect peer
 A-MPDU size limits
Thread-Index: AQHdgoIqqbm4zJMu/0qISgysUG8HtrdKexsA
Date: Thu, 3 Dec 2026 00:50:35 +0000
Message-ID: <4e62834fd1e34b3bb157153204f01c39@realtek.com>
References: <20261202172503.1699801-1-hjf3108@gmail.com>
 <20261202172503.1699801-8-hjf3108@gmail.com>
In-Reply-To: <20261202172503.1699801-8-hjf3108@gmail.com>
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

Ho Jie Feng <hjf3108@gmail.com> wrote:
> Previously, these chips had no set_ampdu_factor callback, so
> rtw_set_ampdu_factor() returned before programming the peer's
> limit.
>=20
> Describe what bit 31 means for the AMPDU length register, with
> the information given by Ping-Ke.

No need to mention me. :)
I'd remove this sentence entirely during committing.=20
(No need to resend because of this.)

>=20
> Honor the peer-advertised receive limit for transmitted A-MPDUs.
>=20
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> Reviewed-by: Luka Gejak <luka.gejak@linux.dev>

Acked-by: Ping-Ke Shih <pkshih@realtek.com>



