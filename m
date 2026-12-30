Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626653;
	b=FB8vDSOPyU4H5Dec/VQ6Tdp26V2RP3jUvbWrQpM7yytelGJvGkr4ucfL30mLVWGhvpqX
	 H7goV82rOd0JExELemzNKhQN07JmkjB3xb65FZGZDDKD2E/N9BO8HcoNJXW+apeTVn0cC
	 1BaptuVmgjn/h4JinZpDYnb6u28FOGQgw7oh8xmuYWyYM/2QRZPiG85JWBoqfUhItS7Yi
	 06gFooRYTYHDMkLtRED3lzjXyiuUdMweX0ykPhM9QRhOwMtN3SIOmoJi3eeinBk3C3AcV
	 +BGWX2ztT6E5FvLs5H8SJZDmk69AkIExJst7cNYm2JTfKPAjduVe4z4qBBP7Qp4xspQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626653;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5IuJ8K4Zyd96lmIjlf3vhXNkkO4LbRwv23SMYNrxreg=;
	b=0RRE78/rDaYAKYJmfVn1idTtBDVxnl9+mE8wnlLcwuUK84PTHR/ZIzZjIHraFHqe+ZoC
	 ajuOm6lu9jYCy++qY0nhT1wur/sDTxvhInCruPVPIZrO2/Giz2j2MaCiG5Do/uj87Lgo2
	 SOhCUWXiUKgzHnHfdwsuJ66eeeRX/Cf7xxdVgAq5RERkZNFo9pQAhrBVvNVFTOIuc3Q2W
	 yuqu+Dt6dAmJwhclCwJZ7tXFTnEkC08J9muKjqD21TtFow10uVz26HRWVXzIKatGrXkaU
	 d4jUgK4kUIDW+yjJaZFYWGFnyE5GC2qRrXtLvOvgYk+Rc0bg8NiEYQg8me0Re3XUsyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u5NAqiDk;
	arc=none smtp.remote-ip=91.218.175.15
Received: from out-15.mta0.migadu.com (out-15.mta0.migadu.com [91.218.175.15])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B28A606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 10:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B28A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u5NAqiDk
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Z/j4zrU1fnq7YJtsknN50RMQDN+RKGdoUvm+69FYQpQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798626650; v=1; x=1799231450;
 b=u5NAqiDkRSIYSKnP8LSJvTxKUhnllAqT6jShmAjGvV3nTGsKEpPv1WYtLEHru7SlZtTqNoNy
 Eu79lBr8k1lE/AS10VBvwIxFoHDWUBd56By11UdxXfTS2oJEBArZp6OanMYpxDv0dn2Nloj+iZB
 Iu/Rfv3/heH461uJW+00J9IY=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 11be949c265fb6a3;
	Wed, 30 Dec 2026 10:30:40 +0000
X-Mizu-Trace-ID: 11be949c265fb6a3
X-Migadu-Flow: FLOW_OUT
Date: Wed, 30 Dec 2026 11:30:39 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: linux-wireless@vger.kernel.org, Ho Jie Feng <hjf3108@gmail.com>,
 pkshih@realtek.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_rtw-next_4/4=5D_wifi=3A_rtw88=3A_?=
 =?US-ASCII?Q?8821c/8822b/8822c=3A_Report_LDPC_and_STBC?=
In-Reply-To: <20261229124921.699650-5-hjf3108@gmail.com>
References: <20261229124921.699650-1-hjf3108@gmail.com> <20261229124921.699650-5-hjf3108@gmail.com>
Message-ID: <711A414C-6262-4202-AE98-27D154033884@linux.dev>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Jie Feng,

Thanks for the patch. Two comments below.

On December 29, 2026 8:49:18 PM GMT+08:00, Ho Jie Feng
<hjf3108@gmail.com> wrote:

> RTL8821C, RTL8822B and RTL8822C have them in the PHY status.
> Short GI not implemented because it is not known which bit they
> report them in.

I noticed that ieee80211_alloc_hw_nm() sets both of these by default.

        IEEE80211_RADIOTAP_MCS_HAVE_GI
        IEEE80211_RADIOTAP_VHT_KNOWN_GI

So for these chips radiotap still shows a known long GI even when the
frame used short GI. This was already the case before this series. I
think it would be worth addressing separately. The VHT mask is also
used for TX status, so we'd need to take that into account.

[ ... ]

> +#define GET_PHY_STAT_P1_LDPC(phy_stat)                                         \
> +     le32_get_bits(*((__le32 *)(phy_stat) + 0x01), BIT(29))
> +#define GET_PHY_STAT_P1_STBC(phy_stat)                                         \
> +     le32_get_bits(*((__le32 *)(phy_stat) + 0x01), BIT(30))

These are the same on all three chips and on RTL8723D in the previous
patch. Maybe put the two definitions in rx.h so we only have one copy.

Best regards,
Luka Gejak
