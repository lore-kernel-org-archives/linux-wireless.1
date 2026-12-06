Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590051;
	b=HuuCRg49dzQVQ/TqVLE0RhLUsq0Kb7Q0hMYsaTb6O8Noj2ZjpLva7zosYFgdbzIVd0h0
	 ZKY9xcDYsS/rIzYvS6nAKwvm2QPCMieHQyTjULPDUIP4CL+zKEv+xAEf4WELPtcTJCc9R
	 ytcwO0GMEcWnv3wmnHQlbtTbq6/Vm0en9KebcU6yt/jZIo1o2u0+B77GGbK20CDXjMimB
	 Ldo33X9F6IX7MKWwEjhGRsB5jVwD0gw5ys6D8cxS+JB09pmY+Uh7ql5CUP4y4Yzr2zUIa
	 AQx7N1xR6JYJfXv3pbwdcdxFmM6Q5UV65AcBZjt++cbzLGX4YEkmeKHtY26/O0hCQgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+mVgRYWajKV7HsGf0HViwgjW2P5gwX0qZcqCS1FLG9I=;
	b=BfPSPbbSSCayxF41uXPsawURv0kaRnfjcG40eAJod6OUvsvvm3ZUBOsTkgHQusDN+UFX
	 yCjT5MxD0o0MSAp+2MYUR+UATU2+Ex5Mfx/dwnLNSx4QZKyc8n09YiihGkV9dj7bEHgQ2
	 up/HPiScAUOnH2H2jm0f/S4VRCcTaUcHcYt752I80/D4Q2z6jZlBu+MKPa+aQb8+IgqQV
	 UIXtNpRyZEK4jaEZZKFPzdwNIr79/CJK30sk2TCWE3KAF14TvyqeOkneuhYc+ihT0ImVH
	 FBYbns6gR4Ln2DEyGmJGpF4vtJCxywVmfSXlJXHGy7hA82fJ1JtzW/KWZUohS6NJqFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=B2vLUtfT;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA2B606A681
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 20:47:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BA2B606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=B2vLUtfT
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c525b413cceso430097566b.1
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 12:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796590049; x=1797194849; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+mVgRYWajKV7HsGf0HViwgjW2P5gwX0qZcqCS1FLG9I=;
        b=B2vLUtfTvPK07vFQGPxxEUtvUVb94hynR+BnYk2OgLJT/1IO+zDafu0A3kjeeZ5bH9
         ieP7nPf2B/My0stDh5j//XQ7bXUZgmyBMLnXmXHiyupL3lpL2XeOzk+t9fOEesrAlYqq
         CJFRxuDLR3ZCSx1Wkt3iArdPB0ivspWJN5ErThvqTL59aZVFibdu4OiSQ7XtkohbXLJs
         G5EaV0Y+2P6VysyIExgivLqbbU2my7i/lrPjNLuHawTpc3CkgCkk4j1GTVW4Jwd182P4
         UBPu6FtTcl+eg6a+2GYGDz5XGzbwllpltTIdyWAOZ9wHbzTbURCP0Q6dh4dVgUncA9yw
         iigA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590049; x=1797194849;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+mVgRYWajKV7HsGf0HViwgjW2P5gwX0qZcqCS1FLG9I=;
        b=uzmeEO+iYrGKvgHphWUtasFGBJDyW5s/rCdd9IFwleWSjgctWkOUwWfqk5HCJw4T14
         /dzsgnQQhEPiZNZ4/EVFdn03gOz9EMoAyfGtddz+ICanYDbML73+5CxljGySeJbTQKPP
         hQa6N1fyAnMmwE9N7EI73x06JND45xY+ImX8bTQ52uNyTsafZ0GbDSjgYcoXh95h+gB5
         rk6KZ7DMJqiIT1IGZsc39GNhyp9kGRM6CylkblwYLi0/OjxA39vIr/4vk7ueaT8W0bMn
         AGK4ke1DOOQlJR+vXJ9f+aX3wn6ZE/E87JDCkcZyi3j6RwcHjBSFD0RUGQ4CHInwU4uK
         RWAQ==
X-Forwarded-Encrypted: i=1; AL+hErE/Hhqu9Ej0zlJGBtK7MnJ0h2LrrIep400Jv9vFVrR63sw8szGlZKUfKOzJskydA6WTMQYSGhnDO27vYx7pTg==@vger.kernel.org
X-Gm-Message-State: APuU4Z832Xwbbu8duq68W9RQ5Zkw4aTE1h1mwWFEldPg/3Dk2wHmSddG
	neR+4cAtQ+Q7nVHMwXIIfg5vV1BH3dpMvr7dVAZKBWwG31zO0thcGBbeUDaHU80sAQ==
X-Gm-Gg: AZFdTZf9K/7d+gPjIZuYrBLwH0cV+UehQe+NfLGKXUU4yaa7EWSh1YnoRkTRckAQ5uq
	NZCM+2v9QnLO+zPtRgW9lVp5SF/VEdb6A/TUbePXuGr0DAFSTRXKd/kuSM5m8MsyAVo84gjQrAZ
	dqIKIxEu2JaKV9Kqqdz/EcOm14ftm+cw6vq5ZxRUlgVMnej7iwcpduTpVGDsJmqye1Y1nRQMXST
	sKnejEp7km7qKwKQwMMny9PbklAV/XvulCvVwZ5DvcAFJ26Q6lHO971QSAwpAb7p9UQybFs9U4V
	EJJ66NU86P16KvJ6VLJt0zr6YqTgd2YL4tzNreDkyy4f/kB9Ua5DJDNRsOTm/KYjtVFpggPgQq6
	211A6Fi1D2+/WL7dio9RlZHtiVcqC/W00r/qRTi7Elo48CG4p7qo556tNKSD7+r5/oScPiakjPE
	rxsRrxOPCw3QKLqwaqlOYC2cQdRXt7ds0gDoBP3XVRFw17ACUro1sNw43oyhZolsqQGQSWRBIqv
	KJWQXffZS97TcplKvcalwW3/U8gF/pNLUMjQozsMHjsiof8LaKaYBMNJZQv82rS0uRPe+Sqcwt1
	Q4IyzqBy31kd15JijM7KRzQxxmiGt/aIZbgF6jkMfZ6Cvb+rcWJa0loG85LLXP0wKAy51qeHYWZ
	/BbWn5PyOToktNVy4YVOFlxMGZCLKLqp1kZxa5t17eNxShKxlmZHja6i52q55i4EzRf+FYeKDEm
	uAPBAvFfiqnnrUVyiH56PBDWGfNAkbO0akP4OZRPY/ZPuanxIHZRoq/TZHgzipoDijXKR0ILvLz
	5bzOHgAw875odFVliIx+Gi8uWGklq3QiACE+MS8xQH8FwIXV53OrZvlK372cE3QHNOl/VpXcMV2
	b0lLBIPRJsBqTa3YFLEVCpwccJEVgfPS0ZcD4UG9EIU=
X-Received: by 2002:a17:906:d555:b0:c52:490d:70e0 with SMTP id a640c23a62f3a-c526264b8f2mr498016166b.37.1796590048942;
        Sun, 06 Dec 2026 12:47:28 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b5bbbsm372101566b.36.2026.12.06.12.47.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:47:28 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	baochen.qiang@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	kvalo@kernel.org,
	sven@narfation.org,
	john@phrozen.org
Subject: Re: [PATCH ath-next v3 0/2] wifi: ath11k: do not fail down transitions of the station state
Date: Sun,  6 Dec 2026 21:47:27 +0100
Message-ID: <20261206204727.712868-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261122150811.3135445-1-julius@bairaktaris.de>
References: <20261122150811.3135445-1-julius@bairaktaris.de>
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

On Sun, Nov 22, 2026, Julius Bairaktaris wrote:
> mac80211 warns when a driver fails a down transition of the station
> state, and ath11k does so while the firmware is down. Patch 2 fixes that.
> Patch 1: with the firmware down, a key whose removal failed stayed in
> peer->keys[] although mac80211 had freed it.

Jeff, the series still applies to ath-next 68963d5cbe90. Is anything
missing before it can be taken?

Julius
