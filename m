Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.28.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954679;
	b=DtXga7yzNTPyI3v4jUVCxehj61qFs+nOad3JMOFWD8ACxnxKVwwrwb5RLgUIcq32YbqE
	 FW9cbo0AhcymSmi1F30ovPCyLLGm4A1wCk4sZ57Hk22dQSsxxPe4oCYoVZyVXxxEXzUYr
	 r14sMZqedWi0jLaQRhc14EYxuFTYtmHwd/69IJRFukbqGWfRw6N2w7it3RJFrraeSRLsL
	 bUXvnZJRxpaNBb6o2Wfh9eUNSs5/+jUdJbsWqhkkzZkyacx6MwRTjTsIHsFS/TFkB3+un
	 H4Y4KC9broj0W5kIqhl6Z5afw760R4neQcHKhLPPOXLP4HOTlk2Es/x3pDCcKdpsqtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954679;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:References:In-Reply-To:User-Agent:Content-Type:
	 MIME-Version:Content-Disposition:X-Virus-Scanned;
	bh=AYI6ECVaILGVrzpPzYOmuQMk1PNjSFKR3fDvRG6Uorc=;
	b=fMnf+KeiBQQynoKVzalhRLnRk4jTACKdNZAmTnyAXStSswGCfaqybnScor6XJHN+JXFW
	 HLZuLdM/4LnP5zH12cibmUB4IDtDR9UYKIJcwWk/5pVsmoFDDKepRkwJ72cgdXS6bobVp
	 YorZva8fJWirsojqlvlypM5F7mzE3UnKu2QBhZ6jn9Srd9dECmmPx/cRTKq612ZKWYDwJ
	 rzJ1nuG53h/1BOAhfj8gQJbGo17+PgDHmxb0qRasgJqKL5IH4R7+263m44v8rRNvGBE4D
	 L5A90Cz6RiE6DK65t802d2F+2bxhI7pBbGd8+3mo/JyS/ZU+VUIj1yJm8qRc3ho0+9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=rfdeck.de;
	spf=pass smtp.mailfrom=rfdeck.de;
	dkim=pass header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=XuWj0kaP;
	arc=none smtp.remote-ip=188.40.28.6
Received: from www226.your-server.de (www226.your-server.de [188.40.28.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE686606A31A
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 15:51:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE686606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=XuWj0kaP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rfdeck.de;
	s=default2609; h=MIME-Version:Content-Type:In-Reply-To:References:Subject:Cc:
	To:From:Message-ID:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description; bh=AYI6ECVaILGVrzpPzYOmuQMk1PNjSFKR3fDvRG6Uorc=; b=XuWj0
	kaPAgK/e3pA+yN0H9y8rkX+gQOO64jkL5v3vn518dW62uKUyYC2+imP/roF5t4ilVuEcEFsnPxQAI
	nda5gLCyRq7h2+HTpFp69u1UtjVWLgnGafBKaZbR43ZOuarU8jwYX9NnvCy1Kmkg6jMU3pOajwNrU
	387CFMgbO2KOKcjfgiNDBjyk4OIUU9cwsNhhmQHF1vTQSiWZXB64C9evYIydddBkcSa0N5/0WKXo0
	U9C2XikK+1UQTVrqs0qbXo44YvI+KiJJaLGUc30VOBR7floirkyRUgg7aJInJ6FWLtivcqHwTzrxP
	tZf48BkNNSeWIAd8ujt5goszI97FQ==;
Received: from sslproxy02.your-server.de ([78.47.166.47])
	by www226.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <martin@rfdeck.de>)
	id 1xg28h-000EFe-1U;
	Tue, 22 Dec 2026 16:50:59 +0100
Received: from [192.168.0.31] (helo=mail.your-server.de)
	by sslproxy02.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <martin@rfdeck.de>)
	id 1xg28g-00020U-24;
	Tue, 22 Dec 2026 16:50:58 +0100
Date: Tue, 22 Dec 2026 16:50:58 +0100
Message-ID: <20261222165058.Horde.n1VmAI1_6n1q3Geh53EOVwu@mail.your-server.de>
From: martin@rfdeck.de
To: Luka Gejak <luka.gejak@linux.dev>
Cc: Ping-Ke Shih <pkshih@realtek.com>, linux-wireless@vger.kernel.org,
 Bitterblue Smith <rtl8821cerfe2@gmail.com>, noliox <noliox@proton.me>,
 Sascha Hauer <s.hauer@pengutronix.de>, Hans Ulli Kroll
 <linux@ulli-kroll.de>, neo_jou <neo_jou@realtek.com>, Kalle Valo
 <kvalo@kernel.org>
Subject: Re: [PATCH rtw-next] wifi: rtw88: usb: do not return stale data
 from a failed register read
References: <20261221212500.297849-1-martin@rfdeck.de>
 <20261222120307.70290-1-luka.gejak@linux.dev>
In-Reply-To: <20261222120307.70290-1-luka.gejak@linux.dev>
User-Agent: Horde Application Framework 5
Content-Type: text/plain; charset=utf-8; format=flowed; DelSp=Yes
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Disposition: inline
X-Virus-Scanned: Clear (ClamAV 1.4.7/28219/Tue Dec 22 07:27:30 2026)

Hi Luka,

thanks for the review.

> On RTL8822CU, a failed read of REG_STAT_RPT can now leave
> rtw8822c_dpk_cal_gs() storing a zero gain. A bit further down,
> rtw8822c_dpk_cal_coef1() divides by it.
> [...]
> I can send a fix for it, or you can if you prefer.

You're right, I missed that. Please go ahead with the fix: I have no
RTL8822CU to test it on. My patch should then only go in after yours.

> I think your suggestion in the earlier thread to let the caller skip
> the write on a failed read makes sense here.

Agreed, 0 is only predictable, not correct. The caller can't see the
failure today, though, because read8/16/32 return just the value. The
same goes for every rtw_write32_mask() and rtw_write32_set().

Ping-Ke, how would you like to have that? I could keep this patch as it
is and add a second one that reports the error for the LED read only,
so that led_set() skips the write. Or would you rather have it solved
in the read ops for all callers?

Martin

