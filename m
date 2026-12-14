Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287301;
	b=KSfh3eiLIuShMhwsw8yvGbGGpksXdMXpkWd88CKJBrgaHfRD5p6UXfnTPUCjzgaNW3gJ
	 zXXwO3qF1PxwPIX/hGjFYeGJZdNjeVrDORWFBhEpw4g9SbDVkLxtZkGb1CCl5E0DqPqy8
	 lvbWfB3qF+Owsqi5yDnv8+ttXBrtROJkx0Bf5jetcdXQNeQJsWhnpQZEjUZ4G7Oa+oB9B
	 qRUIPHVDBOVR3L+mpn9dqQ4WBDMa2KyhiSsGyPVAQGQnbSr5NpP7i78U/KUet1g8V6fWF
	 Zo1uxfydaGLtifr5HIeTN9cUxFQW69zSGA+aN/8Dt0iZd1b1XUIlE8AtecqCi9BhonQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=KKQFOaCZ2I7o5wQ/IcWASBIlg5Bc1cNjYY9zJmTAJ2M=;
	b=YZ1IUd8Yn34IOWXD7CeIZj/4w+gSCim4jXU/UnfPfE7bwLGC1UkFF70S6P3+EdUMcenS
	 lMQqMXGoV1FmTx9dJENNC9h1jnf5TgksGxXPz3QVrg8UlrbnFZTJbxX+jyOXjs/hmUV5k
	 4YLxWB9moHYN/Iylklal49mY0WnwAZtZjT50Q2+aIjkZyCmaTircrxU40XuQ6T8aVzpUw
	 cReRXKGzI7HRcea2GGCOwH6MOs9nwxvzf8APzuRdBgESIYrqyXGhA7ghol/JuBpF+d4+a
	 fxgJk2YfBykd5PxbD93fN5wWNsN/LD5mkr1MVGoEpsGWlDZwSvt6yVYKmcsD97GlFfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JAUq3efZ;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0CD3606A321
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 22:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0CD3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JAUq3efZ
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57ea02bd004so130071b6e.0
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 14:28:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797287299; x=1797892099; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KKQFOaCZ2I7o5wQ/IcWASBIlg5Bc1cNjYY9zJmTAJ2M=;
        b=JAUq3efZHRAlGVibQZD+ro1pr+IAVOIUnjogkjtGNj+lrEA5SPHBIbwij3QyoZW8q3
         WX9wrjQpLnXVVfFWBoPED/ZpLuEDWjVahyAvJZb37EiY4aYpLgffZGk6QLziFAZG++Ar
         ygFKDlJWMdAwB4RigVOR40EyhIfKNzHtdHAfU7Cq05dB8lXTAHv0cQZowaQ2iAfmKP4+
         qucpaV/0ePVHmP7Qz5S3xJanv6YaV9k3XHz0b7rnfvhCIsE9M4ZtmxmEAHMN/MUcxcXe
         LJBIQ1/UVfiGuxhZAv2N4nm/lf/3k7KS47EPE/pKS98HRcn1i5l5OEmkJT/LI7SSVwH2
         G72w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287299; x=1797892099;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KKQFOaCZ2I7o5wQ/IcWASBIlg5Bc1cNjYY9zJmTAJ2M=;
        b=tfumXOpzKsKDBbYR+Bsbd7c/qlY0v9bCi3lA70IvAOh1OM/9vN2h6dmk9uk0qRUd5v
         sZcacBi4al/sMsrvXew8Guz8wg2ask6BPHFDpVyK94YFB+iwU2wzXeRR+6uzmsWWMFPx
         hKv9nYty7+/aWPnoeuyyq1TO+It5tsyMz1PNYE81tAS7hwdHjAKzOkeIFafNnOFpuN8v
         pFFJy7qvaHeLQ4lrnV8tvGsOdN+hxynma4Hmq9MzNkqSbG4knqe2QsYaP5/H7nbtbxLf
         eH2ihmH99mt/cwCDxMbj2gYMjtVfzVV5AevPnzyRhcpBfuf4ZN1TRpKKEm8Fbfu1/D0i
         3D/w==
X-Gm-Message-State: APuU4Z/+5v0rrSFy2FiCkOfP1RCrCLjc9DFlCwXW/H4mQmvXtAXLMq82
	EzImVYEw/ug4NycQa+Rdb1jaQRjnZfzw8ob+9aXiqts/7RwBxxw97jxkmefnC34oIXHj1pPSwz5
	oNA==
X-Received: from oicuj13-n2.prod.google.com ([2002:a05:6809:22cd:20b0:521:880:fa1e])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6809:3c7:10b0:57e:81c5:b01d
 with SMTP id 5614622812f47-57fed857f5dmr5679761b6e.9.1797287299333; Mon, 14
 Dec 2026 14:28:19 -0800 (PST)
Date: Mon, 14 Dec 2026 22:28:17 +0000
In-Reply-To: <20261125221635.1419707-1-elkin@google.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261125221635.1419707-1-elkin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214222817.2476004-1-elkin@google.com>
Subject: Re: [PATCH wireless] rfkill: initialize work items before publishing
 rfkill device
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
