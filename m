Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287352;
	b=Df7TTTP2szC4pIy/Ch4fN5DjhCPXEfpuuSa5pOWRR77j/1Win7bR54dq29c8m4XouC3U
	 sgBlSAbzweuXUOYMwp9U0rFUEKCP5oWn5/Il0FvuRQ6iHO3T2eK5OgsSJBTTB0lJt6rcV
	 DcofcFbZ6vJVt3TDXLyYj5z9ZuK80IcHgjjofKoVHy97dwQ8s1kEwFsbhxDk1hLIWA+th
	 6SnsnSm0oOesNQvEDpFgEjwmeiYogPp6t2Lm+B599WAZ5MaFz7qO2By1YVv4cquzkxB5j
	 DPNR045DK5Cmf8M4ef5xEMnkToEg+oVMwTyykR3rtQpO9iBfiYkR5FFmtAMI4zvD3lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=KKQFOaCZ2I7o5wQ/IcWASBIlg5Bc1cNjYY9zJmTAJ2M=;
	b=RhWHTt+Lv/6zrS5Dv5Mm1PcBbCiFY5V8xFuODWbyBP65R5Zz/tjj1wqX6TP/AH8V8Xhe
	 7E24mdaZz8Fc+c8kpbcx+Hem+EP77kcwwnuOeofHMjUcryd++ZQC4N/4gMFqGVBE2rR4x
	 HNT2jIy1kqNNOQt6lr2+3/pMEvdt3xnINP7uLHOyLxIW7TPWU1n/VUxzItd+pjyOe9FkV
	 VSiP2K961TQ9V4ugDHuA/JeSJ/Re1w1FKGKbFtszhiig9dzatxIrW0a7pdPrRIvkbb6pN
	 TZRbhe1EDuhv4bO9NKf8Sk2HJXwVB4TZopl88aknw6Ub8MXBytEbcKicLMKZCnyFKOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GbPj94RN;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 552EF606A327
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 22:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 552EF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GbPj94RN
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-86452e0ce56so34817a34.0
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 14:29:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797287351; x=1797892151; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KKQFOaCZ2I7o5wQ/IcWASBIlg5Bc1cNjYY9zJmTAJ2M=;
        b=GbPj94RN9vhXDbB4fNmIWlxcLY4dLdEgf5OaesM46wxWIvyVgmR9tocDt/QhlN6qYV
         1NX1i5xmpnqQmYKxoJ+U5b8xSod3ntlqsF+HdvQxHm4g8jcrj/TCekYf4FKalVZhZ75g
         sazaKsmkfvOTc0Ofaxr0NyovCA7eE402QQfMmUTeceP7vZ+ErqkASnVwMzuvN/cWvDdr
         IQt8+xN+gbcTA+vab2xtV6+YEENiXc93e8QuoM6kYhdPAF6VLT+g04baR8MKSGstWTMr
         E+MuVa/Sd2SQwPGHBt085/flXR0KjFRu6DkCKhYfBY0m+61trJ/qDv4Hdqo9ImCnZGvt
         YRxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287351; x=1797892151;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KKQFOaCZ2I7o5wQ/IcWASBIlg5Bc1cNjYY9zJmTAJ2M=;
        b=0DGCRdt2o0zIBoexE22z/u6jnNT6zKG+xWWVaZE5/+vr4CbVecplDAXHlRayY1KHo3
         vjm5S+DcvgzBHMikFv/Wt8/O9xsuZUJejiCB1bPVsRo5Oo1nKLRszWieBmiP2WLUExmf
         2hhwfD9lOagH+NTWPn0VRLrnV+7iwv3pyWgbaYfq95ergkRvNqTunwxdZhC6x4q0leie
         /6mahQ3IkbN4SWWcJ+SfJ5UVeHSS9YFBSOQpIzUVjVKX5AnBE98iZ9mu/JUpvMZUZo95
         Elv4numSAIVRRnWMZH8+Gr4QVeaZY/JQsPDSYIISW9hwBOps/jc5mcnuOI6n/pWEPjcI
         mo4Q==
X-Gm-Message-State: APuU4Z+HPx6Fu0gqm0O8ZwCuA6nTEiVBA0PxdwUTY6VOfap4ffBU14YH
	HvosnexOIw3Ul3qzi23KvNp+ztGaH4X0jSiU1CWi67gQ/6tqylMnHn+4Zf9pL4GgKvj+mR+Xx9Q
	Y7w==
X-Received: from otuj12.prod.google.com ([2002:a05:6830:270c:b0:83f:bbc2:b7fa])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:6411:b0:81c:37e2:2012
 with SMTP id 46e09a7af769-86474f935cbmr8276696a34.15.1797287351190; Mon, 14
 Dec 2026 14:29:11 -0800 (PST)
Date: Mon, 14 Dec 2026 22:29:09 +0000
In-Reply-To: <20261125221536.1417085-1-elkin@google.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261125221536.1417085-1-elkin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214222909.2478813-1-elkin@google.com>
Subject: Re: [PATCH wireless] wifi: mac80211: fix use-after-free in ieee80211_rx_h_data()
From: Elkin Cruz <elkin@google.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Johannes,

Friendly ping on this patch from two weeks ago in case it slipped off
the radar. Please let me know if any changes or a rebase are needed.

Thanks,
Elkin
