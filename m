Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079225;
	b=4VG5iTXlrG6iwzgjxGVOhrWNWNAjAXLS7a2iQNqRRW5rXs0g1XgaffcbpoP1z/BusdGA
	 kD7gRKpdnscafof0W2y93SlShYTxeM77I967pP6cprPHy9X+sHNrKn/uTPSLOPS+rSXVp
	 furZdyxlGSmHadz2gx2YvFWyQ1xvLbq+l1WZ2Q7nnp8tP42ztIivfxZ1XbqQ1OOAaLX15
	 N+E1RXPKQ5E60kwaESN79zLVT+OyLWGNeW+Eok+ecQmYqoQfIyQlsTmCjb2z+AffRT1ND
	 WMaBYIRgWCZFFW5xTS0K9t3++aiVfi7opwwyadPlD0N3qmuTMSUXKKtJWTf3RnabOTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dEye92UdeKyLkwfQiTootz09mETST5QXTH2nzUpK8rM=;
	b=obenXBw6wkO6g3cfrEmN5hzEAuxKqX3Sn1Iz6Fjwi3izgZKIGyirXpZgjAajA7WmpptZ
	 YWOj1haGkGKFKyfQs0ZTFYUKMUnRWrOA/dO5r++DZ7q7edMm5HUWQL2Zde1/EyaQKaK4c
	 fB5obV/RYQ2wpvfZVz1B+XNwRoXtutj3EDVSRB0d/6KCTAyLhX6+G7Nwe7o5pR9PWSbw7
	 a5Uxm2wDeOeqDzCRXt/TUClqOhNNxcTt9RyllBB9ZcQHKuJGgM13PJlLEWwuYp8YmFENx
	 sCGVu/VMtGxZ/fs+p77sNd0PJipRU3BbvVzIeiDZnKQvy+nBsucln8dR3s311oz1Rgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOdQVO6E;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B6E606A31A
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 22:53:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B6E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOdQVO6E
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso79443635e9.1
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 14:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796079224; x=1796684024; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dEye92UdeKyLkwfQiTootz09mETST5QXTH2nzUpK8rM=;
        b=XOdQVO6Eg8MBp+aaUgL4JvCEnTYJ+U/xzpml+Pv22MLWBpcLubBjGJcjNfhigO7SAZ
         gZ2KxnhQXhrzGoe82xE4wk5pXx8H8jxEBsgU/2cq1I7/cf2773R1jLcs8yvW1wriI/8V
         3uRb1roGawQ3yaHsEEM0W4QhAo4R6ZDs7ngJOC2hFd5ZLBvb+wILCDZ9X9ESjszX1KWU
         jOaHu8AtP9rx8SxzqWukpdwWkGunQK+Tipg/Un23HcmFnG9a9JEPCz/9CMW1d66iVzi8
         EgdOWc7my6HitEj41BoblhUD6d8TMO4wkvnlNNiGOYYp58YN9/V3OcIckK6qDOii1qhl
         FbSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079224; x=1796684024;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dEye92UdeKyLkwfQiTootz09mETST5QXTH2nzUpK8rM=;
        b=BSugTY8VVPOGqTQVskNilMXu1sc/KD4tt1+0bNJS6fxVJqOmATYkxwOHbRk8vxbZxl
         3Z/ocRXXKa31j6vA4o+zd5ny/HyW2AhZrsgnxp8nSzMY3PxDqfW98Hoo7YLs3n+NNBGu
         F1+sbctRS3/djKtP+JapogH2gP0V/ZzS5xcY4w06g8N+bu3JoIYu2OIfGyl6zoBkP0O/
         Q48KBpwS+HjCTBFdsAnyswEYxb7FBCtLft+4M6zQoo8BEQdQ2MPXpnOP053reyWVe2ml
         ZOICFDrvbGukBVDe2kMBK9Jw5nIDfvu9WkrA9q6H4a3L9YI/tczWjHq/SgSwVQcjjtZ6
         qfsA==
X-Forwarded-Encrypted: i=1; AL+hErEKf7zH9xH8Ys49atk4y1BjD60J8IZ+hdT1GuHn44mQeoAM6VmJuhrw0fARsF5UmdCkemXqDHfzXJLVZ6b8lw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+Is9rx8ZYQ0XzIhxIg+zmjkfb4opzTfewx2RY1oWRsJ3wuTyeV
	Q7TQ2DRZN/tyE+2JsxFPDENm9IFOpcC46QdIuEOyC+Mwubl2BxLWlME6
X-Gm-Gg: AZFdTZfQzO4du0YrMa1gxMoKRbjF3z0liN8loc42tkg4lMeMxg9vnW0jqLOHE+5XCB0
	i92PmRMsKEsgIxnxufeNsslYZmJMcRb9+2RdJGl3CORikMXZ8jolfESMzaaL2oN/Ul8bShGMm/X
	PExEL10oSd2jC/+Nx3K+Q2ke9KHEq+zGSaoLOU/IQaUPDMMYkm728n41NwUNHsCFBVrae1Tlgfq
	XVH7P5uHJph6SzMNI17HN+Mr11XTjze3RFw7PeW3s67eqjdzfXGCAOKEHecjOw/diiKAzN2fyPD
	fVpGSxWatmWlAU4Ap/tYs+2p9v98ft33TzmmOAsPJ/DcGV3JAdY1lsrRDjDSPhTIyMjd4FF+UeA
	XGnI8rjqlOCRTsdZ/YrmuN94k37D5SqmW39A6MneoBKffQdohJUweqAYk4NblU7Tw7PaxqWKrhg
	1E74sOlVjSngTnY266PQOzKKGw54r2QEh+MVPpluOFUKlXE9KqVeVaKMXlbYd4SlfO5qJ9rlHGX
	lL3Ak0XrgaZxCTB6ePqt5y1TUcHXUW1eeYsQU/PRIrLsOh0d7fGprr8eSWYaUU47vkWbpeVVrqJ
	jqKrkRpAQvI6V/+aIUxbqu4bAL4ehgSNb0edZZ81qf6iXkDUG9ott9kgw5UGFRBmGmE5cPxGIEK
	xxjUtOXES61GVYSIdpDym
X-Received: by 2002:a05:600c:848a:b0:4a1:fbd2:f689 with SMTP id 5b1f17b1804b1-4bb8880993amr659675645e9.7.1796079223687;
        Mon, 30 Nov 2026 14:53:43 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc98e876asm65650485e9.7.2026.11.30.14.53.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:53:43 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Jeff Johnson <jjohnson@kernel.org>,
	wcn36xx@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 1/3] wifi: wcn36xx: set RX decryption flags only on encrypted data frames
Date: Tue,  1 Dec 2026 01:53:41 +0300
Message-ID: <20261130225341.303658-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAFEp6-3t1sj+9ASvTX9pNKTEtao9tUMCZ7aYNZ8S8sG0NG+j-g@mail.gmail.com>
References: <20261128233157.966718-1-vlwwwwww@gmail.com> <20261128233157.966718-2-vlwwwwww@gmail.com> <CAFEp6-3t1sj+9ASvTX9pNKTEtao9tUMCZ7aYNZ8S8sG0NG+j-g@mail.gmail.com>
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

Hi Loic,

On Mon, Nov 30, 2026 at 09:59:58AM +0100, Loic Poulain wrote:
> Does this cause any user-visible issues, such as connection problems?
> Should we consider it for stable, with a Fixes tag.

Without MFP (patch 3/3), it does not cause visible connection problems
on standard WPA2-PSK/Open networks -- 4-way handshake EAPOL frames still
pass through even when falsely marked RX_FLAG_DECRYPTED.

However, it is a real security issue on current kernels: because
RX_FLAG_DECRYPTED is always set, mac80211 skips the plaintext checks in
ieee80211_drop_unencrypted() and ieee80211_drop_unencrypted_mgmt() even
when a key is installed, so injected unencrypted data (or unprotected
dual-action management) frames would not be dropped. Once MFP is enabled
in patch 3/3, it also breaks software decryption of robust management
frames.

So yes, it seems worth backporting to stable with:
Fixes: 8e84c2582169 ("wcn36xx: mac80211 driver for Qualcomm WCN3660/WCN3680 hardware")
Cc: stable@vger.kernel.org

Would you prefer that I add those tags to patch 1/3 in v2 of this
ath-next series, or send patch 1/3 separately targeting ath-current?

Thanks,
Vladimir
