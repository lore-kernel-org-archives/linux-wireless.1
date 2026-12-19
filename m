Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698405;
	b=b7rYB4CQYX/gQrI3xAk5KWgCz9ThIcxzrapzaWlgnJsP0xMlMSUhO9vZb0/CBEyDQ7yz
	 GTp1wG3WI3ODDTE57D95qH38Q30JnxoCbwRQT2NuNYNq/g6Djs/ipT5xDPThA2SSOxmtX
	 nZPYnASXHVEEj5HiUlO29CvOOBE8CsptS9gX54DI68usSTouTgSjIuPHfe+quQ/AcBamA
	 E2WEITq4YxAXKU+1+j7cBla8l99JXRsYjiiPPN45ZrPUBd5q8mVuaEfqpMDV8oVL56lU/
	 9Er2aoMxu8O3c1Ub/JQKgwS5Mhds+W+0GJw7mFB0aBgdS9z5i/5IzrR4Yn7E4QbJbRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I9olmmOMXl+DEb81Y4tFvkFgTpv6/QBtVpj9HhfoDRg=;
	b=d8dpl+nuNn+OFXeCaEy+wG5jOZ+QRxnhRm5ISrlcIUs/1OJA+lakDKBEhurneznLl2dE
	 cuYTs6BYaZ14qcNPcbvHeUBMY9zGrcwOD6tmKGS7KW/ViHrrjYhNbqgdcfgTAoHILb3LM
	 wpBhghrc7vJHQiRuubOlTv5PLTgnaUhSePw5wyGt0Uq+Za3RFMLu1RWNjMCTblsorESzD
	 E8apwhXFPTaof+CEcs0EPNaS88x63lmnKsReFu8xn8k0z5SQzOK2X5qdN2WRnr4OJ9GTz
	 v7kt4L1P6zDqScQ5B76tkbxajCaqNHNBIke0Y4u8lwrrUr1K3hW/ag4qne1QMtyq7pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQlWci0x;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06DD2606A32F
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 16:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06DD2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQlWci0x
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f5675d6bc8so16954005ad.1
        for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 08:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797698404; x=1798303204; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I9olmmOMXl+DEb81Y4tFvkFgTpv6/QBtVpj9HhfoDRg=;
        b=iQlWci0x9YQfwqaaD3atS7TV22n9tWMNlJ76GM7GN1SJdnGkaZURpiANKJU2y3zW0W
         uYbN8zfv6UcWM3lX7t9lPLGOe1fRLMbTT7yDEUo7swZqdmqpNsYRI92sidf+o0q1/hvX
         bvxvJ754T+d/+DYANEgD6Vrz27wEkowl/MdT45mc5ra3YbYH3VpfXx9XNuKJTB2igq+y
         wPfxLmdVA3x/5mUSwJVPWMarL4Fzl6488flu+3zNKgoHb12M9HBdHh1JWzoiaKCzuUWN
         OUhhX25pVEqc4NiWsaCYWLWWORndxn/vPeTQRm8WTEKD6ipa5ZV96Kd8n30PqkPfNnhg
         udvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797698404; x=1798303204;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I9olmmOMXl+DEb81Y4tFvkFgTpv6/QBtVpj9HhfoDRg=;
        b=tW2ktqyoJ1T66IAxaz1xNoGGQpSlf1afVSOdIfmTHv/w3d1iKl35yw2c4dpgcRzl8L
         kNcMrpSTvP6EfyOe/w5YpisgrXJVoXEfCkK/q1MbHZ7MwAr0h+p+KwtvjSbT3XkNH5l5
         cTSGgBsjCbhOqha3zK7h88w05a+4cjQKspb/Lxatpz8IqzLNRMtWmIWxJz9Rk0SeCgjX
         Ye/xigMXqmLDBHuvzzfxu9Ia4bCQXEuEEmusm0zkwT7rGPt6E8AN9sTbW8BXQj9UeOt+
         Xm4mZF/RYNXYOKPsBkKwHWMAFpu46NVbwDyDroKUeT22DZA10eb97YiOnUIrPyUT7oOG
         5foQ==
X-Gm-Message-State: AB4q+uFn4hZf7ljjCkVdOQuxWrqZcb0QeEgDJT83lpeXjPiH2/1TkCrr
	fgBeGbbm7LEjt9MnP59QpxLfkrRhfX9uN63GWAMsnhq8nyQ/iU6qn3qUBOcfL3xF
X-Gm-Gg: AZFdTZdCYiyp8cBCAyvMJ9+CR+AS7mH2MsuYvw5WWLaG8f/WMEYO/yBzGPY3fDSo6GT
	Nl6YKlBn/2RbdFa3zqlK5po58xgCD7GAI+eJmlulsBN3PlZO8GodaLvPVGFochKu71t83FXE2nV
	50FYZ11UFp+V5NoIe+2HXGbzSkzREy2o9TWHIqcxKp3l/1L9pg4H27JWlY097ELLLybIqMwVabZ
	Z+dzI6zgyEMG8ChHFtTQxHuRKDDqY2/1h7F+vSkllJ+7SMATqe3v3rmK5iT0SEk05LkVrfwpSXn
	5jx9YE+9iK41MCJoQqS8QWnGPcTzf7bl0rB8Tltvni52tDG2F5bxjQnzNok7w02laAygmLwy9qR
	oOUcOTUSlTxaljoKY9bjS4hLgHrLqasND56Q4oz+TV56XsVb4ZE/e3T0bObJXpxHfPp6hN83Mpp
	jNAfqSN0jqa0nEMtUUY55YbmBJf5vhLl9DMm2h2r/nuq0si5i4iq+QqcIoqQP9koVQmZATaYgxq
	l+vEHEK+SRUJJbLqZ3wezo+BBsc20v/eCd1MAp2wc9MOM5r7A2Kgu78B7bEuy5KBYea0U6gSh1D
	ewHU7ZJ6eohvo+EnWNRmOygmrNdBn8sVE41xupsJZGRsJ8cUe8ugMz98pfd8WRYNTKaODkRTc4U
	=
X-Received: by 2002:a17:902:d503:b0:2f1:95c8:a723 with SMTP id d9443c01a7336-2f590d8ad89mr18743615ad.38.1797698404189;
        Sat, 19 Dec 2026 08:40:04 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f69fa6a9f6sm1723955ad.39.2026.12.19.08.40.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:40:03 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH wireless 1/3] wifi: mac80211: mask rejected links out of dormant_links on assoc
Date: Sun, 20 Dec 2026 00:39:56 +0800
Message-ID: <da6a18bee998dc62a826bf28abf9fb49bdd7b087.1797697005.git.zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <cover.1797697005.git.zong.carry@gmail.com>
References: <cover.1797697005.git.zong.carry@gmail.com>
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

In ieee80211_assoc_success(), advertised TTLM parsing computes
dormant_links = valid_links & ~ttlm_info.map before the per-link
configuration loop inspects each link's association status code.  If an
AP rejects a non-primary link (status != WLAN_STATUS_SUCCESS) that the
same association response's TTLM marked dormant, the loop clears that
bit from valid_links without updating dormant_links.  The subsequent
ieee80211_vif_set_links(sdata, valid_links, dormant_links) call then
hits the invariant WARN in ieee80211_set_vif_links_bitmaps().
Similarly, if the AP rejects the only non-dormant link(s), all
remaining valid links become dormant.

Reproduced against an unpatched v7.4-rc5+ (d14d00a5fea1, mac80211_hwsim)
with an MLO association response rejecting link 1 while carrying a TTLM
mapping all TIDs to link 0 only:

  Invalid links: valid=0x1, dormant=0x2
  WARNING: net/mac80211/link.c:265 at ieee80211_set_vif_links_bitmaps+0xd2/0x330
  Call Trace:
   ieee80211_vif_update_links+0xff7/0x2600
   ieee80211_vif_set_links+0x9e/0x130
   ieee80211_rx_mgmt_assoc_resp+0x1b98/0x5b90
   ieee80211_sta_rx_queued_frame+0x298/0x6a20

Mask dormant_links with the updated valid_links before the second
ieee80211_vif_set_links() call, and fail the association if no
non-dormant valid link remains.

Compile-tested on wireless/main (7da4f133091d) with KASAN and -Werror;
the fix itself was not runtime-tested.

Fixes: aebc29dec67a ("wifi: mac80211: apply advertised TTLM from association response")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 net/mac80211/mlme.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/mac80211/mlme.c b/net/mac80211/mlme.c
index b5efc6ccc985..2ad0173f1f0c 100644
--- a/net/mac80211/mlme.c
+++ b/net/mac80211/mlme.c
@@ -7152,6 +7152,12 @@ static bool ieee80211_assoc_success(struct ieee80211_sub_if_data *sdata,
 	}
 
 	/* links might have changed due to rejected ones, set them again */
+	dormant_links &= valid_links;
+	if (valid_links && !(valid_links & ~dormant_links)) {
+		sdata_info(sdata,
+			   "Invalid advertised TTLM in association response\n");
+		goto out_err;
+	}
 	ieee80211_vif_set_links(sdata, valid_links, dormant_links);
 
 	rate_control_rate_init_all_links(sta);
-- 
2.49.0

