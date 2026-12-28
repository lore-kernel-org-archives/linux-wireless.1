Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463747;
	b=lEFutUryG+jU51NWClZukv0H8Tsl9ykWZHMgdRdx+rVZhM6KHcFsqbMAzL84DGRizY0m
	 r1+6iKhH8X4rHMw2p/CqIjQw++oaDBZhs/7BYcAyRDUE5Pk8wo7nwlbWZB9EiKiwVNZDh
	 KQBAu0LG7pwmpcI2DsGSYAeWPXAKngYWHH01KRn84kPGeETYz55JdDgg3065ZTJfqtLip
	 Y3Yw3LuLKySBiV1VOQbRM3oZnp3Y7ITtlhh/BCn0+VDm3rVnq/DCTbgL9qb9qjfp99/IZ
	 i9jcQA0/bKWHZat/3bDAx1OUv/swDhguLrpXV/52pmTbyPfcl0SSEEQqGjbgZsW9ntA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ee/du1oPlRtl8oiZ78/I18GSMPJdTwu7FGvjdFXeSi8=;
	b=K/gsQVTvqiPqVu+l070j1aer8Z7sW1YqZDyLmt1QS6dgxdDEiQSFvbRrx/JV/3ctgoXW
	 jSrIgq+gFL8ClRosbvK8D9yGvLJCJY4Grzd1qs2B2DtcWJdt+yd4kcXycmYp+wMc8FZMC
	 nx7SHo22EnEcA4oM4y+DEi8YZxoDTfRl1Iuas+4TeoOYoHW7XEpim2J5goT6mv1D8k50b
	 F6rLPGKJrjN4vwdwwWTh7qSOAtHqV4D4RcUWLfRh/QgtpQ5RVSkYOC1+6BKqHRxnx0+qW
	 dCMzk76Zso0fEGFbgde04G06N4wQnPP/jUuFc803mTBgxbKKMsQg5oaQJp592AaLSyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HfYJEzoX;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A75AE60A5BC2
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 13:15:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A75AE60A5BC2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HfYJEzoX
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c566cf8359cso800863866b.0
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 05:15:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463745; x=1799068545; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ee/du1oPlRtl8oiZ78/I18GSMPJdTwu7FGvjdFXeSi8=;
        b=HfYJEzoXV7OqzLgd/ZO3aJfAHr58IrSUMWzsRG3leOnHU4DCv6Y2H/i3PB2Z+5Jd0D
         CggMhWw3csjdYWm6oKEzGkTMuVx/croDoMZpHoLgXPiPmbqjdoEu7LtP++0jQdH87fUo
         OwJGfAxRVDvpsgLhBKMkBo2TV5fYV57hSiYS4SocXgT7WimCThA6AydjTcVqmazB8Ks1
         6im6bguaiCo0u2WGGUyAUZBokyDagzzb0aeS9uEes23reqmMc3F8B1wPKQRSVsglWn/z
         ZZAxOjPv+Xe5WPnFLfre/Hdt7aT1TSpNOkSnW7N/LVZbsPPKSkEziquWTisiC9/tNfXO
         k8vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463745; x=1799068545;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ee/du1oPlRtl8oiZ78/I18GSMPJdTwu7FGvjdFXeSi8=;
        b=YnhDSZQ5eLmkPeqovkOPk8Po14hsw3K91tJqc8ic+y5hgXXsY7axP1FF0orrHQBbZG
         zUQ9VUGTv8OSGZqhupgTggOWL0VxLeqzLmWO2bQH1cK7+WBH23SgXvWsL9Gq1SwZu8Bc
         nl3bLGbCPFeP2SEtbQA2HOQSeZ/tcgLFjzu40UFgRXKFKLbIOcun5yHw9WKezRL8TFTP
         mkRO/3t9vekWnieDczERq9JGvAFpQWF0uhTIaxucwm1oVGBznFCzYJ0J+9fsMaWsU8CM
         agEQfQPw1c+2kt9n8YnBGWXGDMdGHcz2WFZFajc7u63tg98qjupmeYuJoOqtLQaKLbKZ
         4Aqg==
X-Gm-Message-State: AB4q+uFk+4805iJwNK0uuUpT3NPiEnJwUKdwnd46TYLcZOrgQL15XSBG
	xYdNPQMpMXRQjT9QW0byGnz+FKfUk1ZzVKyMLtFN5hN92ylKh5GbFrpkMCnaEpo0GQ==
X-Gm-Gg: AZFdTZcAkZ2QqRenxPn6g4Lpw4DRNj2GwZlA48NphTxicD5pKgyFfmuNEghFZXo9yW8
	rbAxGig5jvYoBPVjz5PHncHuNyrRrOPUpkSu5b32ndWFsB3bo6gAJGEZfHKQLb1r3ziPXK8Ks8v
	5+AjoeVbccNZ45exETDLeTeXAmjJQqEv0AVBYEiMLEEK5+5VT56UyKIGuWABacj8ZoiC6Nbu+Nc
	rRXIcUKnTcrLTitNWJIH7ZHrL2hc64ihY+dRpTYQYzkBOanH0u87nnJFpu2wslbW6FDfcpdjU5s
	J1YqWGeaO+ULw+ivt3cR4ZkW3/Ml3g90kMyGqnnbH0uYiBXcfox8dTKQwcEpYgyd76TC+R9zwZH
	50dBjx7DJSRCnrYdkkIgR/Fxu9YRDa8JElImDbRYaA92VF1j5QctbGpIGIb9VTKSxuAvu4SwZwR
	N6p695wOHXFmLhQmrBlcFJq0WP8GuIUczdrr0Gli5EDoxo+pMyFdbKfeCaK3maSsoKldyDfPBjG
	kTk36z8RL/Qwlhq/E+/IG5h/V/vmD57SLkKfDkSAe4CKHGHJ//VwOV3p1XokLOiVDWKy17WpkUb
	F5n6V06lZiaeL1mBgYLztoTGMa3rGwzSy1ILXsfDAtSf4iHolt1yWlUyfrrHTzjVcGRdzTLZ4Vw
	3NxoRj9A286Z6qsItCGvp9PrHgOK0F+PnsKWPv7o0tALgLIaCoWirA7tcgsmVtS3phCM77xQMP+
	ZlEQWZzpy8mE7AVcDC7E/H05aV7bxUWYQb7UZB/XdVochSDqMAyycCm4hRXkJXUFQCoZsL3jlgX
	rVZedB0ARvom4e3ZMEVjpENV/Xh/4Lp0YwedHxp3s7mCEhIwmlLdbbkvboGpOnFmPZCLy+oZ7Jh
	JEcWhxwAfN3MDKKf3bF477ZnbVWCd9zIHqTZ3u+GSCXN0UJOuPURQTnsgOsRa6c=
X-Received: by 2002:a17:907:96aa:b0:c3f:153a:865f with SMTP id a640c23a62f3a-c59ea826446mr1204877566b.40.1798463745110;
        Mon, 28 Dec 2026 05:15:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:44 -0800 (PST)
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
Subject: [PATCH ath-next 12/12] wifi: ath12k: keep TWT on while an interface of the radio uses it
Date: Mon, 28 Dec 2026 14:15:32 +0100
Message-ID: <37213171514894ab53cda5000858f8fb41ac54fe.1798033252.git.julius@bairaktaris.de>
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

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 73b6611b458b7..61db7ddc732f1 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4083,6 +4083,25 @@ static int ath12k_mac_set_sta_txpwr(struct ath12k *ar, struct ath12k_link_vif *a
 	return ret;
 }
 
+static void ath12k_mac_update_twt(struct ath12k *ar)
+{
+	struct ieee80211_bss_conf *info;
+	struct ath12k_link_vif *arvif;
+
+	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
+
+	list_for_each_entry(arvif, &ar->arvifs, list) {
+		info = ath12k_mac_get_link_bss_conf(arvif);
+
+		if (info && (info->twt_requester || info->twt_responder)) {
+			ath12k_wmi_send_twt_enable_cmd(ar, ar->pdev->pdev_id);
+			return;
+		}
+	}
+
+	ath12k_wmi_send_twt_disable_cmd(ar, ar->pdev->pdev_id);
+}
+
 static void ath12k_bss_assoc(struct ath12k *ar,
 			     struct ath12k_link_vif *arvif,
 			     struct ieee80211_bss_conf *bss_conf)
@@ -5276,12 +5295,8 @@ static void ath12k_mac_bss_info_changed(struct ath12k *ar,
 	    !ath12k_mac_vif_link_chan(vif, arvif->link_id, &def))
 		ath12k_recalculate_mgmt_rate(ar, arvif, &def);
 
-	if (changed & BSS_CHANGED_TWT) {
-		if (info->twt_requester || info->twt_responder)
-			ath12k_wmi_send_twt_enable_cmd(ar, ar->pdev->pdev_id);
-		else
-			ath12k_wmi_send_twt_disable_cmd(ar, ar->pdev->pdev_id);
-	}
+	if (changed & BSS_CHANGED_TWT)
+		ath12k_mac_update_twt(ar);
 
 	if (changed & BSS_CHANGED_HE_OBSS_PD) {
 		if (vif->type == NL80211_IFTYPE_AP)
-- 
2.53.0

