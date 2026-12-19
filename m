Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660008;
	b=NDSxVfJEdZLB6+6L+PJNvQXzb9KdKA+6vsyfm+Bk3IzqIppS6BDrJZt46Vs5tlQ8mrUJ
	 UEXatFyBo9Uu0XxOTF31mZDnv7gjuORAeJQ+jYZWx+BmwREzBSGP7J82ysLOBI9OrUjnX
	 nD2gKkgB6kfFH7/4M2lk5BbYhl67Tn4gjdPy/GoI+huLoXmbYwJTGQiu5PMPW7Qugl1LC
	 AxqLL+VpchtJPYevKlYmhfWf0JRNh1ZGKHsUAyFM5Xa3wynNXFNGWz8UPTl+KXobcq9bP
	 OZ/CcwTJp9zfa+iv4p1zWpkxw9rx9jFooaogfIXjjUxNpHCBrzJomqlRerP00EuPN9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NuAYQN4DoMxiFbPoxHY9fTBvllhBAST8Js/edyBmIxA=;
	b=0N5a5BhnFMxVyUHPOSzTMbXk7yuvcMvY3YYcRam4ylYV292a7616csfdPFptPaYJdGKS
	 Ra/FVrVS/dCCAlPpjc+G2TCGOTZbM55FeLRAdhJztVKCMrarW+75oam5+MIhXq5l2ltth
	 7TS1PkVRzyHaBDtXJFzOmQWRY48oAG+5ikP45OzQBjEHb5yyl60tLlcKCCHJCOmaCB5Ry
	 YYUnexSVg856+Tm7nFB+gHF+5ACPKVyCOXxnUinpEmgTX7ejkHTwM9bJ+T+p6reNSrYI7
	 jHINvN6r3nEDZ12uzfsBTd0hhE+7BlJngY4NwdK0s1hUXvLNx82QkmI6XBNX6MElz4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xMNJXZDH;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71FF8606A692
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 06:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71FF8606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xMNJXZDH
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c567956a12fso477922766b.2
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 22:00:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660006; x=1798264806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NuAYQN4DoMxiFbPoxHY9fTBvllhBAST8Js/edyBmIxA=;
        b=xMNJXZDHxox53GEsy+XeZ742wAZU45NEsUVaafNlIIYSeL48I2lF8RHLwnSKX5TfjO
         HPNpD0oAMIDW4y1OGckC0FxI8sFwsgv9z7VEA5wjgsGR7z3hvQX6gXgGZWQKVU4u2Sqo
         22XQ27K5XkM+OflQGCu0JISvpVyX3Ev59Fb9mralN/0HFk4G4m/oobzT41On7GeumeSs
         YpQ+STjFEUGP8Akfn4jEz1yySx+8R/RoBQkQMNUtFAyuiuH/l89hvPFgI1O145lAektj
         Qt9tcIR0CgrZ6c65WIoLclRkVyi5LplXvlqhHrN2ABhJ2IpRDZJ11m0drH0mWSeoEqG9
         pVfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660006; x=1798264806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NuAYQN4DoMxiFbPoxHY9fTBvllhBAST8Js/edyBmIxA=;
        b=cJwPdlvR9fvGifuxSiX6+kp2f/zY4k7mW1pi7QNEp+Z5KtYdl3ynAsEAe/zInGl3Hn
         76kGG9+CrKdKPAuZPbOsFZ0oRzSr0kcCVLFVoKhfYRrE6rjJtDhLWZUncceioW580JuJ
         j9MVNycuTBlRTThfRXxXNuCSU5zKQTFdgyEirFK7naCKGa7iPilf+9Jyap9npJli5vCX
         NwRU9pyxY2q+aXwHJvxZqgulpM42EvgcnlvWG8IuahsazEEj0TfFVvGPwfO2ggrJYYKI
         vHSVJ5wyTBrolpyb84/vProi1bdkV+LoGNN0pDKfEBtSUd8iKIwoOaRTvhM1AuD5xwtp
         4PGA==
X-Forwarded-Encrypted: i=1; AL+hErE4E6hpyooyzHZSZ9BIkgJzaGErYVnIYyHrmtxMPgopWvtnRyD1hGcmZY7n8tZ0xwD+TOV+37aQ/DYuHSsU1g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHOZvynI0zUYpqya3jv3nMxTTVPfVRMzDlaxxLkuSX5OxrNrI6d
	fXruQH3elYjOV2BkKn3s6q0WjvM1tAEVWMh4/uUiQbXyYxbyvs0Umq3f1UTqg3DBoQ==
X-Gm-Gg: AZFdTZe0MoZxzhRdS65qIybrGg+y4maTmI79c5uO+B5RRyoJAvlULmJYUPOyCTpRPn2
	rdhlmcCxF6pTqIXYV6iZEjTeStkXhr7XjtPFOo/jFA0WAY8t3swRIdiAy638zpFXXxtqAn2bIME
	Xvc4pg3URWZyoMXrLuswkK3rmMeqILMg/njMR1H07hIXrj/QsaPSdNa7F72qmP6qk6gCGDdaQVi
	uu/QQRAf/vslorhgaGXytleLBzvpBWSX4DdebLiXtRY/5xFZC67nVPpNYxLDwkwUeoJupZ5VJ5O
	bsZdo6B0GQOfQJfjIc+9JwcIe2MgVCW2XUsJVB//YJuPZ1/gcxlJTn38ILfHg2OUqmaMmhagnHA
	5Qiae1dsn9X64ezEjpccLPHENZsjJoVsCijXu9OjLJf3rHpnHsPelk1YjTHCBtN4Xe/N3nwduoV
	TtpAQVM4k5FB5LYcVgBoaXjJ92ZAUTEC2uObpbNsH1lEfamLXjj5tUNrvvKkcAqsU6RUhMTNZDm
	l/YdR2UTioimPQn2qmXFl3zgvsUiYkthQ+k3a5mLrKBSQrlg06BxGdXpt03sUMS4FWARPxZVbYz
	w12bppDKlpGtfaLkWmnO+kIWwTsCz+zyHZpQGcYWtcEuDfcg1wrArnW8T/tRHafdFfhKDYuFFp6
	fD/+LJNeMMANVBRfsGLSr7d4T2lP1XEHFYhTfZ3g17l4pbs0R545vYxWWfjx3pE4colVDgEL0x1
	TD5SLDEGP/uMAIh2DvznJNb5DF1Tqtq6BjzR8IZvdtT27Lzo4VuFNSp3YjUNEn9PsQhBiIKAWuw
	4sncWm5LIgKP475nqCEytudwPipzXQ0aH3Bh3nFWtwe//+psVtUxrYbPIO0bfNFk8OcFnuLMPdZ
	0yv0g6AD5r180qc8rlAlCjWLCpH85TMw/w2PhERwMnjBUedu/R6Zu34=
X-Received: by 2002:a17:907:3fa4:b0:c55:a19e:e2b9 with SMTP id a640c23a62f3a-c599c69a67amr26387966b.24.1797660005793;
        Fri, 18 Dec 2026 22:00:05 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:04 -0800 (PST)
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
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	lkp@intel.com,
	Harshitha Prem <harshitha.prem@oss.qualcomm.com>,
	Harsh Kumar Bijlani <harsh.bijlani@oss.qualcomm.com>,
	Ripan Deuri <quic_rdeuri@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>
Subject: [PATCH ath-next v2 04/15] wifi: ath11k: cancel the restart work on PCI removal and shutdown
Date: Sat, 19 Dec 2026 06:59:45 +0100
Message-ID: <20261219055956.3803827-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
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

ath11k_qmi_driver_event_work() queues restart_work when the firmware
reports FW_INIT_DONE after a crash. ath11k_ahb_remove_prepare() cancels
it, but ath11k_pci_remove() cancels only reset_work and dump_work, and
the QMI event work runs until ath11k_qmi_deinit_service(), after
ath11k_core_deinit(). A restart work queued before or during the removal
then runs ath11k_core_reconfigure_on_crash() and the mac80211 restart
against radios ath11k_core_deinit() has destroyed, or is drained by
destroy_workqueue() in ath11k_core_free(). ath11k_pci_shutdown() cancels
the same two works only, so a restart work there brings the device back
up while or after ath11k_pci_power_down() powers it down.

Cancel the QMI event work, which does nothing once
ATH11K_FLAG_UNREGISTERING is set, and then the restart work, in both,
before ath11k_core_deinit() and ath11k_pci_power_down().

Fixes: 13da397f884d ("ath11k: add support for device recovery for QCA6390/WCN6855")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change.

 drivers/net/wireless/ath/ath11k/pci.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/pci.c b/drivers/net/wireless/ath/ath11k/pci.c
index 2668472fda192..bcbbac096003d 100644
--- a/drivers/net/wireless/ath/ath11k/pci.c
+++ b/drivers/net/wireless/ath/ath11k/pci.c
@@ -1200,6 +1200,12 @@ static void ath11k_pci_remove(struct pci_dev *pdev)
 
 	cancel_work_sync(&ab->reset_work);
 	cancel_work_sync(&ab->dump_work);
+	/*
+	 * The QMI event work queues the restart work, and does nothing once
+	 * ATH11K_FLAG_UNREGISTERING is set.
+	 */
+	cancel_work_sync(&ab->qmi.event_work);
+	cancel_work_sync(&ab->restart_work);
 	ath11k_core_deinit(ab);
 
 qmi_fail:
@@ -1228,6 +1234,8 @@ static void ath11k_pci_shutdown(struct pci_dev *pdev)
 
 	cancel_work_sync(&ab->reset_work);
 	cancel_work_sync(&ab->dump_work);
+	cancel_work_sync(&ab->qmi.event_work);
+	cancel_work_sync(&ab->restart_work);
 
 	ath11k_pci_power_down(ab, false);
 }
-- 
2.53.0

