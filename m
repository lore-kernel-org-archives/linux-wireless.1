Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797544954;
	b=0cy/GuF8dk7QoFjKs8ImWhN3BxMFOj44cgFUenyZL+/bH8lH4GH653vKY9fqURF5UvHY
	 fhmX4iMbqARShYjd/cpZg23IHe4EQaoknRz4huhxnxS3+M9ui/+aw1q8vMFlzZRlvfh0i
	 nwuNVOZSpaMyZoydmeNhoePzRg0RyPWrZjqoTdJZq85wgepOGCJ7Iv4944dKzvunT9a3t
	 H1uNFSAAI4hIg8eRY+j9yaO5LxeNQmCNaA+8HiDbxxwP3s28GgfTbZQJeKzLialnrSKSs
	 EnmGoTx64YnlXTOG+KJGnmjukNr1VPKy56cFIIOJB5ukv9jwWyHfJ/1hK9RKFD4RcBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J8402+cRuPIMGmoE/E4mfzd09ij7O3m717yrazH6Sy4=;
	b=WbffrO16b+MeLAjwT5fpzMyeBkE2whrFgpqMjcdJ3KjyhCwL1rjO/bsBc2sW+dPqcnQj
	 qrcnJIPTr4m6A6gEVv1PSWN+/2dt5P68ReazZdlgz+gwwdJbrTtbykXaW816VY+uLT3lE
	 6Dbh5X4xlE9meWTidFQwXyJOKoiE+0Yfg5xdoUytyi7VeS+g7S4OqJtNS9Q6PDMEXhJYG
	 8lrrcHF6W1K9rbKxLKpMu0dD/i095D0iD/QnZ9skk/QKDl8RnDJ4E8axL7ys+EKQpKW2/
	 RpXXzgLC5LTuSWfgI3HRTgQvfo5y3Y5Hd/kh/0bYI/5A/BZohGwAcORWTS52zMa6K7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g34c3rtU;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC83606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 22:02:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EC83606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g34c3rtU
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-560203069c7so15130871cf.1
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 14:02:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797544953; x=1798149753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J8402+cRuPIMGmoE/E4mfzd09ij7O3m717yrazH6Sy4=;
        b=g34c3rtUE/ZZ1MCX6OT3Zmfw3v0BYt9gICB7JvaCbEcJFlM7qGtw/z5hWFfNdcCnEj
         bpwKJfCEhuqH+TDxsP3ot7khvsLzJWybHanQ/H96l7ggpO1NeQ+fb+zOisWAu7xkg1V8
         QAKbannnx7G6o6qF2GwIc7St4RAu72UJW3OzIiAeoLAR32nDBvozz/vwisoTropjqCDO
         OhQgqBTp9P2vosdLIRHJVnP+nAQfYSxEiGKt9qKTbjg5htY8jPv7l7AgybCysRYX/HKD
         BUwKijHw7bUgSqnu/get9aILNzgwx/Bw0o97AxcOUmKWS9qJZHSVXxuwkjb9ccVbsJWD
         zEUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797544953; x=1798149753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J8402+cRuPIMGmoE/E4mfzd09ij7O3m717yrazH6Sy4=;
        b=AhRZXOCgXKPZ4XwFxduR2i+2o1Xx+1WZZLLeXKlEfDlUgEkfzCLwpRm0oI6Vr6388x
         taa/k1lseTVK6zPAEPQdg5YxL+OhEBLLlsyL7/fvMtze5G2VfeCMvUuz1XK2dcUHGJzi
         eNdEcbV+3IPIJmj87P25RflRO5tBydOCxpcANjLbE0Ri3V6pur5nyhi6ESdUk1R//HBa
         z6m9aPWKts5b4KXCkeF3OAGKlW1hT+lsNzrOdRwtAyUP9Zf5dqvrwjhiIyQ5n/ITLfvK
         LSUMCKxYIf5O0gCec5pqtLrHK0e4FH2WnP4ql1Z86aScgsCQhDHKsKDoVkD5lozH19U3
         VQsg==
X-Forwarded-Encrypted: i=1; AL+hErG9h3y4u8VYXPbmRCRH9GPmqnDEHWc+rT949vsCHuiKCU9xAFjr1bCMMCagSKIRY+TZqqu648sehqRw+zXloA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHhr9CseDXgGvXUd537v3l6BIrmjUPytl3rGpR1MFUQkYw/MYVT
	P+k3kfXYg16Gx78ErmkD7lTLiRrgZGzNJ894okWpnPE0b6jfS2VEwzfC
X-Gm-Gg: AZFdTZdvNsPprIkG8lU+l5F86rGTDq/ZFPCRN05joiyeyN6ZGZDZm2EOTmvj8FqJ2vd
	6+LZCRAfnEFNLeUMYogoJYNBFR2mz6i/9MuL09uWf0QSeGps4RvBi51SUsNF75am75U37egmrW2
	mSig0LLMFU+GyzhmMNy5duK/KT5K7JEc9P2w2QSdDx34csIBSOFflrCRxZUR/AlGg0QObnZqv3Y
	dTpnoyZYf0ZUaVaXPe+TJhRRlyUFhA6RKGt0etAokX3WUFFOzMzh1U1/LV/miwMRiOBtSR7P0t2
	3m74KDdUu6v+ESc0mEZAvfIfVdd1UT8UDSECjkNcLfjYmlr2yvoYBC6UJ5HNFwtUfhx28C2QMGm
	KzQwcCUSnouuzA+rp6KCJAmMbsFfLesjDM6jqu65xuMYuuZq2LzsdXyiusUnIo6DlCvRZZ1Lhla
	vori3b1rP54DFEvXUSa1UBcJb6N9SdbPiVlZzvuXej/yyEknjR7XtcbWlK+opoZ2JIGTTAVwqdx
	wAyFwlmKIPF9d+pdDr7WO7X3L4KBrHJHsuFObMiUe/xgTRYzuWtkykfHscFbS4k5rOGbI+b8TRg
	5ohd5fxbRSrCEs5V6i4tsYqU+LAr2Y4rPWt3UqRnox5Q2lB5PWu1FiKG1O613mqqBbjO28+2s5f
	nFw==
X-Received: by 2002:ac8:5cd2:0:b0:536:780e:8f48 with SMTP id d75a77b69052e-56050a27202mr59410421cf.30.1797544953269;
        Thu, 17 Dec 2026 14:02:33 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0ca49esm55322671cf.22.2026.12.17.14.02.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:02:32 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Bitterblue Smith <rtl8821cerfe2@gmail.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	Jes Sorensen <Jes.Sorensen@gmail.com>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Kalle Valo <kvalo@kernel.org>,
	Taehee Yoo <ap420073@gmail.com>,
	Andrea Merello <andrea.merello@gmail.com>,
	=?UTF-8?q?Georg=20M=C3=BCller?= <georgmueller@gmx.net>,
	Shreyansh Khajanchi <hi@shreyan.sh>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH rtw-next v6 9/9] wifi: rtl8xxxu: Enable AP mode for RTL8188EU
Date: Thu, 17 Dec 2026 23:02:29 +0100
Message-ID: <20261217220229.3634540-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <dc5695fc-5222-4324-983a-355bcce85f26@gmail.com>
References: <20261215125548.2635981-1-mehmet.fide@gmail.com> <20261215125548.2635981-10-mehmet.fide@gmail.com> <dc5695fc-5222-4324-983a-355bcce85f26@gmail.com>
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

Hi Bitterblue,

> > Set max_macid_num to 32 as well, so that max_ap_assoc_sta is
>
> What happened to 64?

It stays 32, and I should have said so in the v5 notes:

- The chip has 64 mac ids, but the vendor driver uses only 32 of them
  (MACID_NUM_SW_LIMIT). rtl8xxxu has 32 for RTL8192CU as well.
- core.c reserves mac ids 0 and 1 and sets max_ap_assoc_sta to
  max_macid_num - 1. With 32 the stations get 2 to 32. With 64 the
  last one would get 64, which the chip and the valid bits of the TX
  report do not have, so it would need the range check that v5
  dropped.
- The code of Shreyansh's patch stays as Ping-Ke reviewed it.

Your 64 was RTL8188E_MAX_MAC_ID_NUM, the size of the ra_info array.
That array is gone since ra_info is per station.

Mehmet
