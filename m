Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762537;
	b=ViIk1rePqXh5Jajb0mcuP2iqTcpJ5nkwVKvwtCKoadIJmFlsRQNhSq3u/pWUphjQd7LB
	 KCkKo017ohAnYPeLObkcgp7foU6jpd+sBjb7cS9CyZkp01j7wmsZcvA6ALkrKhkSybaf5
	 65Y6xQWWrgpbqS0aLGfrCbm232YMBxeerQqIBoUDHjcvRmkHkzrTuGTgNWv+OJ8mEBc8g
	 ND0T4xA3QldEPS1LM/LcNdNcZ+gC5L8lbVJSZukFsiVbbHfVuf1MW9+EPNhVImWGUzshj
	 vcxVWmrOSHJYK5Zw8NDFszyEuVPLviefCRrVCJqK95qaMKhRCSJ76XdrffOUnwom7Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762537;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 List-Unsubscribe:From:To:Cc:Subject:Message-ID:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=zdh2PcndtDRMDXxC+AJXl7pxgMS7S2vorOJtknghSh4=;
	b=4JuyjuL3si6x7/j2MKW9Jo17py3cc1nc+yuYJImxM8D5sKOnuYWE2U5BX3h4d2TZ/4HH
	 zJfwe4LAB8CSxmmsRZ2u/3f+tAGXRDee82/0ocrvIb5l7NCm5sA5W76S58c/rAfBSd/HU
	 gR2a5Q4R7yVdeuqGgmKglRcVLe/Mk4QvaOsxBUi0u0vIuUqXkIoGGMjx+K4R+NRke78Qe
	 Rt0oXW+srCAAWmvNDWLvtratPhXHM0EXuZZiLEwzfBpdoXq+N8NE8AgkoP0Bl8dK3+XAA
	 H/a+GYV2m9pC1H8bhrBYJiBvfBm3x5MY5L04E45ZExMyV298tbR7HCdc4Jgn3tQaC+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=cF8Pxt2X;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=lAtvs1VH;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35822606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 10:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35822606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=cF8Pxt2X;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=lAtvs1VH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797762536;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=zdh2PcndtDRMDXxC+AJXl7pxgMS7S2vorOJtknghSh4=;
	b=cF8Pxt2XZbKzE0ncSDg4tHi6vHKLcT0SXhSBdWxL2s7yRggdGpH+ceaXyd9V7zx3
	0wmZkAliKk0zdBHGeawVsaIGlp3H3s5r1Uc/KxkDYaNuqMhnzKJTXcDqs9kvT4Pn0yI
	Jf9tmcQW+AXwxQziw+rIHMqx0/jbEuKl2DM+YZMlYQTSmNDmfXj1HMKso3eW64aqTe4
	axcgp0wczDMCUO8A8DRDA7OQWASdHgUUXXPZwrInASGlcEwQpKOYAw2+LqgChkeZ+Wv
	OnBDi6N1Zdm7dRxxUIpjO6vUuqgVLCDTu/oNabXvWKRWQH185XCkCQP7oz9Soo4lDH1
	wJV9p9hMQw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797762536;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=zdh2PcndtDRMDXxC+AJXl7pxgMS7S2vorOJtknghSh4=;
	b=lAtvs1VHchU/Aeaep3kCKmDyMx+FA6iouH//Su9Lw45pjUoh992gZUK6Q9CQZmXG
	fY2Jr59XcK8WKE+8kjErFZ/3LPjLSe0IjreNAHKIMWze1xYA1piBPoQbRLq9VyrvYQl
	XWOtW8G1ka+RS8inIZB9fg/PBVvEDZcxaiZA81MM=
In-Reply-To: <358a42557305434d94b73c4a638f825f@realtek.com>
References:
 <010001a27b7b3efd-ec8d8a59-2e97-421f-818d-91cb225ccf26-000000@email.amazonses.com>
 <010001a27b7c1088-78780386-4b98-431b-8b7d-b7c963e732a4-000000@email.amazonses.com>
 <179754199626.144350.12053763864537735102@linux.dev>
 <010001a28f1bb96d-29af33f4-175a-4049-8ce6-363509a2da89-000000@email.amazonses.com>
 <358a42557305434d94b73c4a638f825f@realtek.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: luka.gejak@linux.dev, linux-wireless@vger.kernel.org, 
	rtl8821cerfe2@gmail.com, christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v4 09/11] wifi: rtw88: add 8189e register
 tables
Message-ID: <010001a292ff5319-f52a15b3-77c4-4eb5-aeba-83aa79ded1bf-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Sun, 20 Dec 2026 10:28:56 +0000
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
X-SES-Outgoing: 2026.12.20-24.110.104.197

Hi Ping-Ke,

Thanks for confirming! I will keep "GPL-2.0 OR BSD-3-Clause" in v5
and document the source files and your confirmation in the 09/11 commit
message. Sending v5 shortly.

Best regards,
Alex Novak
