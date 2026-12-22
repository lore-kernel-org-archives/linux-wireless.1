Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955711;
	b=AjuwiEMgjNtkLDosnP3LFXPZvbRvvuGZhUDsPgnM3iRLDr7u0uVmKWOSiVAF1WUaCTKe
	 bVC+tbsOP0JUYSWfpjAkdEpqUx3XHuXZB3WTe4Pld8UmH4mpOtVkrYFCQ2ieovVd11FdR
	 ZXUBIyCAOHQaUk0qZf0SH2yxvVh0yeudteKfrFbOtjsY0MEZxdLQ7wnhZ9jPhq4w1dueD
	 l9LMCRTOaJfp07vxXTnw3NPWzUTccwVzyW6LrkDCi0Pc+4rV4QCuaLtC/b2gNhPPoEAu+
	 9ObwPnxvvn8UQZOHpKz/gDJcv1DI8v+2GwVcJLRrXv1TnB3PGhHHgBLza28Ll7kMz/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=boq0p3ZhwsRLljz051bMFfcCjSAr26suW2gJsTGGhIk=;
	b=5DM5+Q7fFfOIrcvepdWasZ+qQ7tg4eMp+DjjfGc3hgqmZG9zh1cnn0TBsqolPLB+YRRx
	 gzpAk7SI/4+rBN1ybGapNbaNH3bHzCzdGCVcN13AvY5tNh2b8UFoqvu0+GL98i7SmqoFJ
	 Suvgij8PEvKhyQ8IFq7mSbYMJFWWxX8PH3QawuLeTYFN7gN6IFoJ8xtQvVuQF7qmwNipU
	 o8k2sFBxRwXngdG8FJyPwH6p0hFraapHXoO+xunxtVvdhChrLXS/duVItyB29UCXGpfvm
	 9e4kTB3WuOafmXCnBmaexUIPWlNqif1SEOPiUWSR+2YNXFMzyFbsM859G6Ync1OOnmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dDHPZKHt;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C51C606A6AB
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 16:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C51C606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dDHPZKHt
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ceed510723so1069476a12.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 08:08:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955709; x=1798560509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=boq0p3ZhwsRLljz051bMFfcCjSAr26suW2gJsTGGhIk=;
        b=dDHPZKHt8kF9L7HplHx3f8KuJj/AUTftzDoJFk4vnnkjUGnIKetC+qGrpHLpOlUgB+
         BOafmImK7NBVTZOgFKcAdCp4vVlLa+7Gq1PNHISXZBLzxYFjBwA7DAJe4e1LwU/QCbqV
         Q4UnfmeoytI/TbJU2S9Pq6e9lw9aRTNiPiI85HpiTRn6vTUSDMMS0f0ppm7m+Zy7wsqV
         0wyBU4I6cNe47bbDnX0GxMiUYnrAaNN5KuLZyZQ8ZGCeliKp4HFYIBSO4KzRYWylnNSd
         Kezk2bbSFj2ANWLXWmWk/CemzSgJ+ZZxquOlk48y8aA5QB7gtcQCOcDArA2BFuVxLkoh
         F84w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955709; x=1798560509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=boq0p3ZhwsRLljz051bMFfcCjSAr26suW2gJsTGGhIk=;
        b=Yp+t+6e+meYA9Q4Ae89S1u0HbrtSdFkQj6jDvgrXemvnM3st8ROIBEsYKWXvd16C3n
         Y/1SBD3WnSlLgtImHU3/OWZh+A23HewFZL42btx7VKH9a6O2Vz1EP1uPoE9skuOLxRpN
         h0kDYRHMyxOZhLWs88YrccLSXiq6EbM3h2gdVtR1b1m2XkqJIyHU4b6P85D7HoRoluUB
         4UEhQjyvOC0QPYXBI6tneerU6OHavenu+uZ8fbMu3Jt06XM/+q1bLexsBBMLFr+8tUEV
         77Xo9G2XGsPI5Ua+jzLreIcMy2j9L+2u5jg0X42JddaDOYZJKfbueJO818s1+DBXzMHg
         nuvA==
X-Gm-Message-State: AB4q+uH/bUYrq9vq7c0fRZVrYBWfPFolSPBb/KHWVjboY2YOuQu025xC
	NEeEFtKLM2i0qjErJTa3l6CqJOwTypOBfO89hHe5ZU1og6IafzGwp1SmGT3dJ63Wvi8=
X-Gm-Gg: AZFdTZevC7tnxc0ErdBR09XwDQymF8FT/EhrNORk9I8jnumZOjjjPsF+jd1/EeRgo31
	mwV263or3UjXaJx327HwgeZR6BHGLbOe11qr18D2JZH7e3KJWy3BNEcaaND91zKQPNn+K+zPUpU
	b745FTNpb1jnm87z1lx+ROq3CRwAZ1W8VNLixafd9AZ9riwB7b0MjoSrjGzG5IAlrnw00JkPomi
	T9Ib0xXBzLWu12VKm0MXr7Tahl2t9QQC1bmjHJwJo9wejEupWMJkahJ5qDUlmsTFu7W7aidLL1e
	/e8ml/h4sihulMyyiKZy0NL5J02dtWakCCPgaHM17xvN1c2Ltkt4Xt45g0Gg+FzWi13r2YpHXLd
	FUVgRxbvn8i/CsKHSqARtd9JFHJ3a+h+s+K01wJa+RUzMygdkvBrKhzwCmISL3DnqIGHADqrRwI
	LsIp2fB11KzRVAjOqeKRWhByYnFwrbN9B0yMP3qAAMIhyHs/vebJNy1mXGH1rtLJp96I4rOJIXn
	p/uI2psXgeT8GQnAMbxVrUUu+01gY+j/i2TYROTphw2jGakSHr7Sb4Dxf9LQMyioG1Wey5gEylV
	zPnumd111ZNX4aOcfPAq7yk/PP1gukeirDKTuOodz+1CwdYZKjaOAWmzo/4Lpzhk/qsTcBMgDUM
	DRA==
X-Received: by 2002:a05:6402:11ce:b0:6d0:7a88:6a62 with SMTP id 4fb4d7f45d1cf-6d2fef25ec9mr1503779a12.9.1797955708648;
        Tue, 22 Dec 2026 08:08:28 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:28 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 10/13] wifi: brcmfmac: msgbuf: do not free flowring memory with PCIe-IPC firmware
Date: Tue, 22 Dec 2026 17:08:13 +0100
Message-ID: <20261222160816.946121-11-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222160816.946121-1-kudzo51@gmail.com>
References: <20261222160816.946121-1-kudzo51@gmail.com>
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

When a flowid is used again for a new flowring, PCIe-IPC firmware goes on
reading the ring at the address it had the first time. The driver has freed
that memory by then. This shows up when a station reconnects a few times:

  brcmf_msgbuf_get_pktid: Invalid packet id 1423 (not in use)

Keep the memory of a flowid until the driver is detached. Broadcom's driver
also allocates the memory of a flowring only once, so the address for a
flowid never changes there. With all 511 flowids in use, this is 8 MiB.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
index 0e1cdb039775..18af6518d730 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
@@ -646,7 +646,12 @@ brcmf_msgbuf_remove_flowring(struct brcmf_msgbuf *msgbuf, u16 flowid)
 	brcmf_dbg(MSGBUF, "Removing flowring %d\n", flowid);
 	brcmf_msgbuf_flowring_next_gen(msgbuf, flowid);
 
-	brcmf_msgbuf_free_flowring_buf(msgbuf, flowid);
+	/*
+	 * PCIe-IPC firmware goes on reading a flowring at the address it had
+	 * when its flowid was first used, so the flowid keeps the memory.
+	 */
+	if (!msgbuf->ipc)
+		brcmf_msgbuf_free_flowring_buf(msgbuf, flowid);
 
 	brcmf_flowring_delete(msgbuf->flow, flowid);
 }
-- 
2.56.1

