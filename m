Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798590841;
	b=sJUzmeoPy7VSR1Amwr372ZbJo2GCIQYy02fm9nWPog6joGOP/Y8Lht1ltlv6KChQMbWn
	 JoE/XqZJm0uzfKVdQnervv7KXolT0eGVajDPSlGwbEG8CGqKxreXwQBAwFW+q6T/VF0Uf
	 5CVs8S88a6/ZmfXWqigdDwhT1RH1sNIR3DwyD5qzbmlaqoTfI/xh+V8JlwqL34GVyPvO6
	 ae3XQ4BY0R9tLpVPl/UYzz/QyjJsdaa7druLj+TDqWm6a2wVLK4Kifj95nSJLY+506+9J
	 NCJZlXYel10MSZaR/LnGbV2hMR90KdZUCwZM3snT4t0/oxbLEpnlDWRtMo2m6Dz4hrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590841;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=L9VD3bsiW06HgOO3uSmH/RqgNyrSQ0j/nfFs8u7EAJI=;
	b=iOi9MUDm2tH0uH8Ebi28sIaxkfRZ1pOUgiQH+KijlaMg+3gCX2+7mWorBl9cqx3KmBk6
	 I1B0q57+ihs4PXuwf/AJJZYzexW+InTfseoXwq8l11IguqUkRCnhff1pdfT/QY92WIP7Z
	 T3Z3rllbJXiJlNPC1NLjy4KJLL6eNuPtmFIiYaOIVLLZS7kXsC4QmLwtera+UyIcc2JFY
	 td12shfdwvEPhxNrS+BZclDF+/BUyyJpW/ujZTF98d9ZU3rrqElt7KsFXL4Xkt539nOJO
	 b0ttqjPUoQmTD9fajIITPUsS1Nl0b/4ALrSbncTDYWqj/FbaIP+vRU60uehMDH9cfFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=megu.dev;
	spf=pass smtp.mailfrom=megu.dev;
	dkim=pass header.d=megu.dev header.i=@megu.dev header.a=rsa-sha256 header.s=default header.b=TyAzFSAw;
	arc=none smtp.remote-ip=95.215.58.5
Received: from out-5.mta1.migadu.com (out-5.mta1.migadu.com [95.215.58.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D06C606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 00:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D06C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=megu.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=megu.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=megu.dev header.i=@megu.dev header.a=rsa-sha256 header.s=default header.b=TyAzFSAw
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=M3rxaDRr8gnetalRcoc9iRzD6F+j2TeAMfApuqx6h7c=;
 c=simple/simple; d=megu.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=default;
 t=1798590838; v=1; x=1799195638;
 b=TyAzFSAwiiKPrDz7geOM1gxv963bEA8F2DeIJ9Y8TIlL5ZDCgpYDimWDYON0Q6XEOI7iX34J
 UrIVX5pTqaboVI/Dtly9+abdwcS2cKBfV0x3Z/3I3d9JMmo48WsnleEcE+dOl5QauI1/xqXoHaO
 zKCQKcZtEFE/ytChcCZyWvp4=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 566b7758bd3b0beb;
	Wed, 30 Dec 2026 00:33:58 +0000
X-Mizu-Trace-ID: 566b7758bd3b0beb
X-Migadu-Flow: FLOW_OUT
From: Rie Takahashi <megumin@megu.dev>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes@sipsolutions.net>
Subject: [PATCH] wifi: mac80211: parse EHT-MCS 15 disable bit in STA mode
Date: Wed, 30 Dec 2026 00:33:57 +0000
Message-ID: <20261230003357.156555-1-megumin@megu.dev>
X-Mailer: git-send-email 2.98.0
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

I ran into this with my Steam Frame. Wi-Fi would stop passing traffic
after a while, and only a reboot brought it back. After poking at it
for far too long, I found that my AP was advertising
IEEE80211_EHT_OPER_MCS15_DISABLE, but mac80211 was not respecting it in
station mode.

ieee80211_assoc_config_link() never set bss_conf->eht_disable_mcs15 in
STA mode, so it stayed false even when the AP's
elems->eht_operation->params had IEEE80211_EHT_OPER_MCS15_DISABLE
set. ath12k reads link_conf->eht_disable_mcs15 and forwards it as
peer_eht_ops in WMI_PEER_ASSOC_CMDID, so without this the firmware
was told peer_eht_ops = 0; TX rate control could pick EHT-MCS 15,
the AP dropped those frames, and the TX hangs until
reassociation or reboot.

This patch sets bss_conf->eht_disable_mcs15 from
u8_get_bits(elems->eht_operation->params,
IEEE80211_EHT_OPER_MCS15_DISABLE) when bss_conf->eht_support is true,
and clears it in the non-EHT branches and on disassoc
(sdata->deflink.conf->eht_disable_mcs15 = false in
ieee80211_set_disassoc()).

Fixes: 22c64f37e1d4 ("wifi: mac80211: Update MCS15 support in link_conf")
Cc: stable@vger.kernel.org
Signed-off-by: Rie Takahashi <megumin@megu.dev>
---
 net/mac80211/mlme.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/mac80211/mlme.c b/net/mac80211/mlme.c
index ab296c966..37c291d58 100644
--- a/net/mac80211/mlme.c
+++ b/net/mac80211/mlme.c
@@ -4727,6 +4727,7 @@ static void ieee80211_set_disassoc(struct ieee80211_sub_if_data *sdata,
 	/* other links will be destroyed */
 	sdata->deflink.conf->bss = NULL;
 	sdata->deflink.conf->epcs_support = false;
+	sdata->deflink.conf->eht_disable_mcs15 = false;
 	sdata->deflink.smps_mode = IEEE80211_SMPS_OFF;
 
 	netif_carrier_off(sdata->dev);
@@ -6343,6 +6344,9 @@ bool ieee80211_assoc_config_link(struct ieee80211_mgd_assoc_data *assoc_data,
 							    link_sta);
 
 			bss_conf->eht_support = link_sta->pub->eht_cap.has_eht;
+			bss_conf->eht_disable_mcs15 = bss_conf->eht_support &&
+				u8_get_bits(elems->eht_operation->params,
+					    IEEE80211_EHT_OPER_MCS15_DISABLE);
 			bss_conf->epcs_support = bss_conf->eht_support &&
 				!!(elems->eht_cap->fixed.mac_cap_info[0] &
 				   IEEE80211_EHT_MAC_CAP0_EPCS_PRIO_ACCESS);
@@ -6356,12 +6360,14 @@ bool ieee80211_assoc_config_link(struct ieee80211_mgd_assoc_data *assoc_data,
 				ieee80211_epcs_teardown(sdata);
 		} else {
 			bss_conf->eht_support = false;
+			bss_conf->eht_disable_mcs15 = false;
 			bss_conf->epcs_support = false;
 		}
 	} else {
 		bss_conf->he_support = false;
 		bss_conf->twt_requester = false;
 		bss_conf->eht_support = false;
+		bss_conf->eht_disable_mcs15 = false;
 		bss_conf->epcs_support = false;
 	}
 
-- 
2.98.0

