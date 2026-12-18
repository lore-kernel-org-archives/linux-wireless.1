Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594776;
	b=oc4xf5GIYND21zWrbz5oCgbOKZ8jAcohf6hB1muno+zLfny88DfJevFIeLLg8ZXUaZI8
	 vF3hUuPX8mA9upGVFJvbSxx180+I4Ph3SeTrQfSUzU0DJDDA2OexV1bPu18y69vIgzkuY
	 ozQOmO7KRNxfnNqplekripaoxtCPckBrEQGDsdxEjhYn0ndFCG9zO68WkZOO57mRSKydn
	 3IejaivLfiuVv2gUL7/6g47R2L7XtZztNxNxijWuLxUlPxQd3FwDkKzyYypg7L34mjYex
	 j39tQEJjtLYKhrYfmYQN84kIIk4fkq7afmvgbpztqW2DyPeHOUHSUyP5f0Hqq1zpvoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DV6aufvC/yb27iLZfCpcPeKsfTpcRBVFHREPzd5PKl4=;
	b=RDxe3PZDztVzZhLFw6/NLa2myhE1WixWSpnMK8EtJSd/3oomoGhzgr+t8K7cfK/dx6Dm
	 1bJKzZgH+7FVwwuvZjMvY9TtqYOTShgXb2ZjXPNuPcBrZXoFeuBjiwqe1KpvH5d9TutEY
	 kDUlkMSZsNaW/h8tFBFCfqqf4DPTQ5sM/ytfB78k6Gn5yTQCGu8n9WOuBt+op6HAjA1XO
	 kYaPK0rybG6FiJCzJaSFA65qg4YOipeI0u6Ur4PQWl8J1cxPKSyHVHHw+0yGQka/K5diA
	 HUmcAxpWeBeBa1Yhfu605T5LocT3OKVjsr6vK0A9FuokS5hTIJVkSnBh0rIjp7XMp0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=EGxgMoft;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54EF8606A699
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54EF8606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=EGxgMoft
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c58be7b3f61so55059966b.2
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 03:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594775; x=1798199575; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DV6aufvC/yb27iLZfCpcPeKsfTpcRBVFHREPzd5PKl4=;
        b=EGxgMoft1lOxESc0CKzOIfT5UEpQjYA3kAaAOFfLIU8TBz4y3ottPA42TbSo90vyVv
         YExiwKnnIfqCOWJw3hC2BAGgJYA9+8uTy2NsAgE7KpqIsxOihpOpae2jDwP8Z8Ovq/kO
         xlXt37atxnpIF6O9SJy9NKkSJQYntiLYf2G5Cd7ty+y6XVH36T08WD5pgc8g8Tl3P1c1
         b8o8wMZvHvvnrrT4QBXnY0BFTb2nr+fwmGbDovffiAO0Q51vFVovGVCx4aO5KfeEM8Pl
         E9VEnaawsHKrRWHntej5SIsyYh4ikDPrg69VjPlE7/EMo+ozTA203wiB/O1JXV6QUw4e
         e2tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594775; x=1798199575;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DV6aufvC/yb27iLZfCpcPeKsfTpcRBVFHREPzd5PKl4=;
        b=nDz9iuO7Rjf7KDPr3TkY8CMUusRVbfdzP3GpIlDd25ItjbZ2T6yJTeEd+GN6rzFBJz
         C3Qx14bcO91YdNGoxsq6odARKdXCwpb97OIqyzX7FxDTOMPGf1OqGVMlK3AmrcNhuiWp
         srUfTv1wTovZmu9fUudESvIqdvJDZR2pcPududInlhcs3SCjrEhjHjzQSU4sxEs0rig4
         pvC3IJexNQk0F8N0oOLT/W21ZBHGtbUpgRi0yXpJDLxRY6ceC7BVvJpgA9uvOs2Kq6mm
         PokaenAaqCndULLJvJyOgQN8frVgvYMacPhOIfKhxMVHD+R3muw9cCO5OXTB6SWojieR
         0LGg==
X-Gm-Message-State: AB4q+uEthtR0GaYqEU8Y2xRIrWWLBjOvMSJAev6h0QHbp4PUduEKj1Ok
	HhwLWWjpBUuJpSTeM/5ftRS2KGXJ6kGfbCL2Z1mUYNP5R4MjzIag6Mmzq3nZD/M2bQ==
X-Gm-Gg: AZFdTZcDXl+vdT7pYkNbdi2KwOLVgZJWgVPJSJO7qfN0cDK6v6K27YaYEPJPdVqzC4z
	pT0PlzRzy+Lbl4U+43QyxTs8ibzLp/XaKthSrA4qt3ifXHtESXDI/Ngf5m+GPKGJnXdZntM3OSJ
	UdpoVNRDmqtyMYRv+xkrAT8wX8ZgibDX01z2QsYO09dmm550KAqCODNDU8ja8VwcM8r94S/NpUj
	XcoVh8ejPsC6QkPJbu4ndFw7X9eVf7rLzsUwiCKZ00fc046MhnOjgPIskdI3VM1bXmB3GE0zKcd
	eGy3aXVw2jFTEIoxUPv6vu3Hw/C7Rr0oV2ktKQ5wNTIKkLk4qWgE+KV3EFuBJNO65z00k/d5K1d
	qXR58yyzAcI2cfaLIQm8UTqRn6bPgEiGLz8FxmmjbpDASiSTynqx1+DRihMoLM68zFtC8Su39oY
	3tA9sIndropRzh+ZJy6F51mqsuKjEy0XfG++9j/y6eMtipvGdNkX/cE6S7W8kNRnCort36qjjGm
	eOqtlLY4MU2cjZ6gM1jH7HcAzhVw+hjCLOqDX7qP+2my8Y8jTZnImNGsWKiAHvwyxR8NiV+Nmn2
	RpE8IRkZk6QCfO3YSEe+czGoZxuyOsZWIf5CGfBBY3btBuWIA8/oMI+1ktOTTcTXUyAiPJC41NC
	jkf0HwG0kotGT5pukxgFVoLQc1AeVkuiNFdyMJLE4AAAvpLCR+Z/++Cg1dgy7CebVumnSh7UJ+B
	9hL9gusM1dmlhWp2J1a0/OQ9EsoGoRQ/oDTmbWjec7+otMbB4xQk/ujopqjQDxUm9Utm+OFp0uB
	0+rhwd7+Y1lYlwLYB8GwkQ5rrTjzxxJdNzoywh+0kWirbUJx4jBjC+0Ko60hafjw6pLS4lD9ctu
	/IDt+FBI/aOHj7rNsPP/tSMx8P0CLL5g2C8=
X-Received: by 2002:a17:907:96aa:b0:c55:8f9e:ad15 with SMTP id a640c23a62f3a-c56a376aedcmr375039666b.43.1797594774771;
        Fri, 18 Dec 2026 03:52:54 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:52:54 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>
Subject: [PATCH ath-next 3/8] wifi: ath11k: free the TX buffer of an unknown HTT completion status
Date: Fri, 18 Dec 2026 12:52:46 +0100
Message-ID: <20261218115251.1475297-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115251.1475297-1-julius@bairaktaris.de>
References: <20261218115251.1475297-1-julius@bairaktaris.de>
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

ath11k_dp_tx_process_htt_tx_complete() warns about a completion status
it does not know and leaves the frame in the TX IDR. Nothing completes
it later: the frame stays DMA mapped, keeps its IDR slot and its count
in num_tx_pending until the IDR is torn down, so
ath11k_mac_flush_tx_complete() waits for it until its timeout.

The firmware releases the buffer with such a status as it does with
REINJ and INSPECT. Qualcomm's open source host driver for this
hardware generation (the WLAN host common tree on CodeLinaro,
dp_tx_process_htt_completion_li()) frees the descriptor for every
status other than the ones it handles, and treats MEC_NOTIFY alone as a
notification that does not release the buffer.
Free the buffer as for REINJ and INSPECT, and say on MEC_NOTIFY why it
is left alone.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 75330b6c5725f..f4da38fd773f9 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -422,11 +422,13 @@ ath11k_dp_tx_process_htt_tx_complete(struct ath11k_base *ab,
 		break;
 	case HAL_WBM_REL_HTT_TX_COMP_STATUS_MEC_NOTIFY:
 		/* This event is to be handled only when the driver decides to
-		 * use WDS offload functionality.
+		 * use WDS offload functionality. It does not release the
+		 * buffer; the frame completes through the TQM.
 		 */
 		break;
 	default:
 		ath11k_warn(ab, "Unknown htt tx status %d\n", wbm_status);
+		ath11k_dp_tx_free_txbuf(ab, msdu_id, tx_ring);
 		break;
 	}
 }
-- 
2.53.0

