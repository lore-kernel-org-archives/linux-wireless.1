Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942623;
	b=YQhFRB/EhkbBNGq/h5Ar+CVRInT7Rf3WJ+rxuoFYR/55+xTBRcuFG5crZtPJHjuDGpfV
	 ew9ijzflgCgSnjqEKFY1S/zh28RMjdR/0AF2j80S+Get9r7b8gqRlXjfDtJjzCFzBEJel
	 XJ4iwy06sm0/hJClzM/t5svq9nWGnr5JS6Z+0Bk9zXSwYQbkqMWT5bzoaOS9WBjoLxH5+
	 BnzLh4AGbfVIvZCru/As7LKhGTE4PdOp6e44zUf7KG4t72QuDMd7sxcsPJ3/Rmw7pvWRZ
	 3nQFyH+8hEMtN2axp5sNpyydOputuMHa31J7Vc0PJQhza4kILf80tNTvB+SrjQYWQRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0vBFdPOlf6nem1BAz/C8ssLJJXgtz5FjyhnVi9MJ7JA=;
	b=xcf0hzskBM/pxHjAXNlSrgYCQxsHFL6TGCpmkQMdCrbEKDznRtrJuW2Jg2eqzuXtjct7
	 Orp9UfO7x1+TeG2smvKEFWxoo+quqiG9Z/+PFdn3yk8gdHc6CwS16sD6ORxsSjNa5oCx3
	 LI468g8GNT7ChxstTB5YiOYYpdwjS1bePSRCVOgqySWqXclez7+jHFkUrg6hIk1auasa+
	 RnHdim0h8gi9aiz69SKPAJy7+rkNBsfua6S37lNb24tXxlWW+Fx818x6tTTC031oUCDqa
	 VIzsOhnkEgWr1PhSD2d0qhJqPCtodPNGfO5XXELDJhWKGm4G5XMY7U5kBOUJwatjc1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXPlLBrb;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA70606A336
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 12:30:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CA70606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXPlLBrb
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c598e3634b5so152771866b.1
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 04:30:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942622; x=1798547422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0vBFdPOlf6nem1BAz/C8ssLJJXgtz5FjyhnVi9MJ7JA=;
        b=TXPlLBrbsax7vphjJszmKV0K3Ja5I0DHIm6TbJx62xN/+m2/NVTLXeE42SpitB5L1I
         TZPmWxi/JHJS0YSQ/dHj+hjSMtPJDroECeUwdeUhpF3HHPN+PfQVypAspD51VSKUo//r
         w+JIz3U3lPW/0XpOKjTNnwNeWTy6E11suj0k629WPMfTpPr7DDsnQCIuJ97z2cb4gQUS
         cBsa+MoVQsHPiJcpjB+0ZaQlhNWUYGc45V1IiaivcUe9BmwkiK/4ap0a06DhyEg+EI0p
         vCeJiqN0r80zeAs4c8NYxLfLJ8c+H1h9GwZtor7nh/VzOCWXj5s3euWuejMxuBGUX1v9
         e9Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942622; x=1798547422;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0vBFdPOlf6nem1BAz/C8ssLJJXgtz5FjyhnVi9MJ7JA=;
        b=z2ERWoEgdeQa9DJdwVlAj0EhaKlUfj62LMLmiXpEpuS9VzrQX2BAOs2Qkk0y8VpCvB
         TvAb0Ty+c2oQzlnWDRRJZ2V/lGHKYHjg675vrArL5fevuU7IG0wUFmga2aSrIvREv+ut
         ajmmKnaBLkxNuASl6+OF9QRb6vtJavgLNfDGG2DpJ3s3pB6Ywp1LjtswIOGTNuBGjjEA
         93jxbSpyYnsZHSJKYggQmNMX29jNO+u2u/4frp4itTwzYDcQqyrUsj4vT6NamLUTYkrv
         8KSTbavLyQpge1SSvpKHquOwVrlf0UT6Q/Do+3Ny6mPWIltbqJBl4Mev1K8r5TbVVatH
         mISg==
X-Forwarded-Encrypted: i=1; AL+hErE52BpM0Cw55pir8MeW3FTnfqZ2fV9BxZ+AOzFD751LswvodzYZhBb1dxUdXK0B+o34x6pxDLQF9z7gL93WgQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFPX/YlsUJtHnd8uVUFxZx4TybgiGQvmiP2WWC1OFuXGF+PIDw/
	PHzmAy+U3GwZGSJ/UTpGGknT8hYrU7LjL8vmHG9wSnvHKRp+v6BqJtZf
X-Gm-Gg: AZFdTZeF3WXtkYaq6iLe1Va2ox7TJ839opE5ZSk13HCFIC55J1hw11FYXdxXF1CMVuR
	xbd6oX5pmtjv5z6HMkAFcIzn/vbwfbnVKqxXJpkNA+7Q/NoZlpPoRyC0BFJm/b+ivjS4vO0EbSO
	Z3ivxEE01T18GiZsuO6ukBUX/cw2AW+mWu7R7gM9BX4haBy/HjzBb/+e6fMznknM/tWWZ1dw4Le
	AhYGjOIYjuiXTXIzKMcFaPh/DRauD5kxBp/zCrKLHFHljmnjaHegwtNW/+nZinKf93p1PM0SJ99
	y5kpPVPaUpROi9emhPG+rnA0m6iPZkOpp8PCWc9jEIIOtt/VtbdX55u9iIQsgFlei7U2epUNXPJ
	NA4v7mReT/fE5azDH7TLgimxWWm5g0hlNwgNxDt0VErXUEbMZi2XrYTG1Cx5g8UGCqJ4OAI2p3h
	+JPrbWmuIEVMtK3zX65I36/xLDfvbGz3vUSepN9ddehWmtQ74clQTyBeZmDBUMisx1FwM4z/El1
	8/N31sDwormfrx9/lJrDD5uO969Lb3AM8EggQu5JSrE03OcSPbHngvqvnbVUgk8kEFLne7gWhw2
	XG0RN4405WON4eF8F/Qy1mfotmxNfF/00cFkl/uZE2pkewr0UMTADZuwi33DeQ==
X-Received: by 2002:a17:907:94d5:b0:c33:923b:ad51 with SMTP id a640c23a62f3a-c59ea934c87mr119638166b.45.1797942621596;
        Tue, 22 Dec 2026 04:30:21 -0800 (PST)
Received: from dev.Default ([2a0c:5a86:4d07:5000:3c0f:a5ff:fe86:2946])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ca89sm242218466b.68.2026.12.22.04.30.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:30:20 -0800 (PST)
From: Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>
To: Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	han.junyang@zte.com.cn,
	stefandoesinger@gmail.com,
	nbd@nbd.name,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH net-next 0/5] net: ethernet: zte: zx279128s: offload flows to and from WLAN interfaces
Date: Tue, 22 Dec 2026 13:30:18 +0100
Message-Id: <20261222123018.594250-1-isasmendi.agus@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20261215074111.741074-1-ghahramani.navid@gmail.com>
References: <20261111144426.1321237-1-isasmendi.agus@gmail.com> <20261215074111.741074-1-ghahramani.navid@gmail.com>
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

Hi Navid,

Thanks a lot for the review, the tests and the fix.

On Tue, Dec 15, 2026 at 07:41, Navid Ghahremani wrote:
> With the AP as a port of br-lan the stations send to br-lan's address,
> which is in the table, and your patches work as they are. I guess that
> is how you tested.

Yes, I tested with the AP in br-lan.  I'll fold your fix into patch 4
with your Co-developed-by and Signed-off-by.

> Towards the client it saves nothing I can measure: delivering from the
> ring to the AP seems to cost about what the software flowtable costs

My numbers were against the CPU path without a flowtable, I'll add the
software flowtable to the comparison.  In that direction the CPU still
does the whole WiFi transmit, and it runs in the NAPI poll of the ring,
so I would expect it all on the CPU that takes the ring interrupt.  That
may be the load you see on CPU0, but I have not measured it.

> in hw mode TCP from the client had 25 retransmissions in 15 s with one
> stream and 100 with four, against none in sw mode.

I have not measured retransmissions yet, I'll look at it on my side.  If
you run it again, does tx_busy in wlan_state go up?  That counts frames
dropped because the ring was full.  It was 0 in my runs.

> I think the reference has to be taken inside the RCU section, and
> netdev_hold() with a tracker would be nicer than dev_hold().

You are right, I'll do both.  I'll also refuse an interface that is
already being unregistered, or it could be bound after the notifier has
run.

> Maybe the WLAN part should get its own Kconfig symbol that depends on
> CFG80211 and NETFILTER_INGRESS, with stubs when it is off.

Agreed, I'll do that.

> The marker in skb->cb[40].

Agreed, I'll look for a way to do it without bytes in the cb.  My first
idea is to deliver those frames with netif_receive_skb_core() from the
poll, with a per-CPU flag that the hook checks.  I have not tried it
yet.

> It only checks that 20 bytes are there, not that ihl is at least 5 and
> that the whole header is inside the frame.

Will fix.

> Is there a bit in the descriptor that says which layout it is?

Not that I know of.  In my test about 100000 injected frames came back
and all of them parsed.  I'll count the two offsets separately, and if 2
never shows up I'll drop it and the guessing with it.

> Two small ones in zx_eth_rx().

Will fix both, the constant and the dma_rmb().

> a small hash table would do later.

OK, I'll leave that for later.

> did you ever see a tagged frame go through the ring?

No, I have not tested VLANs on the WiFi side.  The hook needs one more
check there: the stack removes the tag before the ingress hook runs, so
a tagged frame with the same addresses and ports as an offloaded flow
would be injected without its tag.  I'll make the hook skip frames with
a tag.

> When you have a version on top of the new series I will test it again
> on my unit.

Thanks, I'll rebase it when your series is out.

Agustin
