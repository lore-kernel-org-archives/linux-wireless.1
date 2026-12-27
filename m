Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411536;
	b=0gGYT1eIpI8+mo6n79BWPiBmkLl1iD9JAS1rwg9nb3I69+Slp+2h3HhwnBlc2iYMHVIG
	 c/fJUG+ktnjf0AUdJSNm3qcv8nK5OOAtO/iPBzIv2oxkbD+eJddkVW7T/2zA6WvTRhKjR
	 zlS0FOP60cKBVxzOtduRgCVOOWrE9Itvq86ZvAFCz8tjsdsBIK4LyJX30704BCpYSzdt4
	 bnfecVwCVNDsw6NF3DUyTh7cDPRT2/oW8Ac0WxqhjUOGCOiyTbpYcfuo0u7vki9yfdt9e
	 HOLye1CMheSyg2DFBTDk4QWQbfHZc0Lw2+bW96kp3pYq30XzqnFfrSNgBXHEqWO/mgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vYnfToBsYt/WN9ivtazOvtVFMUlSBriuQEDerboa7KY=;
	b=DedVbALhr3dhC8IFJFNH+H6NQIIRsnM2juSeCBZXGrISyCmaaq4YpM+Kae714cxGFLOs
	 8UHwnZUJ2a6ghWFUVUEzS02X1NAxGbFomzfDCRJwx9W8/15cKVuFjLv93gF7X4Q+ei5Yq
	 XoXTZPP6n5/htDR3G7VcKpb5TZKY7LnJuJbPFUuKfzrFXkBHGRF/iZ0ngLxni2n/KSktR
	 6avFuAD3SlcFMM1gtkQQlYfK5mNarWj9440vCwXpritZXKcOmJslPpespB2F7C2m6KbC8
	 VDRBxqpwtI03xtiZY5ODMdNFPcRs7eMan6i8ewdmYZj0WPTBP3efH21gy8eXD8riEnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJc37Ko2;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6210F606A331
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 22:45:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6210F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJc37Ko2
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso33633335e9.0
        for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 14:45:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798411535; x=1799016335; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vYnfToBsYt/WN9ivtazOvtVFMUlSBriuQEDerboa7KY=;
        b=AJc37Ko20rAPItPFgcs/rXz5y5gQo4fK7+uB8ZgtkZHJ7buMeyzJCnYmclRx6QM6Ig
         4Zm00Zwdb2GcNTj04SV5PWkjs/nUODpMKbxpr1uzzeMR3tzsGkFA8skd+E+QvQEZ1qPz
         P4i83Gi5p4z2UGEs04kDVv7PRbzQxAvk2R5GpB+wR2vR+0nvhNf7Z7+Hh4Y+pKAf7kzv
         wjphBZ58059NmjBE/eghYcMwYdt6MgCDm3UZmxykzs+G4zGslpy9Iqj4Ce+0geTDJTA8
         QLUAWYzcgVlMD8Nne6UegN/ILg+OmuiOv82GB4jIgz5wUBvkaUNvh95ojJ3hmRuknLgW
         KwGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411535; x=1799016335;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vYnfToBsYt/WN9ivtazOvtVFMUlSBriuQEDerboa7KY=;
        b=BZkoHCxKHyBsc3oaW0htHS+g4N+BKOxhjRZY0opDpEWz1/yUdZDrmMithqfNFKUaXH
         ad0TTUSgmywH+7mEhZbuVaVwP402GDigidMAnmbHfJJFxLw0lmUgMJadGNn7jHvf6rfg
         gotk7titgl2UdtqID1IQEwsEtseJcJzlFdITzFeSSL3BvokNXy3O6JaFUpZ+aBfZt7CN
         31OjOZzZtwX9lL5WAVIb7oK9Dw3ZYD2fGC3ZSSfK4eG341WLAaoLdX49TMI2sfwmHUlL
         deVeFooUa9KGHu/gq9sjaRWlGlV1EDca7crobY4Evl4jcBLvx0cNRnmGY0KnXQCZGTeL
         IxlA==
X-Gm-Message-State: AB4q+uEI5edsYA6azlMtoIlCFlyNIHO0LO+EVESK203T0B9Mv5ChB7Ka
	7CqmbfoWCszJkPb/1GhtQDSeGFwdnO8gXNlhb2a68jcaZd0nqUwDynaTKNkT/aYe+SY=
X-Gm-Gg: AZFdTZdvmFqWmIb/veNQWaclW7M9Do+aatoRx3DnsDnXFISoMUhy4A/QY4uqf/AdSpq
	A0RdwfGoQX9Uz4b/3n8YYkUZRHCpjyC/cVLEKtIeQLV5i+0eFVs29AYx9nIFu2ugdjXPs91EoHM
	tj+G6nbXhUC9HryVdiUDNNl/C6diI/DpNqCHyeMZBVb/C33a/ZMcflv+6ayN5tCGTs1Nj0TIR8s
	nPfONdARoeetY2jI3oCUErbKR2Z+PVI7KYn6Y54sKdlBslfJ0yXjgPV0GJQIcLfSCFXOeEtVqKn
	+cCGgxtrC3XhiPVcNeuPhQ2YhYV1AREW8wP3xs6YYEVXFEXmYMy8QXo84/zxxiaIZp5nKQ/N+5s
	8GbRITCuG0WlR4LbySSGUwmcFlA/+Y5fZVBig3IrZkJIT85thS5q2sooeqCaK3b0ox5W58U0bLh
	uXgQAJCazxC/jtR8Yo4SJNnPbZD/axTGX/puwKjD0pGVr2o0v2WD8vwJfr3vINcasNZM1SoVLD8
	IpIMGebrhcG0zyEGk3GpmwBOtYcUpVMGafB7gM3IntW4YqALLKfg1/73yWeBOrBiwpHLiEh+D5h
	DGTIc9PBDjqbosFo0NAQf6/BbkG0YF7/O7YpmtRI4hStvSBWuGRYx3C2aLrHODXiepowZ8GTc/o
	mY/c1Zq1m7UQRSaCq9lwa29uQGoq82Afjbrb8HzLuszKsNZp1aqYGqKM+cKhcP5fkJLCxGnIjB4
	wI9bEaeHstb+9W1ic4fqa4iO5MSlKOeDiFEV3UYKWgInJ4PxpZFaiCVh3CmG4yTmNwo8RANNxAh
	lkLOiaizHA=
X-Received: by 2002:a05:600c:474c:b0:4bd:9564:39cc with SMTP id 5b1f17b1804b1-4bdcf8b197emr271002155e9.20.1798411534812;
        Sun, 27 Dec 2026 14:45:34 -0800 (PST)
Received: from localhost (host-79-0-11-79.business.telecomitalia.it. [79.0.11.79])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm435525505e9.0.2026.12.27.14.45.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:45:34 -0800 (PST)
From: Luis Di Vittorio <divittorioluis@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: miriam.rachel.korenblit@intel.com,
	johannes@sipsolutions.net
Subject: [PATCH 5/6] wifi: mac80211: restore sdata after AP_VLAN control-port delivery
Date: Sun, 27 Dec 2026 23:45:22 +0100
Message-ID: <20261227224523.63753-6-divittorioluis@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227224523.63753-1-divittorioluis@gmail.com>
References: <20261227224523.63753-1-divittorioluis@gmail.com>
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

ieee80211_rx_h_data() switches rx->sdata from the AP_VLAN interface to
the AP master for control-port frames so the frame is delivered to the
parent device. The RX handler loop reuses the same rx structure for
subsequent frames in the same reorder batch, so the mutated sdata
persists and later VLAN data frames are delivered to the AP master
instead.

Save the original sdata and restore it after delivering the control-port
frame.

The issue was found and this fix was developed with AI coding assistant
assistance.

Fixes: 4114fa21465e ("mac80211: receive EAP frames from a station in an AP VLAN on the main AP")
Signed-off-by: Luis Di Vittorio <divittorioluis@gmail.com>
---
 net/mac80211/rx.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index fb65a87..0c67265 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -3261,6 +3261,8 @@ ieee80211_rx_h_data(struct ieee80211_rx_data *rx)
 	__le16 fc = hdr->frame_control;
 	ieee80211_rx_result res;
 	bool port_control;
+	struct ieee80211_sub_if_data *orig_sdata = sdata;
+	bool restore_sdata = false;
 
 	if (unlikely(!ieee80211_is_data(hdr->frame_control)))
 		return RX_CONTINUE;
@@ -3314,6 +3316,7 @@ ieee80211_rx_h_data(struct ieee80211_rx_data *rx)
 				     u.ap);
 		dev = sdata->dev;
 		rx->sdata = sdata;
+		restore_sdata = true;
 	}
 
 	rx->skb->dev = dev;
@@ -3328,6 +3331,8 @@ ieee80211_rx_h_data(struct ieee80211_rx_data *rx)
 			  msecs_to_jiffies(local->hw.conf.dynamic_ps_timeout));
 
 	ieee80211_deliver_skb(rx);
+	if (restore_sdata)
+		rx->sdata = orig_sdata;
 
 	return RX_QUEUED;
 }
-- 
2.56.1

