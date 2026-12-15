Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374404;
	b=N/SmPbwucBWxiRBzfwu7s+e32NuNO4w2mmBOXSpin+D3ri5gaxJWNCMMDOTPqgYHM+9x
	 JCX/kuAj5OPY/XLhShJnd+0ighvo5hURm8mGNVnwpYuDlpgV1CbguBFJRuQjLoFJAGOvM
	 1yLNZvs7S5OVzcsOY7/Oynm4XzDINFIgkruU3Nc6u8RMFBBrPXmxCu3BXc3MI5yETevR7
	 7BRzWzkQZyqO4JXM0/iUC5AdZpuH5q7HSbOINOFSYBzL4eJXfk4gW6zyeiUzniWea2iRo
	 RWyy+1H71vz8ZNNqYd8Joi/ynFnU7vhmhOlDcoU3//4IMJ74qW+wHsm7ym72PzLxdRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=eYT4t9y8ldnDeVMOKXF76UrSlRPMSPDTnJ7g1Ycnc8Q=;
	b=Jj288OA0Ovl4Wy9q3+JEn3UbMQ5TFa8W2L9d1WAJUx0hllJcj+GhH73lpRu1MgsiG/eE
	 MQGjpU8iIcjBz5PU19rGMHr8qGuuE7/HEjh+c7DVc4kA/ffEdZY6K8vAGKiXJdS7Opjm0
	 KPfwe150onrbgnF/TrbJSmYnlUCzpPPayaZL2sPO9DRY1vbrPO5Gb7n5tayjKzpVPoj2k
	 OYX1OXKXKiyY1hYCgjSQUbmzSQYl50ZdSUOt8w09hKBa54BLgdLFx576oQNBqcbc4HPgp
	 rwYtTfYxDJBqrCh8MjoX6XYVIeqJUftP/zJ80rEJm2V7wQC0sqe2G3VYiJKmIYiuhsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c00Hce5y;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD662606A322
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 22:40:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD662606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c00Hce5y
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc28257948so12811725e9.3
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:40:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374402; x=1797979202; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eYT4t9y8ldnDeVMOKXF76UrSlRPMSPDTnJ7g1Ycnc8Q=;
        b=c00Hce5y8/XJmNK/pDopd3RGzyO9p1a18vfWnd4vBUJLzmirgZBnziWK6+uIKozN+T
         acSxWqj5kRhgiSSh/eCg+anrAiphxftGh1/U/m245NABeYbOjvcH90fc6YaqfweqPfkp
         0YYXyM5441D57sxbBdO8XQdeOXBnyyNr1lzHPnbSWoPetFbLcX5M63Kx0/rc4C22Fozi
         FX0ywNAUvWZUILjy/EKb4/g0hvRwKngO0+SAJvjLhBesXkjm8aUS3ThvzaKpXoedVh5C
         Je5Ae/POcwkVjwB053vaIWVTgN8F0X0r0M7oRt1b3SFRCBZgp3dfsZiVFS2b2VYTP/or
         dwrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374402; x=1797979202;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eYT4t9y8ldnDeVMOKXF76UrSlRPMSPDTnJ7g1Ycnc8Q=;
        b=GbqFZn58+EBU0Xjc6csXpXgirFhAmTreT9ZTo8ZOnCjtTjhFaDTUWq/5aqMsZ6vAg1
         DHgYMB6cA32mTz50lJog+4XLPWUHWU2KCriHelem8mo5wG1IYNFweclScmfVNQqWudAE
         zVAQM3q6m4+rvR6bRrPMilXMSNNmb22feUYe8evYF3iiI13dkWkM5dYT0uVDHIEjl7A1
         ksySJJpl1kmzFyZ5YFp5+DmUG19AZva0PwF+dHjD1lR28vKJNGTGbMXGnRmZ/AbUizrW
         TQxTMIzHY6tQm5DmQrdp1H9j3wdGGeG+rfRQdJ5g68QHy/3p8MM3vCuzbPgwkjhQqFW1
         ihGA==
X-Gm-Message-State: AB4q+uFRVu1T1MT8oRC1ccO1ZNEIy7AszvwhhL1250Q1/swnv+rUvyOC
	nOFQ0OtUckE4qoDMkFkalt7HrY49WgKYjN/kSPr3dVp0CJJaztngCYqU
X-Gm-Gg: AZFdTZd8FRJNUtBbeXX/eZ8iiD+Ky4VEpHl0bKS50jtGH9F7FJVHFsU/SeghnA5Nood
	1vXdmMNInxPZqqNBphS4tTiiedDVXTRM1gGvw8h3hge30plAAIjF3KV7jMvp59LLjQFpebdEMtv
	eCE5M4c18W0Mz/Wff6GwmQ726YHHkXiduUq4fWPngSYGS9S015fnbK5H5fZBirf/TC0i7hnW9Nz
	AA6ZJHK9Sotj/uZ2IeFoTGJElVdz4aYyt+XeREGTUMYsd+hGZ6Q7WBoQMyDKicE3A3qUr+E9mnm
	kNCByWXUIo/wfWzveZdluM+YPACNTN4mEAyNw+sllhKQcHJFQNZrFrZSMfOeOi7LRGirerHBFY5
	N37dXMcicb+JPKrrBwgy93Ji9IOF/+4ciffG8THEnfgPlLLPOqFOH/rCvdFU4vccdpIZpzVBIrl
	Oy5VBFgQwe83qFURb8U3FhYIFyh8XDtNAuXKb84s3m/iKSYKrZSvrRZI08tkAkslzo0Lt+vJsby
	BJCr9mL6L0JR8KQJOt9mstdwMwpk3oT6vvq75/i0Q42tXGL57+Jc7pvKbgcMaT/vwUbMErCpkD6
	XuOX4A8Lvh40L8d9g2B5XWwtIXxo3aLoZqoVOIHBaMmZwzpr
X-Received: by 2002:a05:600c:8b85:b0:4bd:8d8c:26cf with SMTP id 5b1f17b1804b1-4bd92d2d2c9mr11293315e9.8.1797374402155;
        Tue, 15 Dec 2026 14:40:02 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9287041fsm16502395e9.1.2026.12.15.14.40.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:01 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>
Subject: Re: [RFC PATCH 11/25] bcma: Reset the second master wrapper
Date: Tue, 15 Dec 2026 23:39:58 +0100
Message-ID: <20261215223958.182184-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266735@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-12-wafgo01@gmail.com> <sashiko-outbox-266735@kernel.org>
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

Thanks, fixed in v2:

- bcma_core_is_enabled() checks the second wrapper too, when it is
  mapped.

Not changed:

- Reset order: the vendor driver does the same. ai_core_reset() in
  aiutils.c does the full _ai_core_reset() on wrapper 2 first and then
  on wrapper 1, it does not hold both in reset together. It works on
  both slices, also with many unbind/bind cycles.

Wadim
