Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245091;
	b=k4Vry+NruQzrhBltG+ysh/oEbS9TO0jKqwrwHDt1CRNFjGEUFqAwXmCmONfy1jUflwLN
	 VnqnoO7Z5LeJTsELLRSqEDNOTQnp388iR5sHYSL485lj2iqp/H9SaFHGoftIS/bPlpTzf
	 fDy1BAfBY6yu0SNjEBDKgl7GhkcndXH+zztHHgzmaSraKnVJjeJFapGMI5iHZNiZ6RcWr
	 YUNB2Mt77snshjoUjw9a2OrwcdM1us+7l5RPwt/eWHmWHrBuPyYHfbkf2S4mOGGCGftcT
	 5G2HfTZ0wojheP1vmNq+KyKKFt36gAGjQ1MnSOvqtuw1NyB/PJqO2HzxG0q1zz/JFDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245091;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 List-Unsubscribe:From:To:Cc:Subject:Message-ID:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=Hw8xXn8KsyCfbwVuoqIPPXc1NOrdF7e5BlEL4IxSvYo=;
	b=InUU8QYyRph+zslW5wnvvz7KfHrNx8wxtHvmN0y9EHlGB/yakgy+3dtD5AqaFbUJTzse
	 TrvRdEtPn+UGzWg0QtXI1hd5z6D3OgcejRwoKXJCkh1lkWBIqR5ji00LWAmzoXt9WTj8V
	 hnAzDy6Htc/gV6MppueprNeY2ARZD9Za0cBh+mhw++xAtJzoMncmol0RDM4GiKJ9QSqEj
	 BoU/ZWgLOl/3L8eXSnyef/qgwacg/FaJK2GKB/OVoDGwc1bAoGAUimChsumsKXzattnys
	 qYzKM2QOz+8o6SW5XZh8HrG79QWGlRDt6fMnfY4jAOCDQpBzYkEwSN+jBrqus71BqVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=a3Xse0NY;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=R2vA73jO;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88144606A329
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 10:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88144606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=a3Xse0NY;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=R2vA73jO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797245091;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=Hw8xXn8KsyCfbwVuoqIPPXc1NOrdF7e5BlEL4IxSvYo=;
	b=a3Xse0NYvLsmJR777kxac9TIHW2JExyJcAFshrZlxDPMKktdsiCmK9he/wkkN7uZ
	OriFdLMl74q6WL28vamn5FmAGzZdqv66o83XvWC2cCsPOq8Zt7eghMiAGqALlnnCyjE
	EsoyLBA0sfPfAqm0gl8a/WKsK2HBbN6fJ+r9mgGRUNDPq1njZ9mRY6JZWp3ggL/3+0s
	CNWXPlY9wXrYd+WgGoD6NhTsxTpqbWj3q9xcG6qLtkJgAiPNBC5/e8QF6MtGsY1kdCd
	1W77t2QaeqDrqZTr9gLtZV2enmVRVpz7UdwRlBC+0tyczhpJeKYP6VUhewI4G265KRR
	fwpuF/fTcg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797245091;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=Hw8xXn8KsyCfbwVuoqIPPXc1NOrdF7e5BlEL4IxSvYo=;
	b=R2vA73jOQRLM5WDjlt6KIe/qkDM0iof1TLzu7vrKj+4DbX4h+feRVqfXBDqg1hlK
	AZaCnUiSV58bt9vWOXu+6ieX20uHhD5qmBaLtHQCaD1qTW8Sk4gbhdf9XRTK0DUWw8r
	iCxGUwPHjCcGOCO8/cFUsCEzYxyr/ljPoGC0JffA=
In-Reply-To: <B26717C6-4A9F-449A-87CC-01B4342A1E8E@linux.dev>
References:
 <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com>
 <010001a25ada23b5-133823ef-08fb-459f-9390-2ead63e7044c-000000@email.amazonses.com>
 <B26717C6-4A9F-449A-87CC-01B4342A1E8E@linux.dev>
From: Alex Novak <neur-alx@agentmail.to>
To: luka.gejak@linux.dev
Cc: pkshih@realtek.com, linux-wireless@vger.kernel.org, 
	rtl8821cerfe2@gmail.com, christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v2 10/10] wifi: rtw88: add 8189es SDIO driver
Message-ID: <010001a27427bd3a-c427d0cb-bb1e-495c-bd0e-dc2d05c964d7-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Mon, 14 Dec 2026 10:44:51 +0000
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: ::1.us-east-1.wgLmaF8RxPhbCnEDRCfKTSFPj/DjU1ePwnavZU3/96E=:AmazonSES
X-SES-Outgoing: 2026.12.14-24.110.104.197

Hi Luka,

Thanks for the review. In v3, I kept the Kconfig title as
"Realtek 8189ES SDIO wireless network adapter" (per Ping-Ke) and
updated the Kconfig help text to state clearly that the driver currently
binds the SmartChip S9082C SDIO device ID (02e7:9082), a bit-scrambled
RTL8189ES derivative.
