Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463742;
	b=YVi79oFM9C89NbZcCm60stkhBL+8JNr/xcKZpjGN135cL+gQvT1zFvSznkV3ypYkNJje
	 3FHUgFWxKSiGORLoV7zwtQnMocfFHsPjwhBWr52sOR2MjXCE07/jN/g9iLjx4k1a0500e
	 PEEXwPAscNgDq2FMhcVyzRp7BwI7h1QP6dARl1U+Bq+nGfsiCwSL/ywayZbphkH8mH4m4
	 SXz91334PknX+j+lbEDRF/aUsfYi0CyAgRqtXUCTTOqeoTqVFdFxNBAhcCL+6GVesGCqM
	 8m9hTW5cVj+YoFUvlox5Ex7x7ZBBPlJQ4ZixCdpKHZD+kPW++3NzmpkFlxSNpprVaJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ai4B4Au1F1WkKc4i5ZuUzKqRXq0O0vpWW0GcQwwf1FQ=;
	b=zrUsqklaXekiihrjgeyd82C2MLnx4TPDT4IRKYQdHTfNf3Rxgg9PhGqnLuZggOzquGfl
	 GM0OdRkdrRfQBtJDxk3efeBXwtqoLGm4c04OaHljvgWi7omRqU6ACk/STz6DZhGgu43iN
	 uSJQcWGHamPp02cIJvtvmms39Db11Z+YMA+rA+ujfcWiTtiIemMGR0Jm/k8ssFhOt0Nk6
	 AjYwO53VKmec9+W/Vimy/e3PfooDOilZFv54HmI0wWtjgvITFNPLUE97/p/VONg2zdCxD
	 OKWVC672YIAtuxPOWRuySGW9LhVcDBDpl/PL1Vd6xI6LG56mheyLOrms98wq0Y/9oVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Sc7zvGkR;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C544860A262A
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 13:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C544860A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Sc7zvGkR
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5235be7be9so613376266b.2
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 05:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463740; x=1799068540; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ai4B4Au1F1WkKc4i5ZuUzKqRXq0O0vpWW0GcQwwf1FQ=;
        b=Sc7zvGkRfVRyRhlV1s25B0GSKxZXHpw9HKFlshhQYK3YvdXOjosx9n1ppcVr/3g4qe
         ooydBdNhbq5pvAeg/Lvr3NNl7gE4OvpLhzIrmhfLp5ZhNbqWItcAwu8uhY1sw9P+F1Nk
         ppyPT61NQUuiLMNTuGMJdxP/PWFWGD4f10COoJKKxD7VtmDi8Dz1zCKXy4pn9khHWmi/
         y4mZLvLTi0QtYJjCNoFNHokazYJKGD4bhYT8IlhWzIbw9yTJKNoMrMmmAq2y3jyLtFxM
         7M98n7b3+zsKdyGSTAT9e/aq7Epr2W7M289xz+7HtcINUNEFJ0bdFq9buqBactpdepwQ
         E8Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463740; x=1799068540;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ai4B4Au1F1WkKc4i5ZuUzKqRXq0O0vpWW0GcQwwf1FQ=;
        b=Sd5aElTEev+OKZcoR8Iqv792KApx44busQPiTZ1WuFNVTLCGMQ4SCV9MnNMCsqKCc6
         /w0AEKoVSAlkNNem2j+Th6vT6Ys7woGO80/+nvSGsDZxRud6p/LZ0YnbqVVaS3fzi6SA
         U+2K6U327ZAzI2MThlRhLb+z3ZWeBGBk+Pj/OjZO0fEl+a/CDAJAU2N46hbK+V0UjMTr
         5eSoW3EotxzLeVN2M+Ey+uRXcZWiPP0hmJskuIyOqGvavH41KYIv17sQ6f6Jcm12JA1i
         TcYU79goRfd6aLb7qAoxTheJOn8wmKlGHHex4UGAx/0Dgjpyryoq4NLO2nvRNRjsUopr
         lUJQ==
X-Gm-Message-State: AB4q+uF7m+dEB/CBgu7EnFrm5L0Fvc+na6w6aQ48CQnuUcCvdSGYUhJJ
	1VMe0cKcXumkJv2xrF1pSr6l9edE/oWq+Zngqbk0prTEyFJ6Zsyazo8SVTNqLmo85Q==
X-Gm-Gg: AZFdTZf5sVKAb0/IMHDeQN7ixvKvCDYcfhm7yGtL128x85bmDoQNckIz1lxcLdc5YQ0
	oA7OBeLCaGI7Q5i+POvWja4USfecAA4TmG9RCEGP97jmShu6tfY9dAWQM6aswR4PAFchJyaH+Ym
	2tBygYUTThJ2hlDYcOLBn34IacJEuqpK8CvX8f7CsZIX+pABbDynHF3rUG+0hd2+HTQwXl1Csx6
	sB9mwZGcmzYXqfu5PJ4KZe5SZFByp3xe4oE5aOy+mbtGHBMNR/GJm+tEt2xGQ4raZmJD6OHxlLh
	apZst+cMimOFf5qpFwPFcD+eiaAFh8McNE9/dqeNUK775Gk4gy532cTG2gReS8QluAarKKtreNu
	uXydaJVs4l8B5a4BxfS76SOGX4QZSVy79/71S5s+jP6XHZmhHaQJ35mzRSN+/EnIdMyqEQfNKz2
	kTPP6iuYGcI5klRnJCvo/KDELu02i9y7QEM+nTEKlPgNjdHeY+B4Aze/VgkeNkWK4Y4e3gqwFek
	VrKcGnBhNQkFk1R+k+eAvbrVs6c/xleMWsB3aNGQcuGkI0rqcAvAmkDBQ3s8MR6VxMn6Pe9eUwK
	XRqtQ49CWcSMwg2m7Gjj5q+XyS5w321AYJ2//OsLuy/GubmSKMeFSXjVvhHFA9I2p3tYWtklayc
	AhszOYQrDsnVVj7tcvf7bjgKgmRmLVFDNKmvU+vlfwK3MdxalO9g/LTOuC6eHlRRgik7AYTW75v
	iYjmuIar+iIOnMhXGJXN5QpBBFry7ayp7ldpYw9koYbtCmnYPHZMDQqavdmEEduhaY60wTO7fYN
	O9aFZYiHDbzzt4hKMf3knXwDTR0Dt21jDWXi0WBsOUFoxq/d390EEOn3wqACfkdFrz9Iqc0XmJy
	iR9DPw64hlWBPHwOVOG/qxxK54KMX1dOOO4kdJa/Nkq9tvnWmORbZYg+jQ5zLsk=
X-Received: by 2002:a17:907:e8f:b0:c59:b602:7c94 with SMTP id a640c23a62f3a-c59ea81622dmr1136361666b.22.1798463740209;
        Mon, 28 Dec 2026 05:15:40 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:39 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	John Crispin <john@phrozen.org>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Wei Zhang <wei.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next 07/12] wifi: ath12k: keep the 4-address mode of a station over a restart
Date: Mon, 28 Dec 2026 14:15:27 +0100
Message-ID: <ee76e58887ba085b44af4390d25858b596c8a53b.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798033252.git.julius@bairaktaris.de>
References: <cover.1798033252.git.julius@bairaktaris.de>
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

mac80211 tells the driver once that a station uses the 4-address format,
when the station joins a 4-address AP VLAN or when our own 4-address
interface associates. After a firmware restart it adds the station again
without repeating this, and ath12k clears its copy when the station is
added. The new peer is left in 3-address mode.

Keep the setting when the station is added again and send it for the new
peer. The private data of a new station is zeroed by mac80211, so the
setting survives only for a station that had it.

Fixes: 2f57f737dbf3 ("wifi: ath12k: Add support for 4-address mode")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/core.h | 5 +++--
 drivers/net/wireless/ath/ath12k/mac.c  | 8 +++++++-
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index cdb464b91dc86..9de271a55f279 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -538,6 +538,9 @@ struct ath12k_link_sta {
 };
 
 struct ath12k_sta {
+	/* mac80211 does not repeat it after a restart, must be first */
+	bool enable_4addr;
+
 	struct ath12k_vif *ahvif;
 	enum hal_pn_type pn_type;
 	struct ath12k_link_sta deflink;
@@ -551,8 +554,6 @@ struct ath12k_sta {
 
 	enum ieee80211_sta_state state;
 
-	bool enable_4addr;
-
 	bool is_authorized;
 };
 
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 5f5b77f07d997..74dba647661e7 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -8010,7 +8010,7 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 	 */
 	if (old_state == IEEE80211_STA_NOTEXIST &&
 	    new_state == IEEE80211_STA_NONE) {
-		memset(ahsta, 0, sizeof(*ahsta));
+		memset_after(ahsta, 0, enable_4addr);
 		ahsta->free_logical_link_idx_map = U16_MAX;
 
 		arsta = &ahsta->deflink;
@@ -8159,6 +8159,12 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 			prev_ab = ab;
 		}
 	}
+
+	/* The station had it before a restart, mac80211 does not repeat it */
+	if (old_state == IEEE80211_STA_AUTH &&
+	    new_state == IEEE80211_STA_ASSOC && ahsta->enable_4addr)
+		ath12k_mac_sta_set_4addr(hw->wiphy, ahsta);
+
 	/* IEEE80211_STA_NONE -> IEEE80211_STA_NOTEXIST:
 	 * Remove the station from driver (handle ML sta here since that
 	 * needs special handling. Normal sta will be handled in generic
-- 
2.53.0

