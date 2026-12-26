Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798321548;
	b=M3hDoebfcEavqB61vcS2UsBh1rMY9WAy6UgKZPspuNPwzyh3HPBSV8OqddmEmtj8bzLX
	 qxvA9vqW11aFekGC5nlNVPvmGytDozdlSgVG8dheMcwy0D0TG+kc/E44YW8aiZUu3MU6C
	 en4Lw7Ch/ZPg0ztmaV2mtR43GDeESTgChn12VpJJqyvP6xONo8BewdUK4YvPlRsVMARq7
	 Wf4VYjdgSlRaly7w0YawXTHTqVBfhP8byJpz85Jgn72ySWctrKtpRMLtjz0I4kuNwqE2G
	 95kCgIDBb8/9i1OiIsWWmklnsx9vkvr8QUCV24YcJN18VcDldHS8KPidbzwON/OrdsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798321548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=gtTHy6gz42PllQelfRr6CcRpk+rd6OAl/EXLLpb1RcA=;
	b=puYo7XsAimasGhx8ynTQRAtj54fmTS5F5tQZ60szdBpZwzKwD2m0Rmj4XHHgU4uxeBBQ
	 Std7IIOpvmFL3hfZeug9EVtauyhUAPxpefMafbwEOlpA57R5wSB6f8Q6ccgm50w8aUi7O
	 HfVchfan7QyMxOU51hUUUnxX/MO6/WlyDK2cg/9IKqNoLpw7wlZ+iC31AQ9Mb976c8HPk
	 xyPbeWHdXY+LhRFY4zZhPX0sF8/0j62/8fix4vCDfqfqRk9mBl9yt2RXT59qHYfHdB7n2
	 4+0D6pl9A2xEWg0UJ+CW0eVHJdjRwG11i5PRoOXwRUFBsSR8v3YqR5KP3uC4DA7XRuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SD635JRS;
	arc=none smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A6E5606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 21:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A6E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SD635JRS
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7db2037c561so2084823137.0
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 13:45:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798321546; x=1798926346; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gtTHy6gz42PllQelfRr6CcRpk+rd6OAl/EXLLpb1RcA=;
        b=SD635JRS5yvSkxjWGGNEPOfz9Y4u3bDepZhE4fH9gBog8SL0kZyczRrbcENPC/80Pg
         qmGi5f1TarKrqLew7G3KLmPAzK1FbY+RbqkzE9HpcfBF7+i6wYBIi1UWLdIDW0tlG4JG
         U6Q4SJqh1fmoRZNG2xmjMMKcijYrBWjwCUdDT9H7SFb49q7cSUWBPEkLJEa6GuREyWBF
         qyy1GV7dRTYQZURyo/3yNRiyD14CInNx2W0P7DVQhNpf9lSIKiJQpgOatZQ/iMrezX05
         DoKgvBG9hvYd+rLbVhpCbkBLeAxUjw+NiULLkmnn4ygGAeb1kQaBNGhbU1aUYhK25ady
         OUEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798321546; x=1798926346;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gtTHy6gz42PllQelfRr6CcRpk+rd6OAl/EXLLpb1RcA=;
        b=i3VVOdJ8Aa7KHR8XFEENTc79hQQgD5u/q4jYjpm8Nag/Fh8Dhkm9YhkjSfO5KZw+Jx
         byx91yDoczch6GAllFK55Jal1V//LEs6KGK17WQTvAtVISEZJHI94XqtRl2DmhGoQNOF
         cthtb1ybhD4lv5CQ/4MdYGtyT1aVBaJoHWsFhIQO32fICBB4I20XZvstMFUwlJdMcuh6
         A6KGVAsvPzdfHGCg2/AmIHRlJILyb0ZMFnS9OWMhzbm33aDGVlV9I6+tijOLajtFlWOR
         1SJ6aQIdrhlLiq31WIluzI2oLYIctj6j8g2KaHrVLpk5f+38CZNqIz/k+AQdX6KBbzaN
         EqmQ==
X-Forwarded-Encrypted: i=1; AL+hErHvCJybBa0vtNuzJkw2UCA8hkNyR3niozlyaj5c+hAOIUMmk4Sh8nnRH6LeTKSrjzL9/2i13MHR2p66xX1Zlw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHGZ2FuU2IEVdpezQH6UPfEwos1BV42iXfKUehagtdoU4V11ygG
	a58fIQ7ALt62Xe8LxWFdbZmHkJdaQLzZXOwHyYcrndDpRTh1WwhnGEYb
X-Gm-Gg: AZFdTZe0D7XyEwbH/TshcM7XCKEVspySzj5VRlJkBdGEzrfP0b90rkgCdeCQnwsW/na
	r5EH426v4CP9UNApfAcYCnr28GXgRKH0jWwYXZ1c1UxgLhndZaxF/3EHoRCy5KcPOOqrrLaMPRP
	5e9tVBuAvPmwk7NTuodwet6i2ZM5MWd5MKNJ8UhLQc6+kaymBB5LjWzE+5nrKFpWpixrprnbLYx
	1m4ZLQEaldAJf1+LKJqVMA4hmiriA+c9GjA0tVK0R8KxCMCIYvscamHdSiUmC2CZJKKuR0bfXWw
	xEcFsHFkOOoCHF/Ece6OGNlNIGV+lsPOLHn19s+kDVUaQhwpoAcQTQGkmv6os3RqOconQbA4g5j
	fNmG9JOKd4UCEMTl+8F0rB3Q07Lht4xtfWCDqq/xcCqvzgq6mOf+NNu4ETpRY5SAtbY0kLm1FED
	SK85TLmg95xRiwop+P2QLXL3lWhm1GihWsksSHeGHGyjjImSpMzrIQRTyejfh+eYbtqekrkxmYs
	kGlbCm4agN07ickizzqVbXRgTUVJJ1L8ftzfDP2jG6hAVYSwwyKt46hk2adyvhZfPbsJFF02rjn
	6fCq0q7bwjxBp8ElxgAjaKgq2NxSbGxxbm8PLxeCu5ujOyRoAqHX3Z/w+Q4FuZ6aiaCCVxzWgX9
	1o/+wqIGxJ/5ahn9yphoUBy3RTg4=
X-Received: by 2002:a05:6102:41a5:b0:7cc:1b19:9258 with SMTP id ada2fe7eead31-7ddbfe51a1dmr4873389137.3.1798321546446;
        Sat, 26 Dec 2026 13:45:46 -0800 (PST)
Received: from [127.0.1.1] (p200300c8273c0500cf4bd438186579b1.dip0.t-ipconnect.de. [2003:c8:273c:500:cf4b:d438:1865:79b1])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a35922b86asm6024750241.5.2026.12.26.13.45.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:45:45 -0800 (PST)
From: Alex Novak <alx.linux.dev@gmail.com>
To: Luka Gejak <luka.gejak@linux.dev>
Cc: pkshih@realtek.com, linux-wireless@vger.kernel.org,
 rtl8821cerfe2@gmail.com, christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v6 06/13] wifi: rtw88: sdio: implement
 flush_queues HCI callback
Date: Sat, 26 Dec 2026 21:45:43 -0000
Message-ID: <179832154398.244654.5773903306558790191@gmail.com>
In-Reply-To: <179813306907.177327.6678896391992604290@linux.dev>
References: <010001a298d089f8-1043d9fb-cc0c-4ec7-9d27-aee0cc8631cb-000000@email.amazonses.com>
 <010001a298d11909-3a7f11cf-a129-4d9e-b907-ff3e3decd788-000000@email.amazonses.com>
 <179813306907.177327.6678896391992604290@linux.dev>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Luka,

(Resending from my new address alx.linux.dev@gmail.com because
agentmail.to is currently blocked by Spamhaus DBL on vger.kernel.org.)

Thanks for the review. Both points are addressed in v7:

1. When draining (drop == false), rtw_sdio_flush_queues() now always
   waits for flush_delayed_work() before checking whether the selected
   queues are empty, closing the race with an already-dequeued frame.

2. The drop path is factored into rtw_sdio_drop_tx_queues(). When the
   100 ms retry deadline expires (noting that an active worker pass
   such as the 8723bs OQT poll can run longer), rtw_sdio_flush_queues()
   warns, cancels the worker, and drops the remaining frames on the
   selected queues so nothing can be sent across a channel or key
   change.

Sending v7 shortly from this address.

Best regards,
Alex Novak
