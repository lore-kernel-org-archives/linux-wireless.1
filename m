Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654594;
	b=KK/tpPGSdK5l7GkgKaEF5uOMfFML+feCKgFoDI0WHYZdDlgirz2ThYHDM4rJEO+UBXyi
	 TTNh8fhJJf4bIlB8xqmYWGEddyFLLTne313AKjICh0Q4Go7i/ifY5n6pqP8KD6YZqz4vH
	 HygGbgx91Qh5BxxQkEEYcdYQ1v/2dIVFN40/G1R7cAmd5Pda9keZPrve7FrYZc7gQYcKh
	 ZSlF/XCCNp/9wCko0D7ytpMAGMyukLUYacQi564WXHsSv2HGkfXHaq1CIkQoFtH6eAuE0
	 4lWdO8HOTeZrb5ynIl4G+lIlYM8uz3EfeXo64oYTgg0iBLcF50DRp0K0H/lrAFFQCpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654594;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hQLciqCxtd9hBhbgR2W0tYfSy9Y9pQFoDD9yX89/ZX8=;
	b=xXTCyqtWEY4tFc2MsoQnpP1dWPWqxrMcxt8cERFnLFwnoxf42ywC468J2rshK/Vw0C1Z
	 Gsmpzn8wJN4tmagxzj0uQpLiCNYs1rcDe6JldXbQYHe3rGbGLvAHpVYnyc3rkljaiF2h4
	 rt0DDhASw5C8mHRq1gEY31yUb5nQBR/5AiTzog+b2mB6hBysq+MRHGgusUxpFUEWkogpC
	 vPVpbREHcNnNsVNSnzRZyyxqwQogYJCSVhFD7E0n9/z0FB39p4vCDt8x7Yzn5Bnxyy0Zq
	 rviaGZcofBGpLnEEwTx/oRcu9N/qtVmxQPHa9vFWxbpEg0mumHsnc2A3ZnxpFnHUE7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FXAb0G58;
	arc=none smtp.remote-ip=95.215.58.206
Received: from out-206.mta1.migadu.com (out-206.mta1.migadu.com [95.215.58.206])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B92E606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 18:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B92E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FXAb0G58
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sQYrjJ/gitM9WT9Faq6DOYih+Lmzfxv/CCdzXrezaw0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798654591; v=1; x=1799259391;
 b=FXAb0G58SMw7Hyh2GZKDuTnf7fzJN7J81Dv4BzYGdYsX5avmtEK/jkb8mQoZ/sfuzqXheejZ
 45yToUlJOUt4XZl0F/cF2qC4aRT3GyzJY8WbRuzTZnDM4yFcMuRZ0q95IAYUn8519FfKBPsHkFG
 aVBP5pi9cbkoksxeCoMzJaSc=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ad51a2abc4fe82ed;
	Wed, 30 Dec 2026 18:16:31 +0000
X-Mizu-Trace-ID: ad51a2abc4fe82ed
X-Migadu-Flow: FLOW_OUT
Date: Wed, 30 Dec 2026 19:16:25 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: Bitterblue Smith <rtl8821cerfe2@gmail.com>, linux-wireless@vger.kernel.org
CC: Ping-Ke Shih <pkshih@realtek.com>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_rtw-next=5D_wifi=3A_rtw88=3A_pci=3A_D?=
 =?US-ASCII?Q?isable_ASPM_for_ASUS_VivoBook_15_X540UAR?=
In-Reply-To: <843c169b-bdb8-4a99-9946-a4f24b7a11f6@gmail.com>
References: <d832464c-e80a-4b68-9f41-fb60242c7a93@gmail.com> <3C47948C-8AE4-4E9A-8921-98C89303289F@linux.dev> <843c169b-bdb8-4a99-9946-a4f24b7a11f6@gmail.com>
Message-ID: <5C513DDE-041C-4E07-9FDC-6D3F2B9E2D56@linux.dev>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On December 30, 2026 6:28:14 PM GMT+01:00, Bitterblue Smith
<rtl8821cerfe2@gmail.com> wrote:
>On 30/12/2026 12:17, Luka Gejak wrote:
>> Hi Bitterblue,
>> 
>> On December 29, 2026 10:11:19 PM GMT+01:00, Bitterblue Smith
>> <rtl8821cerfe2@gmail.com> wrote:
>>> A user reports errors which go away when ASPM is disabled:
>>>
>>> [ 14.489284] rtw88_8821ce 0000:02:00.0: PCIe Bus Error:
>>> severity=Correctable
>>> [ 14.489286] rtw88_8821ce 0000:02:00.0: device [10ec:c821] error
>>> status/mask=00000001/0000c000
>>> [ 14.489290] rtw88_8821ce 0000:02:00.0: [ 0] RxErr | Receiver |
>Physical
>>> Layer
>>>
>>> and
>>>
>>> [   59.194117] firmware failed to ack driver for leaving Deep Power
>mode
>>> ...
>>> [   59.195208] rtw88_8821ce 0000:02:00.0: failed to read ASPM, ret=-5
>>> [   59.198396] rtw88_8821ce 0000:02:00.0: failed to send h2c command
>>> [   59.306182] rtw88_8821ce 0000:02:00.0: firmware failed to leave lps
>>> state
>>> [   59.309405] rtw88_8821ce 0000:02:00.0: failed to send h2c command
>>> [   59.912060] rtw88_8821ce 0000:02:00.0: failed to send h2c command
>>> [   59.915265] rtw88_8821ce 0000:02:00.0: failed to send h2c command
>>> [   59.918461] rtw88_8821ce 0000:02:00.0: failed to send h2c command
>>>
>>> Add a quirk to disable ASPM for this laptop.
>>>
>>> Link: https://github.com/lwfinger/rtw88/issues/471
>> 
>> On top of what Ping-Ke said, should this be Closes, as it is a bug
>report
>> with a patch addressing it?
>
>Sorry, I don't know.
>

I'm fine with either. Closes: just sounds more logical to me, but it isn't
a big deal.

>> 
>>> Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
>>> ---
>> 
>> Either way, quirk looks good to me,
>> 
>> Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
>> 

Ping-Ke, please carry my Reviewed-by in v2.

Best regards,
Luka Gejak
