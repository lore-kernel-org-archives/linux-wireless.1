Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798541343;
	b=30Hx206CJM0xypOK8ZCkD8n1z1kPVOHQnrZWkL4z7d6/zNn8rPcdMauvR/x4F1JL1WmS
	 HDwAAEOUFDUUX/3WzO26bYKqtCRMiH2SJi4aiWsoJ5L9by9nRt89w3nmJl8ZIleror4J4
	 mBDzrUbexORExpTdtX//RyXjRhrDs3y/P/4l3XUYpMkQR/7OqOFEK2//6aKdMJfECN5S3
	 v85GrUQ8ANH+itYJLg8sauT89O7TjVuU/UkGx7ytQWfCFwiHLgpPi4E5htJKSV6SuceoJ
	 5P5HimTgPlGeMg2c8pTqFy4OECDUVCqgbJxc1ZIBgHK6y8BylC8FO0VLGWJh7GlOkGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798541343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=X7YXWtxcOeXrjRGad3ECYEgttdurpyEWHkiQFJ8bKkg=;
	b=h7RjCoUY82q2KDBrmQzaZlvT/EJrvvQJG0xqSofqfh/XENnNBGR5BIoetR9tgt67G/+I
	 /OASY7BkatwKqxjFZlrOs9UIT7WQwkhq0moLPr1YfnkVivdF0vIuwNmbndckIEdtrueot
	 ratmsOAwYCInQeSJZN/yOv3hvauJ6H5r5hbWQI1bzXaD6FZ3XNV9RlVbfqyiJA8TbrdDm
	 ogLvcyZQijZLzJNl9W0y4KxcUyJ6l9Zbx3r1OEbhFGPnZLDukKGnBxO/KcXt6xmrMxy3Q
	 pl/D6S1+1Xn1zOW/lIF6XaXqKmvfhTo/TZKSQrpQ9S+eqdLXuHMVSbN1b0MZWNCM7fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9Ccp6fN;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97DFD606A330
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 10:49:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97DFD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9Ccp6fN
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bbb040e424so2988119a91.0
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 02:49:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798541342; x=1799146142; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X7YXWtxcOeXrjRGad3ECYEgttdurpyEWHkiQFJ8bKkg=;
        b=u9Ccp6fNOl6lDhWXLuy9bm64yQ+QjnIpK1//Tu6ktVAm2+WcheA7PTVIvy5Sys4LVL
         y82JocHQQMvs9Af6WLCZwubbdKAnUtmwmGxvwEtH47/WRsTKaccVCeDx45dtNNpYwrs/
         hdPS6kW4+uOTnQeV1QiBdfVrW3idTfhONiDd6G1pOPb5pW9O5Jb3Kc7DoSTJBhfqjU1Y
         ZqajidoulBI98oLrniVaS2UGtevK4Ou6/Ms3LkbTX05d0FJY0GjC0lI2azZMzAVygFoe
         ks744Xflxro4hDuPI9vXhHDpWsQCnNdeeOV3KmSsF2zEfLqOq8yipy6xYGzwrh39KRNE
         wI7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798541342; x=1799146142;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X7YXWtxcOeXrjRGad3ECYEgttdurpyEWHkiQFJ8bKkg=;
        b=EfoM1n14/jQLvhaaRWicekr2hQfCmmUOM5nVWYNAIYpPy7qztbOeG31tmDOkbPSRxb
         SbT1OtnAVVdylJ08pyLETjggjdVWd7VBfYuIjAHthqWEt2zSKzYXt/K8WXv16AedWVb1
         lVCh+3MUdfWHU6JVpZ9wqRh+GdnI6ZAY/1ruCH3IeQTTC1CrDrzWoC4AZ2rbX3QViaG5
         ZW4YGJjHnGws0feSW/FsRW+hNL/wrBE6attwYnNfsajcRhA6WQR8d46yNCbMRMv+ITO/
         YZNNGeciPca+qX/64Cqi2QDahTzXzKpxDJxE5Gi4oQZ6/3mkZow5W382vu4KbxEGqtrP
         nj1A==
X-Gm-Message-State: AB4q+uHAICZv3efRjnB9eUlZDFRh4HyJa5e/oK5ShPWkpRJw2XgAyxek
	oWIESHRceWJhRWGYVIKfjvsUBUeTXm+rGI8wrrRm+v5DQvchECeCvx43
X-Gm-Gg: AZFdTZfEYUK022UDKmtO2SnWQm9pej4dPLdYoUllsss9abVW6g/l8CVoqp7yNnUnmpb
	QfK7X9GSSsp8iazVj6dr//62HkLO8cpTPiCcGLT1BJELgCzS3nCbayFGg70NIyq2gEu05lUryMR
	cwmVwtcKZogFhrfG5nTX9wlfQsOA6+h/j6i4N2jHniW3cuW6i6m/KltoSf9gcRxDLTvZ5JL5Qry
	qK7qvFAU+B6z77bTUtIFq3lL9QpQtVtqBEGB/bMo9j8OzO89F09UqY3VV8NX2hosXEkqaGDkbUl
	izVrIQhj0wr3zNLwvanQHOSGl9ZtR7/utWYhSPdYToKtI+3Fb/pCPVXKOj67jfQEsZKaHddXLzl
	ItmeRdFal/IlHll97BsEbO8uEoaNfSV1YtsUZIIiNi7Ep5Zx6Bga1Tunn8/ulIF8eSWlc3GyuV/
	ndt3WjFsxGdnbPvwbF0LWXthbHyHk8EZwfTpnWGOS2DkIOVJCTtlQJkCnt4qUWH6WHwagM0i4v5
	rsAebGH0IdQ9tAyaDbdshyFvLrujkgOIc5xjHdlZOo8/RETOgPS2XQeflOPRgngTJlg/NDYJgNP
	eUiuZquc9hTXUx0lKILLA+4UaC7GI9YB2WrvvdOXu5Ym0gWcLfV9wSmGRNLpN+2nP2sLAH/4NYA
	=
X-Received: by 2002:a17:90b:4407:b0:3b0:a511:fb75 with SMTP id 98e67ed59e1d1-3bbbb7d1fb9mr17412688a91.40.1798541341744;
        Tue, 29 Dec 2026 02:49:01 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm52511568a91.16.2026.12.29.02.48.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:49:01 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Ilan Peer <ilan.peer@intel.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH wireless] wifi: mac80211: invalidate beacon CRC when ML reconf adds links
Date: Tue, 29 Dec 2026 18:48:57 +0800
Message-ID: <20261229104857.508147-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

In ieee80211_rx_mgmt_beacon(), mac80211 caches a CRC of the parsed
beacon elements (including the EHT Multi-Link elements) in
link->u.mgd.beacon_crc and skips most of the beacon processing when a
later beacon on the same link has the same CRC.  This assumes that
processing an unchanged beacon again cannot change anything, but
ieee80211_ml_reconfiguration() also depends on station state: it only
schedules the removal of links that are in sdata->vif.valid_links.

ieee80211_process_ml_reconf_resp() can add links to
sdata->vif.valid_links while the existing links keep their cached
beacon CRC.  If an existing link earlier received a beacon with a
Reconfiguration Multi-Link element for a link that was not yet valid,
the element was ignored at that time.  If the AP then sends the same
element again after that link was added (for example because it does
not include or does not count down the AP Removal Timer), the beacon
is skipped by the CRC check and the link removal is not scheduled.

Reproduced on v7.4-rc5+ (d14d00a5fea1, mac80211_hwsim, no modules
loaded, with local coverage instrumentation enabled):
1. Authenticate and associate MLO STA on link 0 (valid_links=0x1).
2. Receive a beacon on link 0 with a Reconfiguration ML element
   removing link 2 (AP Removal Timer=2); it is ignored since link 2 is
   not valid, and link 0 caches the beacon CRC.
3. Add links 1 and 2 via ML reconfiguration (valid_links=0x7).
4. Receive a beacon on link 0 with the same Reconfiguration ML element
   for link 2; mac80211 skips it on the CRC match and valid_links stays
   0x7 instead of dropping link 2 (0x3).

Clear link->u.mgd.beacon_crc_valid on all links after adding links in
ieee80211_process_ml_reconf_resp(), so that the next beacon on each
link is fully processed again, similar to how
ieee80211_csa_switch_work() resets the CRC so that an unchanged beacon
after a channel switch is not ignored.

Fixes: 36e05b0b8390 ("wifi: mac80211: Support dynamic link addition and removal")
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 net/mac80211/mlme.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/net/mac80211/mlme.c b/net/mac80211/mlme.c
index 7d0d459077..db986c4f95 100644
--- a/net/mac80211/mlme.c
+++ b/net/mac80211/mlme.c
@@ -11697,6 +11697,20 @@ ieee80211_process_ml_reconf_resp(struct ieee80211_sub_if_data *sdata,
 	ieee80211_vif_set_links(sdata, valid_links, sdata->vif.dormant_links);
 	ieee80211_vif_cfg_change_notify(sdata, BSS_CHANGED_MLD_VALID_LINKS);
 
+	/*
+	 * The Reconfiguration Multi-Link element is only acted upon for
+	 * links in valid_links, so make sure the next beacon on each link
+	 * is fully processed again now that links were added, even if it
+	 * is unchanged.
+	 */
+	for (link_id = 0; link_id < IEEE80211_MLD_MAX_NUM_LINKS; link_id++) {
+		struct ieee80211_link_data *link;
+
+		link = sdata_dereference(sdata->link[link_id], sdata);
+		if (link)
+			link->u.mgd.beacon_crc_valid = false;
+	}
+
 	ieee80211_recalc_ps(local);
 	ieee80211_recalc_ps_vif(sdata);
 

base-commit: 8a4df7805a923c5064cfbd342a3a37816f262368
-- 
2.49.0

