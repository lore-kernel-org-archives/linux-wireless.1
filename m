Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=140.113.166.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798488552;
	b=IlZ2Xr/9pLZ3A4tSxmXzifrEa6BaGqzI4BRt3KmSDLnyOYX5jsqP2I1NKBuwNn14ShwI
	 9j3uVuC+aApG5FEGdT6EVpWSnbtTgB1MPjCFICyOiz+ykYPhc2b8rTJEY/eody0gsB1j6
	 zzweGcHIGWyhlQvlYFyV/0R3jtqcfekrVFUbThX+CoLkw76oPP2cA0p9Nl0RlglxB5xK0
	 LRWZv7eBJuLYfAw0uYGd27xUIBLGlT4HILJoPpsORzou0qEUdMDT2RlYqNTPXQEB/4oIR
	 2ig/ty1poKlRuXGWRt6XmsRidOEklbB0k7GDG/kzVkFuAvAFaQQg4uRnuxdhDqDoQ5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798488552;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailpolicy:X-Policy-Status;
	bh=EIxEdtb6J8QyT53fhzfx9ES/OXeVmHCC76DyRuKhrjY=;
	b=goWMwyxHhFFjRPz002XWqMGslqPdPN3KlXuCI9eI3oF9uTV/AlFYM3YAZlc6WQxysraX
	 m8wDdrxdf7fTFoeX183PS4d/vWWftLQ3TCfdHV8drdYIPRGwVP2p4ctzIKw4Lk4M1Cskt
	 MKXaeE5/PSU4vlpXoZtSAowGxlV82i/2hdglwa0LfnJ79vBQAYlDDzgId7wThgCSOkc4T
	 Fly+40awsv6rgSlyatML9XmcNvMWubRO19Gl/jK/0V0C5dPdXGdERSjjJlyELbDXf7bTV
	 Q1v1xJlhrqDzIL8FbeEqh1mFu8v9izOKNugN0ifHTOiyVJ7w3fbj82qoFTswQAGvnqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.nycu.edu.tw;
	spf=pass smtp.mailfrom=cs.nctu.edu.tw;
	dkim=pass header.d=cs.nycu.edu.tw header.i=@cs.nycu.edu.tw header.a=rsa-sha256 header.s=20211117.mailer1.cs.nycu header.b=G1vajNGM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=140.113.166.9
Received: from mailer4.cs.nctu.edu.tw (mailer4.cs.nctu.edu.tw [140.113.166.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C460E606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 20:09:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C460E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cs.nycu.edu.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.nctu.edu.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cs.nycu.edu.tw header.i=@cs.nycu.edu.tw header.a=rsa-sha256 header.s=20211117.mailer1.cs.nycu header.b=G1vajNGM
Received: from csmail7.cs.nctu.edu.tw (csmail7.cc.cs.nctu.edu.tw [10.1.9.24])
	by mailer4.cs.nctu.edu.tw (Postfix) with ESMTP id C88A61811B8;
	Mon, 28 Dec 2026 20:09:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cs.nycu.edu.tw;
	s=20211117.mailer1.cs.nycu; t=1798488543;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EIxEdtb6J8QyT53fhzfx9ES/OXeVmHCC76DyRuKhrjY=;
	b=G1vajNGMRMfIjErMymC44uC1kndSlIBHqGUPM2wWI7WhvmdrG1ZVgjQ3ebad6Y01KiG8ni
	/wP7EPT4Af/kk8IxrR6GjpkhTpnOsp+2psecrerXiZ+HmnZJkhyOB1M4i6KfcTHI9Wi5RF
	+YUWXoli8MV0sqmyc4PcBpVYC2IagM0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=cs.nctu.edu.tw;
	s=20191018.mailer1; t=1798488543;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EIxEdtb6J8QyT53fhzfx9ES/OXeVmHCC76DyRuKhrjY=;
	b=vUMp0IMufOZ2mZXZWhRTfEVchrzFCl/BkXdEBhubhbxjQGjBj8lUgX0lndZS0CIKuCigbk
	R2kDeeeWweAl8sWThhsK4zd1MMsElwWlMwdFFFtt1IXQhJBfC41IAEqpA+eho0nHPVAdCP
	NnR+jJ5aSzBuT4jhouCSbjfUWkaZ5DgofbvL77AaMjRUv4rijO0oL+7vQ3xILmMsL0RLKx
	8bn1vGpcv4LOvpRn9qyrm/hd70GSWIsc+7eHpbHrQc6zEtobNIg7fLky1XXZcek0rjzDIy
	eeDJfcq0J89WdSx7yYJF4o5jGY1TqSECPSDnT21XQyoZft+1kaRzfzfn/FtEJ5IN5HRtWh
	jVhDpsFwb50kOeuInlX7CyQJ40QO8uPoPCo0pLR9xJfnR6cUJBCivZYUJuvF9HiWsVymMm
	lalGt4yV57TsdI1Rayd0yUAqbjJ1oYadOElFBY7QojAJWOapxP9/3bBcYT2XXD+cPhgF6Q
	LnMdEjlJr3FOu4bwb+v8pDaaYD5fUfTZ1kg4VP+M22Rj/MQIkhAOFXAkSQJwpErYFpbSBD
	9ECtyXijNfOrTcSPtjlwdUrO347N4EyNphTGtnlVZjZf6AT2s5Oi61A/MlGldfI+PmvwR1
	HvHvJ3o/7c60m0ZU6hLIHCTV24Ci//LiP7FdPprULls/1/p5NPCIQ=
ARC-Seal: i=1; s=20191018.mailer1; d=cs.nctu.edu.tw; t=1798488543;
	a=rsa-sha256; cv=none;
	b=1kVvZ5HbPtdoXbsbd1S2m745VXM0Bdz3lpOcaXaIhPSt3OG91HTbpj/6tsVoz3ve5eEiP5
	O1uHVhfihBtXPKFRxALQ388WaJ6V7+21ciZrREMHEb3ljd88l9duBEqvR4cwI4vHaSys2a
	4/WBOjkreKPzEHqHjRrsZhGEg610stfel42jS9nJpLWRVYS/umpq/EycssrfoY/l9q5L4r
	Pmd/TOrOwb3GWPUikC+QgF8T2KdaNqCP7Pwhjo5vdXCtf9ntJc5Z/9EmyXth90qG5ni01p
	9Zb4ApUhxSo8gyZ/aSFIg05QwE4J7jjMKe4kIiIoYh64Cuc9UyCUDvxFhCbnDqY4D4UZt/
	TcO3K7Pj7Qe4XlEhiYvkSMcN5kob8sYly5tNE/DvNwBqUiHyqasTXbyHWDGS6byFY+/oOE
	La3M0mxmHZIG+POulLQPj0/woKf1vYlbsP8ytaE+87GvUXr3nAktX0qc8ispiydE9WzH66
	30zE32JX14fnKLpLhL029/BDTlp34ikublqi9PtlxHmNDQ31gyG+bICECeSaBqNn8u4cfP
	PR+KSY7SwAg2D0KYrmuYqxi+F46+pg+dFV1230oUCc3mu0fBfZyhDpKGSXa31xAFiCkdZ6
	pI0squRDMfgKfKcaeUdzQi4XsLb480J8B6aup48sdTT68U7jCKSlc=
ARC-Authentication-Results: i=1;
	ORIGINATING;
	none
Received: from localhost.localdomain (unknown [140.113.105.19])
	(Authenticated sender: hctsai1006)
	by csmail7.cs.nctu.edu.tw (Postfix) with ESMTPA id 894F33FE5B;
	Tue, 29 Dec 2026 04:09:03 +0800 (CST)
From: Hsiu-Chi Tsai <hctsai1006@cs.nycu.edu.tw>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org,
	nbd@nbd.name
Subject: Re: [RFC] mac80211: TXQ memory defaults on low-RAM VHT devices
Date: Tue, 29 Dec 2026 04:09:03 +0800
Message-ID: <20261228200903.1466621-1-hctsai1006@cs.nycu.edu.tw>
In-Reply-To: <CAJF55xobc6hP-2gSUpiKYUibad0OV4Gg_h2wzxd4vd4Hz+Cgow@mail.gmail.com>
References: <CAJF55xobc6hP-2gSUpiKYUibad0OV4Gg_h2wzxd4vd4Hz+Cgow@mail.gmail.com>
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
X-Mailpolicy: cs.nycu.edu.tw
X-Policy-Status: accepted

Dear Johannes,

In October I asked about a default TXQ limit based on RAM. I have now
tested both radios at the same time, which was missing then, and 1/16
of RAM was not always enough.

It is the same 64 MiB board with OpenWrt 25.12.5. Each run sent 600 and
300 Mbit/s of UDP to the two radios for 30 s after a fresh reboot.

  default (16 MiB and 4 MiB)   25 of 25 runs failed, by reboot or OOM kill
  1/16 of MemTotal per wiphy   2 of 22 runs ended in a reboot
  1/32 of MemTotal per wiphy   7 of 7 runs stayed up

The OpenWrt patch now uses 1/32, about 1.7 MiB per wiphy here. One TCP
download still got about 290 Mbit/s, where the CPU of this board runs
out. I have no throughput numbers from faster hardware, and none of
this ran on wireless-next.

Would you accept such a cap in ieee80211_txq_setup_flows(), or should
distributions set it through nl80211?

https://github.com/openwrt/openwrt/pull/25733

Thanks,
Hsiu-Chi
