Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797125175;
	b=gLMSFtb+X2neufON7rsHMWABpSiz+DuOIs+l74cQA/FWa/+x90Xbd83Fy+YppkYmjzcI
	 Vjdo2wTnVdLudHX9sB7J96NRJ2QZXcAFirBx0vmVuSeTC6J9gJD9JyRLvlMeDNv23of2f
	 rlXiB36B8PjV8pLTxyhYhWFlfSLANYmx6yMRk/pm1MzuR6JPjLLZt+U1BbMZZYn364l8w
	 7YyZyWSHAGfHUsOk1nVMm7g/ictJy1uBO2jE+6fenl5hSkXDucGfqO3xv9FS3AGQIm9Xp
	 9/icj29zwDx7h3/wwtUtIX17vs4GfhtF+nfFROrQyzVNXujEhPDQFe23bJaX3GfhE3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797125175;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=oODmFykNZqRe/1ZWdvFzhoTO4hsjHcjVJfnm739dNXs=;
	b=ZoE2qpkjNrEskvVjg2kzBbmGDPzNLJxWPI6kbE6numTJSJM7D3me3L1rPlo+M6T/4C6b
	 hPdnNLj7XZXuFHcbk0ogsLhU0vWULhnwczpFTXmqDIHt/cSErpC4wTCWG0zF0X6Ibs22r
	 WF3q+vPwqlWQ94F0WS9pSmEV80/uZjBtx1j9VHtv9kQoCKsqdNEC57of/0hREuBMq7dZB
	 leGBLq7FiF/pOkqknPoMOdGRLjuZx+xCmKT9C1e+yNQATg1dKsMe2NlPnraDPe8SThPOg
	 5sFCQ14H20pvIJbG146GDo5lW6KbdLzIVzGKRZv2UZv9kYQ2vxKKNZYcqDuv26/FWRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=UkCgbZIQ;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDDF3606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 01:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDDF3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=UkCgbZIQ
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BD1QA3k81892131, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797125170; bh=oODmFykNZqRe/1ZWdvFzhoTO4hsjHcjVJfnm739dNXs=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=UkCgbZIQXfcpwtn9oaSDO2OEZ39IJLe/fk5kjcriW5HR+6McMEjyN6hdPZQJIaBDh
	 stEdKJDk2sJUB0c5SLWLPAYZVXuV+Ia91G++YtOXb00bt9sf9BIASiMQ+A5RtxkO2P
	 d36Ra/xWyLVTj9jaDWMtamgFQ0NoXK8CsBIqSmx16yybHx4oYvMGujO1X+fxayUpEK
	 sGqiRuekazZYBsKXBv6UYm94mJIz5ODhmWbpy1QrQXdOWqxT2/I/jcfw4cDdmu/VMO
	 ct9ow63QaMD2vZm8zC+Vd7w80SiUqI1fdpGMlLzQ1bYJGBNSz6QMYuYESu+R79lpIv
	 LxaJTWqFA4Weg==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BD1QA3k81892131
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 13 Dec 2026 09:26:10 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 09:26:10 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Sun, 13 Dec 2026 09:26:10 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Victor Lis Bronzo <victorlisbronzo1@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-net] wifi: rtw89: pci: disable D3cold on ASUS Vivobook
 S 14 S3407CA
Thread-Topic: [PATCH rtw-net] wifi: rtw89: pci: disable D3cold on ASUS
 Vivobook S 14 S3407CA
Thread-Index: AQHdiZY96YeqnZ8L9k+RzN43rSfRnbdaLpjQ
Date: Sun, 13 Dec 2026 01:26:10 +0000
Message-ID: <3eccc4c00d11437885aa302ccf99453a@realtek.com>
References: <20261211173640.9043-1-victorlisbronzo1@gmail.com>
In-Reply-To: <20261211173640.9043-1-victorlisbronzo1@gmail.com>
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

Victor Lis Bronzo <victorlisbronzo1@gmail.com> wrote:
> With D3cold, RTL8852BE fails to resume from s2idle on ASUS Vivobook S 14
> S3407CA:
>=20
>   rtw89_8852be 0000:01:00.0: not ready 65535ms after resume; giving up
>   rtw89_8852be 0000:01:00.0: failed to write DBI register, addr=3D0xB48
>   rtw89_8852be 0000:01:00.0: failed to write DBI register, addr=3D0xB48
>   rtw89_8852be 0000:01:00.0: failed to read PCI cap, ret=3D134
>   rtw89_8852be 0000:01:00.0: xtal si not ready(W): offset=3D90 val=3D10 m=
ask=3D10
>   rtw89_8852be 0000:01:00.0: mac preinit fail, ret: -110
>=20
> Wi-Fi then stays down until a reboot. With d3cold_allowed set to 0 on
> the device and its root port, it resumes normally. Add an entry to
> disable D3cold.
>=20
> Signed-off-by: Victor Lis Bronzo <victorlisbronzo1@gmail.com>

Acked-by: Ping-Ke Shih <pkshih@realtek.com>


