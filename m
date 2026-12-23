Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032402;
	b=iRZaxMEPySPaG0WEF6oZmuN5ZwHfFXKJDJvm/jVN2Ht98NnVxwOr28GXkbVJs1gtOOaG
	 spuUzPzXOrpUsG/SrU2NZh/R1qMVwr0Eo1uwYXIC9W17Ae/yHJrlCvM9bKHoMftFLU/EE
	 PbMQhwG/lNXLvYXUnkoNsnLqxvoVfDRktnf/UgHDv3OUW/GpyqyvTts4b1CzjKvR9+Ksp
	 CmsjALBn1a5BJcCw277ilX54a//lbkxG9Ugte7/LG/M3WNX8GCkySXxUqlvD7JP+nsTLL
	 hbPEylMxLfd2OuIYI4YStRK5pS1KuGYZHYYRiWCKHawFN7UCQI33plkF1jRRUx/9mfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IJjngRW4fbsS27swGI/przwKAidNPekKcaGmRfDDsOQ=;
	b=VVJfSq/grSmVJNRL5BqjUG8GwdeKclW2Ku8cAERjWX4sBljHv8L6PmjPuGuEU8XzK442
	 HRgcufE5yHMA8aQKyBhoxEddGdZnoHMNnabmuqpy+fCkbh93x48j6iwExMd0M+fL1xNDO
	 2Cr6JlRODXyvv0YBlYu1y1SweveJAtoYFCPMrX/nklEiYN4dtXlflpdWIw7sYpu1r0mJ7
	 cLtyODdkaOff+QQ5pif108P/IcatvDGMwmf9AfIAZSm4aekUv0nQEECOfeM2LSUHRRQn0
	 5+VBXXa9JLvghiS7PZ0Edu++uVd3YQs2uDB5SdgfSvMq3UwmVOACvqR09Aw8+7W+avg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=u1BO+tN3;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C79A2606A6A8
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 13:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C79A2606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=u1BO+tN3
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c599178442fso284286966b.2
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 05:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032400; x=1798637200; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IJjngRW4fbsS27swGI/przwKAidNPekKcaGmRfDDsOQ=;
        b=u1BO+tN3Cqi973RrZZH5CPWlu9KxNaH3cvfXj5QMKVi/LKWa3DasZZft9FXj2CDE94
         rLma+csvKK/Q4AQFRnf/Dif7kU3nfMSQCEScThwBIlzWkmKIBh5o3N7vgalpCneRAH3h
         Gi44luWpoMehGo/QS5FtWqTuXxPbq/TMYvvcAh2tHO2GI04iDUd5Sde+rClNwBIJ4Wk7
         jRjSR8JL78ALKi18Q3iWvbBJRRzLm0JEmYwzGL6+AikguGLgV6mYwrX0jiasmtBcbhQp
         2exnSXDn7RyK4igKsdjaKJcoDPxY0I6dGAcxjRvVbhiFtqPg++n2k7wA6Q4q0iIKmVR9
         DOSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032400; x=1798637200;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IJjngRW4fbsS27swGI/przwKAidNPekKcaGmRfDDsOQ=;
        b=rciDtZsYUckq87hKrqNs/0SIiygdD1+EUH9MwCZaAG5ZO0ow4jaoMyoje6wb0kM6iL
         fVpFeBP8Muhm0ZiM2A6i1sYzE2bWo4Ayw3KetNiOkQSv/YHpL9NspC2kX5S0bwOIPmSq
         3hs+MyWb4B+Alq+nY+XVoizI8I/LdSrw0LTXDdCZGn+vBdRwhvalYOwC26uc9p5oIv+1
         G8YMYZ+t7rib88pBPxKNp4qH8vBb1nylcimob3Aa8RX8pltaJYuF92chVGJzT764QrmO
         ymuxXrKXSOTyiuGBYiIGcHhbpmZTDNU6kLYO1RmZGNU+8UO4UAdpU99XbSvi5V35jbrg
         2Y4Q==
X-Gm-Message-State: AB4q+uFUuPJiHv4MIN/Z47+dLTYNobjaiOfMNOsYSxCikBe4Mn2zFUal
	nvo1l6JDaX+1XyU7p0BQOm1zk3ISyctCWcWZANR5XZRvXaIxuo4g+N7v1XQtZvjXQA==
X-Gm-Gg: AZFdTZe4kSj0tiKTZ7ZR59ap1JdTBIyRlzBOnS1onMiV+ydGDM5OqLZvr4OqrcmbY+6
	kc6B0rIE9DVo/qin0ssTS6yY88au1Ow14G/oJHbav8TVrq58N/xYTfLUnLkAMDN8DYEp6nJhPBT
	VpDA+UUkVFKbO59t7c2SGfhvSd/xjjocWlFts8gGI3nwn6yIg9DarIYOGJCePCqf3p0GWEVs4JI
	4huwYgipBus3J8FYt+ZDUReKzc1a8HjfFHRQVcRXSUk6wEre1lg2pCuhfeITZtxozoKuJlWQVyC
	ime+jDos8rKYpCoeffE03/JAshdDNuTwHEnwzdSEQAgH8nIDVoxsbJ/MhK5mKAmntHSObjxAPz+
	jN79GQQUxuJ6Yb/trEgYK2lqqvdlrLJn+6jsRQVO2ro/ht25Pq1wTHjtcaJl/WedC7z6NVXfhqp
	xfMdxVMauoqfDKtTl14Up6TSdnNqP5FySg4ySR98patQvpmabfhzk9U8A6OZWPBYenofA3n2tnC
	0BSETqPaxICwxbXrR2lGFpydXZ7jtPOfyv8pGzx8DvItbb2WDiO247fBhMz+XwuAUJsyL8uX2L0
	TMtwgqbZluQFS1iTZ13dtRrfGzYkI/zoGoZy9eIDpityh4XkhK7AUg8xljtumIQp8ZkWYeWTjEp
	I3/nUAxqee/Xle9jvcerKk4s1DVY/r2nK35cxF35uQwaO7UeybPNqofVteRmVPuK3RLq/od5Pmw
	ARxCcRIOTgREgPq7IN51ERy9Sw+w1TzVZFSQPKnAo2Jq3K8QHXEQpoBj5nUvPkglyGLpwBm/LkM
	ZqKYqTXVM9RIXOKkgnIvcAnlzVsa+uRJsYJGYrrizwtq9bXGnmo3Rwi796r7QpEG7eG7aEq/sr6
	fCRQjOh+xmd3RaW3AVfslP2rtBgalTk/xw==
X-Received: by 2002:a17:907:a089:b0:c59:9709:f357 with SMTP id a640c23a62f3a-c59ea5ff7c6mr400856766b.3.1798032400160;
        Wed, 23 Dec 2026 05:26:40 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:39 -0800 (PST)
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
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 04/14] wifi: ath11k: free the TX buffer of an unknown HTT completion status
Date: Wed, 23 Dec 2026 14:26:23 +0100
Message-ID: <aa9160a41d9f6d883a60f98e79b7bafe868c7e6f.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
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
index 52154939cb056..e54e2cc199fd2 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -420,11 +420,13 @@ ath11k_dp_tx_process_htt_tx_complete(struct ath11k_base *ab,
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

