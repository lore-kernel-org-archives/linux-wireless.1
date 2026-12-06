Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598291;
	b=oaNBo9d329bcy9XOwjDYoM8rreJNM2rk7KsX5E1aEoyvRyQ7QFpqsqXfOehHnWUbk5Bz
	 VKyXhW2iL+HaSljCAjxpAFRJKk0wUuoRfmJJ/eqOV5OX+o97h0lQUnu2njM+a+9yB3+c1
	 xA7dIKhLItzrjH93GMd9beA37wFY6RT91J9upI8gQDBBsS8BcpWBiq8a212BuA5rZ3Efi
	 FquYOpP7cyJRlK4KgOPotV2WtI2UOS74uYxUohXQZ4aCysRaoWbJFNM8KUQcZ/dntZ9rg
	 m+GOLEbxlRWAVar+jgkiYHia6ILcxo/COfToV5izjsoUmLpkc+ZC3mjZzcwCZPRZE1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c58G3jusOdIfM4fAj2kJJvM8jn2HgQymQ2LPRcHM/HE=;
	b=fIoYXJj52WN1C6Tcj+APYuizoq2fQ/zYYtjp6IyFKCdmDh781726Eod3UtsE3uQW+4Zw
	 VDg+zwQUOIxCCeLu80hNW7rS9a8T1u250KQ7G2jkWdWu6bkqDsj7dM8JjNA39TG33vVjH
	 X+2oJJUeydv+qrIoTI02G2QI19MtPKkOI3zDFrwo1ykz9LYaNZJaSAZBrZdr1sc7FvbhL
	 pNXj/TAGYkp3xOLsxjAHqRqcnI3oQ4QwVGNFelQfN50PCedfbf5dQpnyWqNt2jiuuWAIm
	 3s+cxhFDKj1gm3PHdW3T3uR9LgFoEyvrglN/0u4Ce9fSnPyJU6Ap/wV6aWjiipA6o0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=J6uwfiAB;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1803460A380D
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 23:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1803460A380D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=J6uwfiAB
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c553fbacdfbso104567166b.3
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 15:04:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598289; x=1797203089; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c58G3jusOdIfM4fAj2kJJvM8jn2HgQymQ2LPRcHM/HE=;
        b=J6uwfiABW6wMQAbkCoynITlsjUfcNAoToFI4xQqwJ5xncK+VJgY5OWu0bXwzPaG3di
         ts6bx1eaGJK1Xidspebtnsv9y3/9sMomhCLuUpv/2TaePo++NUAkxkZbNL1i80tFCxLp
         tiD2GOK8OrdGbbNlNfhDAOngJMVWD2IQWNPuxWmYkhOeaIpOSnya4Rw8UOqVsQOi/2Pg
         NigXqItmxouKCWHPqvDYjRX3VCjWVQmhayXok5CD4bRb0kh4LoWXW1tU31AjXBrDvJWF
         1jd1tZK03hatuNeSY8zf4Pkoz1C1eUSS8fVT4dBL7keVjix/f1vEhgXpBFvA0dsKyVxz
         pObg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598289; x=1797203089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c58G3jusOdIfM4fAj2kJJvM8jn2HgQymQ2LPRcHM/HE=;
        b=pgoleRUxzl1gwMNgUYsaiNwlzq6K8m1jXId5KtB3cHxKDw3iw8MOl/GUFWlIh/8VJy
         4DBopFw7xGnwcVPugKc++9pFL+3RTTBi7KqiZBVo+RoRRX904PYjh0+e3GJbjzWgH4Qt
         nTLNNw0b7UZ2gQhBw7oSPbNpeAu9+Aw36yphrlEsSX4ow3/W5j8Z2Nnod9+Z5ZLKuvjN
         dYW96klw36U5S4551F6wfQrj6WK0M4OT8ZhuQ0SJYKLAG5Hd3jpZ4E4nKxhX6bwOaL36
         Z3qwjf127n1WfJvLdOaNbVvUKGST3NcyFg2/df/AAJh1OdIyfYNX01qjCTxaeK/Yzupd
         XJFQ==
X-Forwarded-Encrypted: i=1; AL+hErH7SAfAUDm0PValtCL9oKbbeAWZpD8TvmfAnXW8trHEa9rBCaz6rOcy5C3HA28/ZsYMIm+xkxe7S0FgyU6mlg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Oig+saATwxSltL9ZExWtiQHFz6MGMni1jCA3nAwrd4/h3zhr9
	K4lWUJJS7QZI7HnFfOTVkJKM9a4LsWZ1fN3uClKDgTHKP1JhHqBrtu6zQ91x3iNbKA==
X-Gm-Gg: AZFdTZcXn5gaGCc2V/Fk9jbxm7SrpMXjhQ8KZGvHmIUq5SvS2lYuj+yw1EalBDpRkwb
	d83KalxROZvFdVcoscjGFQaBNqaF9j5yEve4uWBWrb0EnSas651mP/9EWFNCTYt3W8WZqfl+Udq
	ObUbEdwP8wGkXKFv3EJWTi0ct1eZ2CVmbnN85b7i/SGvouhG9Rp36GeygSsH8anIdqQoT/yBcyb
	4DMYjSiEbau+er6cZp4ui+5Y2XC/O8fQi0JHNumucTiGQ760i3H2Ne3PlAM3D40BMHSdhncCwvc
	65dxWjqQ0yg7PkES6HaFSAHmVOiDrKpBpVapFpCkzJHaM1alXiqXputfd57IxaP56PqWcjt0yOs
	ePt9amA/IG+AnRQ7IRr4gQywV8gFnBY4sRXt408GYFzw+DyHMe4DhJQhq3L3PJU0NdeutdqVowR
	0O6Sb9znHHs0H5z46IQA9J+Ax06Q1r7KKUqVtlskJfdOQOvdgfzIszIbaaDEgkToomUMa9tH3xN
	wcfuih9G7lK9lMNqeDLVOTSWKMU0SKBD5364aBN4WVV9hvyQobOd6JUYTnUAYJ7sK482btpp9nI
	McnSrZbQPQcW378u4sgLICjyXRG0VKy9SVnhkfsXkHjBGT4R59ICknTt2/05fEF9tHMMy+L1eBo
	CVnmmek7wgPcyqpyU8nUgXZU/08ARg/4Nd8P3wru0zDclUsLuEo8U0GBS22QZm9xOVAJeJcej3+
	NA3Vjr9hZamp5B7ZGBCWqYcQJP01VPHNv822IiZuy91/d1ntSoFQGQuLY26hp9dxBxAtaaJyXOL
	SeOyDNyIG/k7I/TBtmsbVn5SQa5PEllArMQ8ZE1TUpLy5CmO1SZ3dH0zQK/aY3TNJSUbCMjTzwI
	11w3gK9ie1hmbLZ+yJCWloBMlQ7pZsdWs9yfGB1XwdM=
X-Received: by 2002:a17:907:d16:b0:c55:4b52:5116 with SMTP id a640c23a62f3a-c554b526915mr175187766b.26.1796598289434;
        Sun, 06 Dec 2026 15:04:49 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:48 -0800 (PST)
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
Subject: [PATCH ath-next 07/13] wifi: ath11k: do not fail a station state change down the list
Date: Mon,  7 Dec 2026 00:04:30 +0100
Message-ID: <20261206230436.620621-8-julius@bairaktaris.de>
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

mac80211 moves a station down its states whatever the driver returns,
and it warns when the driver fails such a change ("Driver is not allowed
to fail if the sta_state is transitioning down the list", and
WARN_ON_ONCE() in __sta_info_destroy_part2()). ath11k_mac_op_sta_state()
returns the error of the peer delete for NONE to NOTEXIST and of the
disassociation for ASSOC to AUTH. These fail whenever the firmware does
not answer, for example with -ESHUTDOWN from the WMI layer while the
firmware is down for a recovery, or after the WMI timeouts of a crashed
firmware that is not being recovered, so a station that leaves then
triggers the warnings.

Both branches tear down the host's state for the station whatever the
firmware returns, except for two early returns. On a vdev_start_delay
device, ath11k_mac_station_remove() returns before it frees the rx tid
queues, deletes the peer and frees the station's stats when the early
vdev stop fails; mac80211 frees the station all the same, so these
leak. ath11k_station_disassoc() returns before it clears the peer's
keys when the RTS/CTS protection update fails. Log both failures and
go on, and return 0 for a change down the list; the warnings still say
what the firmware failed.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index aecdae6db2451..e68389552e7e2 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -4981,7 +4981,8 @@ static int ath11k_station_disassoc(struct ath11k *ar,
 		arvif->num_legacy_stations--;
 		ret = ath11k_recalc_rtscts_prot(arvif);
 		if (ret)
-			return ret;
+			ath11k_warn(ar->ab, "failed to recalculate rts/cts prot for vdev %i: %d\n",
+				    arvif->vdev_id, ret);
 	}
 
 	ret = ath11k_clear_peer_keys(arvif, sta->addr);
@@ -9909,10 +9910,8 @@ static int ath11k_mac_station_remove(struct ath11k *ar,
 	    arvif->is_started &&
 	    arvif->vdev_type != WMI_VDEV_TYPE_AP) {
 		ret = ath11k_mac_stop_vdev_early(ar->hw, vif);
-		if (ret) {
+		if (ret)
 			ath11k_warn(ab, "failed to do early vdev stop: %d\n", ret);
-			return ret;
-		}
 	}
 
 	ath11k_dp_peer_cleanup(ar, arvif->vdev_id, sta->addr);
@@ -10066,6 +10065,14 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 				    sta->addr);
 	}
 
+	/*
+	 * mac80211 moves the station down whatever is returned, and warns
+	 * if the driver fails such a change. The host side is torn down above
+	 * in any case, and the warning says what the firmware failed.
+	 */
+	if (new_state < old_state)
+		ret = 0;
+
 	mutex_unlock(&ar->conf_mutex);
 	return ret;
 }
-- 
2.53.0

