Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205537;
	b=LICPFpO31FJKGUo2WzxWNDYTAha35JA/AXB4pHvoDk6Jqj0l8e/rK0SRk49NbK/Z1OZO
	 +iaMqaR4AMteB4pKnBCPQd+Lz76Ry7iXNBpph5QqEo3RfV+ZIBNTa0u6Nch+DnielVah6
	 +IMzXV6QTrAMkMv+LV3RwNPfOFk4eHyssIG9sIZU90BIJmG6vRF5Zz++tXCGy3aQlXVx8
	 vcVDhvxDyjxlAcAEWCD2cX939qfM+kKdYBKIYxzZqb2Vqg2qMLenKvPmMDzQhdHOg+fJj
	 iuHpBMClmV2nauIW0yky+X+Qi3DiRr0eJX8jw9eWET9xUkjw3r+cMF3VtCruU+tUa2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6E8JlIqRy1iH1Zz0BrkHy0Li9v7uOv/CizgJvcZ48Wo=;
	b=xiChTpPorWrGnZnpRxn/1zCU9noJDcKE1X00WDEA7cF50PEtBJX1lHIjlTMicIU8X1lb
	 dQwYBOFYi1TkB9x+xuzXEjjmcCXyuH4sbCWJMA23UOblW+vN9MhZQitpHtVoaEdvxA9Uf
	 0Abp1zX5bzuO5bV2497iriAPC08UBAGHdEZlgPZW1xlW7l6dAgsW8ZK4uAu1rQlwPCE2A
	 xjkHrnirnf8X0+dIP6/ZidyjjeZG4IdFJNluEBEQ+K3+YtKrHOoEr5H65zS0S76MvuOTD
	 Z73y02kiXB1fVKbFsTGoubJU+9prmp0m8dnx5vK4uyX0XNhmdEPVrWea+ovnzPxrhsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQbY3T2c;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18B74606A332
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 09:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18B74606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQbY3T2c
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38699cf08dfso17941525eec.1
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 01:58:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796205536; x=1796810336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6E8JlIqRy1iH1Zz0BrkHy0Li9v7uOv/CizgJvcZ48Wo=;
        b=ZQbY3T2cMk+liNhmOPNMAU6kHpBbcy3NuFHGGzv9xo5Bl4Q5Q3C0op5JVuNv+3N8A4
         PQ1PMRHKB2uX1XvXsP7LTnZFX/+8FF4ZXCpHiFs3kExrc9xQA5Xb1goJ7NoKjimXp1iv
         UhW3EayGLJMe2xWWEndGiSEIbLuqVLUHhO7AYOWGhy9lYxpEH6q62dK84PpqCMbvoYkA
         B0ttEKR4puZ0cTY2xfcfGWuwGv2rgzPqb4WUn+9FBHf07Nrs+p83VYILixsN46jrwtX0
         PA93bKcwDYHGLQ2Cjg80mR6sVsEqVKj9Z8tmJxLmK7+8eyCSh1PFixPcXEx+zLlYLLBy
         HKNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205536; x=1796810336;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6E8JlIqRy1iH1Zz0BrkHy0Li9v7uOv/CizgJvcZ48Wo=;
        b=Go3SyuBiM/EZhSbgyQOlqbC3jXgxNN2oEcUCmTJfmkzhuAf5fVXjL09odTan59q39b
         BqNy4iEuraew6Dl4R/yhH7leSxrJm9GyXWMZy0f1ooQO2MGuwj5y64kc6AqzDLsuyXUU
         UFdo62RqwENzxfl0+1VYpvouZhPhqsKOEThP+HnKUoBxvffwKjXDszKtMO3WnCNJrVYe
         Efgl7GPPHJthOdicRgO+UY7QvMBb3rzwLKyC5T+nCp6t2FHCXf1BIQ45IKUb81C8sPB8
         21W2YjLEMAr1fj0qQnbokrgRprtkBkdyV74d7JxibwQEUfT7PQMNDqUiafRGGbZF76zC
         xrLQ==
X-Gm-Message-State: APuU4Z9Db4d7OIPoe/ADJ1bfvAi/vevScAXZg4rGHaZviuLaYsETjlFz
	eEe0vlXV3euTqegUSqQuahTBHlEAzLMeNq5OVn3VAXtB8aUsQpUThwIg
X-Gm-Gg: AZFdTZfc892yScqz901ILnE1gvBUoAttSj6CGlUFG4v4wiE+ypn4KPPt7XNvveySlq9
	//xStFInchQhnYleSXVLICzoFGf5bwFpDJdj9RfL1RHOAgq8fEc9iJGUw40ofbFTjP+Um77NmZQ
	Od4UGQ5IQwJYSfPUeq/9ppj2Hka3ciudrD+x8zDPrbfDDl5neyrWERo3QnmbZ5z5DAJbuppvASL
	rktEclID5dRfafMbUPQtGDLZCWN99G2o4aRv0WFVckwhDPOHrJuJ3FCldtBM2S2X/ZD1+cPxall
	mhF6T84H+VExi/s6M50wXMNer61ZDXVhzpXk7xvGC/fZZJ606xRAKUwFXu6ulD2u4PfltmY7Wiu
	+wboUj833ZLFqmoxlecsE4eledaFz25GcdNUjG30TIEwFO8+2gn4ie5g/r4wYmiayv6nJ6foa3w
	nJhnzdgdfg39W3Na/OkDz0qMkhaD87ka154rxZnQDmp2bIdAtNSQ6UoKQwV4f+TmTNB3a9NykMJ
	hgU4mM932KyKEB7b+W9lY7jkdCWRGTT6uT+tdYrolwzhrEyYO5Leh5+hs47ymUKDfUnT6tFicbe
	2V7YEVFF/+3udeZhdT5rSKmuxaEM/PLageHxE9UABtUdUAAefYXVk66MixKTnwikpfXZjh3KhGt
	Go/D40qQ6vHoZbOQWccu0zYVISNg=
X-Received: by 2002:a05:7301:7107:b0:386:b494:8642 with SMTP id 5a478bee46e88-386b494879amr29195346eec.13.1796205536105;
        Wed, 02 Dec 2026 01:58:56 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:5050:6cee:f7d0:2faf])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm106006673eec.20.2026.12.02.01.58.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:58:55 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Luka Gejak <luka.gejak@linux.dev>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH rtw-next v6 2/7] wifi: rtw88: skip the dynamic CSI rate without a cfg_csi_rate op
Date: Wed,  2 Dec 2026 17:58:25 +0800
Message-ID: <20261202095833.1645785-3-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202095833.1645785-1-hjf3108@gmail.com>
References: <20261202095833.1645785-1-hjf3108@gmail.com>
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

rtw_dynamic_csi_rate() runs from the watchdog for each vif that is a
SU or MU beamformee. new_csi_rate_idx is only written by the
cfg_csi_rate chip op, so on a chip without that op such as 88xxa,
an uninitialized value is compared with cur_csi_rpt_rate.

Return early when the chip has no cfg_csi_rate op.

Suggested-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
---
 drivers/net/wireless/realtek/rtw88/main.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/main.c b/drivers/net/wireless/realtek/rtw88/main.c
index adac9b3236..e4d975c2ad 100644
--- a/drivers/net/wireless/realtek/rtw88/main.c
+++ b/drivers/net/wireless/realtek/rtw88/main.c
@@ -174,6 +174,9 @@ static void rtw_dynamic_csi_rate(struct rtw_dev *rtwdev, struct rtw_vif *rtwvif)
 	u8 fix_rate_enable = 0;
 	u8 new_csi_rate_idx;
 
+	if (!rtwdev->chip->ops->cfg_csi_rate)
+		return;
+
 	if (rtwvif->bfee.role != RTW_BFEE_SU &&
 	    rtwvif->bfee.role != RTW_BFEE_MU)
 		return;
-- 
2.53.0

