Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.39.219.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797788222;
	b=UB7qOuTdIzvXW3CKsWAFjgv8QA67q5m1muU5HYmn8lE6JtECbqVKJon2ZDh16pENrm4Y
	 WiBi8vte/hwsRjWkR+qdcUQWXAyUk/AvALmHoU7O8ndY8+9OVE3Wu1QD6kaT0LQzekavZ
	 c8HMb7NpFjcRexbJYhQQK+7gGLWcpJb+qXdMFcul16UTYj7dYr6ryvYvzcdYzUgsHwII3
	 93M9DyhNAaLxGR0bODd8ErWDFIuLbC15hnqhSZeaBYWY5l9I+IW67Oh/T4RBSlfNfxGRA
	 S00CCxDjTgO3i+PLDVry46I1vY07Iet1N95qn5p9VyBqcaFXaqezV6qM7LfnBwa3oCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797788222;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=MT0EqPuQx8L5y6QJDn68H15SyeQ8EPhKGUxNz5tV0+k=;
	b=kgFmOwVsjco32cda1c1n0q+8NHwCWVL1ejiyf/3TmNfCaEjldBDLgGhfAfd2JRXqkKcZ
	 /5s02Nbz3r2Z5dIEoPUHUhV1lmKdVz7AIYOft8SR5lrV5OmeW7+ViRH6Icx9eWQD4mYOw
	 scwketuqCXJApEjswNFSMiXPGY74VjTg5JyAubM9jFLVW6T1UoQkqOH98EfKrnUrx4ukK
	 beYoHkZpT8TdxMubsIY2WTM1aJDn9UmLojcXzLKsFr5F4S/Ei8yrQbpIuyhn5XclA0HKa
	 Aj+luXPxNEf5SOI2QGA69WbdWoIvIeR8bwRqmlmXVR6e5+sbsDdOubLQFAywqcNUxMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kaechele.ca;
	spf=pass smtp.mailfrom=kaechele.ca;
	dkim=pass header.d=kaechele.ca header.i=@kaechele.ca header.a=rsa-sha256 header.s=201907 header.b="kYa6/PGV";
	arc=none smtp.remote-ip=54.39.219.105
Received: from mail.kaechele.ca (mail.kaechele.ca [54.39.219.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BAE9606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 17:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BAE9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kaechele.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaechele.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=kaechele.ca header.i=@kaechele.ca header.a=rsa-sha256 header.s=201907 header.b=kYa6/PGV
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 005333BEC7F;
	Sun, 20 Dec 2026 12:36:50 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kaechele.ca; s=201907;
	t=1797788213; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=MT0EqPuQx8L5y6QJDn68H15SyeQ8EPhKGUxNz5tV0+k=;
	b=kYa6/PGV43EE2kI56LUXxi66AMOKtMA+2MPX4fQhcDnb8VXoKX+ij1oPN+tM/VLayTh01n
	yaokMPUPKPOCW2b5HndmBwxBGGJgxposo3XCYFx6p62Rgbm242qstBnbf61Vql2srjTPRJ
	srRKiLcX2QT7EAJ9nkNmsUBXeU0QZVQ=
Message-ID: <5e1d8b8c-1bd2-441c-b0dd-79756404c620@kaechele.ca>
Date: Sun, 20 Dec 2026 12:36:47 -0500
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next v2 1/5] wifi: ath10k: complete key installation
 on WMI event
To: Tomas Paukrt <tomaspaukrt@email.cz>, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
 loic.poulain@oss.qualcomm.com, a.bondar@8devices.com, david@ixit.cz
References: <20261215204826.32040-1-tomaspaukrt@email.cz>
 <20261215204826.32040-2-tomaspaukrt@email.cz>
Content-Language: en-US
From: Felix Kaechele <felix@kaechele.ca>
In-Reply-To: <20261215204826.32040-2-tomaspaukrt@email.cz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 2026-12-15 15:48, Tomas Paukrt wrote:

> QCA9379-3 (SDIO) shows the same issue on group rekeying.
Tested-on: QCA9379-3 hw1.0 SDIO WLAN.NPL.1.6-00163-QCANPLSWPZ-1
Tested-by: Felix Kaechele <felix@kaechele.ca>

Regards,
Felix
