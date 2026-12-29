Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551706;
	b=cmfoDPxc8S040dOqkk8Ckm2DHddl13BareVzjr4HeAv47wHfTZ3bzZ4R120yfmn+xSQ0
	 taMuYG8oWGP4Hyl+ztQ5q1GRCyG/PP4uz9MgSPMKtn9EjkN9l6Qqvc3eG5Mo/RlZjeWao
	 FTIRJJ/PXb9mqcBvsF4Muue1RP2crMyRxydLmWxmTbt8xPcA0tDa24YaF0doUGKX5SMQC
	 CqasBPlRt8n7Tt64F3khPR61mm4jfYcrVXlvglbYQO0JcHulVC3qWkUaCHPKKd2+nxWNE
	 t6XUhQ0ajfuve56FJU72MhI8bVcim4jZofD3Fik0uEzBYnPSSRUK3HwWQDWQeq/3E6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f1JUQlJVEDH5KTNcpBY3+V0sQTLm4XfqfHco8Z0xY+U=;
	b=pmQt7OiMKIIWqGDgxQXUu+cl7YCsd63gkKSXtwNHfQkR5RVviJWz7yu877vXtUP7U49p
	 KOhPRO+WAoixazml9xHbbY6TVOundWqjv89qRAaBnonluI172xjDCCpu5yhCMbVaFlbPF
	 lRTdcCrukaWxbX8U5HR7jcxVBcZsKiqVOS3adrr9BIgU3cQBx/ebt7WmwvjC5lsSCfaQk
	 9Upd93niUT7IZUPRrc6PSPC++DN5ceB0F7OBMjrZgFUuZs184//lz9h+J1LPx7rDYHCoa
	 FCtq+jrceBZA9LpiKH8dFWfqRDLomYW+aVKNLZXGsizYWCyNc9XcCDSx0uvt4L8znyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQ+pnrVQ;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B78F606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 13:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B78F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQ+pnrVQ
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f712c0186cso36402555ad.3
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 05:41:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798551705; x=1799156505; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f1JUQlJVEDH5KTNcpBY3+V0sQTLm4XfqfHco8Z0xY+U=;
        b=DQ+pnrVQKz0ucrfczkvIARbwyQLPHZfBzNrZ+yiia9QC2FPjOXqHCssn5gjlRXFpZg
         KX18+1X8cWehqtxPCfFJpTiX2z+IzhtuW1NI6usikmXT5/guElcC/b9tjdsdaYUmQE/E
         5f1PUUDa+nJ/yW3bnfuel64g1+D7eWUsco6bhtCFsNTioxI/+DhZulEj4sJLAxLf5ciz
         wXVQ+roRqaYwjpdiBfFjsaAatqeiAESXhbDrDPlhFhpOZ5CbiE2s3OjOO590qt0jx5SN
         YDRJwAJsRWd3S5Er9fNL6Yj8aefvL3ul0rVaDfp4K5GT4daIqnNASP/7mo30/Ae+PZhg
         LwJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551705; x=1799156505;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f1JUQlJVEDH5KTNcpBY3+V0sQTLm4XfqfHco8Z0xY+U=;
        b=aU1/3aWUH4wzvLRgbpT+BuCuWT9H0B2zmnYxLJg6ypCJ9EiXIZ9N0li/RHHROs+Qip
         I1Mle5CWROu/DRf5ns0fxmCX1oIMMObu3bb5QcyvXdKHUqJ2Ef2e5SGob9BEKabeASNj
         d/LeFAgNaa6i8xWK2mT6wMUAtArxlubIn0c6VPPYKKLAK/U8dGpXNPYgbzdp2MZ0HeaP
         6fqoH/nq2nAXp0lkwcHf6RjuFkZlgpjTcCFsuK6R8dQxjCbWm6uMcDpsearUqI09K9JA
         mGHgU4AaXPpdAaOqvDbaoK6bPt1AzjNlSsrLuYER7tNTZkF+G1Fb8y+NhXlHqDNiT9Rc
         fcbw==
X-Gm-Message-State: AB4q+uExc6oiaVQrY/yyzTgJWrM4AoZazsuzh8bZbxPqpHO7FZxC2Snk
	fbW91v0z1FXpyUbNOD2nRUYdNfkPwg8Bryb4n6qztwAKzYeGXITyWlMkP0/nQf9M
X-Gm-Gg: AZFdTZf0GZEnoGheXvZq4CADITGJqpXkaib84ipeUNWonlAwqLqIAgsqmsq4KMgBFEm
	ojl3My49ugkUN1dqW/LXm4MOzcksGDrHd32RguEdHNI5HsuxQYvXndT287XPtP3zZ33j+Kvd9Ls
	YaANOxn/En+wHQNlOGhWBRXc3c6WAs9HyWEQoyH9EQM0UgPEKLsFskGn2g7atKC7cxcCEkzsCT+
	CPlInANjorb2pxm3H4OexQ2Hn3ff2gDCiKPw96KwLEH5GGCgAdIE8o/UeV8RPxlIfoS9z4KiTmp
	XFkq9HZUuFw5qB/+bkA/kRvybkJYyRH57wdB/pRMCVQeBzYmGJ6WPlaakX8NasAPEUFbq5axEQe
	IDZdlaVrqxOZHuu5pHmCcMCoJ/BzdO49Yc9Ry/dL3H6W35Qf44BDcOoQUa8ua/KVM4VxJqRo6ul
	7qwtujiV+SYN380VbPdPVC0znElBUsvIi730iWTAcG67t1kx7FrJSknYO9plRGBRUSDJkiW+ZIz
	RqWlvLOzGE3dpGzAlTG7nvNYTH3VKInfudOGLOXPyMqdaqEcMUQAZV1Ty4JDxid46WkEdcpN8vR
	fsbsMQsR7+N2FjJI3FSxD4MOd+Ljk2f6sIH2BQnGF+V9nPGLrqfUxBGzgPKS8ro5tl3TtCl8b99
	G9KoCpSuJNITqtBCNU4kM6iA8sKfAxSwymRSpV3jP5CZ01yDOIOFwfo71FdZQURRgQw==
X-Received: by 2002:a17:903:32c8:b0:2f1:ac49:7e28 with SMTP id d9443c01a7336-2f7722eac6fmr183260845ad.43.1798551705479;
        Tue, 29 Dec 2026 05:41:45 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7779d1692sm150787195ad.24.2026.12.29.05.41.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:41:45 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Ping-Ke Shih <pkshih@realtek.com>,
	Kalle Valo <kvalo@kernel.org>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>
Subject: [PATCH rtw-next 5/5] wifi: rtl8xxxu: Report the A-MPDU of each received MPDU
Date: Tue, 29 Dec 2026 21:41:10 +0800
Message-ID: <20261229134116.810383-6-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229134116.810383-1-hjf3108@gmail.com>
References: <20261229134116.810383-1-hjf3108@gmail.com>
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

The RX descriptor says whether an MPDU was part of an A-MPDU, but this
isn't passed to mac80211.

All the MPDUs of an A-MPDU have the same RX timestamp, so use it as the
A-MPDU reference.

Tested on RTL8188FU and RTL8192CU. The other chips are compile tested
only.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/wireless/realtek/rtl8xxxu/core.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index 8088162d087f..13c66d40620e 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -6657,6 +6657,12 @@ int rtl8xxxu_parse_rxdesc16(struct rtl8xxxu_priv *priv, struct sk_buff *skb)
 			rx_status->mactime = rx_desc->tsfl;
 			rx_status->flag |= RX_FLAG_MACTIME_START;
 
+			/* All the MPDUs of an A-MPDU have the same timestamp */
+			if (rx_desc->paggr) {
+				rx_status->flag |= RX_FLAG_AMPDU_DETAILS;
+				rx_status->ampdu_reference = rx_desc->tsfl;
+			}
+
 			if (!rx_desc->swdec &&
 			    rx_desc->security != RX_DESC_ENC_NONE)
 				rx_status->flag |= RX_FLAG_DECRYPTED;
@@ -6765,6 +6771,12 @@ int rtl8xxxu_parse_rxdesc24(struct rtl8xxxu_priv *priv, struct sk_buff *skb)
 			rx_status->mactime = rx_desc->tsfl;
 			rx_status->flag |= RX_FLAG_MACTIME_START;
 
+			/* All the MPDUs of an A-MPDU have the same timestamp */
+			if (rx_desc->paggr) {
+				rx_status->flag |= RX_FLAG_AMPDU_DETAILS;
+				rx_status->ampdu_reference = rx_desc->tsfl;
+			}
+
 			if (!rx_desc->swdec &&
 			    rx_desc->security != RX_DESC_ENC_NONE)
 				rx_status->flag |= RX_FLAG_DECRYPTED;
-- 
2.98.0

