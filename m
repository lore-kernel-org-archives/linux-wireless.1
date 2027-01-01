Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798763949;
	b=cpQbsIIKBEaA9kGj5nslQXPD5ZAo3G9uK9rihbT1pbJLOp1jQFxNF5FeKVpDIXmSN7mB
	 QzLCg8aTn/kQGjxF3I9nCPv2XGo3cW0C7o/PXG9dAPKMu1ipA+H8qTkYNwy/MTc2LiS0V
	 KZDws/qL4Et9Ln5f+0cYKJCnya1woSaSAgY57N0cLg/w3WDOeZdiAll9xJLsHJyjxMp1J
	 nRxcbEY7ILxIx+s+SkQUtolfhU1S5OT3A1XSMxr10ChcJ3j9MCRfClz0onYcdcwAUoaq7
	 Oo5BpHZEg5QwfVqroy+6NMxf9JEQFDiPe39YyaPJICquVYpmYQZ2raC+rks1KaAYj+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798763949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=C+pHBk8XSuXgbR9qEvF+4HxyMxamOM0aVmeXMT9K6wU=;
	b=wue7BEptwKFClKkkF6g3H5IS/uE6tMsTiKJMYJ63tWRnxdiwcx0ABRienwMdl/n2EK5v
	 mKAsyB2jVFLbTJksQQZcAj1nfMFlnUIcwCHvbqY3ruPY1icvoNgzy9YS5agGZR5z9Y9Oi
	 9DHJGewGs4lNPumHvRlnnfJ1KmjHEVDdBbmMcjCDTOHakO9ngNCFm+REs4RdDwJcd+nVa
	 SOm00KXUqg2GyhIC0ZWEYuwLWbn6Z1RO+dMZx78xmwRnTT642XQgOrPX+h4VN1OdZfiJ+
	 LDyAHG3LI0pZBZkmV3/zDSjzsJ+yaUaN5SD3sEE8JXweTzfc03fAbaWx7dr6+B9KvlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJbUjtLT;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1A95606A68D
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 00:39:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1A95606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJbUjtLT
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so69354025e9.2
        for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 16:39:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798763947; x=1799368747; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C+pHBk8XSuXgbR9qEvF+4HxyMxamOM0aVmeXMT9K6wU=;
        b=TJbUjtLTOI0CxRdz6tK3/CZJ6+wfdY62iF7dj6Xb+qUW86d/rxfejnElgbx/0FXJBO
         FDk46A+ckQBN8SbYMqr9SmerY04LNvJEzC1R3tK+fo2a8FQVsC4Kmf71qRqALXIZUDiA
         ofGiXZC8A4si9ZSvNjXLYfMCFgZW+SxHc2upjjD/oAdT+xiLbri3WEbkcteIgroAFYNG
         q/pZplwr2zmyem9FxYzJfJILSf2dRq/fwKlJXno4W7hul4A5DMzXxgi1SGbPwqAKD3tX
         XkkT134CeeogueGFCgIE6zGXS8jPJNB5xLeoknjz6ZlRSjalmeu/v/PPGesz+o6ocsHJ
         CEfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798763947; x=1799368747;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C+pHBk8XSuXgbR9qEvF+4HxyMxamOM0aVmeXMT9K6wU=;
        b=143UTscIkiF2arWYW2zkZKwktWwJBazGvu//NBRx/LhfBUWZ9MMCF4PUumPgYTAfaQ
         t0tmb6aCeJcvLDASrIDmgcdSmZiODHNHifDLYWeBMxhUiE5nvR96FgcAJj/dpL0VoPga
         tQVTBTJaysOkG5sr/x11x1oYTUdslp10WzI4oTDw2gW/jWoohC6FAsR6U+Cfa7HXNDwl
         fn4ME5EY/tLBC3iQRU+L8XaeSj20foPs9epUF/jz1WB6fZq+XYP7YZhMWa1m7q5M9SRZ
         RSfw2nG0JU6/Yqg4xB7jiZimHrlvWRUrhvnB3+Je0if69ht3ndyALoai2y3NxxZzXIgf
         F+XQ==
X-Forwarded-Encrypted: i=1; AL+hErEfzznGHq2+RblYoYuLngfLmnUrZCk3RF26YMsY1XDHXuIIpSW/dPJTHpY6x9+lTuVpB7aeFb7xix89l8UZgw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHOGNzw9Ir2vrzuW9DKKFEpl5Q0six7Kb/kN9ctKKgZXuV4w0AE
	OXdivbilaV6uf6QXClnXEATvQWUrIdruyVdcmRfx8WgyKL96vAeTCCz9
X-Gm-Gg: AZFdTZccm3VRJjPx0QetxXYxQWYKD5q279e7F4UwerLQWNady1WJnpHvpygEKIegpyx
	g/AEYlSpFHtZ5g3dsG+F+pjGNH5pBi6VWGr2CEveyXiLPlgdUJu4HPadsO4TlrOoC450kmDvqnf
	kO2crKjo714PuTO8qFme+twPtH2eLJeJXMzLNLls5Vr2aCc0lWdwZptyQ96PCXSQ9EQC4gH/QG+
	9sM0mEX2Fl1peL+d+cbPZTGYxMrz4gVZfey1S4EDhK1IbLc15nWMVcC4VakXSRqAEq6zf0J0073
	iHYK+gw02pYju8egwyXflGjffGpBEsn3hLdLJZ/PYN2EleZ8dYCgze1kwAxtQbdVJAJUH/OlF/R
	JVPK1sYkW2fCEkuYx21fD3DCKxzKXXR799ckdEw9wwEJe5iAMDOXA1TDQhUz52RT8wwXryzto9s
	IzZpNiIHB4v+8ZEg2VV6WzmQeZQzYbx2J+MVDfcB48mtgqI1m3vd2N/8XTV9MfBzPDfeGNb2T8S
	RBs3VpQr04UrCaJlzAoFcnmoMl+vag1R/K3Nzd0pUMs3BCthbOkDEVxZZD4RpEQvAJ1BBcHmKb6
	YOR4YFjiWIbexAC7KAzf1oQGlPyJmvPMwW943kCUlpF9oFC6hRCN/LtE1k+kVWy4m1oPcPpF1nM
	=
X-Received: by 2002:a05:600c:37c3:b0:4bd:cc46:8669 with SMTP id 5b1f17b1804b1-4bdcf8d62f3mr533475945e9.22.1798763947236;
        Thu, 31 Dec 2026 16:39:07 -0800 (PST)
Received: from archlinux.tail29d403.ts.net ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm907823515e9.8.2026.12.31.16.39.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:39:06 -0800 (PST)
From: =?UTF-8?q?Orkun=20Emin=20Sar=C4=B1?= <sariorkunemin@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH RESEND 1/2] wifi: ath11k: Fix the tailroom check when reassembling RX fragments
Date: Fri,  1 Jan 2027 03:39:03 +0300
Message-ID: <20270101-ath-defrag-tailroom-v1-1-b3a4af0e74bb@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101-ath-defrag-tailroom-v1-0-1a5d81b509ec@gmail.com>
References: <20270101-ath-defrag-tailroom-v1-0-1a5d81b509ec@gmail.com>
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
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798763848; l=2102; i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id; bh=OtcVBshk7NnGPBy60JrjLIMoX01u54w0OazPiTapzK8=; b=5beAIv/98DgXVb1bSxIK9iIoL8K0XGBxYdG0aSXiXWqQw6Z047qrAxbzvVxRx6Gf6MFFTKfWH DcFogeUTfcaAGxwRNZ++YutKgFaEYDNVMp39fviP+c79f/SY+IE/Lna
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519; pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
Content-Transfer-Encoding: 8bit

ath11k_dp_rx_h_defrag() expands the first fragment when

	msdu_len > DP_RX_BUFFER_SIZE + skb_tailroom(first_frag)

and then appends the other fragments to it with skb_put_data().
msdu_len is the length of all fragments, the first one included, so
what has to fit in the tailroom is msdu_len - first_frag->len. The
check instead allows for an extra DP_RX_BUFFER_SIZE (2048) bytes that
are not there: below the threshold nothing is expanded, and above it the
expansion is still short by DP_RX_BUFFER_SIZE - first_frag->len.

So once the appended fragments need more than the tailroom of the first
RX buffer, about 2 KB with a short first fragment, skb_put_data() runs
past the end of first_frag and hits skb_over_panic(), unless allocator
rounding happens to leave enough slack. For example, a short first
fragment followed by two fragments of about 1200 bytes each: every
fragment fits in its own RX buffer, but the reassembled MSDU doesn't.
The fragment sizes are chosen by the transmitter, i.e. the associated
station in AP mode or the AP in station mode.

Compute the missing room from what is actually appended.

Fixes: 243874c64c81 ("ath11k: handle RX fragments")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b343..73e6c4e204 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -3387,7 +3387,8 @@ static int ath11k_dp_rx_h_defrag(struct ath11k *ar,
 		msdu_len += skb->len;
 	}
 
-	extra_space = msdu_len - (DP_RX_BUFFER_SIZE + skb_tailroom(first_frag));
+	/* msdu_len includes first_frag, which is already in place */
+	extra_space = msdu_len - first_frag->len - skb_tailroom(first_frag);
 	if (extra_space > 0 &&
 	    (pskb_expand_head(first_frag, 0, extra_space, GFP_ATOMIC) < 0))
 		return -ENOMEM;

-- 
2.98.0

