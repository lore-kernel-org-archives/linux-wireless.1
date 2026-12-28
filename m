Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463746;
	b=iE2oz/MJM12HH2EMpK2xmQwofBnIGechrzodMqjJvjqPHwEBsbNOEvBks+NhobUP50pW
	 Ga7z+DCqZVlRSWo92IAnVLjo4Lw1FFB7aWcuxJ+uM8QSYQtKwVJCiTJhT6OZqtjbCLtAp
	 64/ZxT8DvRMFJ0oVaDdgoxks1kAtJgwmOYgM/tm+xINWO1SIszEhvMKZlCepAj4CeIaKH
	 6L22paJHcFJAxApOFBHKAAtqsRUpb8GlBQhaijG6qWa0aRz+BQzA+bXZHKr2g1wACqDMJ
	 D9Y3zjMY/DGedG88Kfci/kp7QZ0+ignUsTt9eFU2hFlnyfS+knToQy+VV2UHVtXq/Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XL6q1+Of+hXTwvaWXgvA8H1vkE23ZSZpwA+mLnZxwbU=;
	b=1Ponk4FcnTPQow0SSNp6HR2bs+E6pvbzDhmOVqKgifsT/F6UfJDoaOTWWlEsfDqMY6AY
	 tUWfBWuqSjyznF9LW9XqJCxkBKnR6qdWPco+Md1IS/BUNwa9kZMf6smJn0Z45v4IKgRHN
	 HXZWE5lbBk1S9/5Zpm62gBtUM9GzeqD+z1uNDhNR7D16XNbUpbWbPrgXzRsATWaCDUhDc
	 mLmdbajV51drvC81hdg1z8n87ll6Gt5Mr4WTE+NRpsuF3fW+WPRmF3Vx1JmTwmAuH6XUg
	 hAuHTbm3/pBcAvA1dWGbN1oRLDQSNCr8fC/y3MU6C0DAcIdH3YzFyzyNx23W0iH6ICA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=obe+qq9v;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBFD6606A6AE
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 13:15:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBFD6606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=obe+qq9v
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c598e30a5a8so747310066b.2
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 05:15:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463744; x=1799068544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XL6q1+Of+hXTwvaWXgvA8H1vkE23ZSZpwA+mLnZxwbU=;
        b=obe+qq9vGzy40YbTM3ZlbAzqDbbUmCz4u4q15m77FvqihU8opFEO7zCCA16Z9LoFYX
         VoTB0XF38NbllYrWwLMQsNZORNC9jkZj3BwpwIkbzzOwgrW3yyi16zsslNr20a556AWx
         4OgdZWHunU1dRLL+267fvQWO6Rf+xkaVVPOd3YuK9KIqwPm9ZRgxDuVNjC6zeIRhPgC4
         yJobwPOv4BemAc9JkMVPYlTl1Ic7iSq/ixui8cszsXbylLYsb4KizmsyIkuJ9fowgWux
         4KleXK4b0GpJbfplGTUlp7b5kxTdf1OyGSXt4wo4IQdRILJnYNj2X6JqL+a5nd3fIWXl
         JQ9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463744; x=1799068544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XL6q1+Of+hXTwvaWXgvA8H1vkE23ZSZpwA+mLnZxwbU=;
        b=Lj+DnKg3/D75BNPHgaFHHaXhFxYM6JNXQJZplH2KWgwn0212dH0W/coZjEx2T73Dj/
         uD/QGMEfiaUE2eYfDOn6J2oUuqcJEi5EPsAH5fpRDrVOJ3GR99ii11oa5rqyC5J8pdMH
         43DhlK59L1tT6HGlvVODc7vUCrFewLwjRKcWZNP5r3W2nbZjYKhxMfAyf9srnqiT4pwQ
         xIJ35UQBThgTj3+jrCv7qwMtDnx2Kczo4Joz/PyVFgEFejrsfRVBr9QuAnEycCnKFr4w
         FpbAaJQ94VNnqUHY6R9R/7HWzIzlJ9afmmdnoPo8WbjY319oUgeollsH/FnqXG5no8+/
         SbaA==
X-Gm-Message-State: AB4q+uHA3WHg62xafb2+K2kOgdS9UlPORi7Ran1pcH96GsNCUnnqbE6T
	PIoJ9W5TS70FYNsGlQ6fUwMhtJZAF2UuxxN7w3kLqDgyoHVaiiI+fcPjc0ZZnn2A8w==
X-Gm-Gg: AZFdTZd6FyGqxgZ14BXc6hy3r9T7aq63WuC4/B7UhMVR8gfcVTF320H4vQOmZBzWvpU
	j0o0H2fOYemdQutRkFF51x19HA1Q53My+jUp841ksK2dEcGadzvK1TAhFte8D0dUeowvaBUaKHD
	9l4iMTS5HuN7fNUTIkJh0fMMEfZ4VfPzGjuiLClLAgyW7aVIsQHjH+on1Z6MOh8epkAnLbs7POh
	d/pUoL19lwDqAtKDQ4WSCTRlli5Pfd9W+obC46FrAFQZMcmOFIcgYFynuc8s0JhL3P0n3dnJ1cN
	T3Wa8awA7OBdgc12k1t0rs8vTLlKy66gzOMKzDLIQ9eJM798sox5kBB3ohTOTFeN8bXoknE484b
	NPNJvqlNhQYff9X1spmhm760iZaS9EsnVTszBGJByGESK5lj+Tt47pFjjPy19sNF7hHAyM1ts19
	ZgE3Zpl8srQZWRr4bsxFZhZbmHu357956mMmfwIOVuF5GTSL0KFBtgGTwMWUbAaEtz271j965oC
	ivE6Fo5QHCYxjWsmWl6icXz9Og3Gdcc8DscdG8OOU9Li+DsZm3VMgsH7oUVW7ePKr2UrFFPphg9
	/1oqEiZ/mmP3TUG0XBA8half+Cr2CWT2Cto47PbB5/wifbC3z58CYLcJd/a9UZEynat8EyvxKBw
	00iYgze2GB0NfJt88hfn0XdS0hyUCO2yhlNvY0+oFUzClySNX0cY6QJ74DbMUQxmwJm3nO8BAUC
	+oTisRx0qE+EDGdSfAoLqRu1V8IOk3OXqdbDMXLN9ELDWfNhpAj82n5SCB3tv3r/r7u5q4DYkNM
	BblBQsZSWRRzn4rKveU84p9DPQGfXX9xJAOfYqZ6DmtIa8rkghgBX/SyoK/Hhv7872YnqycQRAb
	L6nmUuktRIrE1VYyBjHdEWnkJINcxeMr3ErR2MI4PKTdNKkMB5tV8JZth6JYGLA=
X-Received: by 2002:a17:906:7953:b0:c59:90be:1896 with SMTP id a640c23a62f3a-c59ea82f14dmr1169077766b.40.1798463744232;
        Mon, 28 Dec 2026 05:15:44 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:43 -0800 (PST)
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
Subject: [PATCH ath-next 11/12] wifi: ath11k: keep TWT on while an interface of the radio uses it
Date: Mon, 28 Dec 2026 14:15:31 +0100
Message-ID: <ae619c66881417a88943297809be9af78b8534fe.1798033252.git.julius@bairaktaris.de>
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

The firmware switches TWT per radio, but the driver sets it from the
interface that changed last. mac80211 raises BSS_CHANGED_TWT for every
AP that starts. An AP without 11ax that starts beside an 11ax AP, or a
station interface that joins an AP without TWT, therefore turns TWT off
for the whole radio. The 11ax AP still announces that it is a TWT
responder, but its stations can no longer use TWT.

Leave TWT on as long as one interface of the radio uses it.

Fixes: 6d293d447670 ("ath11k: add TWT support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 35 ++++++++++++++++++---------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index be9a59071c6bc..e9a738d568ad5 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -3580,6 +3580,28 @@ static u64 ath11k_mac_bss_lost_on_restart(struct ieee80211_vif *vif,
 	return changed;
 }
 
+static void ath11k_mac_update_twt(struct ath11k *ar)
+{
+	struct wmi_twt_enable_params twt_params = {};
+	struct ieee80211_bss_conf *info;
+	struct ath11k_vif *arvif;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	list_for_each_entry(arvif, &ar->arvifs, list) {
+		info = &arvif->vif->bss_conf;
+
+		if (info->twt_requester || info->twt_responder) {
+			ath11k_wmi_fill_default_twt_params(&twt_params);
+			ath11k_wmi_send_twt_enable_cmd(ar, ar->pdev->pdev_id,
+						       &twt_params);
+			return;
+		}
+	}
+
+	ath11k_wmi_send_twt_disable_cmd(ar, ar->pdev->pdev_id);
+}
+
 static void ath11k_mac_op_bss_info_changed(struct ieee80211_hw *hw,
 					   struct ieee80211_vif *vif,
 					   struct ieee80211_bss_conf *info,
@@ -3844,17 +3866,8 @@ static void ath11k_mac_op_bss_info_changed(struct ieee80211_hw *hw,
 	    !ath11k_mac_vif_chan(arvif->vif, &def))
 		ath11k_recalculate_mgmt_rate(ar, vif, &def);
 
-	if (changed & BSS_CHANGED_TWT) {
-		struct wmi_twt_enable_params twt_params = {};
-
-		if (info->twt_requester || info->twt_responder) {
-			ath11k_wmi_fill_default_twt_params(&twt_params);
-			ath11k_wmi_send_twt_enable_cmd(ar, ar->pdev->pdev_id,
-						       &twt_params);
-		} else {
-			ath11k_wmi_send_twt_disable_cmd(ar, ar->pdev->pdev_id);
-		}
-	}
+	if (changed & BSS_CHANGED_TWT)
+		ath11k_mac_update_twt(ar);
 
 	if (changed & BSS_CHANGED_HE_OBSS_PD)
 		ath11k_mac_config_obss_pd(ar, &info->he_obss_pd);
-- 
2.53.0

