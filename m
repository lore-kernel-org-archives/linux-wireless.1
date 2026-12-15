Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374411;
	b=rN0GiayoLMZK8R7aK7RYlHtU7kV+4dwx+zr6cn1O0I+58H2dXsw0pODZRfVxmATSCn1/
	 uCK8BJLW4pcaAh8VecuMcWq1aXzAxf+/yayxUFK35Rop1YQzeknzn47d1glk19WtQ5Cfe
	 F3alZQLSzqjW8lmC0qn+3P+b5ZJVoHFVj5sNbVCR6UbngvxlGiRSSre3yT9fsLXEQrvvB
	 Hz0hZi628j8/rO17jbukUvUswGomMKxAVB3xv/FcjD+rpiWDSsc+OxQnDEROT9+6It1CG
	 pDY+QXYBU5nFrAMwZBhSXwj92wSRSX4mzVKrf5fkwf+vKBbQUWEEOLqtnJVapp40jJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=X/G/47hvsxjfr8/WJjnMME2w5/bnSm+knXsxe8bajUE=;
	b=JjtTbd8gqtPxcMOgXm0fU6sH+BLmHg5txQUmsIiOfKo2Jkhet4tATtSe4xnk0BxxVHUV
	 VFjX813vmVdv20o8gQzhkWytcHgsdYU5WfKWKZPWoOfZUEdr1k8K7+deJgyYqS7codEjJ
	 XgU7nxuruz0mnTnQGotV3PqtzqofurtZyv8chCfLzVAJAd/sB3V1JMuTZxTU+sMUrEqT1
	 /O1+lto/Thf4BXSbcI2NDHXkqT16eB7VQORQkKOo9eFaQ5OEwzrfjC1eJRQnCX+O2kljO
	 LfOF+QbHArsOs+H6mgb9PW//vn3FAisIhRhW3HpVexduLgYzpdo5dnT8Vpa3IzAtcTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q8fvEaKg;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B80A606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 22:40:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B80A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q8fvEaKg
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so1070622f8f.0
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:40:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374409; x=1797979209; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X/G/47hvsxjfr8/WJjnMME2w5/bnSm+knXsxe8bajUE=;
        b=Q8fvEaKgU2hPh/YJm3sfOYWPRM7vdLAMrKxyYPJVO1a0UKDeB7rtgGbSRSI2IoHc9M
         xXivzFIksQ4xzQ2RP2f6A3oNtk2Uruw2NlECZEpoVQWa5icdeo7RZHoDPrfcPY6+2oRY
         lLCB7L/fzjbBrbU2U9KWIkewTGXQNYQk7e/Oy4b6HKXKBsCPlWCmqT1THvNHeiVuivr1
         XU+NCOvcUCsVdvLga0QQUXEVNH1A0G8AbeJTsWEp1Gt8IYA0a4qPKij9z2O9l7ya754g
         5dvo3DZZosAlyB+1qi00d/GpYlqJc9LaKW5fSviP0dI0/5muLXyfeSy9YbMoNyNBuXsB
         qFYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374409; x=1797979209;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X/G/47hvsxjfr8/WJjnMME2w5/bnSm+knXsxe8bajUE=;
        b=MU9ZnVswF8Hdco9kCGJFwAPmDF2MaXsjFtjBP2bH6Kei6b8k+/JKHLqZlHQvBdUDL1
         AHXeK/PTNe5AKwAa6gSDB4Q9nw0cmI0z+lFAE2YOOdXRwLYn+g5EqWk0Lu1SLDjR7loD
         i+OdUImN4nsOdzCHX/8QCfQChq2nPddYC2l1NG+kGQb+t1xeAgCJOjyG92wOH9oJJi2E
         EpqTKSWys/6hhN9EsOGlLpC7VcumbJ+MuUPdNgvIHTETE3rwVmk21b9X4Uo7zb5cGzWC
         0qOBNf4ZS1cv/Ibt9hV7MXSyYSNw40hTxPFEeSrcQkwQtYx/mNsKcyNFBL0PwWB1T76g
         Hl2g==
X-Gm-Message-State: AB4q+uEM0IztIZLByDpz6Ygujqmk2F/nORVdx0g+IHvT+qb1bOHSMHsP
	u8kTFxFUkn4xtJyRVcmUWfvW8u/lNN4Pm9debGbOPx3+nQsREVnVdgMc
X-Gm-Gg: AZFdTZf1NUh3eMKkCGYjBSyUFutYC7Dbqr30vS+dLQ5UIOGvkSfFetll7p7xkgOAOQu
	SX9lJyzfogXqUciWEazDFBEhRAsGFeLT/JWJMxYuOVbUayBJCQuZn0BYRvuF72qf6SqQ1qI50vR
	p/l3WoYMl5mtm0szfZoUgPRl9cQYh76H3w2OIH3JPqbcXtjmStUddgaP8graVGPpcCW5FO46tMD
	Vtperx0rBB9enROwG6F8T7+jzeT7nyxr1IQpM+fKFY4sLlXqtSSQ+NoEHb3K40DQMN+101+8X3W
	PjVCUUvPWG0F4vxJ3v355SHYU0bWV4CSC1ygkRDY0CdGKF9kS+iNVwx3IAVPlYzJP2p1qxStYT+
	Ff5REsN3dNQCBx+vhlfWDZmePDs4ZDUlbl9/q/vmCNxVcVvaAdDwslhDLqeRFneYTpJSrqVHmdK
	957GO5/WOK3z0uuRZrM5y91MwUQUDbIPLldk272mibtN0n441zxVa+ao5KXtJPsAqOmqnwE0l5r
	xrHEdx1a2+UgnJz4spN0dyl6RnuLoUu/A5A7o3pqTRYngKvIiO1OJAFNvYv/gSLHKD/BSTw6qXU
	Bvh/5xuA1oLjdP+igAvf2V03vw==
X-Received: by 2002:a05:600c:4e8a:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bd92e49a1fmr13148535e9.31.1797374409029;
        Tue, 15 Dec 2026 14:40:09 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9286e05esm12229765e9.1.2026.12.15.14.40.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:08 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>
Subject: Re: [RFC PATCH 13/25] bcma: host_soc: Add BCM47622 WLAN bus
Date: Tue, 15 Dec 2026 23:40:08 +0100
Message-ID: <20261215224008.182294-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266731@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-14-wafgo01@gmail.com> <sashiko-outbox-266731@kernel.org>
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

Thanks, fixed in v2:

- struct bcma_host_soc_data and bcma_host_soc_bcm47622_wlan are under
  CONFIG_OF now.

Wadim
