Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463740;
	b=AJw+iG8s0XDHkHA2tfjA2s9QQNDOvlTrPLdcyDG+Lkptz+ohT+EUwd4U+Fnn+puOy/fa
	 wkNhv5RgtIUA7uVFsf9bxVJEKYMwbwaDxz1r7reJgYEHZLSww5xwDKJyCgffLacSRrt1k
	 VCejmocTz67bMQxCZVhZJekLia1xCMgAPrj9OoXFbtzWb8r89Rr7OSTcIUnGIs+wg/eqE
	 HlkFGo3Z+tnaK34Wj6wQVSjZtU2FCcaWsM5IWdRKr2diM0zS2RmE80/Ti/FzY5Z5dBJaR
	 FGlmAfE1NybqtqHrBysE7RFxa2tAhMcjIcVI+MKn4L9CUmOswmx5MOLN0gq98GBywWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5dUPR1Xs+4SjOVqsThiJUCo9VIrwxWFbcIgwIyZThGE=;
	b=1BSZ657SFerR8tp2oWJoQIZplMZv/9PJ8zurbCRhESJUvgmNzyPH7TNOA/WQDjCHMKxM
	 HdL/Hqg2JJ5m5HC25lP5FIXGx/3axr+F1zO/IwgtVOrDI0LlNk2ah/dblxA2P2yMsgv/Y
	 GBky4sdU4wE3XCrqBOwGk7tAJgVMj/vkFhGidvoL3tpDNPkaTU3qyH0l7YcwtfFBauzip
	 aO2DEigRtG//8P4g8J88ioN8AAo1eV48IXn/oQu3MPTa/xa7CGmGxNscttGbEkU4tLbJb
	 U8vXOHewxcMa56kx0O0fyC+ZbnTRVqyP62//1kYvw+E+oLk7WcHjs3OdoJjNDohC+MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="NpPJFS/l";
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B22560A2603
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 13:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B22560A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NpPJFS/l
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c59b602888cso864137866b.2
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 05:15:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463738; x=1799068538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5dUPR1Xs+4SjOVqsThiJUCo9VIrwxWFbcIgwIyZThGE=;
        b=NpPJFS/lIRuu0uVO/ucx34Eg9osBX5vCyW7fW9ORwLX2OL6OvpZvdmoXISU0HU/oEd
         h5WyRax4+wRFncdTauGqlaAZQIPm6aqUduaPX8gs7ayoow1Fq5B2YtWoZ7mjBuy+YTm1
         UedOFjLhsiB4mSQRcVf3MUMv+A+d99GHYkrpCz9jQEhdMSZsnJ4n7pexSWMEW1fzIN2j
         mCrI9dg00wX+thp5uPlvvI2fBfmAN+JBBGfDxS8vEeCkgC/g01c97yjFGu/yI6mFNqhl
         57+NMBxXssxSsQJhSeC8OaPDbYydGyO+/XL+p4X7FJI145Pw8YXBIu97HVhoA9KyA5Et
         ulTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463738; x=1799068538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5dUPR1Xs+4SjOVqsThiJUCo9VIrwxWFbcIgwIyZThGE=;
        b=g+hQx4y03NT7ZiclsKOF8Mj1DCU7pEC3grpRGpBoRovUezhRFwKyyxg6DcOalWriuL
         gBo44w9ekx/hy5QJjm+lC81tHFIDREgnnece3Xi4GS/q6OPvbTVeWIUlMVMtYBgfi2CZ
         9LJNtYWCXA8zxy/jR4NsQWc7VwTJ9g9xRBmofXWG2iE9MFWaXaCy+0aWXIR0lZQ+DPGS
         tiNxLd78reGtpDYzvnb5fTK7rOBWt+CeOCmINHC49cuzmQAKVOI1L3E8IO4iEyR82sJk
         HIn0tHN06vO59edsaAswjXA9o/ZqPjw3isREtw0IbN0zw9BeUuQ57uAEGohRu+YLH8s2
         h+og==
X-Gm-Message-State: AB4q+uFl/2EWpvac/WBTf5aA8Ikvjo8GJjuELvAmmnk45fun7gWdtHaS
	qgJyLJh8Nt1mbdTCY3DSjlf9WGsqPq+pl6cXTKEQEuNRR5j4s1Y6yxUGIhAdNbHAhQ==
X-Gm-Gg: AZFdTZcaZDvipvD41LIdtsJfYgBkQU4O78W2jhT96J6Xmin1OWNbde/6m/hPR4oqFhs
	k0RHpvwcCdnShpUmEjjq5aeCZeA1Rw/raLAgJJPlPMxLPuXGp0qgWKWV0WRi80GKTAN8s1r5xPG
	SKYxhWjmo/VPUtrD9Rnvy5ItTQxpTLWGu7O1TQjoePamMWRhYRSiH7gEKBTgEGJsqje0PnejIHa
	iPeVOchnDsYd7/TXgJVMDKtwliZGAjptIIkxNkb6zwagGDQOGgzBbFjGde4ZYrWRBrof+6AGi/9
	Kwsl7TOVevUx3oELkfGi0x+3aNG8Eh3xhLZ/QZ8zeW+7lDznOgC3C7Ltk5ij6PVCekuGouIwhbL
	Y92DRN0asOl7eozjXiozBgizmiOF30KwKFqvD/3LKuIpHUX0NB5TXzmJL9SY1p4uaUHoS2mXSht
	qxCP1Vzf5S94BPaVLXk44wJkV43q2nuTtvLBNLZhyvt51fyb3pjXoQy50W8reEvGimUd8p5VV+A
	Q9A+H42guY8xwhwd2zxpA01asEQ0fFgHk8s/AUF33+DgfLdHQvvozonab/529OCG+Ly4kxsHgju
	A0UJbT+m5Ufq/Nt+XbBxpWwTMx8I0ISjCaNpMosvBUWZp6U/GG1uZioEgciX6UkE3FcT0zfbMHo
	rHOOwdQZEjA5W60Z63qMNfhuBdOzoSmYRA0PWK10zODeqS5eFFx+1V4lY/ghbedWP43a7lbn6eH
	tBJQociTSaozb9n3gl+pCquZgNjB64bAT6fe+noKiJB4rbYTSUPNyurn6yJRuWp+RO9VkYLs709
	ZTKLBgwj2yIf/glTFf0NYd2kOgSpM4dYBlrYBA7syWs4hg91cNou1JMvjaVytQrMqLpEgreoui2
	iSb2WJP2a9PSSqKi4z/rYGCSWZRxHOKhVR6+vl/ZYFeFfT6BBmrGGN91jhmF8FU=
X-Received: by 2002:a17:907:928b:b0:c55:5357:606e with SMTP id a640c23a62f3a-c59ea8264bdmr1195149266b.32.1798463738456;
        Mon, 28 Dec 2026 05:15:38 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.37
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
Subject: [PATCH ath-next 05/12] wifi: ath11k: keep the rate mask over a restart
Date: Mon, 28 Dec 2026 14:15:25 +0100
Message-ID: <f0ec66e50cdd6005d38a125b2fbca6b3658e469c.1798033252.git.julius@bairaktaris.de>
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
mask, and ath11k resets its own copy to all rates when the interface is
added. The restriction is gone, while mac80211 still holds the mask.

Keep the mask in the interface data and apply it again once the
interfaces and their stations are back.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.h |  6 ++++++
 drivers/net/wireless/ath/ath11k/mac.c  | 13 ++++++++++++-
 2 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef24..e6490635cad53 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -359,6 +359,12 @@ struct ath11k_reg_tpc_power_info {
 };
 
 struct ath11k_vif {
+	/* Set by user space and not repeated by mac80211 after a restart, must
+	 * be first.
+	 */
+	struct cfg80211_bitrate_mask user_bitrate_mask;
+	bool has_user_bitrate_mask;
+
 	u32 vdev_id;
 	enum wmi_vdev_type vdev_type;
 	enum wmi_vdev_subtype vdev_subtype;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 013647eb41cde..0dd59651880fc 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -7136,7 +7136,10 @@ static int ath11k_mac_op_add_interface(struct ieee80211_hw *hw,
 		goto err;
 	}
 
-	memset(arvif, 0, sizeof(*arvif));
+	if (ar->state == ATH11K_STATE_RESTARTED)
+		memset_after(arvif, 0, has_user_bitrate_mask);
+	else
+		memset(arvif, 0, sizeof(*arvif));
 
 	arvif->ar = ar;
 	arvif->vif = vif;
@@ -9263,6 +9266,9 @@ ath11k_mac_op_set_bitrate_mask(struct ieee80211_hw *hw,
 	if (ret) {
 		ath11k_warn(ar->ab, "failed to set rate params on vdev %i: %d\n",
 			    arvif->vdev_id, ret);
+	} else {
+		arvif->user_bitrate_mask = *mask;
+		arvif->has_user_bitrate_mask = true;
 	}
 
 	mutex_unlock(&ar->conf_mutex);
@@ -9282,6 +9288,11 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 	if (reconfig_type != IEEE80211_RECONFIG_TYPE_RESTART)
 		return;
 
+	list_for_each_entry(arvif, &ar->arvifs, list)
+		if (arvif->has_user_bitrate_mask)
+			ath11k_mac_op_set_bitrate_mask(hw, arvif->vif,
+						       &arvif->user_bitrate_mask);
+
 	mutex_lock(&ar->conf_mutex);
 
 	if (ar->state == ATH11K_STATE_RESTARTED) {
-- 
2.53.0

