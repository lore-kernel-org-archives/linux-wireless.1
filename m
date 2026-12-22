Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971615;
	b=hCaM8vGyRiPxDv3tDwUwTc1tNHAmxyp60kbGs3TcjBIfExawsq1/z/G5iqWUFH5KU4Qq
	 2GuSciKd3tue33ZQVCsD+++49tWca8NsQ9LlC2l+r+7Q0W53VGvFBWjoscTLLbDfkDbvj
	 /XDrdxW2iOF6gqtbsIxNel2vGw3jbU0xuyQJbvRJ/2PMu5DdmJEYdzHZxh7QhXBzBn6Zh
	 oART8NVWnyP1uIBR0XxGBk3WflU/tJN8wePRjt6INxqZF62Ok+JC/nBdlnGMdtk6kx+nh
	 giMbO7/oGh/RqndJpm1Hkk+pCoCQjwjrkx1m/2REJxZ/xGIhf0B3NQ0h07ip7ekgskg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RBFcMDYUaQCKKPMkuBlJIH5BC3lSm/NDpFOCrZBEUTE=;
	b=aJ39iUmP0l1FdKtTwSvMD2l+O2ryzDBQX34TrQIM8WsqNm3P3yfUD0eLcCZPTvVeAe20
	 X25uv6fUSR5XAUsI1yEhFJDYWGDfGuRc2h93gpbAARUMsVRn48PEXr4pfgVy+8ZstTeu9
	 xnl/+qhnlVb6eLF3TiRiDkAOVrBOnFtUqzuljYzL1liC+uSDXbNF19xbuHg4wh0JO7OBe
	 X5yvrCSBuiCp/5i3f9WKFpLai2sKqMV+KBthm9w+ooPpu1amOwA9bVTfdkHPjSSMYRHrA
	 Pl0mlTLwfkHV5351FvwuTCVkaa6L9bycOF1vnq67LoCiGAw0/2eByGtsTE+5KOahtYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Ph1j8SLj;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF4C606A33F
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 20:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BF4C606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Ph1j8SLj
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c566eb60272so200860666b.1
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 12:33:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797971614; x=1798576414; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RBFcMDYUaQCKKPMkuBlJIH5BC3lSm/NDpFOCrZBEUTE=;
        b=Ph1j8SLjEwPBquKe6Oi64BBJ+BtBPJme1PT40VwBsPXPZvUnepuawYqfFcLkNFjYZ5
         aAU2E3WI+oW6vo5Q08xv6yuHM4RIjc0yLJtAKxBKRUaWDAXFyT576DtHy+xJsxPVY/9J
         EZiH+lp9hkqAmzIiSuoqjFIQ0OZVg2El5XChZAmqIeEgz//Nw1Cb9zWKqnjeDHFxjFxo
         37RIuI8c1js2bqIkqYRRmBIlrpnL6e3rVN57iThTBGnxnzwF6tN5KvdBH5T4LTiz4BfS
         ZfF09imTTTYv0IEgThru7uYIJ9YLyoLQiybOKBsDzVfbmElUMNfL8QNoHc23kInkbSpQ
         50xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971614; x=1798576414;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RBFcMDYUaQCKKPMkuBlJIH5BC3lSm/NDpFOCrZBEUTE=;
        b=wIdPpD43OFrSlDHHEyOtcupsGdAY32QJxSjf2hj4FXlfRXtLsBEh5nsNN5HkTfsnOq
         xpy453EWQabYqMJMrhEYLtaC33jFkSYrTZRvCNZvtr/AaPWT00l6uF/8JfDx1glG5rDX
         rX70FFGaew+yGp97ZdD/hRnRiOBd1DuUdwSJF6jpdtBJwxi34PbCp1Hq+XOy8q8s8MCg
         2dacyCxtQ1MupB80Qg0vER54lM7mYNgSOsB4yTFY0ZJ2SY0M46v9jNvgxBeKrGXqISvw
         MY5yMLC0UbM+FagiF19gfzhO7+4mPfeDESk1PkzLg8JsXKlZGQcQHKwlRmKlEvSlQp7m
         5B2A==
X-Gm-Message-State: AB4q+uHymL6o89PUYXRN0PUtrCTguyFlOfjLQVem2sQoWkOKfz9R9oXP
	k2hGntx9zOjqnoD3lrSmzLANKdus+Vr4ka85/Rt/R/8Mbm5/T5YYmIzkk1Qr2M3wVw==
X-Gm-Gg: AZFdTZe77MfAznADznffHg5+Nlt3yBPS7R4JkFUNMbOF7nS66Nbm4GGb0xSmhQ7+CQt
	Tty7iikdDxE/LXMVc4Ckukz2uTm+6XEMyXFH0xXrym7ywZ4JHgg87st2FFyDksJki9wPsH3RkgY
	ajL5dV4q3A3LOsfJZdtakSwOzYG6NbIvHY2bAQ8z7adw05vipszW7G8/r7zVRb4/TyaprJv31mB
	+65mSPrt2BGNbAhMEA/fGTs5phBWsaxqeaURatMI62fiKEEH05kjJhm8JTwM+fX26AkE0h7yycl
	6JZp9UO8e/4ro+5/i6FcF7jRqSWKy4LrQwlNnqTpqibNdfRO0rakMglgWUg5CZ/OUPugscYlmcD
	fqOCxDHVDUwLi/urrgGLJKhpaBF3ywQrT0iF5h86KSAzuLKXxjUTSC7WycW8e02x2A32uk5sMvz
	19Q1p/n/V2zGuygFa9LOpF38fWHGa4R4894Xft0ZHHClOPoX99U4wcz473As8+BHgWj67LVTAXY
	RYXa+faLwvC+c98164J+eCLSA0+J6h6wt6FUcdG0gRRRpI3/THgpixNCasto+jXs9JI5mgLsgaA
	j+Be+yrZxnryCsRrb5XwjxwO+ftGbUMlkXR3ioIKVwwCklQ6KK5yRCjYNX34kReInrMEPiRulwp
	IkGatsjYtOdSuGUAaUlNTJ2LnTFRfI/cAHlEvpznsGwN3RsXt5swPI1aWJH/828xh8+hCk7vPt1
	fiPos4U0dQ5dT4uPkMofdeRcdZfdAHS/8ERMO19EFFspH2/80CCrWF5TAfSPhGLlVbya1312Ysv
	uHLafax9m8IlbVKq4Es11dcPItLHLXd4ac5AOXHUsORbbdteCt7y6G4LTZadYfBKWMUZruELyHJ
	MEPhXz6VK4Lsg6nfO65B2TgMwbv1T5rvBz8ZQhue0P3dIxwC/o0+
X-Received: by 2002:a17:907:e8e:b0:c56:c702:9c1e with SMTP id a640c23a62f3a-c59ea5e313emr272725766b.4.1797971613828;
        Tue, 22 Dec 2026 12:33:33 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632c41sm272450066b.52.2026.12.22.12.33.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:33:32 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Semih Baskan <strst.gs@gmail.com>,
	John Crispin <john@phrozen.org>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>
Subject: [PATCH ath-next v2 2/3] wifi: ath11k: ignore regulatory info of phys outside the hw mode
Date: Tue, 22 Dec 2026 21:33:26 +0100
Message-ID: <20261222203328.2715260-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222203328.2715260-1-julius@bairaktaris.de>
References: <20261222203328.2715260-1-julius@bairaktaris.de>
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

From: Semih Baskan <strst.gs@gmail.com>

When it starts, the firmware sends a regulatory event for every phy it
reports, also for phys the selected hw mode does not use. On the Zyxel
NBG7815 (IPQ8074) the firmware advertises DBS with phy_id_map 0x3 and
DBS_SBS with phy_id_map 0x7, and its events always carry num_phy 3. With
DBS selected num_radios is 2, so the event for phy 2 takes the fallback
path in ath11k_reg_handle_chan_list() and hits its WARN_ON(1):

  WARNING: CPU: 0 PID: 0 at drivers/net/wireless/ath/ath11k/reg.c:828 ath11k_reg_handle_chan_list+0x230/0x2e0 [ath11k]
  ath11k c000000.wifi: failed to process regulatory info -22

There is no radio to apply the rules of an unused phy to, so drop the
event, as the single_pdev_only case already does. A phy ID at or above
the num_phy of the event still goes to the fallback.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Semih Baskan <strst.gs@gmail.com>
[julius: say that the events come when the firmware starts]
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/reg.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/reg.c b/drivers/net/wireless/ath/ath11k/reg.c
index 1030e119fd903..37be563d8de68 100644
--- a/drivers/net/wireless/ath/ath11k/reg.c
+++ b/drivers/net/wireless/ath/ath11k/reg.c
@@ -910,15 +910,27 @@ int ath11k_reg_handle_chan_list(struct ath11k_base *ab,
 	if (pdev_idx >= ab->num_radios) {
 		/* Process the event for phy0 only if single_pdev_only
 		 * is true. If pdev_idx is valid but not 0, discard the
-		 * event. Otherwise, it goes to fallback. In either case
+		 * event. The firmware also sends the rules of phys that
+		 * the selected hw mode does not use, discard those too.
+		 * Otherwise, it goes to fallback. In either case
 		 * ath11k_reg_reset_info() needs to be called to avoid
 		 * memory leak issue.
 		 */
+		u8 num_phy = reg_info->num_phy;
+
 		ath11k_reg_reset_info(reg_info);
 
 		if (ab->hw_params.single_pdev_only &&
 		    pdev_idx < ab->hw_params.num_rxdma_per_pdev)
 			return 0;
+
+		if (pdev_idx < num_phy) {
+			ath11k_dbg(ab, ATH11K_DBG_REG,
+				   "ignoring regulatory info of unused phy %d\n",
+				   pdev_idx);
+			return 0;
+		}
+
 		goto fallback;
 	}
 
-- 
2.53.0

