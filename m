Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598284;
	b=lepK34tkeX7VVvbc0t0X5rsmDoIKf6MSFIEZ9SjhwIDQ4R1m3qsjknszNYuEVKhdvOWM
	 TfdyFhTV9k/ZD8nlxYCKZ3W0HqbGmplsLl1xKwXsGFtsOLXvOnTYo6oEzN0ykVc2JHA+7
	 e/g0Pc3uqg9neVr80qh4zApQHyKkaQ6xXMM64z6hsuoiJxYoNcd4zBA9XP/U452QudE5o
	 ShLrakk1UKVLtyDcsq98RX+KFcZrJnJzexYBdWmy6BNjlslRlBnJsAhObDNdaY0IaxUUd
	 zFqSHbTpK7QyR8F/D9rtrd3ZbA00KEzk+urtRxudcuNYxCxtAdjB6/dgq6MxD324+tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eKfz8ESYrfkKUz0NcyQlYAPH0bqPgdUD6pgmU35Uakc=;
	b=lM2ioQ9Q0mpvf83BBYsJwJJTti63WA0oSenAYbaiz+r+IUo9drMquqxdij0ewssSra3j
	 +PJmkxhWhV5ct9kNlTCQEEGs02kk9Yn7S/R/zux+F6BbjbBuUEM+2PkwuYcPUY0/rlc30
	 dUhatDhvPpro1NAklyq8t4C0NF/jpvXciRtPh3RP2FOaX+Wv7p6zKGeLWHrpFr35G4/5S
	 dJNubqQTAExqT0OdhcrsGunK6+rtv5WgPIcB7jWztArREgc4pkPHdVCSpxLQnw30ZMepA
	 uz99ziRP2Bo9X20w55aUw0OSJkJaQjNupfIVfvMuZxVWh0T05m4n4Ytyqb3bV00ZXVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=VwOq292H;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC61606A683
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 23:04:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EC61606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=VwOq292H
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c54f99933e8so167778266b.0
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 15:04:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598282; x=1797203082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eKfz8ESYrfkKUz0NcyQlYAPH0bqPgdUD6pgmU35Uakc=;
        b=VwOq292HLAmGk5F/v2CWm/rC8RaAZzGOmyhv/VQ/qmyoVUZR7wG2pG9q52RdG4KNV+
         d44a5OqR373Il+sWILPf/VEdpS8chW4AzyrSHVph3qi/3WHc3S+UcJ2NHNAcDm2qu6dW
         goh0Xl0g11inHoYC1G1ZQZfD/v0w3cMcO+tF+TcVeibgNLNnIK9iFJjSAnbMW/nu2Et5
         XFFYaAVBP1f7Y/8N5vTk5MsdbZkY1BNf7EKC3p9YVBNKy/XEdG6+u4LQdFddW5gZOPYG
         r9YVhc0tfN9MSqaEfQGVj3EgtJrNTvBSRJHZPxNB9YMIrkXJL7LH6aazkQevGWphaX25
         PvCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598282; x=1797203082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eKfz8ESYrfkKUz0NcyQlYAPH0bqPgdUD6pgmU35Uakc=;
        b=rRt0cJkJE2Z3TeQ1D/zU5eIBpdkY0n2cGlpTBnI5e/QvY01ahDHsJl1uNAuJZbrd9H
         hIf6AqxC7f8puXLpr4O5RxBBpq95jdQQdMKtAk+0ZZQrNfmPVK37ll+MQJjzqVWHLc1G
         iFkL8pyJrvzT4iuMpgRNDIZEgnFvPzNwscTWp9SQwApB9ODIIpGkfZAiEPqyDybJodpL
         K9DiPKEYqsCaNbv0HcuWT2ZXdPQIkgFgv35lXyr6NOQ3D28bebkhVlbcoCUmBUvPAV7l
         oyV38yXqzDbDw1DbYZghL8putWY/4bhhmuiZjKzfsUYQP3gshRGn8lw4BaCrDw9q1o06
         55Og==
X-Forwarded-Encrypted: i=1; AL+hErHAKuICGPKBPU8vbL2wVAIdu5FDGogn+t1JHWt6igC33KwdDvdvs1t9252sFTaRnQcEkNTokpG6h7gPncgZDw==@vger.kernel.org
X-Gm-Message-State: APuU4Z94jgR1dwFtAGq+xCPhdmhONCQuLDSBFoD2H1Dw9k7oeem3GUJ/
	f21/xeZkFJAFj1wngfmt8oLHF42dom7bdslgvPKpAkGhLNTrIG7eXZbXY6SpIKm/aw==
X-Gm-Gg: AZFdTZe2b0/8Fa/EcMKu7Z9NRaVXywjwb/qHHdcrYLBM6wR2pVnf07Cv/8IdOSt2Uzj
	k6oe0KDmQL4Oh1I44GEOUZJqrpQpjFaEkJNjiOBfDsttmR65OfUSpYWPLcU8wv6fAMcPibdORvJ
	/xIY3K7eKcsMg2K6ZssR5zfiZVPm+kOu7oOGtB/pOFCP9VUn3cBSf3e1y1rGlwQqlKYSeuo/+co
	73nt+j4F5qj0Rc4DmEmPgxdvkkBKkmLazr7PSp4XPgp9q7dUlQGO9SE1+rAN2SNRzDstJTQcUWT
	BcG4hlMrFUnY5M5kz0x79QZI20DpMP5QzHYcM7f1hG/mMvf2KXiLYNHWK77OfqdQYdzSGG8k4hd
	Ero+ATHmIcUkvNrXCZeWsUcjxLEr79RtNDDgu7wayIc9xerTjY00jCo/IfxKf+hcCN3SKUDFag5
	S6PE0U4GJuCS7rW8nns5q/9Lpf9v2q/Rz0dBaEtQ0NBWwp1AEH/09s77gQk6AhmwG98SqWznAVV
	BKrPanYoQiFneD+2cVZ1pfULAhXhf8biyLdmUGG9qm8SxDRpqSMTI0aJddAszZ0Ptcg+HklS+mG
	hBrToxbiTfP8MR/rhpZaipL3y9rhlL9ulAniCN9c9koV4XRJYT5sWPPNAHJr8DeXrlnjWMfenIh
	UWCt4JTOF/tPcdxBoOyy4uPcuA0BxucmTPmwqVjSE6++CY0XDEyfU35nWcLcntEbtr07SFPU1/V
	C4xt6PDn8tdMPc1BJuYlxMsMUXQc8ouaOUqXTseg6ud8NftCLtGuCbdj9/AGmko/XQI9pPb0Wh7
	asxAmo5k4bxVcpBNjKdZBhAV5gKmbUmcf+7uo4k7F8ZF9Ko/CVGJ8exnDjsRAycqMEPh7KZixA9
	kvNG97IEnpYk9cXmwiL2dA3oYv3TpNr2gWlXdiwrVi4=
X-Received: by 2002:a17:907:d24:b0:c52:7560:ba91 with SMTP id a640c23a62f3a-c527560beddmr463445166b.44.1796598281941;
        Sun, 06 Dec 2026 15:04:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:40 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>
Subject: [PATCH ath-next 02/13] wifi: ath11k: disable the wake CE interrupt for a firmware recovery
Date: Mon,  7 Dec 2026 00:04:25 +0100
Message-ID: <20261206230436.620621-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230436.620621-1-julius@bairaktaris.de>
References: <20261206230436.620621-1-julius@bairaktaris.de>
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

ath11k_pci_disable_ce_irqs_except_wake_irq() leaves the interrupt of
CE ATH11K_PCI_CE_WAKE_IRQ enabled so that the firmware can wake a WoW
suspended host. WCN6750 uses it as its ce_irq_disable hif op, so
ath11k_core_reconfigure_on_crash() also leaves that interrupt enabled
when it tears down the CE pipes for a firmware recovery. The recovery
then starts the hif again, and ath11k_pcic_start() enables the
interrupt of every CE, which for the wake CE is an enable_irq() at
depth 0: "Unbalanced enable for IRQ" with a WARN on each recovery.
Meanwhile the wake CE interrupt stays enabled and its tasklet is not
killed while ath11k_ce_cleanup_pipes() and ath11k_hal_srng_clear() tear
down the rings its handler services.

Disable the wake CE as well when ATH11K_FLAG_CRASH_FLUSH is set, which
ath11k_qmi_driver_event_work() sets on the firmware's SERVER_EXIT before
the restart work runs, so that the disable and the enable in
ath11k_pcic_start() pair up again. The WoW suspend and resume paths run
without that flag and keep the wake CE armed.

Fixes: 69ccee619a38 ("wifi: ath11k: Add WoW support for WCN6750")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/pcic.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/pcic.c b/drivers/net/wireless/ath/ath11k/pcic.c
index b13858432c774..02070f0ed4121 100644
--- a/drivers/net/wireless/ath/ath11k/pcic.c
+++ b/drivers/net/wireless/ath/ath11k/pcic.c
@@ -876,8 +876,15 @@ void ath11k_pci_disable_ce_irqs_except_wake_irq(struct ath11k_base *ab)
 		ce_pipe = &ab->ce.ce_pipe[i];
 		irq_idx = ATH11K_PCI_IRQ_CE0_OFFSET + i;
 
-		if (ath11k_ce_get_attr_flags(ab, i) & CE_ATTR_DIS_INTR ||
-		    i == ATH11K_PCI_CE_WAKE_IRQ)
+		if (ath11k_ce_get_attr_flags(ab, i) & CE_ATTR_DIS_INTR)
+			continue;
+
+		/* The wake CE stays armed for a WoW suspend, but not when the
+		 * rings go away for a firmware recovery, which enables every CE
+		 * again in ath11k_pcic_start().
+		 */
+		if (i == ATH11K_PCI_CE_WAKE_IRQ &&
+		    !test_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags))
 			continue;
 
 		disable_irq_nosync(ab->irq_num[irq_idx]);
-- 
2.53.0

