Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977545;
	b=KCOQ1UfjJSQFgjOaoFpDRsc6sfidAV/T5JSUPaCeR5RGn5cL5s5Yv8iqGxWxgLQcrdZ8
	 uqpl/mrtNPypZklFbvpgZlXk70R24iBX6KBSyuA1DolmIS68bu64rSshySIzht9FtFYcO
	 wkmsBEUsKzR4gG234AqUJbsA2Qv8c/a/skscq6GcQP9z5Sz+uZarACsoA/tBJUTPNuEBF
	 pOE+Gwia0IrW1PxHKLOSquzd4enwc8/FX0NFPoJbQby9kmWj/NX1H6zXXNr0RYgObW9yv
	 QkuaOpnvAsm1GTIAScGDSnMp+a05Lk0ppKQVI2ZgRO4Rok3HueqD/+T+k2K1gkgX3yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bmkbW9n0neOFWmfSrtMF56Hhdy5/LMpiEwnDBVHNWHo=;
	b=e1dWEEh5r46vamS7CCA5NGKwW1iMmsWXGSJovB82Hoh4t1G05afZ/2JSaRsFSxmyo9yI
	 yqUyhO3HSsUp2eHzNPZSimjvV6pAfo9u/AzITtuCsfukGPiB4nhqMq14P1z/NZB8W5hpM
	 TU3HNL1tSWs5lKb3Au2cB23UIJXj9+Z9UeUCkHToaH3FMZjqYqnp6Ek83hveZbSt30FUG
	 Zujn92MU5yg8pegPMMeawCo18aDNrg5hBhjq122EBWza+sgAAd+qd9hdW3HaAhAlcStZA
	 Q7bYZ+iae0wQaVdlUAvxval+rSMMYGYBDDFmNfYMaDqpU3JJVg58r8gFOHZKJrfwV+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=CSWuJLKr;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D33A8606A33A
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 22:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D33A8606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=CSWuJLKr
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c526cd606f0so184502166b.3
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 14:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797977543; x=1798582343; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bmkbW9n0neOFWmfSrtMF56Hhdy5/LMpiEwnDBVHNWHo=;
        b=CSWuJLKrQk+oJwYKSvHxLoE9uhwfU1LKKS4wLwtD8bsum3InMT7fiieKTjD8dBsm1I
         EqrW0/tKq0RXoUIl0WBve65amCNEGp5CYvDqiTwL1U8kRpI0cOEizYS3eXG4+RSBwRVf
         t9rC/ZVk8a0JdTS7hRJB7PJjmTuUzqVt71gGdt7wfeFNc/AFPlsOdyI2nh9Ty3+5ZrTJ
         05mPMsWn0RbJ/nyNlU0NUYSfVqqUeZS0qtwNdbf/xNA3SSRIU9NRJJ2usTL6izAYeDxG
         /AYoG5huwEUI8ElvwwBoeF9+nol8m2nDuy7WrATCy6j3ovLD8FUIu9CXH3cx5Bp2KpuQ
         iBAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977543; x=1798582343;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bmkbW9n0neOFWmfSrtMF56Hhdy5/LMpiEwnDBVHNWHo=;
        b=LRFFDF5Zkgla/XTkjcwVv/Utnkx7EkBMe08mUzmesX9Svdq1iPExCwo7ni8tuZLjLS
         2wQUUy6XGLWxgNVq6cIwtSfz1e6A+W+b3Wlk5XqOXQsTQWDbKfP7te/Q7L7ky16t7lnZ
         f/1G7UIZJliLmXmTZDw1vkRwE9bVhIflycV1j5KqT1LURtOVXW4B9xZmoRUFDbIHOTIm
         oM2CT4PdS69u4XuYX5iCdW7MdMWKddLGabW3PLZKrwF4ifFRWHGFh2qEAr9OvDRRreVm
         PbgCllLlFm7Bvp3LKPrK4W5bRxfs4Xh0re/OufMaS/qvu6k8esoCIb/pDX2vHw2yrg9p
         WrgQ==
X-Forwarded-Encrypted: i=1; AL+hErFPJBeJGtYm65BZUitEb2Jk5da5Y3SfVZl0qXU4GDXoQYI9X00x1XfvjWQXeGlXhI65NUO1dmc8vTjPY4hdGQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEA1PwMnTWP7kW2dnTdLX1JMAgrBwGzcYELI2qg4faam/9UoQXu
	NVCWIBJX7klScoMR39UP89nl375++k8Jf6EmjMfCavq+6tdGshtW67iQ4ygHnSq8SQ==
X-Gm-Gg: AZFdTZcmrshcVDDPkb4cKoWlayZo42oZkfpcA+yk/qm2CiHtsnE9kGku0cJqmeuGNzs
	vfooX6h0xDsW8mWYoRBrTllESCujpK1/GaKpfKYc2RFq+ZkJFEUnU7fcJRUc2QJ5qNnfiOBC5J5
	odEEtEyyUrqvBKY/4Rs++W9dP8HLGt/pfeI3IZ8V3jPu6XEr8OTxqTYGor2HlZjjTaC5QnIVTk9
	GtZGSb3/WYUpEDKcqb4A6nVGvr7FCSgTijS3Aip3RB9a/lLneSRBqk8VECE7X0NK0NNMoTbZtk1
	v8BCJ+HsQ2g//vi58SHyPWY8nzhFPEYzWOZkJxQv1iDu1gE8FJwn3G+2NlQ8aoTwxlbASu89Nh9
	4WVoO/e+9hznfvdTkrjEDaFCU526OTqDCAX0rjA9IWVbNeYXduhalFSyLC8D/YQQE6IWXuEBTbT
	gyEYpUrVozEA6iR1gNqe/7NoeoTH0TJ7otPQPMERwb+8Mu1MxW3IVFJwL3wC8nNFJOdZuGqArOH
	IOkKeOcIBKyKYpE/0r+j73R1ByVTsH7M/Tw3Prvca39mtN0UkW478HR83tfmJrZ3WUiCMo/YlCP
	RRAV2IIxDRecjWgjPZkKgiy0g3wLc9W4RaKAhsOGT2eZ9HF8VjPXfnoPCRBtHfEBS/IXtWUfCXy
	frcj51UDRJTl4Ih7c1KVJu5Y6D6tOMTLci2PtrOQ+9fd4KwjpidDlb42hRLcx6ri7UgGL38oBe/
	t89OaEPHUzgl6lRenRWnQnmWWM63jl+1X+QTu4aucTXxtXO4/NfxqSGb4hzW25qgNOmkYLGRRNa
	FI/CjytfuwwS75Q3pRn1ZytiNZwjUG3yD2+Kz/iBDJ6ZytLqs+/G2mWhKLUFRjgtvy3xcJiap+4
	m3Mh/MWPftUcOXJpRoGEydq3hukj9aE=
X-Received: by 2002:a17:907:3f8d:b0:c55:d76e:92be with SMTP id a640c23a62f3a-c59ea807713mr233614066b.19.1797977543249;
        Tue, 22 Dec 2026 14:12:23 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f593dsm280877166b.43.2026.12.22.14.12.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:12:22 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org
Cc: johannes@sipsolutions.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robimarko@gmail.com,
	linux-wireless@vger.kernel.org,
	devicetree@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 2/2] wifi: ath11k: support calibration data from NVMEM
Date: Tue, 22 Dec 2026 23:12:21 +0100
Message-ID: <20261222221221.3299031-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222212954.1594349-3-julius@bairaktaris.de>
References: <20261222212954.1594349-1-julius@bairaktaris.de> <20261222212954.1594349-3-julius@bairaktaris.de>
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

On Tue, 22 Dec 2026 22:29:54 +0100, Julius Bairaktaris wrote:
> +	if (cell_len > ab->hw_params.fw.board_size) {

Please skip this version. Sashiko is right on all four points. On targets
with a fixed board data address the calibration data starts at cal_offset,
so this limit lets a cell above 128 KiB run past the mapping. The limit for
calibration files has the same bug today, and v2 fixes that first.

v2 also reads the cell once in probe, where a provider that is not ready
can defer it. A firmware restart then uses the same buffer, and an empty
cell falls back to the file.

Julius
