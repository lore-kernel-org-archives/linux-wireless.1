Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798819582;
	b=x5/fdq3HGspyMNSCqZu39Ld6BsCFOJco+ZyP46hSI0qxsYuLppfEo3l0T1XJGG0RMI9D
	 gy7GLdgppBxjMC4w+vstKWOAL9ynVa1yzB55/hS0QOsOSgr5xveuG3jWH4MGCiAz2Hxvr
	 bTEaMjZ1S9wR25/q5CqS+UI2zjw5LiXeZQMVVCXAUKkkryLggZqOacSLvTzi176lhNhQZ
	 5isMFoF4ba4Zj0nfFmEMKKZGiGAM2EWg4wmgwi81sqWaXnL2Z/+gOWUDXarUnVP1gQ5Mn
	 Gx+VKlehQTDbZDBd7Of9uG/Dckh0BeMbgGlZSoD8KLygkq+lNWzQ7Aa9YV0kIFs005Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798819582;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gwAWXGT5pTeUdF5yjZO9QmCRgsnSl7YqcwMjg97Aimg=;
	b=3JNUKEoRZjUnGE/cvwVWGmrZdBCErUPHNwjK/kAEpCCwXNF+cRhwhPIguw+X3q3+9gzW
	 QIZTFnCx8ceQ6vds8wleOssNy/YhM08MNXc81BJAF8N1QFv+BNk9SoPGz8JMJOPCOyl4z
	 7JSIjEAnlp44wgwQyRSay9Q1INGwmjz2zyIiJUywwK8r4oXZaMLyPNkIhD+Vh+3iCUgUK
	 +73z/z0MPjg3alPp40GrWjxmt3gD0HDM4HPO1gMCqfdUpcRI5H6sQ9iPt089Div5nnRX8
	 ju5GkdQFkCmnDHDPhXkBk4rOJgOKrisvUUR9NPnybO2mxu9TqvemllVnSW1H6ZARcJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=justthetip.ca;
	spf=pass smtp.mailfrom=justthetip.ca;
	dkim=pass header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=IMbDy6Y3;
	arc=none smtp.remote-ip=91.218.175.131
Received: from out-131.mta0.migadu.com (out-131.mta0.migadu.com [91.218.175.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13585606A31F
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 16:06:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13585606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=IMbDy6Y3
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gwAWXGT5pTeUdF5yjZO9QmCRgsnSl7YqcwMjg97Aimg=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798819579; v=1; x=1799424379;
 b=IMbDy6Y3JOgi0jZqOn6jAdGipV+jzBbRMZreRWPZaYo14LkVawIgcQKoseEGDhJjaBo4VTu5
 l/cjZSvLqWuNKRYzgODbEyCwvqSP/ru0clTI1pQ9zyIBC6S3Y6meyiWHAYRrrIGEOlh4cyeKe1Y
 OCfjzSgkWNIc5pcEyMNPM2oOOUXRUC1UPhcC6FGE0JHuTjwrlZR6VnW3Ra4biZZOmUsKknrWznM
 X3ptDioN9pa+p8iEOFzuVYs29mnhXhHt6sIXaRG9lw5Qe1lS0l/gl/lDBtK+c9iadMrWarMRs9K
 +4K1/aj+D5twDumTc6b3fz9W7kCx9IOfFb0bM9a6Ugt2w==
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f62c22a6b06f4473;
	Fri, 01 Jan 2027 16:06:18 +0000
X-Mizu-Trace-ID: f62c22a6b06f4473
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: 18612298931@163.com,
	moosager90@gmail.com
Cc: linux-wireless@vger.kernel.org,
	nbd@nbd.name
Subject: Re: mt7921e: failure to reset causes network drop
Date: Fri,  1 Jan 2027 09:06:11 -0700
Message-ID: <20270101160611.9285-1-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <ace63142-2780-4300-9ce7-8092c8227855@163.com>
References: <anG46qbvCqCHGF-f@fedora.fritz.box> <20260910055018.29328-1-lucid_duck@justthetip.ca> <aqVwl7fe5zHVYXT9@fedora.fritz.box> <20260914212726.15728-1-lucid_duck@justthetip.ca> <ace63142-2780-4300-9ce7-8092c8227855@163.com>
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

On Fri, 1 Jan 2027, Alex wrote:
> I'm not sure whether I've collected everything correctly or whether the
> output is useful.

Hi Alex,

You did it perfectly, and it's useful. Thank you!

Every reading is 4, so the card is answering but never hands over to the
driver. My MT7922 did the same once. It took a few tries, but power
cycling brought it back.

Have you tried cutting the power completely? A reboot or normal shutdown
can leave the card powered. Shut down, unplug it (battery out too, if it's
a laptop and you can), wait a few minutes and start it again. That was the
only thing that worked for someone with an MT7922 earlier this week:

https://lore.kernel.org/linux-wireless/096c2d4a-f3db-47d8-a25a-f1681f1fd1df@gmail.com/

If it's still stuck after that, has this card ever worked, in Linux or
Windows?

Devin
