Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551691;
	b=3gCSC44tl4GTe8fXNGFw4HpSd0FC5C+EvDZlPKWw0W0N3SVCtu8VdsGQGJ2nsWvnC1O5
	 KGlP8iddXL76NyCo2Af2SdZB0jWY1DZiYIGWb+h05HWZ1X8BQyErh3C/obwnoAPmGxce9
	 EvD5J063ab7U4N7SnYSdYO29YYKfP58rJ46VfXicDT7gbO9j4uHEI4yJhtzMYr/OCbjpz
	 YXbdwutgmbIIMPW70h0GTBEHcJT9hVVVXSAQtQRR7XSE8i6bbsu7NjcPzLCzGb88w8vxP
	 Gvml348tPl1UFDrc9qLOBkf+1DDMtuN44BOeNFGq72Ax/8tN8AAB/XP8R+DvFHzx1TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/PJzas2BUVMNT7mdJs4AAOdOkTx2J78W3ISujwT9lqc=;
	b=XJeU2VundqJ3EC88as52lu/1bxy5f8O+Uz8pXqjnk+c3unQKkj8solvsYsXUXSgH4k04
	 g4KjJxcGwRuVmjdIvTJv61m1kTt1QSQp8UTibPkXZV80830okuFYBABTuCuYinrbBCVzW
	 bDZ95gi5Cv0/z78nmQgJAjgntUcvebypOJlAla8pCHOSYWnJm2RChMGVdKyMaipXscC2/
	 BZQjOFJjz9/F2jfueb7TS2VheVBnRJtOZ7HPhCc3poZkZYTybjfpB0SkdEY1lw3ukgTF3
	 f3BeROpRfbOywi4jkafPp1Afz/g/Sa9diy5N46OUUpB2juXtpmdylBGF2TMuJpxRnEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OQEoKAEz;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C705B606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 13:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C705B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OQEoKAEz
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f843a0e381so4895485ad.3
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 05:41:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798551690; x=1799156490; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/PJzas2BUVMNT7mdJs4AAOdOkTx2J78W3ISujwT9lqc=;
        b=OQEoKAEzTWq1+tkwdGEIP5pS9CHx2641pXpjjILtMvVenyI9/HVj/I/mdG0ePMYwBe
         AndDbmfcuuPKNTEJ3eNS908UV2w7QMc/zIhow+rYH4wd3Ed29sMMgsbPrrpUTymuHSKz
         qsaXncBjBSE2IYBe1+QmTDunlO7bVtjLil84gSzwxIDhnzGV4hmkd60FvOLTgRzkAOnj
         GgoAoPcSOyRm3E8+B1AMhQnQqk+Kyog8G8LjTWlaX9IdTi9FyDToNqHBPBwW2rGVM7ZA
         a4Xyy+DO2lUy0IFYTY73mQNhEvMFnd/wQVe+Rz6wH0cJycXBKGwJcwyDWhaKr3X93C8Q
         hgyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551690; x=1799156490;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/PJzas2BUVMNT7mdJs4AAOdOkTx2J78W3ISujwT9lqc=;
        b=u1Db9AT+7Kx7tduJmP+cztYu29j1QNcwjgw/Lb+xA/a+Rs6Knu4yvbfePrnFziexJ4
         pRJealS0tNDauV9BrA+9YTACmJ9jnnkBBz9+DzMyaIiL7H0jsILKojIX3bm8etJmNlo+
         1rZRM86MXH1FB01GrMQzMFVOc31qrSCkkH44e7kGpqwhyqlqxRrS/GO0zp+zxIqH1oj6
         vFGnnhL0FeB6paIGtzz/nno161k9hRmIc9vNB/N0Tsr56PfwWDq0WPVItXCtn+f3jejV
         aXLBCvRAdfVtUuJ1q9g13Kd36a6sdrkAiC/ukkV8w+3qMyhbHy8HXuMwVIbggkxNCJnS
         77dw==
X-Gm-Message-State: AB4q+uFCaWFVcUKZSMVFLZFjfMAu8Ze0wSI0nb7OQ2RW3dYv2yMfoMas
	cK+/qZR6i/jonvTmVpXjig+gTkzOSk62CJ9lGRStkoHhbCf10B3gz1yLtMK7Wh9+
X-Gm-Gg: AZFdTZci6AB7MgiM5ZaMtyUksvAUtSiYq2TWJkympT6J39qrD9npSj+49SoG2mfXG9Z
	d3jkHqskO3HMu3kMqcoOHGPC7pyOw8CWdhPn6UegA9fdf0umF3m/9fJ2AiuIYYAUaYSeTtCX6yR
	sOKaExR6lmbl7U2Af2nOTLPNzy4Gsk3dURNXgGgOXBrLENqKkcV+gnb/SF0xTiFwpPcAO8UOaAw
	PBVfJ60pCsKySTPWktMkdxEUK5frZx9yWMgWw6lLcKUL8kcDBloFvWNzZsnnE7sxPcSrKdWdEyp
	jlMIEZ9KZSRk8KdhPqxuHCnqOFZPVmnDsO8cnQzR4v0i15Bn5+d7sLsoMAsXAyiF8LJvWZ6v2Km
	5gr7JAp3gL/t+e5MvvPHX6k23hMMOn/8ifJ86W4gBVzH/8uqW0O5vZaVTsNyrLb9G0Uz1reMtIB
	vaP4dC4FKJDplLb1VOq22n4Uutvo4nf56bRas9a8Va4BSNA/WzK6Wzh9mX3b2Cr9KyLeYfcFi2x
	ZHIe3E9xjHGtSJywMQ5kWAlIQzySMHVA9qnOHgPf0wjGm8aSC2pLviKRCD5P2OPXep0uG7b5vqI
	BMs8ovDhgc0euPeqhR+pKtBCpCRHcH60+igbjRw0PRfb3ffzO3pFKGubbKBbPW1n/GfyeHdGROw
	3CRECtCszG1/PPzHEC7DvrZ8c0I9g4OtNcqyGATH2ycovtULhgknmLcZf5P3AxxZ9Yw==
X-Received: by 2002:a17:902:f651:b0:2f0:6cc3:74e9 with SMTP id d9443c01a7336-2f7721618f9mr187952905ad.57.1798551690078;
        Tue, 29 Dec 2026 05:41:30 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7779d1692sm150787195ad.24.2026.12.29.05.41.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:41:29 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Ping-Ke Shih <pkshih@realtek.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Kalle Valo <kvalo@kernel.org>
Subject: [PATCH rtw-next 0/5] wifi: rtl8xxxu: Report TX rates, RX chains and A-MPDUs
Date: Tue, 29 Dec 2026 21:41:05 +0800
Message-ID: <20261229134116.810383-1-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Fix reporting various details of frames to mac80211.
With this, AQL can be supported, but will be sent in a separate
follow up patch.

Tested with RTL8188FU and RTL8192CU. The other chips are compile tested
only.

Ho Jie Feng (5):
  wifi: rtl8xxxu: Use the channel width for the TX rate at association
  wifi: rtl8xxxu: Report the TX rate on RTL8192CU and RTL8723AU
  wifi: rtl8xxxu: Report the TX rate in the TX status
  wifi: rtl8xxxu: Report the signal of each RX chain
  wifi: rtl8xxxu: Report the A-MPDU of each received MPDU

 drivers/net/wireless/realtek/rtl8xxxu/8192c.c |   1 +
 drivers/net/wireless/realtek/rtl8xxxu/8723a.c |   1 +
 drivers/net/wireless/realtek/rtl8xxxu/core.c  | 130 +++++++++++++++---
 drivers/net/wireless/realtek/rtl8xxxu/regs.h  |   1 +
 .../net/wireless/realtek/rtl8xxxu/rtl8xxxu.h  |   1 +
 5 files changed, 117 insertions(+), 17 deletions(-)


base-commit: ce5f3ec3f7a011efd8c840e40d880b1cb47cda6a
-- 
2.98.0

