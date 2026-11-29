Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982864;
	b=1d2cIpWHxBdmny+DKeMQXOd9ZiHbtSOIzOlDUqPpXywev5Ux3Daw/0G/eS1om0LIGdlR
	 bR9dvq+x9mRas1dQkVp0C8txrAVCoNHsTSgxeDLuWD8J1NoG4CBHcXFGnp2oUQk5Cv7nQ
	 8W6RH6xl+Z9D2uA89jt4XslPgbhfEuz8kTwMteb2ExwGbimHa9uWTwAr+9nIBPeuRuPSE
	 fnfJVDFQzhTMxIXQPoPF3wrzlGibzW+6rLT0kW3M7JgbX+c9F4ERtsftJAT6eQcfSzGx0
	 nvddhOdCLI0Jwv+NdQGnzWCr7i9KqQaj+ieWIyTQuwLyrrDgXTMM4c/bQm2eC4kUc3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982864;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=xcAS6h5Tl6/bPcZSSIATc/1ITXeHulEurSlpw6h/SQA=;
	b=grVUqNplNH6M9XCurTHsNW/gw7C7G3TcNNcD3bYgoMp/WibmNl1zvqEV0F7omHl/7XaB
	 1hp+mFcjZ2VjdcA7f96QUo/OS1JhFk9udXJrinuf/xxOEzPhC+oPKSGeLadCQBlaOstEL
	 zQIwJLrUIa9Y4SWjpfJd1aQyz/TTyrkLVQTCSKp5Ana1gyvflQ42aX0j9JuFpM+s/o5yw
	 5m9oTtCCgnDXauOcJOrZKpOTTi0wgT/Nxy8qCQHe58QKfcYPUEurWhPp5A2+eV8M0lRwr
	 Y9qFWmPFKcRNIRkpbOkgFXTKXoA1hUtkVnT7+wsgB5oL9uJI+Ob4/l+WXyJwIRfsrXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZwbuE1RQ;
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B415606A31C
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 20:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B415606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZwbuE1RQ
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f01f296937so71852055ad.3
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 12:07:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795982863; x=1796587663;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xcAS6h5Tl6/bPcZSSIATc/1ITXeHulEurSlpw6h/SQA=;
        b=BMgO8Li8iMvdQFzCqQvbU8kxOrR3F1IaOQhbnDl0XBd5lsWvNNcDhzDjQBkZnQcmaq
         GGckBGRfgDOuK3KIQ4QgOhhw1QffkiKJlC3Zze1r/jCJyXSGHrmrU+/Uv1djbubqPYx+
         Vy0SF+QiexnKkND+9HdlRjO8M+WnFAIrsVNIjpOoeKE5Y4fIu+Xgu6pfw/DTo4AlTYfU
         x2Yub35FchQYbak6T8W7HvdpV2/USt2PdY8fHaW63ITOE3NS6TChQj9xQEqFKLzbA4oR
         3N0k4ezTQaJD3Es6aPqZDKXjXadQd+ROt4sIFvQrVLjTDo6PKiaQ8cOS0z73HxkZwUz8
         rpQQ==
X-Gm-Message-State: APuU4Z/NPCn9nbyVX04cUUbu7LXty+wfm2If4x1PYEbdHolATT53AEgq
	t/TtvPSC/soATKjySHqlOl6A0r6GoH1x26Dcz5Oy/s5TSw0QXlhkunZ+AFo909Gt6jw4BIrie+u
	Ys12pz7SEPtVq8HLe59c38FbLIeUg9PyHzKqshiyieIhPbomm6b1ZRLKSpL9spuApgN9VRAk5SR
	u85Jck2gZ07tpSMYL4zo8i8kMo8RdgBFesj8VBox/nxMxjOE9FyxoDVNTY8d7AjHRzfkOlariz4
	zCANnxZk0zNMCbI4Kao1vqtcA==
X-Gm-Gg: AZFdTZcwwzod/tSy+kFN26QEJo716jSCthGQC5HdInT0GRC7zqvP4xLOJNOL7f5M0FI
	RqH1UAwJiL/MUPws08AbmxJ30lyDSuvshK+wIj3gIpXEoiRP9cVcTIwu3VYUwjiE1DfrcW712Wv
	SzaNGzvO5EzFdM04AOI9TDe2pEE4kkZMPm0ZD+VpX+oiJSypWp0wDu6g51ZPNSBmPx5cGb2dP0Z
	jZSXXLWaNoKOVs7MNE85EUlKKtxgxMsLsTteAZBZDE6TgM6tICYmwW8w4D7zx9qO0UNABUOzwRi
	0w3x+T6XfZFPKL8yraXiH/EpGLSy1mOs5dvAKAxplVPEQ/rYnXoJ1nij+17GayMxExh2tza1iJk
	p9amiu+dEyyB8gk0+SHb3uiWRqgZ3qgnaR+hQAI94wf9jnKNozmB5SXQ7MN75x2jM06ncAnbxjd
	vY88BykLctfUd90Hc5PrCl9CPA0c5p3HWL03B+QTwJwQ==
X-Received: by 2002:a17:90a:d2c7:b0:3b4:a90:7f3a with SMTP id 98e67ed59e1d1-3b41c95da5bmr29576205a91.55.1795982863288;
        Sun, 29 Nov 2026 12:07:43 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b411775fa6sm21756303a91.1.2026.11.29.12.07.42
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:07:43 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93909014c85so1759682085a.0
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 12:07:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1795982862; x=1796587662; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xcAS6h5Tl6/bPcZSSIATc/1ITXeHulEurSlpw6h/SQA=;
        b=ZwbuE1RQVOZm/rNlypOvlzX6cQNDW7Tv7JwiKT+I4kyxMOtl+q30Z//EHS2A60ApOa
         m5E+STeChMh2TYFM0c7YNxW03jLmt2b6om+wjZbcn/Lwdb29DoVcntUmHlhOpaxYbLwA
         x1oPIq0lRn3m4hmowsWK/t+WVqJHFXScxVIe0=
X-Received: by 2002:a05:620a:f04:b0:949:a71b:ec68 with SMTP id af79cd13be357-949ba823b7bmr5709347685a.3.1795982861916;
        Sun, 29 Nov 2026 12:07:41 -0800 (PST)
X-Received: by 2002:a05:620a:f04:b0:949:a71b:ec68 with SMTP id af79cd13be357-949ba823b7bmr5709342985a.3.1795982861489;
        Sun, 29 Nov 2026 12:07:41 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921366d853esm268734026d6.27.2026.11.29.12.07.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 12:07:40 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Rosen Penev <rosenp@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	llvm@lists.linux.dev
Subject: Re: [PATCH wireless-next v2 0/7] wifi: brcmsmac: embed fixed-size allocations in brcms_c_info
Date: Sun, 29 Nov 2026 21:07:36 +0100
Message-ID: <20261129200736.327846-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261124215040.1261999-1-rosenp@gmail.com>
References: <20261124215040.1261999-1-rosenp@gmail.com>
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

On Tue, 24 Nov 2026 13:50:33 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Changes in v2:
> - Patch 6: remove the redundant core pointer and use corestate
>   directly (Arend).
> - Collect Arend's Acked-by on patches 1-7.
> - Link to v1: https://lore.kernel.org/linux-wireless/20261111042554.232998-1-rosenp@gmail.com/

All looks good to me. Thanks for the additional core cleanup in patch 6;
that addresses my only comment on v1. The Acked-by tags stand as before.

Regards,
Arend
