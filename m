Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797627616;
	b=ucnw6N8JJkMCCg8nWh/s79shLtvgxuJXjobal5+6pd5yM3adykIhYL/yuxyJSZbdX6tn
	 uInKKyU+ZggTnN0KVUCZzBly1x8Ii6DLeUC9s2Ynum70dP1JL7vRwSL8MQ9Y0tMJ9Q2Ps
	 hO6w+jL4aMsziTv6aSXWYkxOdY5sU+aN5wZ75VDynelI7qjM8G+qejhj+4vg6Z/Zgpy7Y
	 6OoFF8zrwUcrkrwqaALswuFqc79VW0Oo3hk4LcO1zl8Ge3jq0mvwHYQF3r65wJNqxYuki
	 hW8X4ZeM34kAbzuc+hjCZHee06vANdBGoWZeyZYNq+sp+t9c9lG+Rh/BOccbIUCV8qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627616;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=OG1BW5J2ov27Qx2IbKv2t1YFb5T3GvejhddY5JxxlR0=;
	b=wsjsYeKTFzBpbDqbYak77JBJGCyigLGoEbQV37H7xaEigyOLYCjTZuVX5bIo4gyUljU7
	 9WBl9+Cs134YEgWr2JHPTJHOzhNoCCekBlLfds6uTT9fCBzZB8YSQuwT50+JRLAr5jaLp
	 xH+G1SO4uKGcQgsL4ZmTOOqvALZJW/4iK87kwMbFTCGB6rbHJY8rEepO6rdvEybFC/85U
	 57mYEPThbmDKBZ9xphR+iFa6Xf3tjMnSJTw1u76uKiWu7hiF/POzbYa98BIZ7Je63gU3A
	 10xsbzuA/gx4mjkwqtfog8nxQZOiLW+Bp6nLZWWoM7IlziF3ny94KWNQKD30BQUsBvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Y5Tn97du;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EADF606A33C
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 21:00:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EADF606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Y5Tn97du
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1310898a91.0
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 13:00:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797627615; x=1798232415;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OG1BW5J2ov27Qx2IbKv2t1YFb5T3GvejhddY5JxxlR0=;
        b=n1juLezYYhISFL5KRqCz8NKps+CG1k0B9iMpvm21ssSBNTZsISPsgyzpyHquLClQRO
         QiUihQkCk6A9n5Pd9csGcH5lJEbVr/3jNViIggfcXaYO1EWRFBxn7c+In+26BE6LM/Je
         3mm57iZYSDxJ0FNcv2kvccI6KIwGVALsruiNBorXk8Qw/5bpTUgTEILhi78ONlCWdG2f
         Su3ypWCrfnA8p8FrO4X8sQGr7XTa77FnIXRaz/BpnC3OVqDx2Val2NCv0aE4JADPc/6O
         vlJ1UFnVhsCleIX6CM4ms0sAf6PCGfjoBiANd8LiXCrCv1VRU+BSdfOlrm2HlR/xnyOh
         NbMQ==
X-Gm-Message-State: AB4q+uF7Rm9gqv+ZUpBNp/+fDZ59RnI8fun0t03zhxldQVkj2TClhrgi
	u5bcBQi2EzoN42HU5p2SO2p6gOAdkbgmppd0R7Xr84fs4SGlvh16/nlLUQLm3W+VWXfXPUmhxxI
	yqWHX4er2JvFZ4FNplzX9LxoCzxc3lGbh2rf0BAsoiwSTQPWi9RhrrOW9Dimly26KMIpUw9fJvm
	xcqsl6GdmLkHK6+4ecD8va/SNvXYVHIkcHc4uLN3vMx5P7F9Oyrwd4YFvvHMvdckFEMJ3lPbtoD
	WNn0hK+YkkvLrmwEtexAy/ku+SS
X-Gm-Gg: AZFdTZdS4DmCdNwdQ+fDD/7ERbeRTQQ7Z04quFnC5Xv+OXBaD9cdXBIKnBA1zTIdYp7
	uUc5v9AcEp108tPoRH+p4oTDIl8DzBzK+8A1LJLZJH+dFVh6L9yqNaMLfdfgLt7FrSCJ01pUVB1
	zsqkSazujYm24Y0lsfIvtswa3ZM/LzYzdXH5ZBZR/Ixr5E2oLb2vLmUryQnRshBF4dt9Iz+a4XG
	MIB6M5Toh7S4l0H6qOiOzFsxxE6M+JYFgtj7bLqViOtx0X96S/LzTsaT8O36HdvyXIFcrv2GyLV
	Hv+X/8T16I+Tngg1q1YUBki62F+Tez82/mSiRQn50OjM7l9RCiT9sCN5F54/pO+HAJP3mvBfXHQ
	dys4bgJYjLb5ZRmIdfA4IIgbVg3zwFolQzrMSwPmIFDbLLOJqs3soajRUQ/GNE0sKHbVPgDqIjk
	k27cDpf6b5ULaPlMYnJB9xu7rhzGxev368dV4serTvPVz+H8m6bRM6
X-Received: by 2002:a17:90b:4b87:b0:3ac:7c52:faeb with SMTP id 98e67ed59e1d1-3b9701a4a6bmr6007574a91.41.1797627615285;
        Fri, 18 Dec 2026 13:00:15 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b989109cfbsm805985a91.0.2026.12.18.13.00.14
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 13:00:15 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5f0e191so1985724c88.0
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 13:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797627614; x=1798232414; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OG1BW5J2ov27Qx2IbKv2t1YFb5T3GvejhddY5JxxlR0=;
        b=Y5Tn97dumlvzQF9H+3n00EroCdu9mtnfyEfciqc6YyWBTC6jfxbuzJN7rYkroJmGdy
         vr95KxhAaA3NlWMGkdTGVwAwYIn6LZhvEhV8YeFRop/xboDMVoHaLs2wDdlLpFKQIEjj
         QQp0dtJymyIyJrcXnKt/ofZ33JDh7aB33Rerg=
X-Received: by 2002:a05:7022:b15e:10b0:1b6:2eff:94a with SMTP id a92af1059eb24-1bc09c55a7fmr6115056c88.26.1797627613609;
        Fri, 18 Dec 2026 13:00:13 -0800 (PST)
X-Received: by 2002:a05:7022:b15e:10b0:1b6:2eff:94a with SMTP id a92af1059eb24-1bc09c55a7fmr6115001c88.26.1797627612833;
        Fri, 18 Dec 2026 13:00:12 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm30019322c88.11.2026.12.18.13.00.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:00:12 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Richard Lane <richardlanedev@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Hamid Zamani <hzamani.cs91@gmail.com>,
	Kalle Valo <kvalo@kernel.org>,
	Hector Martin <marcan@marcan.st>,
	Michael Reeves <michael.reeves077@gmail.com>,
	Jason Huang <jason.huang2@infineon.com>,
	Carella Chen <carella.chen@infineon.com>,
	Darren Li <hsin-hung.li@cypress.com>,
	Girish Rudrappa <girishbukkasagara.rudrappa@infineon.com>,
	Daniel Berlin <dberlin@dberlin.org>,
	Johannes Berg <johannes@sipsolutions.net>
Subject: Re: [PATCH wireless-next] wifi: brcmfmac: probe VHT80-capable regrev on, BCM43602 ISO3166 fallback
Date: Fri, 18 Dec 2026 22:00:05 +0100
Message-ID: <20261218210005.2931143-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <5bbfff95-a4c8-4fe6-a56f-01ac8bf4a473@gmail.com>
References: <5bbfff95-a4c8-4fe6-a56f-01ac8bf4a473@gmail.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Thu, 26 Nov 2026 01:10:48 +0000, Richard Lane wrote:
> with no 80 MHz channels, probe ascending revisions (1..15) for the same
> alpha2 and compare per-band channel bitmasks via brcmf_chan_mask() to
> select the first revision that:

Country revisions are normally selected for a specific board based on the
radio front-end used by that board. The proposed runtime heuristic instead
probes opaque revisions 1..15 and chooses the first one that exposes VHT80
while preserving coarse channel masks.

Channel availability does not establish that the selected revision has the
correct transmit-power limits, DFS/radar behavior, bandwidth restrictions, or
other regulatory parameters for the board. The cfg80211 regulatory layer does
not provide the missing validation of the firmware data and radio front-end.

I cannot acknowledge runtime probing for a more capable country revision.
Please use an authoritative board-specific mapping backed by the necessary
radio-front-end/regulatory data and output-power validation.

Regards,
Arend
