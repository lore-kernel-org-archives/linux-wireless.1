Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028502;
	b=ohBbfO70k32X+cS/UzI25uBspvifE8uDhq90qZn1bp4OKDLQ7gs6IRiGqd9RDFlnb4SP
	 B4qRrx7bDAWGm3OYRpyVt6yb0NQ5+vjvMrqFmry6f7OZRBVvZcXu5uqugP5RpqbGXAcPp
	 ThG/DK5VZ3GjgBYI2ci8HXxrMhiANRCZBgfCTOHS8BITksCZ3uTAOhZ/mxS2ZiGfxkn1x
	 lqa5zqmRMtv2WvDMb+zp9rc4/Qt/TTIP+URL1sbuXg4lfWSMh9OzK5+fCf9o+XvG1Yh2m
	 jeUU037Tf6glmLw0x675LkfdE5dwAmOfXE2A1ZDNbp1GR0RxjBIXSBxdVZr9UssRTQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8nEpGk519CLIOm3v5m+2WJcOE5cHsHGlSRMopKygsrc=;
	b=NmMWYbvt5UQdBWt3O9hwsHwVWy4mI9DBlFWIdK399q0rrUqvEGZ4Hs8cYEtCWY+2DRkL
	 5i4YRcYzUYnhjkyEhg7Lpa92OtGV24IopN4JAixK5HN3Jy+jjiINW5FXxRf93zDwhYsx+
	 2ce6UjcdmXk3YTCWBcUZNeKrC6hOXWE6A0yA5TST+LD0l8DHOJQixJhcEMWn6MZfAyECd
	 /KLIcbwWbhVPX+gxIRexWdZfyfuHgyKMCh8qW9KUqYCm+ZEOuIRF0dWozlHgNzzra+nNH
	 Vu7ljfQYCdp4RC6dteZxrswjv/R0bM7dkb9vV5hugFsZULphjzSs3wFWQAYFEGRQPRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rgGx0ABQ;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF45760A6F5A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:21:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF45760A6F5A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rgGx0ABQ
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c598e3634b5so342289766b.1
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:21:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028500; x=1798633300; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8nEpGk519CLIOm3v5m+2WJcOE5cHsHGlSRMopKygsrc=;
        b=rgGx0ABQ6f0fO+/WL+l3r4D8LUQ3KGhl/om2so6JngvWpVmOWEDsnE7qvvvZqZdyn9
         uCrCoZMmmfyDdJ6msGoxUaJite3DznCY4M8rNxu/af3D5T2pooDsEwjnhnND7ZoVSJdz
         1mTPfA2t1YfLM5U5Sa/eT7SzLSenhaakIMObvp3sNJD/nv74Q7oL9jzf5FhfwnAxZ7le
         bhT/ulEgj+M17ggG/FymnXF5fApaY4VLZAVhTQJFh92zvU28E08HkEQTz+cJ7wHlcY+N
         W9OpiRcBKWqR/QAQHaScYX8TSC3ViaLZC6oGbEaQMmiwpllMxIn+c9qxExJjQ4CdQJq0
         cGgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028500; x=1798633300;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8nEpGk519CLIOm3v5m+2WJcOE5cHsHGlSRMopKygsrc=;
        b=IcXJfaDmjDbBMi9nQzjkuQ/nS7nChQcJMKVu4OjriaBqnGcjv3pDGLgmV+2kqKApNZ
         IERzNol5ljYWzOyRyen5bBMpabE/rbXiAk9OHSy5Haq9VvKOl4trXjoIA78fyOWSfTxI
         PMeLV+bJnVvEx6eVyd1sgLiqbVE+zTH3ey0VNr6QfCs7I1EcBj3tUvo/qWuZnwvDmsy1
         FCkTnKgbVSAZ/uKy9f+SOFFPxmx8sOubxvT5qyHoZ3ClPxIH8eMB1N6aflOt6IASwJEz
         YFVokhAtHEXjLU66YEE/37xgevhj+xqptadZUA0WOPxDwNhMsNuMQv00qQaDvF7ljSbZ
         itlA==
X-Gm-Message-State: AB4q+uGH0GS/Zf8fI8arVyTRPIjB1KAUIpEVDQ4FmGL416wdgH00kZCc
	+543duxBRgR/8xvTWng+jrCJLcLjUEt2vk8EHDmbMXSMnBByJPpBNOSYaroE43wPhg==
X-Gm-Gg: AZFdTZfjIfFquT7b0neQuQWUww3Td+92WBEg37nr6xzD6uLndYFqPndCt8F+Drv9Crt
	I4juywsyKGAKRlc1epFhc8U/++otYsufo2YsxGi+hWKXAfWawJo+UqDi3T6ijpFXovLkr/wKDGO
	EsHFyXol9qvNc5sAJuP7eqYBv/p6eH3pGGFcvOQW7SUFE2LqHm2u79UM+aeEucROWH0VJHYJncF
	bwL1Njs5ehLmf/sC5eMnq5WJMz/fbT+leiTfv8CXuDlxvpODvRqpRMtRajnOMgNMPK/DvgYPeT0
	4vSk+qZOuFWFsJGHV5KgaYBtRmjIh5nd2lSXtdKDH6q5075pIhhZlztTNZMTec3t7IQ/b5EZj/m
	0tTpFgUwUSZKnjlvzHOBUiaMThlbjZ+HQAvHpk/uRboQDgtg7GL71T2n00GACqv5NmVVMpqJZ2l
	g2piit7ultifVc/WRlsVYSAcgis87fgJvWnGVhIr+a3VGzl8yx7Xh5APYnyHwZAI07qRikE8hNz
	7R1hXVtbCWioL/F5YFKB9fMsVTWa0eevcrLlJLU/5IOdu0Q00h9ykd5ExxjFLrm8AR2yAaf7zxG
	GGk6i2+Aqz5xap/cLa5mmdqZhxB3h7nCp8Aa8StuQ0Y3ps6eQUoDvz2GOJBopS9HXA6/9rvtLb6
	c6LN+CTCl2y5fWFa1dQJUVOo9XT/9dKpbCOaTgVWA6EDcP9xrJSNR6/HiqQLj2Z+DWmYRvjXvB9
	FuQqT9Uv6e14hL3XigQ5W6QJis+0YB8ezQ8TgwS2CCiqXtiSft0NJXMrFF3DtZIZVeMEoSLgveo
	eORtWbdFtVEKYGBnWB0G4ReE5dDCviK0QIWrBEj7yXsCTaWB69t0aGU2Yaa8wxh2cWMaNLt9Dre
	ENvts//zl3CPyOpTuglu/57GYdLhhFhZoaPqngy/7vofGNFOgT+Q9gM=
X-Received: by 2002:a17:907:7295:b0:c55:4d56:2283 with SMTP id a640c23a62f3a-c59ea8256bcmr374029966b.28.1798028500091;
        Wed, 23 Dec 2026 04:21:40 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm3016221a12.30.2026.12.23.04.21.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:39 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 0/6] wifi: ath11k, ath12k: capability fixes
Date: Wed, 23 Dec 2026 13:21:32 +0100
Message-ID: <cover.1798010039.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

ath11k and ath12k announce some capabilities wrong: the number of streams
they receive when the antenna mask is not the same for both directions, the
maximum A-MPDU length of a mesh interface, and in ath11k broadcast TWT,
which the driver does not have. 5/6 checks a length before ath11k reads the
service bitmap of the firmware. It is hardening, I know of no firmware that
sends a short one.

I found these bugs in a code review with an LLM (Claude).

On IPQ8074 hw2.0 with WLAN.HK.2.12-01460, "iw phy" no longer lists
broadcast TWT for an HE access point, still lists the TWT responder, and
shows a maximum A-MPDU length exponent of 3 for a mesh point.

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (6):
  wifi: ath11k: shift the receive chain mask by its own offset
  wifi: ath12k: use the receive chains for the HE receive MCS maps
  wifi: ath11k: keep the maximum A-MPDU length of mesh interfaces
  wifi: ath12k: keep the maximum A-MPDU length of mesh interfaces
  wifi: ath11k: check the length of the extended service bitmap
  wifi: ath11k: do not advertise broadcast TWT in AP mode

 drivers/net/wireless/ath/ath11k/mac.c |  8 ++++----
 drivers/net/wireless/ath/ath11k/wmi.c | 15 +++++++--------
 drivers/net/wireless/ath/ath12k/mac.c |  8 +++-----
 3 files changed, 14 insertions(+), 17 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0

