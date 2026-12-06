Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575467;
	b=v/2v4e3S1YrqHuVUpweBhpVfZePgmiY3lbym1TyuVmEeb6A+4od8XhyLrpSM0EMv0rRJ
	 mQbg5ZbuBqyhR2cD4arJlZFHdx69qLMYhdJqrcBDjyqKSeNAMpJRWt2A6LiL5HXPP9Tvk
	 7LzYDVTRJSKikqUkBMs71ARODkiWoTNkEO09yHyq2dAU8EQeV8LxPNZOwx2EQDloeSoYG
	 KKYBM486cBgSLs7W7dRphYCumnwxL9Il6IMyiruK4dTZ1emINeMK6ScZUkVzfnj5W1gXx
	 nZ/pwTVhaxu4KPkuN3VMmZANLZ02Dc+b1zuXgbOhQQzL+67+/uvfhi5AEikBEtYhdfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0ES0VCmF7HwZqo79F4a9oBHROXwNHuIs4JaHA8mWrRE=;
	b=TVc9aY0hFs2hwA7LZAOf3HsLYG3vqrN2bvTrE2nxB4pYHeqVK0zZPszesRaM83Ne7Xt0
	 e0ehDpCfQzdlJG6E/Rdrt7RF5xzHvGaVADgb02XjA74V21mPPMvk7d2y6UEsyPC3k3kD4
	 qF9cmuuG36XYYwdi08Q6s4s8zQx2JOFXTMu4zb+WCYHyIjHOv693X5AiMWN3SnfwbGo8U
	 tL1Mz7WOX6HKrMI2QkR8d7tzcT4zwx9OkMlURJSvIUKv0UjPXhrGT4BOahotiMiHSpKar
	 FuwkXWH5JFFdJmCyI1d9S/HSaPMWV/3lIoOMQEtqe1JbPb2M7DYk7s/aZSunrGg5YLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XJU9fcwH;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F4760A380C
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 16:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F4760A380C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XJU9fcwH
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so3110276a12.2
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 08:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575465; x=1797180265; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0ES0VCmF7HwZqo79F4a9oBHROXwNHuIs4JaHA8mWrRE=;
        b=XJU9fcwH7o8MuKB3f4iax00DvB1KCwF6QfWSFfAQrmKJXKXM2JbECqTIYIr8PoFLju
         RtfwjWd7gsKse7QnrJgCZNH90unmBw1VDOlpjfJOHd0YpHzh9Fn48Oc3TPEbMKlxqZBc
         P1xCUjQBhkynEnrM7h8t3s2iiTfMkIzoZicVVP/FgB/9NKYIYXLaS/5ZcuWlJCnC7BFS
         9LqJJKyHrSZ6DWOsGuqdWydDe1YxUWdH1b6w5Qui1gpZrV5mIEkNhIKo8qX6sypoaXpj
         ZtoZta78MgNd16batOA+M1d8PN1a6bqoD17T4jXyjmxT+zBcX5woGiR+guPVokCZaynh
         IteA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575465; x=1797180265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0ES0VCmF7HwZqo79F4a9oBHROXwNHuIs4JaHA8mWrRE=;
        b=rsayBPjgxAD+DQvJMVwqe0XmrW9YHQJxaLjJ28G6dVCsKp5C/G0h2zJKIN4FWjnKUn
         8Dn7wkQJ/sHXII4N7wSoVQhc+cRXPqjIFqPsE6LCVcoeCai3fonjkIl1ztMZ2AjRj96p
         kgDaWKFgJ5DUfhLHgf0d/F7POawtIw9vTwo9TNZSmaBHVXodXidqF5SgLD5mn3SIcbnT
         E1EIjbbFHYUwwQ7wYw+EUuwAaiSqqzOPbqvUchlMMudaY45XTjbWX8Mz25539pOwWf9t
         4gSc5D4bAYvlZQN6GWbEmoWp+xD1kb8o19Bz7BkZDEc9gtIYap/H0rVIb96FwREI2Ngj
         Trfw==
X-Gm-Message-State: AB4q+uHSY+nRzqU2adcA1Ox1IoQB1SfYAi+v3cdYWEBWrO6k80rmNlJj
	4ls6Wfh5LOnpoHd8wewq969xDRuWtP5d5BdJfgMq+qyMMOmxUNADwB8/z3O3H2a4xA==
X-Gm-Gg: AZFdTZcETdPN7jGHqgYDilt4xpMGodF7nWplxNO7ybE7P8vc62aXgf2epJkMOBozrjp
	z24tSmwHGX7CsQXn2SA83oONTbrqyup8pzbGDxBOxte2+1VBmeT829XttxDiPhpqYqFp9j/OYVf
	cokQdDl2qRBcZ4NmY3094VgQwQ+FBR3frYFlEeWDAJqE55I6UBFWqQPTu4vi8SavLgoT6MR6Dnl
	hANmZNWgmzikDI1kHOJRf9Pp+M6kyam/O/M2dVuqFOWaMkwQI5aE/UhhF3O+ij2hJ09uHPddkbB
	y4zf7E8+KKUqKG9MTAV8UKY8I+Vd+PoEj0s5NlyoChfoBU1LBXBL82JRvh2dfrGDsaL7jAN9z/r
	9ssp/BZSGi3MPZ0nkNlUXsqW+p4ANZEgRbaH+9kK23+PxaZxI9cMxPNFmHk5XopZnX9VxsjevEh
	gnu85ouEzodrfb5Dbp+c89p17kErSEbbzRoWp06mmYe4PXwRLfTcD7boOGFu2AvGEnJZ39cSLdK
	tajpVz8dNj7MPP6WbirCmQug07nwS7YBAsKeii2II4wTrUGMjHh9ne9j6pnX6lS8HR1AuV0SKof
	dH/Q39/zyjcFpRcK6BzIrFDmRj9UupgYyNdynBkrCq5F05Y8GxmByzmSZwkPTE14bMmBBJCb52I
	++nBK5g1h2epGoqYRoLk966AFAywAVaXArZ4l2uA6qxSLNAuLf8LG3r1KMNSKTiba1ZWJ7Znhov
	/39GVweiP/llbgYvvwHIRimb6I+q9bK7p35TVXAxMtZlkzZ5Di46jhU7CVwodo/YYk5pdusxeCp
	BFGdyiyPB0IcQky7CRviFyCd1jOAmjpm8R5eJcp+bNvNcucIuecMilVV1TGErjKXt8C610z/wrE
	YFtGd1pZ6zAcx9tcHL6DoxAAhJs05b25vcSCPhGLvFc=
X-Received: by 2002:a05:6402:c749:b0:6bc:a904:b3a2 with SMTP id 4fb4d7f45d1cf-6bcc0d6c000mr4819118a12.20.1796575465353;
        Sun, 06 Dec 2026 08:44:25 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:24 -0800 (PST)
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
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>
Subject: [PATCH ath-next v4 08/14] wifi: ath11k: check the pdev id of an RX buffer cookie
Date: Sun,  6 Dec 2026 17:44:06 +0100
Message-ID: <20261206164412.2654357-9-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206164412.2654357-1-julius@bairaktaris.de>
References: <20261206164412.2654357-1-julius@bairaktaris.de>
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

The software cookie of an RX buffer carries the pdev id of its refill
ring in DP_RXDMA_BUF_COOKIE_PDEV_ID, a 3-bit field.
ath11k_dp_process_rx(), ath11k_dp_process_rx_err() and
ath11k_dp_rx_process_wbm_err() read it back from the ring entries the
device writes and use it unchecked as an index into ab->pdevs[], which
has MAX_RADIOS (3) entries, and into the per-radio arrays on their
stacks. A pdev id of 3 or more reads past ab->pdevs[], takes what
follows as the radio and writes past those arrays; a pdev id below 3
for which no radio exists gives a NULL radio. Either is dereferenced.

Skip such an entry with a warning, as these paths already do for a
buffer id that names no buffer.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Fixes: acc79d981c14 ("ath11k: Perform per-msdu rx processing")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index bd4b72da47869..b7483c5d40adb 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2798,6 +2798,12 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 		if (unlikely(buf_id == 0))
 			continue;
 
+		if (unlikely(mac_id >= ab->num_radios)) {
+			ath11k_warn(ab, "frame rx with invalid pdev %d\n",
+				    mac_id);
+			continue;
+		}
+
 		ar = ab->pdevs[mac_id].ar;
 		rx_ring = &ar->dp.rx_refill_buf_ring;
 		spin_lock_bh(&rx_ring->idr_lock);
@@ -3983,6 +3989,12 @@ int ath11k_dp_process_rx_err(struct ath11k_base *ab, struct napi_struct *napi,
 			mac_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_PDEV_ID,
 					   msdu_cookies[i]);
 
+			if (unlikely(mac_id >= ab->num_radios)) {
+				ath11k_warn(ab, "rx err buf with invalid pdev %d\n",
+					    mac_id);
+				continue;
+			}
+
 			ar = ab->pdevs[mac_id].ar;
 
 			if (!ath11k_dp_process_rx_err_buf(ar, desc, buf_id, drop)) {
@@ -4277,6 +4289,12 @@ int ath11k_dp_rx_process_wbm_err(struct ath11k_base *ab,
 		buf_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_BUF_ID, err_info.cookie);
 		mac_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_PDEV_ID, err_info.cookie);
 
+		if (unlikely(mac_id >= ab->num_radios)) {
+			ath11k_warn(ab, "wbm err buf with invalid pdev %d\n",
+				    mac_id);
+			continue;
+		}
+
 		ar = ab->pdevs[mac_id].ar;
 		rx_ring = &ar->dp.rx_refill_buf_ring;
 
-- 
2.53.0

