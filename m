Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311001;
	b=N+4JlBnqh0TPpmwFUeplpmnwsyT0FEpcBhdcQI/FhLO29Eg2/JROnR5MaXYcwhDgbdDQ
	 JRa8iYd8UM/96w74yVY7tFdm7GDQiEcAmEKX+I4lP0kIc3gPppRFoA/coPFionbfN4IS7
	 izVv/3shzrQfa91k4mydYy+Q1oUw6Aek4r0q2FYS67vuQoOkLVaG+5qDURx7mE+G+y0pQ
	 7HIF4Kq6UjuqMXLiJbkdjwWDiLh0LZumoEGIbnLVGmQC/DqCbwb6DWycL/DwHMyrFo2oE
	 ZknBefkInjeWy2G6I4JHOp89Tf0NNZIsu6X1jD/HWuLukdJvL3w785o2MWdn6pB0qIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lVp0L7UN2u46SBJZE4tVYGxrltBW2NDkZV7FEO4cRuE=;
	b=ChLzo0CmUwgdCYHzF7vg6xG1RL5K/sv/wOWQQWT2rErrq3HTxrbnbYihCyn8roDtV1Pt
	 K5fXA6GI4ZPsz2JHEdsQz0aWULXrSLgkGyStVAuKAlve0iRn6fLujQU5MdKZEZrU2qTgo
	 z8diVlJ7BHOUV9YsC8vox7DNyG87ujlf396BPv5tetY+1tlVaUnD1V6ZVY8C36ark/C+Y
	 J8+bTN329bzVF52I48tbPj7fE4HfDqKMPedh37uZMXG4X+LWVkVYpN321ZnSpuy9WIJwl
	 Ly1O0lCBHNEkuZfEAqsu4QUH2cHl+Xj/SX07NCxY7lwix3EKIiP93TIxB29XnEixtwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=getfabric.com;
	spf=pass smtp.mailfrom=getfabric.com;
	dkim=pass header.d=getfabric.com header.i=@getfabric.com header.a=rsa-sha256 header.s=google header.b=Ip5Iv79b;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF1A606A32C
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 15:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF1A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=getfabric.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=getfabric.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=getfabric.com header.i=@getfabric.com header.a=rsa-sha256 header.s=google header.b=Ip5Iv79b
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so147392215e9.3
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 07:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=getfabric.com; s=google; t=1796311000; x=1796915800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lVp0L7UN2u46SBJZE4tVYGxrltBW2NDkZV7FEO4cRuE=;
        b=Ip5Iv79b4aeOwFYwomnwUK0tl+HXssoi//pbtNG5EAG8gmm7nscGiO3qA9ggcNtx4H
         P2ca6sWRgL6VhM2EwjbM4T7TQ/Nl6P/bVQIgw4v2b6xdkbjQQ+KHGYb0/YfgwfBKq3d4
         LSTQBQjJRuMmQzujjTjtFo86n5zCL1Cjq6JyJAYHSD9ZN7ipr7UobgnmpGyMnW42I2hu
         gmZMG1QmLCH/2KISISy8j7Kh2AvngOqJusSLRxQaxnLJz2Ituw+9tnN089bl7Two8gbl
         LB/d4nijupT1BaTcOrDAzJRpC4aKZl+3otShXWhtU7palcjpBq5xWidy2BPums2UpXdF
         HIoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311000; x=1796915800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lVp0L7UN2u46SBJZE4tVYGxrltBW2NDkZV7FEO4cRuE=;
        b=YptY7iKXSEVxugRnsaedPjzeTCBVMIJUJoo6wGaVqHas3XkYec0KxEHH7xILM2+Vzf
         +8ncf0s6eDDe5Z8fan01a3eqAxwHT/D5zYUA5jiUjGc3b0Agyk1bUlc2D7Hvb7wQxEGF
         9sJJxNis+BIYQ0vsqQkUszxANwfREEfC4W6edhx070gulvNv89aaAHpmBcZPomjqvv/r
         xwWw1QZTBJoMDyH6oF79xaaIPF4tZFii9WHyEGOjhELiJN2MkBJoFWGc4/Groz0BTJH5
         6mvdCDnt0fmgXNQhO4ND5FwtqNYbsCZjDdDOFr2z5exU1nhrL/0QLWA5h3B9oqDZFz74
         TP+Q==
X-Gm-Message-State: APuU4Z+NfTJnUSPICd+Koo+53ffhJocT8hdyi9EpYaz0OJFpr35Hpqfc
	4Qn1hR/mwy5HCSyxAyLwM78tMU2Pt8iVzVGrFzuQmMjdo9GVbV7NO+g3F2Pcb1IRa9GNfMpdPBt
	UQkGE/aY=
X-Gm-Gg: AZFdTZep8gQVfMEa3KYh89PmDK3SrIZfHdXOTjQ7G+zdp+RRDpAXaO8wHQ4/a225Q5M
	W/44wJgbxWe3TSh1n2qgcn0gLy0w3njVLdEl+NJkDN0t9G4DQ6Q24P7vAvGWYtCrrJSq+Cf08kB
	maeA+uh3W+wVTp42T0TOdMAuXIx8tTDZLnKvVlvOG9knKG1B3mH0TynpPg020R74MdwQ8VnmXY5
	2IkTzh/UYg6fWBKmNJTKfJUpg7b29BGTj9c4nu+Fk8sZamxEGRLI74vukr0pzeIToQhH7e6Km78
	tsLEvctGcYN++n1A51Sbw1Hm9yKEpnBF9x2cVb7nBqUo7Z3QJ55WefRPIl5rYlZDKIfNpB7bASk
	UhD2apTjnD5/0Qzmui95ByNyVGsEzzy1ZnYIrz/bSNnzO1R9sUuo8hF6+0dt0qQ5xiVYVpIxAQk
	BgGi1es69fb7sNKfgu2oBB9mi01g/UUtH55YUHva+4TzP7gpGhNi+8+aHZGEe4z95i3kcrnVt9v
	Fr2GZhZgo64XYvLvYt44feapjB7U8V0DEzDA90QT28Q7fil27n1PO3dUg3OxZYmNIL6lN7KlbJg
	wTmU2YMifHa7UpZ8ABTQIvxIU/A2JkzA/YbOKpSkurqbu+qWCAV6nIYUZhAo8HcOxzw2WAA2fcq
	tvOXuXUxUrhTp9wJIy4WYdOT1BQYNnCF7loUcE4/uvbLYWOgd
X-Received: by 2002:a05:600c:3b10:b0:4bb:db77:2a61 with SMTP id 5b1f17b1804b1-4bbdb7730b9mr91714365e9.22.1796310999793;
        Thu, 03 Dec 2026 07:16:39 -0800 (PST)
Received: from LeavOa-P3591.cs-robotics.com (bzq-219-36-178.isdn.bezeqint.net. [62.219.36.178])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0070470sm85145125e9.14.2026.12.03.07.16.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:16:39 -0800 (PST)
From: Leav Oz-Ari <leav.oz-ari@getfabric.com>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Leav Oz-Ari <leav.oz-ari@getfabric.com>
Subject: [PATCH wireless-next v2 1/2] wifi: wlcore: don't report -128 dBm for frames without RSSI
Date: Thu,  3 Dec 2026 17:16:03 +0200
Message-ID: <20261203151604.52088-2-leav.oz-ari@getfabric.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203151604.52088-1-leav.oz-ari@getfabric.com>
References: <20261203151604.52088-1-leav.oz-ari@getfabric.com>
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

Some RX descriptors from the FW have an RSSI level of 0.
wl1271_rx_status() always sets the sign bit, so these frames are
reported as -128 dBm and end up in the station's last signal, its
signal average, and BSS entries built from received frames. Before the
commit below they were reported as 0 dBm.

Set RX_FLAG_NO_SIGNAL_VAL for them instead.

Found while testing the following commit, which makes mac80211 report
the last RX signal right after association: on WL1807MOD
(FW 8.9.1.0.2), signal_poll returned -128 in 10 of 14 reconnects
without this patch, and in none with it.

An AI assistant (Claude) helped analyse the code and draft this patch.

Fixes: 5d6af28a2d24 ("wlcore: add antenna diversity reading")
Signed-off-by: Leav Oz-Ari <leav.oz-ari@getfabric.com>
---
 drivers/net/wireless/ti/wlcore/rx.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/ti/wlcore/rx.c b/drivers/net/wireless/ti/wlcore/rx.c
index 4d6f5a047..95c7c00b5 100644
--- a/drivers/net/wireless/ti/wlcore/rx.c
+++ b/drivers/net/wireless/ti/wlcore/rx.c
@@ -69,6 +69,10 @@ static void wl1271_rx_status(struct wl1271 *wl,
 	status->signal = ((desc->rssi & RSSI_LEVEL_BITMASK) | BIT(7));
 	status->antenna = ((desc->rssi & ANT_DIVERSITY_BITMASK) >> 7);
 
+	/* some frames carry no RSSI; don't report them as -128 dBm */
+	if (!(desc->rssi & RSSI_LEVEL_BITMASK))
+		status->flag |= RX_FLAG_NO_SIGNAL_VAL;
+
 	/*
 	 * FIXME: In wl1251, the SNR should be divided by two.  In wl1271 we
 	 * need to divide by two for now, but TI has been discussing about
-- 
2.53.0

