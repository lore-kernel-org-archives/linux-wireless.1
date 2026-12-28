Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463741;
	b=1I9ikxOJaHn0BUV11Ci8bFMnb4Qf7QBRTdMy5uc5xK4AAOjr/bw4LNQJTfF0cGliYySA
	 65FDyRhaMUGuH1I3xBBGRg8BmUZr0NtJ2SQ9jZbzJlfItk8oLMXmddR3aRlQGS/C59EEz
	 DX3oZgdL9VxBhkIeZ4FYmu5LAs9IFQlkk8l9lk8pD6iRpAtOlfIubVc7CWlBUzCwouFyu
	 D4WtJ9zvSgtqccXXUaumaNyvQq/uUFcWbIx0qCJAhbVx2BeZq4aa3YUgLyD7amw1z3bCM
	 RYp6hGvRQx25Z8BaCzvyVXGmc8wLK0MYLZND3Dy9GUMqcpAoxobuAe+PyEZ/0g7lURA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A3+k5Woyh5JfWi5qmNqqct+cWhP4q4m8DgNyfYxWAOQ=;
	b=X/micUEdr7Z4V8hwN4YPql88fEmIIXO5uK3bSxIzKMyQixZ6OOJn9Mh3NDxhPHh8ubbc
	 QLD97It1Ud4mmJkIKgdLsZqAQQJiFiKR9NbLEIGvg/ijJc/rxmPSoB9/TTHIu2LIAjm+o
	 3H2OI936VkmuVibrLp80bSL7TWOERhSxBEoD1j4opvooNbUUe5Bdf4KBaFXktVbSbn7Tt
	 wuvkWiTXIV8iebE0aPv9pPX/Cae4WDV2Rib7COrlK2S2IPvyI6ZQe6qrh9RJ155kpZQ8w
	 jBLlQgZVpBfazk/MNm+IH/jZYBIXjaC9rzM1/5UZWpZTqnJeJCgZe/kI7yJqstg1K/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="OOep/klO";
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29EED60A261D
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 13:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29EED60A261D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OOep/klO
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5235be7be9so613374266b.2
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 05:15:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463739; x=1799068539; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A3+k5Woyh5JfWi5qmNqqct+cWhP4q4m8DgNyfYxWAOQ=;
        b=OOep/klOiTBL6P0ihufIq8cZcOVNWeMkiRCUP6cQaT4pfLrPsr7IdmEE5UGYk6jwMx
         LoXaf20WPlGvFqip5eW073sQxOFuZJul8Mq9OdqAsMbeQ6y1dtlYcGBQ+a/mIEvol+IY
         AJ7V0sWCLErlW0WhFiUan7NzGwI4hgnEDOsDp1LsIvQzhGrF3sqMBAMiGUDkyxKSwmmp
         rMrpKYFFC1QIktODw8Hdu2vjrTGrkPDz0j42dOgNL83SnhlaHFcmyFYR9Yjzq69M1wsF
         4ewNDgRBP4qagyJ2NLqvXYwuHg+H/nJh2RU8bL/ANMi0IPFKK+pX8kzFQ3rmNILPG9iG
         Jnvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463739; x=1799068539;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A3+k5Woyh5JfWi5qmNqqct+cWhP4q4m8DgNyfYxWAOQ=;
        b=amE/h3VqMLSjHmFFAokKMGd22eYc8W8prmmHqpCMlUmSOACvqyzE7/DisKVRQPzsfD
         egnU30OJHFLbnAv2Y4RNVI74l+fVvHHgH1D4t2F1vhO/AuEnfPBZ6HYeGxzGiGCY8fyo
         TozRSKCuVYmBt+m+rXesWzgoWkWYdmH6evmXLL/UNTUr8NeTjTc6tEe1/1Pm/HVWnytz
         f+Wwm0N073vXYke0eYFApjk10Ep9jh5lWa+tha3lOJEun7dMlF3lj4D70fV2PInUbdFU
         QjTeuNCtXS+EOJ2xjuEfHUAf16juqPeLh29MWXR1wq27YapJLVO1VDBtWIS+N5LL4c3a
         ZNmg==
X-Gm-Message-State: AB4q+uEYsg7ZDhGNynTIhwAbGqpIdO38fq9HFdwnkhl5u/Qcy1iilgnh
	b6ZaJlXoOMv+gttGESOZC70JeYZ8Olm8EZ2AmdgSkAJ+V892oJGeWtvvrkY4ZiX/4A==
X-Gm-Gg: AZFdTZeDnGZ4JveSS6NzLkL5EqUyA0DYsk7FM5cCdQuAYoPuJBP0MptyfXueAJPCad1
	pzuMVVeBoawGOAsB/Bp1TiTE49uK+tFFPIzapKIzIHf47b1HgrGrKjGZIDDkf1n6e0l5Utlnw+r
	QAvjqz/F1G/lpDSwSLjZxrHnondhlVi0F6dfT1asDhfJU6WcffwzkCUtqZfUvyRX43QxIynncNr
	S6kX0q8vhJW2SOw80lr/W6ajw/RkE6xzuupkSXN2+7Xa2dUdVKo89ZAwvM2HMpYcv2JH2pS7zTl
	kkZ7mJcrpYkMG4rXD9YyINyYo0TH5M4a5Hv5SuqXO6IUDvep9IRjsA4sEk2B2glMN4jxgbnG/Hl
	MNIoT4S8AgM4/XeBp3N0ay3vFrOmGKBHj5Ajlka5EDZq+5g0Yy+Fs+v71N5LABQUmI6L42IQJ7n
	fqWxTQR4npOl/7R4pNgb4m8/HUHu8ZEBwFefosVkuMJznL+/MFsWcmuGYFrAa/veLFuJna6e5Uj
	VOrdPro+GtaA8ydYJTCWeG5MWXUk0m9BnRzPmHGCjb5V+FzbHkME23ehuV3dGk7KqN75iTJxuKb
	EL4+7XwCNDRTRRlbm7YDeZic0Bxo6FWYdH3TIMiGK8UKfGPSLddadnuVsRTyCd1O+i65CQ/SJPV
	e1mtovZ5FPrEr6MhkTK/eFwbCZkW3AEeZsYbX05zkpMqPXibfmfH/TAyUPgcgXtvt7RSbBr1y87
	0ZcHAIzc/PA+0Pnl1Zc+0zkdSW6WGh9dzsI5JHCDYOKyTgAWHeUtn0R1cYI3xw3y3CRum44aROw
	p4S/MHRoLzFX7jnAzJESetsLQao69qUovXbfa5WgCWp2KBJKWB9OB4s598SMlZXlnMkV49JmN61
	1HGkCWcbeclVsSP2DmJEHLVcXkVuoAnodvPqFxnX95Ep+BnZX1NohekH2csHcs0=
X-Received: by 2002:a17:907:db15:b0:c52:732e:b36d with SMTP id a640c23a62f3a-c59ea94561amr1191046766b.41.1798463739300;
        Mon, 28 Dec 2026 05:15:39 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:38 -0800 (PST)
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
Subject: [PATCH ath-next 06/12] wifi: ath12k: keep the rate mask over a restart
Date: Mon, 28 Dec 2026 14:15:26 +0100
Message-ID: <c3ce4ce4fd0ec81761172135c45b337735831741.1798033252.git.julius@bairaktaris.de>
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

User space can restrict the TX rates of an interface ("iw dev <dev> set
bitrates ..."). mac80211 passes the mask on once, when it is set. After
a firmware restart it adds the interface again and does not repeat the
mask, and ath12k resets its own copy to all rates when the interface is
added. The restriction is gone, while mac80211 still holds the mask.

Keep the mask in the interface data and apply it again once the
interfaces and their stations are back.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/core.h |  7 +++++++
 drivers/net/wireless/ath/ath12k/mac.c  | 13 ++++++++++++-
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 172a02dd24e1e..cdb464b91dc86 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -367,6 +367,13 @@ struct ath12k_link_vif {
 };
 
 struct ath12k_vif {
+	/*
+	 * Set by user space and not repeated by mac80211 after a restart, must
+	 * be first.
+	 */
+	struct cfg80211_bitrate_mask user_bitrate_mask;
+	bool has_user_bitrate_mask;
+
 	struct ath12k_dp_vif dp_vif;
 
 	enum wmi_vdev_type vdev_type;
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index e74f8437e36a7..5f5b77f07d997 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -11098,7 +11098,10 @@ int ath12k_mac_op_add_interface(struct ieee80211_hw *hw,
 
 	lockdep_assert_wiphy(hw->wiphy);
 
-	memset(ahvif, 0, sizeof(*ahvif));
+	if (ah->state == ATH12K_HW_STATE_RESTARTED)
+		memset_after(ahvif, 0, has_user_bitrate_mask);
+	else
+		memset(ahvif, 0, sizeof(*ahvif));
 
 	ahvif->ah = ah;
 	ahvif->vif = vif;
@@ -13767,6 +13770,9 @@ ath12k_mac_op_set_bitrate_mask(struct ieee80211_hw *hw,
 	if (ret) {
 		ath12k_warn(ar->ab, "failed to set rate params on vdev %i: %d\n",
 			    arvif->vdev_id, ret);
+	} else {
+		ahvif->user_bitrate_mask = *mask;
+		ahvif->has_user_bitrate_mask = true;
 	}
 
 out:
@@ -13833,6 +13839,11 @@ ath12k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 
 		list_for_each_entry(arvif, &ar->arvifs, list) {
 			ahvif = arvif->ahvif;
+
+			if (arvif == &ahvif->deflink && ahvif->has_user_bitrate_mask)
+				ath12k_mac_op_set_bitrate_mask(hw, ahvif->vif,
+							       &ahvif->user_bitrate_mask);
+
 			ath12k_dbg(ab, ATH12K_DBG_BOOT,
 				   "reconfig cipher %d up %d vdev type %d\n",
 				   ahvif->dp_vif.key_cipher,
-- 
2.53.0

