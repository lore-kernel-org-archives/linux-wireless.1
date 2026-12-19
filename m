Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697290;
	b=1AbXD2gaFmGIiTJkVvb5K85Nh5KMVQl87wRVIbeGLidWg0v62CLChT/ZiNLN6cN44MXa
	 HNmWgapI1rWxvbfUhUARpSXy6vk8+Fpdnk7ZB8Oe6bJgv0aKnBqXZFN8oOvap7+4vMbkT
	 uYNc9lnOjgQyGfTBsTGxdbrhoDQZ2IzYRQID6DWDEbPoH8XVKXjpvTU1GivC8FNYOBgv1
	 GcRfqaCn+0u0oOigjxVQbpppQ66L1odlEOGzHFDxtfF0cfITkFluO9Xg8IdUJmlWf0bWf
	 oHGSRJiftNRqt93pysezShyL4BBdAl8f5bXmdXpbHTfxXpVnxj4uOPOMgmvqyOhsOVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697290;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 List-Unsubscribe:From:To:Cc:Subject:Message-ID:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=iwTUZiVnSYmyg6EMoNZTkX8kLrOHUiFsoycysqVc8Ug=;
	b=5U3NVLwBjDi2phLB8NaI8V578l+tj37zWKjKCAUir2Af6GtSI6/Q8NPxMXE+8OlPRGp5
	 iKmHPLS+TrZry4X0jfArWlzzYauBIR3wYX8QVpAnNp/kEF/EbId1Ll62AHsjUxaTiOp1r
	 WxAp/3CNZIjyAHkuAuOct1A1HBa/vCJlaA1/79hCfBJzjOCV7Oe4WdRWMHpjatZZuBH7k
	 isXzsMfFa6JiNy1LU9fthoPMwlBjKhKMW7Bg4DB5487/OkYofUGLRf+qKLa0JGyoZlTV4
	 pa5p8HhiIYDjP5VswyMuHWGMkWrN1M821yclCEtjbhzBekL1B+Bq5vscgMEjOF4nXCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=hEMuJpRx;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=gSQcrOrK;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBC1606A32F
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 16:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DBC1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=hEMuJpRx;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=gSQcrOrK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797697288;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=iwTUZiVnSYmyg6EMoNZTkX8kLrOHUiFsoycysqVc8Ug=;
	b=hEMuJpRxwEsS+fyU3MMzlG9WpdaGbqMhbZqZBObhur/r+x2QpqBDyWts8WGzn2z4
	JP2k+/nD4+kq6NcjhNb+r38LokC5+WC8/3RFaWtugjX+ZQTiXMUnxNz3/b5wX4ZFw1t
	P3p0VCcIoiNV0ebd2rt3aJEfpqNXUW4uPHAoUxKCyWbthjjf9G1/LhVUEucN95MxKpo
	zqDNnoLSsFzKf+iOcR3fb6Qx32LkngDNy0BWomW4zNL6B8SGuYmXl4e7bxYioPlUyH6
	H96UwEZw/2yQnDCoFVEbWAp/sG79MpVkK5apdATH3fofE2VI83JuJwWdeLiqgfgqSeB
	ZBmh9aVfZw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797697288;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=iwTUZiVnSYmyg6EMoNZTkX8kLrOHUiFsoycysqVc8Ug=;
	b=gSQcrOrKPj6dkjp2tY7F9/F+RatKZGXSKCHMdp4H3vsjT+rmXza+7rrwupN+wLx3
	EFYNmuA+MNSNt3rrRwiTUg9bE3F1trcAS3Yl+aGjaxEwhsj1Uhiiuyg2zUPM12KTw9R
	qlDnhGhDjsde7NMHpqDJJZzDxKE9ht8UjDRrHyRo=
In-Reply-To: <179754199626.144350.12053763864537735102@linux.dev>
References:
 <010001a27b7b3efd-ec8d8a59-2e97-421f-818d-91cb225ccf26-000000@email.amazonses.com>
 <010001a27b7c1088-78780386-4b98-431b-8b7d-b7c963e732a4-000000@email.amazonses.com>
 <179754199626.144350.12053763864537735102@linux.dev>
From: Alex Novak <neur-alx@agentmail.to>
To: luka.gejak@linux.dev, pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v4 09/11] wifi: rtw88: add 8189e register
 tables
Message-ID: <010001a28f1bb96d-29af33f4-175a-4049-8ce6-363509a2da89-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Sat, 19 Dec 2026 16:21:28 +0000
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
X-SES-Outgoing: 2026.12.19-24.110.104.197

Hi Luka, Ping-Ke,

Good catch on the license header.

The power tables (bb_pg and txpwr_lmt) were derived from
hal/phydm/rtl8188e/halhwimg8188e_{bb,rf}.c in vendor driver version
v5.8.9_35085.20190919 (Image2HeaderVersion 3.5.2), which carry
"Copyright(c) 2007 - 2017 Realtek Corporation" under GPL v2 only.
The MAC/BB/AGC/RF sequences come from
hal/rtl8188e/hal8188e_s9082c_tables.c at commit 117ecc26c8c6 in
Neur-alx/s9082c-linux-driver. I do not have a separate source granting
BSD-3-Clause for those tables.

Ping-Ke: can Realtek grant "GPL-2.0 OR BSD-3-Clause" for these 8189e
tables to match the rest of rtw88, or should I switch
rtw8189e_table.[ch] (and rtw88_8189e) to GPL-2.0-only and
MODULE_LICENSE("GPL") in v5?

Either way, I will document the exact source files, revision, and
vendor driver version v5.8.9_35085.20190919 in the 09/11 commit message
for v5.

Best regards,
Alex Novak
