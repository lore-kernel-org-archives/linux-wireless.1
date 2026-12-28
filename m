Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482260;
	b=SWbdgNFmL9e6WKCo841GdFM2KLW1xAVnRsVo0LkidsMb84vraCIzwPIOplBiKxu0JwXi
	 +HIviereUxZhcL8xvTBlC5GtpR5M+9JCj8aAuRQnztTYMmIyl5+nrZqlOXA4njCBjdZf4
	 1YUVqtFcTZ0M9VCKsrDYymMNLFHjlPk9GWeQZb8D9+eE2kM/JHn8IMb613UcY/BYE08ly
	 eU/wT+aXb7dD9TJTsdrqTyNXqYZG5mwtg99mrcQ/Oq3QNk5BhqBDS8woYoAK4h8iPngWV
	 p0dQrbuBSQy2DZ4KFROgSHAamQMduJ6YDYl/yeQ8yTgrrGd8A9rfEqhPKt24Gjx1/8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=FSWK3m2FT0cUtRZ0XvwkoNSaQgcWCNc3R88xnIDz0JE=;
	b=M0qBw5F6kQkeRAsqZTJr+qOqdYKXDpxR3tNuvwWico5q/OJzHXVO62zSntinsZ6rSl2j
	 bELfOO1RYXCoOm6Qg6uIpI7Zf2Czww8bSR6If1Jcqg9832U+irYePklvlsEgAVYo/KVER
	 nLMaKzhxrQDcaMqJ+aDeh/ppyNxTNpNvwoYRhdqhKefjoWp9YS0rMGEfoH6go0gZQP5nU
	 Z+z74/UMiswI92jy0R4OOXmQvCEkjBJQNN7qzE80YeZB26nIax2ImQg+Aju+RVf03Hc6p
	 km3UU49qsrCNo+Vmh/YIn1lzVUhN8m4d7vmr+bfw71xt/VLU339Zybfd8OtkDmDTaxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rwR7SueP;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 629E1606A335
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 18:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 629E1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rwR7SueP
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6de557d8bbcso722650a12.2
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 10:24:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798482259; x=1799087059; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FSWK3m2FT0cUtRZ0XvwkoNSaQgcWCNc3R88xnIDz0JE=;
        b=rwR7SuePQZDhQuzdB5bAdvtaDFV8XxSd2255uySVGkeYrSaMXFJe1MTu1zUvyTYjun
         mReOnY3Xc0lymrpBFPcLv0xco8jYPKn5kM8i/tIhLOuOJDAvUdKetXE9gZl5g7X+s42h
         zk35yRKU3DJ6NvD7ld/NuDmB7MpTti4Oy4KKoAmm3vxCxA5zG4oqkd3Tgj4vmoE0fmGH
         IB7uTG6D7K9pSqFWj5e+gi27S+mWdRS07xHa+mluRI4o6H3JJRnbAhk9wBzuPUBGCs4v
         bBUk4BUE533c9j7fbUcf+yosbSOuUvQvHbU96oLBXPToEfalT6Odp3huR2eAzwfNzN73
         ruCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798482259; x=1799087059;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FSWK3m2FT0cUtRZ0XvwkoNSaQgcWCNc3R88xnIDz0JE=;
        b=Pz68V+75kllZRrAybzBbRiplecZ51BsoobklWF3mag7hjbr8R3WCrJbrd+yaeidZ7L
         9UveYISsuyfyG9uvsKeOGO8o22XG3HMYwbAvkAjaZFd3Qg1P05/EQJaMY4D6QjHUSCkR
         51BK7cr9/SD5vF9ufmV8jHKIIO7uElXgMNwgwOtRRBqLRaDB65jTIoMmoF/mN7J8x4Eq
         9LTKNYyFapgr3o8SSTnc+It+ShekDTiBjEPOLFcFJ7aTRx/yERo/8n9qN4Tf3gANLDB0
         Q4pbOOjdsj5YUBnqShV7XFvO703AmOAKqX7M7YYyMxZmke63P20UbCEdo2L74t69X9zf
         3IaQ==
X-Gm-Message-State: AB4q+uHJhVfzK0q4ZB3GHI7OLXnMYZ9jDZWjuXbszbFWCBjAKTCElHHG
	hFrfjyY9m26nSlF1QJOsgKs8hujpDLiaI24TV3lLuxIp6bvUUi0/8vQajbpZtVirjA==
X-Gm-Gg: AZFdTZdxz9lzDAXRqeEid03mFJVXuvde2UCk9xwwswvlLvLSHlcpCEBP+5cPxXi5G4I
	dBs/NoanXELeKgsj2jcsLt38ldqmzpkZP9bRPqBpZXIY1UxnJGG6ViwDP3YSbwYzXqiZXCLfVs2
	ZTnGYFM3Yk8Fp5DIqk0Lz/Iaefk3Hs8AtFQRJQEUxmOhLtIUYOxxgzfmfEUCRi8d0LnxEfqCthT
	+H1waEW/jvotLMyS9baC2GbvZjbO1qnFb5xrwbcJBbVl5ru/ZxjlUast/DcCWTkYf2uVI5BfN2h
	6I6319MNs7u+ah8aKts4qw5BRO+oznTb7JoB1bvQJ8c5hdbbZIfAAA6HcEYoreLOQCwS9K+2fuW
	lsainJASyhHuPBtl0Tpi9OEP8EpBCbyzKmGdGAJcS2sj7JarrvU+0uV5r0z+2d87WIhJOHno/f7
	yPbxT/FRSV15q04RwwX8+Od3YDwq8W8JJiCGJi9FGxF1UEHKD2pn3jJB+gXIZ4Ewu0TV51CmBM2
	kr+q9kMDXGhTXHwj2UQmJaw+JfPfAAFmjokT3V1Hu8LvP4m25LxNqs5ylf+qsiLcPWa3pFm5XPA
	OgxUEea177eMfSYGgB8owZh13OZAK/LRYg1VEAtH4nVUrL3jc6NKnc0497P7+aIppbrDv5J51jQ
	jWUdodOZwO4YuDYpVa1BK5YejqDyzXrHlkAydGwVcDR7D3ZdCk0T4/hAtsSG7wK9FMsn07W9MuK
	GEs4nWd19epHG2lRwfVzefpgybU6wjCzhxA2vu066sHajRUo7P0RrCMGLvFSl64zIyKz5fu615X
	RKzbwBJWnP4ErlsO6ujtTbKbOoePb1nXg7tuUITKZkc8BdtEReZZ80ZA3kstIfEx/TGzlI/f/Zr
	zBSvbr29A3ZGW9lP/knqKTqeRXHbGQ2I6kiFfKJyN4oHfys6hE4VSx7rUzOANw==
X-Received: by 2002:a05:6402:2423:b0:6d2:8b03:9c60 with SMTP id 4fb4d7f45d1cf-6d2ff9c76c7mr10436197a12.17.1798482258605;
        Mon, 28 Dec 2026 10:24:18 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd951383c.dip0.t-ipconnect.de. [217.81.56.60])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3cc504376sm5433344a12.3.2026.12.28.10.24.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 10:24:17 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	baochen.qiang@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	karthikeyan.periyasamy@oss.qualcomm.com,
	aaradhana.sahu@oss.qualcomm.com,
	praneesh.p@oss.qualcomm.com,
	sriram.ramachandran@oss.qualcomm.com,
	tamizh.raja@oss.qualcomm.com,
	kvalo@kernel.org,
	john@phrozen.org,
	quic_mpubbise@quicinc.com,
	quic_pradeepc@quicinc.com,
	quic_vnaralas@quicinc.com,
	quic_msinada@quicinc.com,
	quic_ssreeela@quicinc.com,
	quic_bselvara@quicinc.com,
	quic_jouni@quicinc.com,
	quic_rgnanase@quicinc.com,
	quic_cjhuang@quicinc.com,
	quic_mkenna@quicinc.com,
	quic_murugana@quicinc.com,
	vitor.soares@toradex.com,
	aishwarya.r@oss.qualcomm.com,
	reshma.rajkumar@oss.qualcomm.com,
	ooonea@gmail.com
Subject: Re: [PATCH ath-next v2 00/14] wifi: ath11k, ath12k: TX completion and peer lifetime fixes
Date: Mon, 28 Dec 2026 19:24:16 +0100
Message-ID: <20261228182416.247483-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

Julius Bairaktaris wrote:
>   wifi: ath11k: send the queued management frames of a removed interface
>   wifi: ath12k: send the queued management frames of a removed interface

Please do not apply 13/14 and 14/14. The others do not depend on them.

In 14/14, wiphy_work_flush() first runs the works queued earlier. If one
of them is ath12k_scan_vdev_clean_work() for the link that is being
removed, it frees the link, and ath12k_mac_remove_link_interface() goes
on with it.

In 13/14, flush_work() can wait behind reset_work on workqueue_aux with
the RTNL held. reset_work waits for a restart that needs the RTNL, so the
removal hangs until that wait times out after 20 seconds.

Julius
